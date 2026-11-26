package com.huawei.secure.android.common.webview;

import android.annotation.SuppressLint;
import android.annotation.TargetApi;
import android.graphics.Bitmap;
import android.net.Uri;
import android.net.http.SslError;
import android.os.Message;
import android.text.TextUtils;
import android.util.Log;
import android.view.KeyEvent;
import android.webkit.ClientCertRequest;
import android.webkit.HttpAuthHandler;
import android.webkit.RenderProcessGoneDetail;
import android.webkit.SafeBrowsingResponse;
import android.webkit.SslErrorHandler;
import android.webkit.URLUtil;
import android.webkit.WebResourceError;
import android.webkit.WebResourceRequest;
import android.webkit.WebResourceResponse;
import android.webkit.WebView;
import android.webkit.WebViewClient;
import com.huawei.openalliance.ad.ppskit.constant.aw;
import java.util.Arrays;
import java.util.Map;
import java.util.regex.Pattern;
import ma.b;

/* JADX INFO: loaded from: classes3.dex */
public class SafeWebView extends WebView {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public String f20905a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public String[] f20906b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public String[] f20907c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public String[] f20908d;

    public final class a extends WebViewClient {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final WebViewClient f20909a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final boolean f20910b = true;

        public a(WebViewClient webViewClient) {
            this.f20909a = webViewClient;
        }

        @Override // android.webkit.WebViewClient
        public final void doUpdateVisitedHistory(WebView webView, String str, boolean z10) {
            WebViewClient webViewClient = this.f20909a;
            if (webViewClient != null) {
                webViewClient.doUpdateVisitedHistory(webView, str, z10);
            } else {
                super.doUpdateVisitedHistory(webView, str, z10);
            }
        }

        @Override // android.webkit.WebViewClient
        public final void onFormResubmission(WebView webView, Message message, Message message2) {
            WebViewClient webViewClient = this.f20909a;
            if (webViewClient != null) {
                webViewClient.onFormResubmission(webView, message, message2);
            } else {
                super.onFormResubmission(webView, message, message2);
            }
        }

        @Override // android.webkit.WebViewClient
        public final void onLoadResource(WebView webView, String str) {
            WebViewClient webViewClient = this.f20909a;
            if (webViewClient != null) {
                webViewClient.onLoadResource(webView, str);
            } else {
                super.onLoadResource(webView, str);
            }
        }

        @Override // android.webkit.WebViewClient
        @TargetApi(23)
        public final void onPageCommitVisible(WebView webView, String str) {
            WebViewClient webViewClient = this.f20909a;
            if (webViewClient != null) {
                webViewClient.onPageCommitVisible(webView, str);
            } else {
                super.onPageCommitVisible(webView, str);
            }
        }

        @Override // android.webkit.WebViewClient
        public final void onPageFinished(WebView webView, String str) {
            WebViewClient webViewClient = this.f20909a;
            if (webViewClient != null) {
                webViewClient.onPageFinished(webView, str);
            } else {
                super.onPageFinished(webView, str);
            }
        }

