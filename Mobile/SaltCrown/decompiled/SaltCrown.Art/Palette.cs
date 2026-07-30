using Godot;

namespace SaltCrown.Art;

public static class Palette
{
	public static readonly Color CloakOuter = new Color(0.16f, 0.115f, 0.1f);

	public static readonly Color CloakInner = new Color(0.22f, 0.15f, 0.11f);

	public static readonly Color Hood = new Color(0.13f, 0.1f, 0.09f);

	public static readonly Color Tunic = new Color(0.115f, 0.105f, 0.095f);

	public static readonly Color Leather = new Color(0.1f, 0.075f, 0.06f);

	public static readonly Color Skin = new Color(0.19f, 0.125f, 0.09f);

	public static readonly Color EyeGlow = new Color(1f, 0.78f, 0.42f);

	public static readonly Color Shard = new Color(0.62f, 0.86f, 0.92f);

	public static readonly Color ShardGlow = new Color(0.45f, 0.92f, 1f);

	public static readonly Color HollowArmor = new Color(0.085f, 0.09f, 0.11f);

	public static readonly Color HollowCloth = new Color(0.06f, 0.06f, 0.075f);

	public static readonly Color RedAsh = new Color(0.72f, 0.13f, 0.09f);

	public static readonly Color RedAshGlow = new Color(0.95f, 0.2f, 0.1f);

	public static readonly Color StoneLight = new Color(0.2f, 0.19f, 0.19f);

	public static readonly Color StoneDark = new Color(0.1f, 0.1f, 0.12f);

	public static readonly Color Brazier = new Color(1f, 0.48f, 0.13f);

	public static readonly Color SunWarm = new Color(1f, 0.86f, 0.68f);

	public static readonly Color SkyHigh = new Color(0.1f, 0.12f, 0.18f);

	public static readonly Color SkyLow = new Color(0.42f, 0.34f, 0.3f);

	public static readonly Color FogColor = new Color(0.2f, 0.23f, 0.34f);

	public static StandardMaterial3D Surface(Color albedo, float roughness = 0.85f, float rim = 0.45f, Color? emission = null, float emissionEnergy = 1f)
	{
		StandardMaterial3D standardMaterial3D = new StandardMaterial3D
		{
			AlbedoColor = albedo,
			Roughness = roughness,
			Metallic = 0f,
			RimEnabled = (rim > 0f),
			Rim = rim,
			RimTint = 0.25f,
			SpecularMode = BaseMaterial3D.SpecularModeEnum.SchlickGgx
		};
		if (emission.HasValue)
		{
			standardMaterial3D.EmissionEnabled = true;
			standardMaterial3D.Emission = emission.Value;
			standardMaterial3D.EmissionEnergyMultiplier = emissionEnergy;
		}
		return standardMaterial3D;
	}

	public static StandardMaterial3D ShardMetal()
	{
		StandardMaterial3D standardMaterial3D = Surface(Shard, 0.28f, 0.8f, ShardGlow, 1.6f);
		standardMaterial3D.Metallic = 0.75f;
		return standardMaterial3D;
	}
}
