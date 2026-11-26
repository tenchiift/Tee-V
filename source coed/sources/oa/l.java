package oa;

import android.app.ActivityManager;
import android.os.Handler;
import android.provider.Settings;
import android.view.View;
import android.webkit.WebView;
import ha.w;
import j$.util.DesugarCollections;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Date;
import java.util.UUID;
import java.util.regex.Pattern;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
public final class l extends b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final d f29787a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final c f29788b;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public wa.a f29790d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public sa.a f29791e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final String f29794h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public boolean f29795i;
    public boolean j;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final ArrayList f29789c = new ArrayList();

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public boolean f29792f = false;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public boolean f29793g = false;

    static {
        Pattern.compile("^[a-zA-Z0-9 ]+$");
    }

    public l(c cVar, d dVar) {
        sa.a bVar;
        this.f29788b = cVar;
        this.f29787a = dVar;
        String string = UUID.randomUUID().toString();
        this.f29794h = string;
        this.f29790d = new wa.a(null);
        e eVar = dVar.f29758g;
        if (eVar == e.HTML || eVar == e.JAVASCRIPT) {
            WebView webView = dVar.f29753b;
            bVar = new sa.b(string);
            if (webView != null && !webView.getSettings().getJavaScriptEnabled()) {
                webView.getSettings().setJavaScriptEnabled(true);
            }
            bVar.f32635b = new wa.b(webView);
        } else {
            bVar = new sa.d(string, DesugarCollections.unmodifiableMap(dVar.f29755d));
        }
        this.f29791e = bVar;
        this.f29791e.g();
        qa.c.f31611c.f31612a.add(this);
        sa.a aVar = this.f29791e;
        WebView webViewF = aVar.f();
        String str = aVar.f32634a;
        JSONObject jSONObject = new JSONObject();
        ta.a.b(jSONObject, "impressionOwner", cVar.f29747a);
        ta.a.b(jSONObject, "mediaEventsOwner", cVar.f29748b);
        ta.a.b(jSONObject, "creativeType", cVar.f29750d);
        ta.a.b(jSONObject, "impressionType", cVar.f29751e);
        ta.a.b(jSONObject, "isolateVerificationScripts", Boolean.valueOf(cVar.f29749c));
        qa.g.f31619a.a(webViewF, "init", jSONObject, str);
    }

    @Override // oa.b
    public final void a() {
        if (this.f29793g) {
            return;
        }
        this.f29790d.clear();
        if (!this.f29793g) {
            this.f29789c.clear();
        }
        this.f29793g = true;
        sa.a aVar = this.f29791e;
        qa.g.f31619a.a(aVar.f(), "finishSession", aVar.f32634a);
        qa.c cVar = qa.c.f31611c;
        ArrayList<l> arrayList = cVar.f31613b;
        ArrayList<l> arrayList2 = cVar.f31613b;
        boolean z10 = arrayList.size() > 0;
        cVar.f31612a.remove(this);
        arrayList2.remove(this);
        if (z10 && arrayList2.size() <= 0) {
            qa.h hVarB = qa.h.b();
            hVarB.getClass();
            ua.a aVar2 = ua.a.f34723h;
            aVar2.getClass();
            Handler handler = ua.a.j;
            if (handler != null) {
                handler.removeCallbacks(ua.a.f34726l);
                ua.a.j = null;
            }
            aVar2.f34727a.clear();
            ua.a.f34724i.post(new w(aVar2, 2));
            qa.b bVar = qa.b.f31610d;
            bVar.f31614a = false;
            bVar.f31616c = null;
            pa.a aVar3 = hVarB.f31623c;
            aVar3.f30926a.getContentResolver().unregisterContentObserver(aVar3);
        }
        this.f29791e.e();
        this.f29791e = null;
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // oa.b
    public final void b(View view) {
        if (this.f29793g) {
            return;
        }
        cd.f.a(view, "AdView is null");
        if (((View) this.f29790d.get()) == view) {
            return;
        }
        this.f29790d = new wa.a(view);
        this.f29791e.d();
        Collection<l> collectionUnmodifiableCollection = DesugarCollections.unmodifiableCollection(qa.c.f31611c.f31612a);
        if (collectionUnmodifiableCollection == null || collectionUnmodifiableCollection.isEmpty()) {
            return;
        }
        for (l lVar : collectionUnmodifiableCollection) {
            if (lVar != this && ((View) lVar.f29790d.get()) == view) {
                lVar.f29790d.clear();
            }
        }
    }

    @Override // oa.b
    public final void c() {
        if (this.f29792f) {
            return;
        }
        this.f29792f = true;
        qa.c cVar = qa.c.f31611c;
        boolean z10 = cVar.f31613b.size() > 0;
        cVar.f31613b.add(this);
        if (!z10) {
            qa.h hVarB = qa.h.b();
            hVarB.getClass();
            qa.b bVar = qa.b.f31610d;
            bVar.f31616c = hVarB;
            bVar.f31614a = true;
            ActivityManager.RunningAppProcessInfo runningAppProcessInfo = new ActivityManager.RunningAppProcessInfo();
            ActivityManager.getMyMemoryState(runningAppProcessInfo);
            boolean z11 = runningAppProcessInfo.importance == 100 || bVar.b();
            bVar.f31615b = z11;
            bVar.a(z11);
            ua.a.f34723h.getClass();
            ua.a.b();
            pa.a aVar = hVarB.f31623c;
            aVar.f30930e = aVar.a();
            aVar.b();
            aVar.f30926a.getContentResolver().registerContentObserver(Settings.System.CONTENT_URI, true, aVar);
        }
        float f10 = qa.h.b().f31621a;
        sa.a aVar2 = this.f29791e;
        qa.g.f31619a.a(aVar2.f(), "setDeviceVolume", Float.valueOf(f10), aVar2.f32634a);
        sa.a aVar3 = this.f29791e;
        Date date = qa.a.f31604f.f31606b;
        aVar3.a(date != null ? (Date) date.clone() : null);
        this.f29791e.b(this, this.f29787a);
    }
}
