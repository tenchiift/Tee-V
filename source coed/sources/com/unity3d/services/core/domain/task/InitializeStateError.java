package com.unity3d.services.core.domain.task;

import cc.k;
import cc.r;
import com.huawei.openalliance.ad.ppskit.constant.fv;
import com.unity3d.services.core.configuration.Configuration;
import com.unity3d.services.core.configuration.ErrorState;
import com.unity3d.services.core.domain.ISDKDispatchers;
import gc.d;
import hc.a;
import kotlin.jvm.internal.l;
import zc.f;
import zc.y;

/* JADX INFO: loaded from: classes3.dex */
public final class InitializeStateError extends MetricTask<Params, r> {
    private final ISDKDispatchers dispatchers;

    public static final class Params implements BaseParams {
        private final Configuration config;
        private final ErrorState errorState;
        private final Exception exception;

        public Params(ErrorState errorState, Exception exc, Configuration configuration) {
            this.errorState = errorState;
            this.exception = exc;
            this.config = configuration;
        }

        public static /* synthetic */ Params copy$default(Params params, ErrorState errorState, Exception exc, Configuration configuration, int i10, Object obj) {
            if ((i10 & 1) != 0) {
                errorState = params.errorState;
            }
            if ((i10 & 2) != 0) {
                exc = params.exception;
            }
            if ((i10 & 4) != 0) {
                configuration = params.config;
            }
            return params.copy(errorState, exc, configuration);
        }

        public final ErrorState component1() {
            return this.errorState;
        }

        public final Exception component2() {
            return this.exception;
        }

        public final Configuration component3() {
            return this.config;
        }

        public final Params copy(ErrorState errorState, Exception exc, Configuration configuration) {
            return new Params(errorState, exc, configuration);
        }

        public boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            if (!(obj instanceof Params)) {
                return false;
            }
            Params params = (Params) obj;
            return this.errorState == params.errorState && l.a(this.exception, params.exception) && l.a(this.config, params.config);
        }

        public final Configuration getConfig() {
            return this.config;
        }

        public final ErrorState getErrorState() {
            return this.errorState;
        }

        public final Exception getException() {
            return this.exception;
        }

        public int hashCode() {
            return this.config.hashCode() + ((this.exception.hashCode() + (this.errorState.hashCode() * 31)) * 31);
        }

        public String toString() {
            return "Params(errorState=" + this.errorState + ", exception=" + this.exception + ", config=" + this.config + ')';
        }
    }

    public InitializeStateError(ISDKDispatchers iSDKDispatchers) {
        this.dispatchers = iSDKDispatchers;
    }

    @Override // com.unity3d.services.core.domain.task.BaseTask
    /* JADX INFO: renamed from: doWork-gIAlu-s */
    public /* bridge */ /* synthetic */ Object mo230doWorkgIAlus(BaseParams baseParams, d dVar) {
        return m242doWorkgIAlus((Params) baseParams, (d<? super k<r>>) dVar);
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    /* JADX INFO: renamed from: doWork-gIAlu-s, reason: not valid java name */
    public Object m242doWorkgIAlus(Params params, d<? super k<r>> dVar) {
        InitializeStateError$doWork$1 initializeStateError$doWork$1;
        if (dVar instanceof InitializeStateError$doWork$1) {
            initializeStateError$doWork$1 = (InitializeStateError$doWork$1) dVar;
            int i10 = initializeStateError$doWork$1.label;
            if ((i10 & Integer.MIN_VALUE) != 0) {
                initializeStateError$doWork$1.label = i10 - Integer.MIN_VALUE;
            } else {
                initializeStateError$doWork$1 = new InitializeStateError$doWork$1(this, dVar);
            }
        } else {
            initializeStateError$doWork$1 = new InitializeStateError$doWork$1(this, dVar);
        }
        Object objD = initializeStateError$doWork$1.result;
        int i11 = initializeStateError$doWork$1.label;
        if (i11 == 0) {
            cc.l.a(objD);
            y yVar = this.dispatchers.getDefault();
            InitializeStateError$doWork$2 initializeStateError$doWork$2 = new InitializeStateError$doWork$2(params, null);
            initializeStateError$doWork$1.label = 1;
            objD = f.d(yVar, initializeStateError$doWork$2, initializeStateError$doWork$1);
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
        return getMetricNameForInitializeTask(fv.f15047q);
    }
}
