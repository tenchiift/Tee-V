package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import android.text.TextUtils;
import com.huawei.openalliance.ad.ppskit.beans.server.KitConfigRsp;
import com.huawei.openalliance.ad.ppskit.handlers.ConfigSpHandler;
import com.huawei.openalliance.ad.ppskit.utils.de;
import java.security.SecureRandom;

/* JADX INFO: loaded from: classes3.dex */
public class tn implements vg {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f17894a = "KitConfigProcessor";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private Context f17895b;

    public interface a {
        void a();
    }

    public tn(Context context) {
        this.f17895b = context.getApplicationContext();
    }

    private void a(final KitConfigRsp kitConfigRsp) {
        com.huawei.openalliance.ad.ppskit.utils.r.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.tn.4
            @Override // java.lang.Runnable
            public void run() {
                lw.a(tn.f17894a, "save dpch");
                com.huawei.openalliance.ad.ppskit.utils.cr.a();
                String strM = kitConfigRsp.M();
                if (de.a(strM)) {
                    return;
                }
                com.huawei.openalliance.ad.ppskit.utils.cw.a.a(tn.this.f17895b).i(strM);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void a(jw jwVar, a aVar) {
        String str;
        String strAC;
        KitConfigRsp kitConfigRspA = com.huawei.openalliance.ad.ppskit.handlers.w.a(this.f17895b).a();
        if (kitConfigRspA == null || 200 != kitConfigRspA.a()) {
            if (kitConfigRspA == null || 206 != kitConfigRspA.a()) {
                str = "get kit config failed";
            } else {
                jwVar.p(System.currentTimeMillis());
                str = "git kit config is no change";
            }
            lw.a(f17894a, str);
            return;
        }
        lw.a(f17894a, "get kit config success");
        int iAv = jwVar.av();
        if (TextUtils.isEmpty(kitConfigRspA.D())) {
            lw.a(f17894a, "sleepLightAllowPkgList is null");
            if (TextUtils.isEmpty(jwVar.aC())) {
                strAC = com.huawei.openalliance.ad.ppskit.utils.n.e(this.f17895b);
                jwVar.q(strAC);
            } else {
                strAC = jwVar.aC();
            }
            kitConfigRspA.n(strAC);
        }
        jwVar.a(kitConfigRspA);
        rm.a(this.f17895b, kitConfigRspA.y(), Integer.valueOf(iAv));
        if (com.huawei.openalliance.ad.ppskit.utils.ah.z(this.f17895b)) {
            com.huawei.openalliance.ad.ppskit.handlers.u uVarA = com.huawei.openalliance.ad.ppskit.handlers.ap.a(this.f17895b);
            uVarA.b(kitConfigRspA.G());
            uVarA.a(kitConfigRspA.F());
            com.huawei.openalliance.ad.ppskit.handlers.y.a(this.f17895b).c(kitConfigRspA.H());
            rk.a(this.f17895b).a();
        }
        if (aVar != null) {
            aVar.a();
        }
        a(kitConfigRspA);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void c(final a aVar) {
        com.huawei.openalliance.ad.ppskit.utils.r.b(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.tn.3
            @Override // java.lang.Runnable
            public void run() {
                jw jwVarA = ConfigSpHandler.a(tn.this.f17895b);
                long jG = jwVarA.g();
                int iF = jwVarA.f() * 60000;
                long jCurrentTimeMillis = System.currentTimeMillis();
                if (jCurrentTimeMillis - jG > iF) {
                    jwVarA.p(jCurrentTimeMillis);
                    tn.this.a(jwVarA, aVar);
                }
            }
        });
    }

    @Override // com.huawei.openalliance.ad.ppskit.vg
    public void a(final a aVar) {
        jw jwVarA = ConfigSpHandler.a(this.f17895b);
        if (System.currentTimeMillis() - jwVarA.g() > jwVarA.f() * 60000) {
            long jNextInt = new SecureRandom().nextInt(ConfigSpHandler.a(this.f17895b).ai() * 60000);
            lw.a(f17894a, "request kit config random : %s", Long.valueOf(jNextInt));
            com.huawei.openalliance.ad.ppskit.utils.by.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.tn.1
                @Override // java.lang.Runnable
                public void run() {
                    tn.this.c(aVar);
                }
            }, jNextInt);
        } else if (lw.a()) {
            lw.a(f17894a, "request kit config too quickly");
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.vg
    public void b(final a aVar) {
        com.huawei.openalliance.ad.ppskit.utils.r.b(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.tn.2
            @Override // java.lang.Runnable
            public void run() {
                tn.this.a(ConfigSpHandler.a(tn.this.f17895b), aVar);
            }
        });
    }
}
