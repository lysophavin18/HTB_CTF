using System;
using Godot;

namespace SaltCrown.Mechanism;

public static class WearLattice
{
	public const string RubbingPath = "res://rubbings/ashvault.dat";

	private static GodotObject _vault;

	private static byte[] _rubbing;

	public static uint AdmitBucket(int choke)
	{
		if (_vault == null)
		{
			_vault = ClassDB.Instantiate((StringName)"AshVault").AsGodotObject();
		}
		if (_rubbing == null)
		{
			_rubbing = LoadRubbing();
		}
		byte[] array = new byte[_rubbing.Length];
		Array.Copy(_rubbing, array, _rubbing.Length);
		return (uint)(int)_vault.Call((StringName)"admit_bucket", array, choke);
	}

	private static byte[] LoadRubbing()
	{
		byte[] fileAsBytes = FileAccess.GetFileAsBytes("res://rubbings/ashvault.dat");
		if (fileAsBytes == null || fileAsBytes.Length == 0)
		{
			GD.PushError("The rubbing is missing: res://rubbings/ashvault.dat");
		}
		return fileAsBytes;
	}
}
