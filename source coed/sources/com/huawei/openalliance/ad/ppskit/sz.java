package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import android.text.TextUtils;
import android.util.Pair;
import com.huawei.hms.framework.common.NetworkUtil;
import com.huawei.openalliance.ad.ppskit.beans.metadata.AppCollectInfo;
import com.huawei.openalliance.ad.ppskit.beans.metadata.AppCollection;
import com.huawei.openalliance.ad.ppskit.beans.server.AppDataCollectionRsp;
import com.huawei.openalliance.ad.ppskit.beans.server.AppInsListConfigRsp;
import com.huawei.openalliance.ad.ppskit.utils.de;
import com.huawei.openalliance.ad.ppskit.utils.dh;
import com.huawei.openalliance.ad.ppskit.utils.dm;
import java.security.SecureRandom;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;

/* JADX INFO: loaded from: classes3.dex */
public class sz implements uz {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f17721a = "AppDataCollectionProcessor";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private kg f17722b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private kd f17723c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private Context f17724d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private kc f17725e;

    public sz(Context context) {
        this.f17724d = context.getApplicationContext();
        this.f17722b = com.huawei.openalliance.ad.ppskit.handlers.z.a(context);
        this.f17725e = com.huawei.openalliance.ad.ppskit.handlers.v.a(context);
        this.f17723c = com.huawei.openalliance.ad.ppskit.handlers.w.a(context);
    }

    private AppCollection a(String str, String str2) {
        Pair pair;
        AppCollection appCollection = new AppCollection();
        String strG = com.huawei.openalliance.ad.ppskit.utils.ah.g();
        if (strG != null) {
            strG = strG.toUpperCase(Locale.ENGLISH);
        }
        String strH = com.huawei.openalliance.ad.ppskit.utils.ah.h();
        String strI = com.huawei.openalliance.ad.ppskit.utils.ah.i();
        String strA = com.huawei.openalliance.ad.ppskit.utils.ah.a(this.f17724d, str);
        appCollection.a(Long.valueOf(System.currentTimeMillis()));
        appCollection.b(strG);
        appCollection.c(strH);
        appCollection.v(strI);
        appCollection.G(strA);
        appCollection.f(dm.a());
        a(str, appCollection);
        a(appCollection);
        appCollection.n(str2);
        appCollection.r(String.valueOf(com.huawei.openalliance.ad.ppskit.utils.cf.d(this.f17724d)));
        Pair<Integer, Pair<String, String>> pairF = com.huawei.openalliance.ad.ppskit.utils.cf.f(this.f17724d);
        if (pairF != null && (pair = (Pair) pairF.second) != null) {
            appCollection.t((String) pair.first);
            appCollection.s((String) pair.second);
        }
        appCollection.Q(dh.F(this.f17724d));
        appCollection.R(dh.G(this.f17724d));
        return appCollection;
    }

    private void a(AppCollection appCollection) {
        com.huawei.openalliance.ad.ppskit.utils.ap.a aVarA;
        if (!com.huawei.openalliance.ad.ppskit.utils.ap.b(this.f17724d) || (aVarA = com.huawei.openalliance.ad.ppskit.utils.ap.a(this.f17724d)) == null) {
            return;
        }
        appCollection.O(aVarA.a());
        appCollection.P(aVarA.b() ? "0" : "1");
    }

    private void a(String str, AppCollection appCollection) {
        Pair<String, Boolean> pairA = xt.a(this.f17724d, str);
        if (pairA != null) {
            appCollection.g((String) pairA.first);
            appCollection.b(Integer.valueOf(!((Boolean) pairA.second).booleanValue() ? 1 : 0));
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.uz
    public boolean a(String str, List<String> list, String str2) {
        if (com.huawei.openalliance.ad.ppskit.utils.br.a(list)) {
            lw.c(f17721a, "insApps empty");
            return false;
        }
        lw.a(f17721a, "insApps size:%s, eventType:%s", Integer.valueOf(list.size()), str2);
        AppInsListConfigRsp appInsListConfigRspA = this.f17723c.a(list, 3);
        if (appInsListConfigRspA == null || 200 != appInsListConfigRspA.b() || appInsListConfigRspA.e() == null || appInsListConfigRspA.f() == null) {
            if (appInsListConfigRspA == null || 206 != appInsListConfigRspA.b()) {
                lw.a(f17721a, "report insApps data collection failed");
                return false;
            }
            lw.a(f17721a, "report same insApps data collection");
            return true;
        }
        if (com.huawei.openalliance.ad.ppskit.utils.br.a(appInsListConfigRspA.e())) {
            this.f17725e.c("");
        } else {
            ArrayList arrayList = new ArrayList();
            Iterator<String> it = appInsListConfigRspA.e().iterator();
            while (it.hasNext()) {
                arrayList.add(it.next());
            }
            this.f17725e.c(de.a(arrayList, ","));
            com.huawei.openalliance.ad.ppskit.utils.cp.a(this.f17724d).b(appInsListConfigRspA.h());
        }
        String strA = de.a(appInsListConfigRspA.f());
        if (TextUtils.isEmpty(strA)) {
            this.f17725e.d(de.a((Object) 1));
        } else {
            this.f17725e.d(strA);
        }
        this.f17725e.a(3, appInsListConfigRspA.a());
        this.f17725e.b(appInsListConfigRspA.g());
        return true;
    }

    @Override // com.huawei.openalliance.ad.ppskit.uz
    public boolean a(String str, List<AppCollectInfo> list, String str2, boolean z10, String str3, long j) {
        if (com.huawei.openalliance.ad.ppskit.utils.br.a(list)) {
            lw.c(f17721a, "apinfos empty");
            return false;
        }
        lw.a(f17721a, "appInfos size:%s, eventType:%s", Integer.valueOf(list.size()), str3);
        AppCollection appCollectionA = a(str, str3);
        appCollectionA.i(z10 ? "All" : "Inc");
        appCollectionA.a(list);
        appCollectionA.N(str2);
        appCollectionA.a(de.a(Integer.valueOf(new SecureRandom().nextInt(NetworkUtil.UNAVAILABLE))));
        ArrayList arrayList = new ArrayList();
        arrayList.add(appCollectionA);
        AppDataCollectionRsp appDataCollectionRspB = this.f17722b.b(str, arrayList);
        if (appDataCollectionRspB != null && 200 == appDataCollectionRspB.a()) {
            return true;
        }
        lw.a(f17721a, "report app data collection failed");
        return false;
    }
}