        /* JADX WARN: Code duplicated, block: B:128:0x01dd A[LOOP:3: B:88:0x0131->B:128:0x01dd, LOOP_END] */
        /* JADX WARN: Code duplicated, block: B:131:0x01e9  */
        /* JADX WARN: Code duplicated, block: B:133:0x01f3  */
        /* JADX WARN: Code duplicated, block: B:136:0x01fa  */
        /* JADX WARN: Code duplicated, block: B:138:0x0207  */
        /* JADX WARN: Code duplicated, block: B:141:0x0210  */
        /* JADX WARN: Code duplicated, block: B:143:0x0216  */
        /* JADX WARN: Code duplicated, block: B:144:0x0218  */
        /* JADX WARN: Code duplicated, block: B:146:0x0220  */
        /* JADX WARN: Code duplicated, block: B:147:0x0225  */
        /* JADX WARN: Code duplicated, block: B:149:0x022e  */
        /* JADX WARN: Code duplicated, block: B:151:0x0242  */
        /* JADX WARN: Code duplicated, block: B:153:0x0246  */
        /* JADX WARN: Code duplicated, block: B:161:0x026b  */
        /* JADX WARN: Code duplicated, block: B:162:0x026f  */
        /* JADX WARN: Code duplicated, block: B:164:0x0273  */
        /* JADX WARN: Code duplicated, block: B:170:0x024a A[SYNTHETIC] */
        /* JADX WARN: Code duplicated, block: B:176:0x0030 A[SYNTHETIC] */
        @Override // android.webkit.WebViewClient
        public final void onPageStarted(WebView webView, String str, Bitmap bitmap) {
            boolean zMatches;
            boolean zEquals;
            boolean zStartsWith;
            boolean z10;
            StringBuilder sb2;
            int length;
            StringBuilder sb3;
            int i10;
            int i11;
            String string;
            char cCharAt;
            String defaultErrorPage;
            WebViewClient webViewClient = this.f20909a;
            if (webViewClient != null && !this.f20910b) {
                webViewClient.onPageStarted(webView, str, bitmap);
                return;
            }
            boolean zIsEmpty = TextUtils.isEmpty(str);
            int i12 = 0;
            SafeWebView safeWebView = SafeWebView.this;
            if (!zIsEmpty) {
                if (URLUtil.isNetworkUrl(str)) {
                    String[] whitelistWithPath = safeWebView.getWhitelistWithPath();
                    String[] whitelistNotMatchSubDomain = safeWebView.getWhitelistNotMatchSubDomain();
                    String[] whitelist = safeWebView.getWhitelist();
                    if (whitelistWithPath == null || whitelistWithPath.length == 0) {
                        if (whitelistNotMatchSubDomain == null || whitelistNotMatchSubDomain.length == 0) {
                            if (whitelist == null || whitelist.length == 0) {
                                la.a.b("UriUtil", "whitelist is null");
                            } else {
                                int length2 = whitelist.length;
                                int i13 = 0;
                                while (true) {
                                    if (i13 < length2) {
                                        String strA = whitelist[i13];
                                        String strA2 = ma.a.a(str);
                                        if (TextUtils.isEmpty(strA2) || TextUtils.isEmpty(strA)) {
                                            la.a.b("UriUtil", "url or whitelist is null");
                                        } else {
                                            if (TextUtils.isEmpty(strA)) {
                                                Pattern pattern = la.a.f27663a;
                                                if (!TextUtils.isEmpty("whiteListUrl is null")) {
                                                    Log.i("UriUtil", la.a.a("whiteListUrl is null"));
                                                }
                                                strA = null;
                                            } else if (URLUtil.isNetworkUrl(strA)) {
                                                strA = ma.a.a(strA);
                                            }
                                            if (TextUtils.isEmpty(strA)) {
                                                Log.e("UriUtil", "whitelist host is null");
                                            } else {
                                                if (strA.equals(strA2)) {
                                                    zMatches = true;
                                                } else if (strA2.endsWith(strA)) {
                                                    try {
                                                        String strSubstring = strA2.substring(i12, strA2.length() - strA.length());
                                                        if (strSubstring.endsWith(".")) {
                                                            zMatches = strSubstring.matches("^[A-Za-z0-9.-]+$");
                                                        }
                                                    } catch (IndexOutOfBoundsException e10) {
                                                        la.a.b("UriUtil", "IndexOutOfBoundsException" + e10.getMessage());
                                                    } catch (Exception e11) {
                                                        la.a.b("UriUtil", "Exception : " + e11.getMessage());
                                                    }
                                                }
                                                if (zMatches) {
                                                    i13++;
                                                    i12 = 0;
                                                }
                                            }
                                        }
                                        zMatches = false;
                                        if (zMatches) {
                                            i13++;
                                            i12 = 0;
                                        }
                                    }
                                }
                            }
                        } else if (whitelistNotMatchSubDomain.length == 0) {
                            la.a.b("UriUtil", "whitelist is null");
                        } else {
                            int length3 = whitelistNotMatchSubDomain.length;
                            int i14 = 0;
                            while (true) {
                                if (i14 < length3) {
                                    String strA3 = whitelistNotMatchSubDomain[i14];
                                    if (TextUtils.isEmpty(str) || TextUtils.isEmpty(strA3)) {
                                        Log.e("UriUtil", "isUrlHostSameWhitelist: url or host is null");
                                        zEquals = false;
                                    } else {
                                        String strA4 = ma.a.a(str);
                                        if (TextUtils.isEmpty(strA3)) {
                                            Pattern pattern2 = la.a.f27663a;
                                            if (!TextUtils.isEmpty("whiteListUrl is null")) {
                                                Log.i("UriUtil", la.a.a("whiteListUrl is null"));
                                            }
                                            strA3 = null;
                                        } else if (URLUtil.isNetworkUrl(strA3)) {
                                            strA3 = ma.a.a(strA3);
                                        }
                                        zEquals = TextUtils.equals(strA4, strA3);
                                    }
                                    if (!zEquals) {
                                        i14++;
                                    }
                                }
                            }
                        }
                    } else if (whitelistWithPath.length == 0) {
                        la.a.b("UriUtil", "whitelist is null");
                    } else {
                        int length4 = whitelistWithPath.length;
                        int i15 = 0;
                        while (true) {
                            if (i15 < length4) {
                                String str2 = whitelistWithPath[i15];
                                if (TextUtils.isEmpty(str) || TextUtils.isEmpty(str2)) {
                                    zStartsWith = false;
                                } else {
                                    if (str.contains("..") || str.contains("@")) {
                                        Log.e("UriUtil", "url contains unsafe char");
                                    } else if (str2.equals(str) || str.startsWith(str2.concat(aw.f3do)) || str.startsWith(str2.concat("#"))) {
                                        zStartsWith = true;
                                    } else if (str2.endsWith("/")) {
                                        if (Uri.parse(str).getPathSegments().size() - Uri.parse(str2).getPathSegments().size() == 1) {
                                            zStartsWith = str.startsWith(str2);
                                        }
                                    }
                                    zStartsWith = false;
                                }
                                if (!zStartsWith) {
                                    i15++;
                                }
                            }
                        }
                    }
                    if (z10) {
                        super.onPageStarted(webView, str, bitmap);
                        return;
                    }
                    Pattern pattern3 = la.a.f27663a;
                    if (TextUtils.isEmpty("onCheckError url is not in white list ") || !TextUtils.isEmpty(str)) {
                        sb2 = new StringBuilder(512);
                        if (!TextUtils.isEmpty("onCheckError url is not in white list ")) {
                            sb2.append("onCheckError url is not in white list ");
                        }
                        if (!TextUtils.isEmpty(str)) {
                            if (TextUtils.isEmpty(str)) {
                                string = str;
                            } else {
                                length = str.length();
                                if (1 == length) {
                                    string = String.valueOf('*');
                                } else {
                                    sb3 = new StringBuilder(length);
                                    i11 = 1;
                                    for (i10 = 0; i10 < length; i10++) {
                                        cCharAt = str.charAt(i10);
                                        if (la.a.f27663a.matcher(String.valueOf(cCharAt)).matches()) {
                                            if (i11 % 2 == 0) {
                                                cCharAt = '*';
                                            }
                                            i11++;
                                        }
                                        sb3.append(cCharAt);
                                    }
                                    string = sb3.toString();
                                }
                            }
                            sb2.append(string);
                        }
                        Log.e("SafeWebView", sb2.toString());
                    }
                    webView.stopLoading();
                    defaultErrorPage = safeWebView.getDefaultErrorPage();
                    if (TextUtils.isEmpty(defaultErrorPage)) {
                        safeWebView.getWebViewLoadCallBack();
                    } else {
                        webView.loadUrl(defaultErrorPage);
                    }
                }
                z10 = true;
                if (z10) {
                    super.onPageStarted(webView, str, bitmap);
                    return;
                }
                Pattern pattern4 = la.a.f27663a;
                if (TextUtils.isEmpty("onCheckError url is not in white list ")) {
                    sb2 = new StringBuilder(512);
                    if (!TextUtils.isEmpty("onCheckError url is not in white list ")) {
                        sb2.append("onCheckError url is not in white list ");
                    }
                    if (!TextUtils.isEmpty(str)) {
                        if (TextUtils.isEmpty(str)) {
                            string = str;
                        } else {
                            length = str.length();
                            if (1 == length) {
                                string = String.valueOf('*');
                            } else {
                                sb3 = new StringBuilder(length);
                                i11 = 1;
                                while (i10 < length) {
                                    cCharAt = str.charAt(i10);
                                    if (la.a.f27663a.matcher(String.valueOf(cCharAt)).matches()) {
                                        if (i11 % 2 == 0) {
                                            cCharAt = '*';
                                        }
                                        i11++;
                                    }
                                    sb3.append(cCharAt);
                                }
                                string = sb3.toString();
                            }
                        }
                        sb2.append(string);
                    }
                    Log.e("SafeWebView", sb2.toString());
                } else {
                    sb2 = new StringBuilder(512);
                    if (!TextUtils.isEmpty("onCheckError url is not in white list ")) {
                        sb2.append("onCheckError url is not in white list ");
                    }
                    if (!TextUtils.isEmpty(str)) {
                        if (TextUtils.isEmpty(str)) {
                            string = str;
                        } else {
                            length = str.length();
                            if (1 == length) {
                                string = String.valueOf('*');
                            } else {
                                sb3 = new StringBuilder(length);
                                i11 = 1;
                                while (i10 < length) {
                                    cCharAt = str.charAt(i10);
                                    if (la.a.f27663a.matcher(String.valueOf(cCharAt)).matches()) {
                                        if (i11 % 2 == 0) {
                                            cCharAt = '*';
                                        }
                                        i11++;
                                    }
                                    sb3.append(cCharAt);
                                }
                                string = sb3.toString();
                            }
                        }
                        sb2.append(string);
                    }
                    Log.e("SafeWebView", sb2.toString());
                }
                webView.stopLoading();
                defaultErrorPage = safeWebView.getDefaultErrorPage();
                if (TextUtils.isEmpty(defaultErrorPage)) {
                    webView.loadUrl(defaultErrorPage);
                } else {
                    safeWebView.getWebViewLoadCallBack();
                }
            }
            la.a.b("SafeWebView", "url is null");
            z10 = false;
            if (z10) {
                super.onPageStarted(webView, str, bitmap);
                return;
            }
            Pattern pattern5 = la.a.f27663a;
            if (TextUtils.isEmpty("onCheckError url is not in white list ")) {
                sb2 = new StringBuilder(512);
                if (!TextUtils.isEmpty("onCheckError url is not in white list ")) {
                    sb2.append("onCheckError url is not in white list ");
                }
                if (!TextUtils.isEmpty(str)) {
                    if (TextUtils.isEmpty(str)) {
                        string = str;
                    } else {
                        length = str.length();
                        if (1 == length) {
                            string = String.valueOf('*');
                        } else {
                            sb3 = new StringBuilder(length);
                            i11 = 1;
                            while (i10 < length) {
                                cCharAt = str.charAt(i10);
                                if (la.a.f27663a.matcher(String.valueOf(cCharAt)).matches()) {
                                    if (i11 % 2 == 0) {
                                        cCharAt = '*';
                                    }
                                    i11++;
                                }
                                sb3.append(cCharAt);
                            }
                            string = sb3.toString();
                        }
                    }
                    sb2.append(string);
                }
                Log.e("SafeWebView", sb2.toString());
            } else {
                sb2 = new StringBuilder(512);
                if (!TextUtils.isEmpty("onCheckError url is not in white list ")) {
                    sb2.append("onCheckError url is not in white list ");
                }
                if (!TextUtils.isEmpty(str)) {
                    if (TextUtils.isEmpty(str)) {
                        string = str;
                    } else {
                        length = str.length();
                        if (1 == length) {
                            string = String.valueOf('*');
                        } else {
                            sb3 = new StringBuilder(length);
                            i11 = 1;
                            while (i10 < length) {
                                cCharAt = str.charAt(i10);
                                if (la.a.f27663a.matcher(String.valueOf(cCharAt)).matches()) {
                                    if (i11 % 2 == 0) {
                                        cCharAt = '*';
                                    }
                                    i11++;
                                }
                                sb3.append(cCharAt);
                            }
                            string = sb3.toString();
                        }
                    }
                    sb2.append(string);
                }
                Log.e("SafeWebView", sb2.toString());
            }
            webView.stopLoading();
            defaultErrorPage = safeWebView.getDefaultErrorPage();
            if (TextUtils.isEmpty(defaultErrorPage)) {
                webView.loadUrl(defaultErrorPage);
            } else {
                safeWebView.getWebViewLoadCallBack();
            }
        }

