package org.godotengine.godot.service;

import android.app.Activity;
import android.app.Service;
import android.content.Context;
import android.content.Intent;
import android.hardware.display.DisplayManager;
import android.os.Build;
import android.os.Bundle;
import android.os.Handler;
import android.os.IBinder;
import android.os.Message;
import android.os.Messenger;
import android.os.Process;
import android.os.RemoteException;
import android.text.TextUtils;
import android.util.Log;
import android.view.Display;
import android.view.SurfaceControlViewHost;
import android.widget.FrameLayout;
import androidx.core.app.NotificationCompat;
import androidx.core.os.BundleKt;
import java.lang.ref.WeakReference;
import java.util.ArrayList;
import java.util.List;
import java.util.Set;
import kotlin.Lazy;
import kotlin.LazyKt;
import kotlin.Metadata;
import kotlin.TuplesKt;
import kotlin.collections.ArraysKt;
import kotlin.enums.EnumEntries;
import kotlin.enums.EnumEntriesKt;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.internal.Intrinsics;
import org.godotengine.godot.Godot;
import org.godotengine.godot.GodotHost;
import org.godotengine.godot.R;
import org.godotengine.godot.plugin.GodotPlugin;

/* JADX INFO: compiled from: GodotService.kt */
/* JADX INFO: loaded from: classes7.dex */
@Metadata(d1 = {"\u0000p\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\u0010\u000e\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\b\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0010 \n\u0000\n\u0002\u0010\u000b\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\u0010\u0011\n\u0002\b\u000b\b\u0016\u0018\u0000 /2\u00020\u0001:\u0006/01234B\u0007¢\u0006\u0004\b\u0002\u0010\u0003J\b\u0010\u0016\u001a\u00020\u0017H\u0016J\"\u0010\u0018\u001a\u00020\u00192\b\u0010\u001a\u001a\u0004\u0018\u00010\u001b2\u0006\u0010\u001c\u001a\u00020\u00192\u0006\u0010\u001d\u001a\u00020\u0019H\u0016J\u0016\u0010\u001e\u001a\u00020\u00172\f\u0010\u001f\u001a\b\u0012\u0004\u0012\u00020\u00060 H\u0015J\b\u0010!\u001a\u00020\"H\u0002J\b\u0010#\u001a\u00020\u0017H\u0016J\b\u0010$\u001a\u00020\u0017H\u0002J\u0014\u0010%\u001a\u0004\u0018\u00010&2\b\u0010\u001a\u001a\u0004\u0018\u00010\u001bH\u0016J\u0012\u0010'\u001a\u00020\"2\b\u0010\u001a\u001a\u0004\u0018\u00010\u001bH\u0016J\u001f\u0010(\u001a\u0004\u0018\u00010)2\u000e\u0010\u001f\u001a\n\u0012\u0004\u0012\u00020\u0006\u0018\u00010*H\u0002¢\u0006\u0002\u0010+J\b\u0010,\u001a\u00020\u0017H\u0002J\b\u0010-\u001a\u00020\u0017H\u0002J\b\u0010.\u001a\u00020\u0017H\u0002R\u001e\u0010\u0004\u001a\u0012\u0012\u0004\u0012\u00020\u00060\u0005j\b\u0012\u0004\u0012\u00020\u0006`\u0007X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\b\u001a\u00020\tX\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\u000bX\u0082\u0004¢\u0006\u0002\n\u0000R\u0012\u0010\f\u001a\u00060\rR\u00020\u0000X\u0082\u0004¢\u0006\u0002\n\u0000R\u001b\u0010\u000e\u001a\u00020\u000f8BX\u0082\u0084\u0002¢\u0006\f\n\u0004\b\u0012\u0010\u0013\u001a\u0004\b\u0010\u0010\u0011R\u0010\u0010\u0014\u001a\u0004\u0018\u00010\u0015X\u0082\u000e¢\u0006\u0002\n\u0000¨\u00065"}, d2 = {"Lorg/godotengine/godot/service/GodotService;", "Landroid/app/Service;", "<init>", "()V", "commandLineParams", "Ljava/util/ArrayList;", "", "Lkotlin/collections/ArrayList;", "handler", "Lorg/godotengine/godot/service/GodotService$IncomingHandler;", "messenger", "Landroid/os/Messenger;", "godotHost", "Lorg/godotengine/godot/service/GodotService$GodotServiceHost;", "godot", "Lorg/godotengine/godot/Godot;", "getGodot", "()Lorg/godotengine/godot/Godot;", "godot$delegate", "Lkotlin/Lazy;", "listener", "Lorg/godotengine/godot/service/GodotService$RemoteListener;", "onCreate", "", "onStartCommand", "", "intent", "Landroid/content/Intent;", "flags", "startId", "updateCommandLineParams", "args", "", "performEngineInitialization", "", "onDestroy", "forceQuitService", "onBind", "Landroid/os/IBinder;", "onUnbind", "initEngine", "Landroid/widget/FrameLayout;", "", "([Ljava/lang/String;)Landroid/widget/FrameLayout;", "startEngine", "stopEngine", "destroyEngine", "Companion", "EngineStatus", "EngineError", "RemoteListener", "IncomingHandler", "GodotServiceHost", "lib_templateDebug"}, k = 1, mv = {2, 1, 0}, xi = 48)
public class GodotService extends Service {
    public static final String EXTRA_MSG_PAYLOAD = "extraMsgPayload";
    public static final String KEY_COMMAND_LINE_PARAMETERS = "commandLineParameters";
    public static final String KEY_DISPLAY_ID = "displayId";
    public static final String KEY_ENGINE_ERROR = "engineError";
    public static final String KEY_ENGINE_STATUS = "engineStatus";
    public static final String KEY_HEIGHT = "height";
    public static final String KEY_HOST_TOKEN = "hostToken";
    public static final String KEY_SURFACE_PACKAGE = "surfacePackage";
    public static final String KEY_WIDTH = "width";
    public static final int MSG_DESTROY_ENGINE = 3;
    public static final int MSG_ENGINE_ERROR = 100;
    public static final int MSG_ENGINE_RESTART_REQUESTED = 102;
    public static final int MSG_ENGINE_STATUS_UPDATE = 101;
    public static final int MSG_INIT_ENGINE = 0;
    public static final int MSG_START_ENGINE = 1;
    public static final int MSG_STOP_ENGINE = 2;
    public static final int MSG_WRAP_ENGINE_WITH_SCVH = 4;
    private RemoteListener listener;
    private static final String TAG = GodotService.class.getSimpleName();
    private final ArrayList<String> commandLineParams = new ArrayList<>();
    private final IncomingHandler handler = new IncomingHandler(new WeakReference(this));
    private final Messenger messenger = new Messenger(this.handler);
    private final GodotServiceHost godotHost = new GodotServiceHost();

