package com.huawei.hms.ads.jsb;

import a0.f;
import a0.g;
import android.content.Context;
import android.text.TextUtils;
import android.webkit.JavascriptInterface;
import android.webkit.ValueCallback;
import android.webkit.WebView;
import com.huawei.hms.ads.jsb.annotations.OuterVisible;
import com.huawei.hms.ads.jsb.constant.Constant;
import com.huawei.hms.ads.jsb.inner.impl.JsBridgeImpl;
import com.huawei.hms.ads.jsbridge.b;
import com.huawei.openalliance.ad.ipc.CallResult;
import com.huawei.openalliance.ad.ipc.RemoteCallResultCallback;
import java.lang.ref.WeakReference;
import java.util.Locale;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
public class PPSJsBridge extends com.huawei.hms.ads.jsbridge.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static JsbConfig f12873a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private WeakReference<WebView> f12874b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private IWebView f12875c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private boolean f12876d;

    @OuterVisible
    public PPSJsBridge(WebView webView) {
        if (webView == null) {
            b.b("webView object is null, cannot register it.");
            return;
        }
        b(webView);
        a();
        webView.addJavascriptInterface(this, "_HwJSBridge");
    }

    @OuterVisible
    public PPSJsBridge(IWebView iWebView) {
        if (iWebView == null) {
            b.b("webView object is null, cannot register it.");
        } else {
            b(iWebView);
            a();
        }
    }

    private void a() {
        JsBridgeImpl.initConfig(b(), f12873a);
    }

    private void a(final String str) {
        com.huawei.hms.ads.jsbridge.a.a(new Runnable() { // from class: com.huawei.hms.ads.jsb.PPSJsBridge.2
            @Override // java.lang.Runnable
            public void run() {
                if (!PPSJsBridge.this.f12876d) {
                    if (PPSJsBridge.this.f12874b == null || PPSJsBridge.this.f12874b.get() == null) {
                        b.b("please register a webView object to jsb.");
                        return;
                    } else {
                        ((WebView) PPSJsBridge.this.f12874b.get()).evaluateJavascript(str, new ValueCallback<String>() { // from class: com.huawei.hms.ads.jsb.PPSJsBridge.2.2
                            @Override // android.webkit.ValueCallback
                            /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
                            public void onReceiveValue(String str2) {
                            }
                        });
                        return;
                    }
                }
                if (PPSJsBridge.this.f12875c == null) {
                    b.b("please register a webView object to jsb.");
                    return;
                }
                IWebView unused = PPSJsBridge.this.f12875c;
                String str2 = str;
                new ValueCallback<String>() { // from class: com.huawei.hms.ads.jsb.PPSJsBridge.2.1
                    @Override // android.webkit.ValueCallback
                    /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
                    public void onReceiveValue(String str3) {
                    }
                };
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void a(String str, String str2, boolean z10, boolean z11, String str3) {
        String string;
        if (TextUtils.isEmpty(str)) {
            return;
        }
        if (z11) {
            Locale locale = Locale.ENGLISH;
            string = a0.a.c(g.f("if(", str, "){", str, "("), str2, ")};");
            if (z10) {
                string = a9.b.c(string, "delete window.", str);
            }
        } else {
            if (str3 == null) {
                str3 = "";
            }
            StringBuilder sbF = g.f("var iframeEles=document.querySelectorAll('iframe');if(iframeEles && iframeEles.length>0){for (let index = 0; index < iframeEles.length; index++) {var iframe = iframeEles[index];if (iframe &&iframe.contentWindow) {iframe.contentWindow.postMessage({ppsMsgType:1,data:", str2, ",cb:'", str, "',complete:");
            sbF.append(z10);
            sbF.append(",uuid:'");
            sbF.append(str3);
            sbF.append("'},'*');}}};var myEvent = new CustomEvent(\"tmp\", {detail:{ppsMsgType:1,data:");
            f.d(sbF, str2, ",cb:'", str, "',complete:");
            sbF.append(z10);
            sbF.append(",uuid:'");
            sbF.append(str3);
            sbF.append("'}});window.dispatchEvent(myEvent);");
            string = sbF.toString();
        }
        a(string);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public Context b() {
        if (this.f12876d) {
            IWebView iWebView = this.f12875c;
            if (iWebView != null) {
                Context context = iWebView.getContext();
                if (context == null) {
                    b.b("custom webView context is null.");
                }
                return context;
            }
        } else {
            WeakReference<WebView> weakReference = this.f12874b;
            if (weakReference != null && weakReference.get() != null) {
                return this.f12874b.get().getContext();
            }
        }
        b.b("the webview context is null.");
        return null;
    }

    private void b(WebView webView) {
        this.f12874b = new WeakReference<>(webView);
    }

    private void b(IWebView iWebView) {
        this.f12876d = true;
        this.f12875c = iWebView;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public String c() {
        if (this.f12876d) {
            IWebView iWebView = this.f12875c;
            if (iWebView != null) {
                return a(iWebView);
            }
            return null;
        }
        WeakReference<WebView> weakReference = this.f12874b;
        if (weakReference == null || weakReference.get() == null) {
            return null;
        }
        return a(this.f12874b.get());
    }

    @OuterVisible
    public static void init(JsbConfig jsbConfig) {
        f12873a = jsbConfig;
    }

    @OuterVisible
    public void destroy() {
        WeakReference<WebView> weakReference = this.f12874b;
        if (weakReference != null) {
            weakReference.clear();
        }
        IWebView iWebView = this.f12875c;
        if (iWebView != null) {
            iWebView.removeJavascriptInterface("_HwJSBridge");
            this.f12875c = null;
        }
    }

    @JavascriptInterface
    public String invoke(String str, String str2) {
        WeakReference<WebView> weakReference = this.f12874b;
        if (weakReference != null && weakReference.get() != null) {
            return JsBridgeImpl.invoke(this.f12874b.get().getContext(), str, str2);
        }
        b.b("this webView is destroyed");
        return null;
    }

    @JavascriptInterface
    public void invokeAsync(final String str, final String str2, final String str3) {
        final JSONObject jSONObject = new JSONObject();
        com.huawei.hms.ads.jsbridge.a.a(new Runnable() { // from class: com.huawei.hms.ads.jsb.PPSJsBridge.1
            @Override // java.lang.Runnable
            public void run() throws IllegalAccessException, InstantiationException {
                String string = str2;
                final boolean zOptBoolean = true;
                final String strOptString = null;
                try {
                    JSONObject jSONObject2 = new JSONObject(str2);
                    zOptBoolean = jSONObject2.optBoolean(Constant.MAP_KEY_TOP, true);
                    strOptString = jSONObject2.optString(Constant.MAP_KEY_UUID);
                    jSONObject2.put("url", PPSJsBridge.this.c());
                    string = jSONObject2.toString();
                } catch (Throwable unused) {
                    b.b("jsb response data error.");
                }
                Context contextB = PPSJsBridge.this.b();
                if (contextB == null) {
                    b.b("invoke method param context is null.");
                }
                JsBridgeImpl.invoke(contextB, str, string, new RemoteCallResultCallback<String>() { // from class: com.huawei.hms.ads.jsb.PPSJsBridge.1.1
                    @Override // com.huawei.openalliance.ad.ipc.RemoteCallResultCallback
                    public void onRemoteCallResult(String str4, CallResult<String> callResult) {
                        try {
                            JSONObject jSONObject3 = new JSONObject(callResult.getData());
                            boolean zOptBoolean2 = jSONObject3.optBoolean("complete", true);
                            jSONObject.put(Constant.CALLBACK_KEY_CODE, callResult.getCode());
                            jSONObject.put("data", jSONObject3);
                            jSONObject.put(Constant.CALLBACK_KEY_MSG, callResult.getMsg());
                            AnonymousClass1 anonymousClass1 = AnonymousClass1.this;
                            PPSJsBridge.this.a(str3, jSONObject.toString(), zOptBoolean2, zOptBoolean, strOptString);
                        } catch (Throwable unused2) {
                            b.b("jsb response data error.");
                        }
                    }
                }, String.class);
            }
        });
    }
}
