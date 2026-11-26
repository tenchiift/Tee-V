package com.huawei.openalliance.ad.ppskit.uriaction;

import android.content.Context;
import com.huawei.openalliance.ad.ppskit.beans.metadata.ApkInfo;
import com.huawei.openalliance.ad.ppskit.beans.metadata.MetaData;
import com.huawei.openalliance.ad.ppskit.db.bean.ContentRecord;
import com.huawei.openalliance.ad.ppskit.lw;
import com.huawei.openalliance.ad.ppskit.th;
import com.huawei.openalliance.ad.ppskit.xe;

/* JADX INFO: loaded from: classes3.dex */
public class c extends xe {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f18090a = "AppEnterAction";

    public c(Context context, ContentRecord contentRecord) {
        super(context, contentRecord);
    }

    @Override // com.huawei.openalliance.ad.ppskit.xe
    public boolean a() {
        ApkInfo apkInfoP;
        lw.b(f18090a, "handle app enter action");
        MetaData metaDataD = this.f20141d.d();
        if (!((metaDataD == null || (apkInfoP = metaDataD.p()) == null) ? false : com.huawei.openalliance.ad.ppskit.utils.n.k(this.f20140c, apkInfoP.a()))) {
            return c();
        }
        b("app");
        if (this.f20142e) {
            th.a(this.f20140c, this.f20141d, (Integer) 1);
        }
        return true;
    }
}
