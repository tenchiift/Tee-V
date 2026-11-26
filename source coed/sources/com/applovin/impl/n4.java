package com.applovin.impl;

import android.text.TextUtils;
import android.webkit.WebView;
import com.applovin.impl.sdk.utils.StringUtils;
import com.iab.omid.library.applovin.adsession.AdEvents;
import com.iab.omid.library.applovin.adsession.AdSession;
import com.iab.omid.library.applovin.adsession.AdSessionConfiguration;
import com.iab.omid.library.applovin.adsession.AdSessionContext;
import com.iab.omid.library.applovin.adsession.CreativeType;
import com.iab.omid.library.applovin.adsession.ImpressionType;
import com.iab.omid.library.applovin.adsession.Owner;
import com.iab.omid.library.applovin.adsession.VerificationScriptResource;
import com.iab.omid.library.applovin.adsession.media.InteractionType;
import com.iab.omid.library.applovin.adsession.media.MediaEvents;
import com.iab.omid.library.applovin.adsession.media.Position;
import com.iab.omid.library.applovin.adsession.media.VastProperties;
import java.net.URL;
import java.util.ArrayList;
import java.util.List;
import java.util.concurrent.atomic.AtomicBoolean;

/* JADX INFO: loaded from: classes.dex */
public class n4 extends h4 {

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    static final /* synthetic */ boolean f7658p = true;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private final r7 f7659h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private final AtomicBoolean f7660i;
    private MediaEvents j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    private final VastProperties f7661k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    private final AtomicBoolean f7662l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    private final AtomicBoolean f7663m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    private final AtomicBoolean f7664n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    private final AtomicBoolean f7665o;

