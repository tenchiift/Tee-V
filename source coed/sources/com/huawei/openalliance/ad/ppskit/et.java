package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import com.huawei.android.hms.ppskit.d;

/* JADX INFO: loaded from: classes3.dex */
public class et extends bk {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final String f15638b = "CmdStartVideoCache";

    public et() {
        super(ez.H);
    }

    @Override // com.huawei.openalliance.ad.ppskit.bk, com.huawei.openalliance.ad.ppskit.fa
    public void a(Context context, String str, String str2, String str3, d dVar) {
        lw.b(f15638b, "stopCache");
        iz.a(context).h();
    }
}
