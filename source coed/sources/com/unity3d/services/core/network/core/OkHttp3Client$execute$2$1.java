package com.unity3d.services.core.network.core;

import cc.r;
import kotlin.jvm.internal.m;
import okhttp3.Call;
import pc.l;

/* JADX INFO: loaded from: classes3.dex */
public final class OkHttp3Client$execute$2$1 extends m implements l<Throwable, r> {
    final /* synthetic */ Call $call;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public OkHttp3Client$execute$2$1(Call call) {
        super(1);
        this.$call = call;
    }

    @Override // pc.l
    public /* bridge */ /* synthetic */ Object invoke(Object obj) {
        invoke((Throwable) obj);
        return r.f5602a;
    }

    public final void invoke(Throwable th2) {
        this.$call.cancel();
    }
}