        @Override // android.webkit.WebViewClient
        @TargetApi(21)
        public final void onReceivedClientCertRequest(WebView webView, ClientCertRequest clientCertRequest) {
            WebViewClient webViewClient = this.f20909a;
            if (webViewClient != null) {
                webViewClient.onReceivedClientCertRequest(webView, clientCertRequest);
            } else {
                super.onReceivedClientCertRequest(webView, clientCertRequest);
            }
        }

        @Override // android.webkit.WebViewClient
        public final void onReceivedError(WebView webView, int i10, String str, String str2) {
            WebViewClient webViewClient = this.f20909a;
            if (webViewClient != null) {
                webViewClient.onReceivedError(webView, i10, str, str2);
            } else {
                super.onReceivedError(webView, i10, str, str2);
            }
        }

        @Override // android.webkit.WebViewClient
        @TargetApi(23)
        public final void onReceivedError(WebView webView, WebResourceRequest webResourceRequest, WebResourceError webResourceError) {
            WebViewClient webViewClient = this.f20909a;
            if (webViewClient != null) {
                webViewClient.onReceivedError(webView, webResourceRequest, webResourceError);
            } else {
                super.onReceivedError(webView, webResourceRequest, webResourceError);
            }
        }

        @Override // android.webkit.WebViewClient
        public final void onReceivedHttpAuthRequest(WebView webView, HttpAuthHandler httpAuthHandler, String str, String str2) {
            WebViewClient webViewClient = this.f20909a;
            if (webViewClient != null) {
                webViewClient.onReceivedHttpAuthRequest(webView, httpAuthHandler, str, str2);
            } else {
                super.onReceivedHttpAuthRequest(webView, httpAuthHandler, str, str2);
            }
        }

