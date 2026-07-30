package org.godotengine.godot.service;

import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.content.ServiceConnection;
import android.os.Bundle;
import android.os.Handler;
import android.os.IBinder;
import android.os.Message;
import android.os.Messenger;
import android.os.RemoteException;
import android.util.Log;
import android.view.LayoutInflater;
import android.view.SurfaceControlViewHost;
import android.view.SurfaceView;
import android.view.View;
import android.view.ViewGroup;
import androidx.activity.result.ActivityResultCaller;
import androidx.core.app.NotificationCompat;
import androidx.core.view.KeyEventDispatcher;
import androidx.fragment.app.Fragment;
import java.lang.ref.WeakReference;
import java.util.Arrays;
import kotlin.Metadata;
import kotlin.NoWhenBranchMatchedException;
import kotlin.Unit;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import org.godotengine.godot.GodotHost;
import org.godotengine.godot.R;

/* JADX INFO: compiled from: RemoteGodotFragment.kt */
/* JADX INFO: loaded from: classes7.dex */
@Metadata(d1 = {"\u0000c\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\b\u0003\n\u0002\u0010\u0011\n\u0002\u0010\u000e\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\b\u0003\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0010*\u0001\u0014\b\u0007\u0018\u0000 02\u00020\u0001:\u000201B\u0007¢\u0006\u0004\b\u0002\u0010\u0003J\u0010\u0010\u0016\u001a\u00020\u00172\u0006\u0010\u0018\u001a\u00020\u0019H\u0016J\b\u0010\u001a\u001a\u00020\u0017H\u0016J&\u0010\u001b\u001a\u0004\u0018\u00010\u001c2\u0006\u0010\u001d\u001a\u00020\u001e2\b\u0010\u001f\u001a\u0004\u0018\u00010 2\b\u0010!\u001a\u0004\u0018\u00010\"H\u0016J\u001a\u0010#\u001a\u00020\u00172\u0006\u0010$\u001a\u00020\u001c2\b\u0010!\u001a\u0004\u0018\u00010\"H\u0016J\u0019\u0010%\u001a\u00020\u00172\f\u0010&\u001a\b\u0012\u0004\u0012\u00020\u000f0\u000e¢\u0006\u0002\u0010'J\u0010\u0010(\u001a\u00020\u00172\b\b\u0002\u0010)\u001a\u00020\nJ\b\u0010*\u001a\u00020\u0017H\u0002J\b\u0010+\u001a\u00020\u0017H\u0002J\b\u0010,\u001a\u00020\u0017H\u0002J\b\u0010-\u001a\u00020\u0017H\u0016J\b\u0010.\u001a\u00020\u0017H\u0016J\b\u0010/\u001a\u00020\u0017H\u0016R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082\u0004¢\u0006\u0002\n\u0000R\u0010\u0010\u0006\u001a\u0004\u0018\u00010\u0005X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010\u0007\u001a\u0004\u0018\u00010\bX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\nX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\nX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\f\u001a\u00020\nX\u0082\u000e¢\u0006\u0002\n\u0000R\u0016\u0010\r\u001a\b\u0012\u0004\u0012\u00020\u000f0\u000eX\u0082\u000e¢\u0006\u0004\n\u0002\u0010\u0010R\u0010\u0010\u0011\u001a\u0004\u0018\u00010\u0012X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010\u0013\u001a\u00020\u0014X\u0082\u0004¢\u0006\u0004\n\u0002\u0010\u0015¨\u00062"}, d2 = {"Lorg/godotengine/godot/service/RemoteGodotFragment;", "Landroidx/fragment/app/Fragment;", "<init>", "()V", "messengerForReply", "Landroid/os/Messenger;", "serviceMessenger", "remoteSurface", "Landroid/view/SurfaceView;", "engineInitialized", "", "fragmentStarted", "serviceBound", "remoteGameArgs", "", "", "[Ljava/lang/String;", "godotHost", "Lorg/godotengine/godot/GodotHost;", "serviceConnection", "org/godotengine/godot/service/RemoteGodotFragment$serviceConnection$1", "Lorg/godotengine/godot/service/RemoteGodotFragment$serviceConnection$1;", "onAttach", "", "context", "Landroid/content/Context;", "onDetach", "onCreateView", "Landroid/view/View;", "inflater", "Landroid/view/LayoutInflater;", "container", "Landroid/view/ViewGroup;", "bundle", "Landroid/os/Bundle;", "onViewCreated", "view", "startRemoteGame", "args", "([Ljava/lang/String;)V", "stopRemoteGame", "destroyEngine", "initGodotEngine", "startGodotEngine", "stopGodotEngine", "onStart", "onStop", "onDestroy", "Companion", "IncomingHandler", "lib_templateDebug"}, k = 1, mv = {2, 1, 0}, xi = 48)
public final class RemoteGodotFragment extends Fragment {

