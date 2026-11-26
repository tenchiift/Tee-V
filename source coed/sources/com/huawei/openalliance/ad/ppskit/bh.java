package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import android.text.TextUtils;
import com.huawei.android.hms.ppskit.d;

/* JADX INFO: loaded from: classes3.dex */
public abstract class bh extends bk {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final String f14030b = "AccessCheckCommand";

    public bh(String str) {
        super(str);
    }

    @Override // com.huawei.openalliance.ad.ppskit.bk, com.huawei.openalliance.ad.ppskit.fa
    public String a(Context context, String str, String str2, String str3) throws IllegalAccessException {
        if (a(context, str)) {
            return b(context, str, str2, str3);
        }
        throw new IllegalAccessException("not in allow list");
    }

    @Override // com.huawei.openalliance.ad.ppskit.bk, com.huawei.openalliance.ad.ppskit.fa
    public void a(Context context, String str, String str2, String str3, d dVar) throws IllegalAccessException {
        if (!a(context, str)) {
            throw new IllegalAccessException("not in allow list");
        }
        b(context, str, str2, str3, dVar);
    }

    public boolean a(Context context, String str) {
        if (TextUtils.isEmpty(str)) {
            return false;
        }
        return com.huawei.openalliance.ad.ppskit.constant.ga.a(str, com.huawei.openalliance.ad.ppskit.utils.n.d(context, str));
    }

    public String b(Context context, String str, String str2, String str3) {
        return "";
    }

    public void b(Context context, String str, String str2, String str3, d dVar) {
    }
}
