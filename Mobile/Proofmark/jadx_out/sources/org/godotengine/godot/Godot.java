package org.godotengine.godot;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.ClipData;
import android.content.ClipboardManager;
import android.content.Context;
import android.content.DialogInterface;
import android.content.Intent;
import android.content.pm.PackageManager;
import android.content.res.Configuration;
import android.content.res.Resources;
import android.graphics.Color;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.Drawable;
import android.hardware.Sensor;
import android.hardware.SensorManager;
import android.os.Build;
import android.os.Looper;
import android.util.Log;
import android.util.TypedValue;
import android.view.View;
import android.view.ViewGroup;
import android.view.Window;
import android.widget.FrameLayout;
import androidx.core.graphics.ColorUtils;
import androidx.core.graphics.Insets;
import androidx.core.view.OnApplyWindowInsetsListener;
import androidx.core.view.ViewCompat;
import androidx.core.view.WindowCompat;
import androidx.core.view.WindowInsetsAnimationCompat;
import androidx.core.view.WindowInsetsCompat;
import androidx.core.view.WindowInsetsControllerCompat;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Collections;
import java.util.List;
import java.util.Set;
import java.util.concurrent.Callable;
import java.util.concurrent.FutureTask;
import java.util.concurrent.atomic.AtomicBoolean;
import java.util.concurrent.atomic.AtomicReference;
import kotlin.Lazy;
import kotlin.LazyKt;
import kotlin.Metadata;
import kotlin.collections.SetsKt;
import kotlin.enums.EnumEntries;
import kotlin.enums.EnumEntriesKt;
import kotlin.jvm.JvmStatic;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.StringsKt;
import org.godotengine.godot.input.GodotEditText;
import org.godotengine.godot.input.GodotInputHandler;
import org.godotengine.godot.io.FilePicker;
import org.godotengine.godot.io.StorageScope;
import org.godotengine.godot.io.directory.DirectoryAccessHandler;
import org.godotengine.godot.io.file.FileAccessHandler;
import org.godotengine.godot.nativeapi.GodotNativeBridge;
import org.godotengine.godot.plugin.AndroidRuntimePlugin;
import org.godotengine.godot.plugin.GodotPlugin;
import org.godotengine.godot.plugin.GodotPluginRegistry;
import org.godotengine.godot.tts.GodotTTS;
import org.godotengine.godot.utils.BenchmarkUtils;
import org.godotengine.godot.utils.GodotNetUtils;
import org.godotengine.godot.utils.PermissionsUtil;
import org.godotengine.godot.xr.XRMode;

