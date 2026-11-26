package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import android.text.TextUtils;
import android.view.View;
import com.hihonor.android.util.HwNotchSizeUtil;
import com.huawei.openalliance.ad.ppskit.beans.inner.CountryCodeBean;
import com.huawei.openalliance.ad.ppskit.utils.dh;
import com.huawei.openalliance.ad.ppskit.utils.dl;

/* JADX INFO: loaded from: classes3.dex */
public class ab extends y {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final String f13554c = "HnDeviceImpl";

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private static final String f13555d = "true";

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private static aj f13556e = null;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private static final String f13557f = "156";

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private static final byte[] f13558g = new byte[0];

    private ab(Context context) {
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
        synchronized (f13558g) {
            try {
                if (f13556e == null) {
                    f13556e = new ab(context);
                }
                ajVar = f13556e;
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return ajVar;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public String m() {
        String strB = b("msc.build.platform.version");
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
            androidx.appcompat.widget.q.e("getNotchHeight error:", f13554c, th2);
            return 0;
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.w, com.huawei.openalliance.ad.ppskit.aj
    public boolean a() {
        return "156".equals(dh.a("msc.config.optb"));
    }

    @Override // com.huawei.openalliance.ad.ppskit.w, com.huawei.openalliance.ad.ppskit.aj
    public String e() {
        String strK = this.f20019b.k();
        if (TextUtils.isEmpty(strK)) {
            strK = m();
        } else if (dl.a("getHosVersionName")) {
            com.huawei.openalliance.ad.ppskit.utils.r.d(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.ab.1
                @Override // java.lang.Runnable
                public void run() {
                    ab.this.m();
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
        return Integer.valueOf(com.huawei.openalliance.ad.ppskit.utils.bb.a.f18359b);
    }

    @Override // com.huawei.openalliance.ad.ppskit.w, com.huawei.openalliance.ad.ppskit.aj
    public String j() {
        return dh.a(CountryCodeBean.VENDOR_SYSTEMPROP_HN);
    }

    @Override // com.huawei.openalliance.ad.ppskit.w, com.huawei.openalliance.ad.ppskit.aj
    public String k() {
        return dh.a("msc.sys.country");
    }

    @Override // com.huawei.openalliance.ad.ppskit.w, com.huawei.openalliance.ad.ppskit.aj
    public boolean l() {
        return "true".equalsIgnoreCase(dh.a("msc.pure_mode.enable"));
    }
}
