package com.unity3d.services.core.di;

import a1.d;
import a1.i;
import a1.j;
import android.content.Context;
import android.os.Handler;
import android.os.Looper;
import com.unity3d.ads.core.data.datasource.AndroidByteStringDataSource;
import com.unity3d.ads.core.data.datasource.ByteStringDataSource;
import com.unity3d.ads.core.data.model.ByteStringSerializer;
import com.unity3d.ads.core.data.model.WebViewConfigurationStoreSerializer;
import com.unity3d.ads.core.data.repository.DiagnosticEventRepository;
import com.unity3d.ads.core.extensions.ContextExtensionsKt;
import com.unity3d.ads.datastore.ByteStringStoreOuterClass;
import com.unity3d.ads.datastore.WebviewConfigurationStore;
import com.unity3d.services.UnityAdsConstants;
import com.unity3d.services.ads.measurements.MeasurementsService;
import com.unity3d.services.ads.token.AsyncTokenStorage;
import com.unity3d.services.ads.token.InMemoryAsyncTokenStorage;
import com.unity3d.services.ads.token.TokenStorage;
import com.unity3d.services.ads.topics.TopicsService;
import com.unity3d.services.core.device.StorageManager;
import com.unity3d.services.core.device.VolumeChange;
import com.unity3d.services.core.device.VolumeChangeMonitor;
import com.unity3d.services.core.domain.ISDKDispatchers;
import com.unity3d.services.core.domain.SDKDispatchers;
import com.unity3d.services.core.misc.JsonStorage;
import com.unity3d.services.core.properties.ClientProperties;
import com.unity3d.services.core.request.metrics.SDKMetrics;
import com.unity3d.services.core.request.metrics.SDKMetricsSender;
import com.unity3d.services.core.webview.bridge.SharedInstances;
import ed.r;
import gatewayprotocol.v1.AdOperationsConfigurationKt;
import gatewayprotocol.v1.DiagnosticEventsConfigurationKt;
import gatewayprotocol.v1.FeatureFlagsKt;
import gatewayprotocol.v1.NativeConfigurationKt;
import gatewayprotocol.v1.NativeConfigurationOuterClass;
import gatewayprotocol.v1.RequestPolicyKt;
import gatewayprotocol.v1.RequestRetryPolicyKt;
import gatewayprotocol.v1.RequestTimeoutPolicyKt;
import gd.c;
import java.io.File;
import java.util.Collections;
import kotlin.jvm.internal.m;
import pc.a;
import zc.a2;
import zc.b0;
import zc.c0;
import zc.d0;
import zc.j1;
import zc.m1;
import zc.r0;
import zc.y;
import zc.z;

/* JADX INFO: loaded from: classes3.dex */
public final class UnityAdsModule {

    /* JADX INFO: renamed from: com.unity3d.services.core.di.UnityAdsModule$glInfoDataStore$1, reason: invalid class name */
    public static final class AnonymousClass1 extends m implements a<File> {
        final /* synthetic */ Context $context;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public AnonymousClass1(Context context) {
            super(0);
            this.$context = context;
        }

        @Override // pc.a
        public final File invoke() {
            return ContextExtensionsKt.unityAdsDataStoreFile(this.$context, ServiceProvider.DATA_STORE_GL_INFO);
        }
    }

    /* JADX INFO: renamed from: com.unity3d.services.core.di.UnityAdsModule$provideByteStringDataStore$1, reason: invalid class name and case insensitive filesystem */
    public static final class C05371 extends m implements a<File> {
        final /* synthetic */ Context $context;
        final /* synthetic */ String $dataStoreFile;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public C05371(Context context, String str) {
            super(0);
            this.$context = context;
            this.$dataStoreFile = str;
        }

        @Override // pc.a
        public final File invoke() {
            return ContextExtensionsKt.unityAdsDataStoreFile(this.$context, this.$dataStoreFile);
        }
    }

    /* JADX INFO: renamed from: com.unity3d.services.core.di.UnityAdsModule$webViewConfigurationDataStore$1, reason: invalid class name and case insensitive filesystem */
    public static final class C05381 extends m implements a<File> {
        final /* synthetic */ Context $context;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public C05381(Context context) {
            super(0);
            this.$context = context;
        }

