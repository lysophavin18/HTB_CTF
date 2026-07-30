using System;
using System.Collections.Generic;
using System.ComponentModel;
using Godot;
using Godot.Bridge;
using Godot.NativeInterop;
using SaltCrown.Art;

namespace SaltCrown;

[ScriptPath("res://scripts/Elric.cs")]
public class Elric : CharacterBody3D
{
	[Signal]
	public delegate void SeatPlacedEventHandler(Vector3 position);

	[Signal]
	public delegate void SeatingProgressEventHandler(float ratio);

	[Signal]
	public delegate void StockChangedEventHandler(int remaining);

	public new class MethodName : CharacterBody3D.MethodName
	{
		public new static readonly StringName _Ready = (StringName)"_Ready";

		public new static readonly StringName _PhysicsProcess = (StringName)"_PhysicsProcess";

		public static readonly StringName DriveBody = (StringName)"DriveBody";

		public static readonly StringName MoveDirectionFrom = (StringName)"MoveDirectionFrom";

		public static readonly StringName FaceMovement = (StringName)"FaceMovement";

		public static readonly StringName HandleSeating = (StringName)"HandleSeating";
	}

	public new class PropertyName : CharacterBody3D.PropertyName
	{
		public static readonly StringName IsSeating = (StringName)"IsSeating";

		public static readonly StringName WalkSpeed = (StringName)"WalkSpeed";

		public static readonly StringName SeatingSpeed = (StringName)"SeatingSpeed";

		public static readonly StringName Acceleration = (StringName)"Acceleration";

		public static readonly StringName TurnSpeed = (StringName)"TurnSpeed";

		public static readonly StringName SeatingDuration = (StringName)"SeatingDuration";

		public static readonly StringName SeatStock = (StringName)"SeatStock";

		public static readonly StringName _model = (StringName)"_model";

		public static readonly StringName _cameraPivot = (StringName)"_cameraPivot";

		public static readonly StringName _body = (StringName)"_body";

		public static readonly StringName _gravity = (StringName)"_gravity";

		public static readonly StringName _seatingProgress = (StringName)"_seatingProgress";

		public static readonly StringName _isSeating = (StringName)"_isSeating";

		public static readonly StringName _seatingBlend = (StringName)"_seatingBlend";
	}

	public new class SignalName : CharacterBody3D.SignalName
	{
		public static readonly StringName SeatPlaced = (StringName)"SeatPlaced";

		public static readonly StringName SeatingProgress = (StringName)"SeatingProgress";

		public static readonly StringName StockChanged = (StringName)"StockChanged";
	}

	[Export(PropertyHint.None, "")]
	public float WalkSpeed = 4.2f;

	[Export(PropertyHint.None, "")]
	public float SeatingSpeed;

	[Export(PropertyHint.None, "")]
	public float Acceleration = 14f;

	[Export(PropertyHint.None, "")]
	public float TurnSpeed = 11f;

	[Export(PropertyHint.None, "")]
	public float SeatingDuration = 0.55f;

	[Export(PropertyHint.None, "")]
	public int SeatStock = 5;

	private Node3D _model;

	private Node3D _cameraPivot;

	private ElricBody _body;

	private float _gravity;

	private float _seatingProgress;

	private bool _isSeating;

	private float _seatingBlend;

	private SeatPlacedEventHandler backing_SeatPlaced;

	private SeatingProgressEventHandler backing_SeatingProgress;

	private StockChangedEventHandler backing_StockChanged;

	public bool IsSeating => _isSeating;

	public event SeatPlacedEventHandler SeatPlaced
	{
		add
		{
			backing_SeatPlaced = (SeatPlacedEventHandler)Delegate.Combine(backing_SeatPlaced, value);
		}
		remove
		{
			backing_SeatPlaced = (SeatPlacedEventHandler)Delegate.Remove(backing_SeatPlaced, value);
		}
	}

