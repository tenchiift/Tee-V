package com.unity3d.ads.core.domain;

import android.content.Context;
import androidx.lifecycle.s;
import cc.k;
import cc.l;
import com.google.android.gms.tasks.OnCompleteListener;
import com.google.android.gms.tasks.Task;
import com.unity3d.ads.core.configuration.AlternativeFlowReader;
import com.unity3d.ads.core.configuration.MediationTraitsMetadataReader;
import com.unity3d.services.core.di.ServiceProvider;
import com.unity3d.services.core.domain.ISDKDispatchers;
import com.unity3d.services.core.network.core.CronetClient;
import com.unity3d.services.core.network.core.CronetEngineBuilderFactory;
import com.unity3d.services.core.network.core.HttpClient;
import com.unity3d.services.core.network.core.LegacyHttpClient;
import com.unity3d.services.core.network.core.OkHttp3Client;
import ic.c;
import ic.e;
import id.d;
import java.util.Collections;
import java.util.Locale;
import okhttp3.OkHttpClient;
import org.chromium.net.CronetEngine;
import xc.n;
import yc.b;
import yc.g;
import zc.g2;
import zc.i;

/* JADX INFO: loaded from: classes3.dex */
public final class AndroidHttpClientProvider implements HttpClientProvider {
    private final AlternativeFlowReader alternativeFlowReader;
    private HttpClient cachedClient;
    private final Context context;
    private final CronetEngineBuilderFactory cronetEngineBuilderFactory;
    private final ISDKDispatchers dispatchers;
    private final MediationTraitsMetadataReader mediationTraitsMetadataReader;
    private final id.a mutex = new d();
    private final SendDiagnosticEvent sendDiagnosticEvent;

    /* JADX INFO: renamed from: com.unity3d.ads.core.domain.AndroidHttpClientProvider$createHttpClient$1, reason: invalid class name */
    @e(c = "com.unity3d.ads.core.domain.AndroidHttpClientProvider", f = "AndroidHttpClientProvider.kt", l = {74}, m = "createHttpClient")
    public static final class AnonymousClass1 extends c {
        long J$0;
        Object L$0;
        Object L$1;
        int label;
        /* synthetic */ Object result;

        public AnonymousClass1(gc.d<? super AnonymousClass1> dVar) {
            super(dVar);
        }

