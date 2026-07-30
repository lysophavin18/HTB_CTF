package org.godotengine.godot;

import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import android.content.res.Configuration;
import android.os.Bundle;
import android.text.TextUtils;
import android.util.Log;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import androidx.fragment.app.Fragment;
import java.util.Collections;
import java.util.List;
import java.util.Objects;
import java.util.Set;
import org.godotengine.godot.error.Error;
import org.godotengine.godot.plugin.GodotPlugin;
import org.godotengine.godot.utils.BenchmarkUtils;

/* JADX INFO: loaded from: classes7.dex */
public class GodotFragment extends Fragment implements GodotHost {
    private static final String TAG = GodotFragment.class.getSimpleName();
    private Godot godot;
    private FrameLayout godotContainerLayout;
    private GodotHost parentHost;

    @Override // org.godotengine.godot.GodotHost
    public /* bridge */ /* synthetic */ Activity getActivity() {
        return super.getActivity();
    }

    @Override // org.godotengine.godot.GodotHost
    public Godot getGodot() {
        return this.godot;
    }

    @Override // androidx.fragment.app.Fragment
    public void onAttach(Context context) {
        super.onAttach(context);
        if (getParentFragment() instanceof GodotHost) {
            this.parentHost = (GodotHost) getParentFragment();
        } else if (getActivity() instanceof GodotHost) {
            this.parentHost = (GodotHost) getActivity();
        }
    }

    @Override // androidx.fragment.app.Fragment
    public void onDetach() {
        if (this.godotContainerLayout != null && this.godotContainerLayout.getParent() != null) {
            Log.d(TAG, "Cleaning up Godot container layout during detach.");
            ((ViewGroup) this.godotContainerLayout.getParent()).removeView(this.godotContainerLayout);
        }
        super.onDetach();
        this.parentHost = null;
    }

    @Override // androidx.fragment.app.Fragment, android.content.ComponentCallbacks
    public void onConfigurationChanged(Configuration newConfig) {
        super.onConfigurationChanged(newConfig);
        this.godot.onConfigurationChanged(newConfig);
    }

    @Override // androidx.fragment.app.Fragment
    public void onActivityResult(int requestCode, int resultCode, Intent data) {
        super.onActivityResult(requestCode, resultCode, data);
        this.godot.onActivityResult(requestCode, resultCode, data);
    }

    @Override // androidx.fragment.app.Fragment
    public void onRequestPermissionsResult(int requestCode, String[] permissions, int[] grantResults) {
        super.onRequestPermissionsResult(requestCode, permissions, grantResults);
        this.godot.onRequestPermissionsResult(requestCode, permissions, grantResults);
    }

    @Override // androidx.fragment.app.Fragment
    public void onCreate(Bundle icicle) {
        BenchmarkUtils.beginBenchmarkMeasure("Startup", "GodotFragment::onCreate");
        super.onCreate(icicle);
        if (this.parentHost != null) {
            this.godot = this.parentHost.getGodot();
        }
        if (this.godot == null) {
            this.godot = Godot.getInstance(requireContext());
        }
        performEngineInitialization();
        BenchmarkUtils.endBenchmarkMeasure("Startup", "GodotFragment::onCreate");
    }

    private void performEngineInitialization() {
        String errorMessage;
        try {
            if (!this.godot.initEngine(this, getCommandLine(), getHostPlugins(this.godot))) {
                throw new IllegalStateException("Unable to initialize Godot engine");
            }
            this.godotContainerLayout = this.godot.onInitRenderView(this);
            if (this.godotContainerLayout == null) {
                throw new IllegalStateException("Unable to initialize engine render view");
            }
        } catch (Exception e) {
            Log.e(TAG, "Engine initialization failed", e);
            if (TextUtils.isEmpty(e.getMessage())) {
                errorMessage = getString(R.string.error_engine_setup_message);
            } else {
                errorMessage = e.getMessage();
            }
            Godot godot = this.godot;
            String string = getString(R.string.text_error_title);
            final Godot godot2 = this.godot;
            Objects.requireNonNull(godot2);
            godot.alert(errorMessage, string, new Runnable() { // from class: org.godotengine.godot.GodotFragment$$ExternalSyntheticLambda0
                @Override // java.lang.Runnable
                public final void run() {
                    godot2.destroyAndKillProcess();
                }
            });
        }
    }