        @Override // android.webkit.WebViewClient
        @TargetApi(23)
        public final void onReceivedHttpError(WebView webView, WebResourceRequest webResourceRequest, WebResourceResponse webResourceResponse) {
            WebViewClient webViewClient = this.f20909a;
            if (webViewClient != null) {
                webViewClient.onReceivedHttpError(webView, webResourceRequest, webResourceResponse);
            } else {
                super.onReceivedHttpError(webView, webResourceRequest, webResourceResponse);
            }
        }

        @Override // android.webkit.WebViewClient
        @TargetApi(12)
        public final void onReceivedLoginRequest(WebView webView, String str, String str2, String str3) {
            WebViewClient webViewClient = this.f20909a;
            if (webViewClient != null) {
                webViewClient.onReceivedLoginRequest(webView, str, str2, str3);
            } else {
                super.onReceivedLoginRequest(webView, str, str2, str3);
            }
        }

        @Override // android.webkit.WebViewClient
        @TargetApi(8)
        public final void onReceivedSslError(WebView webView, SslErrorHandler sslErrorHandler, SslError sslError) {
            WebViewClient webViewClient = this.f20909a;
            if (webViewClient != null) {
                webViewClient.onReceivedSslError(webView, sslErrorHandler, sslError);
            } else {
                super.onReceivedSslError(webView, sslErrorHandler, sslError);
            }
        }