    /* JADX INFO: renamed from: Companion, reason: from kotlin metadata */
    public static final Companion INSTANCE = new Companion(null);
    private static final String TAG = RemoteGodotFragment.class.getSimpleName();
    private boolean engineInitialized;
    private boolean fragmentStarted;
    private GodotHost godotHost;
    private SurfaceView remoteSurface;
    private boolean serviceBound;
    private Messenger serviceMessenger;
    private final Messenger messengerForReply = new Messenger(new IncomingHandler(new WeakReference(this)));
    private String[] remoteGameArgs = new String[0];
    private final RemoteGodotFragment$serviceConnection$1 serviceConnection = new ServiceConnection() { // from class: org.godotengine.godot.service.RemoteGodotFragment$serviceConnection$1
        @Override // android.content.ServiceConnection
        public void onServiceConnected(ComponentName name, IBinder service) {
            Log.d(RemoteGodotFragment.INSTANCE.getTAG$lib_templateDebug(), "Connected to service " + name);
            this.this$0.serviceMessenger = new Messenger(service);
            this.this$0.initGodotEngine();
        }

        @Override // android.content.ServiceConnection
        public void onServiceDisconnected(ComponentName name) {
            Log.d(RemoteGodotFragment.INSTANCE.getTAG$lib_templateDebug(), "Disconnected from service " + name);
            this.this$0.serviceMessenger = null;
        }
    };

    /* JADX INFO: compiled from: RemoteGodotFragment.kt */
    @Metadata(d1 = {"\u0000\u0014\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0010\u000e\n\u0002\b\u0004\b\u0086\u0003\u0018\u00002\u00020\u0001B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003R\u001c\u0010\u0004\u001a\n \u0006*\u0004\u0018\u00010\u00050\u0005X\u0080\u0004¢\u0006\b\n\u0000\u001a\u0004\b\u0007\u0010\b¨\u0006\t"}, d2 = {"Lorg/godotengine/godot/service/RemoteGodotFragment$Companion;", "", "<init>", "()V", "TAG", "", "kotlin.jvm.PlatformType", "getTAG$lib_templateDebug", "()Ljava/lang/String;", "lib_templateDebug"}, k = 1, mv = {2, 1, 0}, xi = 48)
    public static final class Companion {
        public /* synthetic */ Companion(DefaultConstructorMarker defaultConstructorMarker) {
            this();
        }

        private Companion() {
        }

        public final String getTAG$lib_templateDebug() {
            return RemoteGodotFragment.TAG;
        }
    }

    /* JADX INFO: compiled from: RemoteGodotFragment.kt */
    @Metadata(d1 = {"\u0000\"\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\b\u0002\u0018\u00002\u00020\u0001B\u0015\u0012\f\u0010\u0002\u001a\b\u0012\u0004\u0012\u00020\u00040\u0003¢\u0006\u0004\b\u0005\u0010\u0006J\u0010\u0010\u0007\u001a\u00020\b2\u0006\u0010\t\u001a\u00020\nH\u0016R\u0014\u0010\u0002\u001a\b\u0012\u0004\u0012\u00020\u00040\u0003X\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006\u000b"}, d2 = {"Lorg/godotengine/godot/service/RemoteGodotFragment$IncomingHandler;", "Landroid/os/Handler;", "fragmentRef", "Ljava/lang/ref/WeakReference;", "Lorg/godotengine/godot/service/RemoteGodotFragment;", "<init>", "(Ljava/lang/ref/WeakReference;)V", "handleMessage", "", NotificationCompat.CATEGORY_MESSAGE, "Landroid/os/Message;", "lib_templateDebug"}, k = 1, mv = {2, 1, 0}, xi = 48)
    private static final class IncomingHandler extends Handler {
        private final WeakReference<RemoteGodotFragment> fragmentRef;

