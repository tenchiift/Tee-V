package com.unity3d.services.core.request.metrics;

import com.unity3d.ads.core.log.Logger;
import gc.a;
import gc.f;
import java.util.List;
import zc.z;

/* JADX INFO: loaded from: classes3.dex */
public final class MetricSender$sendMetrics$$inlined$CoroutineExceptionHandler$1 extends a implements z {
    final /* synthetic */ List $metrics$inlined;
    final /* synthetic */ MetricSender this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public MetricSender$sendMetrics$$inlined$CoroutineExceptionHandler$1(z.a aVar, MetricSender metricSender, List list) {
        super(aVar);
        this.this$0 = metricSender;
        this.$metrics$inlined = list;
    }

    @Override // zc.z
    public void handleException(f fVar, Throwable th2) {
        Logger.DefaultImpls.trace$default(this.this$0.logger, "Metric " + this.$metrics$inlined + " failed to send with error: " + th2, null, 2, null);
    }
}