    /* JADX INFO: renamed from: godot$delegate, reason: from kotlin metadata */
    private final Lazy godot = LazyKt.lazy(new Function0() { // from class: org.godotengine.godot.service.GodotService$$ExternalSyntheticLambda0
        @Override // kotlin.jvm.functions.Function0
        public final Object invoke() {
            return GodotService.godot_delegate$lambda$0(this.f$0);
        }
    });

    /* JADX INFO: compiled from: GodotService.kt */
    @Metadata(d1 = {"\u0000\f\n\u0002\u0018\u0002\n\u0002\u0010\u0010\n\u0002\b\b\b\u0086\u0081\u0002\u0018\u00002\b\u0012\u0004\u0012\u00020\u00000\u0001B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003j\u0002\b\u0004j\u0002\b\u0005j\u0002\b\u0006j\u0002\b\u0007j\u0002\b\b¨\u0006\t"}, d2 = {"Lorg/godotengine/godot/service/GodotService$EngineStatus;", "", "<init>", "(Ljava/lang/String;I)V", "INITIALIZED", "SCVH_CREATED", "STARTED", "STOPPED", "DESTROYED", "lib_templateDebug"}, k = 1, mv = {2, 1, 0}, xi = 48)
    public enum EngineStatus {
        INITIALIZED,
        SCVH_CREATED,
        STARTED,
        STOPPED,
        DESTROYED;

