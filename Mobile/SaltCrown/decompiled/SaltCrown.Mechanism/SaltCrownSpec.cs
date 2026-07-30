using System.Text;

namespace SaltCrown.Mechanism;

public static class SaltCrownSpec
{
	private static readonly byte[] SealedSpec = new byte[24]
	{
		117, 201, 171, 107, 154, 83, 207, 191, 31, 233,
		126, 74, 147, 148, 37, 224, 41, 207, 135, 169,
		194, 128, 222, 220
	};

	private const string Frame = "HTB";

	public const uint Unmeasured = 2166136261u;

	public static uint Measure(uint acc, int chokeIndex, uint phaseBucket)
	{
		acc = Mix(acc, (uint)chokeIndex);
		acc = Mix(acc, phaseBucket);
		return acc;
	}

	public static string Unseal(uint measured)
	{
		byte[] array = new byte[SealedSpec.Length];
		uint num = measured;
		for (int i = 0; i < SealedSpec.Length; i++)
		{
			num = Mix(num, (uint)i);
			array[i] = (byte)(SealedSpec[i] ^ (byte)(num >> 24));
		}
		return "HTB{" + Encoding.ASCII.GetString(array) + "}";
	}

	private static uint Mix(uint h, uint v)
	{
		h ^= v;
		h *= 16777619;
		h ^= h >> 15;
		h *= 2246822519u;
		h ^= h >> 13;
		return h;
	}
}
