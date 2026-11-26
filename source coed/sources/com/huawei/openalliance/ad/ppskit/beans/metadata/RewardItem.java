package com.huawei.openalliance.ad.ppskit.beans.metadata;

import com.huawei.openalliance.ad.ppskit.beans.base.RspBean;
import java.io.Serializable;

/* JADX INFO: loaded from: classes3.dex */
public class RewardItem extends RspBean implements Serializable {
    private static final long serialVersionUID = 30413300;
    private int amount;
    private String type;

    public String a() {
        return this.type;
    }

    public void a(int i10) {
        this.amount = i10;
    }

    public void a(String str) {
        this.type = str;
    }

    public int b() {
        return this.amount;
    }
}
