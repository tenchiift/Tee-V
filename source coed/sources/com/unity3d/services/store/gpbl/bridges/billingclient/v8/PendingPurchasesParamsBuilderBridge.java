package com.unity3d.services.store.gpbl.bridges.billingclient.v8;

import cc.j;
import com.unity3d.services.core.reflection.GenericBridge;
import dc.b0;
import kotlin.jvm.internal.g;

/* JADX INFO: loaded from: classes3.dex */
public final class PendingPurchasesParamsBuilderBridge extends GenericBridge {
    private static final String BUILD_METHOD = "build";
    public static final Companion Companion = new Companion(null);
    private static final String ENABLE_ONE_TIME_PRODUCT_METHOD = "enableOneTimeProducts";
    private final Object builderInstance;

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(g gVar) {
            this();
        }
    }

    public PendingPurchasesParamsBuilderBridge(Object obj) {
        super(b0.e(new j(ENABLE_ONE_TIME_PRODUCT_METHOD, new Class[0]), new j(BUILD_METHOD, new Class[0])));
        this.builderInstance = obj;
    }

    public final PendingPurchasesParamsBridge build() {
        return new PendingPurchasesParamsBridge(callNonVoidMethod(BUILD_METHOD, this.builderInstance, new Object[0]));
    }

    public final PendingPurchasesParamsBuilderBridge enableOneTimeProducts() {
        callVoidMethod(ENABLE_ONE_TIME_PRODUCT_METHOD, this.builderInstance, new Object[0]);
        return this;
    }

    @Override // com.unity3d.services.core.reflection.GenericBridge
    public String getClassName() {
        return "com.android.billingclient.api.PendingPurchasesParams$Builder";
    }
}
