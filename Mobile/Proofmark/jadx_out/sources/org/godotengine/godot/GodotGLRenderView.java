package org.godotengine.godot;

import android.content.res.AssetManager;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.text.TextUtils;
import android.util.SparseArray;
import android.view.KeyEvent;
import android.view.MotionEvent;
import android.view.PointerIcon;
import android.view.SurfaceView;
import java.io.InputStream;
import org.godotengine.godot.gl.GLSurfaceView;
import org.godotengine.godot.gl.GodotRenderer;
import org.godotengine.godot.input.GodotInputHandler;
import org.godotengine.godot.xr.XRMode;
import org.godotengine.godot.xr.ovr.OvrConfigChooser;
import org.godotengine.godot.xr.ovr.OvrContextFactory;
import org.godotengine.godot.xr.ovr.OvrWindowSurfaceFactory;
import org.godotengine.godot.xr.regular.RegularConfigChooser;
import org.godotengine.godot.xr.regular.RegularContextFactory;
import org.godotengine.godot.xr.regular.RegularFallbackConfigChooser;

/* JADX INFO: loaded from: classes7.dex */
class GodotGLRenderView extends GLSurfaceView implements GodotRenderView {
    private final SparseArray<PointerIcon> customPointerIcons;
    private final Godot godot;
    private final GodotRenderer godotRenderer;
    private final GodotInputHandler inputHandler;

    public GodotGLRenderView(Godot godot, GodotInputHandler inputHandler, XRMode xrMode, boolean useDebugOpengl, boolean shouldBeTranslucent) {
        super(godot.getContext());
        this.customPointerIcons = new SparseArray<>();
        this.godot = godot;
        this.inputHandler = inputHandler;
        this.godotRenderer = new GodotRenderer();
        setPointerIcon(PointerIcon.getSystemIcon(getContext(), 1000));
        init(xrMode, shouldBeTranslucent, useDebugOpengl);
    }

    @Override // org.godotengine.godot.GodotRenderView
    public SurfaceView getView() {
        return this;
    }

    @Override // org.godotengine.godot.GodotRenderView
    public void queueOnRenderThread(Runnable event) {
        queueEvent(event);
    }

