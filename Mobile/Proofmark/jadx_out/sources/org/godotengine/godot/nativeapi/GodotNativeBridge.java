package org.godotengine.godot.nativeapi;

import android.R;
import android.app.Activity;
import android.app.AlertDialog;
import android.content.ComponentCallbacks2;
import android.content.DialogInterface;
import android.content.Intent;
import android.content.res.Configuration;
import android.content.res.Resources;
import android.net.Uri;
import android.os.Build;
import android.os.VibrationEffect;
import android.os.Vibrator;
import android.util.Log;
import android.util.Rational;
import android.util.TypedValue;
import java.util.LinkedHashSet;
import java.util.Set;
import kotlin.Lazy;
import kotlin.LazyKt;
import kotlin.Metadata;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.internal.Intrinsics;
import org.godotengine.godot.BuildProvider;
import org.godotengine.godot.Godot;
import org.godotengine.godot.GodotActivity;
import org.godotengine.godot.GodotHost;
import org.godotengine.godot.GodotRenderView;
import org.godotengine.godot.error.Error;
import org.godotengine.godot.feature.PictureInPictureProvider;
import org.godotengine.godot.io.FilePicker;
import org.godotengine.godot.plugin.GodotPlugin;
import org.godotengine.godot.utils.BenchmarkUtils;
import org.godotengine.godot.utils.DialogUtils;
import org.godotengine.godot.utils.GodotNetUtils;
import org.godotengine.godot.variant.Callable;

