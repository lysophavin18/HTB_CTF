using System.Collections.Generic;
using System.ComponentModel;
using System.Runtime.CompilerServices;
using Godot;
using Godot.Bridge;
using Godot.NativeInterop;

namespace SaltCrown;

[ScriptPath("res://scripts/Hud.cs")]
public class Hud : Control
{
	public new class MethodName : Control.MethodName
	{
		public new static readonly StringName _Ready = (StringName)"_Ready";

		public static readonly StringName BuildReadouts = (StringName)"BuildReadouts";

		public static readonly StringName BuildButtons = (StringName)"BuildButtons";

		public static readonly StringName TouchButton = (StringName)"TouchButton";

		public static readonly StringName Mono = (StringName)"Mono";

		public static readonly StringName Bar = (StringName)"Bar";

		public new static readonly StringName _Process = (StringName)"_Process";

		public static readonly StringName SetAction = (StringName)"SetAction";

		public static readonly StringName OnAnnounce = (StringName)"OnAnnounce";

		public static readonly StringName OnStateChanged = (StringName)"OnStateChanged";
	}

	public new class PropertyName : Control.PropertyName
	{
		public static readonly StringName DirectorPath = (StringName)"DirectorPath";

		public static readonly StringName BellPath = (StringName)"BellPath";

		public static readonly StringName ElricPath = (StringName)"ElricPath";

		public static readonly StringName _director = (StringName)"_director";

		public static readonly StringName _bell = (StringName)"_bell";

		public static readonly StringName _elric = (StringName)"_elric";

		public static readonly StringName _status = (StringName)"_status";

		public static readonly StringName _announce = (StringName)"_announce";

		public static readonly StringName _crown = (StringName)"_crown";

		public static readonly StringName _fatigue = (StringName)"_fatigue";

		public static readonly StringName _cohesion = (StringName)"_cohesion";

		public static readonly StringName _seating = (StringName)"_seating";

		public static readonly StringName _seatBtn = (StringName)"_seatBtn";

		public static readonly StringName _inspectBtn = (StringName)"_inspectBtn";

		public static readonly StringName _sight = (StringName)"_sight";

		public static readonly StringName _announceTimer = (StringName)"_announceTimer";
	}

	public new class SignalName : Control.SignalName
	{
	}

	[Export(PropertyHint.None, "")]
	public NodePath DirectorPath = (NodePath)"../../Director";

	[Export(PropertyHint.None, "")]
	public NodePath BellPath = (NodePath)"../../Bell";

	[Export(PropertyHint.None, "")]
	public NodePath ElricPath = (NodePath)"../../Elric";

	private Director _director;

	private Bell _bell;

	private Elric _elric;

	private Label _status;

	private Label _announce;

	private Label _crown;

	private ProgressBar _fatigue;

	private ProgressBar _cohesion;

	private ProgressBar _seating;

	private Button _seatBtn;

	private Button _inspectBtn;

	private Control _sight;

	private float _announceTimer;

	public override void _Ready()
	{
		_director = GetNodeOrNull<Director>(DirectorPath);
		_bell = GetNodeOrNull<Bell>(BellPath);
		_elric = GetNodeOrNull<Elric>(ElricPath);
		SetAnchorsPreset(LayoutPreset.FullRect);
		base.MouseFilter = MouseFilterEnum.Ignore;
		BuildReadouts();
		BuildButtons();
		if (_director != null)
		{
			_director.Announce += OnAnnounce;
			_director.StateChanged += OnStateChanged;
		}
		if (_elric == null)
		{
			return;
		}
		_elric.SeatingProgress += delegate(float r)
		{
			if (_seating != null)
			{
				_seating.Value = (double)r * 100.0;
				_seating.Visible = r > 0.01f;
			}
		};
		_elric.StockChanged += delegate(int n)
		{
			if (_seatBtn != null)
			{
				Button seatBtn = _seatBtn;
				DefaultInterpolatedStringHandler defaultInterpolatedStringHandler = new DefaultInterpolatedStringHandler(6, 1);
				defaultInterpolatedStringHandler.AppendLiteral("SEAT  ");
				defaultInterpolatedStringHandler.AppendFormatted(n);
				seatBtn.Text = defaultInterpolatedStringHandler.ToStringAndClear();
			}
		};
	}

