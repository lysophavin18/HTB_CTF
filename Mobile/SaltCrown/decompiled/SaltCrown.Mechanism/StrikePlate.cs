using System;
using System.Collections.Generic;
using System.ComponentModel;
using Godot;
using Godot.Bridge;
using Godot.NativeInterop;

namespace SaltCrown.Mechanism;

[ScriptPath("res://scripts/Mechanism/StrikePlate.cs")]
public class StrikePlate : Node
{
	[Signal]
	public delegate void FracturedEventHandler();

	[Signal]
	public delegate void StressedEventHandler(float fatigue, float ratio);

	public new class MethodName : Node.MethodName
	{
		public static readonly StringName Endure = (StringName)"Endure";
	}

	public new class PropertyName : Node.PropertyName
	{
		public static readonly StringName Fatigue = (StringName)"Fatigue";

		public static readonly StringName HasFractured = (StringName)"HasFractured";

		public static readonly StringName Cycles = (StringName)"Cycles";

		public static readonly StringName Ratio = (StringName)"Ratio";

		public static readonly StringName FractureThreshold = (StringName)"FractureThreshold";
	}

	public new class SignalName : Node.SignalName
	{
		public static readonly StringName Fractured = (StringName)"Fractured";

		public static readonly StringName Stressed = (StringName)"Stressed";
	}

	[Export(PropertyHint.None, "")]
	public float FractureThreshold = 100f;

	private FracturedEventHandler backing_Fractured;

	private StressedEventHandler backing_Stressed;

	public float Fatigue { get; private set; }

	public bool HasFractured { get; private set; }

	public int Cycles { get; private set; }

	public float Ratio => Mathf.Clamp(Fatigue / FractureThreshold, 0f, 1f);

	public event FracturedEventHandler Fractured
	{
		add
		{
			backing_Fractured = (FracturedEventHandler)Delegate.Combine(backing_Fractured, value);
		}
		remove
		{
			backing_Fractured = (FracturedEventHandler)Delegate.Remove(backing_Fractured, value);
		}
	}

	public event StressedEventHandler Stressed
	{
		add
		{
			backing_Stressed = (StressedEventHandler)Delegate.Combine(backing_Stressed, value);
		}
		remove
		{
			backing_Stressed = (StressedEventHandler)Delegate.Remove(backing_Stressed, value);
		}
	}

	public void Endure(float force, int bitingSeats)
	{
		if (!HasFractured)
		{
			Cycles++;
			float num = 1f + (float)bitingSeats * 0.85f;
			Fatigue += force * force * num;
			EmitSignal(SignalName.Stressed, Fatigue, Ratio);
			if (Fatigue >= FractureThreshold)
			{
				HasFractured = true;
				EmitSignal(SignalName.Fractured);
			}
		}
	}

	[EditorBrowsable(EditorBrowsableState.Never)]
	internal static List<MethodInfo> GetGodotMethodList()
	{
		return new List<MethodInfo>(1)
		{
			new MethodInfo(MethodName.Endure, new PropertyInfo(Variant.Type.Nil, "", PropertyHint.None, "", PropertyUsageFlags.Default, exported: false), MethodFlags.Normal, new List<PropertyInfo>
			{
				new PropertyInfo(Variant.Type.Float, "force", PropertyHint.None, "", PropertyUsageFlags.Default, exported: false),
				new PropertyInfo(Variant.Type.Int, "bitingSeats", PropertyHint.None, "", PropertyUsageFlags.Default, exported: false)
			}, null)
		};
	}

	[EditorBrowsable(EditorBrowsableState.Never)]
	protected override bool InvokeGodotClassMethod(in godot_string_name method, NativeVariantPtrArgs args, out godot_variant ret)
	{
		if (method == MethodName.Endure && args.Count == 2)
		{
			Endure(VariantUtils.ConvertTo<float>(in args[0]), VariantUtils.ConvertTo<int>(in args[1]));
			ret = default(godot_variant);
			return true;
		}
		return base.InvokeGodotClassMethod(in method, args, out ret);
	}

