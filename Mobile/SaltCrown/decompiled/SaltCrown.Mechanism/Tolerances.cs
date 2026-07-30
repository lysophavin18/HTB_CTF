using Godot;

namespace SaltCrown.Mechanism;

public static class Tolerances
{
	public const float BellZ = -34f;

	public const float ChokeSpacing = 6f;

	public const float ChokeNear = 14f;

	public const int ChokeCount = 8;

	public const float ChokeRadius = 2.6f;

	public const float MaxBitingHalfWidth = 8.1f;

	public const float DesignInterval = 1.6f;

	public const uint BucketTolerance = 8u;

	public static float HalfWidthAt(float z)
	{
		float value = Mathf.InverseLerp(14f, -40f, z);
		return Mathf.Lerp(9.5f, 5.2f, Mathf.Clamp(value, 0f, 1f));
	}

	public static float ChokeZ(int index)
	{
		return 14f - (float)index * 6f;
	}

	public static bool SeatsAtChoke(Vector3 pos, out int index)
	{
		index = -1;
		float num = float.MaxValue;
		for (int i = 0; i < 8; i++)
		{
			float num2 = ChokeZ(i);
			if (!(HalfWidthAt(num2) > 8.1f))
			{
				float num3 = new Vector2(pos.X, pos.Z - num2).Length();
				if (num3 < 2.6f && num3 < num)
				{
					num = num3;
					index = i;
				}
			}
		}
		return index >= 0;
	}

	public static uint PhaseBucket(int index)
	{
		return WearLattice.AdmitBucket(index);
	}

	public static uint BeatBucket(float phase)
	{
		return (uint)(Frac(phase) * 256f) & 0xFFu;
	}

	public static bool EngagesCleanly(int index, float phaseAtBedding)
	{
		return BucketDistance(BeatBucket(phaseAtBedding), PhaseBucket(index)) <= 8;
	}

	public static uint BucketDistance(uint a, uint b)
	{
		uint num = ((a > b) ? (a - b) : (b - a));
		if (num <= 128)
		{
			return num;
		}
		return 256 - num;
	}

	public static float Frac(float x)
	{
		return x - Mathf.Floor(x);
	}
}
