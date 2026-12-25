using Game.Logic.AI;
using Game.Logic.Phy.Object;

namespace GameServerScript.AI.NPC;

public class HardKingFirst : ABrain
{
	private int int_0;

	private static string[] string_0;

	private static string[] string_1;

	private static string[] string_2;

	private static string[] string_3;

	private static string[] string_4;

	public override void OnBeginSelfTurn()
	{
		base.OnBeginSelfTurn();
	}

	public override void OnBeginNewTurn()
	{
		base.OnBeginNewTurn();
		m_body.CurrentDamagePlus = 1f;
		m_body.CurrentShootMinus = 1f;
	}

	public override void OnCreated()
	{
		base.OnCreated();
	}

	public override void OnStartAttacking()
	{
		base.OnStartAttacking();
		base.Body.Direction = base.Game.FindlivingbyDir(base.Body);
		bool flag = false;
		int num = 0;
		foreach (Player allFightPlayer in base.Game.GetAllFightPlayers())
		{
			if (allFightPlayer.IsLiving && allFightPlayer.X > 620 && allFightPlayer.X < 1160)
			{
				int num2 = (int)base.Body.Distance(allFightPlayer.X, allFightPlayer.Y);
				if (num2 > num)
				{
					num = num2;
				}
				flag = true;
			}
		}
		if (flag)
		{
			method_0(620, 1160);
		}
		else if (int_0 == 0)
		{
			method_1();
			int_0++;
		}
		else if (int_0 == 1)
		{
			method_2();
			int_0++;
		}
		else
		{
			method_3();
			int_0 = 0;
		}
	}

	private void method_0(int int_1, int int_2)
	{
		base.Body.CurrentDamagePlus = 100f;
		int num = base.Game.Random.Next(0, string_4.Length);
		base.Body.Say(string_4[num], 1, 1000);
		base.Body.PlayMovie("beat", 3000, 0);
		base.Body.RangeAttacking(int_1, int_2, "cry", 4000, null);
	}

	private void method_1()
	{
		base.Body.CurrentDamagePlus = 1.5f;
		int num = base.Game.Random.Next(0, string_0.Length);
		base.Body.Say(string_0[num], 1, 0);
		base.Body.PlayMovie("beat", 1000, 0);
		base.Body.RangeAttacking(base.Body.X - 1000, base.Body.X + 1000, "cry", 3000, null);
	}

	private void method_2()
	{
		int x = base.Game.Random.Next(798, 980);
		base.Body.MoveTo(x, base.Body.Y, "walk", 1000, "", 4, method_4);
	}

	private void method_3()
	{
		int num = base.Game.Random.Next(0, string_3.Length);
		base.Body.Say(string_3[num], 1, 0);
		base.Body.SyncAtTime = true;
		base.Body.AddBlood(5000);
		base.Body.PlayMovie("", 1000, 4500);
	}

	private void method_4()
	{
		Player player = base.Game.FindRandomPlayer();
		if (player.X > base.Body.Y)
		{
			base.Body.ChangeDirection(1, 800);
		}
		else
		{
			base.Body.ChangeDirection(-1, 800);
		}
		base.Body.CurrentDamagePlus = 1.8f;
		int num = base.Game.Random.Next(0, string_1.Length);
		base.Body.Say(string_1[num], 1, 0);
		if (player != null)
		{
			int x = base.Game.Random.Next(player.X - 50, player.X + 50);
			if (base.Body.ShootPoint(x, player.Y, 61, 1000, 10000, 1, 3f, 2300))
			{
				base.Body.PlayMovie("beat2", 1500, 0);
			}
			if (base.Body.ShootPoint(x, player.Y, 61, 1000, 10000, 1, 3f, 4100))
			{
				base.Body.PlayMovie("beat2", 3300, 0);
			}
			if (base.Body.ShootPoint(x, player.Y, 61, 1000, 10000, 1, 3f, 5900))
			{
				base.Body.PlayMovie("beat2", 5100, 0);
			}
		}
	}

	public override void OnStopAttacking()
	{
		base.OnStopAttacking();
	}

	static HardKingFirst()
	{
		string_0 = new string[3] { "Let's see how long you last!", "Drop your weapons!", "Let's see what you can handle!" };
		string_1 = new string[3] { "Right on target!", "Here's a ball. Catch it!", "They still don't know fear!" };
		string_2 = new string[2] { "Why are you attacking me?<br/>What am I doing?", "It hurts! Why am I fighting?<br/>I have to fight..." };
		string_3 = new string[3] { "Twist and turn!<br/>Twist and turn!", "~ Hallelujah <br/>Luyaluya ~ ~ ~", "Yeah, yeah!<br/>That feels good!" };
		string_4 = new string[1] { "His Majesty approaches!" };
	}
}
