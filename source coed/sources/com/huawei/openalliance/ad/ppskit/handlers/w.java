package com.huawei.openalliance.ad.ppskit.handlers;

import android.content.Context;
import android.text.TextUtils;
import com.huawei.openalliance.ad.ppskit.beans.base.ReqBean;
import com.huawei.openalliance.ad.ppskit.beans.server.AppInsListConfigReq;
import com.huawei.openalliance.ad.ppskit.beans.server.AppInsListConfigRsp;
import com.huawei.openalliance.ad.ppskit.beans.server.ConsentConfigReq;
import com.huawei.openalliance.ad.ppskit.beans.server.ConsentConfigRsp;
import com.huawei.openalliance.ad.ppskit.beans.server.ConsentSyncReq;
import com.huawei.openalliance.ad.ppskit.beans.server.ConsentSyncRsp;
import com.huawei.openalliance.ad.ppskit.beans.server.ExSplashConfigReq;
import com.huawei.openalliance.ad.ppskit.beans.server.ExSplashConfigRsp;
import com.huawei.openalliance.ad.ppskit.beans.server.KitConfigReq;
import com.huawei.openalliance.ad.ppskit.beans.server.KitConfigRsp;
import com.huawei.openalliance.ad.ppskit.beans.server.OaidPortraitReq;
import com.huawei.openalliance.ad.ppskit.beans.server.OaidPortraitRsp;
import com.huawei.openalliance.ad.ppskit.constant.aq;
import com.huawei.openalliance.ad.ppskit.kd;
import com.huawei.openalliance.ad.ppskit.kl;
import com.huawei.openalliance.ad.ppskit.lw;
import com.huawei.openalliance.ad.ppskit.net.http.Response;
import com.huawei.openalliance.ad.ppskit.ob;
import com.huawei.openalliance.ad.ppskit.oc;
import com.huawei.openalliance.ad.ppskit.oe;
import com.huawei.openalliance.ad.ppskit.oh;
import com.huawei.openalliance.ad.ppskit.utils.cy;
import com.huawei.openalliance.ad.ppskit.utils.de;
import java.util.List;
import java.util.Map;

/* JADX INFO: loaded from: classes3.dex */
public class w implements kd {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final byte[] f16023a = new byte[0];

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final String f16024b = "KitNetHandler";

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private static kd f16025e;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private final byte[] f16026c = new byte[0];

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private int f16027d;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private oe f16028f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private Context f16029g;

    public w(Context context) {
        this.f16029g = context.getApplicationContext();
        cy.a(context);
    }

    public static kd a(Context context) {
        return b(context);
    }

    private Map<String, String> a(ReqBean reqBean) {
        oh ohVar = new oh(this.f16029g);
        ohVar.a(reqBean);
        return ohVar.a();
    }