/* JADX INFO: compiled from: GodotNativeBridge.kt */
/* JADX INFO: loaded from: classes5.dex */
@Metadata(d1 = {"\u0000X\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0010\u0002\n\u0002\b\u0004\n\u0002\u0010\u000b\n\u0002\b\u0006\n\u0002\u0010\u000e\n\u0002\b\u0003\n\u0002\u0010\b\n\u0002\b\u0007\n\u0002\u0010\u0011\n\u0002\b\u0015\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u001e\n\u0002\u0018\u0002\n\u0002\b\u0016\b\u0001\u0018\u0000 q2\u00020\u0001:\u0001qB\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003¢\u0006\u0004\b\u0004\u0010\u0005J\b\u0010\f\u001a\u00020\rH\u0002J\b\u0010\u000e\u001a\u00020\rH\u0002J\b\u0010\u000f\u001a\u00020\rH\u0002J\u0010\u0010\u0010\u001a\u00020\r2\u0006\u0010\u0011\u001a\u00020\u0012H\u0002J\b\u0010\u0013\u001a\u00020\u0012H\u0002J\b\u0010\u0014\u001a\u00020\u0012H\u0002J\u0010\u0010\u0015\u001a\u00020\r2\u0006\u0010\u0011\u001a\u00020\u0012H\u0002J\b\u0010\u0016\u001a\u00020\rH\u0002J\u0018\u0010\u0017\u001a\u00020\r2\u0006\u0010\u0018\u001a\u00020\u00192\u0006\u0010\u001a\u001a\u00020\u0019H\u0002J\u0010\u0010\u001b\u001a\u00020\u00122\u0006\u0010\u001c\u001a\u00020\u001dH\u0002J\b\u0010\u001e\u001a\u00020\u0012H\u0002J\b\u0010\u001f\u001a\u00020\u0012H\u0002J3\u0010 \u001a\u00020\r2\u0006\u0010!\u001a\u00020\u00192\u0006\u0010\"\u001a\u00020\u00192\u0006\u0010#\u001a\u00020\u001d2\f\u0010$\u001a\b\u0012\u0004\u0012\u00020\u00190%H\u0002¢\u0006\u0002\u0010&J+\u0010'\u001a\u00020\r2\u0006\u0010\u001a\u001a\u00020\u00192\u0006\u0010\u0018\u001a\u00020\u00192\f\u0010(\u001a\b\u0012\u0004\u0012\u00020\u00190%H\u0002¢\u0006\u0002\u0010)J \u0010*\u001a\u00020\r2\u0006\u0010\u001a\u001a\u00020\u00192\u0006\u0010\u0018\u001a\u00020\u00192\u0006\u0010+\u001a\u00020\u0019H\u0002J\b\u0010,\u001a\u00020\u001dH\u0002J\b\u0010-\u001a\u00020\u001dH\u0002J\u0012\u0010.\u001a\u00020\u00122\b\u0010/\u001a\u0004\u0018\u00010\u0019H\u0002J\b\u00100\u001a\u00020\u0012H\u0002J\u0017\u00101\u001a\f\u0012\u0006\u0012\u0004\u0018\u00010\u0019\u0018\u00010%H\u0002¢\u0006\u0002\u00102J\u0018\u00103\u001a\u00020\r2\u0006\u00104\u001a\u00020\u001d2\u0006\u00105\u001a\u00020\u001dH\u0003J\u0010\u00106\u001a\u00020\u00122\u0006\u00107\u001a\u00020\u0019H\u0002J\u0013\u00108\u001a\b\u0012\u0004\u0012\u00020\u00190%H\u0002¢\u0006\u0002\u00102J\b\u00109\u001a\u00020\u0019H\u0002J\n\u0010:\u001a\u0004\u0018\u00010;H\u0002J\n\u0010<\u001a\u0004\u0018\u00010=H\u0002J\b\u0010>\u001a\u00020\u0019H\u0002J\u0010\u0010?\u001a\u00020\r2\u0006\u0010@\u001a\u00020\u0019H\u0002J\b\u0010A\u001a\u00020\u0012H\u0002J\u0010\u0010B\u001a\u00020\r2\u0006\u0010C\u001a\u00020\u0019H\u0002J\n\u0010D\u001a\u0004\u0018\u00010\u0019H\u0002J\b\u0010E\u001a\u00020\rH\u0002J\u001b\u0010F\u001a\u00020\u001d2\f\u0010G\u001a\b\u0012\u0004\u0012\u00020\u00190%H\u0002¢\u0006\u0002\u0010HJ\u0018\u0010I\u001a\u00020\r2\u0006\u0010J\u001a\u00020\u00192\u0006\u0010K\u001a\u00020\u0019H\u0002J\u0018\u0010L\u001a\u00020\r2\u0006\u0010J\u001a\u00020\u00192\u0006\u0010K\u001a\u00020\u0019H\u0002J\u0010\u0010M\u001a\u00020\r2\u0006\u0010N\u001a\u00020\u0019H\u0002J0\u0010O\u001a\u00020\u001d2\u0006\u0010P\u001a\u00020\u00192\u0006\u0010Q\u001a\u00020\u00192\u0006\u0010R\u001a\u00020\u00192\u0006\u0010S\u001a\u00020\u00192\u0006\u0010T\u001a\u00020\u0019H\u0002J\u0010\u0010U\u001a\u00020\u001d2\u0006\u0010V\u001a\u00020\u0019H\u0002J\u0010\u0010W\u001a\u00020\r2\u0006\u0010X\u001a\u00020\u0019H\u0002J\u0010\u0010Y\u001a\u00020\r2\u0006\u0010\u0011\u001a\u00020\u0012H\u0002J\u0010\u0010Z\u001a\u00020\u00122\u0006\u0010[\u001a\u00020\\H\u0002J\b\u0010]\u001a\u00020\rH\u0002JC\u0010^\u001a\u00020\u001d2\u0006\u0010_\u001a\u00020\u00192\f\u0010`\u001a\b\u0012\u0004\u0012\u00020\u00190%2\u0006\u0010a\u001a\u00020\u00192\u0006\u0010b\u001a\u00020\u00192\u0006\u0010c\u001a\u00020\\2\u0006\u0010d\u001a\u00020\\H\u0002¢\u0006\u0002\u0010eJ\u0010\u0010f\u001a\u00020\r2\u0006\u0010g\u001a\u00020\u001dH\u0002J \u0010h\u001a\u00020\r2\u0006\u0010a\u001a\u00020\u00192\u0006\u0010b\u001a\u00020\u00192\u0006\u0010[\u001a\u00020\\H\u0002J\b\u0010i\u001a\u00020\u0012H\u0002J\b\u0010j\u001a\u00020\u0012H\u0002J\b\u0010k\u001a\u00020\rH\u0002J\u0018\u0010l\u001a\u00020\r2\u0006\u0010m\u001a\u00020\u001d2\u0006\u0010n\u001a\u00020\u001dH\u0002J\u0010\u0010o\u001a\u00020\r2\u0006\u0010p\u001a\u00020\u0012H\u0002R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004¢\u0006\u0002\n\u0000R\u001d\u0010\u0006\u001a\u0004\u0018\u00010\u00078BX\u0082\u0084\u0002¢\u0006\f\n\u0004\b\n\u0010\u000b\u001a\u0004\b\b\u0010\t¨\u0006r"}, d2 = {"Lorg/godotengine/godot/nativeapi/GodotNativeBridge;", "", "godot", "Lorg/godotengine/godot/Godot;", "<init>", "(Lorg/godotengine/godot/Godot;)V", "vibratorService", "Landroid/os/Vibrator;", "getVibratorService", "()Landroid/os/Vibrator;", "vibratorService$delegate", "Lkotlin/Lazy;", "onGodotSetupCompleted", "", "onGodotMainLoopStarted", "onGodotTerminating", "nativeEnableImmersiveMode", "enabled", "", "isInImmersiveMode", "isInEdgeToEdgeMode", "setKeepScreenOn", "restart", "alert", "message", "", "title", "forceQuit", "instanceId", "", "isDarkModeSupported", "isDarkMode", "showFilePicker", "currentDirectory", "filename", "fileMode", "filters", "", "(Ljava/lang/String;Ljava/lang/String;I[Ljava/lang/String;)V", "showDialog", "buttons", "(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)V", "showInputDialog", "existingText", "getAccentColor", "getBaseColor", "requestPermission", "name", "requestPermissions", "getGrantedPermissions", "()[Ljava/lang/String;", "vibrate", "durationMs", "amplitude", "checkInternalFeatureSupport", "feature", "getGDExtensionConfigFiles", "getCACertificates", "getActivity", "Landroid/app/Activity;", "getRenderView", "Lorg/godotengine/godot/GodotRenderView;", "getClipboard", "setClipboard", "text", "hasClipboard", "setWindowColor", "color", "getInputFallbackMapping", "initInputDevices", "createNewGodotInstance", "args", "([Ljava/lang/String;)I", "nativeBeginBenchmarkMeasure", "scope", "label", "nativeEndBenchmarkMeasure", "nativeDumpBenchmark", "benchmarkFile", "nativeSignApk", "inputPath", "outputPath", "keystorePath", "keystoreUser", "keystorePassword", "nativeVerifyApk", "apkPath", "nativeOnEditorWorkspaceSelected", "workspace", "nativeOnDistractionFreeModeChanged", "nativeBuildEnvConnect", "callback", "Lorg/godotengine/godot/variant/Callable;", "nativeBuildEnvDisconnect", "nativeBuildEnvExecute", "buildTool", "arguments", "projectPath", "buildDir", "outputCallback", "resultCallback", "(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/godotengine/godot/variant/Callable;Lorg/godotengine/godot/variant/Callable;)I", "nativeBuildEnvCancel", "jobId", "nativeBuildEnvCleanProject", "nativeIsPiPModeSupported", "nativeIsInPiPMode", "nativeEnterPiPMode", "nativeSetPiPModeAspectRatio", "numerator", "denominator", "nativeSetAutoEnterPiPModeOnBackground", "autoEnterPiPOnBackground", "Companion", "lib_templateDebug"}, k = 1, mv = {2, 1, 0}, xi = 48)
public final class GodotNativeBridge {
    private static final String TAG = GodotNativeBridge.class.getSimpleName();
    private final Godot godot;

