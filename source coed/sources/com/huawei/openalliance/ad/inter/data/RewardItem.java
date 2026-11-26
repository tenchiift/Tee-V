package com.huawei.openalliance.ad.inter.data;

import com.huawei.openalliance.ad.utils.ax;
import java.io.Serializable;

/* JADX INFO: loaded from: classes3.dex */
@com.huawei.openalliance.ad.annotations.b
public class RewardItem implements Serializable {
    private static final long serialVersionUID = 30424300;
    int amount;
    String type;

    public RewardItem(String str, int i10) {
        this.type = ax.V(str);
        this.amount = i10;
    }

    @com.huawei.openalliance.ad.annotations.b
    public String Code() {
        return this.type;
    }

    public void Code(int i10) {
        this.amount = i10;
    }

    public void Code(String str) {
        this.type = str;
    }

    @com.huawei.openalliance.ad.annotations.b
    public int V() {
        return this.amount;
    }
}
