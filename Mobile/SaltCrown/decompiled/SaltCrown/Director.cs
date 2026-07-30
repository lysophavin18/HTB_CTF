using System;
using System.Collections.Generic;
using System.ComponentModel;
using System.Linq;
using System.Runtime.CompilerServices;
using Godot;
using Godot.Bridge;
using Godot.NativeInterop;
using SaltCrown.Mechanism;

namespace SaltCrown;

[ScriptPath("res://scripts/Director.cs")]
public class Director : Node
{
	public enum Phase
	{
		Marching,
		Fractured,
		Forged,
		Overrun
	}

	[Signal]
	public delegate void AnnounceEventHandler(string line);

	[Signal]
	public delegate void StateChangedEventHandler();

	public new class MethodName : Node.MethodName
	{
		public new static readonly StringName _Ready = (StringName)"_Ready";

		public static readonly StringName OnStruck = (StringName)"OnStruck";

		public static readonly StringName OnSeatPlaced = (StringName)"OnSeatPlaced";

		public static readonly StringName OnFractured = (StringName)"OnFractured";

		public static readonly StringName Forge = (StringName)"Forge";

		public static readonly StringName Lose = (StringName)"Lose";

		public static readonly StringName Say = (StringName)"Say";
	}

	public new class PropertyName : Node.PropertyName
	{
		public static readonly StringName State = (StringName)"State";

		public static readonly StringName Plate = (StringName)"Plate";

		public static readonly StringName SeatsBiting = (StringName)"SeatsBiting";

		public static readonly StringName SeatsPlaced = (StringName)"SeatsPlaced";

		public static readonly StringName Crown = (StringName)"Crown";

		public static readonly StringName ElricPath = (StringName)"ElricPath";

		public static readonly StringName BellPath = (StringName)"BellPath";

		public static readonly StringName ColumnPath = (StringName)"ColumnPath";

		public static readonly StringName HoldLine = (StringName)"HoldLine";

		public static readonly StringName _elric = (StringName)"_elric";

		public static readonly StringName _bell = (StringName)"_bell";

		public static readonly StringName _column = (StringName)"_column";

		public static readonly StringName _plate = (StringName)"_plate";
	}

	public new class SignalName : Node.SignalName
	{
		public static readonly StringName Announce = (StringName)"Announce";

		public static readonly StringName StateChanged = (StringName)"StateChanged";
	}

	[Export(PropertyHint.None, "")]
	public NodePath ElricPath = (NodePath)"../Elric";

	[Export(PropertyHint.None, "")]
	public NodePath BellPath = (NodePath)"../Bell";

	[Export(PropertyHint.None, "")]
	public NodePath ColumnPath = (NodePath)"../MarchColumn";

	[Export(PropertyHint.None, "")]
	public float HoldLine = 10f;

	private Elric _elric;

	private Bell _bell;

	private MarchColumn _column;

	private StrikePlate _plate;

	private readonly List<ShardSeat> _seats = new List<ShardSeat>();

	private AnnounceEventHandler backing_Announce;

	private StateChangedEventHandler backing_StateChanged;

	public Phase State { get; private set; }

	public StrikePlate Plate => _plate;

	public int SeatsBiting => _seats.Count((ShardSeat s) => s.Bites);

	public int SeatsPlaced => _seats.Count;

	public string Crown { get; private set; }

	public event AnnounceEventHandler Announce
	{
		add
		{
			backing_Announce = (AnnounceEventHandler)Delegate.Combine(backing_Announce, value);
		}
		remove
		{
			backing_Announce = (AnnounceEventHandler)Delegate.Remove(backing_Announce, value);
		}
	}

	public event StateChangedEventHandler StateChanged
	{
		add
		{
			backing_StateChanged = (StateChangedEventHandler)Delegate.Combine(backing_StateChanged, value);
		}
		remove
		{
			backing_StateChanged = (StateChangedEventHandler)Delegate.Remove(backing_StateChanged, value);
		}
	}

	public override void _Ready()
	{
		_elric = GetNodeOrNull<Elric>(ElricPath);
		_bell = GetNodeOrNull<Bell>(BellPath);
		_column = GetNodeOrNull<MarchColumn>(ColumnPath);
		_plate = new StrikePlate
		{
			Name = (StringName)"StrikePlate"
		};
		AddChild(_plate, forceReadableName: false, InternalMode.Disabled);
		if (_elric != null)
		{
			_elric.SeatPlaced += OnSeatPlaced;
		}
		if (_bell != null)
		{
			_bell.Struck += OnStruck;
		}
		_plate.Fractured += OnFractured;
		Say("The bell keeps the Host. Every body on this street steps when it strikes.");
	}

