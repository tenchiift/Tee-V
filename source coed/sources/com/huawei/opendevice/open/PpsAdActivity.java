package com.huawei.opendevice.open;

import android.app.ActionBar;
import android.content.Context;
import android.os.Bundle;
import android.text.TextUtils;
import android.util.Pair;
import android.widget.TextView;
import com.google.android.gms.common.api.internal.o0;
import com.huawei.openalliance.ad.ppskit.beans.server.OaidPortraitReq;
import com.huawei.openalliance.ad.ppskit.constant.aw;
import com.huawei.openalliance.ad.ppskit.handlers.w;
import com.huawei.openalliance.ad.ppskit.lw;
import com.huawei.openalliance.ad.ppskit.s;
import com.huawei.openalliance.ad.ppskit.utils.ag;
import com.huawei.openalliance.ad.ppskit.utils.cf;
import com.huawei.openalliance.ad.ppskit.utils.dn;
import com.huawei.openalliance.ad.ppskit.utils.r;
import ha.c0;
import ha.q;
import ha.t;
import ha.u;
import java.util.Locale;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes3.dex */
public class PpsAdActivity extends InjectableBaseWebActivity {

    /* JADX INFO: renamed from: n0, reason: collision with root package name */
    public u f20897n0;

    public class a {
    }

    @Override // com.huawei.opendevice.open.InjectableBaseWebActivity, com.huawei.opendevice.open.a.InterfaceC0186a
    public final void P() {
        super.P();
        if (this.f20857m0 || TextUtils.isEmpty(null)) {
            return;
        }
        lw.b("PpsAdActivity", "script loaded, injectContent.");
        if (i() && this.f20856l0 && this.Z != null) {
            this.f20857m0 = true;
            dn.a(new o0(this, 1));
        }
    }

    @Override // com.huawei.opendevice.open.BaseWebActivity
    public final String Q() {
        return s.a(this).c() ? "adinfo" : "adinfoOversea";
    }

    @Override // com.huawei.opendevice.open.BaseWebActivity
    public final int d() {
        return R.string.opendevice_ad_info;
    }

    @Override // com.huawei.opendevice.open.BaseWebActivity
    public final void d(BaseWebActivity baseWebActivity) {
        r.b(new c0(0, this, baseWebActivity));
    }

    @Override // com.huawei.opendevice.open.BaseWebActivity
    public final int h() {
        return R.layout.opendevice_web;
    }

    @Override // com.huawei.opendevice.open.InjectableBaseWebActivity
    public final boolean i() {
        return !s.a(this).c();
    }

    @Override // com.huawei.opendevice.open.InjectableBaseWebActivity, com.huawei.opendevice.open.BaseWebActivity, com.huawei.openalliance.ad.ppskit.activity.SafeActivity, android.app.Activity
    public final void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        lw.b("PpsAdActivity", "onCreate.");
        if (ag.a(getApplicationContext()).b()) {
            ActionBar actionBar = getActionBar();
            if (actionBar != null) {
                actionBar.hide();
            }
            TextView textView = (TextView) findViewById(R.id.web_appbar_tv);
            textView.setText(R.string.opendevice_ad_info);
            textView.setVisibility(0);
        }
        u uVar = new u();
        Context applicationContext = getApplicationContext();
        uVar.f23916a = applicationContext;
        uVar.f23917b = new OaidPortraitReq();
        uVar.f23918c = w.a(applicationContext);
        this.f20897n0 = uVar;
        if (i()) {
            u uVar2 = this.f20897n0;
            Context context = uVar2.f23916a;
            OaidPortraitReq oaidPortraitReq = uVar2.f23917b;
            lw.b("OaidPortraitRequester", "request oaid portrait.");
            try {
                lw.b("OaidPortraitRequester", "init oaid info.");
                int i10 = q.f23912a;
                Pair<String, Boolean> pairB = q.b(context, context.getPackageName());
                if (pairB != null) {
                    oaidPortraitReq.b((String) pairB.first);
                    ((Boolean) pairB.second).getClass();
                }
            } catch (ha.r unused) {
                lw.d("OaidPortraitRequester", "load oaid fail");
            }
            Locale locale = Locale.getDefault();
            String lowerCase = locale.getLanguage().toLowerCase(locale);
            String lowerCase2 = locale.getCountry().toLowerCase(locale);
            StringBuilder sb2 = new StringBuilder();
            if (!TextUtils.isEmpty(lowerCase)) {
                sb2.append(lowerCase);
            }
            if (!TextUtils.isEmpty(lowerCase2)) {
                sb2.append(aw.ky);
                sb2.append(lowerCase2);
            }
            lw.b("OaidPortraitRequester", "init language info, language: %s, country: %s.", lowerCase, lowerCase2);
            oaidPortraitReq.c(sb2.toString());
            int iD = cf.d(context);
            lw.b("OaidPortraitRequester", "init network info, netType: %s", Integer.valueOf(iD));
            oaidPortraitReq.a(Integer.valueOf(iD));
            lw.b("OaidPortraitRequester", "init access token.");
            r.d(new t(uVar2));
        }
    }
}