        /* JADX INFO: compiled from: RemoteGodotFragment.kt */
        @Metadata(k = 3, mv = {2, 1, 0}, xi = 48)
        public /* synthetic */ class WhenMappings {
            public static final /* synthetic */ int[] $EnumSwitchMapping$0;
            public static final /* synthetic */ int[] $EnumSwitchMapping$1;

            static {
                int[] iArr = new int[GodotService.EngineStatus.values().length];
                try {
                    iArr[GodotService.EngineStatus.INITIALIZED.ordinal()] = 1;
                } catch (NoSuchFieldError e) {
                }
                try {
                    iArr[GodotService.EngineStatus.STARTED.ordinal()] = 2;
                } catch (NoSuchFieldError e2) {
                }
                try {
                    iArr[GodotService.EngineStatus.STOPPED.ordinal()] = 3;
                } catch (NoSuchFieldError e3) {
                }
                try {
                    iArr[GodotService.EngineStatus.DESTROYED.ordinal()] = 4;
                } catch (NoSuchFieldError e4) {
                }
                try {
                    iArr[GodotService.EngineStatus.SCVH_CREATED.ordinal()] = 5;
                } catch (NoSuchFieldError e5) {
                }
                $EnumSwitchMapping$0 = iArr;
                int[] iArr2 = new int[GodotService.EngineError.values().length];
                try {
                    iArr2[GodotService.EngineError.ALREADY_BOUND.ordinal()] = 1;
                } catch (NoSuchFieldError e6) {
                }
                try {
                    iArr2[GodotService.EngineError.INIT_FAILED.ordinal()] = 2;
                } catch (NoSuchFieldError e7) {
                }
                try {
                    iArr2[GodotService.EngineError.SCVH_CREATION_FAILED.ordinal()] = 3;
                } catch (NoSuchFieldError e8) {
                }
                $EnumSwitchMapping$1 = iArr2;
            }
        }

        public IncomingHandler(WeakReference<RemoteGodotFragment> fragmentRef) {
            Intrinsics.checkNotNullParameter(fragmentRef, "fragmentRef");
            this.fragmentRef = fragmentRef;
        }