    @Override // org.godotengine.godot.GodotRenderView
    public void onActivityPaused() {
        queueEvent(new Runnable() { // from class: org.godotengine.godot.GodotGLRenderView$$ExternalSyntheticLambda0
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.lambda$onActivityPaused$0();
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$onActivityPaused$0() {
        GodotLib.focusout();
        this.godotRenderer.onActivityPaused();
    }

    @Override // org.godotengine.godot.GodotRenderView
    public void onActivityStopped() {
        pauseGLThread();
    }

    @Override // org.godotengine.godot.GodotRenderView
    public void onActivityResumed() {
        queueEvent(new Runnable() { // from class: org.godotengine.godot.GodotGLRenderView$$ExternalSyntheticLambda1
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.lambda$onActivityResumed$1();
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$onActivityResumed$1() {
        this.godotRenderer.onActivityResumed();
        GodotLib.focusin();
    }

    @Override // org.godotengine.godot.GodotRenderView
    public void onActivityStarted() {
        resumeGLThread();
    }

    @Override // org.godotengine.godot.GodotRenderView
    public boolean blockingExitRenderer(long blockingTimeInMs) {
        return requestRenderThreadExitAndWait(blockingTimeInMs);
    }

    @Override // org.godotengine.godot.GodotRenderView
    public GodotInputHandler getInputHandler() {
        return this.inputHandler;
    }

    @Override // android.view.View
    public boolean onTouchEvent(MotionEvent event) {
        super.onTouchEvent(event);
        return this.inputHandler.onTouchEvent(event);
    }

    @Override // android.view.View, android.view.KeyEvent.Callback
    public boolean onKeyUp(int keyCode, KeyEvent event) {
        return this.inputHandler.onKeyUp(keyCode, event) || super.onKeyUp(keyCode, event);
    }

    @Override // android.view.View, android.view.KeyEvent.Callback
    public boolean onKeyDown(int keyCode, KeyEvent event) {
        return this.inputHandler.onKeyDown(keyCode, event) || super.onKeyDown(keyCode, event);
    }

    @Override // android.view.View
    public boolean onGenericMotionEvent(MotionEvent event) {
        return this.inputHandler.onGenericMotionEvent(event) || super.onGenericMotionEvent(event);
    }

    @Override // android.view.View
    public boolean onCapturedPointerEvent(MotionEvent event) {
        return this.inputHandler.onGenericMotionEvent(event);
    }

    @Override // android.view.View
    public void onPointerCaptureChange(boolean hasCapture) {
        super.onPointerCaptureChange(hasCapture);
        this.inputHandler.onPointerCaptureChange(hasCapture);
    }

    @Override // org.godotengine.godot.GodotRenderView
    public boolean canCapturePointer() {
        return !this.godot.isXrRuntime() && this.inputHandler.canCapturePointer();
    }

    @Override // android.view.View
    public void requestPointerCapture() {
        if (canCapturePointer()) {
            super.requestPointerCapture();
            this.inputHandler.onPointerCaptureChange(true);
        }
    }

    @Override // android.view.View
    public void releasePointerCapture() {
        super.releasePointerCapture();
        this.inputHandler.onPointerCaptureChange(false);
    }

    @Override // org.godotengine.godot.GodotRenderView
    public void configurePointerIcon(int pointerType, String imagePath, float hotSpotX, float hotSpotY) {
        Bitmap bitmap = null;
        try {
            if (!TextUtils.isEmpty(imagePath)) {
                if (this.godot.getDirectoryAccessHandler().filesystemFileExists(imagePath)) {
                    bitmap = BitmapFactory.decodeFile(imagePath);
                } else if (this.godot.getDirectoryAccessHandler().assetsFileExists(imagePath)) {
                    AssetManager am = getContext().getAssets();
                    InputStream imageInputStream = am.open(imagePath);
                    bitmap = BitmapFactory.decodeStream(imageInputStream);
                }
            }
            PointerIcon customPointerIcon = PointerIcon.create(bitmap, hotSpotX, hotSpotY);
            this.customPointerIcons.put(pointerType, customPointerIcon);
        } catch (Exception e) {
            this.customPointerIcons.delete(pointerType);
        }
    }

    @Override // org.godotengine.godot.GodotRenderView
    public void setPointerIcon(int pointerType) {
        PointerIcon pointerIcon = this.customPointerIcons.get(pointerType);
        if (pointerIcon == null) {
            pointerIcon = PointerIcon.getSystemIcon(getContext(), pointerType);
        }
        setPointerIcon(pointerIcon);
    }

    @Override // android.view.View
    public PointerIcon onResolvePointerIcon(MotionEvent me, int pointerIndex) {
        return getPointerIcon();
    }

    private void init(XRMode xrMode, boolean translucent, boolean useDebugOpengl) {
        setPreserveEGLContextOnPause(true);
        setFocusableInTouchMode(true);
        switch (xrMode) {
            case OPENXR:
                setEGLConfigChooser(new OvrConfigChooser());
                setEGLContextFactory(new OvrContextFactory());
                setEGLWindowSurfaceFactory(new OvrWindowSurfaceFactory());
                break;
            default:
                if (translucent) {
                    getHolder().setFormat(-3);
                }
                setEGLContextFactory(new RegularContextFactory(useDebugOpengl));
                setEGLConfigChooser(new RegularFallbackConfigChooser(8, 8, 8, 8, 24, 0, new RegularConfigChooser(8, 8, 8, 8, 16, 0)));
                break;
        }
    }

    @Override // org.godotengine.godot.GodotRenderView
    public void startRenderer() {
        setRenderer(this.godotRenderer);
    }
}