/* JADX INFO: compiled from: Godot.kt */
/* JADX INFO: loaded from: classes7.dex */
@Metadata(d1 = {"\u0000\u0094\u0002\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0010\n\u0002\u0010\u000b\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010!\n\u0000\n\u0002\u0018\u0002\n\u0002\b\f\n\u0002\u0010\b\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0002\b\u0007\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010 \n\u0000\n\u0002\u0010\"\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\b\t\n\u0002\u0018\u0002\n\u0002\b\u000f\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u0011\n\u0000\n\u0002\u0010\u0015\n\u0002\b\u0013\n\u0002\u0018\u0002\n\u0002\b\u0018\u0018\u0000 Û\u00012\u00020\u0001:\u0004Û\u0001Ü\u0001B\u0011\b\u0002\u0012\u0006\u0010\u0002\u001a\u00020\u0003¢\u0006\u0004\b\u0004\u0010\u0005J\t\u0010\u0081\u0001\u001a\u00020.H\u0002J\u0007\u0010\u0082\u0001\u001a\u00020.J\n\u0010\u0083\u0001\u001a\u0005\u0018\u00010\u0084\u0001J5\u0010\u0085\u0001\u001a\u00020.2\t\u0010\u0086\u0001\u001a\u0004\u0018\u00010Q2\u000e\u0010\u0087\u0001\u001a\t\u0012\u0004\u0012\u00020I0\u0088\u00012\u0011\b\u0002\u0010\u0089\u0001\u001a\n\u0012\u0005\u0012\u00030\u008b\u00010\u008a\u0001J\u001e\u0010\u008c\u0001\u001a\u00030\u008d\u00012\u0007\u0010\u008e\u0001\u001a\u00020.2\t\b\u0002\u0010\u008f\u0001\u001a\u00020.H\u0007J\t\u0010\u0090\u0001\u001a\u00020pH\u0002J\u001e\u0010\u0091\u0001\u001a\u00030\u008d\u00012\u0007\u0010\u008e\u0001\u001a\u00020.2\t\b\u0002\u0010\u008f\u0001\u001a\u00020.H\u0007J\u0007\u0010\u0092\u0001\u001a\u00020.J\u0007\u0010\u0093\u0001\u001a\u00020.J\b\u0010\u0094\u0001\u001a\u00030\u008d\u0001J\u0013\u0010\u0095\u0001\u001a\u00020p2\b\u0010\u0096\u0001\u001a\u00030\u0097\u0001H\u0002J\u0011\u0010\u0098\u0001\u001a\u00030\u008d\u00012\u0007\u0010\u0099\u0001\u001a\u00020IJ\u001f\u0010\u009a\u0001\u001a\u0004\u0018\u00010v2\u0007\u0010\u0086\u0001\u001a\u00020Q2\t\b\u0002\u0010\u009b\u0001\u001a\u00020vH\u0007J\u0011\u0010\u009c\u0001\u001a\u00030\u008d\u00012\u0007\u0010\u0086\u0001\u001a\u00020QJ\u0011\u0010\u009d\u0001\u001a\u00030\u008d\u00012\u0007\u0010\u0086\u0001\u001a\u00020QJ\n\u0010\u009e\u0001\u001a\u00030\u008d\u0001H\u0002J\u0019\u0010\u009f\u0001\u001a\u00030\u008d\u00012\u0007\u0010 \u0001\u001a\u00020.H\u0000¢\u0006\u0003\b¡\u0001J\u0011\u0010¢\u0001\u001a\u00030\u008d\u00012\u0007\u0010\u0086\u0001\u001a\u00020QJ\u0011\u0010£\u0001\u001a\u00030\u008d\u00012\u0007\u0010\u0086\u0001\u001a\u00020QJ\u0010\u0010¤\u0001\u001a\u00030\u008d\u00012\u0006\u0010P\u001a\u00020QJ\u0012\u0010¥\u0001\u001a\u00030\u008d\u00012\b\u0010¦\u0001\u001a\u00030§\u0001J&\u0010¨\u0001\u001a\u00030\u008d\u00012\u0007\u0010©\u0001\u001a\u00020p2\u0007\u0010ª\u0001\u001a\u00020p2\n\u0010«\u0001\u001a\u0005\u0018\u00010¬\u0001J3\u0010\u00ad\u0001\u001a\u00030\u008d\u00012\u0007\u0010©\u0001\u001a\u00020p2\u0010\u0010®\u0001\u001a\u000b\u0012\u0006\u0012\u0004\u0018\u00010I0¯\u00012\b\u0010°\u0001\u001a\u00030±\u0001¢\u0006\u0003\u0010²\u0001J\u0010\u0010³\u0001\u001a\u00030\u008d\u0001H\u0000¢\u0006\u0003\b´\u0001J\u0010\u0010µ\u0001\u001a\u00030\u008d\u0001H\u0000¢\u0006\u0003\b¶\u0001J\u0010\u0010·\u0001\u001a\u00030\u008d\u0001H\u0000¢\u0006\u0003\b¸\u0001J)\u0010¹\u0001\u001a\u00030\u008d\u00012\t\b\u0001\u0010º\u0001\u001a\u00020p2\t\b\u0001\u0010»\u0001\u001a\u00020p2\t\u0010¼\u0001\u001a\u0004\u0018\u00010LJ)\u0010¹\u0001\u001a\u00030\u008d\u00012\u0007\u0010½\u0001\u001a\u00020I2\u0007\u0010¾\u0001\u001a\u00020I2\u000b\b\u0002\u0010¼\u0001\u001a\u0004\u0018\u00010LH\u0007J\u0011\u0010¿\u0001\u001a\u00030\u008d\u00012\u0007\u0010À\u0001\u001a\u00020LJ\u0011\u0010Á\u0001\u001a\u00030\u008d\u00012\u0007\u0010À\u0001\u001a\u00020LJ\t\u0010Â\u0001\u001a\u00020IH\u0002J\u0015\u0010Ã\u0001\u001a\u00020.2\n\u0010Ä\u0001\u001a\u0005\u0018\u00010Å\u0001H\u0002J\u0019\u0010Æ\u0001\u001a\u00030\u008d\u00012\u0007\u0010\u008e\u0001\u001a\u00020.H\u0000¢\u0006\u0003\bÇ\u0001J\t\u0010È\u0001\u001a\u00020.H\u0007J\t\u0010É\u0001\u001a\u00020IH\u0007J\u0015\u0010Ê\u0001\u001a\u00030\u008d\u00012\t\u0010Ë\u0001\u001a\u0004\u0018\u00010IH\u0007J\u0017\u0010Ì\u0001\u001a\u00030\u008d\u00012\u000b\b\u0002\u0010Í\u0001\u001a\u0004\u0018\u00010LH\u0007J\u0018\u0010Î\u0001\u001a\u00020.2\u0007\u0010Ï\u0001\u001a\u00020pH\u0000¢\u0006\u0003\bÐ\u0001J\b\u0010Ñ\u0001\u001a\u00030\u008d\u0001J\u0012\u0010Ò\u0001\u001a\u00020.2\t\u0010Ó\u0001\u001a\u0004\u0018\u00010IJ\u0007\u0010Ô\u0001\u001a\u00020.J\u0018\u0010Õ\u0001\u001a\r\u0012\u0006\u0012\u0004\u0018\u00010I\u0018\u00010¯\u0001¢\u0006\u0003\u0010Ö\u0001J\u0007\u0010×\u0001\u001a\u00020.J\u0007\u0010Ø\u0001\u001a\u00020.J\u0010\u0010Ù\u0001\u001a\u00020.2\u0007\u0010Ú\u0001\u001a\u00020IR\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0006\u0010\u0007R\u000e\u0010\b\u001a\u00020\tX\u0082\u0004¢\u0006\u0002\n\u0000R\u001d\u0010\n\u001a\u0004\u0018\u00010\u000b8BX\u0082\u0084\u0002¢\u0006\f\n\u0004\b\u000e\u0010\u000f\u001a\u0004\b\f\u0010\rR\u001d\u0010\u0010\u001a\u0004\u0018\u00010\u00118BX\u0082\u0084\u0002¢\u0006\f\n\u0004\b\u0014\u0010\u000f\u001a\u0004\b\u0012\u0010\u0013R\u001b\u0010\u0015\u001a\u00020\u00168@X\u0080\u0084\u0002¢\u0006\f\n\u0004\b\u0019\u0010\u000f\u001a\u0004\b\u0017\u0010\u0018R\u000e\u0010\u001a\u001a\u00020\u001bX\u0082\u0004¢\u0006\u0002\n\u0000R\u001d\u0010\u001c\u001a\u0004\u0018\u00010\u001d8BX\u0082\u0084\u0002¢\u0006\f\n\u0004\b \u0010\u000f\u001a\u0004\b\u001e\u0010\u001fR\u000e\u0010!\u001a\u00020\u001bX\u0082\u0004¢\u0006\u0002\n\u0000R\u001d\u0010\"\u001a\u0004\u0018\u00010\u001d8BX\u0082\u0084\u0002¢\u0006\f\n\u0004\b$\u0010\u000f\u001a\u0004\b#\u0010\u001fR\u000e\u0010%\u001a\u00020\u001bX\u0082\u0004¢\u0006\u0002\n\u0000R\u001d\u0010&\u001a\u0004\u0018\u00010\u001d8BX\u0082\u0084\u0002¢\u0006\f\n\u0004\b(\u0010\u000f\u001a\u0004\b'\u0010\u001fR\u000e\u0010)\u001a\u00020\u001bX\u0082\u0004¢\u0006\u0002\n\u0000R\u001d\u0010*\u001a\u0004\u0018\u00010\u001d8BX\u0082\u0084\u0002¢\u0006\f\n\u0004\b,\u0010\u000f\u001a\u0004\b+\u0010\u001fR\u001b\u0010-\u001a\u00020.8FX\u0086\u0084\u0002¢\u0006\f\n\u0004\b0\u0010\u000f\u001a\u0004\b-\u0010/R\u0011\u00101\u001a\u000202¢\u0006\b\n\u0000\u001a\u0004\b3\u00104R\u0011\u00105\u001a\u000206¢\u0006\b\n\u0000\u001a\u0004\b7\u00108R\u0011\u00109\u001a\u00020:¢\u0006\b\n\u0000\u001a\u0004\b;\u0010<R\u0011\u0010=\u001a\u00020>¢\u0006\b\n\u0000\u001a\u0004\b?\u0010@R\u0011\u0010A\u001a\u00020B¢\u0006\b\n\u0000\u001a\u0004\bC\u0010DR\u001c\u0010E\u001a\u0010\u0012\f\u0012\n G*\u0004\u0018\u00010.0.0FX\u0082\u0004¢\u0006\u0002\n\u0000R\u001c\u0010H\u001a\u0010\u0012\f\u0012\n G*\u0004\u0018\u00010I0I0FX\u0082\u0004¢\u0006\u0002\n\u0000R\u0014\u0010J\u001a\b\u0012\u0004\u0012\u00020L0KX\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010M\u001a\u00020.X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010N\u001a\u00020.X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010O\u001a\u00020.X\u0082\u000e¢\u0006\u0002\n\u0000R\u001c\u0010P\u001a\u0004\u0018\u00010QX\u0080\u000e¢\u0006\u000e\n\u0000\u001a\u0004\bR\u0010S\"\u0004\bT\u0010UR\u000e\u0010V\u001a\u00020.X\u0082\u000e¢\u0006\u0002\n\u0000R\u0014\u0010W\u001a\b\u0012\u0004\u0012\u00020X0KX\u0082\u0004¢\u0006\u0002\n\u0000R\u0011\u0010Y\u001a\u00020X8F¢\u0006\u0006\u001a\u0004\bZ\u0010[R\u0011\u0010\\\u001a\u00020]¢\u0006\b\n\u0000\u001a\u0004\b^\u0010_R\u0014\u0010`\u001a\b\u0012\u0004\u0012\u00020I0aX\u0082\u000e¢\u0006\u0002\n\u0000R\u001a\u0010b\u001a\u00020cX\u0080\u000e¢\u0006\u000e\n\u0000\u001a\u0004\bd\u0010e\"\u0004\bf\u0010gR\u000e\u0010h\u001a\u00020\u001bX\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010i\u001a\u00020\u001bX\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010j\u001a\u00020.X\u0082\u000e¢\u0006\u0002\n\u0000R\u001a\u0010k\u001a\u00020.X\u0080\u000e¢\u0006\u000e\n\u0000\u001a\u0004\bl\u0010/\"\u0004\bm\u0010nR\u000e\u0010o\u001a\u00020pX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010q\u001a\u00020pX\u0082\u000e¢\u0006\u0002\n\u0000R\u001e\u0010s\u001a\u00020.2\u0006\u0010r\u001a\u00020.@BX\u0086\u000e¢\u0006\b\n\u0000\u001a\u0004\bt\u0010/R\u001c\u0010u\u001a\u0004\u0018\u00010vX\u0080\u000e¢\u0006\u000e\n\u0000\u001a\u0004\bw\u0010x\"\u0004\by\u0010zR\u001d\u0010{\u001a\u0004\u0018\u00010|X\u0086\u000e¢\u0006\u000f\n\u0000\u001a\u0004\b}\u0010~\"\u0005\b\u007f\u0010\u0080\u0001¨\u0006Ý\u0001"}, d2 = {"Lorg/godotengine/godot/Godot;", "", "context", "Landroid/content/Context;", "<init>", "(Landroid/content/Context;)V", "getContext", "()Landroid/content/Context;", "godotNativeBridge", "Lorg/godotengine/godot/nativeapi/GodotNativeBridge;", "mSensorManager", "Landroid/hardware/SensorManager;", "getMSensorManager", "()Landroid/hardware/SensorManager;", "mSensorManager$delegate", "Lkotlin/Lazy;", "mClipboard", "Landroid/content/ClipboardManager;", "getMClipboard", "()Landroid/content/ClipboardManager;", "mClipboard$delegate", "pluginRegistry", "Lorg/godotengine/godot/plugin/GodotPluginRegistry;", "getPluginRegistry$lib_templateDebug", "()Lorg/godotengine/godot/plugin/GodotPluginRegistry;", "pluginRegistry$delegate", "accelerometerEnabled", "Ljava/util/concurrent/atomic/AtomicBoolean;", "mAccelerometer", "Landroid/hardware/Sensor;", "getMAccelerometer", "()Landroid/hardware/Sensor;", "mAccelerometer$delegate", "gravityEnabled", "mGravity", "getMGravity", "mGravity$delegate", "magnetometerEnabled", "mMagnetometer", "getMMagnetometer", "mMagnetometer$delegate", "gyroscopeEnabled", "mGyroscope", "getMGyroscope", "mGyroscope$delegate", "isXrRuntime", "", "()Z", "isXrRuntime$delegate", "tts", "Lorg/godotengine/godot/tts/GodotTTS;", "getTts", "()Lorg/godotengine/godot/tts/GodotTTS;", "directoryAccessHandler", "Lorg/godotengine/godot/io/directory/DirectoryAccessHandler;", "getDirectoryAccessHandler", "()Lorg/godotengine/godot/io/directory/DirectoryAccessHandler;", "fileAccessHandler", "Lorg/godotengine/godot/io/file/FileAccessHandler;", "getFileAccessHandler", "()Lorg/godotengine/godot/io/file/FileAccessHandler;", "netUtils", "Lorg/godotengine/godot/utils/GodotNetUtils;", "getNetUtils", "()Lorg/godotengine/godot/utils/GodotNetUtils;", "godotInputHandler", "Lorg/godotengine/godot/input/GodotInputHandler;", "getGodotInputHandler", "()Lorg/godotengine/godot/input/GodotInputHandler;", "hasClipboardCallable", "Ljava/util/concurrent/Callable;", "kotlin.jvm.PlatformType", "getClipboardCallable", "", "runOnTerminate", "Ljava/util/concurrent/atomic/AtomicReference;", "Ljava/lang/Runnable;", "nativeLayerInitializeCompleted", "nativeLayerSetupCompleted", "renderViewInitialized", "primaryHost", "Lorg/godotengine/godot/GodotHost;", "getPrimaryHost$lib_templateDebug", "()Lorg/godotengine/godot/GodotHost;", "setPrimaryHost$lib_templateDebug", "(Lorg/godotengine/godot/GodotHost;)V", "resumed", "_runStatus", "Lorg/godotengine/godot/Godot$RunStatus;", "runStatus", "getRunStatus", "()Lorg/godotengine/godot/Godot$RunStatus;", "io", "Lorg/godotengine/godot/GodotIO;", "getIo", "()Lorg/godotengine/godot/GodotIO;", "commandLine", "", "xrMode", "Lorg/godotengine/godot/xr/XRMode;", "getXrMode$lib_templateDebug", "()Lorg/godotengine/godot/xr/XRMode;", "setXrMode$lib_templateDebug", "(Lorg/godotengine/godot/xr/XRMode;)V", "useImmersive", "isEdgeToEdge", "useDebugOpengl", "darkMode", "getDarkMode$lib_templateDebug", "setDarkMode$lib_templateDebug", "(Z)V", "backgroundColor", "", "orientation", "value", "disableGodotSplash", "getDisableGodotSplash", "containerLayout", "Landroid/widget/FrameLayout;", "getContainerLayout$lib_templateDebug", "()Landroid/widget/FrameLayout;", "setContainerLayout$lib_templateDebug", "(Landroid/widget/FrameLayout;)V", "renderView", "Lorg/godotengine/godot/GodotRenderView;", "getRenderView", "()Lorg/godotengine/godot/GodotRenderView;", "setRenderView", "(Lorg/godotengine/godot/GodotRenderView;)V", "isNativeInitialized", "isInitialized", "getActivity", "Landroid/app/Activity;", "initEngine", "host", "commandLineParams", "", "hostPlugins", "", "Lorg/godotengine/godot/plugin/GodotPlugin;", "enableEdgeToEdge", "", "enabled", "override", "getInsetType", "enableImmersiveMode", "isInImmersiveMode", "isInEdgeToEdgeMode", "setSystemBarsAppearance", "getWindowBackgroundColor", "window", "Landroid/view/Window;", "setWindowColor", "colorStr", "onInitRenderView", "providedContainerLayout", "onStart", "onResume", "registerSensorsIfNeeded", "onPictureInPictureModeChanged", "isInPictureInPictureMode", "onPictureInPictureModeChanged$lib_templateDebug", "onPause", "onStop", "onDestroy", "onConfigurationChanged", "newConfig", "Landroid/content/res/Configuration;", "onActivityResult", "requestCode", "resultCode", "data", "Landroid/content/Intent;", "onRequestPermissionsResult", "permissions", "", "grantResults", "", "(I[Ljava/lang/String;[I)V", "onGodotSetupCompleted", "onGodotSetupCompleted$lib_templateDebug", "onGodotMainLoopStarted", "onGodotMainLoopStarted$lib_templateDebug", "onGodotTerminating", "onGodotTerminating$lib_templateDebug", "alert", "messageResId", "titleResId", "okCallback", "message", "title", "runOnRenderThread", "action", "runOnHostThread", "getNativeRenderer", "meetsVulkanRequirements", "packageManager", "Landroid/content/pm/PackageManager;", "setKeepScreenOn", "setKeepScreenOn$lib_templateDebug", "hasClipboard", "getClipboard", "setClipboard", "text", "destroyAndKillProcess", "destroyRunnable", "forceQuit", "instanceId", "forceQuit$lib_templateDebug", "onBackPressed", "requestPermission", "name", "requestPermissions", "getGrantedPermissions", "()[Ljava/lang/String;", "isEditorHint", "isProjectManagerHint", "hasFeature", "feature", "Companion", "RunStatus", "lib_templateDebug"}, k = 1, mv = {2, 1, 0}, xi = 48)
public final class Godot {
    private static final String EDITOR_FLAVOR = "editor";
    private static final long EXIT_RENDERER_TIMEOUT_IN_MS = 1500;
    private static volatile Godot INSTANCE = null;
    private static final String TEMPLATE_FLAVOR = "template";
    private final AtomicReference<RunStatus> _runStatus;
    private final AtomicBoolean accelerometerEnabled;
    private int backgroundColor;
    private List<String> commandLine;
    private FrameLayout containerLayout;
    private final Context context;
    private boolean darkMode;
    private final DirectoryAccessHandler directoryAccessHandler;
    private boolean disableGodotSplash;
    private final FileAccessHandler fileAccessHandler;
    private final Callable<String> getClipboardCallable;
    private final GodotInputHandler godotInputHandler;
    private final GodotNativeBridge godotNativeBridge;
    private final AtomicBoolean gravityEnabled;
    private final AtomicBoolean gyroscopeEnabled;
    private final Callable<Boolean> hasClipboardCallable;
    private final GodotIO io;
    private final AtomicBoolean isEdgeToEdge;