	private void BuildReadouts()
	{
		VBoxContainer vBoxContainer = new VBoxContainer
		{
			Position = new Vector2(28f, 24f),
			CustomMinimumSize = new Vector2(360f, 0f)
		};
		AddChild(vBoxContainer, forceReadableName: false, InternalMode.Disabled);
		_status = Mono(20, new Color(0.85f, 0.86f, 0.9f));
		vBoxContainer.AddChild(_status, forceReadableName: false, InternalMode.Disabled);
		vBoxContainer.AddChild(Mono(13, new Color(0.75f, 0.6f, 0.45f), "STRIKE-PLATE LOAD"), forceReadableName: false, InternalMode.Disabled);
		_fatigue = Bar(new Color(0.95f, 0.42f, 0.18f));
		vBoxContainer.AddChild(_fatigue, forceReadableName: false, InternalMode.Disabled);
		vBoxContainer.AddChild(Mono(13, new Color(0.55f, 0.62f, 0.78f), "HOST COHESION"), forceReadableName: false, InternalMode.Disabled);
		_cohesion = Bar(new Color(0.45f, 0.72f, 0.9f));
		vBoxContainer.AddChild(_cohesion, forceReadableName: false, InternalMode.Disabled);
		_announce = Mono(15, new Color(0.9f, 0.82f, 0.62f));
		_announce.CustomMinimumSize = new Vector2(620f, 0f);
		_announce.AutowrapMode = TextServer.AutowrapMode.WordSmart;
		_announce.Position = new Vector2(28f, 210f);
		AddChild(_announce, forceReadableName: false, InternalMode.Disabled);
		_crown = Mono(22, new Color(0.6f, 0.95f, 1f));
		_crown.Position = new Vector2(28f, 300f);
		_crown.Visible = false;
		AddChild(_crown, forceReadableName: false, InternalMode.Disabled);
		_seating = new ProgressBar
		{
			Position = new Vector2(-90f, 60f),
			CustomMinimumSize = new Vector2(180f, 8f),
			ShowPercentage = false,
			Visible = false
		};
		_seating.SetAnchorsPreset(LayoutPreset.CenterTop);
		AddChild(_seating, forceReadableName: false, InternalMode.Disabled);
		_sight = new SightRing
		{
			Visible = false
		};
		_sight.SetAnchorsPreset(LayoutPreset.CenterBottom);
		_sight.Position = new Vector2(-90f, -300f);
		_sight.CustomMinimumSize = new Vector2(180f, 180f);
		AddChild(_sight, forceReadableName: false, InternalMode.Disabled);
	}

	private void BuildButtons()
	{
		_seatBtn = TouchButton("SEAT  5", new Vector2(-230f, -230f), 190f);
	}

	private Button TouchButton(string text, Vector2 offset, float size)
	{
		Button button = new Button
		{
			Text = text
		};
		button.SetAnchorsPreset(LayoutPreset.BottomRight);
		button.OffsetLeft = offset.X;
		button.OffsetTop = offset.Y;
		button.OffsetRight = offset.X + size;
		button.OffsetBottom = offset.Y + size;
		button.AddThemeFontSizeOverride((StringName)"font_size", 22);
		AddChild(button, forceReadableName: false, InternalMode.Disabled);
		return button;
	}

	private static Label Mono(int size, Color c, string text = "")
	{
		Label label = new Label();
		label.Text = text;
		label.AddThemeFontSizeOverride((StringName)"font_size", size);
		label.AddThemeColorOverride((StringName)"font_color", c);
		label.AddThemeColorOverride((StringName)"font_outline_color", new Color(0f, 0f, 0f, 0.85f));
		label.AddThemeConstantOverride((StringName)"outline_size", 5);
		return label;
	}