        @Override // android.webkit.WebViewClient
        @SuppressLint({"NewApi"})
        public final boolean onRenderProcessGone(WebView webView, RenderProcessGoneDetail renderProcessGoneDetail) {
            WebViewClient webViewClient = this.f20909a;
            return webViewClient != null ? webViewClient.onRenderProcessGone(webView, renderProcessGoneDetail) : super.onRenderProcessGone(webView, renderProcessGoneDetail);
        }

        @Override // android.webkit.WebViewClient
        @SuppressLint({"NewApi"})
        public final void onSafeBrowsingHit(WebView webView, WebResourceRequest webResourceRequest, int i10, SafeBrowsingResponse safeBrowsingResponse) {
            WebViewClient webViewClient = this.f20909a;
            if (webViewClient != null) {
                webViewClient.onSafeBrowsingHit(webView, webResourceRequest, i10, safeBrowsingResponse);
            } else {
                super.onSafeBrowsingHit(webView, webResourceRequest, i10, safeBrowsingResponse);
            }
        }

        @Override // android.webkit.WebViewClient
        public final void onScaleChanged(WebView webView, float f10, float f11) {
            WebViewClient webViewClient = this.f20909a;
            if (webViewClient != null) {
                webViewClient.onScaleChanged(webView, f10, f11);
            } else {
                super.onScaleChanged(webView, f10, f11);
            }
        }

