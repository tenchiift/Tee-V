package com.huawei.hms.ads;

import android.content.Context;
import com.huawei.openalliance.ad.inter.data.AdContentData;

/* JADX INFO: loaded from: classes3.dex */
public abstract class dk {
    protected Context Code;
    private dk I;
    private a V;

    public interface a {
        void Code(com.huawei.openalliance.ad.inter.data.AppInfo appInfo);

        void V(com.huawei.openalliance.ad.inter.data.AppInfo appInfo);
    }

    public dk(Context context) {
        this.Code = context;
    }

    public Context Code() {
        return this.Code;
    }

    public void Code(a aVar) {
        this.V = aVar;
    }

    public void Code(dk dkVar) {
        this.I = dkVar;
    }

    public void Code(com.huawei.openalliance.ad.inter.data.AppInfo appInfo) {
        a aVar = this.V;
        if (aVar != null) {
            aVar.Code(appInfo);
        }
    }

    public abstract void Code(com.huawei.openalliance.ad.inter.data.AppInfo appInfo, AdContentData adContentData, long j);

    public void V(com.huawei.openalliance.ad.inter.data.AppInfo appInfo) {
        a aVar = this.V;
        if (aVar != null) {
            aVar.V(appInfo);
        }
    }

    public void V(com.huawei.openalliance.ad.inter.data.AppInfo appInfo, AdContentData adContentData, long j) {
        dk dkVar = this.I;
        if (dkVar == null) {
            V(appInfo);
        } else {
            dkVar.Code(this.V);
            this.I.Code(appInfo, adContentData, j);
        }
    }
}
