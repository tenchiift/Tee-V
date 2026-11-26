package com.unity3d.services.store.gpbl.bridges.billingclient.v8;

import a0.a;
import cc.j;
import com.unity3d.services.core.reflection.GenericBridge;
import dc.b0;
import java.lang.reflect.InvocationTargetException;
import kotlin.jvm.internal.g;

/* JADX INFO: loaded from: classes3.dex */
public final class PendingPurchasesParamsBridge extends GenericBridge {
    public static final Companion Companion = new Companion(null);
    public static final String NEW_BUILDER_METHOD_NAME = "newBuilder";
    private final Object pendingPurchasesParamsInternalInstance;

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(g gVar) {
            this();
        }

        private final Object callNonVoidStaticMethod(String str) throws IllegalAccessException, InvocationTargetException {
            Object objInvoke = getClassForParams().getMethod(str, null).invoke(null, null);
            if (objInvoke != null) {
                return objInvoke;
            }
            throw new IllegalStateException(a.b("Static method ", str, " returned null"));
        }

        public final Class<?> getClassForParams() {
            return Class.forName("com.android.billingclient.api.PendingPurchasesParams");
        }

        public final PendingPurchasesParamsBuilderBridge newBuilder() {
            return new PendingPurchasesParamsBuilderBridge(callNonVoidStaticMethod("newBuilder"));
        }
    }

    public PendingPurchasesParamsBridge(Object obj) {
        super(b0.e(new j("newBuilder", new Class[0])));
        this.pendingPurchasesParamsInternalInstance = obj;
    }

    @Override // com.unity3d.services.core.reflection.GenericBridge
    public String getClassName() {
        return "com.android.billingclient.api.PendingPurchasesParams";
    }

    public final Object getInternalClass() {
        return this.pendingPurchasesParamsInternalInstance;
    }
}