        @Override // android.os.Handler
        public void handleMessage(Message msg) {
            Messenger messenger;
            Intrinsics.checkNotNullParameter(msg, "msg");
            RemoteGodotFragment fragment = this.fragmentRef.get();
            if (fragment == null) {
                return;
            }
            try {
                Log.d(RemoteGodotFragment.INSTANCE.getTAG$lib_templateDebug(), "HandleMessage: " + msg);
                switch (msg.what) {
                    case 100:
                        try {
                            String string = msg.getData().getString(GodotService.KEY_ENGINE_ERROR, "");
                            Intrinsics.checkNotNullExpressionValue(string, "getString(...)");
                            GodotService.EngineError engineError = GodotService.EngineError.valueOf(string);
                            Log.d(RemoteGodotFragment.INSTANCE.getTAG$lib_templateDebug(), "Received engine error " + engineError);
                            switch (WhenMappings.$EnumSwitchMapping$1[engineError.ordinal()]) {
                                case 1:
                                    fragment.stopRemoteGame(false);
                                    Unit unit = Unit.INSTANCE;
                                    break;
                                case 2:
                                    Integer.valueOf(Log.e(RemoteGodotFragment.INSTANCE.getTAG$lib_templateDebug(), "Engine initialization failed"));
                                    break;
                                case 3:
                                    Integer.valueOf(Log.e(RemoteGodotFragment.INSTANCE.getTAG$lib_templateDebug(), "SurfaceControlViewHost creation failed"));
                                    break;
                                default:
                                    throw new NoWhenBranchMatchedException();
                            }
                            return;
                        } catch (IllegalArgumentException e) {
                            Integer.valueOf(Log.e(RemoteGodotFragment.INSTANCE.getTAG$lib_templateDebug(), "Unable to retrieve engine error from message " + msg, e));
                            return;
                        }
                    case GodotService.MSG_ENGINE_STATUS_UPDATE /* 101 */:
                        try {
                            String string2 = msg.getData().getString(GodotService.KEY_ENGINE_STATUS, "");
                            Intrinsics.checkNotNullExpressionValue(string2, "getString(...)");
                            GodotService.EngineStatus engineStatus = GodotService.EngineStatus.valueOf(string2);
                            Log.d(RemoteGodotFragment.INSTANCE.getTAG$lib_templateDebug(), "Received engine status " + engineStatus);
                            switch (WhenMappings.$EnumSwitchMapping$0[engineStatus.ordinal()]) {
                                case 1:
                                    Log.d(RemoteGodotFragment.INSTANCE.getTAG$lib_templateDebug(), "Engine initialized!");
                                    try {
                                        Log.i(RemoteGodotFragment.INSTANCE.getTAG$lib_templateDebug(), "Creating SurfaceControlViewHost...");
                                        SurfaceView it = fragment.remoteSurface;
                                        if (it != null && (messenger = fragment.serviceMessenger) != null) {
                                            Message $this$handleMessage_u24lambda_u242_u24lambda_u241 = Message.obtain();
                                            $this$handleMessage_u24lambda_u242_u24lambda_u241.what = 4;
                                            Bundle $this$handleMessage_u24lambda_u242_u24lambda_u241_u24lambda_u240 = $this$handleMessage_u24lambda_u242_u24lambda_u241.getData();
                                            $this$handleMessage_u24lambda_u242_u24lambda_u241_u24lambda_u240.putBinder(GodotService.KEY_HOST_TOKEN, it.getHostToken());
                                            $this$handleMessage_u24lambda_u242_u24lambda_u241_u24lambda_u240.putInt(GodotService.KEY_DISPLAY_ID, it.getDisplay().getDisplayId());
                                            $this$handleMessage_u24lambda_u242_u24lambda_u241_u24lambda_u240.putInt(GodotService.KEY_WIDTH, it.getWidth());
                                            $this$handleMessage_u24lambda_u242_u24lambda_u241_u24lambda_u240.putInt(GodotService.KEY_HEIGHT, it.getHeight());
                                            $this$handleMessage_u24lambda_u242_u24lambda_u241.replyTo = fragment.messengerForReply;
                                            messenger.send($this$handleMessage_u24lambda_u242_u24lambda_u241);
                                            Unit unit2 = Unit.INSTANCE;
                                        }
                                    } catch (RemoteException e2) {
                                        Integer.valueOf(Log.e(RemoteGodotFragment.INSTANCE.getTAG$lib_templateDebug(), "Unable to set up SurfaceControlViewHost", e2));
                                    }
                                    break;
                                case 2:
                                    Integer.valueOf(Log.d(RemoteGodotFragment.INSTANCE.getTAG$lib_templateDebug(), "Engine started!"));
                                    break;
                                case 3:
                                    Integer.valueOf(Log.d(RemoteGodotFragment.INSTANCE.getTAG$lib_templateDebug(), "Engine stopped!"));
                                    break;
                                case 4:
                                    Log.d(RemoteGodotFragment.INSTANCE.getTAG$lib_templateDebug(), "Engine destroyed!");
                                    fragment.engineInitialized = false;
                                    Unit unit3 = Unit.INSTANCE;
                                    break;
                                case 5:
                                    Log.d(RemoteGodotFragment.INSTANCE.getTAG$lib_templateDebug(), "SurfaceControlViewHost created!");
                                    SurfaceControlViewHost.SurfacePackage surfacePackage = (SurfaceControlViewHost.SurfacePackage) msg.getData().getParcelable(GodotService.KEY_SURFACE_PACKAGE);
                                    if (surfacePackage != null) {
                                        SurfaceView surfaceView = fragment.remoteSurface;
                                        if (surfaceView != null) {
                                            surfaceView.setChildSurfacePackage(surfacePackage);
                                        }
                                        fragment.engineInitialized = true;
                                        fragment.startGodotEngine();
                                        Unit unit4 = Unit.INSTANCE;
                                    } else {
                                        Integer.valueOf(Log.e(RemoteGodotFragment.INSTANCE.getTAG$lib_templateDebug(), "Unable to retrieve surface package from GodotService"));
                                    }
                                    break;
                                default:
                                    throw new NoWhenBranchMatchedException();
                            }
                            return;
                        } catch (IllegalArgumentException e3) {
                            Integer.valueOf(Log.e(RemoteGodotFragment.INSTANCE.getTAG$lib_templateDebug(), "Unable to retrieve engine status update from " + msg));
                            return;
                        }
                    case 102:
                        Log.d(RemoteGodotFragment.INSTANCE.getTAG$lib_templateDebug(), "Engine restart requested");
                        if (fragment.serviceBound && fragment.engineInitialized) {
                            String[] currentArgs = fragment.remoteGameArgs;
                            RemoteGodotFragment.stopRemoteGame$default(fragment, false, 1, null);
                            fragment.startRemoteGame(currentArgs);
                            return;
                        }
                        return;
                    default:
                        super.handleMessage(msg);
                        return;
                }
            } catch (RemoteException e4) {
                Log.e(RemoteGodotFragment.INSTANCE.getTAG$lib_templateDebug(), "Unable to handle message " + msg, e4);
            }
            Log.e(RemoteGodotFragment.INSTANCE.getTAG$lib_templateDebug(), "Unable to handle message " + msg, e4);
        }
    }

