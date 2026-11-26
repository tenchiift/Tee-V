package c5;

import android.net.Uri;
import android.webkit.WebView;
import com.unity3d.services.core.webview.bridge.WebViewBridgeInterface;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class b0 implements d7.o.a, i2.g.b, l5.a.d {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ Object f4923a;

    public /* synthetic */ b0(Object obj) {
        this.f4923a = obj;
    }

    @Override // l5.a.d
    public long a(long j) {
        l5.p pVar = (l5.p) this.f4923a;
        return d7.j0.l((j * ((long) pVar.f27346e)) / 1000000, 0L, pVar.j - 1);
    }

    @Override // d7.o.a
    public void invoke(Object obj) {
        ((g1.b) obj).n(((e1) this.f4923a).f4971e);
    }

    @Override // i2.g.b
    public void onPostMessage(WebView webView, i2.d dVar, Uri uri, boolean z10, i2.a aVar) {
        ((WebViewBridgeInterface) this.f4923a).onHandleInvocation(webView, dVar, uri, z10, aVar);
    }
}
