package com.huawei.openalliance.ad.ppskit.beans.server;

import android.content.Context;
import com.huawei.openalliance.ad.ppskit.annotations.a;
import com.huawei.openalliance.ad.ppskit.annotations.d;
import com.huawei.openalliance.ad.ppskit.annotations.g;
import com.huawei.openalliance.ad.ppskit.beans.base.ReqBean;
import com.huawei.openalliance.ad.ppskit.constant.aq;
import com.huawei.openalliance.ad.ppskit.constant.aw;
import com.huawei.openalliance.ad.ppskit.handlers.v;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes3.dex */
public class AppInsListConfigReq extends ReqBean {
    private static final String TAG = "AppInsListConfigReq";

    @a
    private String insApps;
    private Integer reqType;

    @d(a = "SDKVerCode")
    private String sdkVerCode;

    @g
    private String sha256;

    public AppInsListConfigReq() {
    }

    public AppInsListConfigReq(Context context, Integer num) {
        this.reqType = num;
        this.sha256 = v.a(context).a(num);
        this.sdkVerCode = String.valueOf(aq.f14161b);
    }

    @Override // com.huawei.openalliance.ad.ppskit.beans.base.ReqBean
    public String a() {
        return aw.f14247bd;
    }

    @Override // com.huawei.openalliance.ad.ppskit.beans.base.ReqBean
    public String a(Context context) {
        return context.getString(R.string.hiad_ppskit_config_server_sig);
    }

    public void a(Integer num) {
        this.reqType = num;
    }

    public void a(String str) {
        this.insApps = str;
    }

    @Override // com.huawei.openalliance.ad.ppskit.beans.base.ReqBean
    public String b() {
        return "/sdkserver/appInsListConfig";
    }

    public String d() {
        return this.sha256;
    }

    public String e() {
        return this.insApps;
    }

    public Integer f() {
        return this.reqType;
    }
}