        private static final /* synthetic */ EnumEntries $ENTRIES = EnumEntriesKt.enumEntries($VALUES);

        public static EnumEntries<EngineStatus> getEntries() {
            return $ENTRIES;
        }
    }

    /* JADX INFO: compiled from: GodotService.kt */
    @Metadata(d1 = {"\u0000\f\n\u0002\u0018\u0002\n\u0002\u0010\u0010\n\u0002\b\u0006\b\u0086\u0081\u0002\u0018\u00002\b\u0012\u0004\u0012\u00020\u00000\u0001B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003j\u0002\b\u0004j\u0002\b\u0005j\u0002\b\u0006¨\u0006\u0007"}, d2 = {"Lorg/godotengine/godot/service/GodotService$EngineError;", "", "<init>", "(Ljava/lang/String;I)V", "ALREADY_BOUND", "INIT_FAILED", "SCVH_CREATION_FAILED", "lib_templateDebug"}, k = 1, mv = {2, 1, 0}, xi = 48)
    public enum EngineError {
        ALREADY_BOUND,
        INIT_FAILED,
        SCVH_CREATION_FAILED;

        private static final /* synthetic */ EnumEntries $ENTRIES = EnumEntriesKt.enumEntries($VALUES);

        public static EnumEntries<EngineError> getEntries() {
            return $ENTRIES;
        }
    }

    /* JADX INFO: compiled from: GodotService.kt */
    @Metadata(d1 = {"\u00008\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0007\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\b\u0002\u0018\u00002\u00020\u0001B\u001d\u0012\f\u0010\u0002\u001a\b\u0012\u0004\u0012\u00020\u00040\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0006¢\u0006\u0004\b\u0007\u0010\bJ\u001a\u0010\r\u001a\u00020\u000e2\u0006\u0010\u000f\u001a\u00020\u00102\n\b\u0002\u0010\u0011\u001a\u0004\u0018\u00010\u0012J\u001a\u0010\u0013\u001a\u00020\u000e2\u0006\u0010\u0014\u001a\u00020\u00152\n\b\u0002\u0010\u0011\u001a\u0004\u0018\u00010\u0012J\u0006\u0010\u0016\u001a\u00020\u000eR\u0017\u0010\u0002\u001a\b\u0012\u0004\u0012\u00020\u00040\u0003¢\u0006\b\n\u0000\u001a\u0004\b\t\u0010\nR\u0011\u0010\u0005\u001a\u00020\u0006¢\u0006\b\n\u0000\u001a\u0004\b\u000b\u0010\f¨\u0006\u0017"}, d2 = {"Lorg/godotengine/godot/service/GodotService$RemoteListener;", "", "handlerRef", "Ljava/lang/ref/WeakReference;", "Lorg/godotengine/godot/service/GodotService$IncomingHandler;", "replyTo", "Landroid/os/Messenger;", "<init>", "(Ljava/lang/ref/WeakReference;Landroid/os/Messenger;)V", "getHandlerRef", "()Ljava/lang/ref/WeakReference;", "getReplyTo", "()Landroid/os/Messenger;", "onEngineError", "", "error", "Lorg/godotengine/godot/service/GodotService$EngineError;", "extras", "Landroid/os/Bundle;", "onEngineStatusUpdate", NotificationCompat.CATEGORY_STATUS, "Lorg/godotengine/godot/service/GodotService$EngineStatus;", "onEngineRestartRequested", "lib_templateDebug"}, k = 1, mv = {2, 1, 0}, xi = 48)
    private static final class RemoteListener {
        private final WeakReference<IncomingHandler> handlerRef;
        private final Messenger replyTo;

        public RemoteListener(WeakReference<IncomingHandler> handlerRef, Messenger replyTo) {
            Intrinsics.checkNotNullParameter(handlerRef, "handlerRef");
            Intrinsics.checkNotNullParameter(replyTo, "replyTo");
            this.handlerRef = handlerRef;
            this.replyTo = replyTo;
        }