	[EditorBrowsable(EditorBrowsableState.Never)]
	protected override bool HasGodotClassMethod(in godot_string_name method)
	{
		if (method == MethodName.Endure)
		{
			return true;
		}
		return base.HasGodotClassMethod(in method);
	}

	[EditorBrowsable(EditorBrowsableState.Never)]
	protected override bool SetGodotClassPropertyValue(in godot_string_name name, in godot_variant value)
	{
		if (name == PropertyName.Fatigue)
		{
			Fatigue = VariantUtils.ConvertTo<float>(in value);
			return true;
		}
		if (name == PropertyName.HasFractured)
		{
			HasFractured = VariantUtils.ConvertTo<bool>(in value);
			return true;
		}
		if (name == PropertyName.Cycles)
		{
			Cycles = VariantUtils.ConvertTo<int>(in value);
			return true;
		}
		if (name == PropertyName.FractureThreshold)
		{
			FractureThreshold = VariantUtils.ConvertTo<float>(in value);
			return true;
		}
		return base.SetGodotClassPropertyValue(in name, in value);
	}

	[EditorBrowsable(EditorBrowsableState.Never)]
	protected override bool GetGodotClassPropertyValue(in godot_string_name name, out godot_variant value)
	{
		float from;
		if (name == PropertyName.Fatigue)
		{
			from = Fatigue;
			value = VariantUtils.CreateFrom(in from);
			return true;
		}
		if (name == PropertyName.HasFractured)
		{
			bool from2 = HasFractured;
			value = VariantUtils.CreateFrom(in from2);
			return true;
		}
		if (name == PropertyName.Cycles)
		{
			int from3 = Cycles;
			value = VariantUtils.CreateFrom(in from3);
			return true;
		}
		if (name == PropertyName.Ratio)
		{
			from = Ratio;
			value = VariantUtils.CreateFrom(in from);
			return true;
		}
		if (name == PropertyName.FractureThreshold)
		{
			value = VariantUtils.CreateFrom(in FractureThreshold);
			return true;
		}
		return base.GetGodotClassPropertyValue(in name, out value);
	}

	[EditorBrowsable(EditorBrowsableState.Never)]
	internal static List<PropertyInfo> GetGodotPropertyList()
	{
		return new List<PropertyInfo>
		{
			new PropertyInfo(Variant.Type.Float, PropertyName.FractureThreshold, PropertyHint.None, "", PropertyUsageFlags.Default | PropertyUsageFlags.ScriptVariable, exported: true),
			new PropertyInfo(Variant.Type.Float, PropertyName.Fatigue, PropertyHint.None, "", PropertyUsageFlags.ScriptVariable, exported: false),
			new PropertyInfo(Variant.Type.Bool, PropertyName.HasFractured, PropertyHint.None, "", PropertyUsageFlags.ScriptVariable, exported: false),
			new PropertyInfo(Variant.Type.Int, PropertyName.Cycles, PropertyHint.None, "", PropertyUsageFlags.ScriptVariable, exported: false),
			new PropertyInfo(Variant.Type.Float, PropertyName.Ratio, PropertyHint.None, "", PropertyUsageFlags.ScriptVariable, exported: false)
		};
	}

	[EditorBrowsable(EditorBrowsableState.Never)]
	protected override void SaveGodotObjectData(GodotSerializationInfo info)
	{
		base.SaveGodotObjectData(info);
		StringName fatigue = PropertyName.Fatigue;
		float from = Fatigue;
		info.AddProperty(fatigue, Variant.From(in from));
		StringName hasFractured = PropertyName.HasFractured;
		bool from2 = HasFractured;
		info.AddProperty(hasFractured, Variant.From(in from2));
		StringName cycles = PropertyName.Cycles;
		int from3 = Cycles;
		info.AddProperty(cycles, Variant.From(in from3));
		info.AddProperty(PropertyName.FractureThreshold, Variant.From(in FractureThreshold));
		info.AddSignalEventDelegate(SignalName.Fractured, backing_Fractured);
		info.AddSignalEventDelegate(SignalName.Stressed, backing_Stressed);
	}

