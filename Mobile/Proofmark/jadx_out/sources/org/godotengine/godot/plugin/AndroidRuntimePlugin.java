package org.godotengine.godot.plugin;

import android.app.Activity;
import android.content.ContentResolver;
import android.content.Context;
import android.net.Uri;
import android.util.Log;
import java.lang.reflect.InvocationHandler;
import java.lang.reflect.Method;
import java.lang.reflect.Proxy;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collection;
import java.util.List;
import kotlin.Metadata;
import kotlin.collections.ArraysKt;
import kotlin.jvm.JvmStatic;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import org.godotengine.godot.Godot;
import org.godotengine.godot.variant.Callable;

/* JADX INFO: compiled from: AndroidRuntimePlugin.kt */
/* JADX INFO: loaded from: classes10.dex */
@Metadata(d1 = {"\u0000B\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000b\n\u0002\b\u0004\u0018\u0000 \u00172\u00020\u0001:\u0001\u0017B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003¢\u0006\u0004\b\u0004\u0010\u0005J\b\u0010\u0006\u001a\u00020\u0007H\u0016J\n\u0010\b\u001a\u0004\u0018\u00010\tH\u0007J\n\u0010\n\u001a\u0004\u0018\u00010\u000bH\u0017J\u0010\u0010\f\u001a\u00020\r2\u0006\u0010\u000e\u001a\u00020\u000fH\u0007J\u0016\u0010\u0010\u001a\b\u0012\u0004\u0012\u00020\u00120\u00112\u0006\u0010\u000e\u001a\u00020\u000fH\u0007J\u0018\u0010\u0013\u001a\u00020\u00142\u0006\u0010\u0015\u001a\u00020\u00072\u0006\u0010\u0016\u001a\u00020\u0014H\u0007¨\u0006\u0018"}, d2 = {"Lorg/godotengine/godot/plugin/AndroidRuntimePlugin;", "Lorg/godotengine/godot/plugin/GodotPlugin;", "godot", "Lorg/godotengine/godot/Godot;", "<init>", "(Lorg/godotengine/godot/Godot;)V", "getPluginName", "", "getApplicationContext", "Landroid/content/Context;", "getActivity", "Landroid/app/Activity;", "createRunnableFromGodotCallable", "Ljava/lang/Runnable;", "godotCallable", "Lorg/godotengine/godot/variant/Callable;", "createCallableFromGodotCallable", "Ljava/util/concurrent/Callable;", "", "updatePersistableUriPermission", "", "uriString", "persist", "Companion", "lib_templateDebug"}, k = 1, mv = {2, 1, 0}, xi = 48)
public final class AndroidRuntimePlugin extends GodotPlugin {

    /* JADX INFO: renamed from: Companion, reason: from kotlin metadata */
    public static final Companion INSTANCE = new Companion(null);
    private static final String TAG = AndroidRuntimePlugin.class.getSimpleName();

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public AndroidRuntimePlugin(Godot godot) {
        super(godot);
        Intrinsics.checkNotNullParameter(godot, "godot");
    }

    /* JADX INFO: compiled from: AndroidRuntimePlugin.kt */
    @Metadata(d1 = {"\u00002\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0010\u000e\n\u0002\b\u0003\n\u0002\u0010\u0011\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\t\n\u0002\b\u0002\b\u0086\u0003\u0018\u00002\u00020\u0001B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J%\u0010\u0007\u001a\u0004\u0018\u00010\u00012\f\u0010\b\u001a\b\u0012\u0004\u0012\u00020\u00050\t2\u0006\u0010\n\u001a\u00020\u000bH\u0003¢\u0006\u0002\u0010\fJ\u001a\u0010\r\u001a\u0004\u0018\u00010\u00012\u0006\u0010\u000e\u001a\u00020\u00052\u0006\u0010\u000f\u001a\u00020\u0010H\u0003J%\u0010\u0011\u001a\u0004\u0018\u00010\u00012\u0006\u0010\u0012\u001a\u00020\u00132\f\u0010\b\u001a\b\u0012\u0004\u0012\u00020\u00050\tH\u0003¢\u0006\u0002\u0010\u0014R\u0016\u0010\u0004\u001a\n \u0006*\u0004\u0018\u00010\u00050\u0005X\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006\u0015"}, d2 = {"Lorg/godotengine/godot/plugin/AndroidRuntimePlugin$Companion;", "", "<init>", "()V", "TAG", "", "kotlin.jvm.PlatformType", "generateProxyInstance", "interfaces", "", "invocationHandler", "Ljava/lang/reflect/InvocationHandler;", "([Ljava/lang/String;Ljava/lang/reflect/InvocationHandler;)Ljava/lang/Object;", "createProxyFromGodotCallable", "interfaceName", "godotCallable", "Lorg/godotengine/godot/variant/Callable;", "createProxyFromGodotObjectID", "godotObjectID", "", "(J[Ljava/lang/String;)Ljava/lang/Object;", "lib_templateDebug"}, k = 1, mv = {2, 1, 0}, xi = 48)
    public static final class Companion {
        public /* synthetic */ Companion(DefaultConstructorMarker defaultConstructorMarker) {
            this();
        }

