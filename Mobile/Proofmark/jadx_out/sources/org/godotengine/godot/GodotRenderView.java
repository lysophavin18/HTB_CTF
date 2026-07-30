package org.godotengine.godot;

import android.view.SurfaceView;
import org.godotengine.godot.input.GodotInputHandler;

/* JADX INFO: loaded from: classes7.dex */
public interface GodotRenderView {
    boolean blockingExitRenderer(long j);

    boolean canCapturePointer();

    void configurePointerIcon(int i, String str, float f, float f2);

    GodotInputHandler getInputHandler();

    SurfaceView getView();

    void onActivityPaused();

    void onActivityResumed();

    void onActivityStarted();

    void onActivityStopped();

    void queueOnRenderThread(Runnable runnable);

    void setPointerIcon(int i);

    void startRenderer();
}
