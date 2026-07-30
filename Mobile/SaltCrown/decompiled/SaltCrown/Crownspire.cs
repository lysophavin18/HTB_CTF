using System;
using System.Collections.Generic;
using System.ComponentModel;
using Godot;
using Godot.Bridge;
using Godot.NativeInterop;
using SaltCrown.Art;

namespace SaltCrown;

[ScriptPath("res://scripts/Crownspire.cs")]
public class Crownspire : Node3D
{
	public new class MethodName : Node3D.MethodName
	{
		public new static readonly StringName _Ready = (StringName)"_Ready";

		public static readonly StringName BuildUndercroftMouths = (StringName)"BuildUndercroftMouths";

		public static readonly StringName BuildCityBehind = (StringName)"BuildCityBehind";

		public static readonly StringName BuildGround = (StringName)"BuildGround";

		public static readonly StringName BuildFlagstones = (StringName)"BuildFlagstones";

		public static readonly StringName BuildColonnades = (StringName)"BuildColonnades";

		public static readonly StringName AddPillar = (StringName)"AddPillar";

		public static readonly StringName BuildBellTower = (StringName)"BuildBellTower";

		public static readonly StringName BuildBraziers = (StringName)"BuildBraziers";

		public static readonly StringName BuildRubble = (StringName)"BuildRubble";
	}

	public new class PropertyName : Node3D.PropertyName
	{
	}

	public new class SignalName : Node3D.SignalName
	{
	}

	private const float StreetNear = 14f;

	private const float StreetFar = -40f;

	public override void _Ready()
	{
		BuildGround();
		BuildColonnades();
		BuildBellTower();
		BuildBraziers();
		BuildRubble();
		BuildUndercroftMouths();
		BuildCityBehind();
	}

	private void BuildUndercroftMouths()
	{
		StandardMaterial3D materialOverride = Palette.Surface(Palette.Leather * 1.2f, 0.55f, 0.5f);
		StandardMaterial3D materialOverride2 = Palette.Surface(new Color(0.02f, 0.02f, 0.025f), 1f, 0f);
		(float, float)[] array = new(float, float)[5]
		{
			(0f, -25f),
			(-4.2f, -29f),
			(4.2f, -29f),
			(-2.4f, -33f),
			(2.4f, -33f)
		};
		for (int i = 0; i < array.Length; i++)
		{
			(float, float) tuple = array[i];
			float item = tuple.Item1;
			float item2 = tuple.Item2;
			Node3D node3D = new Node3D
			{
				Position = new Vector3(item, 0f, item2)
			};
			AddChild(node3D, forceReadableName: false, InternalMode.Disabled);
			MeshInstance3D node = new MeshInstance3D
			{
				Mesh = MeshFactory.Lathe((float t) => Mathf.Lerp(1.55f, 1.15f, t), 2.6f, 4, 12, capBottom: true, capTop: false),
				MaterialOverride = materialOverride2,
				Position = new Vector3(0f, -2.55f, 0f),
				CastShadow = GeometryInstance3D.ShadowCastingSetting.Off
			};
			node3D.AddChild(node, forceReadableName: false, InternalMode.Disabled);
			MeshInstance3D node2 = new MeshInstance3D
			{
				Mesh = MeshFactory.Block(new Vector3(3.1f, 0.18f, 3.1f), 0.05f),
				MaterialOverride = materialOverride,
				Position = new Vector3(1.9f, 0.12f, 0.5f),
				RotationDegrees = new Vector3(0f, 22f, 9f)
			};
			node3D.AddChild(node2, forceReadableName: false, InternalMode.Disabled);
			MeshInstance3D node3 = new MeshInstance3D
			{
				Mesh = MeshFactory.Lathe((float t) => Mathf.Lerp(1.85f, 1.6f, t), 0.3f, 3, 14, capBottom: false, capTop: false),
				MaterialOverride = Palette.Surface(Palette.StoneLight * 1.1f, 0.95f, 0.35f),
				Position = new Vector3(0f, 0.02f, 0f)
			};
			node3D.AddChild(node3, forceReadableName: false, InternalMode.Disabled);
			MeshInstance3D node4 = new MeshInstance3D
			{
				Mesh = MeshFactory.Joint(1.05f),
				MaterialOverride = Palette.Surface(Palette.RedAsh, 0.9f, 0f, Palette.RedAshGlow, 1.1f),
				Position = new Vector3(0f, 0.06f, 0f),
				Scale = new Vector3(1f, 0.09f, 1f),
				CastShadow = GeometryInstance3D.ShadowCastingSetting.Off
			};
			node3D.AddChild(node4, forceReadableName: false, InternalMode.Disabled);
		}
	}

