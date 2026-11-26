package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import android.text.TextUtils;
import android.view.View;
import com.huawei.android.util.HwNotchSizeUtil;
import com.huawei.openalliance.ad.ppskit.beans.inner.CountryCodeBean;
import com.huawei.openalliance.ad.ppskit.utils.dh;
import com.huawei.openalliance.ad.ppskit.utils.dl;

/* JADX INFO: loaded from: classes3.dex */
public class ae extends y {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final String f13851c = "HwDeviceImpl";

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private static final String f13852d = "156";

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private static final String f13853e = "true";

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private static aj f13854f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private static final byte[] f13855g = new byte[0];

    private ae(Context context) {
        super(context);
    }

    public static aj b(Context context) {
        return c(context);
    }

    private String b(String str) {
        String strA = dh.a(str);
        return strA == null ? "NOT_FOUND" : strA;
    }

    private static aj c(Context context) {
        aj ajVar;
        synchronized (f13855g) {
            try {
                if (f13854f == null) {
                    f13854f = new ae(context);
                }
                ajVar = f13854f;
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return ajVar;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public String m() {
        String strB = b("hw_sc.build.platform.version");
        this.f20019b.h(strB);
        return strB;
    }

    @Override // com.huawei.openalliance.ad.ppskit.w, com.huawei.openalliance.ad.ppskit.aj
    public int a(View view) {
        try {
            if (!HwNotchSizeUtil.hasNotchInScreen()) {
                return 0;
            }
            int[] notchSize = HwNotchSizeUtil.getNotchSize();
            if (notchSize.length >= 2) {
                return notchSize[1];
            }
            return 0;
        } catch (Throwable th2) {
            androidx.appcompat.widget.q.e("getNotchHeight error:", f13851c, th2);
            return 0;
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.w, com.huawei.openalliance.ad.ppskit.aj
    public boolean a() {
        return "156".equals(dh.a("ro.config.hw_optb"));
    }

    @Override // com.huawei.openalliance.ad.ppskit.w, com.huawei.openalliance.ad.ppskit.aj
    public String e() {
        String strK = this.f20019b.k();
        if (TextUtils.isEmpty(strK)) {
            strK = m();
        } else if (dl.a("getHosVersionName")) {
            com.huawei.openalliance.ad.ppskit.utils.r.d(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.ae.1
                @Override // java.lang.Runnable
                public void run() {
                    ae.this.m();
                }
            });
        }
        if (TextUtils.equals("NOT_FOUND", strK)) {
            return null;
        }
        return strK;
    }

    @Override // com.huawei.openalliance.ad.ppskit.w, com.huawei.openalliance.ad.ppskit.aj
    public boolean f() {
        return !TextUtils.isEmpty(e());
    }

    @Override // com.huawei.openalliance.ad.ppskit.w, com.huawei.openalliance.ad.ppskit.aj
    public Integer g() {
        return Integer.valueOf(com.huawei.openalliance.ad.ppskit.utils.bb.a.f18358a);
    }

    @Override // com.huawei.openalliance.ad.ppskit.w, com.huawei.openalliance.ad.ppskit.aj
    public boolean i() {
        return com.huawei.openalliance.ad.ppskit.utils.ah.h(this.f20018a);
    }

    @Override // com.huawei.openalliance.ad.ppskit.w, com.huawei.openalliance.ad.ppskit.aj
    public String j() {
        return dh.a(CountryCodeBean.VENDOR_SYSTEMPROP);
    }

    @Override // com.huawei.openalliance.ad.ppskit.w, com.huawei.openalliance.ad.ppskit.aj
    public String k() {
        return dh.a("ro.hw.country");
    }

    @Override // com.huawei.openalliance.ad.ppskit.w, com.huawei.openalliance.ad.ppskit.aj
    public boolean l() {
        return "true".equalsIgnoreCase(dh.a("hw_mc.pure_mode.enable"));
    }
}
