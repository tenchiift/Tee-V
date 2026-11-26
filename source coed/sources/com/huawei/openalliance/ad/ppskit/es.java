package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import com.huawei.android.hms.ppskit.d;
import com.huawei.openalliance.ad.ppskit.utils.de;

/* JADX INFO: loaded from: classes3.dex */
public class es extends bk {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final String f15637b = "CmdStartVideoCache";

    public es() {
        super(ez.H);
    }

    @Override // com.huawei.openalliance.ad.ppskit.bk, com.huawei.openalliance.ad.ppskit.fa
    public void a(Context context, String str, String str2, String str3, d dVar) {
        Integer numF = de.f(str3);
        lw.b(f15637b, "startCache:" + numF);
        if (numF != null) {
            br.a(context, str, numF.intValue());
        }
    }
}
