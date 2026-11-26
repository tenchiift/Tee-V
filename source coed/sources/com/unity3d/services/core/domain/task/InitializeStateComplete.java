package com.unity3d.services.core.domain.task;

import a1.i;
import cc.k;
import cc.r;
import com.unity3d.ads.datastore.ByteStringStoreOuterClass;
import com.unity3d.services.core.configuration.Configuration;
import com.unity3d.services.core.domain.ISDKDispatchers;
import gc.d;
import hc.a;
import kotlin.jvm.internal.l;
import zc.f;
import zc.y;

/* JADX INFO: loaded from: classes3.dex */
public final class InitializeStateComplete extends MetricTask<Params, r> {
    private final i<ByteStringStoreOuterClass.ByteStringStore> dataStore;
    private final ISDKDispatchers dispatchers;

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

    public InitializeStateComplete(i<ByteStringStoreOuterClass.ByteStringStore> iVar, ISDKDispatchers iSDKDispatchers) {
        this.dataStore = iVar;
        this.dispatchers = iSDKDispatchers;
    }

    @Override // com.unity3d.services.core.domain.task.BaseTask
    /* JADX INFO: renamed from: doWork-gIAlu-s */
    public /* bridge */ /* synthetic */ Object mo230doWorkgIAlus(BaseParams baseParams, d dVar) {
        return m237doWorkgIAlus((Params) baseParams, (d<? super k<r>>) dVar);
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    /* JADX INFO: renamed from: doWork-gIAlu-s, reason: not valid java name */
    public Object m237doWorkgIAlus(Params params, d<? super k<r>> dVar) {
        InitializeStateComplete$doWork$1 initializeStateComplete$doWork$1;
        if (dVar instanceof InitializeStateComplete$doWork$1) {
            initializeStateComplete$doWork$1 = (InitializeStateComplete$doWork$1) dVar;
            int i10 = initializeStateComplete$doWork$1.label;
            if ((i10 & Integer.MIN_VALUE) != 0) {
                initializeStateComplete$doWork$1.label = i10 - Integer.MIN_VALUE;
            } else {
                initializeStateComplete$doWork$1 = new InitializeStateComplete$doWork$1(this, dVar);
            }
        } else {
            initializeStateComplete$doWork$1 = new InitializeStateComplete$doWork$1(this, dVar);
        }
        Object objD = initializeStateComplete$doWork$1.result;
        int i11 = initializeStateComplete$doWork$1.label;
        if (i11 == 0) {
            cc.l.a(objD);
            y yVar = this.dispatchers.getDefault();
            InitializeStateComplete$doWork$2 initializeStateComplete$doWork$2 = new InitializeStateComplete$doWork$2(params, this, null);
            initializeStateComplete$doWork$1.label = 1;
            objD = f.d(yVar, initializeStateComplete$doWork$2, initializeStateComplete$doWork$1);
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
        return getMetricNameForInitializeTask("completion");
    }
}
