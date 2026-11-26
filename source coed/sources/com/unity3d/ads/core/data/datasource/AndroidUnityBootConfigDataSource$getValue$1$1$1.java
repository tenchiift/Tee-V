package com.unity3d.ads.core.data.datasource;

import cc.r;
import kotlin.jvm.internal.a0;
import kotlin.jvm.internal.m;
import pc.l;

/* JADX INFO: loaded from: classes3.dex */
public final class AndroidUnityBootConfigDataSource$getValue$1$1$1 extends m implements l<String, r> {
    final /* synthetic */ String $prefix;
    final /* synthetic */ a0<String> $value;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public AndroidUnityBootConfigDataSource$getValue$1$1$1(String str, a0<String> a0Var) {
        super(1);
        this.$prefix = str;
        this.$value = a0Var;
    }

    @Override // pc.l
    public /* bridge */ /* synthetic */ Object invoke(Object obj) {
        invoke((String) obj);
        return r.f5602a;
    }

    /* JADX WARN: Type inference failed for: r3v1, types: [T, java.lang.String] */
    public final void invoke(String str) {
        if (xc.l.w(str, this.$prefix, false)) {
            this.$value.f27018a = str.substring(this.$prefix.length());
        }
    }
}