	private void BuildCityBehind()
	{
		StandardMaterial3D materialOverride = Palette.Surface(Palette.StoneLight * 0.9f, 0.96f, 0.3f);
		RandomNumberGenerator randomNumberGenerator = new RandomNumberGenerator
		{
			Seed = 49524uL
		};
		int[] array = new int[2] { -1, 1 };
		foreach (int num in array)
		{
			MeshInstance3D node = new MeshInstance3D
			{
				Mesh = MeshFactory.Block(new Vector3(13f, 11f, 3.2f), 0.04f),
				MaterialOverride = materialOverride,
				Position = new Vector3((float)num * 11.5f, 5.5f, 15.5f)
			};
			AddChild(node, forceReadableName: false, InternalMode.Disabled);
			StaticBody3D staticBody3D = new StaticBody3D
			{
				Position = new Vector3((float)num * 11.5f, 5.5f, 15.5f)
			};
			CollisionShape3D node2 = new CollisionShape3D
			{
				Shape = new BoxShape3D
				{
					Size = new Vector3(13f, 11f, 3.2f)
				}
			};
			staticBody3D.AddChild(node2, forceReadableName: false, InternalMode.Disabled);
			AddChild(staticBody3D, forceReadableName: false, InternalMode.Disabled);
		}
		array = new int[2] { -1, 1 };
		foreach (int num2 in array)
		{
			MeshInstance3D node3 = new MeshInstance3D
			{
				Mesh = MeshFactory.Lathe((float t) => Mathf.Lerp(2.5f, 2.1f, t), 15f, 6, 10, capBottom: false),
				MaterialOverride = materialOverride,
				Position = new Vector3((float)num2 * 5.6f, 0f, 15.5f)
			};
			AddChild(node3, forceReadableName: false, InternalMode.Disabled);
		}
		for (int j = 0; j < 26; j++)
		{
			float num3 = randomNumberGenerator.RandfRange(-38f, 38f);
			float num4 = randomNumberGenerator.RandfRange(19f, 46f);
			float num5 = randomNumberGenerator.RandfRange(6f, 17f);
			MeshInstance3D node4 = new MeshInstance3D
			{
				Mesh = MeshFactory.Block(new Vector3(randomNumberGenerator.RandfRange(5f, 9f), num5, randomNumberGenerator.RandfRange(5f, 9f)), 0.07f),
				MaterialOverride = materialOverride,
				Position = new Vector3(num3, num5 * 0.5f, num4),
				RotationDegrees = new Vector3(0f, randomNumberGenerator.RandfRange(-8f, 8f), 0f)
			};
			AddChild(node4, forceReadableName: false, InternalMode.Disabled);
			if (randomNumberGenerator.Randf() < 0.75f)
			{
				MeshInstance3D node5 = new MeshInstance3D
				{
					Mesh = MeshFactory.Block(new Vector3(0.7f, 1f, 0.1f), 0f),
					MaterialOverride = Palette.Surface(Palette.Brazier, 0.4f, 0f, Palette.Brazier, randomNumberGenerator.RandfRange(2.5f, 5f)),
					Position = new Vector3(num3 + randomNumberGenerator.RandfRange(-2f, 2f), randomNumberGenerator.RandfRange(2.5f, num5 - 1.5f), num4 - 4.6f),
					CastShadow = GeometryInstance3D.ShadowCastingSetting.Off
				};
				AddChild(node5, forceReadableName: false, InternalMode.Disabled);
			}
		}
	}

	private void BuildGround()
	{
		StandardMaterial3D standardMaterial3D = Palette.Surface(Palette.StoneDark, 0.98f, 0.12f);
		standardMaterial3D.AOEnabled = true;
		standardMaterial3D.AOLightAffect = 0.55f;
		MeshInstance3D node = new MeshInstance3D
		{
			Mesh = new PlaneMesh
			{
				Size = new Vector2(160f, 220f),
				SubdivideWidth = 8,
				SubdivideDepth = 12
			},
			MaterialOverride = standardMaterial3D,
			Position = new Vector3(0f, 0f, -40f),
			CastShadow = GeometryInstance3D.ShadowCastingSetting.Off
		};
		AddChild(node, forceReadableName: false, InternalMode.Disabled);
		StandardMaterial3D materialOverride = Palette.Surface(Palette.StoneLight, 0.95f, 0.15f);
		MeshInstance3D node2 = new MeshInstance3D
		{
			Mesh = new PlaneMesh
			{
				Size = new Vector2(15f, 62f)
			},
			MaterialOverride = materialOverride,
			Position = new Vector3(0f, 0.01f, -14f),
			CastShadow = GeometryInstance3D.ShadowCastingSetting.Off
		};
		AddChild(node2, forceReadableName: false, InternalMode.Disabled);
		BuildFlagstones();
	}

