package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import com.huawei.openalliance.ad.ppskit.beans.metadata.Content;

/* JADX INFO: loaded from: classes3.dex */
public abstract class ug implements uj {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    protected Context f18017a;

    public ug(Context context) {
        this.f18017a = context.getApplicationContext();
    }

    public abstract String a();

    public abstract boolean a(Content content);

    @Override // com.huawei.openalliance.ad.ppskit.uj
    public boolean a(String str, String str2, String str3, int i10, int i11, Content content) {
        if (content == null) {
            return true;
        }
        if (lw.a()) {
            lw.a(a(), "filterContents adType: %d contentid: %s requestType: %d", Integer.valueOf(i10), content.f(), Integer.valueOf(i11));
        }
        boolean zA = a(content);
        if (zA) {
            lw.b(a(), "contentid %s is discarded", content.f());
        }
        return zA;
    }

    @Override // com.huawei.openalliance.ad.ppskit.uj
    public abstract int b();
}