    @Override // androidx.fragment.app.Fragment
    public void onAttach(Context context) {
        Intrinsics.checkNotNullParameter(context, "context");
        super.onAttach(context);
        KeyEventDispatcher.Component activity = getActivity();
        if (activity instanceof GodotHost) {
            this.godotHost = (GodotHost) activity;
            return;
        }
        ActivityResultCaller parentFragment = getParentFragment();
        if (parentFragment instanceof GodotHost) {
            this.godotHost = (GodotHost) parentFragment;
        }
    }

    @Override // androidx.fragment.app.Fragment
    public void onDetach() {
        super.onDetach();
        this.godotHost = null;
    }

    @Override // androidx.fragment.app.Fragment
    public View onCreateView(LayoutInflater inflater, ViewGroup container, Bundle bundle) {
        Intrinsics.checkNotNullParameter(inflater, "inflater");
        return inflater.inflate(R.layout.remote_godot_fragment_layout, container, false);
    }

    @Override // androidx.fragment.app.Fragment
    public void onViewCreated(View view, Bundle bundle) {
        Intrinsics.checkNotNullParameter(view, "view");
        super.onViewCreated(view, bundle);
        this.remoteSurface = (SurfaceView) view.findViewById(R.id.remote_godot_window_surface);
        SurfaceView surfaceView = this.remoteSurface;
        if (surfaceView != null) {
            surfaceView.setZOrderOnTop(false);
        }
        initGodotEngine();
    }

    public final void startRemoteGame(String[] args) {
        Intrinsics.checkNotNullParameter(args, "args");
        String str = TAG;
        String string = Arrays.toString(args);
        Intrinsics.checkNotNullExpressionValue(string, "toString(...)");
        Log.d(str, "Starting remote game with args: " + string);
        SurfaceView surfaceView = this.remoteSurface;
        if (surfaceView != null) {
            surfaceView.setZOrderOnTop(true);
        }
        this.remoteGameArgs = args;
        Context context = getContext();
        if (context != null) {
            context.bindService(new Intent(getContext(), (Class<?>) GodotService.class), this.serviceConnection, 1);
        }
        this.serviceBound = true;
    }