	private static ProgressBar Bar(Color c)
	{
		ProgressBar progressBar = new ProgressBar();
		progressBar.CustomMinimumSize = new Vector2(340f, 14f);
		progressBar.ShowPercentage = false;
		progressBar.MaxValue = 100.0;
		StyleBoxFlat stylebox = new StyleBoxFlat
		{
			BgColor = c
		};
		StyleBoxFlat stylebox2 = new StyleBoxFlat
		{
			BgColor = new Color(0.1f, 0.1f, 0.12f, 0.85f)
		};
		progressBar.AddThemeStyleboxOverride((StringName)"fill", stylebox);
		progressBar.AddThemeStyleboxOverride((StringName)"background", stylebox2);
		return progressBar;
	}

	public override void _Process(double delta)
	{
		if (_seatBtn != null)
		{
			SetAction("elric_seat", _seatBtn.ButtonPressed || (_seatBtn.IsHovered() && Input.IsMouseButtonPressed(MouseButton.Left)));
		}
		if (_sight is SightRing sightRing && _elric != null && _bell != null)
		{
			sightRing.Phase = _bell.Phase;
			sightRing.Update(_elric.GlobalPosition);
			_sight.Visible = sightRing.AtChoke;
		}
		if (_director?.Plate != null && _fatigue != null)
		{
			_fatigue.Value = (double)_director.Plate.Ratio * 100.0;
		}
		if (_bell != null && _cohesion != null)
		{
			_cohesion.Value = (double)_bell.Cohesion * 100.0;
		}
		if (_status != null && _director != null)
		{
			Label status = _status;
			DefaultInterpolatedStringHandler defaultInterpolatedStringHandler = new DefaultInterpolatedStringHandler(29, 2);
			defaultInterpolatedStringHandler.AppendLiteral("SEATS ");
			defaultInterpolatedStringHandler.AppendFormatted(_director.SeatsBiting);
			defaultInterpolatedStringHandler.AppendLiteral("/5 BITING   ·   CYCLES ");
			defaultInterpolatedStringHandler.AppendFormatted(_director.Plate?.Cycles ?? 0);
			status.Text = defaultInterpolatedStringHandler.ToStringAndClear();
		}
		if (_announceTimer > 0f)
		{
			_announceTimer -= (float)delta;
			if (_announceTimer <= 0f && _announce != null)
			{
				_announce.Text = "";
			}
		}
	}

	private static void SetAction(string action, bool pressed)
	{
		if (pressed && !Input.IsActionPressed((StringName)action))
		{
			Input.ActionPress((StringName)action);
		}
		else if (!pressed && Input.IsActionPressed((StringName)action))
		{
			Input.ActionRelease((StringName)action);
		}
	}

	private void OnAnnounce(string line)
	{
		if (_announce != null)
		{
			_announce.Text = line;
			_announceTimer = 5f;
		}
	}

	private void OnStateChanged()
	{
		if (_director != null)
		{
			if (_director.State == Director.Phase.Forged && _crown != null)
			{
				_crown.Visible = true;
				_crown.Text = "THE SALT CROWN\n" + _director.Crown;
			}
			else if (_director.State == Director.Phase.Overrun && _crown != null)
			{
				_crown.Visible = true;
				_crown.AddThemeColorOverride((StringName)"font_color", new Color(0.9f, 0.3f, 0.25f));
				_crown.Text = "OVERRUN\nThe bell never had to work for it.";
			}
		}
	}

