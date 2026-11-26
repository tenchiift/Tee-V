package com.huawei.openalliance.ad.ppskit;

import android.text.TextUtils;
import android.util.Log;

/* JADX INFO: loaded from: classes3.dex */
public final class lz extends lu {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final String f16789b = "PPS-";

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final String f16790c = "-pool-thread";

    private lz() {
    }

    public static mc a() {
        return new lz();
    }

    private String a(String str) {
        if (TextUtils.isEmpty(str)) {
            return "";
        }
        if (!str.startsWith(f16789b)) {
            return str;
        }
        int iIndexOf = str.indexOf(f16790c);
        return (str.length() <= 4 || iIndexOf < 4) ? "" : str.substring(4, iIndexOf);
    }

    private void a(String str, int i10, String str2) {
        if (str == null || i10 == 3) {
            return;
        }
        if (i10 == 4) {
            Log.i(str2, str);
            return;
        }
        if (i10 == 5) {
            Log.w(str2, str);
        } else if (i10 != 6) {
            Log.i(str2, str);
        } else {
            Log.e(str2, str);
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.mc
    public mc a(String str, String str2) {
        mc mcVar = this.f16769a;
        if (mcVar != null) {
            mcVar.a(str, str2);
        }
        return this;
    }

    @Override // com.huawei.openalliance.ad.ppskit.mc
    public void a(me meVar, int i10, String str) {
        if (meVar == null) {
            return;
        }
        StringBuilder sbF = androidx.appcompat.app.t.f(str, ".");
        sbF.append(a(meVar.b()));
        String string = sbF.toString();
        a(meVar.c(), i10, string);
        mc mcVar = this.f16769a;
        if (mcVar != null) {
            mcVar.a(meVar, i10, string);
        }
    }
}
