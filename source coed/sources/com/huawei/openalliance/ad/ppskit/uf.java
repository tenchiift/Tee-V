package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import com.huawei.openalliance.ad.ppskit.beans.metadata.ApkInfo;
import com.huawei.openalliance.ad.ppskit.beans.metadata.Content;
import com.huawei.openalliance.ad.ppskit.beans.metadata.MetaData;

/* JADX INFO: loaded from: classes3.dex */
public class uf extends ug {
    public uf(Context context) {
        super(context);
    }

    @Override // com.huawei.openalliance.ad.ppskit.ug
    public String a() {
        return "AppPropagandaFilter";
    }

    @Override // com.huawei.openalliance.ad.ppskit.ug
    public boolean a(Content content) {
        String strA;
        String str;
        MetaData metaDataC = content.c();
        if (metaDataC == null) {
            strA = a();
            str = "isNeedDiscard metaData is null";
        } else {
            ApkInfo apkInfoP = metaDataC.p();
            if (apkInfoP != null) {
                if (com.huawei.openalliance.ad.ppskit.utils.n.a(this.f18017a, apkInfoP.a())) {
                    if (com.huawei.openalliance.ad.ppskit.utils.n.a(this.f18017a, metaDataC.l(), apkInfoP.a()) == null) {
                        lw.c(a(), "isNeedDiscard intent check fail");
                        return true;
                    }
                }
                return false;
            }
            strA = a();
            str = "isNeedDiscard apkInfo is null";
        }
        lw.c(strA, str);
        return false;
    }

    @Override // com.huawei.openalliance.ad.ppskit.ug, com.huawei.openalliance.ad.ppskit.uj
    public int b() {
        return 4;
    }
}
