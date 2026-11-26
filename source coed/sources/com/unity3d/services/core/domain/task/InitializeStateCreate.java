package com.unity3d.services.core.domain.task;

import androidx.appcompat.widget.x;
import cc.k;
import com.unity3d.services.core.configuration.Configuration;
import com.unity3d.services.core.domain.ISDKDispatchers;
import gc.d;
import hc.a;
import kotlin.jvm.internal.l;
import zc.f;
import zc.y;

/* JADX INFO: loaded from: classes3.dex */
public final class InitializeStateCreate extends MetricTask<Params, Configuration> {
    private final ISDKDispatchers dispatchers;

    public static final class Params implements BaseParams {
        private final Configuration config;
        private final String webViewData;

        public Params(Configuration configuration, String str) {
            this.config = configuration;
            this.webViewData = str;
        }

        public static /* synthetic */ Params copy$default(Params params, Configuration configuration, String str, int i10, Object obj) {
            if ((i10 & 1) != 0) {
                configuration = params.config;
            }
            if ((i10 & 2) != 0) {
                str = params.webViewData;
            }
            return params.copy(configuration, str);
        }

        public final Configuration component1() {
            return this.config;
        }

        public final String component2() {
            return this.webViewData;
        }

        public final Params copy(Configuration configuration, String str) {
            return new Params(configuration, str);
        }

        public boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            if (!(obj instanceof Params)) {
                return false;
            }
            Params params = (Params) obj;
            return l.a(this.config, params.config) && l.a(this.webViewData, params.webViewData);
        }

        public final Configuration getConfig() {
            return this.config;
        }

        public final String getWebViewData() {
            return this.webViewData;
        }

        public int hashCode() {
            return this.webViewData.hashCode() + (this.config.hashCode() * 31);
        }

        public String toString() {
            StringBuilder sb2 = new StringBuilder("Params(config=");
            sb2.append(this.config);
            sb2.append(", webViewData=");
            return x.e(sb2, this.webViewData, ')');
        }
    }

    public InitializeStateCreate(ISDKDispatchers iSDKDispatchers) {
        this.dispatchers = iSDKDispatchers;
    }

    @Override // com.unity3d.services.core.domain.task.BaseTask
    /* JADX INFO: renamed from: doWork-gIAlu-s */
    public /* bridge */ /* synthetic */ Object mo230doWorkgIAlus(BaseParams baseParams, d dVar) {
        return m241doWorkgIAlus((Params) baseParams, (d<? super k<? extends Configuration>>) dVar);
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    /* JADX INFO: renamed from: doWork-gIAlu-s, reason: not valid java name */
    public Object m241doWorkgIAlus(Params params, d<? super k<? extends Configuration>> dVar) {
        InitializeStateCreate$doWork$1 initializeStateCreate$doWork$1;
        if (dVar instanceof InitializeStateCreate$doWork$1) {
            initializeStateCreate$doWork$1 = (InitializeStateCreate$doWork$1) dVar;
            int i10 = initializeStateCreate$doWork$1.label;
            if ((i10 & Integer.MIN_VALUE) != 0) {
                initializeStateCreate$doWork$1.label = i10 - Integer.MIN_VALUE;
            } else {
                initializeStateCreate$doWork$1 = new InitializeStateCreate$doWork$1(this, dVar);
            }
        } else {
            initializeStateCreate$doWork$1 = new InitializeStateCreate$doWork$1(this, dVar);
        }
        Object objD = initializeStateCreate$doWork$1.result;
        int i11 = initializeStateCreate$doWork$1.label;
        if (i11 == 0) {
            cc.l.a(objD);
            y yVar = this.dispatchers.getDefault();
            InitializeStateCreate$doWork$2 initializeStateCreate$doWork$2 = new InitializeStateCreate$doWork$2(params, null);
            initializeStateCreate$doWork$1.label = 1;
            objD = f.d(yVar, initializeStateCreate$doWork$2, initializeStateCreate$doWork$1);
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
        return getMetricNameForInitializeTask("create_web_view");
    }
}