	private void BuildFlagstones()
	{
		RandomNumberGenerator randomNumberGenerator = new RandomNumberGenerator
		{
			Seed = 12648430uL
		};
		MultiMesh multiMesh = new MultiMesh
		{
			TransformFormat = MultiMesh.TransformFormatEnum.Transform3D,
			Mesh = MeshFactory.Block(new Vector3(1.35f, 0.12f, 1.35f), 0.12f)
		};
		multiMesh.InstanceCount = 420;
		int num = 0;
		for (int i = 0; i < 42; i++)
		{
			for (int j = 0; j < 10; j++)
			{
				float x = ((float)j - 4.5f) * 1.5f + randomNumberGenerator.RandfRange(-0.04f, 0.04f);
				float z = 12f - (float)i * 1.5f + randomNumberGenerator.RandfRange(-0.04f, 0.04f);
				Basis basis = Basis.Identity.Rotated(Vector3.Up, randomNumberGenerator.RandfRange(-0.025f, 0.025f));
				float y = randomNumberGenerator.RandfRange(-0.035f, 0f);
				multiMesh.SetInstanceTransform(num++, new Transform3D(basis, new Vector3(x, y, z)));
			}
		}
		AddChild(new MultiMeshInstance3D
		{
			Multimesh = multiMesh,
			MaterialOverride = Palette.Surface(Palette.StoneLight * 1.18f, 0.96f, 0.2f),
			CastShadow = GeometryInstance3D.ShadowCastingSetting.Off
		}, forceReadableName: false, InternalMode.Disabled);
	}

	private void BuildColonnades()
	{
		StandardMaterial3D mat = Palette.Surface(Palette.StoneLight, 0.94f, 0.35f);
		RandomNumberGenerator randomNumberGenerator = new RandomNumberGenerator
		{
			Seed = 23063uL
		};
		for (float num = 14f; num > -40f; num -= 6f)
		{
			float weight = Mathf.InverseLerp(14f, -40f, num);
			float num2 = Mathf.Lerp(9.5f, 5.2f, weight);
			float height = Mathf.Lerp(5.5f, 9.5f, weight) + randomNumberGenerator.RandfRange(-0.3f, 0.3f);
			int[] array = new int[2] { -1, 1 };
			foreach (int num3 in array)
			{
				AddPillar(new Vector3((float)num3 * num2, 0f, num), height, mat);
			}
		}
	}

	private void AddPillar(Vector3 pos, float height, Material mat)
	{
		Node3D node3D = new Node3D
		{
			Position = pos
		};
		AddChild(node3D, forceReadableName: false, InternalMode.Disabled);
		MeshInstance3D node = new MeshInstance3D
		{
			Mesh = MeshFactory.Lathe(delegate(float t)
			{
				float num = Mathf.Sin(t * (float)Math.PI) * 0.04f;
				return Mathf.Lerp(0.62f, 0.48f, t) + num;
			}, height, 10, 12, capBottom: false, capTop: false),
			MaterialOverride = mat
		};
		node3D.AddChild(node, forceReadableName: false, InternalMode.Disabled);
		MeshInstance3D node2 = new MeshInstance3D
		{
			Mesh = MeshFactory.Block(new Vector3(1.7f, 0.55f, 1.7f), 0.08f),
			MaterialOverride = mat,
			Position = new Vector3(0f, 0.27f, 0f)
		};
		node3D.AddChild(node2, forceReadableName: false, InternalMode.Disabled);
		MeshInstance3D node3 = new MeshInstance3D
		{
			Mesh = MeshFactory.Block(new Vector3(1.5f, 0.5f, 1.5f), -0.18f),
			MaterialOverride = mat,
			Position = new Vector3(0f, height, 0f)
		};
		node3D.AddChild(node3, forceReadableName: false, InternalMode.Disabled);
		StaticBody3D staticBody3D = new StaticBody3D();
		CollisionShape3D node4 = new CollisionShape3D
		{
			Shape = new CylinderShape3D
			{
				Radius = 0.62f,
				Height = height
			},
			Position = new Vector3(0f, height * 0.5f, 0f)
		};
		staticBody3D.AddChild(node4, forceReadableName: false, InternalMode.Disabled);
		node3D.AddChild(staticBody3D, forceReadableName: false, InternalMode.Disabled);
	}

