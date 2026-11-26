package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import android.view.View;
import com.huawei.openalliance.ad.ppskit.beans.metadata.Om;
import com.iab.omid.library.huawei.adsession.AdSession;
import com.iab.omid.library.huawei.adsession.AdSessionConfiguration;
import com.iab.omid.library.huawei.adsession.AdSessionContext;
import com.iab.omid.library.huawei.publisher.AdSessionStatePublisher;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: loaded from: classes3.dex */
public class pt implements qb, qp {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final String f17314a = "1.2.4";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final String f17315b = "AdsessionAgent";

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static boolean f17316c = qf.a("com.iab.omid.library.huawei.adsession.AdSession");

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private final List<AdSession> f17317d = new ArrayList();

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private Context f17318e;

    private static AdSessionStatePublisher a(AdSession adSession) {
        if (adSession != null) {
            return adSession.getAdSessionStatePublisher();
        }
        return null;
    }

    private void a(qj qjVar, qt qtVar) {
        String str;
        if (qtVar == null) {
            str = "init AdSessionContext failed";
        } else {
            if (!qk.a()) {
                return;
            }
            AdSessionContext adSessionContextA = new qk(this.f17318e).a(qtVar, null);
            if (adSessionContextA != null) {
                a(adSessionContextA, qjVar);
                return;
            }
            str = "adSessionContext is null";
        }
        lw.b(f17315b, str);
    }

    private void a(AdSessionContext adSessionContext, qj qjVar) {
        String str;
        try {
            if (!qj.a() || qjVar == null) {
                str = "init AdSession failed";
            } else {
                AdSessionConfiguration adSessionConfigurationB = qjVar.b();
                if (adSessionConfigurationB == null) {
                    str = "adSessionConfiguration is null";
                } else {
                    AdSession adSessionCreateAdSession = a(this.f17318e) ? AdSession.createAdSession(adSessionConfigurationB, adSessionContext) : null;
                    if (adSessionCreateAdSession != null) {
                        this.f17317d.add(adSessionCreateAdSession);
                        return;
                    }
                    str = "adSession is null";
                }
            }
            lw.b(f17315b, str);
        } catch (Throwable unused) {
            lw.c(f17315b, "initAdSession error");
        }
    }

    private void a(List<Om> list, qj qjVar) {
        if (!qt.b()) {
            lw.b(f17315b, "init VerficationScriptResourceWrapper failed");
            return;
        }
        for (Om om : list) {
            lw.b(f17315b, "Init Verfication Script");
            qt qtVar = new qt();
            qtVar.a(om);
            a(qjVar, qtVar);
        }
    }

    public static boolean a() {
        return f17316c;
    }

    private static boolean a(Context context) {
        return true;
    }

    private static String b(AdSession adSession) {
        if (adSession != null) {
            return adSession.getAdSessionId();
        }
        return null;
    }

    public void a(Context context, List<Om> list, qj qjVar) {
        if (!a() || context == null || list == null) {
            lw.b(f17315b, "not available, not init");
            return;
        }
        if (list.isEmpty() || qjVar == null) {
            lw.b(f17315b, "oms is empty or sessionWrapper is null, not init");
            return;
        }
        lw.b(f17315b, "begin init");
        this.f17318e = context;
        a(list, qjVar);
    }

    @Override // com.huawei.openalliance.ad.ppskit.qp
    public void a(View view) {
        if (this.f17317d.isEmpty()) {
            return;
        }
        try {
            Iterator<AdSession> it = this.f17317d.iterator();
            while (it.hasNext()) {
                it.next().registerAdView(view);
            }
        } catch (Throwable unused) {
            lw.b(f17315b, "registerAdView, fail");
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.qp
    public void a(View view, qo qoVar, String str) {
        if (this.f17317d.isEmpty() || qoVar == null || !qo.a()) {
            return;
        }
        try {
            Iterator<AdSession> it = this.f17317d.iterator();
            while (it.hasNext()) {
                it.next().addFriendlyObstruction(view, qo.a(qoVar), str);
            }
        } catch (Throwable unused) {
            lw.b(f17315b, "addFriendlyObstruction-f, fail");
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.qp
    public void a(qn qnVar, String str) {
        if (this.f17317d.isEmpty() || qnVar == null || !qn.a()) {
            return;
        }
        try {
            Iterator<AdSession> it = this.f17317d.iterator();
            while (it.hasNext()) {
                it.next().error(qn.a(qnVar), str);
            }
        } catch (Throwable unused) {
            lw.b(f17315b, "error, fail");
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.qp
    public void b() {
        if (this.f17317d.isEmpty()) {
            return;
        }
        try {
            for (AdSession adSession : this.f17317d) {
                lw.a(f17315b, "adsession start");
                adSession.start();
            }
        } catch (Throwable unused) {
            lw.b(f17315b, "start, fail");
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.qp
    public void b(View view) {
    }

    @Override // com.huawei.openalliance.ad.ppskit.qp
    public void c() {
        if (!this.f17317d.isEmpty()) {
            try {
                Iterator<AdSession> it = this.f17317d.iterator();
                while (it.hasNext()) {
                    it.next().finish();
                    lw.a(f17315b, " adSession finish");
                }
            } catch (Throwable unused) {
                lw.b(f17315b, "finish, fail");
            }
        }
        this.f17317d.clear();
    }

    @Override // com.huawei.openalliance.ad.ppskit.qp
    public void c(View view) {
        if (this.f17317d.isEmpty()) {
            return;
        }
        try {
            Iterator<AdSession> it = this.f17317d.iterator();
            while (it.hasNext()) {
                it.next().removeFriendlyObstruction(view);
            }
        } catch (Throwable unused) {
            lw.b(f17315b, "addFriendlyObstruction, fail");
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.qp
    public void d() {
        if (this.f17317d.isEmpty()) {
            return;
        }
        try {
            Iterator<AdSession> it = this.f17317d.iterator();
            while (it.hasNext()) {
                it.next().removeAllFriendlyObstructions();
            }
        } catch (Throwable unused) {
            lw.b(f17315b, "removeAllFriendlyObstructions, fail");
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.qp
    public ql e() {
        if (this.f17317d.isEmpty() || !ql.a()) {
            return null;
        }
        return new ql(a(this.f17317d.get(0)));
    }

    @Override // com.huawei.openalliance.ad.ppskit.qp
    public String f() {
        if (this.f17317d.isEmpty()) {
            return null;
        }
        return b(this.f17317d.get(0));
    }

    public List<AdSession> g() {
        return this.f17317d;
    }

    public Context h() {
        return this.f17318e;
    }
}
