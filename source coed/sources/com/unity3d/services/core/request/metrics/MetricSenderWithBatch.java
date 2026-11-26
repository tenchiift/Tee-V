package com.unity3d.services.core.request.metrics;

import android.text.TextUtils;
import cc.e;
import cc.n;
import com.unity3d.ads.core.log.Logger;
import com.unity3d.services.core.properties.InitializationStatusReader;
import dc.u;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;
import java.util.Map;
import java.util.concurrent.LinkedBlockingQueue;

/* JADX INFO: loaded from: classes3.dex */
public final class MetricSenderWithBatch extends MetricSenderBase {
    private final e _logger$delegate;
    private SDKMetricsSender _original;
    private final LinkedBlockingQueue<Metric> _queue;

    public MetricSenderWithBatch(SDKMetricsSender sDKMetricsSender, InitializationStatusReader initializationStatusReader) {
        super(initializationStatusReader);
        this._original = sDKMetricsSender;
        this._queue = new LinkedBlockingQueue<>();
        this._logger$delegate = new n(MetricSenderWithBatch$_logger$2.INSTANCE);
    }

    private final Logger get_logger() {
        return (Logger) this._logger$delegate.getValue();
    }

    @Override // com.unity3d.services.core.request.metrics.SDKMetricsSender
    public String getMetricEndPoint() {
        return this._original.getMetricEndPoint();
    }

    @Override // com.unity3d.services.core.request.metrics.SDKMetricsSender
    public void sendEvent(String str, String str2, Map<String, String> map) {
        if (str.length() != 0) {
            sendMetrics(Collections.singletonList(new Metric(str, str2, map)));
            return;
        }
        get_logger().debug("Metric event not sent due to being empty: " + str);
    }

    @Override // com.unity3d.services.core.request.metrics.SDKMetricsSender
    public void sendMetric(Metric metric) {
        sendMetrics(Collections.singletonList(metric));
    }

    @Override // com.unity3d.services.core.request.metrics.SDKMetricsSender
    public synchronized void sendMetrics(List<Metric> list) {
        this._queue.addAll(list);
        if (!TextUtils.isEmpty(this._original.getMetricEndPoint()) && this._queue.size() > 0) {
            ArrayList arrayList = new ArrayList();
            this._queue.drainTo(arrayList);
            this._original.sendMetrics(arrayList);
        }
    }

    public final void sendQueueIfNeeded() {
        sendMetrics(u.f21755a);
    }

    public final void updateOriginal(SDKMetricsSender sDKMetricsSender) {
        this._original = sDKMetricsSender;
    }
}
