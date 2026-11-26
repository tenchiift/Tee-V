package sa;

import android.os.Handler;
import android.text.TextUtils;
import android.webkit.WebView;
import j$.util.DesugarCollections;
import java.util.Iterator;
import java.util.Map;
import java.util.concurrent.TimeUnit;
import oa.k;
import oa.l;
import org.json.JSONObject;
import qa.f;

/* JADX INFO: loaded from: classes3.dex */
public final class d extends sa.a {

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public WebView f32644f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public Long f32645g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final Map<String, k> f32646h;

    public class a implements Runnable {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final WebView f32647a;

        public a(d dVar) {
            this.f32647a = dVar.f32644f;
        }

        @Override // java.lang.Runnable
        public final void run() {
            this.f32647a.destroy();
        }
    }

    public d(String str, Map map) {
        super(str);
        this.f32645g = null;
        this.f32646h = map;
    }

    @Override // sa.a
    public final void b(l lVar, oa.d dVar) {
        JSONObject jSONObject = new JSONObject();
        Map mapUnmodifiableMap = DesugarCollections.unmodifiableMap(dVar.f29755d);
        Iterator it = mapUnmodifiableMap.keySet().iterator();
        if (!it.hasNext()) {
            c(lVar, dVar, jSONObject);
        } else {
            ((k) mapUnmodifiableMap.get((String) it.next())).getClass();
            ta.a.b(new JSONObject(), "vendorKey", null);
            throw null;
        }
    }

    @Override // sa.a
    public final void e() {
        super.e();
        new Handler().postDelayed(new a(this), Math.max(4000 - (this.f32645g == null ? 4000L : TimeUnit.MILLISECONDS.convert(System.nanoTime() - this.f32645g.longValue(), TimeUnit.NANOSECONDS)), 2000L));
        this.f32644f = null;
    }

    @Override // sa.a
    public final void g() {
        WebView webView = new WebView(f.f31617b.f31618a);
        this.f32644f = webView;
        webView.getSettings().setJavaScriptEnabled(true);
        this.f32644f.getSettings().setAllowContentAccess(false);
        this.f32644f.getSettings().setAllowFileAccess(false);
        this.f32644f.setWebViewClient(new c(this));
        this.f32635b = new wa.b(this.f32644f);
        WebView webView2 = this.f32644f;
        if (webView2 != null && !TextUtils.isEmpty(null)) {
            try {
                webView2.evaluateJavascript(null, null);
            } catch (IllegalStateException unused) {
                webView2.loadUrl("javascript: null");
            }
        }
        Map<String, k> map = this.f32646h;
        Iterator<String> it = map.keySet().iterator();
        if (it.hasNext()) {
            map.get(it.next()).getClass();
            throw null;
        }
        this.f32645g = Long.valueOf(System.nanoTime());
    }
}