        private Companion() {
        }

        /* JADX INFO: Access modifiers changed from: private */
        @JvmStatic
        public final Object generateProxyInstance(String[] interfaces, InvocationHandler invocationHandler) {
            try {
                Collection destination$iv$iv = new ArrayList(interfaces.length);
                for (String str : interfaces) {
                    destination$iv$iv.add(Class.forName(str));
                }
                Collection thisCollection$iv = (List) destination$iv$iv;
                Class[] interfaceClasses = (Class[]) thisCollection$iv.toArray(new Class[0]);
                Object proxy = Proxy.newProxyInstance(invocationHandler.getClass().getClassLoader(), interfaceClasses, invocationHandler);
                return proxy;
            } catch (Exception e) {
                Log.w(AndroidRuntimePlugin.TAG, "Error generating Godot proxy for interfaces " + ArraysKt.joinToString$default(interfaces, ",", (CharSequence) null, (CharSequence) null, 0, (CharSequence) null, (Function1) null, 62, (Object) null), e);
                return null;
            }
        }

        /* JADX INFO: Access modifiers changed from: private */
        @JvmStatic
        public final Object createProxyFromGodotCallable(final String interfaceName, final Callable godotCallable) {
            return generateProxyInstance(new String[]{interfaceName}, new InvocationHandler() { // from class: org.godotengine.godot.plugin.AndroidRuntimePlugin$Companion$$ExternalSyntheticLambda0
                @Override // java.lang.reflect.InvocationHandler
                public final Object invoke(Object obj, Method method, Object[] objArr) {
                    return AndroidRuntimePlugin.Companion.createProxyFromGodotCallable$lambda$1(interfaceName, godotCallable, obj, method, objArr);
                }
            });
        }

        /* JADX INFO: Access modifiers changed from: private */
        /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
        public static final Object createProxyFromGodotCallable$lambda$1(String $interfaceName, Callable $godotCallable, Object proxy, Method method, Object[] args) {
            String name = method.getName();
            if (name != null) {
                switch (name.hashCode()) {
                    case -1776922004:
                        if (name.equals("toString")) {
                            return "Godot Callable Proxy for " + $interfaceName;
                        }
                        break;
                    case -1295482945:
                        if (name.equals("equals")) {
                            return Boolean.valueOf(proxy == args[0]);
                        }
                        break;
                    case 147696667:
                        if (name.equals("hashCode")) {
                            return Integer.valueOf($godotCallable.hashCode());
                        }
                        break;
                }
            }
            Object[] objArr = args == null ? new Object[0] : args;
            return $godotCallable.call(Arrays.copyOf(objArr, objArr.length));
        }

        /* JADX INFO: Access modifiers changed from: private */
        @JvmStatic
        public final Object createProxyFromGodotObjectID(final long godotObjectID, final String[] interfaces) {
            return generateProxyInstance(interfaces, new InvocationHandler() { // from class: org.godotengine.godot.plugin.AndroidRuntimePlugin$Companion$$ExternalSyntheticLambda1
                @Override // java.lang.reflect.InvocationHandler
                public final Object invoke(Object obj, Method method, Object[] objArr) {
                    return AndroidRuntimePlugin.Companion.createProxyFromGodotObjectID$lambda$2(interfaces, godotObjectID, obj, method, objArr);
                }
            });
        }

