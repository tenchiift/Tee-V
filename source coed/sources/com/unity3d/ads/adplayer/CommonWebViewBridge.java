package com.unity3d.ads.adplayer;

import cc.j;
import cc.l;
import cc.r;
import cd.f;
import cd.f0;
import cd.g0;
import cd.j0;
import cd.k0;
import cd.m0;
import cd.t0;
import com.google.android.gms.common.api.internal.n;
import com.huawei.openalliance.ad.ppskit.constant.bj;
import com.huawei.openalliance.ad.ppskit.constant.fv;
import com.unity3d.ads.adplayer.model.WebViewEvent;
import com.unity3d.ads.core.domain.SendDiagnosticEvent;
import com.unity3d.ads.core.extensions.JSONArrayExtensionsKt;
import com.unity3d.ads.core.log.Logger;
import dc.w;
import gc.d;
import ic.c;
import ic.e;
import ic.i;
import java.util.Collection;
import java.util.Collections;
import java.util.Iterator;
import java.util.Set;
import org.json.JSONArray;
import org.json.JSONException;
import pc.p;
import zc.b0;
import zc.c0;
import zc.d0;
import zc.o;
import zc.y;

/* JADX INFO: loaded from: classes3.dex */
public final class CommonWebViewBridge implements WebViewBridge {
    private final f0<Invocation> _onInvocation;
    private final g0<Set<j<String, o<Object[]>>>> callbacks;
    private final Logger logger;
    private final j0<Invocation> onInvocation;
    private final c0 scope;
    private final SendDiagnosticEvent sendDiagnosticEvent;
    private final WebViewContainer webViewContainer;

    /* JADX INFO: renamed from: com.unity3d.ads.adplayer.CommonWebViewBridge$1, reason: invalid class name */
    @e(c = "com.unity3d.ads.adplayer.CommonWebViewBridge$1", f = "CommonWebViewBridge.kt", l = {44}, m = "invokeSuspend")
    public static final class AnonymousClass1 extends i implements p<c0, d<? super r>, Object> {
        int label;

        public AnonymousClass1(d<? super AnonymousClass1> dVar) {
            super(2, dVar);
        }

        @Override // ic.a
        public final d<r> create(Object obj, d<?> dVar) {
            return CommonWebViewBridge.this.new AnonymousClass1(dVar);
        }

        @Override // pc.p
        public final Object invoke(c0 c0Var, d<? super r> dVar) {
            return ((AnonymousClass1) create(c0Var, dVar)).invokeSuspend(r.f5602a);
        }

