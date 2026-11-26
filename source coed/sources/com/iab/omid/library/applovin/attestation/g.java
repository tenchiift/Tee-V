package com.iab.omid.library.applovin.attestation;

import ag.w;
import android.webkit.WebView;

/* JADX INFO: loaded from: classes3.dex */
public class g {
    public static boolean a(WebView webView) {
        try {
            if (!w.h("WEB_MESSAGE_LISTENER") || !c.a(com.iab.omid.library.applovin.internal.g.b().a()).b()) {
                return false;
            }
            f.a(webView);
            return true;
        } catch (Exception e10) {
            com.iab.omid.library.applovin.utils.d.a("Error during initialization of AttestationMessageListener", e10);
            return false;
        } catch (NoClassDefFoundError unused) {
            com.iab.omid.library.applovin.utils.d.a("androidx.webkit not available, skipping attestation listener initialization");
            return false;
        }
    }
}