    /* JADX INFO: renamed from: isXrRuntime$delegate, reason: from kotlin metadata */
    private final Lazy isXrRuntime;

    /* JADX INFO: renamed from: mAccelerometer$delegate, reason: from kotlin metadata */
    private final Lazy mAccelerometer;

    /* JADX INFO: renamed from: mClipboard$delegate, reason: from kotlin metadata */
    private final Lazy mClipboard;

    /* JADX INFO: renamed from: mGravity$delegate, reason: from kotlin metadata */
    private final Lazy mGravity;

    /* JADX INFO: renamed from: mGyroscope$delegate, reason: from kotlin metadata */
    private final Lazy mGyroscope;

    /* JADX INFO: renamed from: mMagnetometer$delegate, reason: from kotlin metadata */
    private final Lazy mMagnetometer;

    /* JADX INFO: renamed from: mSensorManager$delegate, reason: from kotlin metadata */
    private final Lazy mSensorManager;
    private final AtomicBoolean magnetometerEnabled;
    private boolean nativeLayerInitializeCompleted;
    private boolean nativeLayerSetupCompleted;
    private final GodotNetUtils netUtils;
    private int orientation;

    /* JADX INFO: renamed from: pluginRegistry$delegate, reason: from kotlin metadata */
    private final Lazy pluginRegistry;
    private GodotHost primaryHost;
    private GodotRenderView renderView;
    private boolean renderViewInitialized;
    private boolean resumed;
    private final AtomicReference<Runnable> runOnTerminate;
    private final GodotTTS tts;
    private boolean useDebugOpengl;
    private final AtomicBoolean useImmersive;
    private XRMode xrMode;

    /* JADX INFO: renamed from: Companion, reason: from kotlin metadata */
    public static final Companion INSTANCE = new Companion(null);
    private static final String TAG = Godot.class.getSimpleName();

    public /* synthetic */ Godot(Context context, DefaultConstructorMarker defaultConstructorMarker) {
        this(context);
    }

    private Godot(Context context) {
        this.context = context;
        this.godotNativeBridge = new GodotNativeBridge(this);
        this.mSensorManager = LazyKt.lazy(new Function0() { // from class: org.godotengine.godot.Godot$$ExternalSyntheticLambda20
            @Override // kotlin.jvm.functions.Function0
            public final Object invoke() {
                return Godot.mSensorManager_delegate$lambda$0(this.f$0);
            }
        });
        this.mClipboard = LazyKt.lazy(new Function0() { // from class: org.godotengine.godot.Godot$$ExternalSyntheticLambda21
            @Override // kotlin.jvm.functions.Function0
            public final Object invoke() {
                return Godot.mClipboard_delegate$lambda$1(this.f$0);
            }
        });
        this.pluginRegistry = LazyKt.lazy(new Function0() { // from class: org.godotengine.godot.Godot$$ExternalSyntheticLambda22
            @Override // kotlin.jvm.functions.Function0
            public final Object invoke() {
                return GodotPluginRegistry.getPluginRegistry();
            }
        });
        this.accelerometerEnabled = new AtomicBoolean(false);
        this.mAccelerometer = LazyKt.lazy(new Function0() { // from class: org.godotengine.godot.Godot$$ExternalSyntheticLambda23
            @Override // kotlin.jvm.functions.Function0
            public final Object invoke() {
                return Godot.mAccelerometer_delegate$lambda$3(this.f$0);
            }
        });
        this.gravityEnabled = new AtomicBoolean(false);
        this.mGravity = LazyKt.lazy(new Function0() { // from class: org.godotengine.godot.Godot$$ExternalSyntheticLambda24
            @Override // kotlin.jvm.functions.Function0
            public final Object invoke() {
                return Godot.mGravity_delegate$lambda$4(this.f$0);
            }
        });
        this.magnetometerEnabled = new AtomicBoolean(false);
        this.mMagnetometer = LazyKt.lazy(new Function0() { // from class: org.godotengine.godot.Godot$$ExternalSyntheticLambda25
            @Override // kotlin.jvm.functions.Function0
            public final Object invoke() {
                return Godot.mMagnetometer_delegate$lambda$5(this.f$0);
            }
        });
        this.gyroscopeEnabled = new AtomicBoolean(false);
        this.mGyroscope = LazyKt.lazy(new Function0() { // from class: org.godotengine.godot.Godot$$ExternalSyntheticLambda26
            @Override // kotlin.jvm.functions.Function0
            public final Object invoke() {
                return Godot.mGyroscope_delegate$lambda$6(this.f$0);
            }
        });
        this.isXrRuntime = LazyKt.lazy(new Function0() { // from class: org.godotengine.godot.Godot$$ExternalSyntheticLambda1
            @Override // kotlin.jvm.functions.Function0
            public final Object invoke() {
                return Boolean.valueOf(Godot.isXrRuntime_delegate$lambda$7(this.f$0));
            }
        });
        this.tts = new GodotTTS(this.context);
        this.directoryAccessHandler = new DirectoryAccessHandler(this.context);
        this.fileAccessHandler = new FileAccessHandler(this.context);
        this.netUtils = new GodotNetUtils(this.context);
        this.godotInputHandler = new GodotInputHandler(this.context, this);
        this.hasClipboardCallable = new Callable() { // from class: org.godotengine.godot.Godot$$ExternalSyntheticLambda2
            @Override // java.util.concurrent.Callable
            public final Object call() {
                return Godot.hasClipboardCallable$lambda$8(this.f$0);
            }
        };
        this.getClipboardCallable = new Callable() { // from class: org.godotengine.godot.Godot$$ExternalSyntheticLambda3
            @Override // java.util.concurrent.Callable
            public final Object call() {
                return Godot.getClipboardCallable$lambda$9(this.f$0);
            }
        };
        this.runOnTerminate = new AtomicReference<>();
        this._runStatus = new AtomicReference<>(RunStatus.INITIALIZING);
        this.io = new GodotIO(this);
        this.commandLine = new ArrayList();
        this.xrMode = XRMode.REGULAR;
        this.useImmersive = new AtomicBoolean(false);
        this.isEdgeToEdge = new AtomicBoolean(false);
        this.backgroundColor = ViewCompat.MEASURED_STATE_MASK;
    }

    public final Context getContext() {
        return this.context;
    }

    /* JADX INFO: compiled from: Godot.kt */
    @Metadata(d1 = {"\u00002\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0010\u000e\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\t\n\u0002\b\u0003\n\u0002\u0010\u000b\n\u0002\b\u0004\b\u0086\u0003\u0018\u00002\u00020\u0001B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J\u0010\u0010\t\u001a\u00020\b2\u0006\u0010\n\u001a\u00020\u000bH\u0007J\r\u0010\u0010\u001a\u00020\u0011H\u0000¢\u0006\u0002\b\u0012J\r\u0010\u0013\u001a\u00020\u0011H\u0000¢\u0006\u0002\b\u0014R\u0016\u0010\u0004\u001a\n \u0006*\u0004\u0018\u00010\u00050\u0005X\u0082\u0004¢\u0006\u0002\n\u0000R\u0010\u0010\u0007\u001a\u0004\u0018\u00010\bX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\f\u001a\u00020\rX\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u000e\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u000f\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000¨\u0006\u0015"}, d2 = {"Lorg/godotengine/godot/Godot$Companion;", "", "<init>", "()V", "TAG", "", "kotlin.jvm.PlatformType", "INSTANCE", "Lorg/godotengine/godot/Godot;", "getInstance", "context", "Landroid/content/Context;", "EXIT_RENDERER_TIMEOUT_IN_MS", "", "EDITOR_FLAVOR", "TEMPLATE_FLAVOR", "isEditorBuild", "", "isEditorBuild$lib_templateDebug", "isTemplateBuild", "isTemplateBuild$lib_templateDebug", "lib_templateDebug"}, k = 1, mv = {2, 1, 0}, xi = 48)
    public static final class Companion {
        public /* synthetic */ Companion(DefaultConstructorMarker defaultConstructorMarker) {
            this();
        }

        private Companion() {
        }

        @JvmStatic
        public final Godot getInstance(Context context) {
            Godot it;
            Intrinsics.checkNotNullParameter(context, "context");
            Godot godot = Godot.INSTANCE;
            if (godot != null) {
                return godot;
            }
            synchronized (this) {
                it = Godot.INSTANCE;
                if (it == null) {
                    Context applicationContext = context.getApplicationContext();
                    Intrinsics.checkNotNullExpressionValue(applicationContext, "getApplicationContext(...)");
                    it = new Godot(applicationContext, null);
                    Companion companion = Godot.INSTANCE;
                    Godot.INSTANCE = it;
                }
            }
            return it;
        }

        public final boolean isEditorBuild$lib_templateDebug() {
            return false;
        }

        public final boolean isTemplateBuild$lib_templateDebug() {
            return true;
        }
    }

    @JvmStatic
    public static final Godot getInstance(Context context) {
        return INSTANCE.getInstance(context);
    }

    /* JADX INFO: compiled from: Godot.kt */
    @Metadata(d1 = {"\u0000\f\n\u0002\u0018\u0002\n\u0002\u0010\u0010\n\u0002\b\u0006\b\u0086\u0081\u0002\u0018\u00002\b\u0012\u0004\u0012\u00020\u00000\u0001B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003j\u0002\b\u0004j\u0002\b\u0005j\u0002\b\u0006¨\u0006\u0007"}, d2 = {"Lorg/godotengine/godot/Godot$RunStatus;", "", "<init>", "(Ljava/lang/String;I)V", "INITIALIZING", "STARTED", "TERMINATING", "lib_templateDebug"}, k = 1, mv = {2, 1, 0}, xi = 48)
    public enum RunStatus {
        INITIALIZING,
        STARTED,
        TERMINATING;

