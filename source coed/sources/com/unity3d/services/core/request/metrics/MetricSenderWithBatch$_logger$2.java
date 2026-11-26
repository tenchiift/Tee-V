package com.unity3d.services.core.request.metrics;

import com.unity3d.ads.core.log.Logger;
import com.unity3d.services.core.misc.Utilities;
import kotlin.jvm.internal.m;
import pc.a;

/* JADX INFO: loaded from: classes3.dex */
public final class MetricSenderWithBatch$_logger$2 extends m implements a<Logger> {
    public static final MetricSenderWithBatch$_logger$2 INSTANCE = new MetricSenderWithBatch$_logger$2();

    public MetricSenderWithBatch$_logger$2() {
        super(0);
    }

    @Override // pc.a
    public final Logger invoke() {
        return (Logger) Utilities.getService(Logger.class);
    }
}
