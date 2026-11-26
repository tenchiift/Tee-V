package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import android.os.Build;
import android.provider.Settings;
import android.text.TextUtils;
import android.view.View;
import com.huawei.openalliance.ad.ppskit.beans.inner.CountryCodeBean;
import com.huawei.openalliance.ad.ppskit.utils.dh;
import com.huawei.openalliance.ad.ppskit.utils.dl;
import java.util.Locale;

/* JADX INFO: loaded from: classes3.dex */
public class y extends w {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final String f20262c = "BaseHwnDeviceImpl";

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private static final String f20263d = "display_notch_status";

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private static final int f20264e = 0;

    public y(Context context) {
        super(context);
    }

    private String b(String str) {
        String strA = dh.a(str);
        return strA == null ? "NOT_FOUND" : strA;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public String m() {
        String strB = b("ro.build.version.magic");
        this.f20019b.g(strB);
        return strB;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public String n() {
        String strB = b("ro.build.version.emui");
        this.f20019b.f(strB);
        return strB;
    }

    @Override // com.huawei.openalliance.ad.ppskit.w, com.huawei.openalliance.ad.ppskit.aj
    public boolean a(Context context) {
        try {
            int i10 = Settings.Secure.getInt(context.getContentResolver(), f20263d);
            lw.a(f20262c, "isNotchEnable, displayNotch: %s", Integer.valueOf(i10));
            return i10 == 0;
        } catch (Throwable th2) {
            lw.b(f20262c, "isNotchEnable err:".concat(th2.getClass().getSimpleName()));
            return Build.VERSION.SDK_INT >= 26 && a((View) null) > 0;
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.w, com.huawei.openalliance.ad.ppskit.aj
    public boolean c() {
        String strA = dh.a(CountryCodeBean.LOCALE_REGION_COUNTRYSYSTEMPROP);
        if (!TextUtils.isEmpty(strA)) {
            return "cn".equalsIgnoreCase(strA);
        }
        String strA2 = dh.a(CountryCodeBean.LOCALE_COUNTRYSYSTEMPROP);
        if (!TextUtils.isEmpty(strA2)) {
            return strA2.toLowerCase(Locale.ENGLISH).contains("cn");
        }
        String strB = dh.b();
        if (TextUtils.isEmpty(strB)) {
            return false;
        }
        return "cn".equalsIgnoreCase(strB);
    }

    @Override // com.huawei.openalliance.ad.ppskit.w, com.huawei.openalliance.ad.ppskit.aj
    public String d() {
        String strI = this.f20019b.i();
        if (TextUtils.isEmpty(strI)) {
            strI = n();
        } else if (dl.a("getEmuiVersionName")) {
            com.huawei.openalliance.ad.ppskit.utils.r.d(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.y.1
                @Override // java.lang.Runnable
                public void run() {
                    y.this.n();
                }
            });
        }
        if (TextUtils.equals("NOT_FOUND", strI)) {
            return null;
        }
        return strI;
    }

    @Override // com.huawei.openalliance.ad.ppskit.w, com.huawei.openalliance.ad.ppskit.aj
    public String h() {
        String strJ = this.f20019b.j();
        if (TextUtils.isEmpty(strJ)) {
            strJ = m();
        } else if (dl.a("getMagicuiVersionName")) {
            com.huawei.openalliance.ad.ppskit.utils.r.d(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.y.2
                @Override // java.lang.Runnable
                public void run() {
                    y.this.m();
                }
            });
        }
        if (TextUtils.equals("NOT_FOUND", strJ)) {
            return null;
        }
        return strJ;
    }
}