        private static final /* synthetic */ EnumEntries $ENTRIES = EnumEntriesKt.enumEntries($VALUES);

        public static EnumEntries<RunStatus> getEntries() {
            return $ENTRIES;
        }
    }

    private final SensorManager getMSensorManager() {
        return (SensorManager) this.mSensorManager.getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final SensorManager mSensorManager_delegate$lambda$0(Godot this$0) {
        Object systemService = this$0.context.getSystemService("sensor");
        if (systemService instanceof SensorManager) {
            return (SensorManager) systemService;
        }
        return null;
    }

    private final ClipboardManager getMClipboard() {
        return (ClipboardManager) this.mClipboard.getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final ClipboardManager mClipboard_delegate$lambda$1(Godot this$0) {
        Object systemService = this$0.context.getSystemService("clipboard");
        if (systemService instanceof ClipboardManager) {
            return (ClipboardManager) systemService;
        }
        return null;
    }

    public final GodotPluginRegistry getPluginRegistry$lib_templateDebug() {
        Object value = this.pluginRegistry.getValue();
        Intrinsics.checkNotNullExpressionValue(value, "getValue(...)");
        return (GodotPluginRegistry) value;
    }

    private final Sensor getMAccelerometer() {
        return (Sensor) this.mAccelerometer.getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Sensor mAccelerometer_delegate$lambda$3(Godot this$0) {
        SensorManager mSensorManager = this$0.getMSensorManager();
        if (mSensorManager != null) {
            return mSensorManager.getDefaultSensor(1);
        }
        return null;
    }

    private final Sensor getMGravity() {
        return (Sensor) this.mGravity.getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Sensor mGravity_delegate$lambda$4(Godot this$0) {
        SensorManager mSensorManager = this$0.getMSensorManager();
        if (mSensorManager != null) {
            return mSensorManager.getDefaultSensor(9);
        }
        return null;
    }

    private final Sensor getMMagnetometer() {
        return (Sensor) this.mMagnetometer.getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Sensor mMagnetometer_delegate$lambda$5(Godot this$0) {
        SensorManager mSensorManager = this$0.getMSensorManager();
        if (mSensorManager != null) {
            return mSensorManager.getDefaultSensor(2);
        }
        return null;
    }

    private final Sensor getMGyroscope() {
        return (Sensor) this.mGyroscope.getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Sensor mGyroscope_delegate$lambda$6(Godot this$0) {
        SensorManager mSensorManager = this$0.getMSensorManager();
        if (mSensorManager != null) {
            return mSensorManager.getDefaultSensor(4);
        }
        return null;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean isXrRuntime_delegate$lambda$7(Godot this$0) {
        return this$0.hasFeature("xr_runtime");
    }

    public final boolean isXrRuntime() {
        return ((Boolean) this.isXrRuntime.getValue()).booleanValue();
    }

    public final GodotTTS getTts() {
        return this.tts;
    }

    public final DirectoryAccessHandler getDirectoryAccessHandler() {
        return this.directoryAccessHandler;
    }

    public final FileAccessHandler getFileAccessHandler() {
        return this.fileAccessHandler;
    }

    public final GodotNetUtils getNetUtils() {
        return this.netUtils;
    }

    public final GodotInputHandler getGodotInputHandler() {
        return this.godotInputHandler;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Boolean hasClipboardCallable$lambda$8(Godot this$0) {
        ClipboardManager mClipboard = this$0.getMClipboard();
        boolean z = false;
        if (mClipboard != null && mClipboard.hasPrimaryClip()) {
            z = true;
        }
        return Boolean.valueOf(z);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final String getClipboardCallable$lambda$9(Godot this$0) {
        String string;
        ClipData.Item itemAt;
        ClipboardManager mClipboard = this$0.getMClipboard();
        CharSequence text = null;
        ClipData clipData = mClipboard != null ? mClipboard.getPrimaryClip() : null;
        if (clipData != null && (itemAt = clipData.getItemAt(0)) != null) {
            text = itemAt.getText();
        }
        return (text == null || (string = text.toString()) == null) ? "" : string;
    }

    /* JADX INFO: renamed from: getPrimaryHost$lib_templateDebug, reason: from getter */
    public final GodotHost getPrimaryHost() {
        return this.primaryHost;
    }

    public final void setPrimaryHost$lib_templateDebug(GodotHost godotHost) {
        this.primaryHost = godotHost;
    }

    public final RunStatus getRunStatus() {
        RunStatus runStatus = this._runStatus.get();
        Intrinsics.checkNotNullExpressionValue(runStatus, "get(...)");
        return runStatus;
    }

    public final GodotIO getIo() {
        return this.io;
    }

    /* JADX INFO: renamed from: getXrMode$lib_templateDebug, reason: from getter */
    public final XRMode getXrMode() {
        return this.xrMode;
    }

    public final void setXrMode$lib_templateDebug(XRMode xRMode) {
        Intrinsics.checkNotNullParameter(xRMode, "<set-?>");
        this.xrMode = xRMode;
    }

    /* JADX INFO: renamed from: getDarkMode$lib_templateDebug, reason: from getter */
    public final boolean getDarkMode() {
        return this.darkMode;
    }

    public final void setDarkMode$lib_templateDebug(boolean z) {
        this.darkMode = z;
    }

    public final boolean getDisableGodotSplash() {
        return this.disableGodotSplash;
    }

    /* JADX INFO: renamed from: getContainerLayout$lib_templateDebug, reason: from getter */
    public final FrameLayout getContainerLayout() {
        return this.containerLayout;
    }

    public final void setContainerLayout$lib_templateDebug(FrameLayout frameLayout) {
        this.containerLayout = frameLayout;
    }

    public final GodotRenderView getRenderView() {
        return this.renderView;
    }

    public final void setRenderView(GodotRenderView godotRenderView) {
        this.renderView = godotRenderView;
    }

    private final boolean isNativeInitialized() {
        return this.nativeLayerInitializeCompleted && this.nativeLayerSetupCompleted;
    }

    public final boolean isInitialized() {
        return this.primaryHost != null && isNativeInitialized() && this.renderViewInitialized;
    }

    public final Activity getActivity() {
        GodotHost godotHost = this.primaryHost;
        if (godotHost != null) {
            return godotHost.getActivity();
        }
        return null;
    }

    /* JADX WARN: Multi-variable type inference failed */
    public static /* synthetic */ boolean initEngine$default(Godot godot, GodotHost godotHost, List list, Set set, int i, Object obj) {
        if ((i & 4) != 0) {
            set = Collections.emptySet();
        }
        return godot.initEngine(godotHost, list, set);
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r10v13 */
    /* JADX WARN: Type inference failed for: r10v14 */
    /* JADX WARN: Type inference failed for: r10v15 */
    /* JADX WARN: Type inference failed for: r14v54, types: [java.util.concurrent.atomic.AtomicBoolean] */
    /* JADX WARN: Type inference failed for: r14v57, types: [java.util.concurrent.atomic.AtomicBoolean] */
    /* JADX WARN: Type inference failed for: r4v0 */
    /* JADX WARN: Type inference failed for: r4v2, types: [boolean, int] */
    /* JADX WARN: Type inference failed for: r4v38 */
    public final boolean initEngine(GodotHost host, List<String> commandLineParams, Set<? extends GodotPlugin> hostPlugins) {
        Intrinsics.checkNotNullParameter(commandLineParams, "commandLineParams");
        Intrinsics.checkNotNullParameter(hostPlugins, "hostPlugins");
        ?? r4 = 1;
        if (isNativeInitialized()) {
            Log.d(TAG, "Engine already initialized");
            return true;
        }
        Configuration config = this.context.getResources().getConfiguration();
        this.darkMode = (config.uiMode & 48) == 32;
        this.orientation = config.orientation;
        BenchmarkUtils.beginBenchmarkMeasure("Startup", "Godot::initEngine");
        try {
            this.primaryHost = host;
            this.commandLine.addAll(commandLineParams);
            Log.v(TAG, "Initializing Godot plugin registry");
            Set runtimePlugins = SetsKt.mutableSetOf(new AndroidRuntimePlugin(this));
            runtimePlugins.addAll(hostPlugins);
            GodotPluginRegistry.initializePluginRegistry(this, runtimePlugins);
            List<String> listUnmodifiableList = Collections.unmodifiableList(commandLineParams);
            for (GodotPlugin plugin : getPluginRegistry$lib_templateDebug().getAllPlugins()) {
                try {
                    List<String> commandLineParams2 = plugin.getCommandLineParams(listUnmodifiableList);
                    Intrinsics.checkNotNullExpressionValue(commandLineParams2, "getCommandLineParams(...)");
                    if (!Intrinsics.areEqual(commandLineParams2, listUnmodifiableList) && !commandLineParams2.isEmpty()) {
                        Log.d(TAG, "Received command line params from plugin " + plugin + ": " + commandLineParams2);
                        this.commandLine.addAll(commandLineParams2);
                    }
                } catch (Exception e) {
                    Log.e(TAG, "Unable to get command line params from plugin " + plugin, e);
                }
            }
            Log.v(TAG, "InitEngine with params: " + this.commandLine);
            List newArgs = new ArrayList();
            boolean useApkExpansion = false;
            int i = 0;
            while (i < this.commandLine.size()) {
                ?? r10 = i < this.commandLine.size() - r4 ? r4 : 0;
                if (Intrinsics.areEqual(this.commandLine.get(i), XRMode.REGULAR.cmdLineArg)) {
                    this.xrMode = XRMode.REGULAR;
                } else if (Intrinsics.areEqual(this.commandLine.get(i), XRMode.OPENXR.cmdLineArg)) {
                    this.xrMode = XRMode.OPENXR;
                } else if (Intrinsics.areEqual(this.commandLine.get(i), "--debug_opengl")) {
                    this.useDebugOpengl = r4;
                } else if (Intrinsics.areEqual(this.commandLine.get(i), "--edge_to_edge")) {
                    this.isEdgeToEdge.set(r4);
                } else if (Intrinsics.areEqual(this.commandLine.get(i), "--fullscreen")) {
                    this.useImmersive.set(r4);
                    newArgs.add(this.commandLine.get(i));
                } else if (r10 != 0 && Intrinsics.areEqual(this.commandLine.get(i), "--background_color")) {
                    setWindowColor(this.commandLine.get(i + 1));
                    i++;
                } else if (Intrinsics.areEqual(this.commandLine.get(i), "--disable_godot_splash")) {
                    this.disableGodotSplash = r4;
                } else if (Intrinsics.areEqual(this.commandLine.get(i), "--benchmark")) {
                    BenchmarkUtils.setUseBenchmark(r4);
                    newArgs.add(this.commandLine.get(i));
                } else if (r10 != 0 && Intrinsics.areEqual(this.commandLine.get(i), "--benchmark-file")) {
                    BenchmarkUtils.setUseBenchmark(r4);
                    newArgs.add(this.commandLine.get(i));
                    BenchmarkUtils.setBenchmarkFile(this.commandLine.get(i + 1));
                    newArgs.add(this.commandLine.get(i + 1));
                    i++;
                } else if (r10 != 0 && Intrinsics.areEqual(this.commandLine.get(i), "--main-pack")) {
                    newArgs.add(this.commandLine.get(i));
                    String mainPackPath = this.commandLine.get(i + 1);
                    newArgs.add(this.commandLine.get(i + 1));
                    StorageScope storageScope = this.fileAccessHandler.getStorageScopeIdentifier().identifyStorageScope(mainPackPath);
                    if (INSTANCE.isTemplateBuild$lib_templateDebug()) {
                        useApkExpansion = storageScope == StorageScope.APP;
                    }
                    i++;
                } else if (StringsKt.trim((CharSequence) this.commandLine.get(i)).toString().length() > 0) {
                    newArgs.add(this.commandLine.get(i));
                }
                r4 = 1;
                i++;
            }
            this.commandLine = newArgs.isEmpty() ? new ArrayList() : newArgs;
            if (!this.nativeLayerInitializeCompleted) {
                this.nativeLayerInitializeCompleted = GodotLib.initialize(this.godotNativeBridge, this.context.getAssets(), this.io, this.netUtils, this.directoryAccessHandler, this.fileAccessHandler, useApkExpansion);
                Log.v(TAG, "Godot native layer initialization completed: " + this.nativeLayerInitializeCompleted);
            }
            if (this.nativeLayerInitializeCompleted && !this.nativeLayerSetupCompleted) {
                Log.v(TAG, "Setting up native layer with params: " + this.commandLine);
                Collection $this$toTypedArray$iv = this.commandLine;
                this.nativeLayerSetupCompleted = GodotLib.setup((String[]) $this$toTypedArray$iv.toArray(new String[0]), this.tts);
                if (!this.nativeLayerSetupCompleted) {
                    throw new IllegalStateException("Unable to setup the Godot engine! Aborting...");
                }
                Log.v(TAG, "Godot native layer setup completed");
            }
            BenchmarkUtils.endBenchmarkMeasure$default("Startup", "Godot::initEngine", false, 4, null);
            return isNativeInitialized();
        } catch (Throwable th) {
            BenchmarkUtils.endBenchmarkMeasure$default("Startup", "Godot::initEngine", false, 4, null);
            throw th;
        }
    }

    public static /* synthetic */ void enableEdgeToEdge$default(Godot godot, boolean z, boolean z2, int i, Object obj) {
        if ((i & 2) != 0) {
            z2 = false;
        }
        godot.enableEdgeToEdge(z, z2);
    }

    public final void enableEdgeToEdge(boolean enabled, boolean override) {
        Window window;
        Activity activity = getActivity();
        if (activity == null || (window = activity.getWindow()) == null) {
            return;
        }
        if (!this.isEdgeToEdge.compareAndSet(!enabled, enabled) && !override) {
            return;
        }
        View rootView = window.getDecorView();
        Intrinsics.checkNotNullExpressionValue(rootView, "getDecorView(...)");
        WindowCompat.setDecorFitsSystemWindows(window, (this.isEdgeToEdge.get() || this.useImmersive.get()) ? false : true);
        if (enabled) {
            ViewCompat.setOnApplyWindowInsetsListener(rootView, null);
            rootView.setPadding(0, 0, 0, 0);
            if (Build.VERSION.SDK_INT < 30) {
                window.addFlags(67108864);
                window.addFlags(134217728);
                return;
            }
            return;
        }
        if (rootView.getRootWindowInsets() != null && !this.useImmersive.get()) {
            WindowInsetsCompat windowInsets = WindowInsetsCompat.toWindowInsetsCompat(rootView.getRootWindowInsets());
            Intrinsics.checkNotNullExpressionValue(windowInsets, "toWindowInsetsCompat(...)");
            Insets insets = windowInsets.getInsets(getInsetType());
            Intrinsics.checkNotNullExpressionValue(insets, "getInsets(...)");
            rootView.setPadding(insets.left, insets.top, insets.right, insets.bottom);
        }
        ViewCompat.setOnApplyWindowInsetsListener(rootView, new OnApplyWindowInsetsListener() { // from class: org.godotengine.godot.Godot$$ExternalSyntheticLambda5
            @Override // androidx.core.view.OnApplyWindowInsetsListener
            public final WindowInsetsCompat onApplyWindowInsets(View view, WindowInsetsCompat windowInsetsCompat) {
                return Godot.enableEdgeToEdge$lambda$11(this.f$0, view, windowInsetsCompat);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final WindowInsetsCompat enableEdgeToEdge$lambda$11(final Godot this$0, final View v, final WindowInsetsCompat insets) {
        Intrinsics.checkNotNullParameter(v, "v");
        Intrinsics.checkNotNullParameter(insets, "insets");
        v.post(new Runnable() { // from class: org.godotengine.godot.Godot$$ExternalSyntheticLambda16
            @Override // java.lang.Runnable
            public final void run() {
                Godot.enableEdgeToEdge$lambda$11$lambda$10(this.f$0, insets, v);
            }
        });
        return WindowInsetsCompat.CONSUMED;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void enableEdgeToEdge$lambda$11$lambda$10(Godot this$0, WindowInsetsCompat $insets, View $v) {
        if (this$0.useImmersive.get()) {
            if (INSTANCE.isEditorBuild$lib_templateDebug()) {
                Insets windowInsets = $insets.getInsets(WindowInsetsCompat.Type.displayCutout());
                Intrinsics.checkNotNullExpressionValue(windowInsets, "getInsets(...)");
                $v.setPadding(windowInsets.left, windowInsets.top, windowInsets.right, windowInsets.bottom);
                return;
            }
            $v.setPadding(0, 0, 0, 0);
            return;
        }
        Insets windowInsets2 = $insets.getInsets(this$0.getInsetType());
        Intrinsics.checkNotNullExpressionValue(windowInsets2, "getInsets(...)");
        $v.setPadding(windowInsets2.left, windowInsets2.top, windowInsets2.right, windowInsets2.bottom);
    }

    public final void enableEdgeToEdge(boolean enabled) {
        enableEdgeToEdge$default(this, enabled, false, 2, null);
    }

    private final int getInsetType() {
        if (!this.useImmersive.get() || INSTANCE.isEditorBuild$lib_templateDebug()) {
            return WindowInsetsCompat.Type.systemBars() | WindowInsetsCompat.Type.displayCutout();
        }
        return WindowInsetsCompat.Type.systemBars();
    }

    public static /* synthetic */ void enableImmersiveMode$default(Godot godot, boolean z, boolean z2, int i, Object obj) {
        if ((i & 2) != 0) {
            z2 = false;
        }
        godot.enableImmersiveMode(z, z2);
    }

    public final void enableImmersiveMode(boolean enabled, boolean override) {
        Window window;
        int types;
        Activity activity = getActivity();
        if (activity == null || (window = activity.getWindow()) == null) {
            return;
        }
        if (!this.useImmersive.compareAndSet(!enabled, enabled) && !override) {
            return;
        }
        boolean hasStatusBar = false;
        WindowCompat.setDecorFitsSystemWindows(window, (this.isEdgeToEdge.get() || this.useImmersive.get()) ? false : true);
        WindowInsetsControllerCompat controller = new WindowInsetsControllerCompat(window, window.getDecorView());
        if (enabled) {
            controller.hide(WindowInsetsCompat.Type.systemBars());
            controller.setSystemBarsBehavior(2);
            return;
        }
        TypedValue fullScreenThemeValue = new TypedValue();
        if (activity.getTheme().resolveAttribute(android.R.attr.windowFullscreen, fullScreenThemeValue, true) && fullScreenThemeValue.type == 18) {
            if (fullScreenThemeValue.data == 0) {
                hasStatusBar = true;
            }
        } else if (!INSTANCE.isEditorBuild$lib_templateDebug()) {
            hasStatusBar = true;
        }
        if (hasStatusBar) {
            types = WindowInsetsCompat.Type.navigationBars() | WindowInsetsCompat.Type.statusBars();
        } else {
            types = WindowInsetsCompat.Type.navigationBars();
        }
        controller.show(types);
    }

    public final void enableImmersiveMode(boolean enabled) {
        enableImmersiveMode$default(this, enabled, false, 2, null);
    }

    public final boolean isInImmersiveMode() {
        return this.useImmersive.get();
    }

    public final boolean isInEdgeToEdgeMode() {
        return this.isEdgeToEdge.get();
    }

    public final void setSystemBarsAppearance() {
        Window window;
        Activity activity = getActivity();
        if (activity == null || (window = activity.getWindow()) == null) {
            return;
        }
        boolean isLight = ColorUtils.calculateLuminance(getWindowBackgroundColor(window)) > 0.5d;
        WindowInsetsControllerCompat controller = new WindowInsetsControllerCompat(window, window.getDecorView());
        controller.setAppearanceLightNavigationBars(isLight);
        controller.setAppearanceLightStatusBars(isLight);
    }

    private final int getWindowBackgroundColor(Window window) {
        Drawable background = window.getDecorView().getBackground();
        if (background instanceof ColorDrawable) {
            return ((ColorDrawable) background).getColor();
        }
        return this.backgroundColor;
    }

    public final void setWindowColor(String colorStr) {
        Window window;
        final View decorView;
        Intrinsics.checkNotNullParameter(colorStr, "colorStr");
        try {
            final int color = Color.parseColor(colorStr);
            Activity activity = getActivity();
            if (activity != null && (window = activity.getWindow()) != null && (decorView = window.getDecorView()) != null) {
                runOnHostThread(new Runnable() { // from class: org.godotengine.godot.Godot$$ExternalSyntheticLambda0
                    @Override // java.lang.Runnable
                    public final void run() {
                        Godot.setWindowColor$lambda$12(decorView, color, this);
                    }
                });
            }
        } catch (IllegalArgumentException e) {
            Log.w(TAG, "Failed to parse background color: " + colorStr, e);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void setWindowColor$lambda$12(View $decorView, int $color, Godot this$0) {
        $decorView.setBackgroundColor($color);
        this$0.backgroundColor = $color;
        this$0.setSystemBarsAppearance();
    }

    public static /* synthetic */ FrameLayout onInitRenderView$default(Godot godot, GodotHost godotHost, FrameLayout frameLayout, int i, Object obj) {
        if ((i & 2) != 0) {
            frameLayout = new FrameLayout(godot.context);
        }
        return godot.onInitRenderView(godotHost, frameLayout);
    }

    public final FrameLayout onInitRenderView(GodotHost host, FrameLayout providedContainerLayout) {
        Object obj;
        ViewGroup.LayoutParams layoutParams;
        boolean z;
        FrameLayout topView;
        Object obj2;
        Window window;
        Window window2;
        Intrinsics.checkNotNullParameter(host, "host");
        Intrinsics.checkNotNullParameter(providedContainerLayout, "providedContainerLayout");
        if (!isNativeInitialized()) {
            throw new IllegalStateException("initEngine(...) must be invoked successfully prior to initializing the render view");
        }
        BenchmarkUtils.beginBenchmarkMeasure("Startup", "Godot::onInitRenderView");
        Log.v(TAG, "OnInitRenderView: " + host);
        try {
            this.primaryHost = host;
            Activity activity = getActivity();
            if (activity != null && (window2 = activity.getWindow()) != null) {
                window2.addFlags(2097152);
            }
            if (this.containerLayout != null) {
                if (!this.renderViewInitialized) {
                    throw new AssertionError("Assertion failed");
                }
                FrameLayout frameLayout = this.containerLayout;
                if (!this.renderViewInitialized) {
                    FrameLayout frameLayout2 = this.containerLayout;
                    if (frameLayout2 != null) {
                        frameLayout2.removeAllViews();
                    }
                    this.containerLayout = null;
                }
                BenchmarkUtils.endBenchmarkMeasure$default("Startup", "Godot::onInitRenderView", false, 4, null);
                return frameLayout;
            }
            this.containerLayout = providedContainerLayout;
            FrameLayout frameLayout3 = this.containerLayout;
            if (frameLayout3 != null) {
                frameLayout3.removeAllViews();
            }
            FrameLayout frameLayout4 = this.containerLayout;
            if (frameLayout4 == null || (layoutParams = frameLayout4.getLayoutParams()) == null) {
                layoutParams = new ViewGroup.LayoutParams(-1, -1);
            }
            layoutParams.width = -1;
            layoutParams.height = -1;
            FrameLayout frameLayout5 = this.containerLayout;
            if (frameLayout5 != null) {
                frameLayout5.setLayoutParams(layoutParams);
            }
            GodotEditText editText = new GodotEditText(this.context);
            editText.setLayoutParams(new ViewGroup.LayoutParams(-1, (int) this.context.getResources().getDimension(R.dimen.text_edit_height)));
            editText.setBackgroundColor(0);
            FrameLayout frameLayout6 = this.containerLayout;
            if (frameLayout6 != null) {
                frameLayout6.addView(editText);
            }
            boolean shouldBeTransparent = (isProjectManagerHint() || isEditorHint() || !Boolean.parseBoolean(GodotLib.getGlobal("display/window/per_pixel_transparency/allowed"))) ? false : true;
            Log.d(TAG, "Render view should be transparent: " + shouldBeTransparent);
            String nativeRenderer = getNativeRenderer();
            if (Intrinsics.areEqual(nativeRenderer, "vulkan")) {
                this.renderView = new GodotVulkanRenderView(this, this.godotInputHandler, shouldBeTransparent);
                z = true;
            } else {
                if (!Intrinsics.areEqual(nativeRenderer, "opengl3")) {
                    throw new IllegalStateException("No native renderer is available.");
                }
                z = true;
                this.renderView = new GodotGLRenderView(this, this.godotInputHandler, this.xrMode, this.useDebugOpengl, shouldBeTransparent);
            }
            GodotRenderView it = this.renderView;
            if (it != null) {
                it.startRenderer();
                FrameLayout frameLayout7 = this.containerLayout;
                if (frameLayout7 != null) {
                    frameLayout7.addView(it.getView(), new ViewGroup.LayoutParams(-1, -1));
                }
            }
            r6.setView(this.renderView);
            this.io.setEdit(editText);
            Activity activity2 = host.getActivity();
            if (activity2 == null || (window = activity2.getWindow()) == null || (topView = window.getDecorView()) == null) {
                topView = providedContainerLayout;
            }
            ViewCompat.setWindowInsetsAnimationCallback(topView, new AnonymousClass2(topView, this));
            GodotRenderView godotRenderView = this.renderView;
            if (godotRenderView != null) {
                godotRenderView.queueOnRenderThread(new Runnable() { // from class: org.godotengine.godot.Godot$$ExternalSyntheticLambda14
                    @Override // java.lang.Runnable
                    public final void run() {
                        Godot.onInitRenderView$lambda$14(this.f$0);
                    }
                });
            }
            for (GodotPlugin plugin : getPluginRegistry$lib_templateDebug().getAllPlugins()) {
                View pluginView = plugin.onMainCreate(activity2);
                if (pluginView != null) {
                    if (plugin.shouldBeOnTop()) {
                        FrameLayout frameLayout8 = this.containerLayout;
                        if (frameLayout8 != null) {
                            frameLayout8.addView(pluginView);
                        }
                    } else {
                        FrameLayout frameLayout9 = this.containerLayout;
                        if (frameLayout9 != null) {
                            frameLayout9.addView(pluginView, 0);
                        }
                    }
                }
            }
            this.renderViewInitialized = z;
            if (this.renderViewInitialized) {
                obj2 = null;
            } else {
                FrameLayout frameLayout10 = this.containerLayout;
                if (frameLayout10 != null) {
                    frameLayout10.removeAllViews();
                }
                obj2 = null;
                this.containerLayout = null;
            }
            BenchmarkUtils.endBenchmarkMeasure$default("Startup", "Godot::onInitRenderView", false, 4, obj2);
            return this.containerLayout;
        } catch (Throwable th) {
            if (this.renderViewInitialized) {
                obj = null;
            } else {
                FrameLayout frameLayout11 = this.containerLayout;
                if (frameLayout11 != null) {
                    frameLayout11.removeAllViews();
                }
                obj = null;
                this.containerLayout = null;
            }
            BenchmarkUtils.endBenchmarkMeasure$default("Startup", "Godot::onInitRenderView", false, 4, obj);
            throw th;
        }
    }

    /* JADX INFO: renamed from: org.godotengine.godot.Godot$onInitRenderView$2, reason: invalid class name */
    /* JADX INFO: compiled from: Godot.kt */
    @Metadata(d1 = {"\u00007\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\b\n\u0002\b\b\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010 \n\u0002\b\u0002*\u0001\u0000\b\n\u0018\u00002\u00020\u0001J\u0010\u0010\u000b\u001a\u00020\f2\u0006\u0010\r\u001a\u00020\u000eH\u0016J\u0018\u0010\u000f\u001a\u00020\u00102\u0006\u0010\r\u001a\u00020\u000e2\u0006\u0010\u0011\u001a\u00020\u0010H\u0016J\u001e\u0010\u0012\u001a\u00020\u00132\u0006\u0010\u0014\u001a\u00020\u00132\f\u0010\u0015\u001a\b\u0012\u0004\u0012\u00020\u000e0\u0016H\u0016J\u0010\u0010\u0017\u001a\u00020\f2\u0006\u0010\r\u001a\u00020\u000eH\u0016R\u001a\u0010\u0002\u001a\u00020\u0003X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u0004\u0010\u0005\"\u0004\b\u0006\u0010\u0007R\u001a\u0010\b\u001a\u00020\u0003X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\t\u0010\u0005\"\u0004\b\n\u0010\u0007¨\u0006\u0018"}, d2 = {"org/godotengine/godot/Godot$onInitRenderView$2", "Landroidx/core/view/WindowInsetsAnimationCompat$Callback;", "startBottom", "", "getStartBottom", "()I", "setStartBottom", "(I)V", "endBottom", "getEndBottom", "setEndBottom", "onPrepare", "", "animation", "Landroidx/core/view/WindowInsetsAnimationCompat;", "onStart", "Landroidx/core/view/WindowInsetsAnimationCompat$BoundsCompat;", "bounds", "onProgress", "Landroidx/core/view/WindowInsetsCompat;", "windowInsets", "animationsList", "", "onEnd", "lib_templateDebug"}, k = 1, mv = {2, 1, 0}, xi = 48)
    public static final class AnonymousClass2 extends WindowInsetsAnimationCompat.Callback {
        final /* synthetic */ View $topView;
        private int endBottom;
        private int startBottom;
        final /* synthetic */ Godot this$0;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass2(View $topView, Godot $receiver) {
            super(0);
            this.$topView = $topView;
            this.this$0 = $receiver;
        }

        public final int getStartBottom() {
            return this.startBottom;
        }

        public final void setStartBottom(int i) {
            this.startBottom = i;
        }

        public final int getEndBottom() {
            return this.endBottom;
        }

        public final void setEndBottom(int i) {
            this.endBottom = i;
        }

        @Override // androidx.core.view.WindowInsetsAnimationCompat.Callback
        public void onPrepare(WindowInsetsAnimationCompat animation) {
            Insets insets;
            Intrinsics.checkNotNullParameter(animation, "animation");
            WindowInsetsCompat rootWindowInsets = ViewCompat.getRootWindowInsets(this.$topView);
            this.startBottom = (rootWindowInsets == null || (insets = rootWindowInsets.getInsets(WindowInsetsCompat.Type.ime())) == null) ? 0 : insets.bottom;
        }

        @Override // androidx.core.view.WindowInsetsAnimationCompat.Callback
        public WindowInsetsAnimationCompat.BoundsCompat onStart(WindowInsetsAnimationCompat animation, WindowInsetsAnimationCompat.BoundsCompat bounds) {
            Insets insets;
            Intrinsics.checkNotNullParameter(animation, "animation");
            Intrinsics.checkNotNullParameter(bounds, "bounds");
            WindowInsetsCompat rootWindowInsets = ViewCompat.getRootWindowInsets(this.$topView);
            this.endBottom = (rootWindowInsets == null || (insets = rootWindowInsets.getInsets(WindowInsetsCompat.Type.ime())) == null) ? 0 : insets.bottom;
            return bounds;
        }

        @Override // androidx.core.view.WindowInsetsAnimationCompat.Callback
        public WindowInsetsCompat onProgress(WindowInsetsCompat windowInsets, List<WindowInsetsAnimationCompat> animationsList) {
            Intrinsics.checkNotNullParameter(windowInsets, "windowInsets");
            Intrinsics.checkNotNullParameter(animationsList, "animationsList");
            WindowInsetsAnimationCompat imeAnimation = null;
            for (WindowInsetsAnimationCompat animation : animationsList) {
                if ((animation.getTypeMask() & WindowInsetsCompat.Type.ime()) != 0) {
                    imeAnimation = animation;
                    break;
                }
            }
            if (imeAnimation != null) {
                float interpolatedFraction = imeAnimation.getInterpolatedFraction();
                float keyboardHeight = (this.startBottom * (1.0f - interpolatedFraction)) + (this.endBottom * interpolatedFraction);
                int finalHeight = Math.max(((int) keyboardHeight) - this.$topView.getRootView().getPaddingBottom(), 0);
                GodotLib.setVirtualKeyboardHeight(finalHeight);
            }
            return windowInsets;
        }

        @Override // androidx.core.view.WindowInsetsAnimationCompat.Callback
        public void onEnd(WindowInsetsAnimationCompat animation) {
            Intrinsics.checkNotNullParameter(animation, "animation");
            if (this.this$0.useImmersive.get() && Build.VERSION.SDK_INT < 30) {
                Godot godot = this.this$0;
                final Godot godot2 = this.this$0;
                godot.runOnHostThread(new Runnable() { // from class: org.godotengine.godot.Godot$onInitRenderView$2$$ExternalSyntheticLambda0
                    @Override // java.lang.Runnable
                    public final void run() {
                        godot2.enableImmersiveMode(true, true);
                    }
                });
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onInitRenderView$lambda$14(Godot this$0) {
        for (GodotPlugin plugin : this$0.getPluginRegistry$lib_templateDebug().getAllPlugins()) {
            plugin.onRegisterPluginWithGodotNative();
        }
        this$0.setKeepScreenOn$lib_templateDebug(Boolean.parseBoolean(GodotLib.getGlobal("display/window/energy_saving/keep_screen_on")));
    }

    public final FrameLayout onInitRenderView(GodotHost host) {
        Intrinsics.checkNotNullParameter(host, "host");
        return onInitRenderView$default(this, host, null, 2, null);
    }

    public final void onStart(GodotHost host) {
        Intrinsics.checkNotNullParameter(host, "host");
        Log.v(TAG, "OnStart: " + host);
        if (!Intrinsics.areEqual(host, this.primaryHost)) {
            return;
        }
        GodotRenderView godotRenderView = this.renderView;
        if (godotRenderView != null) {
            godotRenderView.onActivityStarted();
        }
        for (GodotPlugin plugin : getPluginRegistry$lib_templateDebug().getAllPlugins()) {
            plugin.onMainStart();
        }
    }

    public final void onResume(GodotHost host) {
        Intrinsics.checkNotNullParameter(host, "host");
        Log.v(TAG, "OnResume: " + host);
        this.resumed = true;
        if (!Intrinsics.areEqual(host, this.primaryHost)) {
            return;
        }
        GodotRenderView godotRenderView = this.renderView;
        if (godotRenderView != null) {
            godotRenderView.onActivityResumed();
        }
        registerSensorsIfNeeded();
        for (GodotPlugin plugin : getPluginRegistry$lib_templateDebug().getAllPlugins()) {
            plugin.onMainResume();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void registerSensorsIfNeeded() {
        SensorManager mSensorManager;
        SensorManager mSensorManager2;
        SensorManager mSensorManager3;
        SensorManager mSensorManager4;
        if (!this.resumed || getRunStatus() != RunStatus.STARTED) {
            return;
        }
        if (this.accelerometerEnabled.get() && getMAccelerometer() != null && (mSensorManager4 = getMSensorManager()) != null) {
            mSensorManager4.registerListener(this.godotInputHandler, getMAccelerometer(), 1);
        }
        if (this.gravityEnabled.get() && getMGravity() != null && (mSensorManager3 = getMSensorManager()) != null) {
            mSensorManager3.registerListener(this.godotInputHandler, getMGravity(), 1);
        }
        if (this.magnetometerEnabled.get() && getMMagnetometer() != null && (mSensorManager2 = getMSensorManager()) != null) {
            mSensorManager2.registerListener(this.godotInputHandler, getMMagnetometer(), 1);
        }
        if (!this.gyroscopeEnabled.get() || getMGyroscope() == null || (mSensorManager = getMSensorManager()) == null) {
            return;
        }
        mSensorManager.registerListener(this.godotInputHandler, getMGyroscope(), 1);
    }

    public final void onPictureInPictureModeChanged$lib_templateDebug(final boolean isInPictureInPictureMode) {
        Log.v(TAG, "onPictureInPictureModeChanged: " + isInPictureInPictureMode);
        runOnRenderThread(new Runnable() { // from class: org.godotengine.godot.Godot$$ExternalSyntheticLambda18
            @Override // java.lang.Runnable
            public final void run() {
                GodotLib.onPictureInPictureModeChanged(isInPictureInPictureMode);
            }
        });
    }

    public final void onPause(GodotHost host) {
        Intrinsics.checkNotNullParameter(host, "host");
        Log.v(TAG, "OnPause: " + host);
        this.resumed = false;
        if (!Intrinsics.areEqual(host, this.primaryHost)) {
            return;
        }
        for (GodotPlugin plugin : getPluginRegistry$lib_templateDebug().getAllPlugins()) {
            plugin.onMainPause();
        }
        GodotRenderView godotRenderView = this.renderView;
        if (godotRenderView != null) {
            godotRenderView.onActivityPaused();
        }
        SensorManager mSensorManager = getMSensorManager();
        if (mSensorManager != null) {
            mSensorManager.unregisterListener(this.godotInputHandler);
        }
    }

    public final void onStop(GodotHost host) {
        Intrinsics.checkNotNullParameter(host, "host");
        Log.v(TAG, "OnStop: " + host);
        if (!Intrinsics.areEqual(host, this.primaryHost)) {
            return;
        }
        for (GodotPlugin plugin : getPluginRegistry$lib_templateDebug().getAllPlugins()) {
            plugin.onMainStop();
        }
        GodotRenderView godotRenderView = this.renderView;
        if (godotRenderView != null) {
            godotRenderView.onActivityStopped();
        }
    }

    /* JADX WARN: Code duplicated, block: B:14:0x0051  */
    public final void onDestroy(GodotHost primaryHost) {
        boolean z;
        Intrinsics.checkNotNullParameter(primaryHost, "primaryHost");
        if (!Intrinsics.areEqual(this.primaryHost, primaryHost)) {
            return;
        }
        Log.v(TAG, "OnDestroy: " + primaryHost);
        for (GodotPlugin plugin : getPluginRegistry$lib_templateDebug().getAllPlugins()) {
            plugin.onMainDestroy();
        }
        GodotRenderView godotRenderView = this.renderView;
        if (godotRenderView != null) {
            z = godotRenderView.blockingExitRenderer(EXIT_RENDERER_TIMEOUT_IN_MS);
        }
        if (!z) {
            Log.w(TAG, "Unable to exit the renderer within 1500 ms... Force quitting the process.");
            onGodotTerminating$lib_templateDebug();
            forceQuit$lib_templateDebug(0);
        }
        this.primaryHost = null;
    }

    public final void onConfigurationChanged(Configuration newConfig) {
        Intrinsics.checkNotNullParameter(newConfig, "newConfig");
        this.godotInputHandler.onConfigurationChanged(newConfig);
        boolean newDarkMode = (newConfig.uiMode & 48) == 32;
        if (this.darkMode != newDarkMode) {
            this.darkMode = newDarkMode;
            runOnRenderThread(new Runnable() { // from class: org.godotengine.godot.Godot$$ExternalSyntheticLambda12
                @Override // java.lang.Runnable
                public final void run() {
                    GodotLib.onNightModeChanged();
                }
            });
        }
        if (this.orientation != newConfig.orientation) {
            this.orientation = newConfig.orientation;
            runOnRenderThread(new Runnable() { // from class: org.godotengine.godot.Godot$$ExternalSyntheticLambda13
                @Override // java.lang.Runnable
                public final void run() {
                    Godot.onConfigurationChanged$lambda$17(this.f$0);
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onConfigurationChanged$lambda$17(Godot this$0) {
        GodotLib.onOrientationChange(this$0.orientation);
    }

    public final void onActivityResult(final int requestCode, final int resultCode, final Intent data) {
        for (GodotPlugin plugin : getPluginRegistry$lib_templateDebug().getAllPlugins()) {
            plugin.onMainActivityResult(requestCode, resultCode, data);
        }
        runOnRenderThread(new Runnable() { // from class: org.godotengine.godot.Godot$$ExternalSyntheticLambda17
            @Override // java.lang.Runnable
            public final void run() {
                Godot.onActivityResult$lambda$18(this.f$0, requestCode, resultCode, data);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onActivityResult$lambda$18(Godot this$0, int $requestCode, int $resultCode, Intent $data) {
        FilePicker.INSTANCE.handleActivityResult(this$0.context, $requestCode, $resultCode, $data);
    }

    public final void onRequestPermissionsResult(int requestCode, final String[] permissions, final int[] grantResults) {
        Intrinsics.checkNotNullParameter(permissions, "permissions");
        Intrinsics.checkNotNullParameter(grantResults, "grantResults");
        for (GodotPlugin plugin : getPluginRegistry$lib_templateDebug().getAllPlugins()) {
            plugin.onMainRequestPermissionsResult(requestCode, permissions, grantResults);
        }
        runOnRenderThread(new Runnable() { // from class: org.godotengine.godot.Godot$$ExternalSyntheticLambda11
            @Override // java.lang.Runnable
            public final void run() {
                Godot.onRequestPermissionsResult$lambda$19(permissions, grantResults);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onRequestPermissionsResult$lambda$19(String[] $permissions, int[] $grantResults) {
        int length = $permissions.length;
        for (int i = 0; i < length; i++) {
            GodotLib.requestPermissionResult($permissions[i], $grantResults[i] == 0);
        }
    }

    public final void onGodotSetupCompleted$lib_templateDebug() {
        Log.v(TAG, "OnGodotSetupCompleted");
        final boolean longPressEnabled = Boolean.parseBoolean(GodotLib.getGlobal("input_devices/pointing/android/enable_long_press_as_right_click"));
        final boolean panScaleEnabled = Boolean.parseBoolean(GodotLib.getGlobal("input_devices/pointing/android/enable_pan_and_scale_gestures"));
        final String rotaryInputAxisValue = GodotLib.getGlobal("input_devices/pointing/android/rotary_input_scroll_axis");
        final boolean overrideVolumeButtons = Boolean.parseBoolean(GodotLib.getGlobal("input_devices/pointing/android/override_volume_buttons"));
        final boolean scrollDeadzoneDisabled = Boolean.parseBoolean(GodotLib.getGlobal("input_devices/pointing/android/disable_scroll_deadzone"));
        runOnHostThread(new Runnable() { // from class: org.godotengine.godot.Godot$$ExternalSyntheticLambda6
            @Override // java.lang.Runnable
            public final void run() {
                Godot.onGodotSetupCompleted$lambda$21(this.f$0, longPressEnabled, panScaleEnabled, overrideVolumeButtons, scrollDeadzoneDisabled, rotaryInputAxisValue);
            }
        });
        for (GodotPlugin plugin : getPluginRegistry$lib_templateDebug().getAllPlugins()) {
            plugin.onGodotSetupCompleted();
        }
        GodotHost godotHost = this.primaryHost;
        if (godotHost != null) {
            godotHost.onGodotSetupCompleted();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onGodotSetupCompleted$lambda$21(Godot this$0, boolean $longPressEnabled, boolean $panScaleEnabled, boolean $overrideVolumeButtons, boolean $scrollDeadzoneDisabled, String $rotaryInputAxisValue) {
        GodotInputHandler $this$onGodotSetupCompleted_u24lambda_u2421_u24lambda_u2420 = this$0.godotInputHandler;
        $this$onGodotSetupCompleted_u24lambda_u2421_u24lambda_u2420.enableLongPress($longPressEnabled);
        $this$onGodotSetupCompleted_u24lambda_u2421_u24lambda_u2420.enablePanningAndScalingGestures($panScaleEnabled);
        $this$onGodotSetupCompleted_u24lambda_u2421_u24lambda_u2420.setOverrideVolumeButtons($overrideVolumeButtons);
        $this$onGodotSetupCompleted_u24lambda_u2421_u24lambda_u2420.disableScrollDeadzone($scrollDeadzoneDisabled);
        try {
            $this$onGodotSetupCompleted_u24lambda_u2421_u24lambda_u2420.setRotaryInputAxis(Integer.parseInt($rotaryInputAxisValue));
        } catch (NumberFormatException e) {
            Log.w(TAG, e);
        }
    }

    public final void onGodotMainLoopStarted$lib_templateDebug() {
        Log.v(TAG, "OnGodotMainLoopStarted");
        this._runStatus.set(RunStatus.STARTED);
        this.accelerometerEnabled.set(Boolean.parseBoolean(GodotLib.getGlobal("input_devices/sensors/enable_accelerometer")));
        this.gravityEnabled.set(Boolean.parseBoolean(GodotLib.getGlobal("input_devices/sensors/enable_gravity")));
        this.gyroscopeEnabled.set(Boolean.parseBoolean(GodotLib.getGlobal("input_devices/sensors/enable_gyroscope")));
        this.magnetometerEnabled.set(Boolean.parseBoolean(GodotLib.getGlobal("input_devices/sensors/enable_magnetometer")));
        runOnHostThread(new Runnable() { // from class: org.godotengine.godot.Godot$$ExternalSyntheticLambda8
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.registerSensorsIfNeeded();
            }
        });
        for (GodotPlugin plugin : getPluginRegistry$lib_templateDebug().getAllPlugins()) {
            plugin.onGodotMainLoopStarted();
        }
        GodotHost godotHost = this.primaryHost;
        if (godotHost != null) {
            godotHost.onGodotMainLoopStarted();
        }
    }

    public final void onGodotTerminating$lib_templateDebug() {
        Log.v(TAG, "OnGodotTerminating");
        this._runStatus.set(RunStatus.TERMINATING);
        for (GodotPlugin plugin : getPluginRegistry$lib_templateDebug().getAllPlugins()) {
            plugin.onGodotTerminating();
        }
        Runnable runnable = this.runOnTerminate.get();
        if (runnable != null) {
            runnable.run();
        }
    }

    public final void alert(int messageResId, int titleResId, Runnable okCallback) {
        Resources res = this.context.getResources();
        if (res == null) {
            return;
        }
        String string = res.getString(messageResId);
        Intrinsics.checkNotNullExpressionValue(string, "getString(...)");
        String string2 = res.getString(titleResId);
        Intrinsics.checkNotNullExpressionValue(string2, "getString(...)");
        alert(string, string2, okCallback);
    }

    public static /* synthetic */ void alert$default(Godot godot, String str, String str2, Runnable runnable, int i, Object obj) {
        if ((i & 4) != 0) {
            runnable = null;
        }
        godot.alert(str, str2, runnable);
    }

    public final void alert(final String message, final String title, final Runnable okCallback) {
        Intrinsics.checkNotNullParameter(message, "message");
        Intrinsics.checkNotNullParameter(title, "title");
        final Activity activity = getActivity();
        if (activity == null) {
            return;
        }
        runOnHostThread(new Runnable() { // from class: org.godotengine.godot.Godot$$ExternalSyntheticLambda10
            @Override // java.lang.Runnable
            public final void run() {
                Godot.alert$lambda$24(activity, message, title, okCallback);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void alert$lambda$24(Activity $activity, String $message, String $title, final Runnable $okCallback) {
        AlertDialog.Builder builder = new AlertDialog.Builder($activity);
        builder.setMessage($message).setTitle($title);
        builder.setPositiveButton(R.string.dialog_ok, new DialogInterface.OnClickListener() { // from class: org.godotengine.godot.Godot$$ExternalSyntheticLambda4
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                Godot.alert$lambda$24$lambda$23($okCallback, dialogInterface, i);
            }
        });
        AlertDialog dialog = builder.create();
        dialog.show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void alert$lambda$24$lambda$23(Runnable $okCallback, DialogInterface dialog, int i) {
        Intrinsics.checkNotNullParameter(dialog, "dialog");
        if ($okCallback != null) {
            $okCallback.run();
        }
        dialog.cancel();
    }

    public final void alert(String message, String title) {
        Intrinsics.checkNotNullParameter(message, "message");
        Intrinsics.checkNotNullParameter(title, "title");
        alert$default(this, message, title, null, 4, null);
    }

    public final void runOnRenderThread(Runnable action) {
        Intrinsics.checkNotNullParameter(action, "action");
        GodotRenderView godotRenderView = this.renderView;
        if (godotRenderView != null) {
            godotRenderView.queueOnRenderThread(action);
        }
    }

    public final void runOnHostThread(Runnable action) {
        Intrinsics.checkNotNullParameter(action, "action");
        GodotHost godotHost = this.primaryHost;
        if (godotHost != null) {
            godotHost.runOnHostThread(action);
        }
    }

    private final String getNativeRenderer() {
        String[] rendererInfo = GodotLib.getRendererInfo(meetsVulkanRequirements(this.context.getPackageManager()));
        String renderingDriverChosen = rendererInfo[0];
        String renderingDriverOriginal = rendererInfo[1];
        String renderingMethod = rendererInfo[2];
        String renderingDriverSource = rendererInfo[3];
        String renderingMethodSource = rendererInfo[4];
        Log.d(TAG, "renderingDevice: " + renderingDriverChosen + " (" + renderingDriverSource + ")\n\t\t\trenderer: " + renderingMethod + " (" + renderingMethodSource + ")");
        if (Intrinsics.areEqual(renderingDriverOriginal, "vulkan") && Intrinsics.areEqual(renderingDriverChosen, "")) {
            throw new IllegalStateException(this.context.getString(R.string.error_missing_vulkan_requirements_message));
        }
        Intrinsics.checkNotNull(renderingDriverChosen);
        return renderingDriverChosen;
    }

    private final boolean meetsVulkanRequirements(PackageManager packageManager) {
        if (packageManager == null) {
            return false;
        }
        if (!packageManager.hasSystemFeature("android.hardware.vulkan.level", 1)) {
            Log.w(TAG, "The vulkan hardware level does not meet the minimum requirement: 1");
        }
        return packageManager.hasSystemFeature("android.hardware.vulkan.version", 4198400);
    }

    public final void setKeepScreenOn$lib_templateDebug(final boolean enabled) {
        runOnHostThread(new Runnable() { // from class: org.godotengine.godot.Godot$$ExternalSyntheticLambda9
            @Override // java.lang.Runnable
            public final void run() {
                Godot.setKeepScreenOn$lambda$25(enabled, this);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void setKeepScreenOn$lambda$25(boolean $enabled, Godot this$0) {
        Window window;
        Window window2;
        if ($enabled) {
            Activity activity = this$0.getActivity();
            if (activity != null && (window2 = activity.getWindow()) != null) {
                window2.addFlags(128);
                return;
            }
            return;
        }
        Activity activity2 = this$0.getActivity();
        if (activity2 != null && (window = activity2.getWindow()) != null) {
            window.clearFlags(128);
        }
    }

    public final boolean hasClipboard() throws Exception {
        if (Build.VERSION.SDK_INT >= 28 || Intrinsics.areEqual(Looper.getMainLooper().getThread(), Thread.currentThread())) {
            Boolean boolCall = this.hasClipboardCallable.call();
            Intrinsics.checkNotNull(boolCall);
            return boolCall.booleanValue();
        }
        FutureTask task = new FutureTask(this.hasClipboardCallable);
        runOnHostThread(task);
        Object obj = task.get();
        Intrinsics.checkNotNull(obj);
        return ((Boolean) obj).booleanValue();
    }

    public final String getClipboard() throws Exception {
        if (Build.VERSION.SDK_INT >= 28 || Intrinsics.areEqual(Looper.getMainLooper().getThread(), Thread.currentThread())) {
            String strCall = this.getClipboardCallable.call();
            Intrinsics.checkNotNull(strCall);
            return strCall;
        }
        FutureTask task = new FutureTask(this.getClipboardCallable);
        runOnHostThread(task);
        Object obj = task.get();
        Intrinsics.checkNotNull(obj);
        return (String) obj;
    }

    public final void setClipboard(final String text) {
        runOnHostThread(new Runnable() { // from class: org.godotengine.godot.Godot$$ExternalSyntheticLambda19
            @Override // java.lang.Runnable
            public final void run() {
                Godot.setClipboard$lambda$26(this.f$0, text);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void setClipboard$lambda$26(Godot this$0, String $text) {
        ClipboardManager mClipboard = this$0.getMClipboard();
        if (mClipboard != null) {
            mClipboard.setPrimaryClip(ClipData.newPlainText("myLabel", $text));
        }
    }

    public static /* synthetic */ void destroyAndKillProcess$default(Godot godot, Runnable runnable, int i, Object obj) {
        if ((i & 1) != 0) {
            runnable = null;
        }
        godot.destroyAndKillProcess(runnable);
    }

    public final void destroyAndKillProcess(Runnable destroyRunnable) {
        final GodotHost host = this.primaryHost;
        if (host == null) {
            if (destroyRunnable != null) {
                destroyRunnable.run();
            }
            forceQuit$lib_templateDebug(0);
        } else {
            this.runOnTerminate.set(destroyRunnable);
            runOnHostThread(new Runnable() { // from class: org.godotengine.godot.Godot$$ExternalSyntheticLambda7
                @Override // java.lang.Runnable
                public final void run() {
                    this.f$0.onDestroy(host);
                }
            });
        }
    }

    public final void destroyAndKillProcess() {
        destroyAndKillProcess$default(this, null, 1, null);
    }

    public final boolean forceQuit$lib_templateDebug(int instanceId) {
        GodotHost it = this.primaryHost;
        if (it != null) {
            if (instanceId == 0) {
                it.onGodotForceQuit(this);
                return true;
            }
            return it.onGodotForceQuit(instanceId);
        }
        return false;
    }

    public final void onBackPressed() {
        for (GodotPlugin plugin : getPluginRegistry$lib_templateDebug().getAllPlugins()) {
            plugin.onMainBackPressed();
        }
        runOnRenderThread(new Runnable() { // from class: org.godotengine.godot.Godot$$ExternalSyntheticLambda15
            @Override // java.lang.Runnable
            public final void run() {
                GodotLib.back();
            }
        });
    }

    public final boolean requestPermission(String name) {
        Activity activity = getActivity();
        if (activity == null) {
            return false;
        }
        return PermissionsUtil.requestPermission(name, activity);
    }

    public final boolean requestPermissions() {
        return PermissionsUtil.requestManifestPermissions(getActivity());
    }

    public final String[] getGrantedPermissions() {
        return PermissionsUtil.getGrantedPermissions(this.context);
    }

    public final boolean isEditorHint() {
        return INSTANCE.isEditorBuild$lib_templateDebug() && GodotLib.isEditorHint();
    }

    public final boolean isProjectManagerHint() {
        return INSTANCE.isEditorBuild$lib_templateDebug() && GodotLib.isProjectManagerHint();
    }

    public final boolean hasFeature(String feature) {
        Intrinsics.checkNotNullParameter(feature, "feature");
        return GodotLib.hasFeature(feature);
    }
}
