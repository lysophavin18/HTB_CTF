package org.godotengine.godot;

import org.godotengine.godot.variant.Callable;

/* JADX INFO: loaded from: classes7.dex */
public interface BuildProvider {
    void buildEnvCancel(int i);

    void buildEnvCleanProject(String str, String str2, Callable callable);

    boolean buildEnvConnect(Callable callable);

    void buildEnvDisconnect();

    int buildEnvExecute(String str, String[] strArr, String str2, String str3, Callable callable, Callable callable2);
}
