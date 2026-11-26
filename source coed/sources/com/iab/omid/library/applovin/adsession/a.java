package com.iab.omid.library.applovin.adsession;

import android.view.View;
import com.iab.omid.library.applovin.internal.c;
import com.iab.omid.library.applovin.internal.e;
import com.iab.omid.library.applovin.internal.f;
import com.iab.omid.library.applovin.internal.i;
import com.iab.omid.library.applovin.publisher.AdSessionStatePublisher;
import com.iab.omid.library.applovin.publisher.b;
import com.iab.omid.library.applovin.utils.g;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Iterator;
import java.util.List;
import java.util.UUID;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
public class a extends AdSession {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final AdSessionContext f20913a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final AdSessionConfiguration f20914b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private final f f20915c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private com.iab.omid.library.applovin.weakreference.a f20916d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private AdSessionStatePublisher f20917e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private boolean f20918f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private boolean f20919g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private final String f20920h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private boolean f20921i;
    private boolean j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    private PossibleObstructionListener f20922k;

    public a(AdSessionConfiguration adSessionConfiguration, AdSessionContext adSessionContext) {
        this(adSessionConfiguration, adSessionContext, UUID.randomUUID().toString());
    }

    public a(AdSessionConfiguration adSessionConfiguration, AdSessionContext adSessionContext, String str) {
        this.f20915c = new f();
        this.f20918f = false;
        this.f20919g = false;
        this.f20914b = adSessionConfiguration;
        this.f20913a = adSessionContext;
        this.f20920h = str;
        b(null);
        this.f20917e = (adSessionContext.getAdSessionContextType() == AdSessionContextType.HTML || adSessionContext.getAdSessionContextType() == AdSessionContextType.JAVASCRIPT) ? new com.iab.omid.library.applovin.publisher.a(str, adSessionContext.getWebView()) : new b(str, adSessionContext.getInjectedResourcesMap(), adSessionContext.getOmidJsScriptContent());
        this.f20917e.i();
        c.c().a(this);
        this.f20917e.a(adSessionConfiguration);
    }

    private void a() {
        if (this.f20921i) {
            throw new IllegalStateException("Impression event can only be sent once");
        }
    }

    private void a(View view) {
        Collection<a> collectionB = c.c().b();
        if (collectionB == null || collectionB.isEmpty()) {
            return;
        }
        for (a aVar : collectionB) {
            if (aVar != this && aVar.e() == view) {
                aVar.f20916d.clear();
            }
        }
    }

    private void b() {
        if (this.j) {
            throw new IllegalStateException("Loaded event can only be sent once");
        }
    }

    private void b(View view) {
        this.f20916d = new com.iab.omid.library.applovin.weakreference.a(view);
    }

    /* JADX WARN: Multi-variable type inference failed */
    public void a(List<com.iab.omid.library.applovin.weakreference.a> list) {
        if (g()) {
            ArrayList arrayList = new ArrayList();
            Iterator<com.iab.omid.library.applovin.weakreference.a> it = list.iterator();
            while (it.hasNext()) {
                View view = (View) it.next().get();
                if (view != null) {
                    arrayList.add(view);
                }
            }
            this.f20922k.onPossibleObstructionsDetected(this.f20920h, arrayList);
        }
    }

    public void a(JSONObject jSONObject) {
        b();
        d().b(jSONObject);
        this.j = true;
    }

    @Override // com.iab.omid.library.applovin.adsession.AdSession
    public void addFriendlyObstruction(View view, FriendlyObstructionPurpose friendlyObstructionPurpose, String str) {
        if (this.f20919g) {
            return;
        }
        this.f20915c.a(view, friendlyObstructionPurpose, str);
    }

    public String c() {
        return this.f20920h;
    }

    public AdSessionStatePublisher d() {
        return this.f20917e;
    }

    /* JADX WARN: Multi-variable type inference failed */
    public View e() {
        return (View) this.f20916d.get();
    }

    @Override // com.iab.omid.library.applovin.adsession.AdSession
    public void error(ErrorType errorType, String str) {
        if (this.f20919g) {
            throw new IllegalStateException("AdSession is finished");
        }
        g.a(errorType, "Error type is null");
        g.a(str, "Message is null");
        d().a(errorType, str);
    }

    public List<e> f() {
        return this.f20915c.a();
    }

    @Override // com.iab.omid.library.applovin.adsession.AdSession
    public void finish() {
        if (this.f20919g) {
            return;
        }
        this.f20916d.clear();
        removeAllFriendlyObstructions();
        this.f20919g = true;
        d().f();
        c.c().b(this);
        d().b();
        this.f20917e = null;
        this.f20922k = null;
    }

    public boolean g() {
        return this.f20922k != null;
    }

    public boolean h() {
        return this.f20918f && !this.f20919g;
    }

    public boolean i() {
        return this.f20919g;
    }

    public boolean j() {
        AdSessionConfiguration adSessionConfiguration = this.f20914b;
        return false;
    }

    public boolean k() {
        AdSessionConfiguration adSessionConfiguration = this.f20914b;
        return false;
    }

    public boolean l() {
        return this.f20918f;
    }

    public void m() {
        a();
        d().g();
        this.f20921i = true;
    }

    public void n() {
        b();
        d().h();
        this.j = true;
    }

    @Override // com.iab.omid.library.applovin.adsession.AdSession
    public void registerAdView(View view) {
        if (this.f20919g || e() == view) {
            return;
        }
        b(view);
        d().a();
        a(view);
    }

    @Override // com.iab.omid.library.applovin.adsession.AdSession
    public void removeAllFriendlyObstructions() {
        if (this.f20919g) {
            return;
        }
        this.f20915c.b();
    }

    @Override // com.iab.omid.library.applovin.adsession.AdSession
    public void removeFriendlyObstruction(View view) {
        if (this.f20919g) {
            return;
        }
        this.f20915c.c(view);
    }

    @Override // com.iab.omid.library.applovin.adsession.AdSession
    public void setPossibleObstructionListener(PossibleObstructionListener possibleObstructionListener) {
        this.f20922k = possibleObstructionListener;
    }

    @Override // com.iab.omid.library.applovin.adsession.AdSession
    public void start() {
        if (this.f20918f || this.f20917e == null) {
            return;
        }
        this.f20918f = true;
        c.c().c(this);
        this.f20917e.a(i.c().b());
        this.f20917e.a(com.iab.omid.library.applovin.internal.a.a().b());
        this.f20917e.b(com.iab.omid.library.applovin.attestation.c.a(com.iab.omid.library.applovin.internal.g.b().a()).a());
        this.f20917e.a(this, this.f20913a);
    }
}