        @Override // pc.a
        public final File invoke() {
            return ContextExtensionsKt.unityAdsDataStoreFile(this.$context, ServiceProvider.DATA_STORE_WEBVIEW_CONFIG);
        }
    }

    private final NativeConfigurationOuterClass.AdOperationsConfiguration getDefaultAdOperations() {
        AdOperationsConfigurationKt.Dsl dsl_create = AdOperationsConfigurationKt.Dsl.Companion._create(NativeConfigurationOuterClass.AdOperationsConfiguration.newBuilder());
        dsl_create.setLoadTimeoutMs(30000);
        dsl_create.setShowTimeoutMs(10000);
        dsl_create.setGetTokenTimeoutMs(UnityAdsConstants.AdOperations.GET_TOKEN_TIMEOUT_MS);
        return dsl_create._build();
    }

    private final NativeConfigurationOuterClass.RequestPolicy getDefaultRequestPolicy() {
        RequestPolicyKt.Dsl dsl_create = RequestPolicyKt.Dsl.Companion._create(NativeConfigurationOuterClass.RequestPolicy.newBuilder());
        dsl_create.setRetryPolicy(getDefaultRequestRetryPolicy());
        dsl_create.setTimeoutPolicy(getDefaultRequestTimeoutPolicy());
        return dsl_create._build();
    }

    private final NativeConfigurationOuterClass.RequestRetryPolicy getDefaultRequestRetryPolicy() {
        RequestRetryPolicyKt.Dsl dsl_create = RequestRetryPolicyKt.Dsl.Companion._create(NativeConfigurationOuterClass.RequestRetryPolicy.newBuilder());
        dsl_create.setMaxDuration(120000);
        dsl_create.setRetryWaitBase(500);
        dsl_create.setRetryJitterPct(0.1f);
        dsl_create.setShouldStoreLocally(false);
        dsl_create.setRetryMaxInterval(UnityAdsConstants.RequestPolicy.RETRY_MAX_INTERVAL);
        dsl_create.setRetryScalingFactor(2.0f);
        return dsl_create._build();
    }

    private final NativeConfigurationOuterClass.RequestTimeoutPolicy getDefaultRequestTimeoutPolicy() {
        RequestTimeoutPolicyKt.Dsl dsl_create = RequestTimeoutPolicyKt.Dsl.Companion._create(NativeConfigurationOuterClass.RequestTimeoutPolicy.newBuilder());
        dsl_create.setConnectTimeoutMs(30000);
        dsl_create.setReadTimeoutMs(30000);
        dsl_create.setWriteTimeoutMs(30000);
        dsl_create.setOverallTimeoutMs(30000);
        return dsl_create._build();
    }

    private final ByteStringDataSource provideByteStringDataSource(i<ByteStringStoreOuterClass.ByteStringStore> iVar) {
        return new AndroidByteStringDataSource(iVar);
    }

    private final i<ByteStringStoreOuterClass.ByteStringStore> provideByteStringDataStore(Context context, y yVar, String str) {
        return j.a(new ByteStringSerializer(), null, null, d0.a(yVar.plus(new a2())), new C05371(context, str), 4);
    }

    private final JsonStorage provideJsonStorage(StorageManager.StorageType storageType) {
        if (StorageManager.init(ClientProperties.getApplicationContext())) {
            return StorageManager.getStorage(storageType);
        }
        throw new IllegalStateException("StorageManager failed to initialize");
    }

    public final Context androidContext() {
        return ClientProperties.getApplicationContext();
    }

    public final AsyncTokenStorage asyncTokenStorage(TokenStorage tokenStorage, SDKMetricsSender sDKMetricsSender) {
        return new InMemoryAsyncTokenStorage(null, new Handler(Looper.getMainLooper()), sDKMetricsSender, tokenStorage);
    }

    public final ByteStringDataSource auidDataStore(i<ByteStringStoreOuterClass.ByteStringStore> iVar) {
        return provideByteStringDataSource(iVar);
    }

    public final y defaultDispatcher() {
        return r0.f37554a;
    }

