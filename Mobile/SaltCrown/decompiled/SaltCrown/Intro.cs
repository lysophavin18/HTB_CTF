using System.Collections.Generic;
using System.ComponentModel;
using Godot;
using Godot.Bridge;
using Godot.NativeInterop;

namespace SaltCrown;

[ScriptPath("res://scripts/Intro.cs")]
public class Intro : CanvasLayer
{
	public new class MethodName : CanvasLayer.MethodName
	{
		public new static readonly StringName _Ready = (StringName)"_Ready";

		public static readonly StringName Line = (StringName)"Line";

		public new static readonly StringName _Process = (StringName)"_Process";

		public new static readonly StringName _Input = (StringName)"_Input";
	}

	public new class PropertyName : CanvasLayer.PropertyName
	{
		public static readonly StringName _root = (StringName)"_root";

		public static readonly StringName _t = (StringName)"_t";

		public static readonly StringName _dismissed = (StringName)"_dismissed";

		public static readonly StringName _prompt = (StringName)"_prompt";
	}

	public new class SignalName : CanvasLayer.SignalName
	{
	}

	private Control _root;

	private float _t;

	private bool _dismissed;

	private const string Title = "THE SALT CROWN";

	private static readonly string[] Body = new string[3] { "Place your 5 shards at the exact beat.", "", "You cannot fight them. They are already dead." };

	private const int BodySize = 22;

	private Label _prompt;

	public override void _Ready()
	{
		base.ProcessMode = ProcessModeEnum.Always;
		base.Layer = 100;
		GetTree().Paused = true;
		_root = new Control();
		_root.SetAnchorsPreset(Control.LayoutPreset.FullRect);
		_root.MouseFilter = Control.MouseFilterEnum.Stop;
		AddChild(_root, forceReadableName: false, InternalMode.Disabled);
		ColorRect colorRect = new ColorRect
		{
			Color = new Color(0.035f, 0.035f, 0.05f, 0.96f)
		};
		colorRect.SetAnchorsPreset(Control.LayoutPreset.FullRect);
		_root.AddChild(colorRect, forceReadableName: false, InternalMode.Disabled);
		VBoxContainer vBoxContainer = new VBoxContainer();
		vBoxContainer.SetAnchorsPreset(Control.LayoutPreset.FullRect);
		vBoxContainer.Alignment = BoxContainer.AlignmentMode.Center;
		vBoxContainer.AddThemeConstantOverride((StringName)"separation", 6);
		_root.AddChild(vBoxContainer, forceReadableName: false, InternalMode.Disabled);
		vBoxContainer.AddChild(Line("THE SALT CROWN", 44, new Color(0.98f, 0.84f, 0.52f)), forceReadableName: false, InternalMode.Disabled);
		vBoxContainer.AddChild(Line("", 20, Colors.White), forceReadableName: false, InternalMode.Disabled);
		string[] body = Body;
		foreach (string text in body)
		{
			vBoxContainer.AddChild(Line(text, 22, new Color(0.86f, 0.88f, 0.92f)), forceReadableName: false, InternalMode.Disabled);
		}
		vBoxContainer.AddChild(Line("", 20, Colors.White), forceReadableName: false, InternalMode.Disabled);
		vBoxContainer.AddChild(Line("MOVE: stick      PLACE: hold SEAT, stand still", 16, new Color(0.6f, 0.63f, 0.7f)), forceReadableName: false, InternalMode.Disabled);
		vBoxContainer.AddChild(Line("", 12, Colors.White), forceReadableName: false, InternalMode.Disabled);
		_prompt = Line("[ TAP TO BEGIN ]", 22, new Color(0.98f, 0.84f, 0.52f));
		vBoxContainer.AddChild(_prompt, forceReadableName: false, InternalMode.Disabled);
	}

	private static Label Line(string text, int size, Color c)
	{
		Label label = new Label();
		label.Text = text;
		label.HorizontalAlignment = HorizontalAlignment.Center;
		label.AddThemeFontSizeOverride((StringName)"font_size", size);
		label.AddThemeColorOverride((StringName)"font_color", c);
		return label;
	}

