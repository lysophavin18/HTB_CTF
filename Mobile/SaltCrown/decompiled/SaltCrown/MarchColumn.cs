using System.Collections.Generic;
using System.ComponentModel;
using Godot;
using Godot.Bridge;
using Godot.NativeInterop;
using SaltCrown.Art;

namespace SaltCrown;

[ScriptPath("res://scripts/MarchColumn.cs")]
public class MarchColumn : Node3D
{
	private sealed class Body
	{
		public Node3D Node;

		public Hollow Figure;

		public Vector3 Anchor;

		public float PhaseOffset;

		public float Stagger;

		public float Emergence;
	}

	public new class MethodName : Node3D.MethodName
	{
		public new static readonly StringName _Ready = (StringName)"_Ready";

		public static readonly StringName BuildFormation = (StringName)"BuildFormation";

		public static readonly StringName OnStruck = (StringName)"OnStruck";

		public static readonly StringName AddSeat = (StringName)"AddSeat";

		public new static readonly StringName _Process = (StringName)"_Process";

		public static readonly StringName DisturbAt = (StringName)"DisturbAt";

		public static readonly StringName RecomputeCohesion = (StringName)"RecomputeCohesion";

		public static readonly StringName LeadDepth = (StringName)"LeadDepth";
	}

	public new class PropertyName : Node3D.PropertyName
	{
		public static readonly StringName Cohesion = (StringName)"Cohesion";

		public static readonly StringName Ranks = (StringName)"Ranks";

		public static readonly StringName Files = (StringName)"Files";

		public static readonly StringName Spacing = (StringName)"Spacing";

		public static readonly StringName StepDistance = (StringName)"StepDistance";

		public static readonly StringName ResyncRate = (StringName)"ResyncRate";

		public static readonly StringName _bell = (StringName)"_bell";
	}

	public new class SignalName : Node3D.SignalName
	{
	}

	[Export(PropertyHint.None, "")]
	public int Ranks = 6;

	[Export(PropertyHint.None, "")]
	public int Files = 5;

	[Export(PropertyHint.None, "")]
	public float Spacing = 1.5f;

	[Export(PropertyHint.None, "")]
	public float StepDistance = 1.1f;

	[Export(PropertyHint.None, "")]
	public float ResyncRate = 0.35f;

	private readonly List<Body> _hollows = new List<Body>();

	private readonly List<(Vector3 Pos, float Reach, float Authority)> _seats = new List<(Vector3, float, float)>();

	private Bell _bell;

	public float Cohesion { get; private set; } = 1f;


	public override void _Ready()
	{
		_bell = GetNodeOrNull<Bell>((NodePath)"../Bell");
		if (_bell != null)
		{
			_bell.Struck += OnStruck;
		}
		BuildFormation();
	}

	private void BuildFormation()
	{
		for (int i = 0; i < Ranks; i++)
		{
			for (int j = 0; j < Files; j++)
			{
				float num = (float)i * 7.13f + (float)j * 3.77f;
				Hollow hollow = new Hollow(num);
				Node3D node3D = new Node3D();
				node3D.AddChild(hollow, forceReadableName: false, InternalMode.Disabled);
				hollow.RotationDegrees = new Vector3(0f, 180f + Mathf.Sin(num) * 4f, 0f);
				Vector3 anchor = (node3D.Position = new Vector3(((float)j - (float)(Files - 1) * 0.5f) * Spacing + Mathf.Sin(num * 3.1f) * 0.09f, 0f, (float)(-i) * Spacing + Mathf.Cos(num * 2.7f) * 0.09f));
				AddChild(node3D, forceReadableName: false, InternalMode.Disabled);
				float num2 = 2.6f + (float)i * 0.55f + Mathf.Abs(Mathf.Sin(num)) * 0.8f;
				_hollows.Add(new Body
				{
					Node = node3D,
					Figure = hollow,
					Anchor = anchor,
					PhaseOffset = 0f,
					Emergence = 0f - num2
				});
			}
		}
	}

	private void OnStruck(int index, float force)
	{
		foreach (Body hollow in _hollows)
		{
			float num = 1f - Mathf.Clamp(Mathf.Abs(hollow.PhaseOffset), 0f, 1f);
			hollow.Anchor += new Vector3(0f, 0f, StepDistance * num);
			hollow.PhaseOffset = Mathf.MoveToward(hollow.PhaseOffset, 0f, ResyncRate * force);
			ApplySeats(hollow);
		}
		RecomputeCohesion();
	}

