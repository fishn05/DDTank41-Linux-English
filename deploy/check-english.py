#!/usr/bin/env python3
"""Check the English catalogs against a disposable MariaDB instance. Requires Docker."""
import subprocess
import time
import xml.etree.ElementTree as ET
import zipfile
import zlib
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
SQL = ROOT / "Database" / "mariadb"


def catalog(name):
    return ET.fromstring(zlib.decompress((ROOT / "Tank.Request" / (name + ".xml")).read_bytes()))


def execute(container, sql):
    return subprocess.check_output(
        ["docker", "exec", "-i", container, "mariadb", "-uroot", "-BN",
         "--default-character-set=utf8mb4"], input=sql
    ).decode()


def verify(container):
    quests = catalog("QuestList")
    starter = [q for q in quests if 318 <= int(q.attrib["ID"]) <= 335]
    rewards = {e.attrib["RewardItemID"] for q in starter for e in q.iter() if "RewardItemID" in e.attrib}
    items = catalog("TemplateAlllist")[0]
    if len(items) != 7640 or len({x.attrib["TemplateID"] for x in items}) != len(items):
        raise ValueError("Missing or duplicate item templates")
    if len(quests) != 728 or len(starter) != 18 or not rewards or not rewards.issubset({x.attrib["TemplateID"] for x in items}):
        raise ValueError("Incomplete quests or reward catalog")

    npcs = catalog("NPCInfoList")
    objectives = list(quests.iter("Item_Condiction"))
    if len(npcs) != 963 or len(objectives) != 852:
        raise ValueError("Incomplete NPC or quest objective catalog")
    for table, key, fields, elements in [
        ("NPC_Info", "ID", ["Name"], npcs),
        ("Quest_Condiction", ("QuestID", "CondictionID"), ["CondictionTitle"], objectives),
        ("Shop_Goods", "TemplateID", ["Name", "Description"], items),
        ("Shop_Goods_Categorys", "ID", ["Name"], catalog("LoadItemsCategory")),
        ("Game_Map", "ID", ["Name", "Description"], catalog("LoadMapsItems")),
        ("Pve_Info", "ID", ["Name"], catalog("LoadPVEItems")),
        ("Quest", "ID", ["Title", "Detail"], quests),
    ]:
        # Hex keeps embedded tabs and line breaks out of the row delimiters.
        cols = ", ".join(f"HEX(IFNULL(`{field}`, ''))" for field in fields)
        keys = (key,) if isinstance(key, str) else key
        key_columns = ", ".join(f"`{k}`" for k in keys)
        query = f"SELECT {key_columns}, {cols} FROM Project_Game34.`{table}`;"
        rows = {}
        for line in execute(container, query.encode()).splitlines():
            parts = line.split("\t")
            ident = tuple(parts[:len(keys)])
            values = parts[len(keys):]
            rows[ident] = [bytes.fromhex(v).decode() for v in values]
        if table == "NPC_Info" and (len(rows) != 1005 or any(not v[0].isascii() for v in rows.values())):
            raise ValueError("Incomplete NPC translation, including server-only variants")
        for element in elements:
            ident = tuple(element.attrib[k] for k in keys)
            expected = [element.attrib[field] for field in fields]
            if rows.get(ident) != expected:
                raise ValueError(f"{table} {ident}: database {rows.get(ident)!r}, client {expected!r}")
        print(f"Checked {len(elements)} entries in {table}")


def check_ui():
    folder = ROOT / "Source Flash/FlashSV1/ui/vietnam/xml"
    with zipfile.ZipFile(folder / "xml.png") as archive:
        for name in ("chat.xml", "times.xml", "roadComponent.xml", "choicefigure.xml"):
            if archive.read(name).replace(b"\r\n", b"\n") != (folder / name).read_bytes().replace(b"\r\n", b"\n"):
                raise ValueError(f"Packed UI differs from {name}")


def main():
    check_ui()
    container = subprocess.check_output([
        "docker", "run", "--rm", "--network", "none", "--tmpfs", "/var/lib/mysql",
        "-d", "-e", "MARIADB_ALLOW_EMPTY_ROOT_PASSWORD=1", "mariadb:11.4",
        "--lower-case-table-names=1", "--max-allowed-packet=64M",
    ], text=True).strip()
    try:
        for _ in range(60):
            ready = subprocess.run(["docker", "exec", container, "healthcheck.sh", "--connect",
                                    "--innodb_initialized"], capture_output=True)
            if ready.returncode == 0:
                break
            time.sleep(1)
        else:
            raise TimeoutError("MariaDB did not become ready")
        for part in ("schema", "data"):
            execute(container, (SQL / f"Project_Game34.{part}.sql").read_bytes())
        for _ in range(2):
            for part in ("quests", "catalog", "maps"):
                execute(container, (SQL / f"english-{part}.sql").read_bytes())
            verify(container)
        execute(container, b"UPDATE Project_Game34.Shop_Goods SET Name='Custom' WHERE TemplateID=1102;")
        execute(container, (SQL / "english-catalog.sql").read_bytes())
        result = execute(container, b"SELECT Name FROM Project_Game34.Shop_Goods WHERE TemplateID=1102;")
        if result.strip() != "Custom":
            raise ValueError("Migration overwrote a custom hat name")
    finally:
        subprocess.run(["docker", "stop", "-t", "3", container], check=True, stdout=subprocess.DEVNULL)


if __name__ == "__main__":
    main()