    /* JADX INFO: renamed from: vibratorService$delegate, reason: from kotlin metadata */
    private final Lazy vibratorService;

    public GodotNativeBridge(Godot godot) {
        Intrinsics.checkNotNullParameter(godot, "godot");
        this.godot = godot;
        this.vibratorService = LazyKt.lazy(new Function0() { // from class: org.godotengine.godot.nativeapi.GodotNativeBridge$$ExternalSyntheticLambda4
            @Override // kotlin.jvm.functions.Function0
            public final Object invoke() {
                return GodotNativeBridge.vibratorService_delegate$lambda$0(this.f$0);
            }
        });
    }

    private final Vibrator getVibratorService() {
        return (Vibrator) this.vibratorService.getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Vibrator vibratorService_delegate$lambda$0(GodotNativeBridge this$0) {
        Object systemService = this$0.godot.getContext().getSystemService("vibrator");
        if (systemService instanceof Vibrator) {
            return (Vibrator) systemService;
        }
        return null;
    }

    private final void onGodotSetupCompleted() {
        this.godot.onGodotSetupCompleted$lib_templateDebug();
    }

    private final void onGodotMainLoopStarted() {
        this.godot.onGodotMainLoopStarted$lib_templateDebug();
    }

    private final void onGodotTerminating() {
        this.godot.onGodotTerminating$lib_templateDebug();
    }

    private final void nativeEnableImmersiveMode(final boolean enabled) {
        this.godot.runOnHostThread(new Runnable() { // from class: org.godotengine.godot.nativeapi.GodotNativeBridge$$ExternalSyntheticLambda0
            @Override // java.lang.Runnable
            public final void run() {
                GodotNativeBridge.nativeEnableImmersiveMode$lambda$1(this.f$0, enabled);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void nativeEnableImmersiveMode$lambda$1(GodotNativeBridge this$0, boolean $enabled) {
        Godot.enableImmersiveMode$default(this$0.godot, $enabled, false, 2, null);
    }

    private final boolean isInImmersiveMode() {
        return this.godot.isInImmersiveMode();
    }

    private final boolean isInEdgeToEdgeMode() {
        return this.godot.isInEdgeToEdgeMode();
    }

    private final void setKeepScreenOn(boolean enabled) {
        this.godot.setKeepScreenOn$lib_templateDebug(enabled);
    }

    private final void restart() {
        GodotHost primaryHost = this.godot.getPrimaryHost();
        if (primaryHost != null) {
            primaryHost.onGodotRestartRequested(this.godot);
        }
    }

    private final void alert(String message, String title) {
        Godot.alert$default(this.godot, message, title, null, 4, null);
    }

    private final boolean forceQuit(int instanceId) {
        return this.godot.forceQuit$lib_templateDebug(instanceId);
    }

    private final boolean isDarkModeSupported() {
        Configuration configuration;
        Resources resources = this.godot.getContext().getResources();
        boolean z = false;
        if (resources != null && (configuration = resources.getConfiguration()) != null && (configuration.uiMode & 48) == 0) {
            z = true;
        }
        return !z;
    }

    private final boolean isDarkMode() {
        return this.godot.getDarkMode();
    }

    private final void showFilePicker(String currentDirectory, String filename, int fileMode, String[] filters) {
        FilePicker.INSTANCE.showFilePicker(this.godot.getContext(), this.godot.getActivity(), currentDirectory, filename, fileMode, filters);
    }

    private final void showDialog(String title, String message, String[] buttons) {
        Activity it = this.godot.getActivity();
        if (it != null) {
            DialogUtils.INSTANCE.showDialog$lib_templateDebug(it, title, message, buttons);
        }
    }

    private final void showInputDialog(String title, String message, String existingText) {
        Activity it = this.godot.getActivity();
        if (it != null) {
            DialogUtils.INSTANCE.showInputDialog$lib_templateDebug(it, title, message, existingText);
        }
    }

    private final int getAccentColor() {
        TypedValue value = new TypedValue();
        this.godot.getContext().getTheme().resolveAttribute(R.attr.colorAccent, value, true);
        return value.data;
    }

    private final int getBaseColor() {
        TypedValue value = new TypedValue();
        this.godot.getContext().getTheme().resolveAttribute(R.attr.colorBackground, value, true);
        return value.data;
    }

    private final boolean requestPermission(String name) {
        return this.godot.requestPermission(name);
    }

    private final boolean requestPermissions() {
        return this.godot.requestPermissions();
    }

    private final String[] getGrantedPermissions() {
        return this.godot.getGrantedPermissions();
    }

    private final void vibrate(int durationMs, int amplitude) {
        if (durationMs > 0 && this.godot.requestPermission("VIBRATE")) {
            try {
                if (Build.VERSION.SDK_INT >= 26) {
                    if (amplitude <= -1) {
                        Vibrator vibratorService = getVibratorService();
                        if (vibratorService != null) {
                            vibratorService.vibrate(VibrationEffect.createOneShot(durationMs, -1));
                        }
                    } else {
                        Vibrator vibratorService2 = getVibratorService();
                        if (vibratorService2 != null) {
                            vibratorService2.vibrate(VibrationEffect.createOneShot(durationMs, amplitude));
                        }
                    }
                } else {
                    Vibrator vibratorService3 = getVibratorService();
                    if (vibratorService3 != null) {
                        vibratorService3.vibrate(durationMs);
                    }
                }
            } catch (SecurityException e) {
                Log.w(TAG, "SecurityException: VIBRATE permission not found. Make sure it is declared in the manifest or enabled in the export preset.");
            }
        }
    }

    private final boolean checkInternalFeatureSupport(String feature) {
        GodotHost primaryHost = this.godot.getPrimaryHost();
        if (primaryHost != null && primaryHost.supportsFeature(feature)) {
            return true;
        }
        for (GodotPlugin plugin : this.godot.getPluginRegistry$lib_templateDebug().getAllPlugins()) {
            if (plugin.supportsFeature(feature)) {
                return true;
            }
        }
        return false;
    }

    private final String[] getGDExtensionConfigFiles() {
        Set configFiles = new LinkedHashSet();
        for (GodotPlugin plugin : this.godot.getPluginRegistry$lib_templateDebug().getAllPlugins()) {
            Set<String> pluginGDExtensionLibrariesPaths = plugin.getPluginGDExtensionLibrariesPaths();
            Intrinsics.checkNotNullExpressionValue(pluginGDExtensionLibrariesPaths, "getPluginGDExtensionLibrariesPaths(...)");
            configFiles.addAll(pluginGDExtensionLibrariesPaths);
        }
        Set $this$toTypedArray$iv = configFiles;
        return (String[]) $this$toTypedArray$iv.toArray(new String[0]);
    }

    private final String getCACertificates() {
        String cACertificates = GodotNetUtils.getCACertificates();
        Intrinsics.checkNotNullExpressionValue(cACertificates, "getCACertificates(...)");
        return cACertificates;
    }

    private final Activity getActivity() {
        return this.godot.getActivity();
    }

    private final GodotRenderView getRenderView() {
        return this.godot.getRenderView();
    }

    private final String getClipboard() {
        return this.godot.getClipboard();
    }

    private final void setClipboard(String text) {
        this.godot.setClipboard(text);
    }

    private final boolean hasClipboard() {
        return this.godot.hasClipboard();
    }

    private final void setWindowColor(String color) {
        this.godot.setWindowColor(color);
    }

    private final String getInputFallbackMapping() {
        return this.godot.getXrMode().inputFallbackMapping;
    }

    private final void initInputDevices() {
        this.godot.getGodotInputHandler().initInputDevices();
    }

    private final int createNewGodotInstance(String[] args) {
        GodotHost primaryHost = this.godot.getPrimaryHost();
        if (primaryHost != null) {
            return primaryHost.onNewGodotInstanceRequested(args);
        }
        return -1;
    }

    private final void nativeBeginBenchmarkMeasure(String scope, String label) {
        BenchmarkUtils.beginBenchmarkMeasure(scope, label);
    }

    private final void nativeEndBenchmarkMeasure(String scope, String label) {
        BenchmarkUtils.endBenchmarkMeasure$default(scope, label, false, 4, null);
    }

    private final void nativeDumpBenchmark(String benchmarkFile) {
        BenchmarkUtils.dumpBenchmark(this.godot.getFileAccessHandler(), benchmarkFile);
    }

    private final int nativeSignApk(String inputPath, String outputPath, String keystorePath, String keystoreUser, String keystorePassword) {
        Error signResult;
        GodotHost primaryHost = this.godot.getPrimaryHost();
        if (primaryHost == null || (signResult = primaryHost.signApk(inputPath, outputPath, keystorePath, keystoreUser, keystorePassword)) == null) {
            signResult = Error.ERR_UNAVAILABLE;
        }
        return signResult.toNativeValue();
    }

    private final int nativeVerifyApk(String apkPath) {
        Error verifyResult;
        GodotHost primaryHost = this.godot.getPrimaryHost();
        if (primaryHost == null || (verifyResult = primaryHost.verifyApk(apkPath)) == null) {
            verifyResult = Error.ERR_UNAVAILABLE;
        }
        return verifyResult.toNativeValue();
    }

    private final void nativeOnEditorWorkspaceSelected(String workspace) {
        GodotHost primaryHost = this.godot.getPrimaryHost();
        if (primaryHost != null) {
            primaryHost.onEditorWorkspaceSelected(workspace);
        }
    }

    private final void nativeOnDistractionFreeModeChanged(boolean enabled) {
        GodotHost primaryHost = this.godot.getPrimaryHost();
        if (primaryHost != null) {
            primaryHost.onDistractionFreeModeChanged(Boolean.valueOf(enabled));
        }
    }

    private final boolean nativeBuildEnvConnect(Callable callback) {
        try {
            GodotHost primaryHost = this.godot.getPrimaryHost();
            BuildProvider buildProvider = primaryHost != null ? primaryHost.getBuildProvider() : null;
            boolean success = buildProvider != null ? buildProvider.buildEnvConnect(callback) : false;
            if (!success) {
                final Activity activity = this.godot.getActivity();
                if (activity == null) {
                    return false;
                }
                this.godot.runOnHostThread(new Runnable() { // from class: org.godotengine.godot.nativeapi.GodotNativeBridge$$ExternalSyntheticLambda7
                    @Override // java.lang.Runnable
                    public final void run() {
                        GodotNativeBridge.nativeBuildEnvConnect$lambda$6(activity);
                    }
                });
            }
            return success;
        } catch (Exception e) {
            Log.e(TAG, "Unable to connect to build environment", e);
            return false;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void nativeBuildEnvConnect$lambda$6(final Activity $activity) {
        AlertDialog.Builder builder = new AlertDialog.Builder($activity).setMessage($activity.getString(org.godotengine.godot.R.string.gabe_connection_error_message)).setTitle($activity.getString(org.godotengine.godot.R.string.gabe_connection_error_title)).setCancelable(false).setPositiveButton($activity.getString(org.godotengine.godot.R.string.dialog_download), new DialogInterface.OnClickListener() { // from class: org.godotengine.godot.nativeapi.GodotNativeBridge$$ExternalSyntheticLambda2
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                GodotNativeBridge.nativeBuildEnvConnect$lambda$6$lambda$4($activity, dialogInterface, i);
            }
        }).setNegativeButton($activity.getString(org.godotengine.godot.R.string.dialog_cancel), new DialogInterface.OnClickListener() { // from class: org.godotengine.godot.nativeapi.GodotNativeBridge$$ExternalSyntheticLambda3
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                GodotNativeBridge.nativeBuildEnvConnect$lambda$6$lambda$5(dialogInterface, i);
            }
        });
        AlertDialog dialog = builder.create();
        dialog.show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void nativeBuildEnvConnect$lambda$6$lambda$4(Activity $activity, DialogInterface dialog, int i) {
        Intrinsics.checkNotNullParameter(dialog, "dialog");
        Uri uri = Uri.parse("https://godotengine.org/download/android#gabe");
        Intrinsics.checkExpressionValueIsNotNull(uri, "Uri.parse(this)");
        Intent intent = new Intent("android.intent.action.VIEW", uri);
        intent.addFlags(268435456);
        $activity.startActivity(intent);
        dialog.cancel();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void nativeBuildEnvConnect$lambda$6$lambda$5(DialogInterface dialog, int i) {
        Intrinsics.checkNotNullParameter(dialog, "dialog");
        dialog.dismiss();
    }

    private final void nativeBuildEnvDisconnect() {
        try {
            GodotHost primaryHost = this.godot.getPrimaryHost();
            BuildProvider buildProvider = primaryHost != null ? primaryHost.getBuildProvider() : null;
            if (buildProvider != null) {
                buildProvider.buildEnvDisconnect();
            }
        } catch (Exception e) {
            Log.e(TAG, "Unable to disconnect from build environment", e);
        }
    }

    private final int nativeBuildEnvExecute(String buildTool, String[] arguments, String projectPath, String buildDir, Callable outputCallback, Callable resultCallback) {
        try {
            GodotHost primaryHost = this.godot.getPrimaryHost();
            BuildProvider buildProvider = primaryHost != null ? primaryHost.getBuildProvider() : null;
            if (buildProvider == null) {
                return -1;
            }
            return buildProvider.buildEnvExecute(buildTool, arguments, projectPath, buildDir, outputCallback, resultCallback);
        } catch (Exception e) {
            Log.e(TAG, "Unable to execute Gradle command in build environment", e);
            return -1;
        }
    }

    private final void nativeBuildEnvCancel(int jobId) {
        try {
            GodotHost primaryHost = this.godot.getPrimaryHost();
            BuildProvider buildProvider = primaryHost != null ? primaryHost.getBuildProvider() : null;
            if (buildProvider != null) {
                buildProvider.buildEnvCancel(jobId);
            }
        } catch (Exception e) {
            Log.e(TAG, "Unable to cancel command in build environment", e);
        }
    }

    private final void nativeBuildEnvCleanProject(String projectPath, String buildDir, Callable callback) {
        try {
            GodotHost primaryHost = this.godot.getPrimaryHost();
            BuildProvider buildProvider = primaryHost != null ? primaryHost.getBuildProvider() : null;
            if (buildProvider != null) {
                buildProvider.buildEnvCleanProject(projectPath, buildDir, callback);
            }
        } catch (Exception e) {
            Log.e(TAG, "Unable to clean project in build environment", e);
        }
    }

    private final boolean nativeIsPiPModeSupported() {
        ComponentCallbacks2 activity = this.godot.getActivity();
        if (activity instanceof PictureInPictureProvider) {
            return ((PictureInPictureProvider) activity).isPiPModeSupported();
        }
        return false;
    }

    private final boolean nativeIsInPiPMode() {
        Activity hostActivity = this.godot.getActivity();
        if (hostActivity instanceof GodotActivity) {
            return ((GodotActivity) hostActivity).isInPictureInPictureMode();
        }
        return false;
    }

    private final void nativeEnterPiPMode() {
        final Activity hostActivity = this.godot.getActivity();
        if (hostActivity instanceof PictureInPictureProvider) {
            this.godot.runOnHostThread(new Runnable() { // from class: org.godotengine.godot.nativeapi.GodotNativeBridge$$ExternalSyntheticLambda1
                @Override // java.lang.Runnable
                public final void run() {
                    GodotNativeBridge.nativeEnterPiPMode$lambda$7(hostActivity);
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Multi-variable type inference failed */
    public static final void nativeEnterPiPMode$lambda$7(Activity activity) {
        ((PictureInPictureProvider) activity).enterPiPMode();
    }

    private final void nativeSetPiPModeAspectRatio(final int numerator, final int denominator) {
        final Activity hostActivity = this.godot.getActivity();
        if (hostActivity instanceof GodotActivity) {
            this.godot.runOnHostThread(new Runnable() { // from class: org.godotengine.godot.nativeapi.GodotNativeBridge$$ExternalSyntheticLambda6
                @Override // java.lang.Runnable
                public final void run() {
                    GodotNativeBridge.nativeSetPiPModeAspectRatio$lambda$8(hostActivity, numerator, denominator);
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void nativeSetPiPModeAspectRatio$lambda$8(Activity $hostActivity, int $numerator, int $denominator) {
        GodotActivity.updatePiPParams$default((GodotActivity) $hostActivity, false, new Rational($numerator, $denominator), 1, null);
    }

    private final void nativeSetAutoEnterPiPModeOnBackground(final boolean autoEnterPiPOnBackground) {
        final Activity hostActivity = this.godot.getActivity();
        if (hostActivity instanceof GodotActivity) {
            this.godot.runOnHostThread(new Runnable() { // from class: org.godotengine.godot.nativeapi.GodotNativeBridge$$ExternalSyntheticLambda5
                @Override // java.lang.Runnable
                public final void run() {
                    GodotNativeBridge.nativeSetAutoEnterPiPModeOnBackground$lambda$9(hostActivity, autoEnterPiPOnBackground);
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void nativeSetAutoEnterPiPModeOnBackground$lambda$9(Activity $hostActivity, boolean $autoEnterPiPOnBackground) {
        GodotActivity.updatePiPParams$default((GodotActivity) $hostActivity, $autoEnterPiPOnBackground, null, 2, null);
    }
}