        public final WeakReference<IncomingHandler> getHandlerRef() {
            return this.handlerRef;
        }

        public final Messenger getReplyTo() {
            return this.replyTo;
        }

        public static /* synthetic */ void onEngineError$default(RemoteListener remoteListener, EngineError engineError, Bundle bundle, int i, Object obj) {
            if ((i & 2) != 0) {
                bundle = null;
            }
            remoteListener.onEngineError(engineError, bundle);
        }

        public final void onEngineError(EngineError error, Bundle extras) {
            Intrinsics.checkNotNullParameter(error, "error");
            try {
                Messenger messenger = this.replyTo;
                Message $this$onEngineError_u24lambda_u240 = Message.obtain();
                $this$onEngineError_u24lambda_u240.what = 100;
                $this$onEngineError_u24lambda_u240.getData().putString(GodotService.KEY_ENGINE_ERROR, error.name());
                if (extras != null && !extras.isEmpty()) {
                    $this$onEngineError_u24lambda_u240.getData().putAll(extras);
                }
                messenger.send($this$onEngineError_u24lambda_u240);
            } catch (RemoteException e) {
                Log.e(GodotService.TAG, "Unable to send engine error", e);
            }
        }

        public static /* synthetic */ void onEngineStatusUpdate$default(RemoteListener remoteListener, EngineStatus engineStatus, Bundle bundle, int i, Object obj) {
            if ((i & 2) != 0) {
                bundle = null;
            }
            remoteListener.onEngineStatusUpdate(engineStatus, bundle);
        }

        public final void onEngineStatusUpdate(EngineStatus status, Bundle extras) {
            IncomingHandler handler;
            Intrinsics.checkNotNullParameter(status, "status");
            try {
                Messenger messenger = this.replyTo;
                Message $this$onEngineStatusUpdate_u24lambda_u241 = Message.obtain();
                $this$onEngineStatusUpdate_u24lambda_u241.what = GodotService.MSG_ENGINE_STATUS_UPDATE;
                $this$onEngineStatusUpdate_u24lambda_u241.getData().putString(GodotService.KEY_ENGINE_STATUS, status.name());
                if (extras != null && !extras.isEmpty()) {
                    $this$onEngineStatusUpdate_u24lambda_u241.getData().putAll(extras);
                }
                messenger.send($this$onEngineStatusUpdate_u24lambda_u241);
            } catch (RemoteException e) {
                Log.e(GodotService.TAG, "Unable to send engine status update", e);
            }
            if (status == EngineStatus.DESTROYED && (handler = this.handlerRef.get()) != null && Build.VERSION.SDK_INT >= 30 && handler.getViewHost() != null) {
                Log.d(GodotService.TAG, "Releasing SurfaceControlViewHost");
                SurfaceControlViewHost viewHost = handler.getViewHost();
                if (viewHost != null) {
                    viewHost.release();
                }
                handler.setViewHost(null);
            }
        }

        public final void onEngineRestartRequested() {
            try {
                this.replyTo.send(Message.obtain((Handler) null, 102));
            } catch (RemoteException e) {
                Log.w(GodotService.TAG, "Unable to send restart request", e);
            }
        }
    }

