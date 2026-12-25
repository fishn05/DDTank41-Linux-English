using Game.Logic;
using Game.Logic.AI;
using Game.Logic.Phy.Object;

namespace GameServerScript.AI.NPC;

public class FourTerrorShortNpc : ABrain
{
	private const int BossId = 4301;

	private SimpleBoss m_barrelBoss;

	private static readonly string[] NormalSay = new string[5] { "Who threw me out here?!", "Where am I? Why is it so hot?", "Why am I here?", "What's happening?", "I don't understand!" };

	public override void OnBeginNewTurn()
	{
		base.OnBeginNewTurn();
		if (m_body.IsSay)
		{
			m_body.Say(NormalSay[base.Game.Random.Next(0, NormalSay.Length)], 0, base.Game.Random.Next(0, 5000));
		}
	}

	public override void OnStartAttacking()
	{
		base.OnStartAttacking();
		m_body.CurrentDamagePlus = 1f;
		m_body.CurrentShootMinus = 1f;
		if (m_barrelBoss == null)
		{
			SetBarrelBoss();
		}
		else if (!m_barrelBoss.IsLiving)
		{
			SetBarrelBoss();
		}
		if (m_barrelBoss != null)
		{
			base.Body.MoveTo(m_barrelBoss.X + base.Game.Random.Next(50, 150), m_barrelBoss.Y, "walk", 1500, ((SimpleNpc)base.Body).NpcInfo.speed);
		}
	}

	private void SetBarrelBoss()
	{
		m_barrelBoss = ((PVEGame)base.Game).FindBossWithID(4301);
	}
}
