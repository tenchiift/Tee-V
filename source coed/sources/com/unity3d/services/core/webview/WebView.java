package com.unity3d.services.core.webview;

import ag.w;
import android.content.Context;
import android.graphics.drawable.ColorDrawable;
import android.view.View;
import android.webkit.ValueCallback;
import android.webkit.WebSettings;
import androidx.appcompat.widget.z;
import androidx.core.view.insets.a;
import c5.b0;
import c5.e0;
import cc.e;
import cc.f;
import cc.g;
import cc.k;
import com.applovin.impl.mediation.y;
import com.unity3d.services.core.configuration.Experiments;
import com.unity3d.services.core.configuration.IExperiments;
import com.unity3d.services.core.di.IServiceComponent;
import com.unity3d.services.core.di.IServiceProvider;
import com.unity3d.services.core.log.DeviceLog;
import com.unity3d.services.core.misc.Utilities;
import com.unity3d.services.core.misc.ViewUtilities;
import com.unity3d.services.core.request.metrics.SDKMetricsSender;
import com.unity3d.services.core.webview.bridge.IInvocationCallbackInvoker;
import com.unity3d.services.core.webview.bridge.IWebViewBridge;
import com.unity3d.services.core.webview.bridge.SharedInstances;
import com.unity3d.services.core.webview.bridge.WebViewBridgeInterface;
import java.util.Collections;
import java.util.WeakHashMap;
import l0.b;
import t0.i0;
import t0.p0;
import t0.x0;
import xc.h;

/* JADX INFO: loaded from: classes3.dex */
public class WebView extends android.webkit.WebView implements IServiceComponent {
    private final e sdkMetricsSender$delegate;
    private final WebViewBridgeInterface webViewBridgeInterface;

    public WebView(Context context) {
        this(context, false, null, null, null, 30, null);
    }

    public WebView(Context context, boolean z10) {
        this(context, z10, null, null, null, 28, null);
    }

    public WebView(Context context, boolean z10, IWebViewBridge iWebViewBridge) {
        this(context, z10, iWebViewBridge, null, null, 24, null);
    }

    public WebView(Context context, boolean z10, IWebViewBridge iWebViewBridge, IInvocationCallbackInvoker iInvocationCallbackInvoker) {
        this(context, z10, iWebViewBridge, iInvocationCallbackInvoker, null, 16, null);
    }

    public WebView(Context context, boolean z10, IWebViewBridge iWebViewBridge, IInvocationCallbackInvoker iInvocationCallbackInvoker, IExperiments iExperiments) {
        super(context);
        this.sdkMetricsSender$delegate = f.h(g.f5586a, new WebView$special$$inlined$inject$default$1(this, ""));
        WebViewBridgeInterface webViewBridgeInterface = new WebViewBridgeInterface(iWebViewBridge, iInvocationCallbackInvoker);
        this.webViewBridgeInterface = webViewBridgeInterface;
        WebSettings settings = getSettings();
        settings.setAllowFileAccessFromFileURLs(true);
        settings.setAllowUniversalAccessFromFileURLs(true);
        settings.setAllowFileAccess(true);
        settings.setBlockNetworkImage(false);
        settings.setBlockNetworkLoads(false);
        settings.setBuiltInZoomControls(false);
        settings.setCacheMode(2);
        settings.setDatabaseEnabled(false);
        settings.setDisplayZoomControls(false);
        settings.setDomStorageEnabled(false);
        settings.setEnableSmoothTransition(false);
        settings.setGeolocationEnabled(false);
        settings.setJavaScriptCanOpenWindowsAutomatically(false);
        settings.setJavaScriptEnabled(true);
        settings.setLightTouchEnabled(false);
        settings.setLoadWithOverviewMode(false);
        settings.setLoadsImagesAutomatically(true);
        settings.setMediaPlaybackRequiresUserGesture(false);
        settings.setMixedContentMode(1);
        settings.setNeedInitialFocus(true);
        settings.setPluginState(WebSettings.PluginState.OFF);
        settings.setRenderPriority(WebSettings.RenderPriority.NORMAL);
        settings.setSaveFormData(false);
        settings.setSavePassword(false);
        settings.setSupportMultipleWindows(false);
        settings.setSupportZoom(false);
        settings.setUseWideViewPort(true);
        settings.setMediaPlaybackRequiresUserGesture(!z10);
        setHorizontalScrollBarEnabled(false);
        setVerticalScrollBarEnabled(false);
        setInitialScale(0);
        setBackgroundColor(0);
        ViewUtilities.setBackground(this, new ColorDrawable(0));
        setBackgroundResource(0);
        boolean zIsWebMessageEnabled = iExperiments.isWebMessageEnabled();
        if (zIsWebMessageEnabled) {
            getSdkMetricsSender().sendMetric(WebViewMetricKt.webMessageListenerEnabledMetric());
        } else {
            getSdkMetricsSender().sendMetric(WebViewMetricKt.webMessageListenerDisabledMetric());
        }
        boolean zH = w.h("WEB_MESSAGE_LISTENER");
        if (zH) {
            getSdkMetricsSender().sendMetric(WebViewMetricKt.webMessageListenerSupportedMetric());
        } else {
            getSdkMetricsSender().sendMetric(WebViewMetricKt.webMessageListenerUnsupportedMetric());
        }
        if (zIsWebMessageEnabled && zH) {
            i2.g.a(this, "handleInvocation", Collections.singleton("*"), new b0(webViewBridgeInterface));
            i2.g.a(this, "handleCallback", Collections.singleton("*"), new a(webViewBridgeInterface));
        } else {
            addJavascriptInterface(webViewBridgeInterface, "webviewbridge");
        }
        applySafeAreaInsets();
    }

