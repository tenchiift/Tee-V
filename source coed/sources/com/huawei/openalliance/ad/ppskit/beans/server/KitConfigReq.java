package com.huawei.openalliance.ad.ppskit.beans.server;

import android.content.Context;
import com.huawei.openalliance.ad.ppskit.annotations.a;
import com.huawei.openalliance.ad.ppskit.annotations.g;
import com.huawei.openalliance.ad.ppskit.beans.metadata.KitDevice;
import com.huawei.openalliance.ad.ppskit.constant.aq;
import com.huawei.openalliance.ad.ppskit.constant.aw;
import com.huawei.openalliance.ad.ppskit.handlers.ConfigSpHandler;
import com.huawei.openalliance.ad.ppskit.lw;
import com.huawei.openalliance.ad.ppskit.t;
import com.huawei.openalliance.ad.ppskit.utils.de;
import com.huawei.openalliance.ad.ppskit.utils.dh;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes3.dex */
public class KitConfigReq extends ConfigReq {
    private static final String TAG = "KitConfigReq";

    @a
    private KitDevice device;

    @a
    private String localeCountry;

    @a
    private String ppsKitVerCode;

    @a
    private String routerCountry;

    @a
    private String serCountry;

    @g
    private String sha256;

    @a
    private String simCountryIso;

    public KitConfigReq() {
        this.serCountry = dh.f();
        this.localeCountry = dh.b();
    }

    public KitConfigReq(Context context) {
        this();
        try {
            this.simCountryIso = dh.k(context);
            this.routerCountry = de.k(t.a(context).a());
            this.ppsKitVerCode = String.valueOf(aq.f14161b);
            this.device = new KitDevice(context);
            this.sha256 = ConfigSpHandler.a(context).aH();
        } catch (Throwable unused) {
            lw.c(TAG, "get kit config req exception");
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.beans.base.ReqBean
    public String a() {
        return aw.aV;
    }

    @Override // com.huawei.openalliance.ad.ppskit.beans.base.ReqBean
    public String a(Context context) {
        return context.getString(R.string.hiad_ppskit_config_server_sig);
    }

    public void a(String str) {
        this.serCountry = str;
    }

    @Override // com.huawei.openalliance.ad.ppskit.beans.base.ReqBean
    public String b() {
        return "/sdkserver/ppsKitConfig";
    }

    public void b(String str) {
        this.localeCountry = str;
    }

    public void c(String str) {
        this.simCountryIso = str;
    }

    public String d() {
        return this.serCountry;
    }

    public String e() {
        return this.localeCountry;
    }

    public String f() {
        return this.simCountryIso;
    }

    public String g() {
        return this.sha256;
    }
}
