package com.huawei.openalliance.ad.uriaction;

import android.content.Context;
import com.huawei.hms.ads.jq;
import com.huawei.openalliance.ad.inter.data.AdContentData;

/* JADX INFO: loaded from: classes3.dex */
public abstract class q {
    protected jq B;
    private String Code = null;
    protected Context I;
    private q V;
    protected AdContentData Z;

    public q() {
    }

    public q(Context context, AdContentData adContentData) {
        this.I = context;
        this.Z = adContentData;
    }

    public void Code(jq jqVar) {
        this.B = jqVar;
    }

    public void Code(q qVar) {
        this.V = qVar;
    }

    public void Code(String str) {
        this.Code = str;
    }

    public abstract boolean Code();

    public String I() {
        q qVar;
        String str = this.Code;
        return (str != null || (qVar = this.V) == null) ? str : qVar.I();
    }

    public boolean V() {
        q qVar = this.V;
        if (qVar != null) {
            return qVar.Code();
        }
        return false;
    }
}
