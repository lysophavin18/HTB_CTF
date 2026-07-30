package com.godot.game;

import android.os.Bundle;
import android.util.Log;
import androidx.activity.EdgeToEdge;
import androidx.core.splashscreen.SplashScreen;
import org.godotengine.godot.Godot;
import org.godotengine.godot.GodotActivity;

/* JADX INFO: loaded from: classes13.dex */
public class GodotApp extends GodotActivity {
    private final Runnable updateWindowAppearance = new Runnable() { // from class: com.godot.game.GodotApp$$ExternalSyntheticLambda1
        @Override // java.lang.Runnable
        public final void run() {
            this.f$0.lambda$new$0();
        }
    };

    static {
        if (BuildConfig.FLAVOR.equals(BuildConfig.FLAVOR)) {
            try {
                Log.v("GODOT", "Loading System.Security.Cryptography.Native.Android library");
                System.loadLibrary("System.Security.Cryptography.Native.Android");
            } catch (UnsatisfiedLinkError e) {
                Log.e("GODOT", "Unable to load System.Security.Cryptography.Native.Android library");
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$new$0() {
        Godot godot = getGodot();
        if (godot != null) {
            godot.enableImmersiveMode(godot.isInImmersiveMode(), true);
            godot.enableEdgeToEdge(godot.isInEdgeToEdgeMode(), true);
            godot.setSystemBarsAppearance();
        }
    }

    @Override // org.godotengine.godot.GodotActivity, androidx.fragment.app.FragmentActivity, androidx.activity.ComponentActivity, androidx.core.app.ComponentActivity, android.app.Activity
    public void onCreate(Bundle savedInstanceState) {
        SplashScreen splashScreen = SplashScreen.installSplashScreen(this);
        EdgeToEdge.enable(this);
        super.onCreate(savedInstanceState);
        final Godot godot = getGodot();
        if (godot != null && godot.getDisableGodotSplash()) {
            splashScreen.setKeepOnScreenCondition(new SplashScreen.KeepOnScreenCondition() { // from class: com.godot.game.GodotApp$$ExternalSyntheticLambda0
                @Override // androidx.core.splashscreen.SplashScreen.KeepOnScreenCondition
                public final boolean shouldKeepOnScreen() {
                    return GodotApp.lambda$onCreate$1(godot);
                }
            });
        }
    }

    static /* synthetic */ boolean lambda$onCreate$1(Godot godot) {
        return godot.getRunStatus() != Godot.RunStatus.STARTED;
    }

    @Override // androidx.fragment.app.FragmentActivity, android.app.Activity
    public void onResume() {
        super.onResume();
        this.updateWindowAppearance.run();
    }

    @Override // org.godotengine.godot.GodotHost
    public void onGodotMainLoopStarted() {
        super.onGodotMainLoopStarted();
        runOnUiThread(this.updateWindowAppearance);
    }

    @Override // org.godotengine.godot.GodotActivity, org.godotengine.godot.GodotHost
    public void onGodotForceQuit(Godot instance) {
        if (!BuildConfig.FLAVOR.equals("instrumented")) {
            super.onGodotForceQuit(instance);
        }
    }

    @Override // org.godotengine.godot.GodotActivity
    protected boolean isPiPEnabled() {
        return true;
    }
}
