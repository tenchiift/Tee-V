package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import com.huawei.openalliance.ad.ppskit.beans.metadata.Content;

/* JADX INFO: loaded from: classes3.dex */
public class ui extends ug {
    public ui(Context context) {
        super(context);
    }

    @Override // com.huawei.openalliance.ad.ppskit.ug
    public String a() {
        return "ForceFilter";
    }

    @Override // com.huawei.openalliance.ad.ppskit.ug
    public boolean a(Content content) {
        return true;
    }

    @Override // com.huawei.openalliance.ad.ppskit.ug, com.huawei.openalliance.ad.ppskit.uj
    public int b() {
        return 99;
    }
}
