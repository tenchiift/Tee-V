package com.unity3d.services.core.network.core;

import cc.r;
import kotlin.jvm.internal.m;
import org.chromium.net.UrlRequest;
import pc.l;

/* JADX INFO: loaded from: classes3.dex */
public final class CronetClient$execute$2$2 extends m implements l<Throwable, r> {
    final /* synthetic */ UrlRequest $req;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public CronetClient$execute$2$2(UrlRequest urlRequest) {
        super(1);
        this.$req = urlRequest;
    }

    @Override // pc.l
    public /* bridge */ /* synthetic */ Object invoke(Object obj) {
        invoke((Throwable) obj);
        return r.f5602a;
    }

    public final void invoke(Throwable th2) {
        this.$req.cancel();
    }
}