	public event SeatingProgressEventHandler SeatingProgress
	{
		add
		{
			backing_SeatingProgress = (SeatingProgressEventHandler)Delegate.Combine(backing_SeatingProgress, value);
		}
		remove
		{
			backing_SeatingProgress = (SeatingProgressEventHandler)Delegate.Remove(backing_SeatingProgress, value);
		}
	}

	public event StockChangedEventHandler StockChanged
	{
		add
		{
			backing_StockChanged = (StockChangedEventHandler)Delegate.Combine(backing_StockChanged, value);
		}
		remove
		{
			backing_StockChanged = (StockChangedEventHandler)Delegate.Remove(backing_StockChanged, value);
		}
	}

	public override void _Ready()
	{
		_model = GetNodeOrNull<Node3D>((NodePath)"Model");
		_cameraPivot = GetNodeOrNull<Node3D>((NodePath)"CameraPivot");
		_gravity = (float)ProjectSettings.GetSetting("physics/3d/default_gravity", 9.8f);
		_body = new ElricBody
		{
			Name = (StringName)"Body"
		};
		_model?.AddChild(_body, forceReadableName: false, InternalMode.Disabled);
		EmitSignal(SignalName.StockChanged, SeatStock);
	}

	public override void _PhysicsProcess(double delta)
	{
		float num = (float)delta;
		Vector3 velocity = base.Velocity;
		if (!IsOnFloor())
		{
			velocity.Y -= _gravity * num;
		}
		else
		{
			velocity.Y = 0f;
		}
		Vector2 vector = Input.GetVector((StringName)"move_left", (StringName)"move_right", (StringName)"move_up", (StringName)"move_down");
		HandleSeating(vector, num);
		Vector3 vector2 = MoveDirectionFrom(vector);
		float num2 = (_isSeating ? SeatingSpeed : WalkSpeed);
		Vector3 vector3 = vector2 * num2;
		velocity.X = Mathf.MoveToward(velocity.X, vector3.X, Acceleration * num);
		velocity.Z = Mathf.MoveToward(velocity.Z, vector3.Z, Acceleration * num);
		base.Velocity = velocity;
		MoveAndSlide();
		FaceMovement(vector2, num);
		DriveBody(num);
	}

	private void DriveBody(float dt)
	{
		if (_body != null)
		{
			float num = new Vector2(base.Velocity.X, base.Velocity.Z).Length();
			_body.Gait = Mathf.Clamp(num / Mathf.Max(WalkSpeed, 0.001f), 0f, 1f);
			float to = (_isSeating ? 1f : 0f);
			_seatingBlend = Mathf.MoveToward(_seatingBlend, to, dt * 4f);
			_body.SeatingBlend = _seatingBlend;
		}
	}

	private Vector3 MoveDirectionFrom(Vector2 stick)
	{
		if (stick.LengthSquared() < 0.0001f)
		{
			return Vector3.Zero;
		}
		float angle = _cameraPivot?.GlobalRotation.Y ?? 0f;
		Vector3 result = new Vector3(stick.X, 0f, stick.Y).Rotated(Vector3.Up, angle);
		if (!(result.LengthSquared() > 1f))
		{
			return result;
		}
		return result.Normalized();
	}

	private void FaceMovement(Vector3 dir, float dt)
	{
		if (_model != null && !(dir.LengthSquared() < 0.0001f))
		{
			float to = Mathf.Atan2(dir.X, dir.Z);
			Vector3 rotation = _model.Rotation;
			rotation.Y = Mathf.LerpAngle(rotation.Y, to, TurnSpeed * dt);
			_model.Rotation = rotation;
		}
	}