    /* JADX INFO: compiled from: GodotService.kt */
    @Metadata(d1 = {"\u0000*\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\b\u0002\u0018\u00002\u00020\u0001B\u0015\u0012\f\u0010\u0002\u001a\b\u0012\u0004\u0012\u00020\u00040\u0003¢\u0006\u0004\b\u0005\u0010\u0006J\u0010\u0010\r\u001a\u00020\u000e2\u0006\u0010\u000f\u001a\u00020\u0010H\u0016R\u0014\u0010\u0002\u001a\b\u0012\u0004\u0012\u00020\u00040\u0003X\u0082\u0004¢\u0006\u0002\n\u0000R\u001c\u0010\u0007\u001a\u0004\u0018\u00010\bX\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\t\u0010\n\"\u0004\b\u000b\u0010\f¨\u0006\u0011"}, d2 = {"Lorg/godotengine/godot/service/GodotService$IncomingHandler;", "Landroid/os/Handler;", "serviceRef", "Ljava/lang/ref/WeakReference;", "Lorg/godotengine/godot/service/GodotService;", "<init>", "(Ljava/lang/ref/WeakReference;)V", "viewHost", "Landroid/view/SurfaceControlViewHost;", "getViewHost", "()Landroid/view/SurfaceControlViewHost;", "setViewHost", "(Landroid/view/SurfaceControlViewHost;)V", "handleMessage", "", NotificationCompat.CATEGORY_MESSAGE, "Landroid/os/Message;", "lib_templateDebug"}, k = 1, mv = {2, 1, 0}, xi = 48)
    private static final class IncomingHandler extends Handler {
        private final WeakReference<GodotService> serviceRef;
        private SurfaceControlViewHost viewHost;

        public IncomingHandler(WeakReference<GodotService> serviceRef) {
            Intrinsics.checkNotNullParameter(serviceRef, "serviceRef");
            this.serviceRef = serviceRef;
        }

        public final SurfaceControlViewHost getViewHost() {
            return this.viewHost;
        }

        public final void setViewHost(SurfaceControlViewHost surfaceControlViewHost) {
            this.viewHost = surfaceControlViewHost;
        }

        @Override // android.os.Handler
        public void handleMessage(Message msg) {
            Intrinsics.checkNotNullParameter(msg, "msg");
            GodotService service = this.serviceRef.get();
            if (service == null) {
                return;
            }
            Log.d(GodotService.TAG, "HandleMessage: " + msg);
            if (msg.replyTo != null) {
                try {
                    RemoteListener serviceListener = service.listener;
                    if (serviceListener == null) {
                        WeakReference weakReference = new WeakReference(this);
                        Messenger replyTo = msg.replyTo;
                        Intrinsics.checkNotNullExpressionValue(replyTo, "replyTo");
                        service.listener = new RemoteListener(weakReference, replyTo);
                    } else if (!Intrinsics.areEqual(serviceListener.getReplyTo(), msg.replyTo)) {
                        Log.e(GodotService.TAG, "Engine is already bound to another client");
                        Messenger messenger = msg.replyTo;
                        Message $this$handleMessage_u24lambda_u240 = Message.obtain();
                        $this$handleMessage_u24lambda_u240.what = 100;
                        $this$handleMessage_u24lambda_u240.getData().putString(GodotService.KEY_ENGINE_ERROR, "ALREADY_BOUND");
                        messenger.send($this$handleMessage_u24lambda_u240);
                        return;
                    }
                    switch (msg.what) {
                        case 0:
                            service.initEngine(msg.getData().getStringArray(GodotService.KEY_COMMAND_LINE_PARAMETERS));
                            break;
                        case 1:
                            service.startEngine();
                            break;
                        case 2:
                            service.stopEngine();
                            break;
                        case 3:
                            service.destroyEngine();
                            break;
                        case 4:
                            if (Build.VERSION.SDK_INT < 30) {
                                Log.e(GodotService.TAG, "SDK version is less than the minimum required (30)");
                                RemoteListener remoteListener = service.listener;
                                if (remoteListener != null) {
                                    RemoteListener.onEngineError$default(remoteListener, EngineError.SCVH_CREATION_FAILED, null, 2, null);
                                }
                            } else {
                                SurfaceControlViewHost currentViewHost = this.viewHost;
                                if (currentViewHost != null) {
                                    Log.i(GodotService.TAG, "Attached Godot engine to SurfaceControlViewHost");
                                    RemoteListener remoteListener2 = service.listener;
                                    if (remoteListener2 != null) {
                                        remoteListener2.onEngineStatusUpdate(EngineStatus.SCVH_CREATED, BundleKt.bundleOf(TuplesKt.to(GodotService.KEY_SURFACE_PACKAGE, currentViewHost.getSurfacePackage())));
                                    }
                                } else {
                                    Bundle msgData = msg.getData();
                                    if (msgData.isEmpty()) {
                                        Log.e(GodotService.TAG, "Invalid message data from binding client.. Aborting");
                                        RemoteListener remoteListener3 = service.listener;
                                        if (remoteListener3 != null) {
                                            RemoteListener.onEngineError$default(remoteListener3, EngineError.SCVH_CREATION_FAILED, null, 2, null);
                                        }
                                    } else {
                                        FrameLayout godotContainerLayout = service.getGodot().getContainerLayout();
                                        if (godotContainerLayout == null) {
                                            Log.e(GodotService.TAG, "Invalid godot layout.. Aborting");
                                            RemoteListener remoteListener4 = service.listener;
                                            if (remoteListener4 != null) {
                                                RemoteListener.onEngineError$default(remoteListener4, EngineError.SCVH_CREATION_FAILED, null, 2, null);
                                            }
                                        } else {
                                            IBinder hostToken = msgData.getBinder(GodotService.KEY_HOST_TOKEN);
                                            int width = msgData.getInt(GodotService.KEY_WIDTH);
                                            int height = msgData.getInt(GodotService.KEY_HEIGHT);
                                            int displayId = msgData.getInt(GodotService.KEY_DISPLAY_ID);
                                            Display display = ((DisplayManager) service.getSystemService(DisplayManager.class)).getDisplay(displayId);
                                            Log.d(GodotService.TAG, "Setting up SurfaceControlViewHost");
                                            SurfaceControlViewHost $this$handleMessage_u24lambda_u241 = new SurfaceControlViewHost(service, display, hostToken);
                                            $this$handleMessage_u24lambda_u241.setView(godotContainerLayout, width, height);
                                            Log.i(GodotService.TAG, "Attached Godot engine to SurfaceControlViewHost");
                                            RemoteListener remoteListener5 = service.listener;
                                            if (remoteListener5 != null) {
                                                remoteListener5.onEngineStatusUpdate(EngineStatus.SCVH_CREATED, BundleKt.bundleOf(TuplesKt.to(GodotService.KEY_SURFACE_PACKAGE, $this$handleMessage_u24lambda_u241.getSurfacePackage())));
                                            }
                                            this.viewHost = $this$handleMessage_u24lambda_u241;
                                        }
                                    }
                                }
                            }
                            break;
                        default:
                            super.handleMessage(msg);
                            break;
                    }
                } catch (RemoteException e) {
                    Log.e(GodotService.TAG, "Unable to handle message", e);
                    return;
                }
                return;
            }
            super.handleMessage(msg);
        }
    }

