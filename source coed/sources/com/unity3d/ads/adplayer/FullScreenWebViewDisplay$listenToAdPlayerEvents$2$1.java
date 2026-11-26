package com.unity3d.ads.adplayer;

import androidx.lifecycle.s;
import cc.l;
import cc.r;
import cd.f0;
import gc.d;
import ic.e;
import ic.i;
import pc.p;
import zc.c0;
import zc.f;
import zc.h;

/* JADX INFO: loaded from: classes3.dex */
@e(c = "com.unity3d.ads.adplayer.FullScreenWebViewDisplay$listenToAdPlayerEvents$2$1", f = "FullScreenWebViewDisplay.kt", l = {}, m = "invokeSuspend")
public final class FullScreenWebViewDisplay$listenToAdPlayerEvents$2$1 extends i implements p<cd.e<? super DisplayMessage>, d<? super r>, Object> {
    final /* synthetic */ h<r> $continuation;
    int label;
    final /* synthetic */ FullScreenWebViewDisplay this$0;

    /* JADX INFO: renamed from: com.unity3d.ads.adplayer.FullScreenWebViewDisplay$listenToAdPlayerEvents$2$1$1, reason: invalid class name */
    @e(c = "com.unity3d.ads.adplayer.FullScreenWebViewDisplay$listenToAdPlayerEvents$2$1$1", f = "FullScreenWebViewDisplay.kt", l = {94}, m = "invokeSuspend")
    public static final class AnonymousClass1 extends i implements p<c0, d<? super r>, Object> {
        final /* synthetic */ h<r> $continuation;
        private /* synthetic */ Object L$0;
        int label;
        final /* synthetic */ FullScreenWebViewDisplay this$0;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        /* JADX WARN: Multi-variable type inference failed */
        public AnonymousClass1(FullScreenWebViewDisplay fullScreenWebViewDisplay, h<? super r> hVar, d<? super AnonymousClass1> dVar) {
            super(2, dVar);
            this.this$0 = fullScreenWebViewDisplay;
            this.$continuation = hVar;
        }

        @Override // ic.a
        public final d<r> create(Object obj, d<?> dVar) {
            AnonymousClass1 anonymousClass1 = new AnonymousClass1(this.this$0, this.$continuation, dVar);
            anonymousClass1.L$0 = obj;
            return anonymousClass1;
        }

        @Override // pc.p
        public final Object invoke(c0 c0Var, d<? super r> dVar) {
            return ((AnonymousClass1) create(c0Var, dVar)).invokeSuspend(r.f5602a);
        }

        @Override // ic.a
        public final Object invokeSuspend(Object obj) {
            c0 c0Var;
            int i10 = this.label;
            if (i10 == 0) {
                l.a(obj);
                c0Var = (c0) this.L$0;
                f0<DisplayMessage> displayMessages = AndroidFullscreenWebViewAdPlayer.Companion.getDisplayMessages();
                DisplayMessage.WebViewInstanceRequest webViewInstanceRequest = new DisplayMessage.WebViewInstanceRequest(this.this$0.opportunityId);
                this.L$0 = c0Var;
                this.label = 1;
                Object objEmit = displayMessages.emit(webViewInstanceRequest, this);
                hc.a aVar = hc.a.f23978a;
                if (objEmit == aVar) {
                    return aVar;
                }
            } else {
                if (i10 != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                c0Var = (c0) this.L$0;
                l.a(obj);
            }
            a1.h.i(c0Var.getCoroutineContext());
            h<r> hVar = this.$continuation;
            r rVar = r.f5602a;
            hVar.resumeWith(rVar);
            return rVar;
        }
    }

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    /* JADX WARN: Multi-variable type inference failed */
    public FullScreenWebViewDisplay$listenToAdPlayerEvents$2$1(FullScreenWebViewDisplay fullScreenWebViewDisplay, h<? super r> hVar, d<? super FullScreenWebViewDisplay$listenToAdPlayerEvents$2$1> dVar) {
        super(2, dVar);
        this.this$0 = fullScreenWebViewDisplay;
        this.$continuation = hVar;
    }

    @Override // ic.a
    public final d<r> create(Object obj, d<?> dVar) {
        return new FullScreenWebViewDisplay$listenToAdPlayerEvents$2$1(this.this$0, this.$continuation, dVar);
    }

    @Override // pc.p
    public final Object invoke(cd.e<? super DisplayMessage> eVar, d<? super r> dVar) {
        return ((FullScreenWebViewDisplay$listenToAdPlayerEvents$2$1) create(eVar, dVar)).invokeSuspend(r.f5602a);
    }

    @Override // ic.a
    public final Object invokeSuspend(Object obj) {
        if (this.label != 0) {
            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
        l.a(obj);
        f.b(s.j(this.this$0), this.this$0.getDispatchers().getDefault(), new AnonymousClass1(this.this$0, this.$continuation, null), 2);
        return r.f5602a;
    }
}
