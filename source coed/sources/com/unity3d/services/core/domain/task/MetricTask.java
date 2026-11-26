package com.unity3d.services.core.domain.task;

import androidx.appcompat.app.q;
import cc.k;
import cc.l;
import cc.r;
import com.unity3d.services.core.configuration.InitializeEventsMetricSender;
import com.unity3d.services.core.di.IServiceProvider;
import com.unity3d.services.core.request.metrics.Metric;
import com.unity3d.services.core.request.metrics.SDKMetricsSender;
import gc.d;
import hc.a;
import java.util.Locale;
import java.util.Map;
import java.util.concurrent.TimeUnit;
import kotlin.jvm.internal.a0;
import kotlin.jvm.internal.b0;

/* JADX INFO: loaded from: classes3.dex */
public abstract class MetricTask implements BaseTask {
    private long duration;
    private String taskStatus = "unknown";

    private final void captureMetric(Object obj) {
        this.taskStatus = !(obj instanceof k.a) ? "success" : "failure";
        sendMetric();
    }

    private final Metric getMetric() {
        return new Metric(getMetricName(), Long.valueOf(this.duration), getMetricTagsForState());
    }

    private final Map<String, String> getMetricTagsForState() {
        return InitializeEventsMetricSender.getInstance().getRetryTags();
    }

    private final SDKMetricsSender getSDKMetrics() {
        return (SDKMetricsSender) getServiceProvider().getRegistry().getService("", b0.a(SDKMetricsSender.class));
    }

    private final int getStatePrefixLength() {
        return 15;
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    /* JADX WARN: Incorrect types in method signature: (Lcom/unity3d/services/core/domain/task/MetricTask<-TP;TR;>;TP;Lgc/d<-Lcc/k<+TR;>;>;)Ljava/lang/Object; */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX INFO: renamed from: invoke-gIAlu-s$suspendImpl, reason: not valid java name */
    public static /* synthetic */ Object m248invokegIAlus$suspendImpl(MetricTask metricTask, BaseParams baseParams, d dVar) {
        MetricTask$invoke$1 metricTask$invoke$1;
        a0 a0Var;
        TimeUnit timeUnit;
        long jNanoTime;
        MetricTask metricTask2;
        a0 a0Var2;
        T t10;
        if (dVar instanceof MetricTask$invoke$1) {
            metricTask$invoke$1 = (MetricTask$invoke$1) dVar;
            int i10 = metricTask$invoke$1.label;
            if ((i10 & Integer.MIN_VALUE) != 0) {
                metricTask$invoke$1.label = i10 - Integer.MIN_VALUE;
            } else {
                metricTask$invoke$1 = new MetricTask$invoke$1(metricTask, dVar);
            }
        } else {
            metricTask$invoke$1 = new MetricTask$invoke$1(metricTask, dVar);
        }
        Object obj = metricTask$invoke$1.result;
        int i11 = metricTask$invoke$1.label;
        if (i11 == 0) {
            l.a(obj);
            a0Var = new a0();
            timeUnit = TimeUnit.NANOSECONDS;
            jNanoTime = System.nanoTime();
            metricTask$invoke$1.L$0 = metricTask;
            metricTask$invoke$1.L$1 = a0Var;
            metricTask$invoke$1.L$2 = a0Var;
            metricTask$invoke$1.L$3 = metricTask;
            metricTask$invoke$1.L$4 = timeUnit;
            metricTask$invoke$1.J$0 = jNanoTime;
            metricTask$invoke$1.label = 1;
            Object objM232invokegIAlus = BaseTask.DefaultImpls.m232invokegIAlus(metricTask, baseParams, metricTask$invoke$1);
            a aVar = a.f23978a;
            if (objM232invokegIAlus == aVar) {
                return aVar;
            }
            metricTask2 = metricTask;
            a0Var2 = a0Var;
            t10 = objM232invokegIAlus;
        } else {
            if (i11 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            long j = metricTask$invoke$1.J$0;
            timeUnit = (TimeUnit) metricTask$invoke$1.L$4;
            MetricTask metricTask3 = (MetricTask) metricTask$invoke$1.L$3;
            a0Var = (a0) metricTask$invoke$1.L$2;
            a0 a0Var3 = (a0) metricTask$invoke$1.L$1;
            metricTask2 = (MetricTask) metricTask$invoke$1.L$0;
            l.a(obj);
            a0Var2 = a0Var3;
            jNanoTime = j;
            metricTask = metricTask3;
            t10 = ((k) obj).f5590a;
        }
        a0Var.f27018a = t10;
        r rVar = r.f5602a;
        metricTask.duration = timeUnit.toMillis(System.nanoTime() - jNanoTime);
        metricTask2.captureMetric(a0Var2.f27018a);
        return a0Var2.f27018a;
    }

    private final void sendMetric() {
        String metricName = getMetricName();
        if (metricName == null || metricName.length() == 0) {
            return;
        }
        getSDKMetrics().sendMetric(getMetric());
    }

    public final long getDuration() {
        return this.duration;
    }

    public String getMetricName() {
        return null;
    }

    public final String getMetricNameForInitializeTask(String str) {
        return a0.a.c(androidx.appcompat.app.r.b("native_", str, "_task_"), this.taskStatus, "_time");
    }

    public final String getMetricNameForTask(Object obj) {
        String simpleName = obj.getClass().getSimpleName();
        if (simpleName.length() == 0) {
            return null;
        }
        String lowerCase = simpleName.substring(getStatePrefixLength()).toLowerCase(Locale.ROOT);
        return q.c(new StringBuilder(lowerCase.length() + 13), "native_", lowerCase, "_state");
    }

    @Override // com.unity3d.services.core.di.IServiceComponent
    public IServiceProvider getServiceProvider() {
        return BaseTask.DefaultImpls.getServiceProvider(this);
    }

    public final String getTaskStatus() {
        return this.taskStatus;
    }

    /* JADX WARN: Incorrect types in method signature: (TP;Lgc/d<-Lcc/k<+TR;>;>;)Ljava/lang/Object; */
    @Override // com.unity3d.services.core.domain.task.BaseTask
    /* JADX INFO: renamed from: invoke-gIAlu-s */
    public Object mo231invokegIAlus(BaseParams baseParams, d dVar) {
        return m248invokegIAlus$suspendImpl(this, baseParams, dVar);
    }

    public final void setDuration(long j) {
        this.duration = j;
    }

    public final void setTaskStatus(String str) {
        this.taskStatus = str;
    }
}
