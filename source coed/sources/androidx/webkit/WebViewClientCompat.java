package androidx.webkit;

import ag.w;
import android.app.PendingIntent;
import android.os.Build;
import android.webkit.SafeBrowsingResponse;
import android.webkit.WebResourceError;
import android.webkit.WebResourceRequest;
import android.webkit.WebResourceResponse;
import android.webkit.WebView;
import android.webkit.WebViewClient;
import com.TryRoom;
import i2.f;
import j2.a;
import j2.b;
import j2.e;
import j2.g;
import j2.m;
import j2.q;
import j2.r;
import j2.s;
import j2.u;
import java.lang.reflect.InvocationHandler;
import java.lang.reflect.Proxy;
import org.chromium.support_lib_boundary.SafeBrowsingResponseBoundaryInterface;
import org.chromium.support_lib_boundary.WebResourceErrorBoundaryInterface;
import org.chromium.support_lib_boundary.WebViewClientBoundaryInterface;

/* JADX INFO: loaded from: classes.dex */
public class WebViewClientCompat extends WebViewClient implements WebViewClientBoundaryInterface {
    private static final String[] sSupportedFeatures = {"VISUAL_STATE_CALLBACK", "RECEIVE_WEB_RESOURCE_ERROR", "RECEIVE_HTTP_ERROR", "SHOULD_OVERRIDE_WITH_REDIRECTS", "SAFE_BROWSING_HIT"};

    @Override // org.chromium.support_lib_boundary.FeatureFlagHolderBoundaryInterface
    public final String[] getSupportedFeatures() {
        return sSupportedFeatures;
    }

    @Override // android.webkit.WebViewClient, org.chromium.support_lib_boundary.WebViewClientBoundaryInterface
    public void onPageCommitVisible(WebView webView, String str) {
    }

    @Override // android.webkit.WebViewClient
    public final void onReceivedError(WebView webView, WebResourceRequest webResourceRequest, WebResourceError webResourceError) {
        if (Build.VERSION.SDK_INT < 23) {
            return;
        }
        q qVar = new q();
        qVar.f25503a = webResourceError;
        onReceivedError(webView, webResourceRequest, qVar);
    }

    public void onReceivedError(WebView webView, WebResourceRequest webResourceRequest, f fVar) {
        int errorCode;
        CharSequence description;
        if (w.h("WEB_RESOURCE_ERROR_GET_CODE") && w.h("WEB_RESOURCE_ERROR_GET_DESCRIPTION") && b.b(webResourceRequest)) {
            q qVar = (q) fVar;
            qVar.getClass();
            a.b bVar = r.f25506b;
            if (bVar.b()) {
                if (qVar.f25503a == null) {
                    qVar.f25503a = s.a.f25511a.c(Proxy.getInvocationHandler(qVar.f25504b));
                }
                errorCode = e.f(qVar.f25503a);
            } else {
                if (!bVar.c()) {
                    throw r.a();
                }
                if (qVar.f25504b == null) {
                    u uVar = s.a.f25511a;
                    qVar.f25504b = (WebResourceErrorBoundaryInterface) xd.a.a(WebResourceErrorBoundaryInterface.class, uVar.f25513a.convertWebResourceError(qVar.f25503a));
                }
                errorCode = qVar.f25504b.getErrorCode();
            }
            a.b bVar2 = r.f25505a;
            if (bVar2.b()) {
                if (qVar.f25503a == null) {
                    qVar.f25503a = s.a.f25511a.c(Proxy.getInvocationHandler(qVar.f25504b));
                }
                description = e.e(qVar.f25503a);
            } else {
                if (!bVar2.c()) {
                    throw r.a();
                }
                if (qVar.f25504b == null) {
                    u uVar2 = s.a.f25511a;
                    qVar.f25504b = (WebResourceErrorBoundaryInterface) xd.a.a(WebResourceErrorBoundaryInterface.class, uVar2.f25513a.convertWebResourceError(qVar.f25503a));
                }
                description = qVar.f25504b.getDescription();
            }
            onReceivedError(webView, errorCode, description.toString(), b.a(webResourceRequest).toString());
        }
    }

    @Override // org.chromium.support_lib_boundary.WebViewClientBoundaryInterface
    public final void onReceivedError(WebView webView, WebResourceRequest webResourceRequest, InvocationHandler invocationHandler) {
        q qVar = new q();
        qVar.f25504b = (WebResourceErrorBoundaryInterface) xd.a.a(WebResourceErrorBoundaryInterface.class, invocationHandler);
        onReceivedError(webView, webResourceRequest, qVar);
    }

    @Override // android.webkit.WebViewClient, org.chromium.support_lib_boundary.WebViewClientBoundaryInterface
    public void onReceivedHttpError(WebView webView, WebResourceRequest webResourceRequest, WebResourceResponse webResourceResponse) {
    }

    @Override // android.webkit.WebViewClient
    public final void onSafeBrowsingHit(WebView webView, WebResourceRequest webResourceRequest, int i10, SafeBrowsingResponse safeBrowsingResponse) {
        m mVar = new m();
        mVar.f25497a = safeBrowsingResponse;
        onSafeBrowsingHit(webView, webResourceRequest, i10, mVar);
    }

    public void onSafeBrowsingHit(WebView webView, WebResourceRequest webResourceRequest, int i10, i2.b bVar) {
        if (!w.h("SAFE_BROWSING_RESPONSE_SHOW_INTERSTITIAL")) {
            throw r.a();
        }
        m mVar = (m) bVar;
        mVar.getClass();
        a.f fVar = r.f25507c;
        if (fVar.b()) {
            if (mVar.f25497a == null) {
                mVar.f25497a = s.a.f25511a.a(Proxy.getInvocationHandler(mVar.f25498b));
            }
            g.e(mVar.f25497a, true);
        } else {
            if (!fVar.c()) {
                throw r.a();
            }
            if (mVar.f25498b == null) {
                u uVar = s.a.f25511a;
                mVar.f25498b = (SafeBrowsingResponseBoundaryInterface) xd.a.a(SafeBrowsingResponseBoundaryInterface.class, uVar.f25513a.convertSafeBrowsingResponse(mVar.f25497a));
            }
            SafeBrowsingResponseBoundaryInterface safeBrowsingResponseBoundaryInterface = mVar.f25498b;
            TryRoom.DianePie();
        }
    }

    @Override // org.chromium.support_lib_boundary.WebViewClientBoundaryInterface
    public final void onSafeBrowsingHit(WebView webView, WebResourceRequest webResourceRequest, int i10, InvocationHandler invocationHandler) {
        m mVar = new m();
        mVar.f25498b = (SafeBrowsingResponseBoundaryInterface) xd.a.a(SafeBrowsingResponseBoundaryInterface.class, invocationHandler);
        onSafeBrowsingHit(webView, webResourceRequest, i10, mVar);
    }

    @Override // org.chromium.support_lib_boundary.WebViewClientBoundaryInterface
    public boolean onWebAuthnIntent(WebView webView, PendingIntent pendingIntent, InvocationHandler invocationHandler) {
        return false;
    }

    @Override // android.webkit.WebViewClient, org.chromium.support_lib_boundary.WebViewClientBoundaryInterface
    public boolean shouldOverrideUrlLoading(WebView webView, WebResourceRequest webResourceRequest) {
        return shouldOverrideUrlLoading(webView, b.a(webResourceRequest).toString());
    }
}
