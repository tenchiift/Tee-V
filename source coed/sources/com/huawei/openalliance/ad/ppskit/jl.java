package com.huawei.openalliance.ad.ppskit;

import android.graphics.Bitmap;

/* JADX INFO: loaded from: classes3.dex */
class jl {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    int f16425a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    Bitmap f16426b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    int f16427c;

    public jl() {
    }

    public jl(int i10, Bitmap bitmap, int i11) {
        this.f16425a = i10;
        this.f16426b = bitmap;
        this.f16427c = i11;
    }

    public jl a() {
        jl jlVar = new jl();
        jlVar.f16425a = this.f16425a;
        jlVar.f16427c = this.f16427c;
        return jlVar;
    }

    public String toString() {
        StringBuilder sb2 = new StringBuilder("GifFrame{frameIndex=");
        sb2.append(this.f16425a);
        sb2.append(", delay=");
        return androidx.appcompat.widget.y.f(sb2, this.f16427c, '}');
    }
}
