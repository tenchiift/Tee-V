package com.applovin.impl;

import android.content.Context;
import android.util.Log;
import com.applovin.impl.sdk.utils.StringUtils;
import com.applovin.sdk.AppLovinSdk;
import com.applovin.sdk.AppLovinSdkUtils;
import com.applovin.sdk.R;
import com.iab.omid.library.applovin.Omid;
import com.iab.omid.library.applovin.ScriptInjector;
import com.iab.omid.library.applovin.adsession.Partner;
import java.io.BufferedReader;
import java.io.IOException;
import java.io.InputStreamReader;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public class l4 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final com.applovin.impl.sdk.l f7082a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final Context f7083b = com.applovin.impl.sdk.l.p();

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private String f7084c;

    public l4(com.applovin.impl.sdk.l lVar) {
        this.f7082a = lVar;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void f() {
        if (this.f7084c != null) {
            return;
        }
        try {
            BufferedReader bufferedReader = new BufferedReader(new InputStreamReader(this.f7083b.getResources().openRawResource(R.raw.omsdk_v1_6_2)));
            try {
                try {
                    StringBuilder sb2 = new StringBuilder();
                    while (true) {
                        String line = bufferedReader.readLine();
                        if (line == null) {
                            this.f7084c = sb2.toString();
                            bufferedReader.close();
                            return;
                        }
                        sb2.append(line);
                    }
                } catch (IOException e10) {
                    Log.e("OpenMeasurementService", "Failed to close the BufferReader for reading JavaScript Open Measurement SDK", e10);
                }
            } catch (Throwable th2) {
                try {
                    Log.e("OpenMeasurementService", "Failed to load JavaScript Open Measurement SDK", th2);
                    bufferedReader.close();
                } catch (Throwable th3) {
                    try {
                        bufferedReader.close();
                    } catch (IOException e11) {
                        Log.e("OpenMeasurementService", "Failed to close the BufferReader for reading JavaScript Open Measurement SDK", e11);
                    }
                    throw th3;
                }
            }
        } catch (Throwable th4) {
            this.f7082a.Q();
            if (com.applovin.impl.sdk.p.a()) {
                this.f7082a.Q().a("OpenMeasurementService", "Failed to retrieve resource omsdk_v1_6_2.js", th4);
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void g() {
        long jCurrentTimeMillis = System.currentTimeMillis();
        Context context = this.f7083b;
        this.f7082a.Q();
        if (com.applovin.impl.sdk.p.a()) {
            com.applovin.impl.sdk.p pVarQ = this.f7082a.Q();
            StringBuilder sb2 = new StringBuilder("Init ");
            sb2.append(d() ? "succeeded" : "failed");
            sb2.append(" and took ");
            sb2.append(System.currentTimeMillis() - jCurrentTimeMillis);
            androidx.appcompat.app.q.f(sb2, "ms", pVarQ, "OpenMeasurementService");
        }
        h();
    }

    private void h() {
        this.f7082a.s0().a((k5) new u6(this.f7082a, "OpenMeasurementService", new ah.p5(this, 4)), f6.b.OTHER);
    }

    public String a() {
        return this.f7084c;
    }

    /* JADX WARN: Code duplicated, block: B:9:0x0019  */
    public String a(String str, Map map) {
        String strInjectScriptContentIntoHtml;
        try {
            if (e()) {
                String strA = m4.a(this.f7082a, map);
                if (StringUtils.isValidString(strA)) {
                    strInjectScriptContentIntoHtml = ScriptInjector.injectScriptContentIntoHtml(strA, str);
                } else {
                    strInjectScriptContentIntoHtml = str;
                }
            } else {
                strInjectScriptContentIntoHtml = str;
            }
            return ScriptInjector.injectScriptContentIntoHtml(this.f7084c, strInjectScriptContentIntoHtml);
        } catch (Throwable th2) {
            this.f7082a.Q();
            if (com.applovin.impl.sdk.p.a()) {
                this.f7082a.Q().a("OpenMeasurementService", "Failed to inject JavaScript SDK into HTML", th2);
            }
            return str;
        }
    }

    public Partner b() {
        return Partner.createPartner((String) this.f7082a.a(z4.f8994b0), AppLovinSdk.VERSION);
    }

    public String c() {
        return Omid.getVersion();
    }

    public boolean d() {
        return Omid.isActive();
    }

    public boolean e() {
        String str = this.f7082a.p0().getExtraParameters().get("enable_omsdk_testing");
        if (StringUtils.isValidString(str)) {
            return Boolean.parseBoolean(str);
        }
        return false;
    }

    public void i() {
        if (((Boolean) this.f7082a.a(z4.f8986a0)).booleanValue()) {
            this.f7082a.Q();
            if (com.applovin.impl.sdk.p.a()) {
                this.f7082a.Q().a("OpenMeasurementService", "Initializing Open Measurement SDK v" + c() + "...");
            }
            AppLovinSdkUtils.runOnUiThread(new ah.a5(this, 3));
        }
    }
}