        @Override // ic.a
        public final Object invokeSuspend(Object obj) {
            int i10 = this.label;
            if (i10 == 0) {
                l.a(obj);
                WebViewContainer webViewContainer = CommonWebViewBridge.this.webViewContainer;
                CommonWebViewBridge commonWebViewBridge = CommonWebViewBridge.this;
                this.label = 1;
                Object objAddJavascriptInterface = webViewContainer.addJavascriptInterface(commonWebViewBridge, "webviewbridge", this);
                hc.a aVar = hc.a.f23978a;
                if (objAddJavascriptInterface == aVar) {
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

    /* JADX INFO: renamed from: com.unity3d.ads.adplayer.CommonWebViewBridge$handleInvocation$7, reason: invalid class name */
    @e(c = "com.unity3d.ads.adplayer.CommonWebViewBridge$handleInvocation$7", f = "CommonWebViewBridge.kt", l = {134, 136, 137, 138, 139, 148}, m = "invokeSuspend")
    public static final class AnonymousClass7 extends i implements p<c0, d<? super r>, Object> {
        final /* synthetic */ String $callback;
        final /* synthetic */ String $location;
        final /* synthetic */ String $message;
        final /* synthetic */ JSONArray $parameters;
        private /* synthetic */ Object L$0;
        Object L$1;
        int label;
        final /* synthetic */ CommonWebViewBridge this$0;

        /* JADX INFO: renamed from: com.unity3d.ads.adplayer.CommonWebViewBridge$handleInvocation$7$1, reason: invalid class name */
        @e(c = "com.unity3d.ads.adplayer.CommonWebViewBridge$handleInvocation$7$1", f = "CommonWebViewBridge.kt", l = {136}, m = "invokeSuspend")
        public static final class AnonymousClass1 extends i implements p<c0, d<? super r>, Object> {
            final /* synthetic */ Invocation $invocation;
            int label;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass1(Invocation invocation, d<? super AnonymousClass1> dVar) {
                super(2, dVar);
                this.$invocation = invocation;
            }

            @Override // ic.a
            public final d<r> create(Object obj, d<?> dVar) {
                return new AnonymousClass1(this.$invocation, dVar);
            }

            @Override // pc.p
            public final Object invoke(c0 c0Var, d<? super r> dVar) {
                return ((AnonymousClass1) create(c0Var, dVar)).invokeSuspend(r.f5602a);
            }

            @Override // ic.a
            public final Object invokeSuspend(Object obj) {
                int i10 = this.label;
                if (i10 == 0) {
                    l.a(obj);
                    zc.j0<r> j0VarIsHandled = this.$invocation.isHandled();
                    this.label = 1;
                    Object objR = j0VarIsHandled.r(this);
                    hc.a aVar = hc.a.f23978a;
                    if (objR == aVar) {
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

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public AnonymousClass7(String str, JSONArray jSONArray, CommonWebViewBridge commonWebViewBridge, String str2, String str3, d<? super AnonymousClass7> dVar) {
            super(2, dVar);
            this.$location = str;
            this.$parameters = jSONArray;
            this.this$0 = commonWebViewBridge;
            this.$callback = str2;
            this.$message = str3;
        }

        @Override // ic.a
        public final d<r> create(Object obj, d<?> dVar) {
            AnonymousClass7 anonymousClass7 = new AnonymousClass7(this.$location, this.$parameters, this.this$0, this.$callback, this.$message, dVar);
            anonymousClass7.L$0 = obj;
            return anonymousClass7;
        }

        @Override // pc.p
        public final Object invoke(c0 c0Var, d<? super r> dVar) {
            return ((AnonymousClass7) create(c0Var, dVar)).invokeSuspend(r.f5602a);
        }

        /* JADX WARN: Code duplicated, block: B:28:0x0086  */
        /* JADX WARN: Code duplicated, block: B:29:0x0088 A[Catch: all -> 0x0025, PHI: r0 r6
          0x0088: PHI (r0v22 com.unity3d.ads.adplayer.Invocation) = (r0v19 com.unity3d.ads.adplayer.Invocation), (r0v25 com.unity3d.ads.adplayer.Invocation) binds: [B:27:0x0084, B:19:0x0039] A[DONT_GENERATE, DONT_INLINE]
          0x0088: PHI (r6v10 zc.c0) = (r6v7 zc.c0), (r6v12 zc.c0) binds: [B:27:0x0084, B:19:0x0039] A[DONT_GENERATE, DONT_INLINE], TryCatch #0 {all -> 0x0025, blocks: (B:11:0x0020, B:16:0x002d, B:33:0x0097, B:35:0x009b, B:38:0x00ab, B:19:0x0039, B:29:0x0088, B:26:0x0073), top: B:63:0x0008, outer: #1 }] */
        /* JADX WARN: Code duplicated, block: B:31:0x0095  */
        /* JADX WARN: Code duplicated, block: B:32:0x0096  */
        /* JADX WARN: Code duplicated, block: B:35:0x009b A[Catch: all -> 0x0025, TryCatch #0 {all -> 0x0025, blocks: (B:11:0x0020, B:16:0x002d, B:33:0x0097, B:35:0x009b, B:38:0x00ab, B:19:0x0039, B:29:0x0088, B:26:0x0073), top: B:63:0x0008, outer: #1 }] */
        /* JADX WARN: Code duplicated, block: B:37:0x00aa  */
        /* JADX WARN: Code duplicated, block: B:38:0x00ab A[Catch: all -> 0x0025, TRY_LEAVE, TryCatch #0 {all -> 0x0025, blocks: (B:11:0x0020, B:16:0x002d, B:33:0x0097, B:35:0x009b, B:38:0x00ab, B:19:0x0039, B:29:0x0088, B:26:0x0073), top: B:63:0x0008, outer: #1 }] */
        /* JADX WARN: Code restructure failed: missing block: B:39:0x00be, code lost:
        
            if (r6.respond(r7, "OK", r9, r14) == r5) goto L51;
         */
        /* JADX WARN: Code restructure failed: missing block: B:50:0x00fa, code lost:
        
            if (r0.respond(r6, "ERROR", r8, r14) == r5) goto L51;
         */
        @Override // ic.a
        /*
            Code decompiled incorrectly, please refer to instructions dump.
            To view partially-correct code enable 'Show inconsistent code' option in preferences
        */
        public final java.lang.Object invokeSuspend(java.lang.Object r15) {
            /*
                Method dump skipped, instruction units count: 348
                To view this dump change 'Code comments level' option to 'DEBUG'
            */
            throw new UnsupportedOperationException("Method not decompiled: com.unity3d.ads.adplayer.CommonWebViewBridge.AnonymousClass7.invokeSuspend(java.lang.Object):java.lang.Object");
        }
    }

    /* JADX INFO: renamed from: com.unity3d.ads.adplayer.CommonWebViewBridge$request$1, reason: invalid class name and case insensitive filesystem */
    @e(c = "com.unity3d.ads.adplayer.CommonWebViewBridge", f = "CommonWebViewBridge.kt", l = {77, 79}, m = bj.f14408b)
    public static final class C04251 extends c {
        Object L$0;
        int label;
        /* synthetic */ Object result;

        public C04251(d<? super C04251> dVar) {
            super(dVar);
        }

        @Override // ic.a
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return CommonWebViewBridge.this.request(null, null, null, this);
        }
    }

    public CommonWebViewBridge(y yVar, WebViewContainer webViewContainer, c0 c0Var, SendDiagnosticEvent sendDiagnosticEvent, Logger logger) {
        this.webViewContainer = webViewContainer;
        this.sendDiagnosticEvent = sendDiagnosticEvent;
        this.logger = logger;
        ed.e eVarF = d0.f(d0.f(c0Var, yVar), new b0("CommonWebViewBridge"));
        this.scope = eVarF;
        this.callbacks = t0.a(w.f21757a);
        k0 k0VarA = m0.a((7 & 1) != 0 ? 0 : 100, (7 & 2) == 0 ? 64 : 0, bd.a.f4601a);
        this._onInvocation = k0VarA;
        this.onInvocation = f.c(k0VarA);
        zc.f.b(eVarF, null, new AnonymousClass1(null), 3);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final Object execute(HandlerType handlerType, JSONArray jSONArray, d<? super r> dVar) {
        Object objEvaluateJavascript = this.webViewContainer.evaluateJavascript(handlerType, jSONArray, dVar);
        return objEvaluateJavascript == hc.a.f23978a ? objEvaluateJavascript : r.f5602a;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final Object respond(String str, String str2, Object[] objArr, d<? super r> dVar) {
        JSONArray jSONArray = new JSONArray();
        jSONArray.put(str);
        jSONArray.put(str2);
        jSONArray.put(new JSONArray(objArr));
        Object objExecute = execute(HandlerType.CALLBACK, new JSONArray((Collection) Collections.singletonList(jSONArray)), dVar);
        return objExecute == hc.a.f23978a ? objExecute : r.f5602a;
    }

    @Override // com.unity3d.ads.adplayer.WebViewBridge
    public j0<Invocation> getOnInvocation() {
        return this.onInvocation;
    }

    public final c0 getScope() {
        return this.scope;
    }

    /* JADX WARN: Code duplicated, block: B:34:0x0081  */
    /* JADX WARN: Multi-variable type inference failed */
    @Override // com.unity3d.ads.adplayer.WebViewBridge
    public void handleCallback(String str, String str2, String str3) {
        Object next;
        Object value;
        Object[] typedArray = JSONArrayExtensionsKt.toTypedArray(new JSONArray(str3));
        Iterator it = ((Iterable) this.callbacks.getValue()).iterator();
        do {
            if (!it.hasNext()) {
                next = null;
                break;
            }
            next = it.next();
        } while (!kotlin.jvm.internal.l.a((String) ((j) next).f5588a, str));
        j jVar = (j) next;
        if (jVar == null) {
            return;
        }
        o oVar = (o) jVar.f5589b;
        int iHashCode = str2.hashCode();
        if (iHashCode != -1867169789) {
            if (iHashCode != 2524) {
                if (iHashCode == 66247144 ? str2.equals("ERROR") : iHashCode == 96784904 && str2.equals(fv.f15047q)) {
                    oVar.h(new Exception((String) typedArray[0]));
                }
            } else if (str2.equals("OK")) {
                oVar.i(typedArray);
            }
        } else if (str2.equals("success")) {
            oVar.i(typedArray);
        }
        g0<Set<j<String, o<Object[]>>>> g0Var = this.callbacks;
        do {
            value = g0Var.getValue();
        } while (!g0Var.f(value, dc.g0.l((Set) value, jVar)));
    }

    @Override // com.unity3d.ads.adplayer.WebViewBridge
    public void handleInvocation(String str) {
        int i10 = 1;
        try {
            try {
                try {
                    JSONArray jSONArray = new JSONArray(str);
                    int length = jSONArray.length();
                    int i11 = 0;
                    while (i11 < length) {
                        Object obj = jSONArray.get(i11);
                        JSONArray jSONArray2 = obj instanceof JSONArray ? (JSONArray) obj : null;
                        if (jSONArray2 == null) {
                            throw new IllegalArgumentException(("Invalid invocation passed to CommonWebViewBridge: " + str).toString());
                        }
                        if (jSONArray2.length() != 4) {
                            throw new IllegalArgumentException(("Invocation must have 4 elements: " + jSONArray2).toString());
                        }
                        Object obj2 = jSONArray2.get(0);
                        String str2 = obj2 instanceof String ? (String) obj2 : null;
                        if (str2 == null) {
                            throw new IllegalArgumentException(("Invalid class name passed to CommonWebViewBridge: " + str).toString());
                        }
                        Object obj3 = jSONArray2.get(i10);
                        String str3 = obj3 instanceof String ? (String) obj3 : null;
                        if (str3 == null) {
                            throw new IllegalArgumentException(("Invalid method name passed to CommonWebViewBridge: " + str).toString());
                        }
                        Object obj4 = jSONArray2.get(2);
                        JSONArray jSONArray3 = obj4 instanceof JSONArray ? (JSONArray) obj4 : null;
                        if (jSONArray3 == null) {
                            throw new IllegalArgumentException(("Invalid parameters passed to CommonWebViewBridge: " + str).toString());
                        }
                        Object obj5 = jSONArray2.get(3);
                        String str4 = obj5 instanceof String ? (String) obj5 : null;
                        if (str4 == null) {
                            throw new IllegalArgumentException(("Invalid callback id passed to CommonWebViewBridge: " + str).toString());
                        }
                        String str5 = str2 + '.' + str3;
                        Logger logger = this.logger;
                        StringBuilder sb2 = new StringBuilder();
                        sb2.append("Unity Ads WebView calling for: ");
                        sb2.append(str5);
                        sb2.append('(');
                        sb2.append(jSONArray3);
                        sb2.append(')');
                        logger.debug(sb2.toString());
                        zc.f.b(this.scope, null, new AnonymousClass7(str5, jSONArray3, this, str4, str, null), 3);
                        i11++;
                        i10 = 1;
                    }
                } catch (Throwable th2) {
                    th = th2;
                    this.logger.error("Error handling invocation from webview (" + str + ')', th);
                    SendDiagnosticEvent sendDiagnosticEvent = this.sendDiagnosticEvent;
                    String message = th.getMessage();
                    if (message == null) {
                        message = th.getClass().getSimpleName();
                    }
                    SendDiagnosticEvent.DefaultImpls.invoke$default(sendDiagnosticEvent, "native_webview_invocation_error", null, dc.b0.g(new j("reason_debug", message), new j("webview_invocation", str)), null, null, null, 58, null);
                    throw new IllegalArgumentException(androidx.appcompat.widget.y.e("Invalid message passed to CommonWebViewBridge: ", str), th);
                }
            } catch (JSONException e10) {
                throw new IllegalArgumentException("Invalid JSON array passed to CommonWebViewBridge: " + str, e10);
            }
        } catch (Throwable th3) {
            th = th3;
        }
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    @Override // com.unity3d.ads.adplayer.WebViewBridge
    public Object request(String str, String str2, Object[] objArr, d<? super Object[]> dVar) {
        C04251 c04251;
        Object value;
        o oVar;
        if (dVar instanceof C04251) {
            c04251 = (C04251) dVar;
            int i10 = c04251.label;
            if ((i10 & Integer.MIN_VALUE) != 0) {
                c04251.label = i10 - Integer.MIN_VALUE;
            } else {
                c04251 = new C04251(dVar);
            }
        } else {
            c04251 = new C04251(dVar);
        }
        Object obj = c04251.result;
        int i11 = c04251.label;
        Object obj2 = hc.a.f23978a;
        if (i11 == 0) {
            l.a(obj);
            zc.p pVarA = n.a();
            Object objValueOf = String.valueOf(pVarA.hashCode());
            g0<Set<j<String, o<Object[]>>>> g0Var = this.callbacks;
            do {
                value = g0Var.getValue();
            } while (!g0Var.f(value, dc.g0.m((Set) value, new j(objValueOf, pVarA))));
            JSONArray jSONArray = new JSONArray();
            jSONArray.put(str);
            jSONArray.put(str2);
            jSONArray.put(objValueOf);
            for (Object obj3 : objArr) {
                jSONArray.put(obj3);
            }
            HandlerType handlerType = HandlerType.INVOCATION;
            c04251.L$0 = pVarA;
            c04251.label = 1;
            if (execute(handlerType, jSONArray, c04251) != obj2) {
                oVar = pVarA;
            }
        }
        if (i11 != 1) {
            if (i11 != 2) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            l.a(obj);
            return obj;
        }
        oVar = (o) c04251.L$0;
        l.a(obj);
        c04251.L$0 = null;
        c04251.label = 2;
        Object objR = oVar.r(c04251);
        return objR == obj2 ? obj2 : objR;
    }

    @Override // com.unity3d.ads.adplayer.WebViewBridge
    public Object sendEvent(WebViewEvent webViewEvent, d<? super r> dVar) {
        JSONArray jSONArray = new JSONArray();
        jSONArray.put(webViewEvent.getCategory());
        jSONArray.put(webViewEvent.getName());
        for (Object obj : webViewEvent.getParameters()) {
            jSONArray.put(obj);
        }
        Object objExecute = execute(HandlerType.EVENT, jSONArray, dVar);
        return objExecute == hc.a.f23978a ? objExecute : r.f5602a;
    }
}