	private void OnStruck(int index, float force)
	{
		_plate.Endure(force, SeatsBiting);
		if (State == Phase.Marching && _column != null && _column.LeadDepth() > HoldLine)
		{
			Lose();
		}
	}

	private void OnSeatPlaced(Vector3 pos)
	{
		if (_bell != null)
		{
			float phase = _bell.Phase;
			ShardSeat shardSeat = ShardSeat.Bed(GetParent(), pos, phase);
			_seats.Add(shardSeat);
			if (shardSeat.Bites)
			{
				_column?.AddSeat(pos, 4.2f, 0.62f);
				DefaultInterpolatedStringHandler defaultInterpolatedStringHandler = new DefaultInterpolatedStringHandler(59, 1);
				defaultInterpolatedStringHandler.AppendLiteral("Seated. The shard refuses the beat -- spacing falters. (");
				defaultInterpolatedStringHandler.AppendFormatted(SeatsBiting);
				defaultInterpolatedStringHandler.AppendLiteral("/5)");
				Say(defaultInterpolatedStringHandler.ToStringAndClear());
			}
			else if (shardSeat.ChokeIndex < 0)
			{
				Say("Open ground. Nothing here to pinch -- the march just flows around it.");
			}
			else
			{
				Say("It seats clean and does nothing. Perfect face -- wrong spine. Wrong beat.");
			}
		}
	}

	private void OnFractured()
	{
		if (State == Phase.Marching)
		{
			State = Phase.Fractured;
			Say("The strike-plate splits. New metal, old geometry -- it could not bear repetition.");
			Forge();
			EmitSignal(SignalName.StateChanged);
		}
	}

	private void Forge()
	{
		uint num = 2166136261u;
		foreach (ShardSeat item in from s in _seats
			where s.Bites
			orderby s.ChokeIndex
			select s)
		{
			num = SaltCrownSpec.Measure(num, item.ChokeIndex, Tolerances.PhaseBucket(item.ChokeIndex));
		}
		Crown = SaltCrownSpec.Unseal(num);
		State = Phase.Forged;
		Say("From the break, the failure mode. From the failure mode, a constraint.");
		Say("Not a crown. The opposite of one. It tastes like consequence.");
		EmitSignal(SignalName.StateChanged);
	}

	private void Lose()
	{
		State = Phase.Overrun;
		Say("The march reaches the city. The bell never had to work for it.");
		EmitSignal(SignalName.StateChanged);
	}

	private void Say(string line)
	{
		EmitSignal(SignalName.Announce, line);
	}