	private void BuildBellTower()
	{
		StandardMaterial3D materialOverride = Palette.Surface(Palette.StoneLight * 0.92f, 0.92f, 0.4f);
		Node3D node3D = new Node3D
		{
			Position = new Vector3(0f, 0f, -34f)
		};
		AddChild(node3D, forceReadableName: false, InternalMode.Disabled);
		MeshInstance3D node = new MeshInstance3D
		{
			Mesh = MeshFactory.Lathe((float t) => Mathf.Lerp(4.2f, 3f, t), 20f, 10, 8, capBottom: false, capTop: false),
			MaterialOverride = materialOverride
		};
		node3D.AddChild(node, forceReadableName: false, InternalMode.Disabled);
		MeshInstance3D node2 = new MeshInstance3D
		{
			Mesh = MeshFactory.Block(new Vector3(8.4f, 4.2f, 8.4f), 0.05f),
			MaterialOverride = materialOverride,
			Position = new Vector3(0f, 22f, 0f)
		};
		node3D.AddChild(node2, forceReadableName: false, InternalMode.Disabled);
		StandardMaterial3D standardMaterial3D = Palette.Surface(new Color(0.36f, 0.28f, 0.16f), 0.42f, 0.7f);
		standardMaterial3D.Metallic = 0.85f;
		MeshInstance3D node3 = new MeshInstance3D
		{
			Mesh = MeshFactory.Lathe(delegate(float t)
			{
				float x = 1f - t;
				return 1.55f * Mathf.Pow(x, 0.55f) + 0.12f;
			}, 3f, 14, 16, capBottom: false),
			MaterialOverride = standardMaterial3D,
			Position = new Vector3(0f, 20.4f, 0f)
		};
		node3D.AddChild(node3, forceReadableName: false, InternalMode.Disabled);
	}

	private void BuildBraziers()
	{
		float[] obj = new float[4] { 8f, -2f, -12f, -22f };
		StandardMaterial3D materialOverride = Palette.Surface(Palette.Leather, 0.6f, 0.6f);
		StandardMaterial3D materialOverride2 = Palette.Surface(Palette.Brazier, 0.4f, 0f, Palette.Brazier, 4.5f);
		float[] array = obj;
		foreach (float num in array)
		{
			int[] array2 = new int[2] { -1, 1 };
			foreach (int num2 in array2)
			{
				if (num2 <= 0 || !(num < -12f))
				{
					float weight = Mathf.InverseLerp(14f, -40f, num);
					float x = (float)num2 * (Mathf.Lerp(9.5f, 5.2f, weight) - 1.6f);
					Node3D node3D = new Node3D
					{
						Position = new Vector3(x, 0f, num)
					};
					AddChild(node3D, forceReadableName: false, InternalMode.Disabled);
					MeshInstance3D node = new MeshInstance3D
					{
						Mesh = MeshFactory.Lathe((float u) => Mathf.Lerp(0.13f, 0.08f, u), 1.5f, 4, 8, capBottom: false, capTop: false),
						MaterialOverride = materialOverride
					};
					node3D.AddChild(node, forceReadableName: false, InternalMode.Disabled);
					MeshInstance3D node2 = new MeshInstance3D
					{
						Mesh = MeshFactory.Lathe((float u) => Mathf.Lerp(0.16f, 0.46f, u), 0.42f, 6, 12, capBottom: true, capTop: false),
						MaterialOverride = materialOverride,
						Position = new Vector3(0f, 1.5f, 0f)
					};
					node3D.AddChild(node2, forceReadableName: false, InternalMode.Disabled);
					MeshInstance3D meshInstance3D = new MeshInstance3D
					{
						Mesh = MeshFactory.Joint(0.34f),
						MaterialOverride = materialOverride2,
						Position = new Vector3(0f, 1.78f, 0f),
						Scale = new Vector3(1f, 0.55f, 1f),
						CastShadow = GeometryInstance3D.ShadowCastingSetting.Off
					};
					node3D.AddChild(meshInstance3D, forceReadableName: false, InternalMode.Disabled);
					OmniLight3D omniLight3D = new OmniLight3D
					{
						Position = new Vector3(0f, 2f, 0f),
						LightColor = Palette.Brazier,
						LightEnergy = 3.4f,
						OmniRange = 11f,
						OmniAttenuation = 1.6f,
						ShadowEnabled = false
					};
					node3D.AddChild(omniLight3D, forceReadableName: false, InternalMode.Disabled);
					Flicker node3 = new Flicker
					{
						Target = omniLight3D,
						Ember = meshInstance3D,
						BaseEnergy = 3.4f
					};
					node3D.AddChild(node3, forceReadableName: false, InternalMode.Disabled);
				}
			}
		}
	}