	[EditorBrowsable(EditorBrowsableState.Never)]
	internal static List<MethodInfo> GetGodotMethodList()
	{
		return new List<MethodInfo>(10)
		{
			new MethodInfo(MethodName._Ready, new PropertyInfo(Variant.Type.Nil, "", PropertyHint.None, "", PropertyUsageFlags.Default, exported: false), MethodFlags.Normal, null, null),
			new MethodInfo(MethodName.BuildReadouts, new PropertyInfo(Variant.Type.Nil, "", PropertyHint.None, "", PropertyUsageFlags.Default, exported: false), MethodFlags.Normal, null, null),
			new MethodInfo(MethodName.BuildButtons, new PropertyInfo(Variant.Type.Nil, "", PropertyHint.None, "", PropertyUsageFlags.Default, exported: false), MethodFlags.Normal, null, null),
			new MethodInfo(MethodName.TouchButton, new PropertyInfo(Variant.Type.Object, "", PropertyHint.None, "", PropertyUsageFlags.Default, new StringName("Button"), exported: false), MethodFlags.Normal, new List<PropertyInfo>
			{
				new PropertyInfo(Variant.Type.String, "text", PropertyHint.None, "", PropertyUsageFlags.Default, exported: false),
				new PropertyInfo(Variant.Type.Vector2, "offset", PropertyHint.None, "", PropertyUsageFlags.Default, exported: false),
				new PropertyInfo(Variant.Type.Float, "size", PropertyHint.None, "", PropertyUsageFlags.Default, exported: false)
			}, null),
			new MethodInfo(MethodName.Mono, new PropertyInfo(Variant.Type.Object, "", PropertyHint.None, "", PropertyUsageFlags.Default, new StringName("Label"), exported: false), MethodFlags.Normal | MethodFlags.Static, new List<PropertyInfo>
			{
				new PropertyInfo(Variant.Type.Int, "size", PropertyHint.None, "", PropertyUsageFlags.Default, exported: false),
				new PropertyInfo(Variant.Type.Color, "c", PropertyHint.None, "", PropertyUsageFlags.Default, exported: false),
				new PropertyInfo(Variant.Type.String, "text", PropertyHint.None, "", PropertyUsageFlags.Default, exported: false)
			}, null),
			new MethodInfo(MethodName.Bar, new PropertyInfo(Variant.Type.Object, "", PropertyHint.None, "", PropertyUsageFlags.Default, new StringName("ProgressBar"), exported: false), MethodFlags.Normal | MethodFlags.Static, new List<PropertyInfo>
			{
				new PropertyInfo(Variant.Type.Color, "c", PropertyHint.None, "", PropertyUsageFlags.Default, exported: false)
			}, null),
			new MethodInfo(MethodName._Process, new PropertyInfo(Variant.Type.Nil, "", PropertyHint.None, "", PropertyUsageFlags.Default, exported: false), MethodFlags.Normal, new List<PropertyInfo>
			{
				new PropertyInfo(Variant.Type.Float, "delta", PropertyHint.None, "", PropertyUsageFlags.Default, exported: false)
			}, null),
			new MethodInfo(MethodName.SetAction, new PropertyInfo(Variant.Type.Nil, "", PropertyHint.None, "", PropertyUsageFlags.Default, exported: false), MethodFlags.Normal | MethodFlags.Static, new List<PropertyInfo>
			{
				new PropertyInfo(Variant.Type.String, "action", PropertyHint.None, "", PropertyUsageFlags.Default, exported: false),
				new PropertyInfo(Variant.Type.Bool, "pressed", PropertyHint.None, "", PropertyUsageFlags.Default, exported: false)
			}, null),
			new MethodInfo(MethodName.OnAnnounce, new PropertyInfo(Variant.Type.Nil, "", PropertyHint.None, "", PropertyUsageFlags.Default, exported: false), MethodFlags.Normal, new List<PropertyInfo>
			{
				new PropertyInfo(Variant.Type.String, "line", PropertyHint.None, "", PropertyUsageFlags.Default, exported: false)
			}, null),
			new MethodInfo(MethodName.OnStateChanged, new PropertyInfo(Variant.Type.Nil, "", PropertyHint.None, "", PropertyUsageFlags.Default, exported: false), MethodFlags.Normal, null, null)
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
		if (method == MethodName.BuildReadouts && args.Count == 0)
		{
			BuildReadouts();
			ret = default(godot_variant);
			return true;
		}
		if (method == MethodName.BuildButtons && args.Count == 0)
		{
			BuildButtons();
			ret = default(godot_variant);
			return true;
		}
		if (method == MethodName.TouchButton && args.Count == 3)
		{
			Button from = TouchButton(VariantUtils.ConvertTo<string>(in args[0]), VariantUtils.ConvertTo<Vector2>(in args[1]), VariantUtils.ConvertTo<float>(in args[2]));
			ret = VariantUtils.CreateFrom(in from);
			return true;
		}
		if (method == MethodName.Mono && args.Count == 3)
		{
			Label from2 = Mono(VariantUtils.ConvertTo<int>(in args[0]), VariantUtils.ConvertTo<Color>(in args[1]), VariantUtils.ConvertTo<string>(in args[2]));
			ret = VariantUtils.CreateFrom(in from2);
			return true;
		}
		if (method == MethodName.Bar && args.Count == 1)
		{
			ProgressBar from3 = Bar(VariantUtils.ConvertTo<Color>(in args[0]));
			ret = VariantUtils.CreateFrom(in from3);
			return true;
		}
		if (method == MethodName._Process && args.Count == 1)
		{
			_Process(VariantUtils.ConvertTo<double>(in args[0]));
			ret = default(godot_variant);
			return true;
		}
		if (method == MethodName.SetAction && args.Count == 2)
		{
			SetAction(VariantUtils.ConvertTo<string>(in args[0]), VariantUtils.ConvertTo<bool>(in args[1]));
			ret = default(godot_variant);
			return true;
		}
		if (method == MethodName.OnAnnounce && args.Count == 1)
		{
			OnAnnounce(VariantUtils.ConvertTo<string>(in args[0]));
			ret = default(godot_variant);
			return true;
		}
		if (method == MethodName.OnStateChanged && args.Count == 0)
		{
			OnStateChanged();
			ret = default(godot_variant);
			return true;
		}
		return base.InvokeGodotClassMethod(in method, args, out ret);
	}

	[EditorBrowsable(EditorBrowsableState.Never)]
	internal static bool InvokeGodotClassStaticMethod(in godot_string_name method, NativeVariantPtrArgs args, out godot_variant ret)
	{
		if (method == MethodName.Mono && args.Count == 3)
		{
			Label from = Mono(VariantUtils.ConvertTo<int>(in args[0]), VariantUtils.ConvertTo<Color>(in args[1]), VariantUtils.ConvertTo<string>(in args[2]));
			ret = VariantUtils.CreateFrom(in from);
			return true;
		}
		if (method == MethodName.Bar && args.Count == 1)
		{
			ProgressBar from2 = Bar(VariantUtils.ConvertTo<Color>(in args[0]));
			ret = VariantUtils.CreateFrom(in from2);
			return true;
		}
		if (method == MethodName.SetAction && args.Count == 2)
		{
			SetAction(VariantUtils.ConvertTo<string>(in args[0]), VariantUtils.ConvertTo<bool>(in args[1]));
			ret = default(godot_variant);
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
		if (method == MethodName.BuildReadouts)
		{
			return true;
		}
		if (method == MethodName.BuildButtons)
		{
			return true;
		}
		if (method == MethodName.TouchButton)
		{
			return true;
		}
		if (method == MethodName.Mono)
		{
			return true;
		}
		if (method == MethodName.Bar)
		{
			return true;
		}
		if (method == MethodName._Process)
		{
			return true;
		}
		if (method == MethodName.SetAction)
		{
			return true;
		}
		if (method == MethodName.OnAnnounce)
		{
			return true;
		}
		if (method == MethodName.OnStateChanged)
		{
			return true;
		}
		return base.HasGodotClassMethod(in method);
	}

	[EditorBrowsable(EditorBrowsableState.Never)]
	protected override bool SetGodotClassPropertyValue(in godot_string_name name, in godot_variant value)
	{
		if (name == PropertyName.DirectorPath)
		{
			DirectorPath = VariantUtils.ConvertTo<NodePath>(in value);
			return true;
		}
		if (name == PropertyName.BellPath)
		{
			BellPath = VariantUtils.ConvertTo<NodePath>(in value);
			return true;
		}
		if (name == PropertyName.ElricPath)
		{
			ElricPath = VariantUtils.ConvertTo<NodePath>(in value);
			return true;
		}
		if (name == PropertyName._director)
		{
			_director = VariantUtils.ConvertTo<Director>(in value);
			return true;
		}
		if (name == PropertyName._bell)
		{
			_bell = VariantUtils.ConvertTo<Bell>(in value);
			return true;
		}
		if (name == PropertyName._elric)
		{
			_elric = VariantUtils.ConvertTo<Elric>(in value);
			return true;
		}
		if (name == PropertyName._status)
		{
			_status = VariantUtils.ConvertTo<Label>(in value);
			return true;
		}
		if (name == PropertyName._announce)
		{
			_announce = VariantUtils.ConvertTo<Label>(in value);
			return true;
		}
		if (name == PropertyName._crown)
		{
			_crown = VariantUtils.ConvertTo<Label>(in value);
			return true;
		}
		if (name == PropertyName._fatigue)
		{
			_fatigue = VariantUtils.ConvertTo<ProgressBar>(in value);
			return true;
		}
		if (name == PropertyName._cohesion)
		{
			_cohesion = VariantUtils.ConvertTo<ProgressBar>(in value);
			return true;
		}
		if (name == PropertyName._seating)
		{
			_seating = VariantUtils.ConvertTo<ProgressBar>(in value);
			return true;
		}
		if (name == PropertyName._seatBtn)
		{
			_seatBtn = VariantUtils.ConvertTo<Button>(in value);
			return true;
		}
		if (name == PropertyName._inspectBtn)
		{
			_inspectBtn = VariantUtils.ConvertTo<Button>(in value);
			return true;
		}
		if (name == PropertyName._sight)
		{
			_sight = VariantUtils.ConvertTo<Control>(in value);
			return true;
		}
		if (name == PropertyName._announceTimer)
		{
			_announceTimer = VariantUtils.ConvertTo<float>(in value);
			return true;
		}
		return base.SetGodotClassPropertyValue(in name, in value);
	}

	[EditorBrowsable(EditorBrowsableState.Never)]
	protected override bool GetGodotClassPropertyValue(in godot_string_name name, out godot_variant value)
	{
		if (name == PropertyName.DirectorPath)
		{
			value = VariantUtils.CreateFrom(in DirectorPath);
			return true;
		}
		if (name == PropertyName.BellPath)
		{
			value = VariantUtils.CreateFrom(in BellPath);
			return true;
		}
		if (name == PropertyName.ElricPath)
		{
			value = VariantUtils.CreateFrom(in ElricPath);
			return true;
		}
		if (name == PropertyName._director)
		{
			value = VariantUtils.CreateFrom(in _director);
			return true;
		}
		if (name == PropertyName._bell)
		{
			value = VariantUtils.CreateFrom(in _bell);
			return true;
		}
		if (name == PropertyName._elric)
		{
			value = VariantUtils.CreateFrom(in _elric);
			return true;
		}
		if (name == PropertyName._status)
		{
			value = VariantUtils.CreateFrom(in _status);
			return true;
		}
		if (name == PropertyName._announce)
		{
			value = VariantUtils.CreateFrom(in _announce);
			return true;
		}
		if (name == PropertyName._crown)
		{
			value = VariantUtils.CreateFrom(in _crown);
			return true;
		}
		if (name == PropertyName._fatigue)
		{
			value = VariantUtils.CreateFrom(in _fatigue);
			return true;
		}
		if (name == PropertyName._cohesion)
		{
			value = VariantUtils.CreateFrom(in _cohesion);
			return true;
		}
		if (name == PropertyName._seating)
		{
			value = VariantUtils.CreateFrom(in _seating);
			return true;
		}
		if (name == PropertyName._seatBtn)
		{
			value = VariantUtils.CreateFrom(in _seatBtn);
			return true;
		}
		if (name == PropertyName._inspectBtn)
		{
			value = VariantUtils.CreateFrom(in _inspectBtn);
			return true;
		}
		if (name == PropertyName._sight)
		{
			value = VariantUtils.CreateFrom(in _sight);
			return true;
		}
		if (name == PropertyName._announceTimer)
		{
			value = VariantUtils.CreateFrom(in _announceTimer);
			return true;
		}
		return base.GetGodotClassPropertyValue(in name, out value);
	}

	[EditorBrowsable(EditorBrowsableState.Never)]
	internal static List<PropertyInfo> GetGodotPropertyList()
	{
		return new List<PropertyInfo>
		{
			new PropertyInfo(Variant.Type.NodePath, PropertyName.DirectorPath, PropertyHint.None, "", PropertyUsageFlags.Default | PropertyUsageFlags.ScriptVariable, exported: true),
			new PropertyInfo(Variant.Type.NodePath, PropertyName.BellPath, PropertyHint.None, "", PropertyUsageFlags.Default | PropertyUsageFlags.ScriptVariable, exported: true),
			new PropertyInfo(Variant.Type.NodePath, PropertyName.ElricPath, PropertyHint.None, "", PropertyUsageFlags.Default | PropertyUsageFlags.ScriptVariable, exported: true),
			new PropertyInfo(Variant.Type.Object, PropertyName._director, PropertyHint.None, "", PropertyUsageFlags.ScriptVariable, exported: false),
			new PropertyInfo(Variant.Type.Object, PropertyName._bell, PropertyHint.None, "", PropertyUsageFlags.ScriptVariable, exported: false),
			new PropertyInfo(Variant.Type.Object, PropertyName._elric, PropertyHint.None, "", PropertyUsageFlags.ScriptVariable, exported: false),
			new PropertyInfo(Variant.Type.Object, PropertyName._status, PropertyHint.None, "", PropertyUsageFlags.ScriptVariable, exported: false),
			new PropertyInfo(Variant.Type.Object, PropertyName._announce, PropertyHint.None, "", PropertyUsageFlags.ScriptVariable, exported: false),
			new PropertyInfo(Variant.Type.Object, PropertyName._crown, PropertyHint.None, "", PropertyUsageFlags.ScriptVariable, exported: false),
			new PropertyInfo(Variant.Type.Object, PropertyName._fatigue, PropertyHint.None, "", PropertyUsageFlags.ScriptVariable, exported: false),
			new PropertyInfo(Variant.Type.Object, PropertyName._cohesion, PropertyHint.None, "", PropertyUsageFlags.ScriptVariable, exported: false),
			new PropertyInfo(Variant.Type.Object, PropertyName._seating, PropertyHint.None, "", PropertyUsageFlags.ScriptVariable, exported: false),
			new PropertyInfo(Variant.Type.Object, PropertyName._seatBtn, PropertyHint.None, "", PropertyUsageFlags.ScriptVariable, exported: false),
			new PropertyInfo(Variant.Type.Object, PropertyName._inspectBtn, PropertyHint.None, "", PropertyUsageFlags.ScriptVariable, exported: false),
			new PropertyInfo(Variant.Type.Object, PropertyName._sight, PropertyHint.None, "", PropertyUsageFlags.ScriptVariable, exported: false),
			new PropertyInfo(Variant.Type.Float, PropertyName._announceTimer, PropertyHint.None, "", PropertyUsageFlags.ScriptVariable, exported: false)
		};
	}

	[EditorBrowsable(EditorBrowsableState.Never)]
	protected override void SaveGodotObjectData(GodotSerializationInfo info)
	{
		base.SaveGodotObjectData(info);
		info.AddProperty(PropertyName.DirectorPath, Variant.From(in DirectorPath));
		info.AddProperty(PropertyName.BellPath, Variant.From(in BellPath));
		info.AddProperty(PropertyName.ElricPath, Variant.From(in ElricPath));
		info.AddProperty(PropertyName._director, Variant.From(in _director));
		info.AddProperty(PropertyName._bell, Variant.From(in _bell));
		info.AddProperty(PropertyName._elric, Variant.From(in _elric));
		info.AddProperty(PropertyName._status, Variant.From(in _status));
		info.AddProperty(PropertyName._announce, Variant.From(in _announce));
		info.AddProperty(PropertyName._crown, Variant.From(in _crown));
		info.AddProperty(PropertyName._fatigue, Variant.From(in _fatigue));
		info.AddProperty(PropertyName._cohesion, Variant.From(in _cohesion));
		info.AddProperty(PropertyName._seating, Variant.From(in _seating));
		info.AddProperty(PropertyName._seatBtn, Variant.From(in _seatBtn));
		info.AddProperty(PropertyName._inspectBtn, Variant.From(in _inspectBtn));
		info.AddProperty(PropertyName._sight, Variant.From(in _sight));
		info.AddProperty(PropertyName._announceTimer, Variant.From(in _announceTimer));
	}

	[EditorBrowsable(EditorBrowsableState.Never)]
	protected override void RestoreGodotObjectData(GodotSerializationInfo info)
	{
		base.RestoreGodotObjectData(info);
		if (info.TryGetProperty(PropertyName.DirectorPath, out var value))
		{
			DirectorPath = value.As<NodePath>();
		}
		if (info.TryGetProperty(PropertyName.BellPath, out var value2))
		{
			BellPath = value2.As<NodePath>();
		}
		if (info.TryGetProperty(PropertyName.ElricPath, out var value3))
		{
			ElricPath = value3.As<NodePath>();
		}
		if (info.TryGetProperty(PropertyName._director, out var value4))
		{
			_director = value4.As<Director>();
		}
		if (info.TryGetProperty(PropertyName._bell, out var value5))
		{
			_bell = value5.As<Bell>();
		}
		if (info.TryGetProperty(PropertyName._elric, out var value6))
		{
			_elric = value6.As<Elric>();
		}
		if (info.TryGetProperty(PropertyName._status, out var value7))
		{
			_status = value7.As<Label>();
		}
		if (info.TryGetProperty(PropertyName._announce, out var value8))
		{
			_announce = value8.As<Label>();
		}
		if (info.TryGetProperty(PropertyName._crown, out var value9))
		{
			_crown = value9.As<Label>();
		}
		if (info.TryGetProperty(PropertyName._fatigue, out var value10))
		{
			_fatigue = value10.As<ProgressBar>();
		}
		if (info.TryGetProperty(PropertyName._cohesion, out var value11))
		{
			_cohesion = value11.As<ProgressBar>();
		}
		if (info.TryGetProperty(PropertyName._seating, out var value12))
		{
			_seating = value12.As<ProgressBar>();
		}
		if (info.TryGetProperty(PropertyName._seatBtn, out var value13))
		{
			_seatBtn = value13.As<Button>();
		}
		if (info.TryGetProperty(PropertyName._inspectBtn, out var value14))
		{
			_inspectBtn = value14.As<Button>();
		}
		if (info.TryGetProperty(PropertyName._sight, out var value15))
		{
			_sight = value15.As<Control>();
		}
		if (info.TryGetProperty(PropertyName._announceTimer, out var value16))
		{
			_announceTimer = value16.As<float>();
		}
	}
}
