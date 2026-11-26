package com.unity3d.ads.core.data.datasource;

import cc.r;
import gc.d;
import kotlin.jvm.internal.m;
import pc.l;

/* JADX INFO: loaded from: classes3.dex */
public final class AndroidFIdDataSource$invoke$1$1$1$1 extends m implements l<String, r> {
    final /* synthetic */ d<String> $cont;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    /* JADX WARN: Multi-variable type inference failed */
    public AndroidFIdDataSource$invoke$1$1$1$1(d<? super String> dVar) {
        super(1);
        this.$cont = dVar;
    }

    @Override // pc.l
    public /* bridge */ /* synthetic */ Object invoke(Object obj) {
        invoke((String) obj);
        return r.f5602a;
    }

    public final void invoke(String str) {
        this.$cont.resumeWith(str);
    }
}
