package com.unity3d.ads.core.domain.scar;

import bd.a;
import cc.r;
import cd.f;
import cd.f0;
import cd.j0;
import cd.k0;
import cd.m0;
import com.unity3d.services.core.webview.WebViewEventCategory;
import com.unity3d.services.core.webview.bridge.IEventSender;
import dc.g0;
import dc.s;
import gc.d;
import ic.e;
import ic.i;
import pc.p;
import zc.c0;

/* JADX INFO: loaded from: classes3.dex */
public final class CommonScarEventReceiver implements IEventSender {
    private final f0<GmaEventData> _gmaEventFlow;
    private final f0<String> _versionFlow;
    private final j0<GmaEventData> gmaEventFlow;
    private final c0 scope;
    private final j0<String> versionFlow;

    /* JADX INFO: renamed from: com.unity3d.ads.core.domain.scar.CommonScarEventReceiver$sendEvent$1, reason: invalid class name */
    @e(c = "com.unity3d.ads.core.domain.scar.CommonScarEventReceiver$sendEvent$1", f = "CommonScarEventReceiver.kt", l = {35, 41, 52, 66, 73}, m = "invokeSuspend")
    public static final class AnonymousClass1 extends i implements p<c0, d<? super r>, Object> {
        final /* synthetic */ Enum<?> $eventId;
        final /* synthetic */ Object[] $params;
        int label;
        final /* synthetic */ CommonScarEventReceiver this$0;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public AnonymousClass1(Enum<?> r10, Object[] objArr, CommonScarEventReceiver commonScarEventReceiver, d<? super AnonymousClass1> dVar) {
            super(2, dVar);
            this.$eventId = r10;
            this.$params = objArr;
            this.this$0 = commonScarEventReceiver;
        }

        @Override // ic.a
        public final d<r> create(Object obj, d<?> dVar) {
            return new AnonymousClass1(this.$eventId, this.$params, this.this$0, dVar);
        }

        @Override // pc.p
        public final Object invoke(c0 c0Var, d<? super r> dVar) {
            return ((AnonymousClass1) create(c0Var, dVar)).invokeSuspend(r.f5602a);
        }

        /* JADX WARN: Code duplicated, block: B:40:0x00e1  */
        /* JADX WARN: Code restructure failed: missing block: B:21:0x0050, code lost:
        
            if (r2.emit(r1, r19) == r8) goto L42;
         */
        /* JADX WARN: Code restructure failed: missing block: B:26:0x007a, code lost:
        
            if (r2.emit(r9, r19) == r8) goto L42;
         */
        /* JADX WARN: Code restructure failed: missing block: B:31:0x00b0, code lost:
        
            if (r2.emit(r9, r19) == r8) goto L42;
         */
        /* JADX WARN: Code restructure failed: missing block: B:41:0x0109, code lost:
        
            if (r1.emit(r9, r19) == r8) goto L42;
         */
        @Override // ic.a
        /*
            Code decompiled incorrectly, please refer to instructions dump.
            To view partially-correct code enable 'Show inconsistent code' option in preferences
        */
        public final java.lang.Object invokeSuspend(java.lang.Object r20) {
            /*
                Method dump skipped, instruction units count: 271
                To view this dump change 'Code comments level' option to 'DEBUG'
            */
            throw new UnsupportedOperationException("Method not decompiled: com.unity3d.ads.core.domain.scar.CommonScarEventReceiver.AnonymousClass1.invokeSuspend(java.lang.Object):java.lang.Object");
        }
    }

    public CommonScarEventReceiver(c0 c0Var) {
        this.scope = c0Var;
        k0 k0VarA = m0.a((7 & 1) != 0 ? 0 : 100, (7 & 2) == 0 ? 64 : 0, a.f4601a);
        this._versionFlow = k0VarA;
        this.versionFlow = f.c(k0VarA);
        k0 k0VarA2 = m0.a((7 & 1) != 0 ? 0 : 100, (7 & 2) == 0 ? 64 : 0, a.f4601a);
        this._gmaEventFlow = k0VarA2;
        this.gmaEventFlow = f.c(k0VarA2);
    }

    @Override // com.unity3d.services.core.webview.bridge.IEventSender
    public boolean canSend() {
        return true;
    }

    public final j0<GmaEventData> getGmaEventFlow() {
        return this.gmaEventFlow;
    }

    public final j0<String> getVersionFlow() {
        return this.versionFlow;
    }

    @Override // com.unity3d.services.core.webview.bridge.IEventSender
    public boolean sendEvent(Enum<?> r10, Enum<?> r11, Object... objArr) {
        if (!s.U(g0.n(WebViewEventCategory.INIT_GMA, WebViewEventCategory.GMA, WebViewEventCategory.BANNER), r10)) {
            return false;
        }
        zc.f.b(this.scope, null, new AnonymousClass1(r11, objArr, this, null), 3);
        return true;
    }
}