    public final NativeConfigurationOuterClass.NativeConfiguration defaultNativeConfiguration() {
        NativeConfigurationKt.Dsl dsl_create = NativeConfigurationKt.Dsl.Companion._create(NativeConfigurationOuterClass.NativeConfiguration.newBuilder());
        dsl_create.setAdOperations(getDefaultAdOperations());
        dsl_create.setInitPolicy(getDefaultRequestPolicy());
        dsl_create.setAdPolicy(getDefaultRequestPolicy());
        dsl_create.setOtherPolicy(getDefaultRequestPolicy());
        dsl_create.setOperativeEventPolicy(getDefaultRequestPolicy());
        DiagnosticEventsConfigurationKt.Dsl dsl_create2 = DiagnosticEventsConfigurationKt.Dsl.Companion._create(NativeConfigurationOuterClass.DiagnosticEventsConfiguration.newBuilder());
        dsl_create2.setEnabled(true);
        dsl_create2.setMaxBatchSize(10);
        dsl_create2.setMaxBatchIntervalMs(30000);
        dsl_create2.setTtmEnabled(false);
        dsl_create.setDiagnosticEvents(dsl_create2._build());
        FeatureFlagsKt.Dsl dsl_create3 = FeatureFlagsKt.Dsl.Companion._create(NativeConfigurationOuterClass.FeatureFlags.newBuilder());
        dsl_create3.setBoldSdkNextSessionEnabled(true);
        dsl_create.setFeatureFlags(dsl_create3._build());
        dsl_create.setMaxExtrasSizeKb(4);
        return dsl_create._build();
    }

    public final ByteStringDataSource gatewayCacheDataStore(i<ByteStringStoreOuterClass.ByteStringStore> iVar) {
        return provideByteStringDataSource(iVar);
    }

    public final i<ByteStringStoreOuterClass.ByteStringStore> gatewayDataStore(Context context, y yVar) {
        return provideByteStringDataStore(context, yVar, ServiceProvider.DATA_STORE_GATEWAY_CACHE);
    }

    public final c0 getTokenCoroutineScope(ISDKDispatchers iSDKDispatchers, z zVar, j1 j1Var) {
        return d0.a(j1Var.plus(iSDKDispatchers.getDefault()).plus(new b0(ServiceProvider.NAMED_GET_TOKEN_SCOPE)).plus(zVar));
    }

    public final i<ByteStringStoreOuterClass.ByteStringStore> glInfoDataStore(Context context, y yVar, d<ByteStringStoreOuterClass.ByteStringStore> dVar) {
        return j.a(new ByteStringSerializer(), null, Collections.singletonList(dVar), d0.a(yVar.plus(new a2())), new AnonymousClass1(context), 2);
    }

    public final ByteStringDataSource glInfoDataStore(i<ByteStringStoreOuterClass.ByteStringStore> iVar) {
        return provideByteStringDataSource(iVar);
    }

    public final i<ByteStringStoreOuterClass.ByteStringStore> iapTransactionDataStore(Context context, y yVar) {
        return provideByteStringDataStore(context, yVar, ServiceProvider.DATA_STORE_IAP_TRANSACTION);
    }

    public final ByteStringDataSource iapTransactionDataStore(i<ByteStringStoreOuterClass.ByteStringStore> iVar) {
        return provideByteStringDataSource(iVar);
    }

    public final ByteStringDataSource idfiDataStore(i<ByteStringStoreOuterClass.ByteStringStore> iVar) {
        return provideByteStringDataSource(iVar);
    }

    public final c0 initCoroutineScope(ISDKDispatchers iSDKDispatchers, z zVar, j1 j1Var) {
        return d0.a(j1Var.plus(iSDKDispatchers.getDefault()).plus(new b0(ServiceProvider.NAMED_INIT_SCOPE)).plus(zVar));
    }

    public final y ioDispatcher() {
        return r0.f37555b;
    }

    public final c0 loadCoroutineScope(ISDKDispatchers iSDKDispatchers, z zVar, j1 j1Var) {
        return d0.a(j1Var.plus(iSDKDispatchers.getDefault()).plus(new b0(ServiceProvider.NAMED_LOAD_SCOPE)).plus(zVar));
    }

    public final y mainDispatcher() {
        c cVar = r0.f37554a;
        return r.f22573a;
    }

    public final MeasurementsService measurementService(Context context, ISDKDispatchers iSDKDispatchers) {
        return new MeasurementsService(context, iSDKDispatchers, SharedInstances.INSTANCE.getWebViewEventSender());
    }

    public final JsonStorage memoryJsonStorage() {
        return provideJsonStorage(StorageManager.StorageType.MEMORY);
    }