	public override void _Process(double delta)
	{
		if (_dismissed)
		{
			_root.Modulate = new Color(1f, 1f, 1f, Mathf.Max(0f, _root.Modulate.A - (float)delta * 2.6f));
			if (_root.Modulate.A <= 0.01f)
			{
				QueueFree();
			}
		}
		else
		{
			_t += (float)delta;
			if (_prompt != null)
			{
				_prompt.Modulate = new Color(1f, 1f, 1f, 0.55f + Mathf.Sin(_t * 3.2f) * 0.45f);
			}
		}
	}

	public override void _Input(InputEvent e)
	{
		if (!_dismissed && ((e is InputEventScreenTouch inputEventScreenTouch && inputEventScreenTouch.Pressed) || (e is InputEventMouseButton inputEventMouseButton && inputEventMouseButton.Pressed) || (e is InputEventKey inputEventKey && inputEventKey.Pressed)))
		{
			_dismissed = true;
			GetTree().Paused = false;
			GetViewport().SetInputAsHandled();
		}
	}

	[EditorBrowsable(EditorBrowsableState.Never)]
	internal static List<MethodInfo> GetGodotMethodList()
	{
		return new List<MethodInfo>(4)
		{
			new MethodInfo(MethodName._Ready, new PropertyInfo(Variant.Type.Nil, "", PropertyHint.None, "", PropertyUsageFlags.Default, exported: false), MethodFlags.Normal, null, null),
			new MethodInfo(MethodName.Line, new PropertyInfo(Variant.Type.Object, "", PropertyHint.None, "", PropertyUsageFlags.Default, new StringName("Label"), exported: false), MethodFlags.Normal | MethodFlags.Static, new List<PropertyInfo>
			{
				new PropertyInfo(Variant.Type.String, "text", PropertyHint.None, "", PropertyUsageFlags.Default, exported: false),
				new PropertyInfo(Variant.Type.Int, "size", PropertyHint.None, "", PropertyUsageFlags.Default, exported: false),
				new PropertyInfo(Variant.Type.Color, "c", PropertyHint.None, "", PropertyUsageFlags.Default, exported: false)
			}, null),
			new MethodInfo(MethodName._Process, new PropertyInfo(Variant.Type.Nil, "", PropertyHint.None, "", PropertyUsageFlags.Default, exported: false), MethodFlags.Normal, new List<PropertyInfo>
			{
				new PropertyInfo(Variant.Type.Float, "delta", PropertyHint.None, "", PropertyUsageFlags.Default, exported: false)
			}, null),
			new MethodInfo(MethodName._Input, new PropertyInfo(Variant.Type.Nil, "", PropertyHint.None, "", PropertyUsageFlags.Default, exported: false), MethodFlags.Normal, new List<PropertyInfo>
			{
				new PropertyInfo(Variant.Type.Object, "e", PropertyHint.None, "", PropertyUsageFlags.Default, new StringName("InputEvent"), exported: false)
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
		if (method == MethodName.Line && args.Count == 3)
		{
			Label from = Line(VariantUtils.ConvertTo<string>(in args[0]), VariantUtils.ConvertTo<int>(in args[1]), VariantUtils.ConvertTo<Color>(in args[2]));
			ret = VariantUtils.CreateFrom(in from);
			return true;
		}
		if (method == MethodName._Process && args.Count == 1)
		{
			_Process(VariantUtils.ConvertTo<double>(in args[0]));
			ret = default(godot_variant);
			return true;
		}
		if (method == MethodName._Input && args.Count == 1)
		{
			_Input(VariantUtils.ConvertTo<InputEvent>(in args[0]));
			ret = default(godot_variant);
			return true;
		}
		return base.InvokeGodotClassMethod(in method, args, out ret);
	}

	[EditorBrowsable(EditorBrowsableState.Never)]
	internal static bool InvokeGodotClassStaticMethod(in godot_string_name method, NativeVariantPtrArgs args, out godot_variant ret)
	{
		if (method == MethodName.Line && args.Count == 3)
		{
			Label from = Line(VariantUtils.ConvertTo<string>(in args[0]), VariantUtils.ConvertTo<int>(in args[1]), VariantUtils.ConvertTo<Color>(in args[2]));
			ret = VariantUtils.CreateFrom(in from);
			return true;
		}
		ret = default(godot_variant);
		return false;
	}

	[EditorBrowsable(EditorBrowsableState.Never)]
	protected override bool HasGodotClassMethod(in godot_string_name method)
	{
		if (method == MethodName._Ready)
		{
			return true;
		}
		if (method == MethodName.Line)
		{
			return true;
		}
		if (method == MethodName._Process)
		{
			return true;
		}
		if (method == MethodName._Input)
		{
			return true;
		}
		return base.HasGodotClassMethod(in method);
	}

	[EditorBrowsable(EditorBrowsableState.Never)]
	protected override bool SetGodotClassPropertyValue(in godot_string_name name, in godot_variant value)
	{
		if (name == PropertyName._root)
		{
			_root = VariantUtils.ConvertTo<Control>(in value);
			return true;
		}
		if (name == PropertyName._t)
		{
			_t = VariantUtils.ConvertTo<float>(in value);
			return true;
		}
		if (name == PropertyName._dismissed)
		{
			_dismissed = VariantUtils.ConvertTo<bool>(in value);
			return true;
		}
		if (name == PropertyName._prompt)
		{
			_prompt = VariantUtils.ConvertTo<Label>(in value);
			return true;
		}
		return base.SetGodotClassPropertyValue(in name, in value);
	}

	[EditorBrowsable(EditorBrowsableState.Never)]
	protected override bool GetGodotClassPropertyValue(in godot_string_name name, out godot_variant value)
	{
		if (name == PropertyName._root)
		{
			value = VariantUtils.CreateFrom(in _root);
			return true;
		}
		if (name == PropertyName._t)
		{
			value = VariantUtils.CreateFrom(in _t);
			return true;
		}
		if (name == PropertyName._dismissed)
		{
			value = VariantUtils.CreateFrom(in _dismissed);
			return true;
		}
		if (name == PropertyName._prompt)
		{
			value = VariantUtils.CreateFrom(in _prompt);
			return true;
		}
		return base.GetGodotClassPropertyValue(in name, out value);
	}

	[EditorBrowsable(EditorBrowsableState.Never)]
	internal static List<PropertyInfo> GetGodotPropertyList()
	{
		return new List<PropertyInfo>
		{
			new PropertyInfo(Variant.Type.Object, PropertyName._root, PropertyHint.None, "", PropertyUsageFlags.ScriptVariable, exported: false),
			new PropertyInfo(Variant.Type.Float, PropertyName._t, PropertyHint.None, "", PropertyUsageFlags.ScriptVariable, exported: false),
			new PropertyInfo(Variant.Type.Bool, PropertyName._dismissed, PropertyHint.None, "", PropertyUsageFlags.ScriptVariable, exported: false),
			new PropertyInfo(Variant.Type.Object, PropertyName._prompt, PropertyHint.None, "", PropertyUsageFlags.ScriptVariable, exported: false)
		};
	}

	[EditorBrowsable(EditorBrowsableState.Never)]
	protected override void SaveGodotObjectData(GodotSerializationInfo info)
	{
		base.SaveGodotObjectData(info);
		info.AddProperty(PropertyName._root, Variant.From(in _root));
		info.AddProperty(PropertyName._t, Variant.From(in _t));
		info.AddProperty(PropertyName._dismissed, Variant.From(in _dismissed));
		info.AddProperty(PropertyName._prompt, Variant.From(in _prompt));
	}

	[EditorBrowsable(EditorBrowsableState.Never)]
	protected override void RestoreGodotObjectData(GodotSerializationInfo info)
	{
		base.RestoreGodotObjectData(info);
		if (info.TryGetProperty(PropertyName._root, out var value))
		{
			_root = value.As<Control>();
		}
		if (info.TryGetProperty(PropertyName._t, out var value2))
		{
			_t = value2.As<float>();
		}
		if (info.TryGetProperty(PropertyName._dismissed, out var value3))
		{
			_dismissed = value3.As<bool>();
		}
		if (info.TryGetProperty(PropertyName._prompt, out var value4))
		{
			_prompt = value4.As<Label>();
		}
	}
}