    private static kd b(Context context) {
        kd kdVar;
        synchronized (f16023a) {
            try {
                if (f16025e == null) {
                    f16025e = new w(context);
                }
                kdVar = f16025e;
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return kdVar;
    }

    private oe b(String str) {
        oe oeVar;
        synchronized (this.f16026c) {
            try {
                kl klVarA = af.a(this.f16029g);
                if (this.f16028f == null || this.f16027d != klVarA.n(str)) {
                    this.f16027d = klVarA.n(str);
                    b();
                }
                oeVar = this.f16028f;
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return oeVar;
    }

    private void b() {
        lw.b(f16024b, "createAdServerRequester lib switch: %d", Integer.valueOf(this.f16027d));
        this.f16028f = (oe) new com.huawei.openalliance.ad.ppskit.net.http.d.a(this.f16029g).c(this.f16027d).a(new ob()).b(new oc()).h().a(oe.class);
    }

    @Override // com.huawei.openalliance.ad.ppskit.kd
    public AppInsListConfigRsp a(List<String> list, Integer num) {
        lw.b(f16024b, "request install app list config");
        AppInsListConfigReq appInsListConfigReq = new AppInsListConfigReq(this.f16029g, num);
        if (list != null && list.size() != 0) {
            String strA = de.a(list, ",");
            if (TextUtils.isEmpty(strA)) {
                return null;
            }
            appInsListConfigReq.a(strA);
            try {
                Response<AppInsListConfigRsp> responseA = b(this.f16029g.getPackageName()).a(v.a(this.f16029g).e(), appInsListConfigReq, a(appInsListConfigReq));
                if (responseA != null) {
                    return responseA.b();
                }
            } catch (Throwable th2) {
                androidx.appcompat.widget.q.e("reportAppDataCollection:", f16024b, th2);
            }
        }
        return null;
    }

    @Override // com.huawei.openalliance.ad.ppskit.kd
    public ConsentConfigRsp a(String str, String str2, ConsentConfigReq consentConfigReq) {
        try {
            if (!aq.f14160a.equals(consentConfigReq.d())) {
                lw.b(f16024b, "consent sdk version not match, reset version.");
                consentConfigReq.a(aq.f14160a);
            }
            Response<ConsentConfigRsp> responseA = b(str).a(consentConfigReq, a(consentConfigReq), com.huawei.openalliance.ad.ppskit.utils.g.a(str));
            if (responseA == null) {
                return null;
            }
            ConsentConfigRsp consentConfigRspB = responseA.b();
            if (consentConfigRspB != null) {
                consentConfigRspB.responseCode = responseA.a() == 200 ? 0 : 1;
            }
            return consentConfigRspB;
        } catch (Throwable th2) {
            androidx.appcompat.widget.q.e("requestConsentConfig:", f16024b, th2);
            return null;
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.kd
    public ConsentSyncRsp a(ConsentSyncReq consentSyncReq) {
        lw.b(f16024b, "report consent status.");
        try {
            Response<ConsentSyncRsp> responseA = b(this.f16029g.getPackageName()).a(consentSyncReq, a((ReqBean) consentSyncReq));
            if (responseA != null) {
                return responseA.b();
            }
            return null;
        } catch (Throwable th2) {
            androidx.appcompat.widget.q.e("reportConsnetStatus:", f16024b, th2);
            return null;
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.kd
    public ExSplashConfigRsp a(String str) {
        if (TextUtils.isEmpty(str)) {
            return null;
        }
        ExSplashConfigReq exSplashConfigReq = new ExSplashConfigReq(this.f16029g, str);
        try {
            Response<ExSplashConfigRsp> responseA = b(this.f16029g.getPackageName()).a(af.a(this.f16029g).bL(str), exSplashConfigReq, a(exSplashConfigReq), com.huawei.openalliance.ad.ppskit.utils.g.a(str));
            if (responseA != null) {
                return responseA.b();
            }
        } catch (Throwable th2) {
            androidx.appcompat.widget.q.e("requestExSplashConfig:", f16024b, th2);
        }
        return null;
    }

    @Override // com.huawei.openalliance.ad.ppskit.kd
    public KitConfigRsp a() {
        lw.b(f16024b, "request pps kit config");
        KitConfigReq kitConfigReq = new KitConfigReq(this.f16029g);
        try {
            Response<KitConfigRsp> responseA = b(this.f16029g.getPackageName()).a(ConfigSpHandler.a(this.f16029g).aJ(), kitConfigReq, a(kitConfigReq));
            if (responseA != null) {
                return responseA.b();
            }
            return null;
        } catch (Throwable unused) {
            lw.c(f16024b, "requestKitConfig Exception");
            return null;
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.kd
    public OaidPortraitRsp a(OaidPortraitReq oaidPortraitReq) {
        lw.b(f16024b, "requestOaidPortraitData");
        try {
            Response<OaidPortraitRsp> responseA = b(this.f16029g.getPackageName()).a(oaidPortraitReq, a((ReqBean) oaidPortraitReq));
            if (responseA != null) {
                return responseA.b();
            }
            return null;
        } catch (Throwable th2) {
            androidx.appcompat.widget.q.e("requestOaidPortraitData:", f16024b, th2);
            return null;
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.kd
    public String a(String str, String str2, Map<String, String> map) {
        try {
            Response<String> responseA = b(this.f16029g.getPackageName()).a(str, str2, map);
            if (responseA != null) {
                return responseA.b();
            }
            return null;
        } catch (Throwable th2) {
            androidx.appcompat.widget.q.e("requestHttp ", f16024b, th2);
            return null;
        }
    }
}
