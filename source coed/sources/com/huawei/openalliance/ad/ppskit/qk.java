package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import com.huawei.openalliance.ad.ppskit.utils.de;
import com.iab.omid.library.huawei.adsession.AdSessionContext;
import com.iab.omid.library.huawei.adsession.Partner;
import com.iab.omid.library.huawei.adsession.VerificationScriptResource;
import java.io.IOException;
import java.util.List;

/* JADX INFO: loaded from: classes3.dex */
public class qk implements qq {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f17387a = "AdSessionContextWrapper";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static boolean f17388b = qf.a("com.iab.omid.library.huawei.adsession.AdSessionContext");

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final String f17389c = "Huawei";

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private Context f17390d;

    public qk(Context context) {
        this.f17390d = context;
    }

    public static boolean a() {
        return f17388b;
    }

    public AdSessionContext a(qt qtVar, String str) {
        String strA;
        if (!qf.a("com.iab.omid.library.huawei.adsession.Partner") || !qf.a("com.iab.omid.library.huawei.adsession.VerificationScriptResource") || !qf.a("com.iab.omid.library.huawei.adsession.AdSessionContext")) {
            return null;
        }
        List<VerificationScriptResource> listA = qtVar.a();
        if (listA.isEmpty()) {
            return null;
        }
        try {
            strA = de.a("openmeasure/omsdk-v1.js", this.f17390d);
        } catch (IOException e10) {
            lw.c(f17387a, "getNativeAdSession: " + com.huawei.openalliance.ad.ppskit.utils.dp.a(e10.getMessage()));
            strA = null;
        }
        if (strA == null) {
            return null;
        }
        return AdSessionContext.createNativeAdSessionContext(Partner.createPartner(f17389c, com.huawei.openalliance.ad.ppskit.constant.aq.f14160a), strA, listA, str, (String) null);
    }
}
