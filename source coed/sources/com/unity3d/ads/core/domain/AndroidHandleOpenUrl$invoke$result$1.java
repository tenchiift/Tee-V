package com.unity3d.ads.core.domain;

import android.content.Intent;
import cc.l;
import cc.r;
import cd.f0;
import com.unity3d.ads.adplayer.AndroidFullscreenWebViewAdPlayer;
import com.unity3d.ads.adplayer.DisplayMessage;
import com.unity3d.ads.core.data.model.AdObject;
import com.unity3d.ads.core.extensions.ProtobufExtensionsKt;
import gc.d;
import ic.e;
import ic.i;
import pc.p;
import zc.c0;
import zc.d0;
import zc.f;

/* JADX INFO: loaded from: classes3.dex */
@e(c = "com.unity3d.ads.core.domain.AndroidHandleOpenUrl$invoke$result$1", f = "AndroidHandleOpenUrl.kt", l = {}, m = "invokeSuspend")
public final class AndroidHandleOpenUrl$invoke$result$1 extends i implements p<cd.e<? super DisplayMessage>, d<? super r>, Object> {
    final /* synthetic */ AdObject $adObject;
    final /* synthetic */ Intent $intent;
    final /* synthetic */ boolean $useActivityForResult;
    int label;

    /* JADX INFO: renamed from: com.unity3d.ads.core.domain.AndroidHandleOpenUrl$invoke$result$1$1, reason: invalid class name */
    @e(c = "com.unity3d.ads.core.domain.AndroidHandleOpenUrl$invoke$result$1$1", f = "AndroidHandleOpenUrl.kt", l = {42}, m = "invokeSuspend")
    public static final class AnonymousClass1 extends i implements p<c0, d<? super r>, Object> {
        final /* synthetic */ AdObject $adObject;
        final /* synthetic */ Intent $intent;
        final /* synthetic */ boolean $useActivityForResult;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public AnonymousClass1(AdObject adObject, Intent intent, boolean z10, d<? super AnonymousClass1> dVar) {
            super(2, dVar);
            this.$adObject = adObject;
            this.$intent = intent;
            this.$useActivityForResult = z10;
        }

        @Override // ic.a
        public final d<r> create(Object obj, d<?> dVar) {
            return new AnonymousClass1(this.$adObject, this.$intent, this.$useActivityForResult, dVar);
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
                f0<DisplayMessage> displayMessages = AndroidFullscreenWebViewAdPlayer.Companion.getDisplayMessages();
                DisplayMessage.OpenUrl openUrl = new DisplayMessage.OpenUrl(ProtobufExtensionsKt.toUUID(this.$adObject.getOpportunityId()).toString(), this.$intent, this.$useActivityForResult);
                this.label = 1;
                Object objEmit = displayMessages.emit(openUrl, this);
                hc.a aVar = hc.a.f23978a;
                if (objEmit == aVar) {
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
    public AndroidHandleOpenUrl$invoke$result$1(AdObject adObject, Intent intent, boolean z10, d<? super AndroidHandleOpenUrl$invoke$result$1> dVar) {
        super(2, dVar);
        this.$adObject = adObject;
        this.$intent = intent;
        this.$useActivityForResult = z10;
    }

    @Override // ic.a
    public final d<r> create(Object obj, d<?> dVar) {
        return new AndroidHandleOpenUrl$invoke$result$1(this.$adObject, this.$intent, this.$useActivityForResult, dVar);
    }

    @Override // pc.p
    public final Object invoke(cd.e<? super DisplayMessage> eVar, d<? super r> dVar) {
        return ((AndroidHandleOpenUrl$invoke$result$1) create(eVar, dVar)).invokeSuspend(r.f5602a);
    }

    @Override // ic.a
    public final Object invokeSuspend(Object obj) {
        if (this.label != 0) {
            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
        l.a(obj);
        f.b(d0.a(getContext()), null, new AnonymousClass1(this.$adObject, this.$intent, this.$useActivityForResult, null), 3);
        return r.f5602a;
    }
}