    public n4(r7 r7Var) {
        super(r7Var);
        this.f7660i = new AtomicBoolean();
        this.f7662l = new AtomicBoolean();
        this.f7663m = new AtomicBoolean();
        this.f7664n = new AtomicBoolean();
        this.f7665o = new AtomicBoolean();
        this.f7659h = r7Var;
        float fM1 = r7Var.m1();
        if (r7Var.m1() == -1) {
            this.f7661k = VastProperties.createVastPropertiesForNonSkippableMedia(true, Position.STANDALONE);
        } else {
            this.f7661k = VastProperties.createVastPropertiesForSkippableMedia(fM1, true, Position.STANDALONE);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void a(float f10, boolean z10) {
        this.j.start(f10, z10 ? 0.0f : 1.0f);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void a(boolean z10) {
        this.j.volumeChange(z10 ? 0.0f : 1.0f);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void k() {
        this.j.bufferFinish();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void l() {
        this.j.bufferStart();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void m() {
        this.j.adUserInteraction(InteractionType.CLICK);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void n() {
        this.j.complete();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void o() {
        this.j.firstQuartile();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void p() {
        AdEvents adEvents = this.f6803g;
        VastProperties vastProperties = this.f7661k;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void q() {
        this.j.midpoint();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void r() {
        this.j.pause();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void s() {
        this.j.resume();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void t() {
        this.j.skipped();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void u() {
        this.j.thirdQuartile();
    }

    public void A() {
        b("track resumed", new c5.k0(this, 2));
    }

    public void B() {
        b("track skipped", new ah.a5(this, 4));
    }

    public void C() {
        if (this.f7665o.compareAndSet(false, true)) {
            b("track third quartile", new ab.d(this, 2));
        }
    }

    @Override // com.applovin.impl.h4
    public AdSessionConfiguration a() {
        try {
            CreativeType creativeType = CreativeType.VIDEO;
            ImpressionType impressionType = ImpressionType.BEGIN_TO_RENDER;
            Owner owner = Owner.NATIVE;
            return AdSessionConfiguration.createAdSessionConfiguration(creativeType, impressionType, owner, owner, false);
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
        if (!f7658p && this.f7659h.e1() == null) {
            throw new AssertionError();
        }
        ArrayList arrayList = new ArrayList();
        for (s7 s7Var : this.f7659h.e1().b()) {
            List<y7> listC = s7Var.c();
            if (listC.isEmpty()) {
                d8.a(s7Var.b(), w7.FAILED_TO_LOAD_RESOURCE, this.f6798b);
            } else {
                ArrayList arrayList2 = new ArrayList();
                for (y7 y7Var : listC) {
                    if ("omid".equalsIgnoreCase(y7Var.b())) {
                        arrayList2.add(y7Var);
                    }
                }
                if (arrayList2.isEmpty()) {
                    d8.a(s7Var.b(), w7.API_FRAMEWORK_OR_LANGUAGE_TYPE_NOT_SUPPORTED, this.f6798b);
                } else {
                    ArrayList arrayList3 = new ArrayList();
                    int size = arrayList2.size();
                    int i10 = 0;
                    int i11 = 0;
                    while (i11 < size) {
                        Object obj = arrayList2.get(i11);
                        i11++;
                        try {
                            arrayList3.add(new URL(((y7) obj).c()));
                        } catch (Throwable th2) {
                            if (com.applovin.impl.sdk.p.a()) {
                                this.f6799c.a(this.f6800d, "Failed to parse JavaScript resource url", th2);
                            }
                        }
                    }
                    if (arrayList3.isEmpty()) {
                        d8.a(s7Var.b(), w7.FAILED_TO_LOAD_RESOURCE, this.f6798b);
                    } else {
                        String strE = s7Var.e();
                        String strD = s7Var.d();
                        if (!StringUtils.isValidString(strE) || StringUtils.isValidString(strD)) {
                            int size2 = arrayList3.size();
                            while (i10 < size2) {
                                Object obj2 = arrayList3.get(i10);
                                i10++;
                                URL url = (URL) obj2;
                                arrayList.add(StringUtils.isValidString(strE) ? VerificationScriptResource.createVerificationScriptResourceWithParameters(strD, url, strE) : VerificationScriptResource.createVerificationScriptResourceWithoutParameters(url));
                            }
                        } else {
                            d8.a(s7Var.b(), w7.FAILED_TO_LOAD_RESOURCE, this.f6798b);
                        }
                    }
                }
            }
        }
        String strA = this.f6798b.g0().a();
        if (TextUtils.isEmpty(strA)) {
            if (com.applovin.impl.sdk.p.a()) {
                this.f6799c.b(this.f6800d, "JavaScript SDK content not loaded successfully");
            }
            return null;
        }
        try {
            return AdSessionContext.createNativeAdSessionContext(this.f6798b.g0().b(), strA, arrayList, this.f7659h.getOpenMeasurementContentUrl(), this.f7659h.getOpenMeasurementCustomReferenceData());
        } catch (Throwable th3) {
            if (!com.applovin.impl.sdk.p.a()) {
                return null;
            }
            this.f6799c.a(this.f6800d, "Failed to create ad session context", th3);
            return null;
        }
    }

    @Override // com.applovin.impl.h4
    public void a(AdSession adSession) {
        try {
            this.j = MediaEvents.createMediaEvents(adSession);
        } catch (Throwable th2) {
            if (com.applovin.impl.sdk.p.a()) {
                this.f6799c.a(this.f6800d, "Failed to create media events", th2);
            }
        }
    }

    public void b(final float f10, final boolean z10) {
        if (this.f7662l.compareAndSet(false, true)) {
            b("track started", new Runnable() { // from class: com.applovin.impl.ja
                @Override // java.lang.Runnable
                public final void run() {
                    this.f6972a.a(f10, z10);
                }
            });
        }
    }

    public void b(final boolean z10) {
        b("track volume changed", new Runnable() { // from class: com.applovin.impl.ha
            @Override // java.lang.Runnable
            public final void run() {
                this.f6838a.a(z10);
            }
        });
    }

    @Override // com.applovin.impl.h4
    public void h() {
        b("track loaded", new xa(this, 1));
    }

    public void i() {
        if (this.f7660i.compareAndSet(true, false)) {
            b("buffer finished", new a9(this, 1));
        }
    }

    public void j() {
        if (this.f7660i.compareAndSet(false, true)) {
            b("buffer started", new androidx.mediarouter.media.c0(this, 3));
        }
    }

    public void v() {
        b("track clicked", new ia(this, 0));
    }

    public void w() {
        b("track completed", new ah.p5(this, 5));
    }

    public void x() {
        if (this.f7663m.compareAndSet(false, true)) {
            b("track first quartile", new androidx.mediarouter.media.b0(this, 2));
        }
    }

    public void y() {
        if (this.f7664n.compareAndSet(false, true)) {
            b("track midpoint", new androidx.core.view.insets.b(this, 6));
        }
    }

    public void z() {
        b("track paused", new ah.o(this, 4));
    }
}
