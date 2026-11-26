package com.huawei.hms.ads;

import android.net.Uri;

/* JADX INFO: loaded from: classes3.dex */
public class w extends Video {
    private Uri Code;
    private int I;
    private Float V;

    public w(com.huawei.openalliance.ad.inter.data.u uVar) {
        if (uVar != null) {
            this.Code = Uri.parse(uVar.V());
            this.V = uVar.g();
            this.I = uVar.I();
        }
    }

    @Override // com.huawei.hms.ads.Video
    public float getAspectRatio() {
        Float f10 = this.V;
        if (f10 == null) {
            return 1.7777778f;
        }
        return f10.floatValue();
    }

    @Override // com.huawei.hms.ads.Video
    public int getDuration() {
        return this.I;
    }

    @Override // com.huawei.hms.ads.Video
    public Uri getUri() {
        return this.Code;
    }
}
