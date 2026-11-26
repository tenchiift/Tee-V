package com.unity3d.services.core.fid;

import android.content.Context;
import com.unity3d.services.core.reflection.GenericBridge;
import java.util.Collections;

/* JADX INFO: loaded from: classes3.dex */
public final class FIdStaticBridge extends GenericBridge {
    public FIdStaticBridge() {
        super(Collections.singletonMap(Constants.GET_INSTANCE, new Class[]{Context.class}), false);
    }

    @Override // com.unity3d.services.core.reflection.GenericBridge
    public String getClassName() {
        return Constants.Companion.getClassName();
    }

    public final FIdBridge getInstance(Context context) {
        Object objCallNonVoidMethod = callNonVoidMethod(Constants.GET_INSTANCE, null, context);
        if (objCallNonVoidMethod != null) {
            return new FIdBridge(objCallNonVoidMethod);
        }
        return null;
    }
}