	private void ApplySeats(Body h)
	{
		if (_seats.Count == 0)
		{
			return;
		}
		Vector3 globalPosition = h.Node.GlobalPosition;
		foreach (var seat in _seats)
		{
			float num = globalPosition.DistanceTo(seat.Pos);
			if (!(num > seat.Reach))
			{
				float num2 = 1f - num / seat.Reach;
				float num3 = Mathf.Sign(globalPosition.X - seat.Pos.X + 0.001f);
				h.PhaseOffset = Mathf.Clamp(h.PhaseOffset + seat.Authority * num2 * num3, -1f, 1f);
				h.Stagger += num2 * 0.12f;
			}
		}
	}

	public void AddSeat(Vector3 pos, float reach, float authority)
	{
		_seats.Add((pos, reach, authority));
		RecomputeCohesion();
	}

	public override void _Process(double delta)
	{
		float num = (float)delta;
		float num2 = _bell?.Phase ?? 0f;
		foreach (Body hollow in _hollows)
		{
			if (hollow.Emergence < 0f)
			{
				hollow.Emergence = Mathf.MoveToward(hollow.Emergence, 0f, num * 0.85f);
			}
			hollow.Stagger = Mathf.MoveToward(hollow.Stagger, 0f, num * 4f);
			Vector3 to = hollow.Anchor + new Vector3(0f, hollow.Emergence, hollow.Stagger);
			hollow.Node.Position = hollow.Node.Position.Lerp(to, Mathf.Clamp(num * 9f, 0f, 1f));
			if (hollow.Figure != null)
			{
				hollow.Figure.PhaseOffset = hollow.PhaseOffset;
				float step = Mathf.PosMod(num2 + hollow.PhaseOffset * 0.35f, 1f);
				hollow.Figure.StepPose(step, 1f - Mathf.Clamp(Mathf.Abs(hollow.PhaseOffset), 0f, 0.8f));
			}
		}
		if (_bell != null)
		{
			_bell.Cohesion = Cohesion;
		}
	}

	public void DisturbAt(Vector3 worldPos, float radius, float strength)
	{
		foreach (Body hollow in _hollows)
		{
			float num = hollow.Node.GlobalPosition.DistanceTo(worldPos);
			if (!(num > radius))
			{
				float num2 = 1f - num / radius;
				hollow.PhaseOffset = Mathf.Clamp(hollow.PhaseOffset + strength * num2, -1f, 1f);
				hollow.Stagger += strength * num2 * 0.4f;
			}
		}
		RecomputeCohesion();
	}

	private void RecomputeCohesion()
	{
		if (_hollows.Count == 0)
		{
			Cohesion = 1f;
			return;
		}
		float num = 0f;
		foreach (Body hollow in _hollows)
		{
			num += Mathf.Abs(hollow.PhaseOffset);
		}
		Cohesion = Mathf.Clamp(1f - num / (float)_hollows.Count, 0f, 1f);
	}

	public float LeadDepth()
	{
		float num = float.NegativeInfinity;
		foreach (Body hollow in _hollows)
		{
			num = Mathf.Max(num, hollow.Node.GlobalPosition.Z);
		}
		return num;
	}