        @Override // android.webkit.WebViewClient
        public final void onTooManyRedirects(WebView webView, Message message, Message message2) {
            WebViewClient webViewClient = this.f20909a;
            if (webViewClient != null) {
                webViewClient.onTooManyRedirects(webView, message, message2);
            } else {
                super.onTooManyRedirects(webView, message, message2);
            }
        }

        @Override // android.webkit.WebViewClient
        public final void onUnhandledKeyEvent(WebView webView, KeyEvent keyEvent) {
            WebViewClient webViewClient = this.f20909a;
            if (webViewClient != null) {
                webViewClient.onUnhandledKeyEvent(webView, keyEvent);
            } else {
                super.onUnhandledKeyEvent(webView, keyEvent);
            }
        }

        @Override // android.webkit.WebViewClient
        @TargetApi(21)
        public final WebResourceResponse shouldInterceptRequest(WebView webView, WebResourceRequest webResourceRequest) {
            WebViewClient webViewClient = this.f20909a;
            return webViewClient != null ? webViewClient.shouldInterceptRequest(webView, webResourceRequest) : super.shouldInterceptRequest(webView, webResourceRequest);
        }

        @Override // android.webkit.WebViewClient
        @TargetApi(11)
        public final WebResourceResponse shouldInterceptRequest(WebView webView, String str) {
            WebViewClient webViewClient = this.f20909a;
            return webViewClient != null ? webViewClient.shouldInterceptRequest(webView, str) : super.shouldInterceptRequest(webView, str);
        }

        @Override // android.webkit.WebViewClient
        public final boolean shouldOverrideKeyEvent(WebView webView, KeyEvent keyEvent) {
            WebViewClient webViewClient = this.f20909a;
            return webViewClient != null ? webViewClient.shouldOverrideKeyEvent(webView, keyEvent) : super.shouldOverrideKeyEvent(webView, keyEvent);
        }

        @Override // android.webkit.WebViewClient
        @TargetApi(24)
        public final boolean shouldOverrideUrlLoading(WebView webView, WebResourceRequest webResourceRequest) {
            WebViewClient webViewClient = this.f20909a;
            return webViewClient != null ? webViewClient.shouldOverrideUrlLoading(webView, webResourceRequest) : super.shouldOverrideUrlLoading(webView, webResourceRequest);
        }

        @Override // android.webkit.WebViewClient
        public final boolean shouldOverrideUrlLoading(WebView webView, String str) {
            WebViewClient webViewClient = this.f20909a;
            return webViewClient != null ? webViewClient.shouldOverrideUrlLoading(webView, str) : super.shouldOverrideUrlLoading(webView, str);
        }
    }

    public String getDefaultErrorPage() {
        return this.f20905a;
    }

