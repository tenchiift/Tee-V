package com.unity3d.services.store.gpbl.bridges.billingclient;

import android.content.Context;
import cc.k;
import com.unity3d.services.store.gpbl.bridges.billingclient.v6.BillingClientBridge;
import com.unity3d.services.store.gpbl.bridges.billingclient.v8.QueryProductDetailsResultsBridge;

/* JADX INFO: loaded from: classes3.dex */
public final class BillingClientAdapterFactory {
    private final BillingClientAdapter createV6Adapter(Context context, int i10) {
        Object aVar;
        try {
            aVar = new com.unity3d.services.store.gpbl.bridges.billingclient.v6.BillingClientAdapter(BillingClientBridge.newBuilder(context), i10);
        } catch (Throwable th2) {
            aVar = new k.a(th2);
        }
        if (aVar instanceof k.a) {
            aVar = null;
        }
        return (BillingClientAdapter) aVar;
    }

    public static /* synthetic */ BillingClientAdapter createV6Adapter$default(BillingClientAdapterFactory billingClientAdapterFactory, Context context, int i10, int i11, Object obj) {
        if ((i11 & 2) != 0) {
            i10 = 6;
        }
        return billingClientAdapterFactory.createV6Adapter(context, i10);
    }

    /* JADX INFO: renamed from: createV8Adapter-IoAF18A, reason: not valid java name */
    private final Object m249createV8AdapterIoAF18A(Context context) {
        try {
            com.unity3d.services.store.gpbl.bridges.billingclient.v8.BillingClientAdapter billingClientAdapter = new com.unity3d.services.store.gpbl.bridges.billingclient.v8.BillingClientAdapter(com.unity3d.services.store.gpbl.bridges.billingclient.v8.BillingClientBridge.Companion.newBuilder(context));
            if (new QueryProductDetailsResultsBridge(new Object()).exists()) {
                return billingClientAdapter;
            }
            throw new FallbackException(7);
        } catch (Throwable th2) {
            return new k.a(th2);
        }
    }

    public final BillingClientAdapter createBillingClientAdapter(Context context) {
        Object objM249createV8AdapterIoAF18A = m249createV8AdapterIoAF18A(context);
        Throwable thA = k.a(objM249createV8AdapterIoAF18A);
        if (thA != null) {
            objM249createV8AdapterIoAF18A = thA instanceof FallbackException ? createV6Adapter(context, ((FallbackException) thA).getDetectedVersion()) : createV6Adapter$default(this, context, 0, 2, null);
        }
        return (BillingClientAdapter) objM249createV8AdapterIoAF18A;
    }
}