	private void BuildRubble()
	{
		RandomNumberGenerator randomNumberGenerator = new RandomNumberGenerator
		{
			Seed = 57005uL
		};
		MultiMesh multiMesh = new MultiMesh
		{
			TransformFormat = MultiMesh.TransformFormatEnum.Transform3D,
			Mesh = MeshFactory.Block(new Vector3(0.7f, 0.5f, 0.6f), 0.22f),
			InstanceCount = 90
		};
		for (int i = 0; i < 90; i++)
		{
			float num = randomNumberGenerator.RandfRange(-40f, 14f);
			float weight = Mathf.InverseLerp(14f, -40f, num);
			float num2 = Mathf.Lerp(9.5f, 5.2f, weight);
			float x = ((randomNumberGenerator.Randf() < 0.5f) ? (-1f) : 1f) * randomNumberGenerator.RandfRange(num2 * 0.62f, num2 * 1.25f);
			Basis basis = Basis.Identity.Rotated(Vector3.Up, randomNumberGenerator.RandfRange(0f, (float)Math.PI * 2f)).Rotated(Vector3.Right, randomNumberGenerator.RandfRange(-0.35f, 0.35f)).Scaled(Vector3.One * randomNumberGenerator.RandfRange(0.5f, 1.8f));
			multiMesh.SetInstanceTransform(i, new Transform3D(basis, new Vector3(x, randomNumberGenerator.RandfRange(0.05f, 0.2f), num)));
		}
		AddChild(new MultiMeshInstance3D
		{
			Multimesh = multiMesh,
			MaterialOverride = Palette.Surface(Palette.StoneDark * 1.15f, 0.99f, 0.25f)
		}, forceReadableName: false, InternalMode.Disabled);
	}

	[EditorBrowsable(EditorBrowsableState.Never)]
	internal static List<MethodInfo> GetGodotMethodList()
	{
		return new List<MethodInfo>(10)
		{
			new MethodInfo(MethodName._Ready, new PropertyInfo(Variant.Type.Nil, "", PropertyHint.None, "", PropertyUsageFlags.Default, exported: false), MethodFlags.Normal, null, null),
			new MethodInfo(MethodName.BuildUndercroftMouths, new PropertyInfo(Variant.Type.Nil, "", PropertyHint.None, "", PropertyUsageFlags.Default, exported: false), MethodFlags.Normal, null, null),
			new MethodInfo(MethodName.BuildCityBehind, new PropertyInfo(Variant.Type.Nil, "", PropertyHint.None, "", PropertyUsageFlags.Default, exported: false), MethodFlags.Normal, null, null),
			new MethodInfo(MethodName.BuildGround, new PropertyInfo(Variant.Type.Nil, "", PropertyHint.None, "", PropertyUsageFlags.Default, exported: false), MethodFlags.Normal, null, null),
			new MethodInfo(MethodName.BuildFlagstones, new PropertyInfo(Variant.Type.Nil, "", PropertyHint.None, "", PropertyUsageFlags.Default, exported: false), MethodFlags.Normal, null, null),
			new MethodInfo(MethodName.BuildColonnades, new PropertyInfo(Variant.Type.Nil, "", PropertyHint.None, "", PropertyUsageFlags.Default, exported: false), MethodFlags.Normal, null, null),
			new MethodInfo(MethodName.AddPillar, new PropertyInfo(Variant.Type.Nil, "", PropertyHint.None, "", PropertyUsageFlags.Default, exported: false), MethodFlags.Normal, new List<PropertyInfo>
			{
				new PropertyInfo(Variant.Type.Vector3, "pos", PropertyHint.None, "", PropertyUsageFlags.Default, exported: false),
				new PropertyInfo(Variant.Type.Float, "height", PropertyHint.None, "", PropertyUsageFlags.Default, exported: false),
				new PropertyInfo(Variant.Type.Object, "mat", PropertyHint.None, "", PropertyUsageFlags.Default, new StringName("Material"), exported: false)
			}, null),
			new MethodInfo(MethodName.BuildBellTower, new PropertyInfo(Variant.Type.Nil, "", PropertyHint.None, "", PropertyUsageFlags.Default, exported: false), MethodFlags.Normal, null, null),
			new MethodInfo(MethodName.BuildBraziers, new PropertyInfo(Variant.Type.Nil, "", PropertyHint.None, "", PropertyUsageFlags.Default, exported: false), MethodFlags.Normal, null, null),
			new MethodInfo(MethodName.BuildRubble, new PropertyInfo(Variant.Type.Nil, "", PropertyHint.None, "", PropertyUsageFlags.Default, exported: false), MethodFlags.Normal, null, null)
		};
	}