    @Override // androidx.fragment.app.Fragment
    public View onCreateView(LayoutInflater inflater, ViewGroup container, Bundle icicle) {
        if (this.godotContainerLayout != null && this.godotContainerLayout.getParent() != null) {
            Log.w(TAG, "Godot container layout already has a parent, removing it.");
            ((ViewGroup) this.godotContainerLayout.getParent()).removeView(this.godotContainerLayout);
        }
        return this.godotContainerLayout;
    }

    @Override // androidx.fragment.app.Fragment
    public void onDestroy() {
        if (this.godotContainerLayout != null && this.godotContainerLayout.getParent() != null) {
            Log.w(TAG, "Removing Godot container layout from parent during destruction.");
            ((ViewGroup) this.godotContainerLayout.getParent()).removeView(this.godotContainerLayout);
        }
        this.godot.onDestroy(this);
        super.onDestroy();
    }

    @Override // androidx.fragment.app.Fragment
    public void onPause() {
        super.onPause();
        this.godot.onPause(this);
    }

    @Override // androidx.fragment.app.Fragment
    public void onStop() {
        super.onStop();
        this.godot.onStop(this);
    }

    @Override // androidx.fragment.app.Fragment
    public void onStart() {
        super.onStart();
        this.godot.onStart(this);
    }

    @Override // androidx.fragment.app.Fragment
    public void onResume() {
        super.onResume();
        this.godot.onResume(this);
    }

    public void onBackPressed() {
        this.godot.onBackPressed();
    }

    @Override // org.godotengine.godot.GodotHost
    public List<String> getCommandLine() {
        return this.parentHost != null ? this.parentHost.getCommandLine() : Collections.emptyList();
    }

    @Override // org.godotengine.godot.GodotHost
    public void onGodotSetupCompleted() {
        if (this.parentHost != null) {
            this.parentHost.onGodotSetupCompleted();
        }
    }

    @Override // org.godotengine.godot.GodotHost
    public void onGodotMainLoopStarted() {
        if (this.parentHost != null) {
            this.parentHost.onGodotMainLoopStarted();
        }
    }

    @Override // org.godotengine.godot.GodotHost
    public void onGodotForceQuit(Godot instance) {
        if (this.parentHost != null) {
            this.parentHost.onGodotForceQuit(instance);
        }
    }

    @Override // org.godotengine.godot.GodotHost
    public boolean onGodotForceQuit(int godotInstanceId) {
        return this.parentHost != null && this.parentHost.onGodotForceQuit(godotInstanceId);
    }

    @Override // org.godotengine.godot.GodotHost
    public void onGodotRestartRequested(Godot instance) {
        if (this.parentHost != null) {
            this.parentHost.onGodotRestartRequested(instance);
        }
    }

    @Override // org.godotengine.godot.GodotHost
    public int onNewGodotInstanceRequested(String[] args) {
        if (this.parentHost != null) {
            return this.parentHost.onNewGodotInstanceRequested(args);
        }
        return -1;
    }

    @Override // org.godotengine.godot.GodotHost
    public Set<GodotPlugin> getHostPlugins(Godot engine) {
        if (this.parentHost != null) {
            return this.parentHost.getHostPlugins(engine);
        }
        return Collections.emptySet();
    }

    @Override // org.godotengine.godot.GodotHost
    public Error signApk(String inputPath, String outputPath, String keystorePath, String keystoreUser, String keystorePassword) {
        if (this.parentHost != null) {
            return this.parentHost.signApk(inputPath, outputPath, keystorePath, keystoreUser, keystorePassword);
        }
        return Error.ERR_UNAVAILABLE;
    }

    @Override // org.godotengine.godot.GodotHost
    public Error verifyApk(String apkPath) {
        if (this.parentHost != null) {
            return this.parentHost.verifyApk(apkPath);
        }
        return Error.ERR_UNAVAILABLE;
    }

    @Override // org.godotengine.godot.GodotHost
    public boolean supportsFeature(String featureTag) {
        if (this.parentHost != null) {
            return this.parentHost.supportsFeature(featureTag);
        }
        return false;
    }

    @Override // org.godotengine.godot.GodotHost
    public void onEditorWorkspaceSelected(String workspace) {
        if (this.parentHost != null) {
            this.parentHost.onEditorWorkspaceSelected(workspace);
        }
    }

    @Override // org.godotengine.godot.GodotHost
    public void onDistractionFreeModeChanged(Boolean enabled) {
        if (this.parentHost != null) {
            this.parentHost.onDistractionFreeModeChanged(enabled);
        }
    }

    @Override // org.godotengine.godot.GodotHost
    public BuildProvider getBuildProvider() {
        if (this.parentHost != null) {
            return this.parentHost.getBuildProvider();
        }
        return null;
    }
}
