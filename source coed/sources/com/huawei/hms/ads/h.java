package com.huawei.hms.ads;

import android.content.Context;
import java.util.List;

/* JADX INFO: loaded from: classes3.dex */
public class h {
    private Context I;
    private com.huawei.openalliance.ad.inter.data.m V;

    public h(Context context, com.huawei.openalliance.ad.inter.data.m mVar) {
        this.V = mVar;
        this.I = context;
    }

    public void Code() {
        com.huawei.openalliance.ad.inter.data.m mVar = this.V;
        if (mVar != null) {
            jh.Code(this.I, mVar.m());
        }
    }

    public void Code(long j, int i10) {
        com.huawei.openalliance.ad.inter.data.m mVar = this.V;
        if (mVar != null) {
            jh.Code(this.I, mVar.m(), j, i10);
        }
    }

    public void Code(Long l10, Integer num, Integer num2, String str) {
        com.huawei.openalliance.ad.inter.data.m mVar = this.V;
        if (mVar != null) {
            jh.Code(this.I, mVar.m(), l10, num, num2, str);
        }
    }

    public void Code(String str) {
        com.huawei.openalliance.ad.inter.data.m mVar = this.V;
        if (mVar == null) {
            ex.V("AdEventProcessor", " native ad is empty");
        } else {
            jh.Code(this.I, mVar.m(), 0, 0, (String) null, str);
        }
    }

    public void Code(String str, String str2) {
        com.huawei.openalliance.ad.inter.data.m mVar = this.V;
        if (mVar != null) {
            jh.Code(this.I, mVar.m(), 0, 0, str, str2);
        }
    }

    public void Code(List<String> list) {
        com.huawei.openalliance.ad.inter.data.m mVar = this.V;
        if (mVar != null) {
            jh.Code(this.I, mVar.m(), 0, 0, list);
        }
    }

    public void V(List<String> list) {
        com.huawei.openalliance.ad.inter.data.m mVar = this.V;
        if (mVar != null) {
            jh.Code(this.I, mVar.m(), 0, 0, list);
        }
    }
}