	[EditorBrowsable(EditorBrowsableState.Never)]
	protected override bool InvokeGodotClassMethod(in godot_string_name method, NativeVariantPtrArgs args, out godot_variant ret)
	{
		if (method == MethodName._Ready && args.Count == 0)
		{
			_Ready();
			ret = default(godot_variant);
			return true;
		}
		if (method == MethodName.BuildUndercroftMouths && args.Count == 0)
		{
			BuildUndercroftMouths();
			ret = default(godot_variant);
			return true;
		}
		if (method == MethodName.BuildCityBehind && args.Count == 0)
		{
			BuildCityBehind();
			ret = default(godot_variant);
			return true;
		}
		if (method == MethodName.BuildGround && args.Count == 0)
		{
			BuildGround();
			ret = default(godot_variant);
			return true;
		}
		if (method == MethodName.BuildFlagstones && args.Count == 0)
		{
			BuildFlagstones();
			ret = default(godot_variant);
			return true;
		}
		if (method == MethodName.BuildColonnades && args.Count == 0)
		{
			BuildColonnades();
			ret = default(godot_variant);
			return true;
		}
		if (method == MethodName.AddPillar && args.Count == 3)
		{
			AddPillar(VariantUtils.ConvertTo<Vector3>(in args[0]), VariantUtils.ConvertTo<float>(in args[1]), VariantUtils.ConvertTo<Material>(in args[2]));
			ret = default(godot_variant);
			return true;
		}
		if (method == MethodName.BuildBellTower && args.Count == 0)
		{
			BuildBellTower();
			ret = default(godot_variant);
			return true;
		}
		if (method == MethodName.BuildBraziers && args.Count == 0)
		{
			BuildBraziers();
			ret = default(godot_variant);
			return true;
		}
		if (method == MethodName.BuildRubble && args.Count == 0)
		{
			BuildRubble();
			ret = default(godot_variant);
			return true;
		}
		return base.InvokeGodotClassMethod(in method, args, out ret);
	}

	[EditorBrowsable(EditorBrowsableState.Never)]
	protected override bool HasGodotClassMethod(in godot_string_name method)
	{
		if (method == MethodName._Ready)
		{
			return true;
		}
		if (method == MethodName.BuildUndercroftMouths)
		{
			return true;
		}
		if (method == MethodName.BuildCityBehind)
		{
			return true;
		}
		if (method == MethodName.BuildGround)
		{
			return true;
		}
		if (method == MethodName.BuildFlagstones)
		{
			return true;
		}
		if (method == MethodName.BuildColonnades)
		{
			return true;
		}
		if (method == MethodName.AddPillar)
		{
			return true;
		}
		if (method == MethodName.BuildBellTower)
		{
			return true;
		}
		if (method == MethodName.BuildBraziers)
		{
			return true;
		}
		if (method == MethodName.BuildRubble)
		{
			return true;
		}
		return base.HasGodotClassMethod(in method);
	}

	[EditorBrowsable(EditorBrowsableState.Never)]
	protected override void SaveGodotObjectData(GodotSerializationInfo info)
	{
		base.SaveGodotObjectData(info);
	}

	[EditorBrowsable(EditorBrowsableState.Never)]
	protected override void RestoreGodotObjectData(GodotSerializationInfo info)
	{
		base.RestoreGodotObjectData(info);
	}
}