        /* JADX INFO: Access modifiers changed from: private */
        /* JADX WARN: Code duplicated, block: B:21:0x006d  */
        /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
        public static final Object createProxyFromGodotObjectID$lambda$2(String[] $interfaces, long $godotObjectID, Object proxy, Method method, Object[] args) {
            String methodName = method.getName();
            if (methodName != null) {
                switch (methodName.hashCode()) {
                    case -1776922004:
                        if (methodName.equals("toString")) {
                            return "Godot Object Proxy for " + ArraysKt.joinToString$default($interfaces, ",", (CharSequence) null, (CharSequence) null, 0, (CharSequence) null, (Function1) null, 62, (Object) null);
                        }
                        break;
                    case -1295482945:
                        if (methodName.equals("equals")) {
                            return Boolean.valueOf(proxy == args[0]);
                        }
                        break;
                    case 147696667:
                        if (methodName.equals("hashCode")) {
                            return Integer.valueOf(Long.hashCode($godotObjectID));
                        }
                        break;
                    default:
                        break;
                }
            }
            Callable.Companion companion = Callable.INSTANCE;
            Intrinsics.checkNotNull(methodName);
            Object[] objArr = args == null ? new Object[0] : args;
            return companion.call($godotObjectID, methodName, Arrays.copyOf(objArr, objArr.length));
        }
    }

    @JvmStatic
    private static final Object generateProxyInstance(String[] interfaces, InvocationHandler invocationHandler) {
        return INSTANCE.generateProxyInstance(interfaces, invocationHandler);
    }

    @JvmStatic
    private static final Object createProxyFromGodotCallable(String interfaceName, Callable godotCallable) {
        return INSTANCE.createProxyFromGodotCallable(interfaceName, godotCallable);
    }

    @JvmStatic
    private static final Object createProxyFromGodotObjectID(long godotObjectID, String[] interfaces) {
        return INSTANCE.createProxyFromGodotObjectID(godotObjectID, interfaces);
    }

    @Override // org.godotengine.godot.plugin.GodotPlugin
    public String getPluginName() {
        return "AndroidRuntime";
    }

    @UsedByGodot
    public final Context getApplicationContext() {
        Activity activity = getActivity();
        if (activity != null) {
            return activity.getApplicationContext();
        }
        return null;
    }

    @Override // org.godotengine.godot.plugin.GodotPlugin
    @UsedByGodot
    public Activity getActivity() {
        return super.getActivity();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void createRunnableFromGodotCallable$lambda$0(Callable $godotCallable) {
        $godotCallable.call(new Object[0]);
    }

    @UsedByGodot
    public final Runnable createRunnableFromGodotCallable(final Callable godotCallable) {
        Intrinsics.checkNotNullParameter(godotCallable, "godotCallable");
        return new Runnable() { // from class: org.godotengine.godot.plugin.AndroidRuntimePlugin$$ExternalSyntheticLambda1
            @Override // java.lang.Runnable
            public final void run() {
                AndroidRuntimePlugin.createRunnableFromGodotCallable$lambda$0(godotCallable);
            }
        };
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Object createCallableFromGodotCallable$lambda$1(Callable $godotCallable) {
        return $godotCallable.call(new Object[0]);
    }

    @UsedByGodot
    public final java.util.concurrent.Callable<Object> createCallableFromGodotCallable(final Callable godotCallable) {
        Intrinsics.checkNotNullParameter(godotCallable, "godotCallable");
        return new java.util.concurrent.Callable() { // from class: org.godotengine.godot.plugin.AndroidRuntimePlugin$$ExternalSyntheticLambda0
            @Override // java.util.concurrent.Callable
            public final Object call() {
                return AndroidRuntimePlugin.createCallableFromGodotCallable$lambda$1(godotCallable);
            }
        };
    }

    @UsedByGodot
    public final boolean updatePersistableUriPermission(String uriString, boolean persist) {
        Intrinsics.checkNotNullParameter(uriString, "uriString");
        try {
            Uri uri = Uri.parse(uriString);
            Intrinsics.checkExpressionValueIsNotNull(uri, "Uri.parse(this)");
            ContentResolver contentResolver = getContext().getContentResolver();
            if (persist) {
                contentResolver.takePersistableUriPermission(uri, 3);
                return true;
            }
            contentResolver.releasePersistableUriPermission(uri, 3);
            return true;
        } catch (RuntimeException e) {
            Log.d(TAG, "Error updating persistable permission: ", e);
            return false;
        }
    }
}