	private void HandleSeating(Vector2 stick, float dt)
	{
		bool num = Input.IsActionPressed((StringName)"elric_seat") && SeatStock > 0;
		bool flag = stick.LengthSquared() > 0.04f;
		if (!num || flag)
		{
			if (_isSeating)
			{
				_isSeating = false;
				_seatingProgress = 0f;
				EmitSignal(SignalName.SeatingProgress, 0f);
			}
			return;
		}
		_isSeating = true;
		_seatingProgress += dt;
		EmitSignal(SignalName.SeatingProgress, Mathf.Clamp(_seatingProgress / SeatingDuration, 0f, 1f));
		if (_seatingProgress >= SeatingDuration)
		{
			_seatingProgress = 0f;
			_isSeating = false;
			SeatStock--;
			EmitSignal(SignalName.StockChanged, SeatStock);
			EmitSignal(SignalName.SeatPlaced, base.GlobalPosition);
			EmitSignal(SignalName.SeatingProgress, 0f);
		}
	}

	[EditorBrowsable(EditorBrowsableState.Never)]
	internal static List<MethodInfo> GetGodotMethodList()
	{
		return new List<MethodInfo>(6)
		{
			new MethodInfo(MethodName._Ready, new PropertyInfo(Variant.Type.Nil, "", PropertyHint.None, "", PropertyUsageFlags.Default, exported: false), MethodFlags.Normal, null, null),
			new MethodInfo(MethodName._PhysicsProcess, new PropertyInfo(Variant.Type.Nil, "", PropertyHint.None, "", PropertyUsageFlags.Default, exported: false), MethodFlags.Normal, new List<PropertyInfo>
			{
				new PropertyInfo(Variant.Type.Float, "delta", PropertyHint.None, "", PropertyUsageFlags.Default, exported: false)
			}, null),
			new MethodInfo(MethodName.DriveBody, new PropertyInfo(Variant.Type.Nil, "", PropertyHint.None, "", PropertyUsageFlags.Default, exported: false), MethodFlags.Normal, new List<PropertyInfo>
			{
				new PropertyInfo(Variant.Type.Float, "dt", PropertyHint.None, "", PropertyUsageFlags.Default, exported: false)
			}, null),
			new MethodInfo(MethodName.MoveDirectionFrom, new PropertyInfo(Variant.Type.Vector3, "", PropertyHint.None, "", PropertyUsageFlags.Default, exported: false), MethodFlags.Normal, new List<PropertyInfo>
			{
				new PropertyInfo(Variant.Type.Vector2, "stick", PropertyHint.None, "", PropertyUsageFlags.Default, exported: false)
			}, null),
			new MethodInfo(MethodName.FaceMovement, new PropertyInfo(Variant.Type.Nil, "", PropertyHint.None, "", PropertyUsageFlags.Default, exported: false), MethodFlags.Normal, new List<PropertyInfo>
			{
				new PropertyInfo(Variant.Type.Vector3, "dir", PropertyHint.None, "", PropertyUsageFlags.Default, exported: false),
				new PropertyInfo(Variant.Type.Float, "dt", PropertyHint.None, "", PropertyUsageFlags.Default, exported: false)
			}, null),
			new MethodInfo(MethodName.HandleSeating, new PropertyInfo(Variant.Type.Nil, "", PropertyHint.None, "", PropertyUsageFlags.Default, exported: false), MethodFlags.Normal, new List<PropertyInfo>
			{
				new PropertyInfo(Variant.Type.Vector2, "stick", PropertyHint.None, "", PropertyUsageFlags.Default, exported: false),
				new PropertyInfo(Variant.Type.Float, "dt", PropertyHint.None, "", PropertyUsageFlags.Default, exported: false)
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
		if (method == MethodName._PhysicsProcess && args.Count == 1)
		{
			_PhysicsProcess(VariantUtils.ConvertTo<double>(in args[0]));
			ret = default(godot_variant);
			return true;
		}
		if (method == MethodName.DriveBody && args.Count == 1)
		{
			DriveBody(VariantUtils.ConvertTo<float>(in args[0]));
			ret = default(godot_variant);
			return true;
		}
		if (method == MethodName.MoveDirectionFrom && args.Count == 1)
		{
			Vector3 from = MoveDirectionFrom(VariantUtils.ConvertTo<Vector2>(in args[0]));
			ret = VariantUtils.CreateFrom(in from);
			return true;
		}
		if (method == MethodName.FaceMovement && args.Count == 2)
		{
			FaceMovement(VariantUtils.ConvertTo<Vector3>(in args[0]), VariantUtils.ConvertTo<float>(in args[1]));
			ret = default(godot_variant);
			return true;
		}
		if (method == MethodName.HandleSeating && args.Count == 2)
		{
			HandleSeating(VariantUtils.ConvertTo<Vector2>(in args[0]), VariantUtils.ConvertTo<float>(in args[1]));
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
		if (method == MethodName._PhysicsProcess)
		{
			return true;
		}
		if (method == MethodName.DriveBody)
		{
			return true;
		}
		if (method == MethodName.MoveDirectionFrom)
		{
			return true;
		}
		if (method == MethodName.FaceMovement)
		{
			return true;
		}
		if (method == MethodName.HandleSeating)
		{
			return true;
		}
		return base.HasGodotClassMethod(in method);
	}

	[EditorBrowsable(EditorBrowsableState.Never)]
	protected override bool SetGodotClassPropertyValue(in godot_string_name name, in godot_variant value)
	{
		if (name == PropertyName.WalkSpeed)
		{
			WalkSpeed = VariantUtils.ConvertTo<float>(in value);
			return true;
		}
		if (name == PropertyName.SeatingSpeed)
		{
			SeatingSpeed = VariantUtils.ConvertTo<float>(in value);
			return true;
		}
		if (name == PropertyName.Acceleration)
		{
			Acceleration = VariantUtils.ConvertTo<float>(in value);
			return true;
		}
		if (name == PropertyName.TurnSpeed)
		{
			TurnSpeed = VariantUtils.ConvertTo<float>(in value);
			return true;
		}
		if (name == PropertyName.SeatingDuration)
		{
			SeatingDuration = VariantUtils.ConvertTo<float>(in value);
			return true;
		}
		if (name == PropertyName.SeatStock)
		{
			SeatStock = VariantUtils.ConvertTo<int>(in value);
			return true;
		}
		if (name == PropertyName._model)
		{
			_model = VariantUtils.ConvertTo<Node3D>(in value);
			return true;
		}
		if (name == PropertyName._cameraPivot)
		{
			_cameraPivot = VariantUtils.ConvertTo<Node3D>(in value);
			return true;
		}
		if (name == PropertyName._body)
		{
			_body = VariantUtils.ConvertTo<ElricBody>(in value);
			return true;
		}
		if (name == PropertyName._gravity)
		{
			_gravity = VariantUtils.ConvertTo<float>(in value);
			return true;
		}
		if (name == PropertyName._seatingProgress)
		{
			_seatingProgress = VariantUtils.ConvertTo<float>(in value);
			return true;
		}
		if (name == PropertyName._isSeating)
		{
			_isSeating = VariantUtils.ConvertTo<bool>(in value);
			return true;
		}
		if (name == PropertyName._seatingBlend)
		{
			_seatingBlend = VariantUtils.ConvertTo<float>(in value);
			return true;
		}
		return base.SetGodotClassPropertyValue(in name, in value);
	}

	[EditorBrowsable(EditorBrowsableState.Never)]
	protected override bool GetGodotClassPropertyValue(in godot_string_name name, out godot_variant value)
	{
		if (name == PropertyName.IsSeating)
		{
			bool from = IsSeating;
			value = VariantUtils.CreateFrom(in from);
			return true;
		}
		if (name == PropertyName.WalkSpeed)
		{
			value = VariantUtils.CreateFrom(in WalkSpeed);
			return true;
		}
		if (name == PropertyName.SeatingSpeed)
		{
			value = VariantUtils.CreateFrom(in SeatingSpeed);
			return true;
		}
		if (name == PropertyName.Acceleration)
		{
			value = VariantUtils.CreateFrom(in Acceleration);
			return true;
		}
		if (name == PropertyName.TurnSpeed)
		{
			value = VariantUtils.CreateFrom(in TurnSpeed);
			return true;
		}
		if (name == PropertyName.SeatingDuration)
		{
			value = VariantUtils.CreateFrom(in SeatingDuration);
			return true;
		}
		if (name == PropertyName.SeatStock)
		{
			value = VariantUtils.CreateFrom(in SeatStock);
			return true;
		}
		if (name == PropertyName._model)
		{
			value = VariantUtils.CreateFrom(in _model);
			return true;
		}
		if (name == PropertyName._cameraPivot)
		{
			value = VariantUtils.CreateFrom(in _cameraPivot);
			return true;
		}
		if (name == PropertyName._body)
		{
			value = VariantUtils.CreateFrom(in _body);
			return true;
		}
		if (name == PropertyName._gravity)
		{
			value = VariantUtils.CreateFrom(in _gravity);
			return true;
		}
		if (name == PropertyName._seatingProgress)
		{
			value = VariantUtils.CreateFrom(in _seatingProgress);
			return true;
		}
		if (name == PropertyName._isSeating)
		{
			value = VariantUtils.CreateFrom(in _isSeating);
			return true;
		}
		if (name == PropertyName._seatingBlend)
		{
			value = VariantUtils.CreateFrom(in _seatingBlend);
			return true;
		}
		return base.GetGodotClassPropertyValue(in name, out value);
	}

	[EditorBrowsable(EditorBrowsableState.Never)]
	internal static List<PropertyInfo> GetGodotPropertyList()
	{
		return new List<PropertyInfo>
		{
			new PropertyInfo(Variant.Type.Float, PropertyName.WalkSpeed, PropertyHint.None, "", PropertyUsageFlags.Default | PropertyUsageFlags.ScriptVariable, exported: true),
			new PropertyInfo(Variant.Type.Float, PropertyName.SeatingSpeed, PropertyHint.None, "", PropertyUsageFlags.Default | PropertyUsageFlags.ScriptVariable, exported: true),
			new PropertyInfo(Variant.Type.Float, PropertyName.Acceleration, PropertyHint.None, "", PropertyUsageFlags.Default | PropertyUsageFlags.ScriptVariable, exported: true),
			new PropertyInfo(Variant.Type.Float, PropertyName.TurnSpeed, PropertyHint.None, "", PropertyUsageFlags.Default | PropertyUsageFlags.ScriptVariable, exported: true),
			new PropertyInfo(Variant.Type.Float, PropertyName.SeatingDuration, PropertyHint.None, "", PropertyUsageFlags.Default | PropertyUsageFlags.ScriptVariable, exported: true),
			new PropertyInfo(Variant.Type.Int, PropertyName.SeatStock, PropertyHint.None, "", PropertyUsageFlags.Default | PropertyUsageFlags.ScriptVariable, exported: true),
			new PropertyInfo(Variant.Type.Object, PropertyName._model, PropertyHint.None, "", PropertyUsageFlags.ScriptVariable, exported: false),
			new PropertyInfo(Variant.Type.Object, PropertyName._cameraPivot, PropertyHint.None, "", PropertyUsageFlags.ScriptVariable, exported: false),
			new PropertyInfo(Variant.Type.Object, PropertyName._body, PropertyHint.None, "", PropertyUsageFlags.ScriptVariable, exported: false),
			new PropertyInfo(Variant.Type.Float, PropertyName._gravity, PropertyHint.None, "", PropertyUsageFlags.ScriptVariable, exported: false),
			new PropertyInfo(Variant.Type.Float, PropertyName._seatingProgress, PropertyHint.None, "", PropertyUsageFlags.ScriptVariable, exported: false),
			new PropertyInfo(Variant.Type.Bool, PropertyName._isSeating, PropertyHint.None, "", PropertyUsageFlags.ScriptVariable, exported: false),
			new PropertyInfo(Variant.Type.Float, PropertyName._seatingBlend, PropertyHint.None, "", PropertyUsageFlags.ScriptVariable, exported: false),
			new PropertyInfo(Variant.Type.Bool, PropertyName.IsSeating, PropertyHint.None, "", PropertyUsageFlags.ScriptVariable, exported: false)
		};
	}

	[EditorBrowsable(EditorBrowsableState.Never)]
	protected override void SaveGodotObjectData(GodotSerializationInfo info)
	{
		base.SaveGodotObjectData(info);
		info.AddProperty(PropertyName.WalkSpeed, Variant.From(in WalkSpeed));
		info.AddProperty(PropertyName.SeatingSpeed, Variant.From(in SeatingSpeed));
		info.AddProperty(PropertyName.Acceleration, Variant.From(in Acceleration));
		info.AddProperty(PropertyName.TurnSpeed, Variant.From(in TurnSpeed));
		info.AddProperty(PropertyName.SeatingDuration, Variant.From(in SeatingDuration));
		info.AddProperty(PropertyName.SeatStock, Variant.From(in SeatStock));
		info.AddProperty(PropertyName._model, Variant.From(in _model));
		info.AddProperty(PropertyName._cameraPivot, Variant.From(in _cameraPivot));
		info.AddProperty(PropertyName._body, Variant.From(in _body));
		info.AddProperty(PropertyName._gravity, Variant.From(in _gravity));
		info.AddProperty(PropertyName._seatingProgress, Variant.From(in _seatingProgress));
		info.AddProperty(PropertyName._isSeating, Variant.From(in _isSeating));
		info.AddProperty(PropertyName._seatingBlend, Variant.From(in _seatingBlend));
		info.AddSignalEventDelegate(SignalName.SeatPlaced, backing_SeatPlaced);
		info.AddSignalEventDelegate(SignalName.SeatingProgress, backing_SeatingProgress);
		info.AddSignalEventDelegate(SignalName.StockChanged, backing_StockChanged);
	}

	[EditorBrowsable(EditorBrowsableState.Never)]
	protected override void RestoreGodotObjectData(GodotSerializationInfo info)
	{
		base.RestoreGodotObjectData(info);
		if (info.TryGetProperty(PropertyName.WalkSpeed, out var value))
		{
			WalkSpeed = value.As<float>();
		}
		if (info.TryGetProperty(PropertyName.SeatingSpeed, out var value2))
		{
			SeatingSpeed = value2.As<float>();
		}
		if (info.TryGetProperty(PropertyName.Acceleration, out var value3))
		{
			Acceleration = value3.As<float>();
		}
		if (info.TryGetProperty(PropertyName.TurnSpeed, out var value4))
		{
			TurnSpeed = value4.As<float>();
		}
		if (info.TryGetProperty(PropertyName.SeatingDuration, out var value5))
		{
			SeatingDuration = value5.As<float>();
		}
		if (info.TryGetProperty(PropertyName.SeatStock, out var value6))
		{
			SeatStock = value6.As<int>();
		}
		if (info.TryGetProperty(PropertyName._model, out var value7))
		{
			_model = value7.As<Node3D>();
		}
		if (info.TryGetProperty(PropertyName._cameraPivot, out var value8))
		{
			_cameraPivot = value8.As<Node3D>();
		}
		if (info.TryGetProperty(PropertyName._body, out var value9))
		{
			_body = value9.As<ElricBody>();
		}
		if (info.TryGetProperty(PropertyName._gravity, out var value10))
		{
			_gravity = value10.As<float>();
		}
		if (info.TryGetProperty(PropertyName._seatingProgress, out var value11))
		{
			_seatingProgress = value11.As<float>();
		}
		if (info.TryGetProperty(PropertyName._isSeating, out var value12))
		{
			_isSeating = value12.As<bool>();
		}
		if (info.TryGetProperty(PropertyName._seatingBlend, out var value13))
		{
			_seatingBlend = value13.As<float>();
		}
		if (info.TryGetSignalEventDelegate<SeatPlacedEventHandler>(SignalName.SeatPlaced, out var value14))
		{
			backing_SeatPlaced = value14;
		}
		if (info.TryGetSignalEventDelegate<SeatingProgressEventHandler>(SignalName.SeatingProgress, out var value15))
		{
			backing_SeatingProgress = value15;
		}
		if (info.TryGetSignalEventDelegate<StockChangedEventHandler>(SignalName.StockChanged, out var value16))
		{
			backing_StockChanged = value16;
		}
	}

	[EditorBrowsable(EditorBrowsableState.Never)]
	internal static List<MethodInfo> GetGodotSignalList()
	{
		return new List<MethodInfo>(3)
		{
			new MethodInfo(SignalName.SeatPlaced, new PropertyInfo(Variant.Type.Nil, "", PropertyHint.None, "", PropertyUsageFlags.Default, exported: false), MethodFlags.Normal, new List<PropertyInfo>
			{
				new PropertyInfo(Variant.Type.Vector3, "position", PropertyHint.None, "", PropertyUsageFlags.Default, exported: false)
			}, null),
			new MethodInfo(SignalName.SeatingProgress, new PropertyInfo(Variant.Type.Nil, "", PropertyHint.None, "", PropertyUsageFlags.Default, exported: false), MethodFlags.Normal, new List<PropertyInfo>
			{
				new PropertyInfo(Variant.Type.Float, "ratio", PropertyHint.None, "", PropertyUsageFlags.Default, exported: false)
			}, null),
			new MethodInfo(SignalName.StockChanged, new PropertyInfo(Variant.Type.Nil, "", PropertyHint.None, "", PropertyUsageFlags.Default, exported: false), MethodFlags.Normal, new List<PropertyInfo>
			{
				new PropertyInfo(Variant.Type.Int, "remaining", PropertyHint.None, "", PropertyUsageFlags.Default, exported: false)
			}, null)
		};
	}

	protected void EmitSignalSeatPlaced(Vector3 position)
	{
		StringName seatPlaced = SignalName.SeatPlaced;
		Variant reference = position;
		EmitSignal(seatPlaced, new ReadOnlySpan<Variant>(ref reference));
	}

	protected void EmitSignalSeatingProgress(float ratio)
	{
		StringName seatingProgress = SignalName.SeatingProgress;
		Variant reference = ratio;
		EmitSignal(seatingProgress, new ReadOnlySpan<Variant>(ref reference));
	}

	protected void EmitSignalStockChanged(int remaining)
	{
		StringName stockChanged = SignalName.StockChanged;
		Variant reference = remaining;
		EmitSignal(stockChanged, new ReadOnlySpan<Variant>(ref reference));
	}

	[EditorBrowsable(EditorBrowsableState.Never)]
	protected override void RaiseGodotClassSignalCallbacks(in godot_string_name signal, NativeVariantPtrArgs args)
	{
		if (signal == SignalName.SeatPlaced && args.Count == 1)
		{
			backing_SeatPlaced?.Invoke(VariantUtils.ConvertTo<Vector3>(in args[0]));
		}
		else if (signal == SignalName.SeatingProgress && args.Count == 1)
		{
			backing_SeatingProgress?.Invoke(VariantUtils.ConvertTo<float>(in args[0]));
		}
		else if (signal == SignalName.StockChanged && args.Count == 1)
		{
			backing_StockChanged?.Invoke(VariantUtils.ConvertTo<int>(in args[0]));
		}
		else
		{
			base.RaiseGodotClassSignalCallbacks(in signal, args);
		}
	}

	[EditorBrowsable(EditorBrowsableState.Never)]
	protected override bool HasGodotClassSignal(in godot_string_name signal)
	{
		if (signal == SignalName.SeatPlaced)
		{
			return true;
		}
		if (signal == SignalName.SeatingProgress)
		{
			return true;
		}
		if (signal == SignalName.StockChanged)
		{
			return true;
		}
		return base.HasGodotClassSignal(in signal);
	}
}
