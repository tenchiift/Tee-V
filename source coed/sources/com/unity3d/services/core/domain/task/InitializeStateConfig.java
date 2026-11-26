package com.unity3d.services.core.domain.task;

import cc.k;
import com.unity3d.services.core.configuration.Configuration;
import com.unity3d.services.core.domain.ISDKDispatchers;
import gc.d;
import hc.a;
import kotlin.jvm.internal.l;
import zc.f;
import zc.y;

/* JADX INFO: loaded from: classes3.dex */
public final class InitializeStateConfig extends MetricTask<Params, Configuration> {
    private final ISDKDispatchers dispatchers;
    private final InitializeStateConfigWithLoader initializeStateConfigWithLoader;

    public static final class Params implements BaseParams {
        private final Configuration config;

        public Params(Configuration configuration) {
            this.config = configuration;
        }

        public static /* synthetic */ Params copy$default(Params params, Configuration configuration, int i10, Object obj) {
            if ((i10 & 1) != 0) {
                configuration = params.config;
            }
            return params.copy(configuration);
        }

        public final Configuration component1() {
            return this.config;
        }

        public final Params copy(Configuration configuration) {
            return new Params(configuration);
        }

        public boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            return (obj instanceof Params) && l.a(this.config, ((Params) obj).config);
        }

        public final Configuration getConfig() {
            return this.config;
        }

        public int hashCode() {
            return this.config.hashCode();
        }

        public String toString() {
            return "Params(config=" + this.config + ')';
        }
    }

    public InitializeStateConfig(ISDKDispatchers iSDKDispatchers, InitializeStateConfigWithLoader initializeStateConfigWithLoader) {
        this.dispatchers = iSDKDispatchers;
        this.initializeStateConfigWithLoader = initializeStateConfigWithLoader;
    }

    @Override // com.unity3d.services.core.domain.task.BaseTask
    /* JADX INFO: renamed from: doWork-gIAlu-s */
    public /* bridge */ /* synthetic */ Object mo230doWorkgIAlus(BaseParams baseParams, d dVar) {
        return m238doWorkgIAlus((Params) baseParams, (d<? super k<? extends Configuration>>) dVar);
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    /* JADX INFO: renamed from: doWork-gIAlu-s, reason: not valid java name */
    public Object m238doWorkgIAlus(Params params, d<? super k<? extends Configuration>> dVar) {
        InitializeStateConfig$doWork$1 initializeStateConfig$doWork$1;
        if (dVar instanceof InitializeStateConfig$doWork$1) {
            initializeStateConfig$doWork$1 = (InitializeStateConfig$doWork$1) dVar;
            int i10 = initializeStateConfig$doWork$1.label;
            if ((i10 & Integer.MIN_VALUE) != 0) {
                initializeStateConfig$doWork$1.label = i10 - Integer.MIN_VALUE;
            } else {
                initializeStateConfig$doWork$1 = new InitializeStateConfig$doWork$1(this, dVar);
            }
        } else {
            initializeStateConfig$doWork$1 = new InitializeStateConfig$doWork$1(this, dVar);
        }
        Object objD = initializeStateConfig$doWork$1.result;
        int i11 = initializeStateConfig$doWork$1.label;
        if (i11 == 0) {
            cc.l.a(objD);
            y yVar = this.dispatchers.getDefault();
            InitializeStateConfig$doWork$2 initializeStateConfig$doWork$2 = new InitializeStateConfig$doWork$2(params, this, null);
            initializeStateConfig$doWork$1.label = 1;
            objD = f.d(yVar, initializeStateConfig$doWork$2, initializeStateConfig$doWork$1);
            a aVar = a.f23978a;
            if (objD == aVar) {
                return aVar;
            }
        } else {
            if (i11 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            cc.l.a(objD);
        }
        return ((k) objD).f5590a;
    }

    @Override // com.unity3d.services.core.domain.task.MetricTask
    public String getMetricName() {
        return getMetricNameForInitializeTask("config_fetch");
    }
}
