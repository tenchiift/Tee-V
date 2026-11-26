package com.huawei.hms.ads;

import android.graphics.Bitmap;

/* JADX INFO: loaded from: classes3.dex */
class du {
    int Code;
    int I;
    Bitmap V;

    public du() {
    }

    public du(int i10, Bitmap bitmap, int i11) {
        this.Code = i10;
        this.V = bitmap;
        this.I = i11;
    }

    public du Code() {
        du duVar = new du();
        duVar.Code = this.Code;
        duVar.I = this.I;
        return duVar;
    }

    public String toString() {
        StringBuilder sb2 = new StringBuilder("GifFrame{frameIndex=");
        sb2.append(this.Code);
        sb2.append(", delay=");
        return androidx.appcompat.widget.y.f(sb2, this.I, '}');
    }
}
