package com.huawei.opendevice.open;

import android.content.Context;
import android.os.Bundle;
import android.text.TextUtils;
import android.webkit.WebView;
import androidx.appcompat.app.q;
import com.huawei.openalliance.ad.ppskit.constant.aw;
import com.huawei.openalliance.ad.ppskit.lw;
import com.huawei.openalliance.ad.ppskit.utils.dh;
import java.io.IOException;
import java.util.HashMap;
import java.util.Locale;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes3.dex */
public abstract class BaseStatementActivity extends BaseWebActivity {

    /* JADX INFO: renamed from: m0, reason: collision with root package name */
    public static final HashMap<String, String> f20833m0;

    /* JADX INFO: renamed from: l0, reason: collision with root package name */
    public boolean f20834l0 = true;

    static {
        HashMap<String, String> map = new HashMap<>();
        f20833m0 = map;
        map.put("zh-hans-", "zh-cn");
        map.put("zh-hant-", "zh-tw");
        map.put("zh-hans-sg", "zh-cn");
        map.put("zh-hans-mo", "zh-cn");
        map.put("zh-hans-hk", "zh-cn");
        map.put("zh-hans-cn", "zh-cn");
        map.put("zh-hant-cn", "zh-hk");
        map.put("zh-hant-mo", "zh-hk");
        map.put("zh-hant-hk", "zh-hk");
        map.put("zh-hant-tw", "zh-tw");
        map.put("zh-", "zh-cn");
        map.put("zh-tw", "zh-tw");
    }

    public final String T(String str, String str2, String str3) {
        StringBuilder sbD = q.d(str);
        sbD.append(X());
        if (!TextUtils.isEmpty(str2)) {
            sbD.append(aw.ky);
            sbD.append(str2);
        }
        if (!TextUtils.isEmpty(str3)) {
            sbD.append(aw.ky);
            sbD.append(str3);
        }
        sbD.append(".htm");
        return sbD.toString();
    }

    public abstract void U(BaseWebActivity baseWebActivity);

    public final String V(String str) {
        return "file:///android_asset/" + Y() + X() + aw.ky + str + ".htm";
    }

    /* JADX WARN: Code duplicated, block: B:8:0x0053 A[PHI: r4
      0x0053: PHI (r4v8 java.lang.String) = (r4v1 java.lang.String), (r4v3 java.lang.String) binds: [B:7:0x0051, B:10:0x008a] A[DONT_GENERATE, DONT_INLINE]] */
    public void W(BaseWebActivity baseWebActivity) {
        String str;
        lw.b("BaseStatementActivity", "loadFromLocal");
        String lowerCase = Locale.getDefault().getLanguage().toLowerCase(Locale.getDefault());
        String strZ = Z();
        String lowerCase2 = dh.c((Context) this).toLowerCase(Locale.getDefault());
        lw.a("BaseStatementActivity", " languageCode=%s", lowerCase2);
        if (TextUtils.isEmpty(lowerCase2)) {
            baseWebActivity.a(V("en-us"));
            return;
        }
        HashMap<String, String> map = f20833m0;
        if (TextUtils.isEmpty(map.get(lowerCase2))) {
            lowerCase2 = dh.d((Context) this).toLowerCase(Locale.getDefault()) + aw.ky;
            lw.a("BaseStatementActivity", " languageCode:%s", lowerCase2);
            if (TextUtils.isEmpty(map.get(lowerCase2))) {
                str = null;
            } else {
                str = map.get(lowerCase2);
            }
        } else {
            str = map.get(lowerCase2);
        }
        if (!TextUtils.isEmpty(str)) {
            baseWebActivity.a(V(str));
            return;
        }
        String strY = Y();
        String strT = T(strY, lowerCase, strZ);
        try {
            getAssets().open(strT);
            baseWebActivity.a("file:///android_asset/" + strT);
        } catch (IOException unused) {
            lw.a("BaseWebActivity", "%s is not in assets", strT);
            if (!TextUtils.isEmpty(lowerCase)) {
                String strT2 = T(strY, lowerCase, null);
                try {
                    getAssets().open(strT2);
                    baseWebActivity.a("file:///android_asset/" + strT2);
                    return;
                } catch (IOException unused2) {
                    lw.a("BaseWebActivity", "%s is not in assets", strT2);
                    baseWebActivity.a(V("en-us"));
                }
            }
            baseWebActivity.a(V("en-us"));
        }
    }

    public abstract String X();

    public abstract String Y();

    public String Z() {
        return Locale.getDefault().getCountry().toLowerCase(Locale.getDefault());
    }

    @Override // com.huawei.opendevice.open.BaseWebActivity
    public final void d(BaseWebActivity baseWebActivity) {
        lw.b("BaseStatementActivity", "onCreate isOOBE: %s", Boolean.valueOf(this.f20834l0));
        if (this.f20834l0) {
            W(baseWebActivity);
        } else {
            U(baseWebActivity);
        }
    }

    @Override // com.huawei.opendevice.open.BaseWebActivity
    public int h() {
        lw.b("BaseStatementActivity", "getLayoutId isOOBE: " + this.f20834l0);
        return this.f20834l0 ? R.layout.opendevice_simple_web : R.layout.opendevice_web;
    }

    @Override // com.huawei.opendevice.open.BaseWebActivity, com.huawei.openalliance.ad.ppskit.activity.SafeActivity, android.app.Activity
    public void onCreate(Bundle bundle) {
        WebView webView;
        boolean zB = dh.b(this, aw.iY);
        this.f20834l0 = zB;
        lw.b("BaseStatementActivity", "onCreate isOOBE: %s", Boolean.valueOf(zB));
        super.onCreate(bundle);
        if (!this.f20834l0 || (webView = this.Z) == null) {
            return;
        }
        webView.setLongClickable(true);
        this.Z.setOnLongClickListener(new BaseWebActivity.e());
    }
}