        @Override // ic.a
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return AndroidHttpClientProvider.this.createHttpClient(this);
        }
    }

    /* JADX INFO: renamed from: com.unity3d.ads.core.domain.AndroidHttpClientProvider$invoke$1, reason: invalid class name and case insensitive filesystem */
    @e(c = "com.unity3d.ads.core.domain.AndroidHttpClientProvider", f = "AndroidHttpClientProvider.kt", l = {134, 57}, m = "invoke")
    public static final class C04711 extends c {
        Object L$0;
        Object L$1;
        int label;
        /* synthetic */ Object result;

        public C04711(gc.d<? super C04711> dVar) {
            super(dVar);
        }

        @Override // ic.a
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return AndroidHttpClientProvider.this.invoke(this);
        }
    }

    public AndroidHttpClientProvider(AlternativeFlowReader alternativeFlowReader, ISDKDispatchers iSDKDispatchers, SendDiagnosticEvent sendDiagnosticEvent, Context context, CronetEngineBuilderFactory cronetEngineBuilderFactory, MediationTraitsMetadataReader mediationTraitsMetadataReader) {
        this.alternativeFlowReader = alternativeFlowReader;
        this.dispatchers = iSDKDispatchers;
        this.sendDiagnosticEvent = sendDiagnosticEvent;
        this.context = context;
        this.cronetEngineBuilderFactory = cronetEngineBuilderFactory;
        this.mediationTraitsMetadataReader = mediationTraitsMetadataReader;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final Object buildNetworkClient(final Context context, final ISDKDispatchers iSDKDispatchers, final HttpClientSelection httpClientSelection, gc.d<? super HttpClient> dVar) {
        final i iVar = new i(1, androidx.appcompat.widget.i.n(dVar));
        iVar.s();
        j8.a.a(context).addOnCompleteListener(s.e(iSDKDispatchers.getIo()), new OnCompleteListener() { // from class: com.unity3d.ads.core.domain.AndroidHttpClientProvider$buildNetworkClient$2$1
            @Override // com.google.android.gms.tasks.OnCompleteListener
            public final void onComplete(Task<Void> task) {
                String message;
                String str = "Errored without message.";
                if (!task.isSuccessful()) {
                    SendDiagnosticEvent sendDiagnosticEvent = this.this$0.sendDiagnosticEvent;
                    Exception exception = task.getException();
                    if (exception != null && (message = exception.getMessage()) != null) {
                        str = message;
                    }
                    SendDiagnosticEvent.DefaultImpls.invoke$default(sendDiagnosticEvent, "native_cronet_install_error", null, Collections.singletonMap("reason", str), null, null, null, 58, null);
                    iVar.resumeWith(this.this$0.getOkHttp3Client());
                    return;
                }
                try {
                    CronetEngine.Builder builderCreateCronetEngineBuilder = this.this$0.cronetEngineBuilderFactory.createCronetEngineBuilder(context);
                    if (httpClientSelection == HttpClientSelection.CRONET_WITH_QUIC) {
                        builderCreateCronetEngineBuilder.enableQuic(true);
                        builderCreateCronetEngineBuilder.addQuicHint("TryRoom", 443, 443);
                        builderCreateCronetEngineBuilder.addQuicHint(ServiceProvider.CDN_CREATIVES_HOST, 443, 443);
                    }
                    iVar.resumeWith(new CronetClient(builderCreateCronetEngineBuilder.build(), iSDKDispatchers));
                } catch (Throwable th2) {
                    SendDiagnosticEvent sendDiagnosticEvent2 = this.this$0.sendDiagnosticEvent;
                    String message2 = th2.getMessage();
                    SendDiagnosticEvent.DefaultImpls.invoke$default(sendDiagnosticEvent2, "native_cronet_engine_error", null, Collections.singletonMap("reason", message2 != null ? message2 : "Errored without message."), null, null, null, 58, null);
                    iVar.resumeWith(this.this$0.getOkHttp3Client());
                }
            }
        });
        return iVar.r();
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Code duplicated, block: B:32:0x0077  */
    /* JADX WARN: Code duplicated, block: B:8:0x0014  */
    public final Object createHttpClient(gc.d<? super HttpClient> dVar) throws Throwable {
        AnonymousClass1 anonymousClass1;
        Object aVar;
        HttpClientSelection httpClientSelection;
        HttpClientSelection httpClientSelection2;
        AndroidHttpClientProvider androidHttpClientProvider;
        long j;
        String str;
        if (dVar instanceof AnonymousClass1) {
            anonymousClass1 = (AnonymousClass1) dVar;
            int i10 = anonymousClass1.label;
            if ((i10 & Integer.MIN_VALUE) != 0) {
                anonymousClass1.label = i10 - Integer.MIN_VALUE;
            } else {
                anonymousClass1 = new AnonymousClass1(dVar);
            }
        } else {
            anonymousClass1 = new AnonymousClass1(dVar);
        }
        AnonymousClass1 anonymousClass2 = anonymousClass1;
        Object objC = anonymousClass2.result;
        int i11 = anonymousClass2.label;
        if (i11 == 0) {
            l.a(objC);
            if (!this.alternativeFlowReader.invoke()) {
                return new LegacyHttpClient(this.dispatchers);
            }
            String stringTrait = this.mediationTraitsMetadataReader.getStringTrait(MediationTraitsMetadataReader.USE_HTTP_CLIENT);
            if (stringTrait != null) {
                try {
                    aVar = HttpClientSelection.valueOf(stringTrait.toUpperCase(Locale.ROOT));
                } catch (Throwable th2) {
                    aVar = new k.a(th2);
                }
                if (aVar instanceof k.a) {
                    aVar = null;
                }
                httpClientSelection = (HttpClientSelection) aVar;
                if (httpClientSelection == null) {
                    httpClientSelection = HttpClientSelection.CRONET_WITHOUT_QUIC;
                }
            } else {
                httpClientSelection = HttpClientSelection.CRONET_WITHOUT_QUIC;
            }
            httpClientSelection2 = httpClientSelection;
            long jB = yc.e.b();
            AndroidHttpClientProvider$createHttpClient$client$1 androidHttpClientProvider$createHttpClient$client$1 = new AndroidHttpClientProvider$createHttpClient$client$1(httpClientSelection2, this, null);
            anonymousClass2.L$0 = this;
            anonymousClass2.L$1 = httpClientSelection2;
            anonymousClass2.J$0 = jB;
            anonymousClass2.label = 1;
            objC = g2.c(500L, androidHttpClientProvider$createHttpClient$client$1, anonymousClass2);
            hc.a aVar2 = hc.a.f23978a;
            if (objC == aVar2) {
                return aVar2;
            }
            androidHttpClientProvider = this;
            j = jB;
        } else {
            if (i11 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            j = anonymousClass2.J$0;
            httpClientSelection2 = (HttpClientSelection) anonymousClass2.L$1;
            androidHttpClientProvider = (AndroidHttpClientProvider) anonymousClass2.L$0;
            l.a(objC);
        }
        HttpClient httpClient = (HttpClient) objC;
        double dF = b.f(g.a.b(j), yc.d.MILLISECONDS);
        if (n.y(httpClientSelection2.name(), "CRONET", false)) {
            if (httpClient == null) {
                str = "native_cronet_timeout";
            } else {
                str = httpClient instanceof CronetClient ? "native_cronet_success_time" : "native_cronet_failure_time";
            }
            SendDiagnosticEvent.DefaultImpls.invoke$default(androidHttpClientProvider.sendDiagnosticEvent, str, new Double(dF), null, null, null, null, 60, null);
        }
        return httpClient == null ? androidHttpClientProvider.getOkHttp3Client() : httpClient;
    }

    public final OkHttp3Client getOkHttp3Client() {
        return new OkHttp3Client(this.dispatchers, new OkHttpClient());
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r1v0, types: [int] */
    /* JADX WARN: Type inference failed for: r1v1, types: [id.a] */
    /* JADX WARN: Type inference failed for: r1v12 */
    /* JADX WARN: Type inference failed for: r1v13 */
    /* JADX WARN: Type inference failed for: r1v5, types: [id.a] */
    @Override // com.unity3d.ads.core.domain.HttpClientProvider
    public Object invoke(gc.d<? super HttpClient> dVar) {
        C04711 c04711;
        AndroidHttpClientProvider androidHttpClientProvider;
        id.a aVar;
        AndroidHttpClientProvider androidHttpClientProvider2;
        if (dVar instanceof C04711) {
            c04711 = (C04711) dVar;
            int i10 = c04711.label;
            if ((i10 & Integer.MIN_VALUE) != 0) {
                c04711.label = i10 - Integer.MIN_VALUE;
            } else {
                c04711 = new C04711(dVar);
            }
        } else {
            c04711 = new C04711(dVar);
        }
        Object objCreateHttpClient = c04711.result;
        ?? r10 = c04711.label;
        hc.a aVar2 = hc.a.f23978a;
        try {
            if (r10 == 0) {
                l.a(objCreateHttpClient);
                id.a aVar3 = this.mutex;
                c04711.L$0 = this;
                c04711.L$1 = aVar3;
                c04711.label = 1;
                if (aVar3.c(c04711) != aVar2) {
                    androidHttpClientProvider = this;
                    aVar = aVar3;
                }
                return aVar2;
            }
            if (r10 == 1) {
                id.a aVar4 = (id.a) c04711.L$1;
                androidHttpClientProvider = (AndroidHttpClientProvider) c04711.L$0;
                l.a(objCreateHttpClient);
                aVar = aVar4;
            } else {
                if (r10 != 2) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                id.a aVar5 = (id.a) c04711.L$1;
                androidHttpClientProvider2 = (AndroidHttpClientProvider) c04711.L$0;
                l.a(objCreateHttpClient);
                r10 = aVar5;
            }
            HttpClient httpClient = (HttpClient) objCreateHttpClient;
            androidHttpClientProvider2.cachedClient = httpClient;
            r10.b(null);
            return httpClient;
            HttpClient httpClient2 = androidHttpClientProvider.cachedClient;
            if (httpClient2 != null) {
                aVar.b(null);
                return httpClient2;
            }
            c04711.L$0 = androidHttpClientProvider;
            c04711.L$1 = aVar;
            c04711.label = 2;
            objCreateHttpClient = androidHttpClientProvider.createHttpClient(c04711);
            if (objCreateHttpClient != aVar2) {
                androidHttpClientProvider2 = androidHttpClientProvider;
                r10 = aVar;
                HttpClient httpClient3 = (HttpClient) objCreateHttpClient;
                androidHttpClientProvider2.cachedClient = httpClient3;
                r10.b(null);
                return httpClient3;
            }
            return aVar2;
        } catch (Throwable th2) {
            r10.b(null);
            throw th2;
        }
    }
}
