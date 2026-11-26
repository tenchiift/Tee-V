package com.unity3d.services.core.fid;

import com.google.android.gms.tasks.Task;
import com.google.android.gms.tasks.Tasks;
import com.unity3d.services.core.reflection.GenericBridge;
import java.util.Collections;

/* JADX INFO: loaded from: classes3.dex */
public final class FIdBridge extends GenericBridge {
    private final Object instance;

    public FIdBridge(Object obj) {
        super(Collections.singletonMap(Constants.GET_APP_INSTANCE_ID, new Class[0]), false);
        this.instance = obj;
    }

    public final Task<String> getAppInstanceId() {
        Task<String> task = (Task) callNonVoidMethod(Constants.GET_APP_INSTANCE_ID, this.instance, new Object[0]);
        return task == null ? Tasks.forResult(null) : task;
    }

    @Override // com.unity3d.services.core.reflection.GenericBridge
    public String getClassName() {
        return Constants.Companion.getClassName();
    }
}