    /* JADX INFO: compiled from: GodotService.kt */
    @Metadata(d1 = {"\u00004\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010\u0001\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u000e\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0004\b\u0082\u0004\u0018\u00002\u00020\u0001B\u0007¢\u0006\u0004\b\u0002\u0010\u0003J\n\u0010\u0004\u001a\u0004\u0018\u00010\u0005H\u0016J\b\u0010\u0006\u001a\u00020\u0007H\u0016J\u0018\u0010\b\u001a\u0012\u0012\u0004\u0012\u00020\n0\tj\b\u0012\u0004\u0012\u00020\n`\u000bH\u0016J\u0010\u0010\f\u001a\u00020\r2\u0006\u0010\u000e\u001a\u00020\u000fH\u0016J\u0010\u0010\u0010\u001a\u00020\r2\u0006\u0010\u0011\u001a\u00020\u0007H\u0016J\u0010\u0010\u0012\u001a\u00020\r2\u0006\u0010\u0011\u001a\u00020\u0007H\u0016¨\u0006\u0013"}, d2 = {"Lorg/godotengine/godot/service/GodotService$GodotServiceHost;", "Lorg/godotengine/godot/GodotHost;", "<init>", "(Lorg/godotengine/godot/service/GodotService;)V", "getActivity", "", "getGodot", "Lorg/godotengine/godot/Godot;", "getCommandLine", "Ljava/util/ArrayList;", "", "Lkotlin/collections/ArrayList;", "runOnHostThread", "", "action", "Ljava/lang/Runnable;", "onGodotForceQuit", "instance", "onGodotRestartRequested", "lib_templateDebug"}, k = 1, mv = {2, 1, 0}, xi = 48)
    private final class GodotServiceHost implements GodotHost {
        public GodotServiceHost() {
        }

