package com.unity3d.ads.adplayer;

import ah.o2;
import android.content.Context;
import android.view.InputEvent;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewParent;
import android.webkit.JavascriptInterface;
import android.webkit.WebView;
import androidx.appcompat.widget.z;
import cc.k;
import cc.l;
import cc.r;
import cd.f;
import cd.g0;
import cd.h0;
import cd.r0;
import cd.s0;
import cd.t0;
import com.unity3d.ads.adplayer.model.ErrorReason;
import com.unity3d.ads.adplayer.model.WebViewBridgeInterface;
import com.unity3d.ads.adplayer.model.WebViewClientError;
import com.unity3d.ads.core.data.model.AdObject;
import com.unity3d.ads.core.domain.SendWebViewClientErrorDiagnostics;
import ic.c;
import ic.e;
import ic.i;
import id.d;
import java.util.Collections;
import java.util.List;
import java.util.WeakHashMap;
import java.util.concurrent.CancellationException;
import kotlin.jvm.internal.g;
import l0.b;
import pc.p;
import t0.i0;
import t0.p0;
import t0.x0;
import xc.h;
import zc.b0;
import zc.c0;
import zc.d0;
import zc.j0;
import zc.t1;
import zc.y;

/* JADX INFO: loaded from: classes3.dex */
public final class AndroidWebViewContainer implements WebViewContainer {
    private static final String JS_CLOSING_PARENTHESES = ")";
    private static final String JS_INSTRUCTION = "javascript:window.nativebridge.";
    private static final String JS_OPENING_PARENTHESES = "(";
    private static final String JS_SEMICOLON = ";";
    private final g0<InputEvent> _lastInputEvent;
    private final AdObject adObject;
    private final Context context;
    private final r0<InputEvent> lastInputEvent;
    private final c0 scope;
    private final SendWebViewClientErrorDiagnostics sendWebViewClientErrorDiagnostics;
    private final WebView webView;
    private final AndroidWebViewClient webViewClient;
    public static final Companion Companion = new Companion(null);
    private static final StringBuilder SHARED_STRING_BUILDER = new StringBuilder(4096);
    private static final id.a SHARED_STRING_MUTEX = new d();

    /* JADX INFO: renamed from: com.unity3d.ads.adplayer.AndroidWebViewContainer$2, reason: invalid class name */
    @e(c = "com.unity3d.ads.adplayer.AndroidWebViewContainer$2", f = "AndroidWebViewContainer.kt", l = {58}, m = "invokeSuspend")
    public static final class AnonymousClass2 extends i implements p<Boolean, gc.d<? super r>, Object> {
        int label;

        public AnonymousClass2(gc.d<? super AnonymousClass2> dVar) {
            super(2, dVar);
        }

        @Override // ic.a
        public final gc.d<r> create(Object obj, gc.d<?> dVar) {
            return AndroidWebViewContainer.this.new AnonymousClass2(dVar);
        }

        @Override // pc.p
        public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2) {
            return invoke(((Boolean) obj).booleanValue(), (gc.d<? super r>) obj2);
        }

        public final Object invoke(boolean z10, gc.d<? super r> dVar) {
            return ((AnonymousClass2) create(Boolean.valueOf(z10), dVar)).invokeSuspend(r.f5602a);
        }

        @Override // ic.a
        public final Object invokeSuspend(Object obj) {
            int i10 = this.label;
            if (i10 == 0) {
                l.a(obj);
                AndroidWebViewContainer androidWebViewContainer = AndroidWebViewContainer.this;
                this.label = 1;
                Object objOnRenderProcessGone = androidWebViewContainer.onRenderProcessGone(this);
                hc.a aVar = hc.a.f23978a;
                if (objOnRenderProcessGone == aVar) {
                    return aVar;
                }
            } else {
                if (i10 != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                l.a(obj);
            }
            return r.f5602a;
        }
    }

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(g gVar) {
            this();
        }

        public static /* synthetic */ void getSHARED_STRING_BUILDER$annotations() {
        }

        public final StringBuilder getSHARED_STRING_BUILDER() {
            return AndroidWebViewContainer.SHARED_STRING_BUILDER;
        }

