package com.unity3d.services.core.domain.task;

import androidx.appcompat.widget.x;
import cc.k;
import com.unity3d.ads.core.domain.HttpClientProvider;
import com.unity3d.services.core.configuration.Configuration;
import com.unity3d.services.core.domain.ISDKDispatchers;
import gc.d;
import hc.a;
import kotlin.jvm.internal.l;
import zc.f;
import zc.y;

/* JADX INFO: loaded from: classes3.dex */
public final class InitializeStateLoadWeb extends MetricTask<Params, LoadWebResult> {
    private final ISDKDispatchers dispatchers;
    private final HttpClientProvider httpClientProvider;
    private final InitializeStateNetworkError initializeStateNetworkError;

    public static final class LoadWebResult {
        private final Configuration config;
        private final String webViewDataString;

        public LoadWebResult(Configuration configuration, String str) {
            this.config = configuration;
            this.webViewDataString = str;
        }

        public static /* synthetic */ LoadWebResult copy$default(LoadWebResult loadWebResult, Configuration configuration, String str, int i10, Object obj) {
            if ((i10 & 1) != 0) {
                configuration = loadWebResult.config;
            }
            if ((i10 & 2) != 0) {
                str = loadWebResult.webViewDataString;
            }
            return loadWebResult.copy(configuration, str);
        }

        public final Configuration component1() {
            return this.config;
        }

        public final String component2() {
            return this.webViewDataString;
        }

        public final LoadWebResult copy(Configuration configuration, String str) {
            return new LoadWebResult(configuration, str);
        }

        public boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            if (!(obj instanceof LoadWebResult)) {
                return false;
            }
            LoadWebResult loadWebResult = (LoadWebResult) obj;
            return l.a(this.config, loadWebResult.config) && l.a(this.webViewDataString, loadWebResult.webViewDataString);
        }

        public final Configuration getConfig() {
            return this.config;
        }

        public final String getWebViewDataString() {
            return this.webViewDataString;
        }

        public int hashCode() {
            return this.webViewDataString.hashCode() + (this.config.hashCode() * 31);
        }

        public String toString() {
            StringBuilder sb2 = new StringBuilder("LoadWebResult(config=");
            sb2.append(this.config);
            sb2.append(", webViewDataString=");
            return x.e(sb2, this.webViewDataString, ')');
        }
    }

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

    public InitializeStateLoadWeb(ISDKDispatchers iSDKDispatchers, InitializeStateNetworkError initializeStateNetworkError, HttpClientProvider httpClientProvider) {
        this.dispatchers = iSDKDispatchers;
        this.initializeStateNetworkError = initializeStateNetworkError;
        this.httpClientProvider = httpClientProvider;
    }

    @Override // com.unity3d.services.core.domain.task.BaseTask
    /* JADX INFO: renamed from: doWork-gIAlu-s */
    public /* bridge */ /* synthetic */ Object mo230doWorkgIAlus(BaseParams baseParams, d dVar) {
        return m244doWorkgIAlus((Params) baseParams, (d<? super k<LoadWebResult>>) dVar);
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    /* JADX INFO: renamed from: doWork-gIAlu-s, reason: not valid java name */
    public Object m244doWorkgIAlus(Params params, d<? super k<LoadWebResult>> dVar) {
        InitializeStateLoadWeb$doWork$1 initializeStateLoadWeb$doWork$1;
        if (dVar instanceof InitializeStateLoadWeb$doWork$1) {
            initializeStateLoadWeb$doWork$1 = (InitializeStateLoadWeb$doWork$1) dVar;
            int i10 = initializeStateLoadWeb$doWork$1.label;
            if ((i10 & Integer.MIN_VALUE) != 0) {
                initializeStateLoadWeb$doWork$1.label = i10 - Integer.MIN_VALUE;
            } else {
                initializeStateLoadWeb$doWork$1 = new InitializeStateLoadWeb$doWork$1(this, dVar);
            }
        } else {
            initializeStateLoadWeb$doWork$1 = new InitializeStateLoadWeb$doWork$1(this, dVar);
        }
        Object objD = initializeStateLoadWeb$doWork$1.result;
        int i11 = initializeStateLoadWeb$doWork$1.label;
        if (i11 == 0) {
            cc.l.a(objD);
            y yVar = this.dispatchers.getDefault();
            InitializeStateLoadWeb$doWork$2 initializeStateLoadWeb$doWork$2 = new InitializeStateLoadWeb$doWork$2(params, this, null);
            initializeStateLoadWeb$doWork$1.label = 1;
            objD = f.d(yVar, initializeStateLoadWeb$doWork$2, initializeStateLoadWeb$doWork$1);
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
        return getMetricNameForInitializeTask("download_web_view");
    }
}