	[EditorBrowsable(EditorBrowsableState.Never)]
	internal static List<MethodInfo> GetGodotMethodList()
	{
		return new List<MethodInfo>(7)
		{
			new MethodInfo(MethodName._Ready, new PropertyInfo(Variant.Type.Nil, "", PropertyHint.None, "", PropertyUsageFlags.Default, exported: false), MethodFlags.Normal, null, null),
			new MethodInfo(MethodName.OnStruck, new PropertyInfo(Variant.Type.Nil, "", PropertyHint.None, "", PropertyUsageFlags.Default, exported: false), MethodFlags.Normal, new List<PropertyInfo>
			{
				new PropertyInfo(Variant.Type.Int, "index", PropertyHint.None, "", PropertyUsageFlags.Default, exported: false),
				new PropertyInfo(Variant.Type.Float, "force", PropertyHint.None, "", PropertyUsageFlags.Default, exported: false)
			}, null),
			new MethodInfo(MethodName.OnSeatPlaced, new PropertyInfo(Variant.Type.Nil, "", PropertyHint.None, "", PropertyUsageFlags.Default, exported: false), MethodFlags.Normal, new List<PropertyInfo>
			{
				new PropertyInfo(Variant.Type.Vector3, "pos", PropertyHint.None, "", PropertyUsageFlags.Default, exported: false)
			}, null),
			new MethodInfo(MethodName.OnFractured, new PropertyInfo(Variant.Type.Nil, "", PropertyHint.None, "", PropertyUsageFlags.Default, exported: false), MethodFlags.Normal, null, null),
			new MethodInfo(MethodName.Forge, new PropertyInfo(Variant.Type.Nil, "", PropertyHint.None, "", PropertyUsageFlags.Default, exported: false), MethodFlags.Normal, null, null),
			new MethodInfo(MethodName.Lose, new PropertyInfo(Variant.Type.Nil, "", PropertyHint.None, "", PropertyUsageFlags.Default, exported: false), MethodFlags.Normal, null, null),
			new MethodInfo(MethodName.Say, new PropertyInfo(Variant.Type.Nil, "", PropertyHint.None, "", PropertyUsageFlags.Default, exported: false), MethodFlags.Normal, new List<PropertyInfo>
			{
				new PropertyInfo(Variant.Type.String, "line", PropertyHint.None, "", PropertyUsageFlags.Default, exported: false)
			}, null)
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
		if (method == MethodName.OnStruck && args.Count == 2)
		{
			OnStruck(VariantUtils.ConvertTo<int>(in args[0]), VariantUtils.ConvertTo<float>(in args[1]));
			ret = default(godot_variant);
			return true;
		}
		if (method == MethodName.OnSeatPlaced && args.Count == 1)
		{
			OnSeatPlaced(VariantUtils.ConvertTo<Vector3>(in args[0]));
			ret = default(godot_variant);
			return true;
		}
		if (method == MethodName.OnFractured && args.Count == 0)
		{
			OnFractured();
			ret = default(godot_variant);
			return true;
		}
		if (method == MethodName.Forge && args.Count == 0)
		{
			Forge();
			ret = default(godot_variant);
			return true;
		}
		if (method == MethodName.Lose && args.Count == 0)
		{
			Lose();
			ret = default(godot_variant);
			return true;
		}
		if (method == MethodName.Say && args.Count == 1)
		{
			Say(VariantUtils.ConvertTo<string>(in args[0]));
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
		if (method == MethodName.OnStruck)
		{
			return true;
		}
		if (method == MethodName.OnSeatPlaced)
		{
			return true;
		}
		if (method == MethodName.OnFractured)
		{
			return true;
		}
		if (method == MethodName.Forge)
		{
			return true;
		}
		if (method == MethodName.Lose)
		{
			return true;
		}
		if (method == MethodName.Say)
		{
			return true;
		}
		return base.HasGodotClassMethod(in method);
	}

	[EditorBrowsable(EditorBrowsableState.Never)]
	protected override bool SetGodotClassPropertyValue(in godot_string_name name, in godot_variant value)
	{
		if (name == PropertyName.State)
		{
			State = VariantUtils.ConvertTo<Phase>(in value);
			return true;
		}
		if (name == PropertyName.Crown)
		{
			Crown = VariantUtils.ConvertTo<string>(in value);
			return true;
		}
		if (name == PropertyName.ElricPath)
		{
			ElricPath = VariantUtils.ConvertTo<NodePath>(in value);
			return true;
		}
		if (name == PropertyName.BellPath)
		{
			BellPath = VariantUtils.ConvertTo<NodePath>(in value);
			return true;
		}
		if (name == PropertyName.ColumnPath)
		{
			ColumnPath = VariantUtils.ConvertTo<NodePath>(in value);
			return true;
		}
		if (name == PropertyName.HoldLine)
		{
			HoldLine = VariantUtils.ConvertTo<float>(in value);
			return true;
		}
		if (name == PropertyName._elric)
		{
			_elric = VariantUtils.ConvertTo<Elric>(in value);
			return true;
		}
		if (name == PropertyName._bell)
		{
			_bell = VariantUtils.ConvertTo<Bell>(in value);
			return true;
		}
		if (name == PropertyName._column)
		{
			_column = VariantUtils.ConvertTo<MarchColumn>(in value);
			return true;
		}
		if (name == PropertyName._plate)
		{
			_plate = VariantUtils.ConvertTo<StrikePlate>(in value);
			return true;
		}
		return base.SetGodotClassPropertyValue(in name, in value);
	}

	[EditorBrowsable(EditorBrowsableState.Never)]
	protected override bool GetGodotClassPropertyValue(in godot_string_name name, out godot_variant value)
	{
		if (name == PropertyName.State)
		{
			Phase from = State;
			value = VariantUtils.CreateFrom(in from);
			return true;
		}
		if (name == PropertyName.Plate)
		{
			StrikePlate from2 = Plate;
			value = VariantUtils.CreateFrom(in from2);
			return true;
		}
		int from3;
		if (name == PropertyName.SeatsBiting)
		{
			from3 = SeatsBiting;
			value = VariantUtils.CreateFrom(in from3);
			return true;
		}
		if (name == PropertyName.SeatsPlaced)
		{
			from3 = SeatsPlaced;
			value = VariantUtils.CreateFrom(in from3);
			return true;
		}
		if (name == PropertyName.Crown)
		{
			string from4 = Crown;
			value = VariantUtils.CreateFrom(in from4);
			return true;
		}
		if (name == PropertyName.ElricPath)
		{
			value = VariantUtils.CreateFrom(in ElricPath);
			return true;
		}
		if (name == PropertyName.BellPath)
		{
			value = VariantUtils.CreateFrom(in BellPath);
			return true;
		}
		if (name == PropertyName.ColumnPath)
		{
			value = VariantUtils.CreateFrom(in ColumnPath);
			return true;
		}
		if (name == PropertyName.HoldLine)
		{
			value = VariantUtils.CreateFrom(in HoldLine);
			return true;
		}
		if (name == PropertyName._elric)
		{
			value = VariantUtils.CreateFrom(in _elric);
			return true;
		}
		if (name == PropertyName._bell)
		{
			value = VariantUtils.CreateFrom(in _bell);
			return true;
		}
		if (name == PropertyName._column)
		{
			value = VariantUtils.CreateFrom(in _column);
			return true;
		}
		if (name == PropertyName._plate)
		{
			value = VariantUtils.CreateFrom(in _plate);
			return true;
		}
		return base.GetGodotClassPropertyValue(in name, out value);
	}

	[EditorBrowsable(EditorBrowsableState.Never)]
	internal static List<PropertyInfo> GetGodotPropertyList()
	{
		return new List<PropertyInfo>
		{
			new PropertyInfo(Variant.Type.NodePath, PropertyName.ElricPath, PropertyHint.None, "", PropertyUsageFlags.Default | PropertyUsageFlags.ScriptVariable, exported: true),
			new PropertyInfo(Variant.Type.NodePath, PropertyName.BellPath, PropertyHint.None, "", PropertyUsageFlags.Default | PropertyUsageFlags.ScriptVariable, exported: true),
			new PropertyInfo(Variant.Type.NodePath, PropertyName.ColumnPath, PropertyHint.None, "", PropertyUsageFlags.Default | PropertyUsageFlags.ScriptVariable, exported: true),
			new PropertyInfo(Variant.Type.Float, PropertyName.HoldLine, PropertyHint.None, "", PropertyUsageFlags.Default | PropertyUsageFlags.ScriptVariable, exported: true),
			new PropertyInfo(Variant.Type.Object, PropertyName._elric, PropertyHint.None, "", PropertyUsageFlags.ScriptVariable, exported: false),
			new PropertyInfo(Variant.Type.Object, PropertyName._bell, PropertyHint.None, "", PropertyUsageFlags.ScriptVariable, exported: false),
			new PropertyInfo(Variant.Type.Object, PropertyName._column, PropertyHint.None, "", PropertyUsageFlags.ScriptVariable, exported: false),
			new PropertyInfo(Variant.Type.Object, PropertyName._plate, PropertyHint.None, "", PropertyUsageFlags.ScriptVariable, exported: false),
			new PropertyInfo(Variant.Type.Int, PropertyName.State, PropertyHint.None, "", PropertyUsageFlags.ScriptVariable, exported: false),
			new PropertyInfo(Variant.Type.Object, PropertyName.Plate, PropertyHint.None, "", PropertyUsageFlags.ScriptVariable, exported: false),
			new PropertyInfo(Variant.Type.Int, PropertyName.SeatsBiting, PropertyHint.None, "", PropertyUsageFlags.ScriptVariable, exported: false),
			new PropertyInfo(Variant.Type.Int, PropertyName.SeatsPlaced, PropertyHint.None, "", PropertyUsageFlags.ScriptVariable, exported: false),
			new PropertyInfo(Variant.Type.String, PropertyName.Crown, PropertyHint.None, "", PropertyUsageFlags.ScriptVariable, exported: false)
		};
	}

	[EditorBrowsable(EditorBrowsableState.Never)]
	protected override void SaveGodotObjectData(GodotSerializationInfo info)
	{
		base.SaveGodotObjectData(info);
		StringName state = PropertyName.State;
		Phase from = State;
		info.AddProperty(state, Variant.From(in from));
		StringName crown = PropertyName.Crown;
		string from2 = Crown;
		info.AddProperty(crown, Variant.From(in from2));
		info.AddProperty(PropertyName.ElricPath, Variant.From(in ElricPath));
		info.AddProperty(PropertyName.BellPath, Variant.From(in BellPath));
		info.AddProperty(PropertyName.ColumnPath, Variant.From(in ColumnPath));
		info.AddProperty(PropertyName.HoldLine, Variant.From(in HoldLine));
		info.AddProperty(PropertyName._elric, Variant.From(in _elric));
		info.AddProperty(PropertyName._bell, Variant.From(in _bell));
		info.AddProperty(PropertyName._column, Variant.From(in _column));
		info.AddProperty(PropertyName._plate, Variant.From(in _plate));
		info.AddSignalEventDelegate(SignalName.Announce, backing_Announce);
		info.AddSignalEventDelegate(SignalName.StateChanged, backing_StateChanged);
	}

	[EditorBrowsable(EditorBrowsableState.Never)]
	protected override void RestoreGodotObjectData(GodotSerializationInfo info)
	{
		base.RestoreGodotObjectData(info);
		if (info.TryGetProperty(PropertyName.State, out var value))
		{
			State = value.As<Phase>();
		}
		if (info.TryGetProperty(PropertyName.Crown, out var value2))
		{
			Crown = value2.As<string>();
		}
		if (info.TryGetProperty(PropertyName.ElricPath, out var value3))
		{
			ElricPath = value3.As<NodePath>();
		}
		if (info.TryGetProperty(PropertyName.BellPath, out var value4))
		{
			BellPath = value4.As<NodePath>();
		}
		if (info.TryGetProperty(PropertyName.ColumnPath, out var value5))
		{
			ColumnPath = value5.As<NodePath>();
		}
		if (info.TryGetProperty(PropertyName.HoldLine, out var value6))
		{
			HoldLine = value6.As<float>();
		}
		if (info.TryGetProperty(PropertyName._elric, out var value7))
		{
			_elric = value7.As<Elric>();
		}
		if (info.TryGetProperty(PropertyName._bell, out var value8))
		{
			_bell = value8.As<Bell>();
		}
		if (info.TryGetProperty(PropertyName._column, out var value9))
		{
			_column = value9.As<MarchColumn>();
		}
		if (info.TryGetProperty(PropertyName._plate, out var value10))
		{
			_plate = value10.As<StrikePlate>();
		}
		if (info.TryGetSignalEventDelegate<AnnounceEventHandler>(SignalName.Announce, out var value11))
		{
			backing_Announce = value11;
		}
		if (info.TryGetSignalEventDelegate<StateChangedEventHandler>(SignalName.StateChanged, out var value12))
		{
			backing_StateChanged = value12;
		}
	}

	[EditorBrowsable(EditorBrowsableState.Never)]
	internal static List<MethodInfo> GetGodotSignalList()
	{
		return new List<MethodInfo>(2)
		{
			new MethodInfo(SignalName.Announce, new PropertyInfo(Variant.Type.Nil, "", PropertyHint.None, "", PropertyUsageFlags.Default, exported: false), MethodFlags.Normal, new List<PropertyInfo>
			{
				new PropertyInfo(Variant.Type.String, "line", PropertyHint.None, "", PropertyUsageFlags.Default, exported: false)
			}, null),
			new MethodInfo(SignalName.StateChanged, new PropertyInfo(Variant.Type.Nil, "", PropertyHint.None, "", PropertyUsageFlags.Default, exported: false), MethodFlags.Normal, null, null)
		};
	}

	protected void EmitSignalAnnounce(string line)
	{
		StringName announce = SignalName.Announce;
		Variant reference = line;
		EmitSignal(announce, new ReadOnlySpan<Variant>(ref reference));
	}

	protected void EmitSignalStateChanged()
	{
		EmitSignal(SignalName.StateChanged, default(ReadOnlySpan<Variant>));
	}

	[EditorBrowsable(EditorBrowsableState.Never)]
	protected override void RaiseGodotClassSignalCallbacks(in godot_string_name signal, NativeVariantPtrArgs args)
	{
		if (signal == SignalName.Announce && args.Count == 1)
		{
			backing_Announce?.Invoke(VariantUtils.ConvertTo<string>(in args[0]));
		}
		else if (signal == SignalName.StateChanged && args.Count == 0)
		{
			backing_StateChanged?.Invoke();
		}
		else
		{
			base.RaiseGodotClassSignalCallbacks(in signal, args);
		}
	}

	[EditorBrowsable(EditorBrowsableState.Never)]
	protected override bool HasGodotClassSignal(in godot_string_name signal)
	{
		if (signal == SignalName.Announce)
		{
			return true;
		}
		if (signal == SignalName.StateChanged)
		{
			return true;
		}
		return base.HasGodotClassSignal(in signal);
	}
}
