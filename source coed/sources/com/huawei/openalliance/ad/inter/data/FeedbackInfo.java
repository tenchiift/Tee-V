package com.huawei.openalliance.ad.inter.data;

import android.text.TextUtils;
import java.io.Serializable;

/* JADX INFO: loaded from: classes3.dex */
@com.huawei.openalliance.ad.annotations.b
public class FeedbackInfo implements Serializable {
    private static final long serialVersionUID = 30456300;

    /* JADX INFO: renamed from: id, reason: collision with root package name */
    private long f13425id;
    private String label;
    private int type;

    @com.huawei.openalliance.ad.annotations.b
    public String Code() {
        return this.label;
    }

    public void Code(int i10) {
        this.type = i10;
    }

    public void Code(long j) {
        this.f13425id = j;
    }

    public void Code(String str) {
        this.label = str;
    }

    public long I() {
        return this.f13425id;
    }

    @com.huawei.openalliance.ad.annotations.b
    public int V() {
        return this.type;
    }

    public boolean Z() {
        if (TextUtils.isEmpty(this.label)) {
            return false;
        }
        int i10 = this.type;
        return i10 == 1 || i10 == 2 || i10 == 3;
    }
}