    public /* synthetic */ WebView(Context context, boolean z10, IWebViewBridge iWebViewBridge, IInvocationCallbackInvoker iInvocationCallbackInvoker, IExperiments iExperiments, int i10, kotlin.jvm.internal.g gVar) {
        this(context, (i10 & 2) != 0 ? false : z10, (i10 & 4) != 0 ? SharedInstances.INSTANCE.getWebViewBridge() : iWebViewBridge, (i10 & 8) != 0 ? SharedInstances.INSTANCE.getWebViewAppInvocationCallbackInvoker() : iInvocationCallbackInvoker, (i10 & 16) != 0 ? new Experiments() : iExperiments);
    }

    private final void applySafeAreaInsets() {
        e0 e0Var = new e0(this, 3);
        WeakHashMap<View, p0> weakHashMap = i0.f33904a;
        i0.d.l(this, e0Var);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final x0 applySafeAreaInsets$lambda$3(WebView webView, View view, x0 x0Var) {
        Object aVar;
        b bVarF = x0Var.f33986a.f(519);
        b bVarF2 = x0Var.f33986a.f(128);
        try {
            aVar = Float.valueOf(webView.getContext().getResources().getDisplayMetrics().density);
        } catch (Throwable th2) {
            aVar = new k.a(th2);
        }
        Object objValueOf = Float.valueOf(1.0f);
        if (aVar instanceof k.a) {
            aVar = objValueOf;
        }
        float fFloatValue = ((Number) aVar).floatValue();
        int iApplySafeAreaInsets$lambda$3$toPx = applySafeAreaInsets$lambda$3$toPx(Math.max(bVarF.f27036a, bVarF2.f27036a), fFloatValue);
        int iApplySafeAreaInsets$lambda$3$toPx2 = applySafeAreaInsets$lambda$3$toPx(Math.max(bVarF.f27037b, bVarF2.f27037b), fFloatValue);
        int iApplySafeAreaInsets$lambda$3$toPx3 = applySafeAreaInsets$lambda$3$toPx(Math.max(bVarF.f27038c, bVarF2.f27038c), fFloatValue);
        int iApplySafeAreaInsets$lambda$3$toPx4 = applySafeAreaInsets$lambda$3$toPx(Math.max(bVarF.f27039d, bVarF2.f27039d), fFloatValue);
        StringBuilder sbF = z.f("\n                (function() {\n                    const root = document.documentElement;\n                    root.style.setProperty('--safe-area-inset-left', '", iApplySafeAreaInsets$lambda$3$toPx, "px');\n                    root.style.setProperty('--safe-area-inset-right', '", iApplySafeAreaInsets$lambda$3$toPx3, "px');\n                    root.style.setProperty('--safe-area-inset-top', '");
        sbF.append(iApplySafeAreaInsets$lambda$3$toPx2);
        sbF.append("px');\n                    root.style.setProperty('--safe-area-inset-bottom', '");
        sbF.append(iApplySafeAreaInsets$lambda$3$toPx4);
        sbF.append("px');\n                })();\n            ");
        webView.evaluateJavascript(h.i(sbF.toString()), null);
        return x0Var;
    }

    private static final int applySafeAreaInsets$lambda$3$toPx(int i10, float f10) {
        return (int) (i10 / f10);
    }

    private final SDKMetricsSender getSdkMetricsSender() {
        return (SDKMetricsSender) this.sdkMetricsSender$delegate.getValue();
    }

    @Override // android.webkit.WebView
    public void evaluateJavascript(String str, ValueCallback<String> valueCallback) {
        Utilities.runOnUiThread(new y(this, str, valueCallback, 4));
    }

    @Override // com.unity3d.services.core.di.IServiceComponent
    public IServiceProvider getServiceProvider() {
        return IServiceComponent.DefaultImpls.getServiceProvider(this);
    }

    @Override // android.webkit.WebView
    public void loadUrl(String str) {
        DeviceLog.debug("Loading url: " + str);
        super.loadUrl(str);
    }
}