        @Override // org.godotengine.godot.GodotHost
        public /* bridge */ /* synthetic */ Activity getActivity() {
            return (Activity) m1653getActivity();
        }

        /* JADX INFO: renamed from: getActivity, reason: collision with other method in class */
        public Void m1653getActivity() {
            return null;
        }

        @Override // org.godotengine.godot.GodotHost
        public Godot getGodot() {
            return GodotService.this.getGodot();
        }

        @Override // org.godotengine.godot.GodotHost
        public ArrayList<String> getCommandLine() {
            return GodotService.this.commandLineParams;
        }

        @Override // org.godotengine.godot.GodotHost
        public void runOnHostThread(Runnable action) {
            Intrinsics.checkNotNullParameter(action, "action");
            if (!Intrinsics.areEqual(Thread.currentThread(), GodotService.this.handler.getLooper().getThread())) {
                GodotService.this.handler.post(action);
            } else {
                action.run();
            }
        }

        @Override // org.godotengine.godot.GodotHost
        public void onGodotForceQuit(Godot instance) {
            Intrinsics.checkNotNullParameter(instance, "instance");
            if (instance == getGodot()) {
                Log.d(GodotService.TAG, "Force quitting Godot service");
                GodotService.this.forceQuitService();
            }
        }

        @Override // org.godotengine.godot.GodotHost
        public void onGodotRestartRequested(Godot instance) {
            Intrinsics.checkNotNullParameter(instance, "instance");
            if (instance == getGodot()) {
                Log.d(GodotService.TAG, "Restarting Godot service");
                RemoteListener remoteListener = GodotService.this.listener;
                if (remoteListener != null) {
                    remoteListener.onEngineRestartRequested();
                }
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final Godot getGodot() {
        return (Godot) this.godot.getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Godot godot_delegate$lambda$0(GodotService this$0) {
        Godot.Companion companion = Godot.INSTANCE;
        Context applicationContext = this$0.getApplicationContext();
        Intrinsics.checkNotNullExpressionValue(applicationContext, "getApplicationContext(...)");
        return companion.getInstance(applicationContext);
    }

    @Override // android.app.Service
    public void onCreate() {
        Log.d(TAG, "OnCreate");
        super.onCreate();
    }

    @Override // android.app.Service
    public int onStartCommand(Intent intent, int flags, int startId) {
        Log.d(TAG, "Processing start command " + intent);
        Message msg = intent != null ? (Message) intent.getParcelableExtra(EXTRA_MSG_PAYLOAD) : null;
        if (msg != null) {
            this.handler.sendMessage(msg);
            return 2;
        }
        return 2;
    }

    protected void updateCommandLineParams(List<String> args) {
        Intrinsics.checkNotNullParameter(args, "args");
        this.commandLineParams.clear();
        if (!args.isEmpty()) {
            this.commandLineParams.addAll(args);
        }
    }

    private final boolean performEngineInitialization() {
        String errorMessage;
        Log.d(TAG, "Performing engine initialization");
        try {
            Godot godot = getGodot();
            GodotServiceHost godotServiceHost = this.godotHost;
            ArrayList<String> commandLine = this.godotHost.getCommandLine();
            Set<GodotPlugin> hostPlugins = this.godotHost.getHostPlugins(getGodot());
            Intrinsics.checkNotNullExpressionValue(hostPlugins, "getHostPlugins(...)");
            if (!godot.initEngine(godotServiceHost, commandLine, hostPlugins)) {
                throw new IllegalStateException("Unable to initialize Godot engine layer");
            }
            if (Godot.onInitRenderView$default(getGodot(), this.godotHost, null, 2, null) == null) {
                throw new IllegalStateException("Unable to initialize engine render view");
            }
            return true;
        } catch (IllegalStateException e) {
            Log.e(TAG, "Engine initialization failed", e);
            if (TextUtils.isEmpty(e.getMessage())) {
                errorMessage = getString(R.string.error_engine_setup_message);
            } else {
                errorMessage = e.getMessage();
                Intrinsics.checkNotNull(errorMessage);
            }
            Intrinsics.checkNotNull(errorMessage);
            Godot godot2 = getGodot();
            String string = getString(R.string.text_error_title);
            Intrinsics.checkNotNullExpressionValue(string, "getString(...)");
            godot2.alert(errorMessage, string, new Runnable() { // from class: org.godotengine.godot.service.GodotService$$ExternalSyntheticLambda1
                @Override // java.lang.Runnable
                public final void run() {
                    GodotService.performEngineInitialization$lambda$1(this.f$0);
                }
            });
            return false;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void performEngineInitialization$lambda$1(GodotService this$0) {
        Godot.destroyAndKillProcess$default(this$0.getGodot(), null, 1, null);
    }

    @Override // android.app.Service
    public void onDestroy() {
        Log.d(TAG, "OnDestroy");
        super.onDestroy();
        destroyEngine();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void forceQuitService() {
        Log.d(TAG, "Force quitting service");
        stopSelf();
        Process.killProcess(Process.myPid());
        Runtime.getRuntime().exit(0);
    }

    @Override // android.app.Service
    public IBinder onBind(Intent intent) {
        return this.messenger.getBinder();
    }

    @Override // android.app.Service
    public boolean onUnbind(Intent intent) {
        stopEngine();
        return false;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final FrameLayout initEngine(String[] args) {
        if (!getGodot().isInitialized()) {
            boolean z = true;
            if (args != null) {
                if (!(args.length == 0)) {
                    z = false;
                }
            }
            if (!z) {
                updateCommandLineParams(ArraysKt.asList(args));
            }
            if (!performEngineInitialization()) {
                Log.e(TAG, "Unable to initialize Godot engine");
                return null;
            }
            Log.i(TAG, "Engine initialization complete!");
        }
        FrameLayout godotContainerLayout = getGodot().getContainerLayout();
        if (godotContainerLayout == null) {
            RemoteListener remoteListener = this.listener;
            if (remoteListener != null) {
                RemoteListener.onEngineError$default(remoteListener, EngineError.INIT_FAILED, null, 2, null);
            }
        } else {
            Log.i(TAG, "Initialized Godot engine");
            RemoteListener remoteListener2 = this.listener;
            if (remoteListener2 != null) {
                RemoteListener.onEngineStatusUpdate$default(remoteListener2, EngineStatus.INITIALIZED, null, 2, null);
            }
        }
        return godotContainerLayout;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void startEngine() {
        if (!getGodot().isInitialized()) {
            Log.e(TAG, "Attempting to start uninitialized Godot engine instance");
            return;
        }
        Log.d(TAG, "Starting Godot engine");
        getGodot().onStart(this.godotHost);
        getGodot().onResume(this.godotHost);
        RemoteListener remoteListener = this.listener;
        if (remoteListener != null) {
            RemoteListener.onEngineStatusUpdate$default(remoteListener, EngineStatus.STARTED, null, 2, null);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void stopEngine() {
        if (!getGodot().isInitialized()) {
            Log.e(TAG, "Attempting to stop uninitialized Godot engine instance");
            return;
        }
        Log.d(TAG, "Stopping Godot engine");
        getGodot().onPause(this.godotHost);
        getGodot().onStop(this.godotHost);
        RemoteListener remoteListener = this.listener;
        if (remoteListener != null) {
            RemoteListener.onEngineStatusUpdate$default(remoteListener, EngineStatus.STOPPED, null, 2, null);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void destroyEngine() {
        if (!getGodot().isInitialized()) {
            return;
        }
        getGodot().onDestroy(this.godotHost);
        RemoteListener remoteListener = this.listener;
        if (remoteListener != null) {
            RemoteListener.onEngineStatusUpdate$default(remoteListener, EngineStatus.DESTROYED, null, 2, null);
        }
        this.listener = null;
        forceQuitService();
    }
}