        public final id.a getSHARED_STRING_MUTEX() {
            return AndroidWebViewContainer.SHARED_STRING_MUTEX;
        }
    }

    /* JADX INFO: renamed from: com.unity3d.ads.adplayer.AndroidWebViewContainer$addJavascriptInterface$1, reason: invalid class name */
    @e(c = "com.unity3d.ads.adplayer.AndroidWebViewContainer", f = "AndroidWebViewContainer.kt", l = {150}, m = "addJavascriptInterface")
    public static final class AnonymousClass1 extends c {
        int label;
        /* synthetic */ Object result;

        public AnonymousClass1(gc.d<? super AnonymousClass1> dVar) {
            super(dVar);
        }

        @Override // ic.a
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return AndroidWebViewContainer.this.addJavascriptInterface(null, null, this);
        }
    }

    /* JADX INFO: renamed from: com.unity3d.ads.adplayer.AndroidWebViewContainer$addJavascriptInterface$2, reason: invalid class name and case insensitive filesystem */
    @e(c = "com.unity3d.ads.adplayer.AndroidWebViewContainer$addJavascriptInterface$2", f = "AndroidWebViewContainer.kt", l = {}, m = "invokeSuspend")
    public static final class C04172 extends i implements p<c0, gc.d<? super r>, Object> {
        final /* synthetic */ String $name;
        final /* synthetic */ WebViewBridge $webViewBridgeInterface;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public C04172(String str, WebViewBridge webViewBridge, gc.d<? super C04172> dVar) {
            super(2, dVar);
            this.$name = str;
            this.$webViewBridgeInterface = webViewBridge;
        }

        @Override // ic.a
        public final gc.d<r> create(Object obj, gc.d<?> dVar) {
            return AndroidWebViewContainer.this.new C04172(this.$name, this.$webViewBridgeInterface, dVar);
        }

        @Override // pc.p
        public final Object invoke(c0 c0Var, gc.d<? super r> dVar) {
            return ((C04172) create(c0Var, dVar)).invokeSuspend(r.f5602a);
        }

        @Override // ic.a
        public final Object invokeSuspend(Object obj) {
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            l.a(obj);
            final WebViewBridge webViewBridge = this.$webViewBridgeInterface;
            AndroidWebViewContainer.this.getWebView().addJavascriptInterface(new WebViewBridgeInterface() { // from class: com.unity3d.ads.adplayer.AndroidWebViewContainer$addJavascriptInterface$2$wrapper$1
                @Override // com.unity3d.ads.adplayer.model.WebViewBridgeInterface
                @JavascriptInterface
                public void handleCallback(String str, String str2, String str3) {
                    webViewBridge.handleCallback(str, str2, str3);
                }

                @Override // com.unity3d.ads.adplayer.model.WebViewBridgeInterface
                @JavascriptInterface
                public void handleInvocation(String str) {
                    webViewBridge.handleInvocation(str);
                }
            }, this.$name);
            return r.f5602a;
        }
    }

    /* JADX INFO: renamed from: com.unity3d.ads.adplayer.AndroidWebViewContainer$destroy$1, reason: invalid class name and case insensitive filesystem */
    @e(c = "com.unity3d.ads.adplayer.AndroidWebViewContainer", f = "AndroidWebViewContainer.kt", l = {168}, m = "destroy")
    public static final class C04181 extends c {
        Object L$0;
        int label;
        /* synthetic */ Object result;

        public C04181(gc.d<? super C04181> dVar) {
            super(dVar);
        }

        @Override // ic.a
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return AndroidWebViewContainer.this.destroy(this);
        }
    }

    /* JADX INFO: renamed from: com.unity3d.ads.adplayer.AndroidWebViewContainer$destroy$2, reason: invalid class name and case insensitive filesystem */
    @e(c = "com.unity3d.ads.adplayer.AndroidWebViewContainer$destroy$2", f = "AndroidWebViewContainer.kt", l = {}, m = "invokeSuspend")
    public static final class C04192 extends i implements p<c0, gc.d<? super r>, Object> {
        int label;

        public C04192(gc.d<? super C04192> dVar) {
            super(2, dVar);
        }

        @Override // ic.a
        public final gc.d<r> create(Object obj, gc.d<?> dVar) {
            return AndroidWebViewContainer.this.new C04192(dVar);
        }

        @Override // pc.p
        public final Object invoke(c0 c0Var, gc.d<? super r> dVar) {
            return ((C04192) create(c0Var, dVar)).invokeSuspend(r.f5602a);
        }

        @Override // ic.a
        public final Object invokeSuspend(Object obj) {
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            l.a(obj);
            ViewParent parent = AndroidWebViewContainer.this.getWebView().getParent();
            ViewGroup viewGroup = parent instanceof ViewGroup ? (ViewGroup) parent : null;
            if (viewGroup != null) {
                viewGroup.removeView(AndroidWebViewContainer.this.getWebView());
            }
            AndroidWebViewContainer.this.getWebView().destroy();
            return r.f5602a;
        }
    }

    /* JADX INFO: renamed from: com.unity3d.ads.adplayer.AndroidWebViewContainer$evaluateJavascript$1, reason: invalid class name and case insensitive filesystem */
    @e(c = "com.unity3d.ads.adplayer.AndroidWebViewContainer", f = "AndroidWebViewContainer.kt", l = {213, 142}, m = "evaluateJavascript")
    public static final class C04201 extends c {
        Object L$0;
        Object L$1;
        Object L$2;
        Object L$3;
        int label;
        /* synthetic */ Object result;

        public C04201(gc.d<? super C04201> dVar) {
            super(dVar);
        }

        @Override // ic.a
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return AndroidWebViewContainer.this.evaluateJavascript(null, null, this);
        }
    }

    /* JADX INFO: renamed from: com.unity3d.ads.adplayer.AndroidWebViewContainer$evaluateJavascript$2, reason: invalid class name and case insensitive filesystem */
    @e(c = "com.unity3d.ads.adplayer.AndroidWebViewContainer$evaluateJavascript$2", f = "AndroidWebViewContainer.kt", l = {}, m = "invokeSuspend")
    public static final class C04212 extends i implements p<c0, gc.d<? super r>, Object> {
        final /* synthetic */ String $selectedString;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public C04212(String str, gc.d<? super C04212> dVar) {
            super(2, dVar);
            this.$selectedString = str;
        }

        @Override // ic.a
        public final gc.d<r> create(Object obj, gc.d<?> dVar) {
            return AndroidWebViewContainer.this.new C04212(this.$selectedString, dVar);
        }

        @Override // pc.p
        public final Object invoke(c0 c0Var, gc.d<? super r> dVar) {
            return ((C04212) create(c0Var, dVar)).invokeSuspend(r.f5602a);
        }

        @Override // ic.a
        public final Object invokeSuspend(Object obj) {
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            l.a(obj);
            AndroidWebViewContainer.this.getWebView().evaluateJavascript(this.$selectedString, null);
            return r.f5602a;
        }
    }

    /* JADX INFO: renamed from: com.unity3d.ads.adplayer.AndroidWebViewContainer$loadUrl$1, reason: invalid class name and case insensitive filesystem */
    @e(c = "com.unity3d.ads.adplayer.AndroidWebViewContainer", f = "AndroidWebViewContainer.kt", l = {91, 95, 97}, m = "loadUrl")
    public static final class C04221 extends c {
        Object L$0;
        Object L$1;
        int label;
        /* synthetic */ Object result;

        public C04221(gc.d<? super C04221> dVar) {
            super(dVar);
        }

        @Override // ic.a
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return AndroidWebViewContainer.this.loadUrl(null, this);
        }
    }

    /* JADX INFO: renamed from: com.unity3d.ads.adplayer.AndroidWebViewContainer$loadUrl$2, reason: invalid class name and case insensitive filesystem */
    @e(c = "com.unity3d.ads.adplayer.AndroidWebViewContainer$loadUrl$2", f = "AndroidWebViewContainer.kt", l = {}, m = "invokeSuspend")
    public static final class C04232 extends i implements p<c0, gc.d<? super r>, Object> {
        final /* synthetic */ String $url;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public C04232(String str, gc.d<? super C04232> dVar) {
            super(2, dVar);
            this.$url = str;
        }

        @Override // ic.a
        public final gc.d<r> create(Object obj, gc.d<?> dVar) {
            return AndroidWebViewContainer.this.new C04232(this.$url, dVar);
        }

        @Override // pc.p
        public final Object invoke(c0 c0Var, gc.d<? super r> dVar) {
            return ((C04232) create(c0Var, dVar)).invokeSuspend(r.f5602a);
        }

        @Override // ic.a
        public final Object invokeSuspend(Object obj) {
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            l.a(obj);
            AndroidWebViewContainer.this.getWebView().loadUrl(this.$url);
            return r.f5602a;
        }
    }

    /* JADX INFO: renamed from: com.unity3d.ads.adplayer.AndroidWebViewContainer$onRenderProcessGone$1, reason: invalid class name and case insensitive filesystem */
    @e(c = "com.unity3d.ads.adplayer.AndroidWebViewContainer", f = "AndroidWebViewContainer.kt", l = {78}, m = "onRenderProcessGone")
    public static final class C04241 extends c {
        Object L$0;
        int label;
        /* synthetic */ Object result;

        public C04241(gc.d<? super C04241> dVar) {
            super(dVar);
        }

        @Override // ic.a
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return AndroidWebViewContainer.this.onRenderProcessGone(this);
        }
    }

    public AndroidWebViewContainer(WebView webView, AndroidWebViewClient androidWebViewClient, SendWebViewClientErrorDiagnostics sendWebViewClientErrorDiagnostics, y yVar, y yVar2, c0 c0Var, Context context, AdObject adObject) {
        this.webView = webView;
        this.webViewClient = androidWebViewClient;
        this.sendWebViewClientErrorDiagnostics = sendWebViewClientErrorDiagnostics;
        this.context = context;
        this.adObject = adObject;
        ed.e eVarF = d0.f(d0.f(c0Var, yVar), new b0("AndroidWebViewContainer"));
        this.scope = eVarF;
        s0 s0VarA = t0.a(null);
        this._lastInputEvent = s0VarA;
        this.lastInputEvent = new h0(s0VarA);
        final r0<Boolean> r0VarIsRenderProcessGone = androidWebViewClient.isRenderProcessGone();
        f.o(new cd.b0(new cd.d<Boolean>() { // from class: com.unity3d.ads.adplayer.AndroidWebViewContainer$special$$inlined$filter$1

            /* JADX INFO: renamed from: com.unity3d.ads.adplayer.AndroidWebViewContainer$special$$inlined$filter$1$2, reason: invalid class name */
            public static final class AnonymousClass2<T> implements cd.e {
                final /* synthetic */ cd.e $this_unsafeFlow;

                /* JADX INFO: renamed from: com.unity3d.ads.adplayer.AndroidWebViewContainer$special$$inlined$filter$1$2$1, reason: invalid class name */
                @e(c = "com.unity3d.ads.adplayer.AndroidWebViewContainer$special$$inlined$filter$1$2", f = "AndroidWebViewContainer.kt", l = {223}, m = "emit")
                public static final class AnonymousClass1 extends c {
                    Object L$0;
                    Object L$1;
                    int label;
                    /* synthetic */ Object result;

                    public AnonymousClass1(gc.d dVar) {
                        super(dVar);
                    }

                    @Override // ic.a
                    public final Object invokeSuspend(Object obj) {
                        this.result = obj;
                        this.label |= Integer.MIN_VALUE;
                        return AnonymousClass2.this.emit(null, this);
                    }
                }

                public AnonymousClass2(cd.e eVar) {
                    this.$this_unsafeFlow = eVar;
                }

                /* JADX WARN: Code duplicated, block: B:7:0x0013  */
                @Override // cd.e
                public final Object emit(Object obj, gc.d dVar) {
                    AnonymousClass1 anonymousClass1;
                    if (dVar instanceof AnonymousClass1) {
                        anonymousClass1 = (AnonymousClass1) dVar;
                        int i10 = anonymousClass1.label;
                        if ((i10 & Integer.MIN_VALUE) != 0) {
                            anonymousClass1.label = i10 - Integer.MIN_VALUE;
                        } else {
                            anonymousClass1 = new AnonymousClass1(dVar);
                        }
                    } else {
                        anonymousClass1 = new AnonymousClass1(dVar);
                    }
                    Object obj2 = anonymousClass1.result;
                    int i11 = anonymousClass1.label;
                    if (i11 == 0) {
                        l.a(obj2);
                        cd.e eVar = this.$this_unsafeFlow;
                        if (((Boolean) obj).booleanValue()) {
                            anonymousClass1.label = 1;
                            Object objEmit = eVar.emit(obj, anonymousClass1);
                            hc.a aVar = hc.a.f23978a;
                            if (objEmit == aVar) {
                                return aVar;
                            }
                        }
                    } else {
                        if (i11 != 1) {
                            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                        }
                        l.a(obj2);
                    }
                    return r.f5602a;
                }
            }

            @Override // cd.d
            public Object collect(cd.e eVar, gc.d dVar) {
                Object objCollect = r0VarIsRenderProcessGone.collect(new AnonymousClass2(eVar), dVar);
                return objCollect == hc.a.f23978a ? objCollect : r.f5602a;
            }
        }, new AnonymousClass2(null)), d0.f(eVarF, yVar2));
        webView.setOnTouchListener(new a(this, 0));
        applySafeAreaInsets();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean _init_$lambda$1(AndroidWebViewContainer androidWebViewContainer, View view, MotionEvent motionEvent) {
        int actionMasked = motionEvent.getActionMasked();
        if (actionMasked != 0 && actionMasked != 1 && actionMasked != 5 && actionMasked != 6) {
            return false;
        }
        androidWebViewContainer._lastInputEvent.setValue(motionEvent);
        return false;
    }

    private final void applySafeAreaInsets() {
        WebView webView = this.webView;
        o2 o2Var = new o2(this, 4);
        WeakHashMap<View, p0> weakHashMap = i0.f33904a;
        i0.d.l(webView, o2Var);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final x0 applySafeAreaInsets$lambda$6(AndroidWebViewContainer androidWebViewContainer, View view, x0 x0Var) {
        Object aVar;
        b bVarF = x0Var.f33986a.f(519);
        b bVarF2 = x0Var.f33986a.f(128);
        try {
            aVar = Float.valueOf(androidWebViewContainer.context.getResources().getDisplayMetrics().density);
        } catch (Throwable th2) {
            aVar = new k.a(th2);
        }
        Object objValueOf = Float.valueOf(1.0f);
        if (aVar instanceof k.a) {
            aVar = objValueOf;
        }
        float fFloatValue = ((Number) aVar).floatValue();
        int iApplySafeAreaInsets$lambda$6$toPx = applySafeAreaInsets$lambda$6$toPx(Math.max(bVarF.f27036a, bVarF2.f27036a), fFloatValue);
        int iApplySafeAreaInsets$lambda$6$toPx2 = applySafeAreaInsets$lambda$6$toPx(Math.max(bVarF.f27037b, bVarF2.f27037b), fFloatValue);
        int iApplySafeAreaInsets$lambda$6$toPx3 = applySafeAreaInsets$lambda$6$toPx(Math.max(bVarF.f27038c, bVarF2.f27038c), fFloatValue);
        int iApplySafeAreaInsets$lambda$6$toPx4 = applySafeAreaInsets$lambda$6$toPx(Math.max(bVarF.f27039d, bVarF2.f27039d), fFloatValue);
        StringBuilder sbF = z.f("\n                (function() {\n                    const root = document.documentElement;\n                    root.style.setProperty('--safe-area-inset-left', '", iApplySafeAreaInsets$lambda$6$toPx, "px');\n                    root.style.setProperty('--safe-area-inset-right', '", iApplySafeAreaInsets$lambda$6$toPx3, "px');\n                    root.style.setProperty('--safe-area-inset-top', '");
        sbF.append(iApplySafeAreaInsets$lambda$6$toPx2);
        sbF.append("px');\n                    root.style.setProperty('--safe-area-inset-bottom', '");
        sbF.append(iApplySafeAreaInsets$lambda$6$toPx4);
        sbF.append("px');\n                })();\n            ");
        zc.f.b(androidWebViewContainer.scope, null, new AndroidWebViewContainer$applySafeAreaInsets$1$1(androidWebViewContainer, h.i(sbF.toString()), null), 3);
        return x0Var;
    }

    private static final int applySafeAreaInsets$lambda$6$toPx(int i10, float f10) {
        return (int) (i10 / f10);
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    public final Object onRenderProcessGone(gc.d<? super r> dVar) {
        C04241 c04241;
        AndroidWebViewContainer androidWebViewContainer;
        if (dVar instanceof C04241) {
            c04241 = (C04241) dVar;
            int i10 = c04241.label;
            if ((i10 & Integer.MIN_VALUE) != 0) {
                c04241.label = i10 - Integer.MIN_VALUE;
            } else {
                c04241 = new C04241(dVar);
            }
        } else {
            c04241 = new C04241(dVar);
        }
        Object obj = c04241.result;
        int i11 = c04241.label;
        if (i11 == 0) {
            l.a(obj);
            c04241.L$0 = this;
            c04241.label = 1;
            Object objDestroy = destroy(c04241);
            hc.a aVar = hc.a.f23978a;
            if (objDestroy == aVar) {
                return aVar;
            }
            androidWebViewContainer = this;
        } else {
            if (i11 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            androidWebViewContainer = (AndroidWebViewContainer) c04241.L$0;
            l.a(obj);
        }
        androidWebViewContainer.sendWebViewClientErrorDiagnostics.invoke(Collections.singletonList(new WebViewClientError("Render process gone", ErrorReason.REASON_WEBVIEW_RENDER_PROCESS_GONE, null, 4, null)), androidWebViewContainer.adObject);
        return r.f5602a;
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    @Override // com.unity3d.ads.adplayer.WebViewContainer
    public Object addJavascriptInterface(WebViewBridge webViewBridge, String str, gc.d<? super r> dVar) {
        AnonymousClass1 anonymousClass1;
        if (dVar instanceof AnonymousClass1) {
            anonymousClass1 = (AnonymousClass1) dVar;
            int i10 = anonymousClass1.label;
            if ((i10 & Integer.MIN_VALUE) != 0) {
                anonymousClass1.label = i10 - Integer.MIN_VALUE;
            } else {
                anonymousClass1 = new AnonymousClass1(dVar);
            }
        } else {
            anonymousClass1 = new AnonymousClass1(dVar);
        }
        Object obj = anonymousClass1.result;
        int i11 = anonymousClass1.label;
        try {
            if (i11 == 0) {
                l.a(obj);
                gc.f coroutineContext = this.scope.getCoroutineContext();
                C04172 c04172 = new C04172(str, webViewBridge, null);
                anonymousClass1.label = 1;
                Object objD = zc.f.d(coroutineContext, c04172, anonymousClass1);
                hc.a aVar = hc.a.f23978a;
                if (objD == aVar) {
                    return aVar;
                }
            } else {
                if (i11 != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                l.a(obj);
            }
        } catch (CancellationException unused) {
        }
        return r.f5602a;
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    @Override // com.unity3d.ads.adplayer.WebViewContainer
    public Object destroy(gc.d<? super r> dVar) {
        C04181 c04181;
        AndroidWebViewContainer androidWebViewContainer;
        if (dVar instanceof C04181) {
            c04181 = (C04181) dVar;
            int i10 = c04181.label;
            if ((i10 & Integer.MIN_VALUE) != 0) {
                c04181.label = i10 - Integer.MIN_VALUE;
            } else {
                c04181 = new C04181(dVar);
            }
        } else {
            c04181 = new C04181(dVar);
        }
        Object obj = c04181.result;
        int i11 = c04181.label;
        if (i11 == 0) {
            l.a(obj);
            gc.f fVarPlus = this.scope.getCoroutineContext().plus(t1.f37560a);
            C04192 c04192 = new C04192(null);
            c04181.L$0 = this;
            c04181.label = 1;
            Object objD = zc.f.d(fVarPlus, c04192, c04181);
            hc.a aVar = hc.a.f23978a;
            if (objD == aVar) {
                return aVar;
            }
            androidWebViewContainer = this;
        } else {
            if (i11 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            androidWebViewContainer = (AndroidWebViewContainer) c04181.L$0;
            l.a(obj);
        }
        d0.c(androidWebViewContainer.scope);
        return r.f5602a;
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0015  */
    /* JADX WARN: Code restructure failed: missing block: B:30:0x00e2, code lost:
    
        if (r10.X(r1) == r8) goto L31;
     */
    @Override // com.unity3d.ads.adplayer.WebViewContainer
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct code enable 'Show inconsistent code' option in preferences
    */
    public java.lang.Object evaluateJavascript(com.unity3d.ads.adplayer.HandlerType r10, org.json.JSONArray r11, gc.d<? super cc.r> r12) {
        /*
            Method dump skipped, instruction units count: 237
            To view this dump change 'Code comments level' option to 'DEBUG'
        */
        throw new UnsupportedOperationException("Method not decompiled: com.unity3d.ads.adplayer.AndroidWebViewContainer.evaluateJavascript(com.unity3d.ads.adplayer.HandlerType, org.json.JSONArray, gc.d):java.lang.Object");
    }

    @Override // com.unity3d.ads.adplayer.WebViewContainer
    public r0<InputEvent> getLastInputEvent() {
        return this.lastInputEvent;
    }

    public final c0 getScope() {
        return this.scope;
    }

    public final WebView getWebView() {
        return this.webView;
    }

    public final g0<InputEvent> get_lastInputEvent() {
        return this._lastInputEvent;
    }

    /* JADX WARN: Code duplicated, block: B:27:0x0084  */
    /* JADX WARN: Code duplicated, block: B:30:0x0091  */
    /* JADX WARN: Code duplicated, block: B:33:0x00a0  */
    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    @Override // com.unity3d.ads.adplayer.WebViewContainer
    public Object loadUrl(String str, gc.d<? super r> dVar) throws LoadWebViewError {
        C04221 c04221;
        AndroidWebViewContainer androidWebViewContainer;
        List<WebViewClientError> list;
        AndroidWebViewContainer androidWebViewContainer2;
        List<WebViewClientError> list2;
        if (dVar instanceof C04221) {
            c04221 = (C04221) dVar;
            int i10 = c04221.label;
            if ((i10 & Integer.MIN_VALUE) != 0) {
                c04221.label = i10 - Integer.MIN_VALUE;
            } else {
                c04221 = new C04221(dVar);
            }
        } else {
            c04221 = new C04221(dVar);
        }
        Object objR = c04221.result;
        int i11 = c04221.label;
        hc.a aVar = hc.a.f23978a;
        if (i11 == 0) {
            l.a(objR);
            gc.f coroutineContext = this.scope.getCoroutineContext();
            C04232 c04232 = new C04232(str, null);
            c04221.L$0 = this;
            c04221.label = 1;
            if (zc.f.d(coroutineContext, c04232, c04221) != aVar) {
                androidWebViewContainer = this;
            }
            return aVar;
        }
        if (i11 == 1) {
            androidWebViewContainer = (AndroidWebViewContainer) c04221.L$0;
            l.a(objR);
        } else {
            if (i11 == 2) {
                androidWebViewContainer = (AndroidWebViewContainer) c04221.L$0;
                l.a(objR);
                list = (List) objR;
                if (!list.isEmpty()) {
                    return r.f5602a;
                }
                c04221.L$0 = androidWebViewContainer;
                c04221.L$1 = list;
                c04221.label = 3;
                if (androidWebViewContainer.destroy(c04221) != aVar) {
                    androidWebViewContainer2 = androidWebViewContainer;
                    list2 = list;
                }
                return aVar;
            }
            if (i11 != 3) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            list2 = (List) c04221.L$1;
            androidWebViewContainer2 = (AndroidWebViewContainer) c04221.L$0;
            l.a(objR);
        }
        androidWebViewContainer2.sendWebViewClientErrorDiagnostics.invoke(list2, androidWebViewContainer2.adObject);
        throw new LoadWebViewError(list2);
        j0<List<WebViewClientError>> onLoadFinished = androidWebViewContainer.webViewClient.getOnLoadFinished();
        c04221.L$0 = androidWebViewContainer;
        c04221.label = 2;
        objR = onLoadFinished.r(c04221);
        if (objR != aVar) {
            list = (List) objR;
            if (!list.isEmpty()) {
                return r.f5602a;
            }
            c04221.L$0 = androidWebViewContainer;
            c04221.L$1 = list;
            c04221.label = 3;
            if (androidWebViewContainer.destroy(c04221) != aVar) {
                androidWebViewContainer2 = androidWebViewContainer;
                list2 = list;
                androidWebViewContainer2.sendWebViewClientErrorDiagnostics.invoke(list2, androidWebViewContainer2.adObject);
                throw new LoadWebViewError(list2);
            }
        }
        return aVar;
    }
}