	[EditorBrowsable(EditorBrowsableState.Never)]
	internal static List<MethodInfo> GetGodotMethodList()
	{
		return new List<MethodInfo>(8)
		{
			new MethodInfo(MethodName._Ready, new PropertyInfo(Variant.Type.Nil, "", PropertyHint.None, "", PropertyUsageFlags.Default, exported: false), MethodFlags.Normal, null, null),
			new MethodInfo(MethodName.BuildFormation, new PropertyInfo(Variant.Type.Nil, "", PropertyHint.None, "", PropertyUsageFlags.Default, exported: false), MethodFlags.Normal, null, null),
			new MethodInfo(MethodName.OnStruck, new PropertyInfo(Variant.Type.Nil, "", PropertyHint.None, "", PropertyUsageFlags.Default, exported: false), MethodFlags.Normal, new List<PropertyInfo>
			{
				new PropertyInfo(Variant.Type.Int, "index", PropertyHint.None, "", PropertyUsageFlags.Default, exported: false),
				new PropertyInfo(Variant.Type.Float, "force", PropertyHint.None, "", PropertyUsageFlags.Default, exported: false)
			}, null),
			new MethodInfo(MethodName.AddSeat, new PropertyInfo(Variant.Type.Nil, "", PropertyHint.None, "", PropertyUsageFlags.Default, exported: false), MethodFlags.Normal, new List<PropertyInfo>
			{
				new PropertyInfo(Variant.Type.Vector3, "pos", PropertyHint.None, "", PropertyUsageFlags.Default, exported: false),
				new PropertyInfo(Variant.Type.Float, "reach", PropertyHint.None, "", PropertyUsageFlags.Default, exported: false),
				new PropertyInfo(Variant.Type.Float, "authority", PropertyHint.None, "", PropertyUsageFlags.Default, exported: false)
			}, null),
			new MethodInfo(MethodName._Process, new PropertyInfo(Variant.Type.Nil, "", PropertyHint.None, "", PropertyUsageFlags.Default, exported: false), MethodFlags.Normal, new List<PropertyInfo>
			{
				new PropertyInfo(Variant.Type.Float, "delta", PropertyHint.None, "", PropertyUsageFlags.Default, exported: false)
			}, null),
			new MethodInfo(MethodName.DisturbAt, new PropertyInfo(Variant.Type.Nil, "", PropertyHint.None, "", PropertyUsageFlags.Default, exported: false), MethodFlags.Normal, new List<PropertyInfo>
			{
				new PropertyInfo(Variant.Type.Vector3, "worldPos", PropertyHint.None, "", PropertyUsageFlags.Default, exported: false),
				new PropertyInfo(Variant.Type.Float, "radius", PropertyHint.None, "", PropertyUsageFlags.Default, exported: false),
				new PropertyInfo(Variant.Type.Float, "strength", PropertyHint.None, "", PropertyUsageFlags.Default, exported: false)
			}, null),
			new MethodInfo(MethodName.RecomputeCohesion, new PropertyInfo(Variant.Type.Nil, "", PropertyHint.None, "", PropertyUsageFlags.Default, exported: false), MethodFlags.Normal, null, null),
			new MethodInfo(MethodName.LeadDepth, new PropertyInfo(Variant.Type.Float, "", PropertyHint.None, "", PropertyUsageFlags.Default, exported: false), MethodFlags.Normal, null, null)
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
		if (method == MethodName.BuildFormation && args.Count == 0)
		{
			BuildFormation();
			ret = default(godot_variant);
			return true;
		}
		if (method == MethodName.OnStruck && args.Count == 2)
		{
			OnStruck(VariantUtils.ConvertTo<int>(in args[0]), VariantUtils.ConvertTo<float>(in args[1]));
			ret = default(godot_variant);
			return true;
		}
		if (method == MethodName.AddSeat && args.Count == 3)
		{
			AddSeat(VariantUtils.ConvertTo<Vector3>(in args[0]), VariantUtils.ConvertTo<float>(in args[1]), VariantUtils.ConvertTo<float>(in args[2]));
			ret = default(godot_variant);
			return true;
		}
		if (method == MethodName._Process && args.Count == 1)
		{
			_Process(VariantUtils.ConvertTo<double>(in args[0]));
			ret = default(godot_variant);
			return true;
		}
		if (method == MethodName.DisturbAt && args.Count == 3)
		{
			DisturbAt(VariantUtils.ConvertTo<Vector3>(in args[0]), VariantUtils.ConvertTo<float>(in args[1]), VariantUtils.ConvertTo<float>(in args[2]));
			ret = default(godot_variant);
			return true;
		}
		if (method == MethodName.RecomputeCohesion && args.Count == 0)
		{
			RecomputeCohesion();
			ret = default(godot_variant);
			return true;
		}
		if (method == MethodName.LeadDepth && args.Count == 0)
		{
			float from = LeadDepth();
			ret = VariantUtils.CreateFrom(in from);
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
		if (method == MethodName.BuildFormation)
		{
			return true;
		}
		if (method == MethodName.OnStruck)
		{
			return true;
		}
		if (method == MethodName.AddSeat)
		{
			return true;
		}
		if (method == MethodName._Process)
		{
			return true;
		}
		if (method == MethodName.DisturbAt)
		{
			return true;
		}
		if (method == MethodName.RecomputeCohesion)
		{
			return true;
		}
		if (method == MethodName.LeadDepth)
		{
			return true;
		}
		return base.HasGodotClassMethod(in method);
	}

	[EditorBrowsable(EditorBrowsableState.Never)]
	protected override bool SetGodotClassPropertyValue(in godot_string_name name, in godot_variant value)
	{
		if (name == PropertyName.Cohesion)
		{
			Cohesion = VariantUtils.ConvertTo<float>(in value);
			return true;
		}
		if (name == PropertyName.Ranks)
		{
			Ranks = VariantUtils.ConvertTo<int>(in value);
			return true;
		}
		if (name == PropertyName.Files)
		{
			Files = VariantUtils.ConvertTo<int>(in value);
			return true;
		}
		if (name == PropertyName.Spacing)
		{
			Spacing = VariantUtils.ConvertTo<float>(in value);
			return true;
		}
		if (name == PropertyName.StepDistance)
		{
			StepDistance = VariantUtils.ConvertTo<float>(in value);
			return true;
		}
		if (name == PropertyName.ResyncRate)
		{
			ResyncRate = VariantUtils.ConvertTo<float>(in value);
			return true;
		}
		if (name == PropertyName._bell)
		{
			_bell = VariantUtils.ConvertTo<Bell>(in value);
			return true;
		}
		return base.SetGodotClassPropertyValue(in name, in value);
	}

	[EditorBrowsable(EditorBrowsableState.Never)]
	protected override bool GetGodotClassPropertyValue(in godot_string_name name, out godot_variant value)
	{
		if (name == PropertyName.Cohesion)
		{
			float from = Cohesion;
			value = VariantUtils.CreateFrom(in from);
			return true;
		}
		if (name == PropertyName.Ranks)
		{
			value = VariantUtils.CreateFrom(in Ranks);
			return true;
		}
		if (name == PropertyName.Files)
		{
			value = VariantUtils.CreateFrom(in Files);
			return true;
		}
		if (name == PropertyName.Spacing)
		{
			value = VariantUtils.CreateFrom(in Spacing);
			return true;
		}
		if (name == PropertyName.StepDistance)
		{
			value = VariantUtils.CreateFrom(in StepDistance);
			return true;
		}
		if (name == PropertyName.ResyncRate)
		{
			value = VariantUtils.CreateFrom(in ResyncRate);
			return true;
		}
		if (name == PropertyName._bell)
		{
			value = VariantUtils.CreateFrom(in _bell);
			return true;
		}
		return base.GetGodotClassPropertyValue(in name, out value);
	}

	[EditorBrowsable(EditorBrowsableState.Never)]
	internal static List<PropertyInfo> GetGodotPropertyList()
	{
		return new List<PropertyInfo>
		{
			new PropertyInfo(Variant.Type.Int, PropertyName.Ranks, PropertyHint.None, "", PropertyUsageFlags.Default | PropertyUsageFlags.ScriptVariable, exported: true),
			new PropertyInfo(Variant.Type.Int, PropertyName.Files, PropertyHint.None, "", PropertyUsageFlags.Default | PropertyUsageFlags.ScriptVariable, exported: true),
			new PropertyInfo(Variant.Type.Float, PropertyName.Spacing, PropertyHint.None, "", PropertyUsageFlags.Default | PropertyUsageFlags.ScriptVariable, exported: true),
			new PropertyInfo(Variant.Type.Float, PropertyName.StepDistance, PropertyHint.None, "", PropertyUsageFlags.Default | PropertyUsageFlags.ScriptVariable, exported: true),
			new PropertyInfo(Variant.Type.Float, PropertyName.ResyncRate, PropertyHint.None, "", PropertyUsageFlags.Default | PropertyUsageFlags.ScriptVariable, exported: true),
			new PropertyInfo(Variant.Type.Object, PropertyName._bell, PropertyHint.None, "", PropertyUsageFlags.ScriptVariable, exported: false),
			new PropertyInfo(Variant.Type.Float, PropertyName.Cohesion, PropertyHint.None, "", PropertyUsageFlags.ScriptVariable, exported: false)
		};
	}

	[EditorBrowsable(EditorBrowsableState.Never)]
	protected override void SaveGodotObjectData(GodotSerializationInfo info)
	{
		base.SaveGodotObjectData(info);
		StringName cohesion = PropertyName.Cohesion;
		float from = Cohesion;
		info.AddProperty(cohesion, Variant.From(in from));
		info.AddProperty(PropertyName.Ranks, Variant.From(in Ranks));
		info.AddProperty(PropertyName.Files, Variant.From(in Files));
		info.AddProperty(PropertyName.Spacing, Variant.From(in Spacing));
		info.AddProperty(PropertyName.StepDistance, Variant.From(in StepDistance));
		info.AddProperty(PropertyName.ResyncRate, Variant.From(in ResyncRate));
		info.AddProperty(PropertyName._bell, Variant.From(in _bell));
	}

	[EditorBrowsable(EditorBrowsableState.Never)]
	protected override void RestoreGodotObjectData(GodotSerializationInfo info)
	{
		base.RestoreGodotObjectData(info);
		if (info.TryGetProperty(PropertyName.Cohesion, out var value))
		{
			Cohesion = value.As<float>();
		}
		if (info.TryGetProperty(PropertyName.Ranks, out var value2))
		{
			Ranks = value2.As<int>();
		}
		if (info.TryGetProperty(PropertyName.Files, out var value3))
		{
			Files = value3.As<int>();
		}
		if (info.TryGetProperty(PropertyName.Spacing, out var value4))
		{
			Spacing = value4.As<float>();
		}
		if (info.TryGetProperty(PropertyName.StepDistance, out var value5))
		{
			StepDistance = value5.As<float>();
		}
		if (info.TryGetProperty(PropertyName.ResyncRate, out var value6))
		{
			ResyncRate = value6.As<float>();
		}
		if (info.TryGetProperty(PropertyName._bell, out var value7))
		{
			_bell = value7.As<Bell>();
		}
	}
}
