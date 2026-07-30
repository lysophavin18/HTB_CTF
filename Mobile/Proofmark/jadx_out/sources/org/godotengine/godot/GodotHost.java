package org.godotengine.godot;

import android.app.Activity;
import java.util.Collections;
import java.util.List;
import java.util.Set;
import org.godotengine.godot.error.Error;
import org.godotengine.godot.plugin.GodotPlugin;

/* JADX INFO: loaded from: classes7.dex */
public interface GodotHost {
    Activity getActivity();

    Godot getGodot();

    default List<String> getCommandLine() {
        return Collections.emptyList();
    }

    default void onGodotSetupCompleted() {
    }

    default void onGodotMainLoopStarted() {
    }

    default void onGodotForceQuit(Godot instance) {
    }

    default boolean onGodotForceQuit(int godotInstanceId) {
        return false;
    }

    default void onGodotRestartRequested(Godot instance) {
    }

    default int onNewGodotInstanceRequested(String[] args) {
        return -1;
    }

    default Set<GodotPlugin> getHostPlugins(Godot engine) {
        return Collections.emptySet();
    }

    default Error signApk(String inputPath, String outputPath, String keystorePath, String keystoreUser, String keystorePassword) {
        return Error.ERR_UNAVAILABLE;
    }

    default Error verifyApk(String apkPath) {
        return Error.ERR_UNAVAILABLE;
    }

    default boolean supportsFeature(String featureTag) {
        return false;
    }

    default void onEditorWorkspaceSelected(String workspace) {
    }

    default void onDistractionFreeModeChanged(Boolean enabled) {
    }

    default void runOnHostThread(Runnable action) {
        Activity activity;
        if (action != null && (activity = getActivity()) != null) {
            activity.runOnUiThread(action);
        }
    }

    default BuildProvider getBuildProvider() {
        return null;
    }
}