    public final i<ByteStringStoreOuterClass.ByteStringStore> nativeConfigurationDataStore(Context context, y yVar) {
        return provideByteStringDataStore(context, yVar, ServiceProvider.DATA_STORE_NATIVE_CONFIG);
    }

    public final ByteStringDataSource nativeConfigurationDataStore(i<ByteStringStoreOuterClass.ByteStringStore> iVar) {
        return provideByteStringDataSource(iVar);
    }

    public final c0 offerwallSignalsCoroutineScope(ISDKDispatchers iSDKDispatchers, z zVar, j1 j1Var) {
        return d0.a(j1Var.plus(iSDKDispatchers.getDefault()).plus(new b0(ServiceProvider.NAMED_OFFERWALL_SCOPE)).plus(zVar));
    }

    public final c0 omidCoroutineScope(ISDKDispatchers iSDKDispatchers, z zVar, j1 j1Var) {
        return d0.a(j1Var.plus(iSDKDispatchers.getDefault()).plus(new b0(ServiceProvider.NAMED_OMID_SCOPE)).plus(zVar));
    }

    public final i<ByteStringStoreOuterClass.ByteStringStore> privacyDataStore(Context context, y yVar) {
        return provideByteStringDataStore(context, yVar, ServiceProvider.DATA_STORE_PRIVACY);
    }

    public final ByteStringDataSource privacyDataStore(i<ByteStringStoreOuterClass.ByteStringStore> iVar) {
        return provideByteStringDataSource(iVar);
    }

    public final i<ByteStringStoreOuterClass.ByteStringStore> privacyFsmDataStore(Context context, y yVar) {
        return provideByteStringDataStore(context, yVar, ServiceProvider.DATA_STORE_PRIVACY_FSM);
    }

    public final ByteStringDataSource privacyFsmDataStore(i<ByteStringStoreOuterClass.ByteStringStore> iVar) {
        return provideByteStringDataSource(iVar);
    }

    public final JsonStorage privateJsonStorage() {
        return provideJsonStorage(StorageManager.StorageType.PRIVATE);
    }

    public final j1 publicApiJob(DiagnosticEventRepository diagnosticEventRepository) {
        m1 m1Var = new m1();
        m1Var.w(new UnityAdsModule$publicApiJob$1$1(diagnosticEventRepository));
        return m1Var;
    }

    public final JsonStorage publicJsonStorage() {
        return provideJsonStorage(StorageManager.StorageType.PUBLIC);
    }

    public final c0 scarSignalsCoroutineScope(ISDKDispatchers iSDKDispatchers, z zVar, j1 j1Var) {
        return d0.a(j1Var.plus(iSDKDispatchers.getDefault()).plus(new b0(ServiceProvider.NAMED_SCAR_SCOPE)).plus(zVar));
    }

    public final ISDKDispatchers sdkDispatchers() {
        return new SDKDispatchers();
    }

    public final SDKMetricsSender sdkMetrics() {
        return SDKMetrics.getInstance();
    }

    public final c0 showCoroutineScope(ISDKDispatchers iSDKDispatchers, z zVar, j1 j1Var) {
        return d0.a(j1Var.plus(iSDKDispatchers.getDefault()).plus(new b0(ServiceProvider.NAMED_SHOW_SCOPE)).plus(zVar));
    }

    public final TopicsService topicsService(Context context, ISDKDispatchers iSDKDispatchers) {
        return new TopicsService(context, iSDKDispatchers, SharedInstances.INSTANCE.getWebViewEventSender());
    }

    public final c0 transactionCoroutineScope(ISDKDispatchers iSDKDispatchers, z zVar, j1 j1Var) {
        return d0.a(j1Var.plus(iSDKDispatchers.getDefault()).plus(new b0(ServiceProvider.NAMED_TRANSACTION_SCOPE)).plus(zVar));
    }

    public final VolumeChangeMonitor volumeChangeMonitor(VolumeChange volumeChange) {
        return new VolumeChangeMonitor(SharedInstances.INSTANCE.getWebViewEventSender(), volumeChange);
    }

    public final i<WebviewConfigurationStore.WebViewConfigurationStore> webViewConfigurationDataStore(Context context, y yVar) {
        return j.a(new WebViewConfigurationStoreSerializer(), null, null, d0.a(yVar.plus(new a2())), new C05381(context), 4);
    }
}