	[EditorBrowsable(EditorBrowsableState.Never)]
	protected override void RestoreGodotObjectData(GodotSerializationInfo info)
	{
		base.RestoreGodotObjectData(info);
		if (info.TryGetProperty(PropertyName.Fatigue, out var value))
		{
			Fatigue = value.As<float>();
		}
		if (info.TryGetProperty(PropertyName.HasFractured, out var value2))
		{
			HasFractured = value2.As<bool>();
		}
		if (info.TryGetProperty(PropertyName.Cycles, out var value3))
		{
			Cycles = value3.As<int>();
		}
		if (info.TryGetProperty(PropertyName.FractureThreshold, out var value4))
		{
			FractureThreshold = value4.As<float>();
		}
		if (info.TryGetSignalEventDelegate<FracturedEventHandler>(SignalName.Fractured, out var value5))
		{
			backing_Fractured = value5;
		}
		if (info.TryGetSignalEventDelegate<StressedEventHandler>(SignalName.Stressed, out var value6))
		{
			backing_Stressed = value6;
		}
	}

	[EditorBrowsable(EditorBrowsableState.Never)]
	internal static List<MethodInfo> GetGodotSignalList()
	{
		return new List<MethodInfo>(2)
		{
			new MethodInfo(SignalName.Fractured, new PropertyInfo(Variant.Type.Nil, "", PropertyHint.None, "", PropertyUsageFlags.Default, exported: false), MethodFlags.Normal, null, null),
			new MethodInfo(SignalName.Stressed, new PropertyInfo(Variant.Type.Nil, "", PropertyHint.None, "", PropertyUsageFlags.Default, exported: false), MethodFlags.Normal, new List<PropertyInfo>
			{
				new PropertyInfo(Variant.Type.Float, "fatigue", PropertyHint.None, "", PropertyUsageFlags.Default, exported: false),
				new PropertyInfo(Variant.Type.Float, "ratio", PropertyHint.None, "", PropertyUsageFlags.Default, exported: false)
			}, null)
		};
	}

	protected void EmitSignalFractured()
	{
		EmitSignal(SignalName.Fractured, default(ReadOnlySpan<Variant>));
	}

	protected void EmitSignalStressed(float fatigue, float ratio)
	{
		StringName stressed = SignalName.Stressed;
		_003C_003Ey__InlineArray2<Variant> buffer = default(_003C_003Ey__InlineArray2<Variant>);
		_003CPrivateImplementationDetails_003E.InlineArrayElementRef<_003C_003Ey__InlineArray2<Variant>, Variant>(ref buffer, 0) = fatigue;
		_003CPrivateImplementationDetails_003E.InlineArrayElementRef<_003C_003Ey__InlineArray2<Variant>, Variant>(ref buffer, 1) = ratio;
		EmitSignal(stressed, _003CPrivateImplementationDetails_003E.InlineArrayAsReadOnlySpan<_003C_003Ey__InlineArray2<Variant>, Variant>(in buffer, 2));
	}

	[EditorBrowsable(EditorBrowsableState.Never)]
	protected override void RaiseGodotClassSignalCallbacks(in godot_string_name signal, NativeVariantPtrArgs args)
	{
		if (signal == SignalName.Fractured && args.Count == 0)
		{
			backing_Fractured?.Invoke();
		}
		else if (signal == SignalName.Stressed && args.Count == 2)
		{
			backing_Stressed?.Invoke(VariantUtils.ConvertTo<float>(in args[0]), VariantUtils.ConvertTo<float>(in args[1]));
		}
		else
		{
			base.RaiseGodotClassSignalCallbacks(in signal, args);
		}
	}

	[EditorBrowsable(EditorBrowsableState.Never)]
	protected override bool HasGodotClassSignal(in godot_string_name signal)
	{
		if (signal == SignalName.Fractured)
		{
			return true;
		}
		if (signal == SignalName.Stressed)
		{
			return true;
		}
		return base.HasGodotClassSignal(in signal);
	}
}
