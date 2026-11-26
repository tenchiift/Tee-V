package com.huawei.openalliance.ad.ppskit;

import com.huawei.openalliance.ad.ppskit.beans.metadata.Om;
import com.iab.omid.library.huawei.adsession.VerificationScriptResource;
import java.net.MalformedURLException;
import java.net.URL;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes3.dex */
public class qt implements qq {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f17433a = "VerficationScriptResourceWrapper";

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static boolean f17434c = qf.a("com.iab.omid.library.huawei.adsession.VerificationScriptResource");

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private List<VerificationScriptResource> f17435b = new ArrayList();

    private URL a(String str) {
        if (str == null) {
            return null;
        }
        try {
            return new URL(str);
        } catch (MalformedURLException e10) {
            lw.c(f17433a, "parseURL: " + com.huawei.openalliance.ad.ppskit.utils.dp.a(e10.getMessage()));
            return null;
        }
    }

    public static boolean b() {
        return f17434c;
    }

    public List<VerificationScriptResource> a() {
        return this.f17435b;
    }

    public void a(Om om) {
        if (om == null || !f17434c) {
            lw.b(f17433a, "om is not avalible");
            return;
        }
        String strA = om.a();
        URL urlA = a(om.b());
        String strC = om.c();
        if (strA == null || urlA == null || strC == null) {
            lw.b(f17433a, "Parameters is null");
            return;
        }
        VerificationScriptResource verificationScriptResourceCreateVerificationScriptResourceWithParameters = VerificationScriptResource.createVerificationScriptResourceWithParameters(strA, urlA, strC);
        if (verificationScriptResourceCreateVerificationScriptResourceWithParameters == null) {
            lw.b(f17433a, "Create verificationScriptResource failed");
        } else {
            this.f17435b.add(verificationScriptResourceCreateVerificationScriptResourceWithParameters);
        }
    }
}
