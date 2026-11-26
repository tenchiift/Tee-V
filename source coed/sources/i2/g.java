package i2;

import android.annotation.SuppressLint;
import android.content.pm.PackageInfo;
import android.net.Uri;
import android.webkit.WebView;
import j2.o;
import j2.r;
import j2.s;
import java.lang.reflect.InvocationTargetException;
import java.util.Set;
import org.chromium.support_lib_boundary.WebViewProviderBoundaryInterface;

/* JADX INFO: loaded from: classes.dex */
public final class g {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final /* synthetic */ int f24186a = 0;

    public interface a {
    }

    public interface b {
        void onPostMessage(WebView webView, d dVar, Uri uri, boolean z10, i2.a aVar);
    }

    static {
        Uri.parse("*");
        Uri.parse("");
    }

    public static void a(WebView webView, String str, Set<String> set, b bVar) {
        if (!r.f25509e.c()) {
            throw r.a();
        }
        WebViewProviderBoundaryInterface webViewProviderBoundaryInterfaceCreateWebView = s.b.f25512a.createWebView(webView);
        String[] strArr = (String[]) set.toArray(new String[0]);
        o oVar = new o();
        oVar.f25500a = bVar;
        webViewProviderBoundaryInterfaceCreateWebView.addWebMessageListener(str, strArr, new xd.a.C0389a(oVar));
    }

    @SuppressLint({"PrivateApi"})
    public static PackageInfo b() throws IllegalAccessException, NoSuchMethodException, ClassNotFoundException, InvocationTargetException {
        return (PackageInfo) Class.forName("android.webkit.WebViewFactory").getMethod("getLoadedPackageInfo", null).invoke(null, null);
    }
}