    public static /* synthetic */ void stopRemoteGame$default(RemoteGodotFragment remoteGodotFragment, boolean z, int i, Object obj) throws RemoteException {
        if ((i & 1) != 0) {
            z = true;
        }
        remoteGodotFragment.stopRemoteGame(z);
    }

    public final void stopRemoteGame(boolean destroyEngine) throws RemoteException {
        Messenger messenger;
        Log.d(TAG, "Stopping remote game");
        SurfaceView surfaceView = this.remoteSurface;
        if (surfaceView != null) {
            surfaceView.setZOrderOnTop(false);
        }
        this.remoteGameArgs = new String[0];
        if (this.serviceBound) {
            if (destroyEngine && (messenger = this.serviceMessenger) != null) {
                Message $this$stopRemoteGame_u24lambda_u240 = Message.obtain();
                $this$stopRemoteGame_u24lambda_u240.what = 3;
                $this$stopRemoteGame_u24lambda_u240.replyTo = this.messengerForReply;
                messenger.send($this$stopRemoteGame_u24lambda_u240);
            }
            Context context = getContext();
            if (context != null) {
                context.unbindService(this.serviceConnection);
            }
            this.serviceBound = false;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void initGodotEngine() {
        if (!this.serviceBound) {
            return;
        }
        try {
            Messenger messenger = this.serviceMessenger;
            if (messenger != null) {
                Message $this$initGodotEngine_u24lambda_u242 = Message.obtain();
                $this$initGodotEngine_u24lambda_u242.what = 0;
                Bundle $this$initGodotEngine_u24lambda_u242_u24lambda_u241 = $this$initGodotEngine_u24lambda_u242.getData();
                $this$initGodotEngine_u24lambda_u242_u24lambda_u241.putStringArray(GodotService.KEY_COMMAND_LINE_PARAMETERS, this.remoteGameArgs);
                $this$initGodotEngine_u24lambda_u242.replyTo = this.messengerForReply;
                messenger.send($this$initGodotEngine_u24lambda_u242);
            }
        } catch (RemoteException e) {
            Log.e(TAG, "Unable to initialize Godot engine", e);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void startGodotEngine() {
        if (!this.serviceBound || !this.engineInitialized || !this.fragmentStarted) {
            return;
        }
        try {
            Messenger messenger = this.serviceMessenger;
            if (messenger != null) {
                Message $this$startGodotEngine_u24lambda_u243 = Message.obtain();
                $this$startGodotEngine_u24lambda_u243.what = 1;
                $this$startGodotEngine_u24lambda_u243.replyTo = this.messengerForReply;
                messenger.send($this$startGodotEngine_u24lambda_u243);
            }
        } catch (RemoteException e) {
            Log.e(TAG, "Unable to start Godot engine", e);
        }
    }

    private final void stopGodotEngine() {
        if (!this.serviceBound || !this.engineInitialized || this.fragmentStarted) {
            return;
        }
        try {
            Messenger messenger = this.serviceMessenger;
            if (messenger != null) {
                Message $this$stopGodotEngine_u24lambda_u244 = Message.obtain();
                $this$stopGodotEngine_u24lambda_u244.what = 2;
                $this$stopGodotEngine_u24lambda_u244.replyTo = this.messengerForReply;
                messenger.send($this$stopGodotEngine_u24lambda_u244);
            }
        } catch (RemoteException e) {
            Log.e(TAG, "Unable to stop Godot engine", e);
        }
    }

    @Override // androidx.fragment.app.Fragment
    public void onStart() {
        super.onStart();
        this.fragmentStarted = true;
        startGodotEngine();
    }

    @Override // androidx.fragment.app.Fragment
    public void onStop() {
        super.onStop();
        this.fragmentStarted = false;
        stopGodotEngine();
    }

    @Override // androidx.fragment.app.Fragment
    public void onDestroy() throws RemoteException {
        stopRemoteGame$default(this, false, 1, null);
        super.onDestroy();
    }
}
