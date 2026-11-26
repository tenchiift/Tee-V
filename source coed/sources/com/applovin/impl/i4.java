package com.applovin.impl;

import android.webkit.WebView;
import com.iab.omid.library.applovin.adsession.AdSessionConfiguration;
import com.iab.omid.library.applovin.adsession.AdSessionContext;
import com.iab.omid.library.applovin.adsession.CreativeType;
import com.iab.omid.library.applovin.adsession.ImpressionType;
import com.iab.omid.library.applovin.adsession.Owner;

/* JADX INFO: loaded from: classes.dex */
public class i4 extends h4 {
    public i4(com.applovin.impl.sdk.ad.a aVar) {
        super(aVar);
    }

    @Override // com.applovin.impl.h4
    public AdSessionConfiguration a() {
        try {
            return AdSessionConfiguration.createAdSessionConfiguration(CreativeType.HTML_DISPLAY, ImpressionType.LOADED, Owner.NATIVE, Owner.NONE, false);
        } catch (Throwable th2) {
            if (!com.applovin.impl.sdk.p.a()) {
                return null;
            }
            this.f6799c.a(this.f6800d, "Failed to create ad session configuration", th2);
            return null;
        }
    }

    @Override // com.applovin.impl.h4
    public AdSessionContext a(WebView webView) {
        try {
            return this.f6797a.getOpenMeasurementVerificationScriptResources().size() > 0 ? AdSessionContext.createNativeAdSessionContext(this.f6798b.g0().b(), this.f6798b.g0().a(), this.f6797a.getOpenMeasurementVerificationScriptResources(), this.f6797a.getOpenMeasurementContentUrl(), this.f6797a.getOpenMeasurementCustomReferenceData()) : AdSessionContext.createHtmlAdSessionContext(this.f6798b.g0().b(), webView, this.f6797a.getOpenMeasurementContentUrl(), this.f6797a.getOpenMeasurementCustomReferenceData());
        } catch (Throwable th2) {
            if (!com.applovin.impl.sdk.p.a()) {
                return null;
            }
            this.f6799c.a(this.f6800d, "Failed to create ad session context", th2);
            return null;
        }
    }
}