    public b getWebViewLoadCallBack() {
        return null;
    }

    @TargetApi(9)
    @Deprecated
    public String[] getWhitelist() {
        String[] strArr = this.f20906b;
        if (strArr == null) {
            return null;
        }
        return (String[]) Arrays.copyOf(strArr, strArr.length);
    }

    public String[] getWhitelistNotMatchSubDomain() {
        String[] strArr = this.f20907c;
        if (strArr == null) {
            return null;
        }
        return (String[]) Arrays.copyOf(strArr, strArr.length);
    }

    @Deprecated
    public String[] getWhitelistNotMathcSubDomain() {
        String[] strArr = this.f20907c;
        if (strArr == null) {
            return null;
        }
        return (String[]) Arrays.copyOf(strArr, strArr.length);
    }

    @TargetApi(9)
    public String[] getWhitelistWithPath() {
        String[] strArr = this.f20908d;
        if (strArr == null) {
            return null;
        }
        return (String[]) Arrays.copyOf(strArr, strArr.length);
    }

    @Override // android.webkit.WebView
    public final void loadDataWithBaseURL(String str, String str2, String str3, String str4, String str5) {
        if (!URLUtil.isHttpUrl(str)) {
            super.loadDataWithBaseURL(str, str2, str3, str4, str5);
            return;
        }
        Log.e("SafeWebView", "loadDataWithBaseURL: http url , not safe");
        if (TextUtils.isEmpty(this.f20905a)) {
            getWebViewLoadCallBack();
        } else {
            super.loadDataWithBaseURL(this.f20905a, str2, str3, str4, str5);
        }
    }

    @Override // android.webkit.WebView
    public final void loadUrl(String str) {
        if (!URLUtil.isHttpUrl(str)) {
            super.loadUrl(str);
            return;
        }
        Log.e("SafeWebView", "loadUrl: http url , not safe");
        if (TextUtils.isEmpty(this.f20905a)) {
            getWebViewLoadCallBack();
        } else {
            super.loadUrl(this.f20905a);
        }
    }

    @Override // android.webkit.WebView
    public final void loadUrl(String str, Map<String, String> map) {
        if (!URLUtil.isHttpUrl(str)) {
            super.loadUrl(str, map);
            return;
        }
        Log.e("SafeWebView", "loadUrl: http url , not safe");
        if (TextUtils.isEmpty(this.f20905a)) {
            getWebViewLoadCallBack();
        } else {
            super.loadUrl(this.f20905a, map);
        }
    }

    @Override // android.webkit.WebView
    public final void postUrl(String str, byte[] bArr) {
        if (!URLUtil.isHttpUrl(str)) {
            super.postUrl(str, bArr);
            return;
        }
        Log.e("SafeWebView", "postUrl: http url , not safe");
        if (TextUtils.isEmpty(this.f20905a)) {
            getWebViewLoadCallBack();
        } else {
            super.postUrl(this.f20905a, bArr);
        }
    }

    public void setDefaultErrorPage(String str) {
        this.f20905a = str;
    }

    @Override // android.webkit.WebView
    public void setWebViewClient(WebViewClient webViewClient) {
        super.setWebViewClient(new a(webViewClient));
    }

    public void setWebViewLoadCallBack(b bVar) {
    }

    @TargetApi(9)
    @Deprecated
    public void setWhitelist(String[] strArr) {
        this.f20906b = strArr == null ? null : (String[]) Arrays.copyOf(strArr, strArr.length);
    }

    public void setWhitelistNotMatchSubDomain(String[] strArr) {
        this.f20907c = strArr == null ? null : (String[]) Arrays.copyOf(strArr, strArr.length);
    }

    @Deprecated
    public void setWhitelistNotMathcSubDomain(String[] strArr) {
        this.f20907c = strArr == null ? null : (String[]) Arrays.copyOf(strArr, strArr.length);
    }

    @TargetApi(9)
    public void setWhitelistWithPath(String[] strArr) {
        this.f20908d = strArr == null ? null : (String[]) Arrays.copyOf(strArr, strArr.length);
    }
}
