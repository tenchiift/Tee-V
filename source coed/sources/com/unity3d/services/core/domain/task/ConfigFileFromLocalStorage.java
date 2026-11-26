package com.unity3d.services.core.domain.task;

import cc.k;
import cc.l;
import com.unity3d.services.core.configuration.Configuration;
import com.unity3d.services.core.domain.ISDKDispatchers;
import gc.d;
import hc.a;
import kotlin.jvm.internal.g;
import zc.f;
import zc.y;

/* JADX INFO: loaded from: classes3.dex */
public final class ConfigFileFromLocalStorage extends MetricTask<Params, Configuration> {
    private final ISDKDispatchers dispatchers;

    public static final class Params implements BaseParams {
        private final Configuration defaultConfiguration;

        /* JADX WARN: Multi-variable type inference failed */
        public Params() {
            this(null, 1, 0 == true ? 1 : 0);
        }

        public Params(Configuration configuration) {
            this.defaultConfiguration = configuration;
        }

        public /* synthetic */ Params(Configuration configuration, int i10, g gVar) {
            this((i10 & 1) != 0 ? new Configuration() : configuration);
        }

        public final Configuration getDefaultConfiguration() {
            return this.defaultConfiguration;
        }
    }

    public ConfigFileFromLocalStorage(ISDKDispatchers iSDKDispatchers) {
        this.dispatchers = iSDKDispatchers;
    }

    @Override // com.unity3d.services.core.domain.task.BaseTask
    /* JADX INFO: renamed from: doWork-gIAlu-s */
    public /* bridge */ /* synthetic */ Object mo230doWorkgIAlus(BaseParams baseParams, d dVar) {
        return m233doWorkgIAlus((Params) baseParams, (d<? super k<? extends Configuration>>) dVar);
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    /* JADX INFO: renamed from: doWork-gIAlu-s, reason: not valid java name */
    public Object m233doWorkgIAlus(Params params, d<? super k<? extends Configuration>> dVar) {
        ConfigFileFromLocalStorage$doWork$1 configFileFromLocalStorage$doWork$1;
        if (dVar instanceof ConfigFileFromLocalStorage$doWork$1) {
            configFileFromLocalStorage$doWork$1 = (ConfigFileFromLocalStorage$doWork$1) dVar;
            int i10 = configFileFromLocalStorage$doWork$1.label;
            if ((i10 & Integer.MIN_VALUE) != 0) {
                configFileFromLocalStorage$doWork$1.label = i10 - Integer.MIN_VALUE;
            } else {
                configFileFromLocalStorage$doWork$1 = new ConfigFileFromLocalStorage$doWork$1(this, dVar);
            }
        } else {
            configFileFromLocalStorage$doWork$1 = new ConfigFileFromLocalStorage$doWork$1(this, dVar);
        }
        Object objD = configFileFromLocalStorage$doWork$1.result;
        int i11 = configFileFromLocalStorage$doWork$1.label;
        if (i11 == 0) {
            l.a(objD);
            y io = this.dispatchers.getIo();
            ConfigFileFromLocalStorage$doWork$2 configFileFromLocalStorage$doWork$2 = new ConfigFileFromLocalStorage$doWork$2(params, null);
            configFileFromLocalStorage$doWork$1.label = 1;
            objD = f.d(io, configFileFromLocalStorage$doWork$2, configFileFromLocalStorage$doWork$1);
            a aVar = a.f23978a;
            if (objD == aVar) {
                return aVar;
            }
        } else {
            if (i11 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            l.a(objD);
        }
        return ((k) objD).f5590a;
    }

    @Override // com.unity3d.services.core.domain.task.MetricTask
    public String getMetricName() {
        return getMetricNameForInitializeTask("read_local_config");
    }
}
