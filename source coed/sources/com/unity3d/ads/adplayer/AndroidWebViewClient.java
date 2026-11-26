package com.unity3d.ads.adplayer;

import android.net.Uri;
import android.webkit.RenderProcessGoneDetail;
import android.webkit.WebResourceRequest;
import android.webkit.WebResourceResponse;
import android.webkit.WebView;
import androidx.webkit.WebViewClientCompat;
import cc.k;
import cd.g0;
import cd.h0;
import cd.r0;
import cd.s0;
import cd.t0;
import com.google.android.gms.common.api.internal.n;
import com.unity3d.ads.adplayer.model.ErrorReason;
import com.unity3d.ads.adplayer.model.WebViewClientError;
import com.unity3d.ads.core.domain.GetCachedAsset;
import com.unity3d.ads.core.domain.SendDiagnosticEvent;
import com.unity3d.ads.core.extensions.ViewExtensionsKt;
import dc.s;
import dc.u;
import dc.v;
import java.util.Collections;
import java.util.List;
import kotlin.jvm.internal.g;
import kotlin.jvm.internal.l;
import zc.j0;
import zc.o;
import zc.p;

/* JADX INFO: loaded from: classes3.dex */
public final class AndroidWebViewClient extends WebViewClientCompat {
    public static final String BLANK_PAGE = "about:blank";
    public static final Companion Companion = new Companion(null);
    private final g0<Boolean> _isRenderProcessGone;
    private final o<List<WebViewClientError>> _onLoadFinished;
    private final GetCachedAsset getCachedAsset;
    private final r0<Boolean> isRenderProcessGone;
    private final g0<List<WebViewClientError>> loadErrors = t0.a(u.f21755a);
    private final j0<List<WebViewClientError>> onLoadFinished;
    private final SendDiagnosticEvent sendDiagnosticEvent;
    private final g0<String> webviewType;

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(g gVar) {
            this();
        }
    }

    public AndroidWebViewClient(GetCachedAsset getCachedAsset, SendDiagnosticEvent sendDiagnosticEvent) {
        this.getCachedAsset = getCachedAsset;
        this.sendDiagnosticEvent = sendDiagnosticEvent;
        p pVarA = n.a();
        this._onLoadFinished = pVarA;
        this.onLoadFinished = pVarA;
        s0 s0VarA = t0.a(Boolean.FALSE);
        this._isRenderProcessGone = s0VarA;
        this.isRenderProcessGone = new h0(s0VarA);
        this.webviewType = t0.a("");
    }

    public final j0<List<WebViewClientError>> getOnLoadFinished() {
        return this.onLoadFinished;
    }

    public final r0<Boolean> isRenderProcessGone() {
        return this.isRenderProcessGone;
    }

    @Override // android.webkit.WebViewClient
    public void onPageFinished(WebView webView, String str) {
        String str2;
        if (l.a(str, BLANK_PAGE)) {
            g0<List<WebViewClientError>> g0Var = this.loadErrors;
            while (true) {
                Object value = g0Var.getValue();
                str2 = str;
                if (g0Var.f(value, s.m0((List) value, new WebViewClientError(str2, ErrorReason.REASON_WEB_BLANK, null, 4, null)))) {
                    break;
                } else {
                    str = str2;
                }
            }
        } else {
            str2 = str;
        }
        super.onPageFinished(webView, str2);
        this._onLoadFinished.i(this.loadErrors.getValue());
    }

    @Override // android.webkit.WebViewClient
    public boolean onRenderProcessGone(WebView webView, RenderProcessGoneDetail renderProcessGoneDetail) {
        Object value;
        ViewExtensionsKt.removeViewFromParent(webView);
        webView.destroy();
        if (this._onLoadFinished.x()) {
            this._isRenderProcessGone.setValue(Boolean.TRUE);
            return true;
        }
        g0<List<WebViewClientError>> g0Var = this.loadErrors;
        do {
            value = g0Var.getValue();
        } while (!g0Var.f(value, s.m0((List) value, new WebViewClientError(String.valueOf(webView.getUrl()), ErrorReason.REASON_WEBVIEW_RENDER_PROCESS_GONE, null, 4, null))));
        this._onLoadFinished.i(this.loadErrors.getValue());
        return true;
    }

    @Override // android.webkit.WebViewClient
    public WebResourceResponse shouldInterceptRequest(WebView webView, WebResourceRequest webResourceRequest) {
        Object aVar;
        Uri url = webResourceRequest.getUrl();
        try {
            if (url == null) {
                return super.shouldInterceptRequest(webView, webResourceRequest);
            }
            try {
                aVar = url.getQueryParameter("webviewType");
            } catch (Throwable th2) {
                aVar = new k.a(th2);
            }
            if (aVar instanceof k.a) {
                aVar = null;
            }
            String str = (String) aVar;
            if (str != null && !xc.n.J(str)) {
                this.webviewType.setValue(str);
            }
            return l.a(url.getLastPathSegment(), "favicon.ico") ? new WebResourceResponse("image/png", null, null) : this.getCachedAsset.invoke(webResourceRequest.getUrl(), (String) this.webviewType.getValue());
        } catch (Throwable th3) {
            String message = th3.getMessage();
            SendDiagnosticEvent.DefaultImpls.invoke$default(this.sendDiagnosticEvent, "webview_could_not_handle_intercepted_url", null, message != null ? Collections.singletonMap("reason", message) : v.f21756a, null, null, null, 58, null);
            return super.shouldInterceptRequest(webView, webResourceRequest);
        }
    }
}
