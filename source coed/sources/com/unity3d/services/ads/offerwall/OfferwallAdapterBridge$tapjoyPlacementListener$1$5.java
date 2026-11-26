package com.unity3d.services.ads.offerwall;

import cc.l;
import cc.r;
import cd.f0;
import com.unity3d.ads.core.domain.offerwall.OfferwallEventData;
import gc.d;
import ic.e;
import ic.i;
import pc.p;
import zc.c0;

/* JADX INFO: loaded from: classes3.dex */
@e(c = "com.unity3d.services.ads.offerwall.OfferwallAdapterBridge$tapjoyPlacementListener$1$5", f = "OfferwallAdapterBridge.kt", l = {140}, m = "invokeSuspend")
public final class OfferwallAdapterBridge$tapjoyPlacementListener$1$5 extends i implements p<c0, d<? super r>, Object> {
    final /* synthetic */ String $placementName;
    int label;
    final /* synthetic */ OfferwallAdapterBridge this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public OfferwallAdapterBridge$tapjoyPlacementListener$1$5(OfferwallAdapterBridge offerwallAdapterBridge, String str, d<? super OfferwallAdapterBridge$tapjoyPlacementListener$1$5> dVar) {
        super(2, dVar);
        this.this$0 = offerwallAdapterBridge;
        this.$placementName = str;
    }

    @Override // ic.a
    public final d<r> create(Object obj, d<?> dVar) {
        return new OfferwallAdapterBridge$tapjoyPlacementListener$1$5(this.this$0, this.$placementName, dVar);
    }

    @Override // pc.p
    public final Object invoke(c0 c0Var, d<? super r> dVar) {
        return ((OfferwallAdapterBridge$tapjoyPlacementListener$1$5) create(c0Var, dVar)).invokeSuspend(r.f5602a);
    }

    @Override // ic.a
    public final Object invokeSuspend(Object obj) {
        int i10 = this.label;
        if (i10 == 0) {
            l.a(obj);
            f0 f0Var = this.this$0._offerwallEventFlow;
            OfferwallEvent offerwallEvent = OfferwallEvent.ON_CONTENT_DISMISS;
            String str = this.$placementName;
            if (str == null) {
                str = "";
            }
            OfferwallEventData offerwallEventData = new OfferwallEventData(offerwallEvent, str, null, null, 12, null);
            this.label = 1;
            Object objEmit = f0Var.emit(offerwallEventData, this);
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
