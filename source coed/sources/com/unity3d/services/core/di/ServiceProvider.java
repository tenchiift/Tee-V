package com.unity3d.services.core.di;

import a1.d;
import a1.i;
import android.content.Context;
import cc.r;
import com.unity3d.ads.adplayer.AdPlayerScope;
import com.unity3d.ads.adplayer.AndroidWebViewClient;
import com.unity3d.ads.core.configuration.AlternativeFlowReader;
import com.unity3d.ads.core.configuration.AndroidManifestIntPropertyReader;
import com.unity3d.ads.core.configuration.CommonAlternativeFlowReader;
import com.unity3d.ads.core.configuration.ForceAlternativeFlow;
import com.unity3d.ads.core.configuration.GameServerIdReader;
import com.unity3d.ads.core.configuration.MediationInitBlobMetadataReader;
import com.unity3d.ads.core.configuration.MediationTraitsMetadataReader;
import com.unity3d.ads.core.data.datasource.AnalyticsDataSource;
import com.unity3d.ads.core.data.datasource.AndroidAnalyticsDataSource;
import com.unity3d.ads.core.data.datasource.AndroidAppSetIdDataSource;
import com.unity3d.ads.core.data.datasource.AndroidDeveloperConsentDataSource;
import com.unity3d.ads.core.data.datasource.AndroidDynamicDeviceInfoDataSource;
import com.unity3d.ads.core.data.datasource.AndroidFIdDataSource;
import com.unity3d.ads.core.data.datasource.AndroidFIdExistenceDataSource;
import com.unity3d.ads.core.data.datasource.AndroidInstallReferrerDataSource;
import com.unity3d.ads.core.data.datasource.AndroidLegacyConfigStoreDataSource;
import com.unity3d.ads.core.data.datasource.AndroidLegacyUserConsentDataSource;
import com.unity3d.ads.core.data.datasource.AndroidLifecycleDataSource;
import com.unity3d.ads.core.data.datasource.AndroidLocalCacheDataSource;
import com.unity3d.ads.core.data.datasource.AndroidMediationDataSource;
import com.unity3d.ads.core.data.datasource.AndroidPrivacyDeviceInfoDataSource;
import com.unity3d.ads.core.data.datasource.AndroidRemoteCacheDataSource;
import com.unity3d.ads.core.data.datasource.AndroidStaticDeviceInfoDataSource;
import com.unity3d.ads.core.data.datasource.AndroidStoreDataSource;
import com.unity3d.ads.core.data.datasource.AndroidTcfDataSource;
import com.unity3d.ads.core.data.datasource.AndroidUnityBootConfigDataSource;
import com.unity3d.ads.core.data.datasource.AndroidUnityInfoDataSource;
import com.unity3d.ads.core.data.datasource.ByteStringDataSource;
import com.unity3d.ads.core.data.datasource.CacheDataSource;
import com.unity3d.ads.core.data.datasource.CachedFIdDataSource;
import com.unity3d.ads.core.data.datasource.DeveloperConsentDataSource;
import com.unity3d.ads.core.data.datasource.DynamicDeviceInfoDataSource;
import com.unity3d.ads.core.data.datasource.FIdDataSource;
import com.unity3d.ads.core.data.datasource.FIdExistenceDataSource;
import com.unity3d.ads.core.data.datasource.FetchGLInfoDataMigration;
import com.unity3d.ads.core.data.datasource.InstallReferrerDataSource;
import com.unity3d.ads.core.data.datasource.LegacyUserConsentDataSource;
import com.unity3d.ads.core.data.datasource.LifecycleDataSource;
import com.unity3d.ads.core.data.datasource.MediationDataSource;
import com.unity3d.ads.core.data.datasource.PrivacyDeviceInfoDataSource;
import com.unity3d.ads.core.data.datasource.StaticDeviceInfoDataSource;
import com.unity3d.ads.core.data.datasource.StoreDataSource;
import com.unity3d.ads.core.data.datasource.TcfDataSource;
import com.unity3d.ads.core.data.datasource.UnityBootConfigDataSource;
import com.unity3d.ads.core.data.datasource.UniversalRequestDataSource;
import com.unity3d.ads.core.data.datasource.UniversalRequestDataStoreProvider;
import com.unity3d.ads.core.data.datasource.WebviewConfigurationDataSource;
import com.unity3d.ads.core.data.manager.AndroidOfferwallManager;
import com.unity3d.ads.core.data.manager.AndroidOmidManager;
import com.unity3d.ads.core.data.manager.AndroidSDKPropertiesManager;
import com.unity3d.ads.core.data.manager.AndroidScarManager;
import com.unity3d.ads.core.data.manager.AndroidStorageManager;
import com.unity3d.ads.core.data.manager.OfferwallManager;
import com.unity3d.ads.core.data.manager.OmidManager;
import com.unity3d.ads.core.data.manager.SDKPropertiesManager;
import com.unity3d.ads.core.data.manager.ScarManager;
import com.unity3d.ads.core.data.manager.StorageManager;
import com.unity3d.ads.core.data.manager.TransactionEventManager;
import com.unity3d.ads.core.data.model.OperationType;
import com.unity3d.ads.core.data.repository.AdRepository;
import com.unity3d.ads.core.data.repository.AndroidAdRepository;
import com.unity3d.ads.core.data.repository.AndroidCacheRepository;
import com.unity3d.ads.core.data.repository.AndroidCampaignRepository;
import com.unity3d.ads.core.data.repository.AndroidDeveloperConsentRepository;
import com.unity3d.ads.core.data.repository.AndroidDeviceInfoRepository;
import com.unity3d.ads.core.data.repository.AndroidDiagnosticEventRepository;
import com.unity3d.ads.core.data.repository.AndroidLegacyUserConsentRepository;
import com.unity3d.ads.core.data.repository.AndroidMediationRepository;
import com.unity3d.ads.core.data.repository.AndroidOpenMeasurementRepository;
import com.unity3d.ads.core.data.repository.AndroidSessionRepository;
import com.unity3d.ads.core.data.repository.AndroidTcfRepository;
import com.unity3d.ads.core.data.repository.AndroidTransactionEventRepository;
import com.unity3d.ads.core.data.repository.CacheRepository;
import com.unity3d.ads.core.data.repository.CampaignRepository;
import com.unity3d.ads.core.data.repository.DeveloperConsentRepository;
import com.unity3d.ads.core.data.repository.DeviceInfoRepository;
import com.unity3d.ads.core.data.repository.DiagnosticEventRepository;
import com.unity3d.ads.core.data.repository.FocusRepository;
import com.unity3d.ads.core.data.repository.LegacyUserConsentRepository;
import com.unity3d.ads.core.data.repository.MediationRepository;
import com.unity3d.ads.core.data.repository.OpenMeasurementRepository;
import com.unity3d.ads.core.data.repository.OperativeEventRepository;
import com.unity3d.ads.core.data.repository.OrientationRepository;
import com.unity3d.ads.core.data.repository.SessionRepository;
import com.unity3d.ads.core.data.repository.TcfRepository;
import com.unity3d.ads.core.data.repository.TransactionEventRepository;
import com.unity3d.ads.core.domain.AndroidBuildHeaderBiddingToken;
import com.unity3d.ads.core.domain.AndroidCacheWebViewAssets;
import com.unity3d.ads.core.domain.AndroidExecuteAdViewerRequest;
import com.unity3d.ads.core.domain.AndroidGenerateByteStringId;
import com.unity3d.ads.core.domain.AndroidGetAdDataRefreshRequest;
import com.unity3d.ads.core.domain.AndroidGetAdPlayerConfigRequest;
import com.unity3d.ads.core.domain.AndroidGetAdPlayerContext;
import com.unity3d.ads.core.domain.AndroidGetAdRequest;
import com.unity3d.ads.core.domain.AndroidGetAdRequestPolicy;
import com.unity3d.ads.core.domain.AndroidGetClientInfo;
import com.unity3d.ads.core.domain.AndroidGetInitializationCompletedRequest;
import com.unity3d.ads.core.domain.AndroidGetInitializationData;
import com.unity3d.ads.core.domain.AndroidGetInitializationRequest;
import com.unity3d.ads.core.domain.AndroidGetInitializationRequestPayload;
import com.unity3d.ads.core.domain.AndroidGetIsAdActivity;
import com.unity3d.ads.core.domain.AndroidGetLifecycleFlow;
import com.unity3d.ads.core.domain.AndroidGetLimitedSessionToken;
import com.unity3d.ads.core.domain.AndroidGetOpenGLRendererInfo;
import com.unity3d.ads.core.domain.AndroidGetSafeguardedInitializationPolicy;
import com.unity3d.ads.core.domain.AndroidGetSharedDataTimestamps;
import com.unity3d.ads.core.domain.AndroidGetUniversalRequestForPayLoad;
import com.unity3d.ads.core.domain.AndroidGetUniversalRequestSharedData;
import com.unity3d.ads.core.domain.AndroidGetWebViewContainerUseCase;
import com.unity3d.ads.core.domain.AndroidHandleFocusCounters;
import com.unity3d.ads.core.domain.AndroidHandleGatewayAdResponse;
import com.unity3d.ads.core.domain.AndroidHandleGatewayInitializationResponse;
import com.unity3d.ads.core.domain.AndroidHandleGatewayUniversalResponse;
import com.unity3d.ads.core.domain.AndroidHandleOpenUrl;
import com.unity3d.ads.core.domain.AndroidHttpClientProvider;
import com.unity3d.ads.core.domain.AndroidInitializeBoldSDK;
import com.unity3d.ads.core.domain.AndroidIntentCreation;
import com.unity3d.ads.core.domain.AndroidLoad;
import com.unity3d.ads.core.domain.AndroidRefresh;
import com.unity3d.ads.core.domain.AndroidRemoveUrlQuery;
import com.unity3d.ads.core.domain.AndroidSendDiagnosticEvent;
import com.unity3d.ads.core.domain.AndroidSendWebViewClientErrorDiagnostics;
import com.unity3d.ads.core.domain.AndroidShow;
import com.unity3d.ads.core.domain.AndroidTestDataInfo;
import com.unity3d.ads.core.domain.AndroidTriggerInitializationCompletedRequest;
import com.unity3d.ads.core.domain.AwaitInitialization;
import com.unity3d.ads.core.domain.BuildHeaderBiddingToken;
import com.unity3d.ads.core.domain.CacheFile;
import com.unity3d.ads.core.domain.CacheWebViewAssets;
import com.unity3d.ads.core.domain.CheckForGameIdAndTestModeChanges;
import com.unity3d.ads.core.domain.CleanAssets;
import com.unity3d.ads.core.domain.CleanUpWhenOpportunityExpires;
import com.unity3d.ads.core.domain.CommonAwaitInitialization;
import com.unity3d.ads.core.domain.CommonCacheFile;
import com.unity3d.ads.core.domain.CommonCheckForGameIdAndTestModeChanges;
import com.unity3d.ads.core.domain.CommonCleanAssets;
import com.unity3d.ads.core.domain.CommonCreateFile;
import com.unity3d.ads.core.domain.CommonGetAdObject;
import com.unity3d.ads.core.domain.CommonGetAdPlayer;
import com.unity3d.ads.core.domain.CommonGetCacheDirectory;
import com.unity3d.ads.core.domain.CommonGetFileExtensionFromUrl;
import com.unity3d.ads.core.domain.CommonGetGameId;
import com.unity3d.ads.core.domain.CommonGetHeaderBiddingToken;
import com.unity3d.ads.core.domain.CommonGetInitializationState;
import com.unity3d.ads.core.domain.CommonGetIsFileCache;
import com.unity3d.ads.core.domain.CommonGetWebViewBridgeUseCase;
import com.unity3d.ads.core.domain.CommonInitAwaitingGetHeaderBiddingToken;
import com.unity3d.ads.core.domain.CommonMediationInfoConverter;
import com.unity3d.ads.core.domain.CommonMediationProviderParser;
import com.unity3d.ads.core.domain.CommonSafeCallbackInvoke;
import com.unity3d.ads.core.domain.CommonSetGameId;
import com.unity3d.ads.core.domain.CommonSetInitializationState;
import com.unity3d.ads.core.domain.CommonShouldAllowInitialization;
import com.unity3d.ads.core.domain.CommonTokenNumberProvider;
import com.unity3d.ads.core.domain.CommonValidateGameId;
import com.unity3d.ads.core.domain.CreateFile;
import com.unity3d.ads.core.domain.ExecuteAdViewerRequest;
import com.unity3d.ads.core.domain.GetAdDataRefreshRequest;
import com.unity3d.ads.core.domain.GetAdObject;
import com.unity3d.ads.core.domain.GetAdPlayer;
import com.unity3d.ads.core.domain.GetAdPlayerConfigRequest;
import com.unity3d.ads.core.domain.GetAdRequest;
import com.unity3d.ads.core.domain.GetAsyncHeaderBiddingToken;
import com.unity3d.ads.core.domain.GetByteStringId;
import com.unity3d.ads.core.domain.GetCacheDirectory;
import com.unity3d.ads.core.domain.GetCachedAsset;
import com.unity3d.ads.core.domain.GetClientInfo;
import com.unity3d.ads.core.domain.GetFileExtensionFromUrl;
import com.unity3d.ads.core.domain.GetGameId;
import com.unity3d.ads.core.domain.GetHeaderBiddingToken;
import com.unity3d.ads.core.domain.GetInitRequestPolicy;
import com.unity3d.ads.core.domain.GetInitializationCompletedRequest;
import com.unity3d.ads.core.domain.GetInitializationData;
import com.unity3d.ads.core.domain.GetInitializationRequest;
import com.unity3d.ads.core.domain.GetInitializationRequestPayload;
import com.unity3d.ads.core.domain.GetInitializationState;
import com.unity3d.ads.core.domain.GetIsFileCache;
import com.unity3d.ads.core.domain.GetLatestWebViewConfiguration;
import com.unity3d.ads.core.domain.GetLimitedSessionToken;
import com.unity3d.ads.core.domain.GetOpenGLRendererInfo;
import com.unity3d.ads.core.domain.GetOperativeEventRequestPolicy;
import com.unity3d.ads.core.domain.GetOtherRequestPolicy;
import com.unity3d.ads.core.domain.GetPrivacyUpdateRequest;
import com.unity3d.ads.core.domain.GetRequestPolicy;
import com.unity3d.ads.core.domain.GetSafeguardedInitializationPolicy;
import com.unity3d.ads.core.domain.GetSharedDataTimestamps;
import com.unity3d.ads.core.domain.GetUniversalRequestForPayLoad;
import com.unity3d.ads.core.domain.GetUniversalRequestSharedData;
import com.unity3d.ads.core.domain.GetWebViewBridgeUseCase;
import com.unity3d.ads.core.domain.HandleDebugSettings;
import com.unity3d.ads.core.domain.HandleGatewayAdResponse;
import com.unity3d.ads.core.domain.HandleGatewayInitializationResponse;
import com.unity3d.ads.core.domain.HandleGatewayUniversalResponse;
import com.unity3d.ads.core.domain.HandleInvocationsFromAdViewer;
import com.unity3d.ads.core.domain.HandleOpenUrl;
import com.unity3d.ads.core.domain.HttpClientProvider;
import com.unity3d.ads.core.domain.InitializeBoldSDK;
import com.unity3d.ads.core.domain.IntentCreation;
import com.unity3d.ads.core.domain.LegacyLoadUseCase;
import com.unity3d.ads.core.domain.LegacyShowUseCase;
import com.unity3d.ads.core.domain.Load;
import com.unity3d.ads.core.domain.MediationInfoConverter;
import com.unity3d.ads.core.domain.MediationProviderParser;
import com.unity3d.ads.core.domain.Refresh;
import com.unity3d.ads.core.domain.RemoveUrlQuery;
import com.unity3d.ads.core.domain.SafeCallbackInvoke;
import com.unity3d.ads.core.domain.SendDiagnosticEvent;
import com.unity3d.ads.core.domain.SendPrivacyUpdateRequest;
import com.unity3d.ads.core.domain.SendWebViewClientErrorDiagnostics;
import com.unity3d.ads.core.domain.SetGameId;
import com.unity3d.ads.core.domain.SetInitializationState;
import com.unity3d.ads.core.domain.ShouldAllowInitialization;
import com.unity3d.ads.core.domain.Show;
import com.unity3d.ads.core.domain.TokenNumberProvider;
import com.unity3d.ads.core.domain.TriggerInitializationCompletedRequest;
import com.unity3d.ads.core.domain.TriggerInitializeListener;
import com.unity3d.ads.core.domain.ValidateExtrasSize;
import com.unity3d.ads.core.domain.ValidateGameId;
import com.unity3d.ads.core.domain.attribution.AndroidAttribution;
import com.unity3d.ads.core.domain.billing.CommonProductDetailsFetcher;
import com.unity3d.ads.core.domain.billing.IsBillingClientAvailable;
import com.unity3d.ads.core.domain.billing.ProductDetailsFetcher;
import com.unity3d.ads.core.domain.billing.ProductDetailsFetcherWithFallback;
import com.unity3d.ads.core.domain.events.AndroidGetTransactionData;
import com.unity3d.ads.core.domain.events.AndroidHandleGatewayEventResponse;
import com.unity3d.ads.core.domain.events.CommonGetTransactionRequest;
import com.unity3d.ads.core.domain.events.CommonUniversalRequestTtlValidator;
import com.unity3d.ads.core.domain.events.DiagnosticEventObserver;
import com.unity3d.ads.core.domain.events.EventObservers;
import com.unity3d.ads.core.domain.events.GetDiagnosticEventBatchRequest;
import com.unity3d.ads.core.domain.events.GetDiagnosticEventRequest;
import com.unity3d.ads.core.domain.events.GetOperativeEventApi;
import com.unity3d.ads.core.domain.events.GetOperativeEventRequest;
import com.unity3d.ads.core.domain.events.GetTransactionData;
import com.unity3d.ads.core.domain.events.GetTransactionRequest;
import com.unity3d.ads.core.domain.events.HandleGatewayEventResponse;
import com.unity3d.ads.core.domain.events.OperativeEventObserver;
import com.unity3d.ads.core.domain.events.TransactionEventObserver;
import com.unity3d.ads.core.domain.events.UniversalRequestEventSender;
import com.unity3d.ads.core.domain.events.UniversalRequestTtlValidator;
import com.unity3d.ads.core.domain.offerwall.GetIsOfferwallAdReady;
import com.unity3d.ads.core.domain.offerwall.LoadOfferwallAd;
import com.unity3d.ads.core.domain.om.AndroidInitializeOMSDK;
import com.unity3d.ads.core.domain.om.AndroidOmFinishSession;
import com.unity3d.ads.core.domain.om.AndroidOmImpressionOccurred;
import com.unity3d.ads.core.domain.om.AndroidOmInteraction;
import com.unity3d.ads.core.domain.om.AndroidOmStartSession;
import com.unity3d.ads.core.domain.om.CommonGetOmData;
import com.unity3d.ads.core.domain.om.CommonIsOMActivated;
import com.unity3d.ads.core.domain.om.GetOmData;
import com.unity3d.ads.core.domain.om.InitializeOMSDK;
import com.unity3d.ads.core.domain.om.IsOMActivated;
import com.unity3d.ads.core.domain.om.OmFinishSession;
import com.unity3d.ads.core.domain.om.OmImpressionOccurred;
import com.unity3d.ads.core.domain.privacy.DeveloperConsentFlattenerRulesUseCase;
import com.unity3d.ads.core.domain.privacy.FlattenerRulesUseCase;
import com.unity3d.ads.core.domain.privacy.LegacyUserConsentFlattenerRulesUseCase;
import com.unity3d.ads.core.domain.scar.AndroidFetchSignalsAndSendUseCase;
import com.unity3d.ads.core.domain.scar.CommonScarEligibleEffectiveUseCase;
import com.unity3d.ads.core.domain.scar.CommonScarEventReceiver;
import com.unity3d.ads.core.domain.scar.FetchSignalsAndSendUseCase;
import com.unity3d.ads.core.domain.scar.GetAndroidTokenEventRequest;
import com.unity3d.ads.core.domain.scar.GetHbTokenEventRequest;
import com.unity3d.ads.core.domain.scar.HandleAndroidGetTokenRequest;
import com.unity3d.ads.core.domain.scar.HandleGetTokenRequest;
import com.unity3d.ads.core.domain.scar.LoadScarAd;
import com.unity3d.ads.core.domain.scar.ScarEligibleEffectiveUseCase;
import com.unity3d.ads.core.domain.scar.ScarTimeHackFixer;
import com.unity3d.ads.core.domain.work.BackgroundWorker;
import com.unity3d.ads.core.domain.work.DiagnosticEventRequestWorkModifier;
import com.unity3d.ads.core.domain.work.DownloadPriorityQueue;
import com.unity3d.ads.core.log.Logger;
import com.unity3d.ads.core.log.UnityLogger;
import com.unity3d.ads.core.utils.CommonCoroutineTimer;
import com.unity3d.ads.core.utils.CoroutineTimer;
import com.unity3d.ads.datastore.ByteStringStoreOuterClass;
import com.unity3d.ads.datastore.WebviewConfigurationStore;
import com.unity3d.ads.gatewayclient.AndroidRequestUrlFactory;
import com.unity3d.ads.gatewayclient.CommonGatewayClient;
import com.unity3d.ads.gatewayclient.GatewayClient;
import com.unity3d.ads.gatewayclient.RequestUrlFactory;
import com.unity3d.services.SDKErrorHandler;
import com.unity3d.services.ads.gmascar.GMA;
import com.unity3d.services.ads.gmascar.GMAScarAdapterBridge;
import com.unity3d.services.ads.gmascar.utils.GMAEventSender;
import com.unity3d.services.ads.measurements.MeasurementsService;
import com.unity3d.services.ads.offerwall.OfferwallAdapterBridge;
import com.unity3d.services.ads.token.AsyncTokenStorage;
import com.unity3d.services.ads.token.InMemoryTokenStorage;
import com.unity3d.services.ads.token.TokenStorage;
import com.unity3d.services.ads.topics.TopicsService;
import com.unity3d.services.core.configuration.ConfigurationReader;
import com.unity3d.services.core.device.VolumeChange;
import com.unity3d.services.core.device.VolumeChangeContentObserver;
import com.unity3d.services.core.device.VolumeChangeMonitor;
import com.unity3d.services.core.domain.ISDKDispatchers;
import com.unity3d.services.core.domain.task.ConfigFileFromLocalStorage;
import com.unity3d.services.core.domain.task.InitializeSDK;
import com.unity3d.services.core.domain.task.InitializeStateComplete;
import com.unity3d.services.core.domain.task.InitializeStateConfig;
import com.unity3d.services.core.domain.task.InitializeStateConfigWithLoader;
import com.unity3d.services.core.domain.task.InitializeStateCreate;
import com.unity3d.services.core.domain.task.InitializeStateError;
import com.unity3d.services.core.domain.task.InitializeStateLoadCache;
import com.unity3d.services.core.domain.task.InitializeStateLoadWeb;
import com.unity3d.services.core.domain.task.InitializeStateNetworkError;
import com.unity3d.services.core.domain.task.InitializeStateReset;
import com.unity3d.services.core.misc.JsonStorage;
import com.unity3d.services.core.network.core.CronetEngineBuilderFactory;
import com.unity3d.services.core.network.core.HttpClient;
import com.unity3d.services.core.network.domain.CleanupDirectory;
import com.unity3d.services.core.properties.ClientProperties;
import com.unity3d.services.core.request.metrics.SDKMetricsSender;
import com.unity3d.services.core.webview.bridge.IEventSender;
import com.unity3d.services.core.webview.bridge.SharedInstances;
import com.unity3d.services.store.StoreMonitor;
import com.unity3d.services.store.StoreWebViewEventSender;
import com.unity3d.services.store.core.GatewayStoreExceptionHandler;
import com.unity3d.services.store.core.StoreEventListenerFactory;
import com.unity3d.services.store.core.StoreExceptionHandler;
import com.unity3d.services.store.gpbl.bridges.billingclient.BillingClientAdapter;
import com.unity3d.services.store.gpbl.bridges.billingclient.BillingClientAdapterFactory;
import gatewayprotocol.v1.NativeConfigurationOuterClass;
import gc.g;
import ic.e;
import kotlin.jvm.internal.b0;
import kotlin.jvm.internal.m;
import pc.a;
import pc.l;
import pc.p;
import zc.c0;
import zc.f;
import zc.j1;
import zc.y;
import zc.z;

/* JADX INFO: loaded from: classes3.dex */
public final class ServiceProvider implements IServiceProvider {
    public static final String CDN_CREATIVES_HOST = "cdn-creatives-cf-prd.acquire.unity3dusercontent.com";
    public static final int CDN_CREATIVES_PORT = 443;
    public static final String DATA_STORE_GATEWAY_CACHE = "gateway_cache.pb";
    public static final String DATA_STORE_GL_INFO = "glinfo.pb";
    public static final String DATA_STORE_IAP_TRANSACTION = "iap_transaction.pb";
    public static final String DATA_STORE_NATIVE_CONFIG = "native_configuration.pb";
    public static final String DATA_STORE_PRIVACY = "privacy.pb";
    public static final String DATA_STORE_PRIVACY_FSM = "privacy_fsm.pb";
    public static final String DATA_STORE_UNIVERSAL_REQUEST = "universal_request.pb";
    public static final String DATA_STORE_WEBVIEW_CONFIG = "webview_config.pb";
    public static final String DEFAULT_DISPATCHER = "default_dispatcher";
    public static final String DEV_CONSENT_PRIVACY_RULES = "dev_consent_privacy_rules";
    public static final String DIAGNOSTICS_EVENT_SENDER = "diagnostics";
    public static final String GATEWAY_HOST = "TryRoom";
    public static final int GATEWAY_PORT = 443;
    public static final long HTTP_CACHE_DISK_SIZE = 20971520;
    public static final long HTTP_CLIENT_FETCH_TIMEOUT = 500;
    public static final ServiceProvider INSTANCE;
    public static final String IO_DISPATCHER = "io_dispatcher";
    public static final String LEGACY_PRIVACY_RULES = "legacy_privacy_rules";
    public static final String MAIN_DISPATCHER = "main_dispatcher";
    public static final String NAMED_AD_REQ = "ad_req";
    public static final String NAMED_GET_TOKEN_SCOPE = "get_token_scope";
    public static final String NAMED_INIT_REQ = "init_req";
    public static final String NAMED_INIT_SCOPE = "init_scope";
    public static final String NAMED_LOAD_SCOPE = "load_scope";
    public static final String NAMED_LOCAL = "local";
    public static final String NAMED_OFFERWALL_SCOPE = "offerwall_scope";
    public static final String NAMED_OMID_SCOPE = "omid_scope";
    public static final String NAMED_OPERATIVE_REQ = "op_event_req";
    public static final String NAMED_OTHER_REQ = "other_req";
    public static final String NAMED_PUBLIC_JOB = "public_job";
    public static final String NAMED_REMOTE = "remote";
    public static final String NAMED_SCAR_SCOPE = "scar_scope";
    public static final String NAMED_SDK = "sdk";
    public static final String NAMED_SHOW_SCOPE = "show_scope";
    public static final String NAMED_TRANSACTION_SCOPE = "transaction_scope";
    public static final String OPERATIVE_EVENT_SENDER = "operative";
    public static final String PREF_GL_INFO = "glinfo";
    public static final long SCAR_SIGNALS_FETCH_TIMEOUT = 50000;
    public static final long SCAR_VERSION_FETCH_TIMEOUT = 5000;
    public static final String UNIVERSAL_EVENT_SENDER = "universal";
    private static final IServicesRegistry serviceRegistry;

    /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1, reason: invalid class name */
    public static final class AnonymousClass1 extends m implements l<ServicesRegistry, r> {
        public static final AnonymousClass1 INSTANCE = new AnonymousClass1();

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$1, reason: invalid class name and collision with other inner class name */
        public static final class C02011 extends m implements a<Context> {
            public static final C02011 INSTANCE = new C02011();

            public C02011() {
                super(0);
            }

            @Override // pc.a
            public final Context invoke() {
                return ClientProperties.getApplicationContext();
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$10, reason: invalid class name */
        public static final class AnonymousClass10 extends m implements a<c0> {
            final /* synthetic */ UnityAdsModule $moduleInstance;
            final /* synthetic */ ServicesRegistry $this_registry;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass10(UnityAdsModule unityAdsModule, ServicesRegistry servicesRegistry) {
                super(0);
                this.$moduleInstance = unityAdsModule;
                this.$this_registry = servicesRegistry;
            }

            @Override // pc.a
            public final c0 invoke() {
                return this.$moduleInstance.transactionCoroutineScope((ISDKDispatchers) this.$this_registry.resolveService(new ServiceKey("", b0.a(ISDKDispatchers.class))), (z) this.$this_registry.resolveService(new ServiceKey(ServiceProvider.NAMED_SDK, b0.a(z.class))), (j1) this.$this_registry.resolveService(new ServiceKey(ServiceProvider.NAMED_PUBLIC_JOB, b0.a(j1.class))));
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$100, reason: invalid class name */
        public static final class AnonymousClass100 extends m implements a<TokenNumberProvider> {
            final /* synthetic */ ServicesRegistry $this_registry;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass100(ServicesRegistry servicesRegistry) {
                super(0);
                this.$this_registry = servicesRegistry;
            }

            @Override // pc.a
            public final TokenNumberProvider invoke() {
                return new CommonTokenNumberProvider((SessionRepository) this.$this_registry.resolveService(new ServiceKey("", b0.a(SessionRepository.class))));
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$101, reason: invalid class name */
        public static final class AnonymousClass101 extends m implements a<GetInitializationData> {
            final /* synthetic */ ServicesRegistry $this_registry;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass101(ServicesRegistry servicesRegistry) {
                super(0);
                this.$this_registry = servicesRegistry;
            }

            @Override // pc.a
            public final GetInitializationData invoke() {
                return new AndroidGetInitializationData((GetInitializationRequestPayload) this.$this_registry.resolveService(new ServiceKey("", b0.a(GetInitializationRequestPayload.class))), (GetUniversalRequestSharedData) this.$this_registry.resolveService(new ServiceKey("", b0.a(GetUniversalRequestSharedData.class))));
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$102, reason: invalid class name */
        public static final class AnonymousClass102 extends m implements a<MediationInitBlobMetadataReader> {
            final /* synthetic */ ServicesRegistry $this_registry;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass102(ServicesRegistry servicesRegistry) {
                super(0);
                this.$this_registry = servicesRegistry;
            }

            @Override // pc.a
            public final MediationInitBlobMetadataReader invoke() {
                return new MediationInitBlobMetadataReader((JsonStorage) this.$this_registry.resolveService(new ServiceKey("MEMORY", b0.a(JsonStorage.class))));
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$103, reason: invalid class name */
        public static final class AnonymousClass103 extends m implements a<GetInitializationRequestPayload> {
            final /* synthetic */ ServicesRegistry $this_registry;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass103(ServicesRegistry servicesRegistry) {
                super(0);
                this.$this_registry = servicesRegistry;
            }

            @Override // pc.a
            public final GetInitializationRequestPayload invoke() {
                return new AndroidGetInitializationRequestPayload((GetClientInfo) this.$this_registry.resolveService(new ServiceKey("", b0.a(GetClientInfo.class))), (SessionRepository) this.$this_registry.resolveService(new ServiceKey("", b0.a(SessionRepository.class))), (DeviceInfoRepository) this.$this_registry.resolveService(new ServiceKey("", b0.a(DeviceInfoRepository.class))), (LegacyUserConsentRepository) this.$this_registry.resolveService(new ServiceKey("", b0.a(LegacyUserConsentRepository.class))), (MediationInitBlobMetadataReader) this.$this_registry.resolveService(new ServiceKey("", b0.a(MediationInitBlobMetadataReader.class))), (InstallReferrerDataSource) this.$this_registry.resolveService(new ServiceKey("", b0.a(InstallReferrerDataSource.class))));
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$104, reason: invalid class name */
        public static final class AnonymousClass104 extends m implements a<GetInitializationState> {
            final /* synthetic */ ServicesRegistry $this_registry;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass104(ServicesRegistry servicesRegistry) {
                super(0);
                this.$this_registry = servicesRegistry;
            }

            @Override // pc.a
            public final GetInitializationState invoke() {
                return new CommonGetInitializationState((SessionRepository) this.$this_registry.resolveService(new ServiceKey("", b0.a(SessionRepository.class))), (SDKPropertiesManager) this.$this_registry.resolveService(new ServiceKey("", b0.a(SDKPropertiesManager.class))));
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$105, reason: invalid class name */
        public static final class AnonymousClass105 extends m implements a<GetIsFileCache> {
            final /* synthetic */ ServicesRegistry $this_registry;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass105(ServicesRegistry servicesRegistry) {
                super(0);
                this.$this_registry = servicesRegistry;
            }

            @Override // pc.a
            public final GetIsFileCache invoke() {
                return new CommonGetIsFileCache((CacheRepository) this.$this_registry.resolveService(new ServiceKey("", b0.a(CacheRepository.class))), (SendDiagnosticEvent) this.$this_registry.resolveService(new ServiceKey("", b0.a(SendDiagnosticEvent.class))));
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$106, reason: invalid class name */
        public static final class AnonymousClass106 extends m implements a<SetInitializationState> {
            final /* synthetic */ ServicesRegistry $this_registry;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass106(ServicesRegistry servicesRegistry) {
                super(0);
                this.$this_registry = servicesRegistry;
            }

            @Override // pc.a
            public final SetInitializationState invoke() {
                return new CommonSetInitializationState((SessionRepository) this.$this_registry.resolveService(new ServiceKey("", b0.a(SessionRepository.class))), (SDKPropertiesManager) this.$this_registry.resolveService(new ServiceKey("", b0.a(SDKPropertiesManager.class))));
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$107, reason: invalid class name */
        public static final class AnonymousClass107 extends m implements a<GetRequestPolicy> {
            final /* synthetic */ ServicesRegistry $this_registry;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass107(ServicesRegistry servicesRegistry) {
                super(0);
                this.$this_registry = servicesRegistry;
            }

            @Override // pc.a
            public final GetRequestPolicy invoke() {
                return new AndroidGetAdRequestPolicy((SessionRepository) this.$this_registry.resolveService(new ServiceKey("", b0.a(SessionRepository.class))));
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$108, reason: invalid class name */
        public static final class AnonymousClass108 extends m implements a<GetAdDataRefreshRequest> {
            final /* synthetic */ ServicesRegistry $this_registry;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass108(ServicesRegistry servicesRegistry) {
                super(0);
                this.$this_registry = servicesRegistry;
            }

            @Override // pc.a
            public final GetAdDataRefreshRequest invoke() {
                return new AndroidGetAdDataRefreshRequest((GetUniversalRequestForPayLoad) this.$this_registry.resolveService(new ServiceKey("", b0.a(GetUniversalRequestForPayLoad.class))), (SessionRepository) this.$this_registry.resolveService(new ServiceKey("", b0.a(SessionRepository.class))), (DeviceInfoRepository) this.$this_registry.resolveService(new ServiceKey("", b0.a(DeviceInfoRepository.class))), (CampaignRepository) this.$this_registry.resolveService(new ServiceKey("", b0.a(CampaignRepository.class))));
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$109, reason: invalid class name */
        public static final class AnonymousClass109 extends m implements a<GetAdPlayerConfigRequest> {
            final /* synthetic */ ServicesRegistry $this_registry;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass109(ServicesRegistry servicesRegistry) {
                super(0);
                this.$this_registry = servicesRegistry;
            }

            @Override // pc.a
            public final GetAdPlayerConfigRequest invoke() {
                return new AndroidGetAdPlayerConfigRequest((GetUniversalRequestForPayLoad) this.$this_registry.resolveService(new ServiceKey("", b0.a(GetUniversalRequestForPayLoad.class))), (MediationInfoConverter) this.$this_registry.resolveService(new ServiceKey("", b0.a(MediationInfoConverter.class))));
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$11, reason: invalid class name */
        public static final class AnonymousClass11 extends m implements a<c0> {
            final /* synthetic */ UnityAdsModule $moduleInstance;
            final /* synthetic */ ServicesRegistry $this_registry;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass11(UnityAdsModule unityAdsModule, ServicesRegistry servicesRegistry) {
                super(0);
                this.$moduleInstance = unityAdsModule;
                this.$this_registry = servicesRegistry;
            }

            @Override // pc.a
            public final c0 invoke() {
                return this.$moduleInstance.getTokenCoroutineScope((ISDKDispatchers) this.$this_registry.resolveService(new ServiceKey("", b0.a(ISDKDispatchers.class))), (z) this.$this_registry.resolveService(new ServiceKey(ServiceProvider.NAMED_SDK, b0.a(z.class))), (j1) this.$this_registry.resolveService(new ServiceKey(ServiceProvider.NAMED_PUBLIC_JOB, b0.a(j1.class))));
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$110, reason: invalid class name */
        public static final class AnonymousClass110 extends m implements a<AndroidGetAdPlayerContext> {
            final /* synthetic */ ServicesRegistry $this_registry;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass110(ServicesRegistry servicesRegistry) {
                super(0);
                this.$this_registry = servicesRegistry;
            }

            @Override // pc.a
            public final AndroidGetAdPlayerContext invoke() {
                return new AndroidGetAdPlayerContext((DeviceInfoRepository) this.$this_registry.resolveService(new ServiceKey("", b0.a(DeviceInfoRepository.class))), (SessionRepository) this.$this_registry.resolveService(new ServiceKey("", b0.a(SessionRepository.class))));
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$111, reason: invalid class name */
        public static final class AnonymousClass111 extends m implements a<GetAdRequest> {
            final /* synthetic */ ServicesRegistry $this_registry;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass111(ServicesRegistry servicesRegistry) {
                super(0);
                this.$this_registry = servicesRegistry;
            }

            @Override // pc.a
            public final GetAdRequest invoke() {
                return new AndroidGetAdRequest((GetUniversalRequestForPayLoad) this.$this_registry.resolveService(new ServiceKey("", b0.a(GetUniversalRequestForPayLoad.class))), (SessionRepository) this.$this_registry.resolveService(new ServiceKey("", b0.a(SessionRepository.class))), (DeviceInfoRepository) this.$this_registry.resolveService(new ServiceKey("", b0.a(DeviceInfoRepository.class))), (CampaignRepository) this.$this_registry.resolveService(new ServiceKey("", b0.a(CampaignRepository.class))), (WebviewConfigurationDataSource) this.$this_registry.resolveService(new ServiceKey("", b0.a(WebviewConfigurationDataSource.class))), (TcfRepository) this.$this_registry.resolveService(new ServiceKey("", b0.a(TcfRepository.class))));
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$112, reason: invalid class name */
        public static final class AnonymousClass112 extends m implements a<GetHbTokenEventRequest> {
            public static final AnonymousClass112 INSTANCE = new AnonymousClass112();

            public AnonymousClass112() {
                super(0);
            }

            @Override // pc.a
            public final GetHbTokenEventRequest invoke() {
                return new GetAndroidTokenEventRequest();
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$113, reason: invalid class name */
        public static final class AnonymousClass113 extends m implements a<CommonScarEventReceiver> {
            final /* synthetic */ ServicesRegistry $this_registry;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass113(ServicesRegistry servicesRegistry) {
                super(0);
                this.$this_registry = servicesRegistry;
            }

            @Override // pc.a
            public final CommonScarEventReceiver invoke() {
                return new CommonScarEventReceiver((c0) this.$this_registry.resolveService(new ServiceKey(ServiceProvider.NAMED_SCAR_SCOPE, b0.a(c0.class))));
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$114, reason: invalid class name */
        public static final class AnonymousClass114 extends m implements a<GMAScarAdapterBridge> {
            final /* synthetic */ ServicesRegistry $this_registry;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass114(ServicesRegistry servicesRegistry) {
                super(0);
                this.$this_registry = servicesRegistry;
            }

            @Override // pc.a
            public final GMAScarAdapterBridge invoke() {
                return GMA.getInstance(new GMAEventSender((IEventSender) this.$this_registry.resolveService(new ServiceKey("", b0.a(CommonScarEventReceiver.class))))).getBridge();
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$115, reason: invalid class name */
        public static final class AnonymousClass115 extends m implements a<ScarTimeHackFixer> {
            final /* synthetic */ ServicesRegistry $this_registry;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass115(ServicesRegistry servicesRegistry) {
                super(0);
                this.$this_registry = servicesRegistry;
            }

            @Override // pc.a
            public final ScarTimeHackFixer invoke() {
                return new ScarTimeHackFixer((SendDiagnosticEvent) this.$this_registry.resolveService(new ServiceKey("", b0.a(SendDiagnosticEvent.class))));
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$116, reason: invalid class name */
        public static final class AnonymousClass116 extends m implements a<ScarManager> {
            final /* synthetic */ ServicesRegistry $this_registry;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass116(ServicesRegistry servicesRegistry) {
                super(0);
                this.$this_registry = servicesRegistry;
            }

            @Override // pc.a
            public final ScarManager invoke() {
                return new AndroidScarManager((CommonScarEventReceiver) this.$this_registry.resolveService(new ServiceKey("", b0.a(CommonScarEventReceiver.class))), (GMAScarAdapterBridge) this.$this_registry.resolveService(new ServiceKey("", b0.a(GMAScarAdapterBridge.class))), (ScarTimeHackFixer) this.$this_registry.resolveService(new ServiceKey("", b0.a(ScarTimeHackFixer.class))));
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$117, reason: invalid class name */
        public static final class AnonymousClass117 extends m implements a<FetchSignalsAndSendUseCase> {
            final /* synthetic */ ServicesRegistry $this_registry;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass117(ServicesRegistry servicesRegistry) {
                super(0);
                this.$this_registry = servicesRegistry;
            }

            @Override // pc.a
            public final FetchSignalsAndSendUseCase invoke() {
                return new AndroidFetchSignalsAndSendUseCase((c0) this.$this_registry.resolveService(new ServiceKey(ServiceProvider.NAMED_SCAR_SCOPE, b0.a(c0.class))), (ScarManager) this.$this_registry.resolveService(new ServiceKey("", b0.a(ScarManager.class))), (HandleGetTokenRequest) this.$this_registry.resolveService(new ServiceKey("", b0.a(HandleGetTokenRequest.class))), (SendDiagnosticEvent) this.$this_registry.resolveService(new ServiceKey("", b0.a(SendDiagnosticEvent.class))), (ScarEligibleEffectiveUseCase) this.$this_registry.resolveService(new ServiceKey("", b0.a(ScarEligibleEffectiveUseCase.class))));
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$118, reason: invalid class name */
        public static final class AnonymousClass118 extends m implements a<LoadScarAd> {
            final /* synthetic */ ServicesRegistry $this_registry;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass118(ServicesRegistry servicesRegistry) {
                super(0);
                this.$this_registry = servicesRegistry;
            }

            @Override // pc.a
            public final LoadScarAd invoke() {
                return new LoadScarAd((ScarManager) this.$this_registry.resolveService(new ServiceKey("", b0.a(ScarManager.class))));
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$119, reason: invalid class name */
        public static final class AnonymousClass119 extends m implements a<HandleGetTokenRequest> {
            final /* synthetic */ ServicesRegistry $this_registry;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass119(ServicesRegistry servicesRegistry) {
                super(0);
                this.$this_registry = servicesRegistry;
            }

            @Override // pc.a
            public final HandleGetTokenRequest invoke() {
                return new HandleAndroidGetTokenRequest((GetUniversalRequestForPayLoad) this.$this_registry.resolveService(new ServiceKey("", b0.a(GetUniversalRequestForPayLoad.class))), (GetHbTokenEventRequest) this.$this_registry.resolveService(new ServiceKey("", b0.a(GetHbTokenEventRequest.class))), (GetRequestPolicy) this.$this_registry.resolveService(new ServiceKey(ServiceProvider.NAMED_OTHER_REQ, b0.a(GetRequestPolicy.class))), (GatewayClient) this.$this_registry.resolveService(new ServiceKey("", b0.a(GatewayClient.class))));
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$12, reason: invalid class name */
        public static final class AnonymousClass12 extends m implements a<c0> {
            final /* synthetic */ UnityAdsModule $moduleInstance;
            final /* synthetic */ ServicesRegistry $this_registry;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass12(UnityAdsModule unityAdsModule, ServicesRegistry servicesRegistry) {
                super(0);
                this.$moduleInstance = unityAdsModule;
                this.$this_registry = servicesRegistry;
            }

            @Override // pc.a
            public final c0 invoke() {
                return this.$moduleInstance.scarSignalsCoroutineScope((ISDKDispatchers) this.$this_registry.resolveService(new ServiceKey("", b0.a(ISDKDispatchers.class))), (z) this.$this_registry.resolveService(new ServiceKey(ServiceProvider.NAMED_SDK, b0.a(z.class))), (j1) this.$this_registry.resolveService(new ServiceKey(ServiceProvider.NAMED_PUBLIC_JOB, b0.a(j1.class))));
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$120, reason: invalid class name */
        public static final class AnonymousClass120 extends m implements a<GetClientInfo> {
            final /* synthetic */ ServicesRegistry $this_registry;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass120(ServicesRegistry servicesRegistry) {
                super(0);
                this.$this_registry = servicesRegistry;
            }

            @Override // pc.a
            public final GetClientInfo invoke() {
                return new AndroidGetClientInfo((SessionRepository) this.$this_registry.resolveService(new ServiceKey("", b0.a(SessionRepository.class))), (MediationRepository) this.$this_registry.resolveService(new ServiceKey("", b0.a(MediationRepository.class))), (OmidManager) this.$this_registry.resolveService(new ServiceKey("", b0.a(OmidManager.class))), (ScarManager) this.$this_registry.resolveService(new ServiceKey("", b0.a(ScarManager.class))), (OfferwallManager) this.$this_registry.resolveService(new ServiceKey("", b0.a(OfferwallManager.class))), (FIdExistenceDataSource) this.$this_registry.resolveService(new ServiceKey("", b0.a(FIdExistenceDataSource.class))));
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$121, reason: invalid class name */
        public static final class AnonymousClass121 extends m implements a<GetInitializationCompletedRequest> {
            final /* synthetic */ ServicesRegistry $this_registry;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass121(ServicesRegistry servicesRegistry) {
                super(0);
                this.$this_registry = servicesRegistry;
            }

            @Override // pc.a
            public final GetInitializationCompletedRequest invoke() {
                return new AndroidGetInitializationCompletedRequest((GetUniversalRequestForPayLoad) this.$this_registry.resolveService(new ServiceKey("", b0.a(GetUniversalRequestForPayLoad.class))), (DeviceInfoRepository) this.$this_registry.resolveService(new ServiceKey("", b0.a(DeviceInfoRepository.class))));
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$122, reason: invalid class name */
        public static final class AnonymousClass122 extends m implements a<GetInitializationRequest> {
            final /* synthetic */ ServicesRegistry $this_registry;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass122(ServicesRegistry servicesRegistry) {
                super(0);
                this.$this_registry = servicesRegistry;
            }

            @Override // pc.a
            public final GetInitializationRequest invoke() {
                return new AndroidGetInitializationRequest((GetInitializationRequestPayload) this.$this_registry.resolveService(new ServiceKey("", b0.a(GetInitializationRequestPayload.class))), (GetUniversalRequestForPayLoad) this.$this_registry.resolveService(new ServiceKey("", b0.a(GetUniversalRequestForPayLoad.class))));
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$123, reason: invalid class name */
        public static final class AnonymousClass123 extends m implements a<GetLimitedSessionToken> {
            final /* synthetic */ ServicesRegistry $this_registry;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass123(ServicesRegistry servicesRegistry) {
                super(0);
                this.$this_registry = servicesRegistry;
            }

            @Override // pc.a
            public final GetLimitedSessionToken invoke() {
                return new AndroidGetLimitedSessionToken((DeviceInfoRepository) this.$this_registry.resolveService(new ServiceKey("", b0.a(DeviceInfoRepository.class))), (SessionRepository) this.$this_registry.resolveService(new ServiceKey("", b0.a(SessionRepository.class))), (MediationRepository) this.$this_registry.resolveService(new ServiceKey("", b0.a(MediationRepository.class))));
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$124, reason: invalid class name */
        public static final class AnonymousClass124 extends m implements a<GetOpenGLRendererInfo> {
            final /* synthetic */ ServicesRegistry $this_registry;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass124(ServicesRegistry servicesRegistry) {
                super(0);
                this.$this_registry = servicesRegistry;
            }

            @Override // pc.a
            public final GetOpenGLRendererInfo invoke() {
                return new AndroidGetOpenGLRendererInfo((SessionRepository) this.$this_registry.resolveService(new ServiceKey("", b0.a(SessionRepository.class))));
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$125, reason: invalid class name */
        public static final class AnonymousClass125 extends m implements a<GetSharedDataTimestamps> {
            public static final AnonymousClass125 INSTANCE = new AnonymousClass125();

            public AnonymousClass125() {
                super(0);
            }

            @Override // pc.a
            public final GetSharedDataTimestamps invoke() {
                return new AndroidGetSharedDataTimestamps();
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$126, reason: invalid class name */
        public static final class AnonymousClass126 extends m implements a<GetUniversalRequestForPayLoad> {
            final /* synthetic */ ServicesRegistry $this_registry;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass126(ServicesRegistry servicesRegistry) {
                super(0);
                this.$this_registry = servicesRegistry;
            }

            @Override // pc.a
            public final GetUniversalRequestForPayLoad invoke() {
                return new AndroidGetUniversalRequestForPayLoad((GetUniversalRequestSharedData) this.$this_registry.resolveService(new ServiceKey("", b0.a(GetUniversalRequestSharedData.class))));
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$127, reason: invalid class name */
        public static final class AnonymousClass127 extends m implements a<GetUniversalRequestSharedData> {
            final /* synthetic */ ServicesRegistry $this_registry;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass127(ServicesRegistry servicesRegistry) {
                super(0);
                this.$this_registry = servicesRegistry;
            }

            @Override // pc.a
            public final GetUniversalRequestSharedData invoke() {
                return new AndroidGetUniversalRequestSharedData((GetSharedDataTimestamps) this.$this_registry.resolveService(new ServiceKey("", b0.a(GetSharedDataTimestamps.class))), (SessionRepository) this.$this_registry.resolveService(new ServiceKey("", b0.a(SessionRepository.class))), (DeviceInfoRepository) this.$this_registry.resolveService(new ServiceKey("", b0.a(DeviceInfoRepository.class))), (GetLimitedSessionToken) this.$this_registry.resolveService(new ServiceKey("", b0.a(GetLimitedSessionToken.class))), (DeveloperConsentRepository) this.$this_registry.resolveService(new ServiceKey("", b0.a(DeveloperConsentRepository.class))));
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$128, reason: invalid class name */
        public static final class AnonymousClass128 extends m implements a<GetCachedAsset> {
            final /* synthetic */ ServicesRegistry $this_registry;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass128(ServicesRegistry servicesRegistry) {
                super(0);
                this.$this_registry = servicesRegistry;
            }

            @Override // pc.a
            public final GetCachedAsset invoke() {
                return new GetCachedAsset((CacheRepository) this.$this_registry.resolveService(new ServiceKey("", b0.a(CacheRepository.class))), (Context) this.$this_registry.resolveService(new ServiceKey("", b0.a(Context.class))), (CacheWebViewAssets) this.$this_registry.resolveService(new ServiceKey("", b0.a(CacheWebViewAssets.class))));
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$129, reason: invalid class name */
        public static final class AnonymousClass129 extends m implements a<GetWebViewBridgeUseCase> {
            final /* synthetic */ ServicesRegistry $this_registry;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass129(ServicesRegistry servicesRegistry) {
                super(0);
                this.$this_registry = servicesRegistry;
            }

            @Override // pc.a
            public final GetWebViewBridgeUseCase invoke() {
                return new CommonGetWebViewBridgeUseCase((y) this.$this_registry.resolveService(new ServiceKey(ServiceProvider.DEFAULT_DISPATCHER, b0.a(y.class))), (SendDiagnosticEvent) this.$this_registry.resolveService(new ServiceKey("", b0.a(SendDiagnosticEvent.class))), (Logger) this.$this_registry.resolveService(new ServiceKey("", b0.a(Logger.class))));
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$13, reason: invalid class name */
        public static final class AnonymousClass13 extends m implements a<c0> {
            final /* synthetic */ UnityAdsModule $moduleInstance;
            final /* synthetic */ ServicesRegistry $this_registry;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass13(UnityAdsModule unityAdsModule, ServicesRegistry servicesRegistry) {
                super(0);
                this.$moduleInstance = unityAdsModule;
                this.$this_registry = servicesRegistry;
            }

            @Override // pc.a
            public final c0 invoke() {
                return this.$moduleInstance.offerwallSignalsCoroutineScope((ISDKDispatchers) this.$this_registry.resolveService(new ServiceKey("", b0.a(ISDKDispatchers.class))), (z) this.$this_registry.resolveService(new ServiceKey(ServiceProvider.NAMED_SDK, b0.a(z.class))), (j1) this.$this_registry.resolveService(new ServiceKey(ServiceProvider.NAMED_PUBLIC_JOB, b0.a(j1.class))));
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$130, reason: invalid class name */
        public static final class AnonymousClass130 extends m implements a<GetRequestPolicy> {
            final /* synthetic */ ServicesRegistry $this_registry;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass130(ServicesRegistry servicesRegistry) {
                super(0);
                this.$this_registry = servicesRegistry;
            }

            @Override // pc.a
            public final GetRequestPolicy invoke() {
                return new GetInitRequestPolicy((SessionRepository) this.$this_registry.resolveService(new ServiceKey("", b0.a(SessionRepository.class))));
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$131, reason: invalid class name */
        public static final class AnonymousClass131 extends m implements a<GetLatestWebViewConfiguration> {
            final /* synthetic */ ServicesRegistry $this_registry;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass131(ServicesRegistry servicesRegistry) {
                super(0);
                this.$this_registry = servicesRegistry;
            }

            @Override // pc.a
            public final GetLatestWebViewConfiguration invoke() {
                return new GetLatestWebViewConfiguration((WebviewConfigurationDataSource) this.$this_registry.resolveService(new ServiceKey("", b0.a(WebviewConfigurationDataSource.class))));
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$132, reason: invalid class name */
        public static final class AnonymousClass132 extends m implements a<GetRequestPolicy> {
            final /* synthetic */ ServicesRegistry $this_registry;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass132(ServicesRegistry servicesRegistry) {
                super(0);
                this.$this_registry = servicesRegistry;
            }

            @Override // pc.a
            public final GetRequestPolicy invoke() {
                return new GetOperativeEventRequestPolicy((SessionRepository) this.$this_registry.resolveService(new ServiceKey("", b0.a(SessionRepository.class))));
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$133, reason: invalid class name */
        public static final class AnonymousClass133 extends m implements a<GetRequestPolicy> {
            final /* synthetic */ ServicesRegistry $this_registry;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass133(ServicesRegistry servicesRegistry) {
                super(0);
                this.$this_registry = servicesRegistry;
            }

            @Override // pc.a
            public final GetRequestPolicy invoke() {
                return new GetOtherRequestPolicy((SessionRepository) this.$this_registry.resolveService(new ServiceKey("", b0.a(SessionRepository.class))));
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$134, reason: invalid class name */
        public static final class AnonymousClass134 extends m implements a<GetPrivacyUpdateRequest> {
            final /* synthetic */ ServicesRegistry $this_registry;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass134(ServicesRegistry servicesRegistry) {
                super(0);
                this.$this_registry = servicesRegistry;
            }

            @Override // pc.a
            public final GetPrivacyUpdateRequest invoke() {
                return new GetPrivacyUpdateRequest((GetUniversalRequestForPayLoad) this.$this_registry.resolveService(new ServiceKey("", b0.a(GetUniversalRequestForPayLoad.class))));
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$135, reason: invalid class name */
        public static final class AnonymousClass135 extends m implements a<HandleGatewayInitializationResponse> {
            final /* synthetic */ ServicesRegistry $this_registry;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass135(ServicesRegistry servicesRegistry) {
                super(0);
                this.$this_registry = servicesRegistry;
            }

            @Override // pc.a
            public final HandleGatewayInitializationResponse invoke() {
                return new AndroidHandleGatewayInitializationResponse((TransactionEventManager) this.$this_registry.resolveService(new ServiceKey("", b0.a(TransactionEventManager.class))), (TriggerInitializationCompletedRequest) this.$this_registry.resolveService(new ServiceKey("", b0.a(TriggerInitializationCompletedRequest.class))), (SessionRepository) this.$this_registry.resolveService(new ServiceKey("", b0.a(SessionRepository.class))), (c0) this.$this_registry.resolveService(new ServiceKey(ServiceProvider.NAMED_INIT_SCOPE, b0.a(c0.class))), (HandleDebugSettings) this.$this_registry.resolveService(new ServiceKey("", b0.a(HandleDebugSettings.class))), (GetSafeguardedInitializationPolicy) this.$this_registry.resolveService(new ServiceKey("", b0.a(GetSafeguardedInitializationPolicy.class))), (NativeConfigurationOuterClass.NativeConfiguration) this.$this_registry.resolveService(new ServiceKey("", b0.a(NativeConfigurationOuterClass.NativeConfiguration.class))));
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$136, reason: invalid class name */
        public static final class AnonymousClass136 extends m implements a<HandleGatewayUniversalResponse> {
            final /* synthetic */ ServicesRegistry $this_registry;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass136(ServicesRegistry servicesRegistry) {
                super(0);
                this.$this_registry = servicesRegistry;
            }

            @Override // pc.a
            public final HandleGatewayUniversalResponse invoke() {
                return new AndroidHandleGatewayUniversalResponse((SessionRepository) this.$this_registry.resolveService(new ServiceKey("", b0.a(SessionRepository.class))), (DeviceInfoRepository) this.$this_registry.resolveService(new ServiceKey("", b0.a(DeviceInfoRepository.class))), (AndroidAppSetIdDataSource) this.$this_registry.resolveService(new ServiceKey("", b0.a(AndroidAppSetIdDataSource.class))));
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$137, reason: invalid class name */
        public static final class AnonymousClass137 extends m implements a<InitializeBoldSDK> {
            final /* synthetic */ ServicesRegistry $this_registry;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass137(ServicesRegistry servicesRegistry) {
                super(0);
                this.$this_registry = servicesRegistry;
            }

            @Override // pc.a
            public final InitializeBoldSDK invoke() {
                return new AndroidInitializeBoldSDK((y) this.$this_registry.resolveService(new ServiceKey(ServiceProvider.DEFAULT_DISPATCHER, b0.a(y.class))), (InitializeOMSDK) this.$this_registry.resolveService(new ServiceKey("", b0.a(InitializeOMSDK.class))), (GetInitializationRequest) this.$this_registry.resolveService(new ServiceKey("", b0.a(GetInitializationRequest.class))), (GetRequestPolicy) this.$this_registry.resolveService(new ServiceKey(ServiceProvider.NAMED_INIT_REQ, b0.a(GetRequestPolicy.class))), (CleanAssets) this.$this_registry.resolveService(new ServiceKey("", b0.a(CleanAssets.class))), (HandleGatewayInitializationResponse) this.$this_registry.resolveService(new ServiceKey("", b0.a(HandleGatewayInitializationResponse.class))), (GatewayClient) this.$this_registry.resolveService(new ServiceKey("", b0.a(GatewayClient.class))), (SessionRepository) this.$this_registry.resolveService(new ServiceKey("", b0.a(SessionRepository.class))), (EventObservers) this.$this_registry.resolveService(new ServiceKey("", b0.a(EventObservers.class))), (TriggerInitializeListener) this.$this_registry.resolveService(new ServiceKey("", b0.a(TriggerInitializeListener.class))), (SendDiagnosticEvent) this.$this_registry.resolveService(new ServiceKey("", b0.a(SendDiagnosticEvent.class))), (DiagnosticEventRepository) this.$this_registry.resolveService(new ServiceKey("", b0.a(DiagnosticEventRepository.class))), (StorageManager) this.$this_registry.resolveService(new ServiceKey("", b0.a(StorageManager.class))), (ConfigurationReader) this.$this_registry.resolveService(new ServiceKey("", b0.a(ConfigurationReader.class))), (SDKPropertiesManager) this.$this_registry.resolveService(new ServiceKey("", b0.a(SDKPropertiesManager.class))), (GetGameId) this.$this_registry.resolveService(new ServiceKey("", b0.a(GetGameId.class))), (Logger) this.$this_registry.resolveService(new ServiceKey("", b0.a(Logger.class))), (AndroidHandleFocusCounters) this.$this_registry.resolveService(new ServiceKey("", b0.a(AndroidHandleFocusCounters.class))));
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$138, reason: invalid class name */
        public static final class AnonymousClass138 extends m implements a<LegacyShowUseCase> {
            final /* synthetic */ ServicesRegistry $this_registry;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass138(ServicesRegistry servicesRegistry) {
                super(0);
                this.$this_registry = servicesRegistry;
            }

            @Override // pc.a
            public final LegacyShowUseCase invoke() {
                return new LegacyShowUseCase((Show) this.$this_registry.resolveService(new ServiceKey("", b0.a(Show.class))), (AdRepository) this.$this_registry.resolveService(new ServiceKey("", b0.a(AdRepository.class))), (SendDiagnosticEvent) this.$this_registry.resolveService(new ServiceKey("", b0.a(SendDiagnosticEvent.class))), (GetOperativeEventApi) this.$this_registry.resolveService(new ServiceKey("", b0.a(GetOperativeEventApi.class))), (GetInitializationState) this.$this_registry.resolveService(new ServiceKey("", b0.a(GetInitializationState.class))), (SessionRepository) this.$this_registry.resolveService(new ServiceKey("", b0.a(SessionRepository.class))), (SafeCallbackInvoke) this.$this_registry.resolveService(new ServiceKey("", b0.a(SafeCallbackInvoke.class))), (Logger) this.$this_registry.resolveService(new ServiceKey("", b0.a(Logger.class))));
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$139, reason: invalid class name */
        public static final class AnonymousClass139 extends m implements a<SendPrivacyUpdateRequest> {
            final /* synthetic */ ServicesRegistry $this_registry;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass139(ServicesRegistry servicesRegistry) {
                super(0);
                this.$this_registry = servicesRegistry;
            }

            @Override // pc.a
            public final SendPrivacyUpdateRequest invoke() {
                return new SendPrivacyUpdateRequest((GetPrivacyUpdateRequest) this.$this_registry.resolveService(new ServiceKey("", b0.a(GetPrivacyUpdateRequest.class))), (GetRequestPolicy) this.$this_registry.resolveService(new ServiceKey(ServiceProvider.NAMED_OTHER_REQ, b0.a(GetRequestPolicy.class))), (GatewayClient) this.$this_registry.resolveService(new ServiceKey("", b0.a(GatewayClient.class))));
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$14, reason: invalid class name */
        public static final class AnonymousClass14 extends m implements a<c0> {
            final /* synthetic */ UnityAdsModule $moduleInstance;
            final /* synthetic */ ServicesRegistry $this_registry;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass14(UnityAdsModule unityAdsModule, ServicesRegistry servicesRegistry) {
                super(0);
                this.$moduleInstance = unityAdsModule;
                this.$this_registry = servicesRegistry;
            }

            @Override // pc.a
            public final c0 invoke() {
                return this.$moduleInstance.omidCoroutineScope((ISDKDispatchers) this.$this_registry.resolveService(new ServiceKey("", b0.a(ISDKDispatchers.class))), (z) this.$this_registry.resolveService(new ServiceKey(ServiceProvider.NAMED_SDK, b0.a(z.class))), (j1) this.$this_registry.resolveService(new ServiceKey(ServiceProvider.NAMED_PUBLIC_JOB, b0.a(j1.class))));
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$140, reason: invalid class name */
        public static final class AnonymousClass140 extends m implements a<TriggerInitializationCompletedRequest> {
            final /* synthetic */ ServicesRegistry $this_registry;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass140(ServicesRegistry servicesRegistry) {
                super(0);
                this.$this_registry = servicesRegistry;
            }

            @Override // pc.a
            public final TriggerInitializationCompletedRequest invoke() {
                return new AndroidTriggerInitializationCompletedRequest((GetInitializationCompletedRequest) this.$this_registry.resolveService(new ServiceKey("", b0.a(GetInitializationCompletedRequest.class))), (GetRequestPolicy) this.$this_registry.resolveService(new ServiceKey(ServiceProvider.NAMED_INIT_REQ, b0.a(GetRequestPolicy.class))), (GatewayClient) this.$this_registry.resolveService(new ServiceKey("", b0.a(GatewayClient.class))), (SendDiagnosticEvent) this.$this_registry.resolveService(new ServiceKey("", b0.a(SendDiagnosticEvent.class))));
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$141, reason: invalid class name */
        public static final class AnonymousClass141 extends m implements a<TriggerInitializeListener> {
            final /* synthetic */ ServicesRegistry $this_registry;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass141(ServicesRegistry servicesRegistry) {
                super(0);
                this.$this_registry = servicesRegistry;
            }

            @Override // pc.a
            public final TriggerInitializeListener invoke() {
                return new TriggerInitializeListener((y) this.$this_registry.resolveService(new ServiceKey(ServiceProvider.MAIN_DISPATCHER, b0.a(y.class))));
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$142, reason: invalid class name */
        public static final class AnonymousClass142 extends m implements a<DiagnosticEventObserver> {
            final /* synthetic */ ServicesRegistry $this_registry;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass142(ServicesRegistry servicesRegistry) {
                super(0);
                this.$this_registry = servicesRegistry;
            }

            @Override // pc.a
            public final DiagnosticEventObserver invoke() {
                return new DiagnosticEventObserver((GetUniversalRequestForPayLoad) this.$this_registry.resolveService(new ServiceKey("", b0.a(GetUniversalRequestForPayLoad.class))), (GetDiagnosticEventBatchRequest) this.$this_registry.resolveService(new ServiceKey("", b0.a(GetDiagnosticEventBatchRequest.class))), (y) this.$this_registry.resolveService(new ServiceKey(ServiceProvider.DEFAULT_DISPATCHER, b0.a(y.class))), (DiagnosticEventRepository) this.$this_registry.resolveService(new ServiceKey("", b0.a(DiagnosticEventRepository.class))), (UniversalRequestDataSource) this.$this_registry.resolveService(new ServiceKey("", b0.a(UniversalRequestDataSource.class))), (BackgroundWorker) this.$this_registry.resolveService(new ServiceKey("", b0.a(BackgroundWorker.class))), (UniversalRequestEventSender) this.$this_registry.resolveService(new ServiceKey(ServiceProvider.DIAGNOSTICS_EVENT_SENDER, b0.a(UniversalRequestEventSender.class))), (GetRequestPolicy) this.$this_registry.resolveService(new ServiceKey(ServiceProvider.NAMED_OTHER_REQ, b0.a(GetRequestPolicy.class))));
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$143, reason: invalid class name */
        public static final class AnonymousClass143 extends m implements a<EventObservers> {
            final /* synthetic */ ServicesRegistry $this_registry;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass143(ServicesRegistry servicesRegistry) {
                super(0);
                this.$this_registry = servicesRegistry;
            }

            @Override // pc.a
            public final EventObservers invoke() {
                return new EventObservers((OperativeEventObserver) this.$this_registry.resolveService(new ServiceKey("", b0.a(OperativeEventObserver.class))), (DiagnosticEventObserver) this.$this_registry.resolveService(new ServiceKey("", b0.a(DiagnosticEventObserver.class))), (TransactionEventObserver) this.$this_registry.resolveService(new ServiceKey("", b0.a(TransactionEventObserver.class))));
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$144, reason: invalid class name */
        public static final class AnonymousClass144 extends m implements a<GetTransactionData> {
            final /* synthetic */ ServicesRegistry $this_registry;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass144(ServicesRegistry servicesRegistry) {
                super(0);
                this.$this_registry = servicesRegistry;
            }

            @Override // pc.a
            public final GetTransactionData invoke() {
                return new AndroidGetTransactionData((GetByteStringId) this.$this_registry.resolveService(new ServiceKey("", b0.a(GetByteStringId.class))));
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$145, reason: invalid class name */
        public static final class AnonymousClass145 extends m implements a<GetTransactionRequest> {
            final /* synthetic */ ServicesRegistry $this_registry;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass145(ServicesRegistry servicesRegistry) {
                super(0);
                this.$this_registry = servicesRegistry;
            }

            @Override // pc.a
            public final GetTransactionRequest invoke() {
                return new CommonGetTransactionRequest((DeviceInfoRepository) this.$this_registry.resolveService(new ServiceKey("", b0.a(DeviceInfoRepository.class))));
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$146, reason: invalid class name */
        public static final class AnonymousClass146 extends m implements a<GetDiagnosticEventBatchRequest> {
            public static final AnonymousClass146 INSTANCE = new AnonymousClass146();

            public AnonymousClass146() {
                super(0);
            }

            @Override // pc.a
            public final GetDiagnosticEventBatchRequest invoke() {
                return new GetDiagnosticEventBatchRequest();
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$147, reason: invalid class name */
        public static final class AnonymousClass147 extends m implements a<GetDiagnosticEventRequest> {
            final /* synthetic */ ServicesRegistry $this_registry;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass147(ServicesRegistry servicesRegistry) {
                super(0);
                this.$this_registry = servicesRegistry;
            }

            @Override // pc.a
            public final GetDiagnosticEventRequest invoke() {
                return new GetDiagnosticEventRequest((GetSharedDataTimestamps) this.$this_registry.resolveService(new ServiceKey("", b0.a(GetSharedDataTimestamps.class))));
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$148, reason: invalid class name */
        public static final class AnonymousClass148 extends m implements a<GetOperativeEventApi> {
            final /* synthetic */ ServicesRegistry $this_registry;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass148(ServicesRegistry servicesRegistry) {
                super(0);
                this.$this_registry = servicesRegistry;
            }

            @Override // pc.a
            public final GetOperativeEventApi invoke() {
                return new GetOperativeEventApi((OperativeEventRepository) this.$this_registry.resolveService(new ServiceKey("", b0.a(OperativeEventRepository.class))), (GetOperativeEventRequest) this.$this_registry.resolveService(new ServiceKey("", b0.a(GetOperativeEventRequest.class))));
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$149, reason: invalid class name */
        public static final class AnonymousClass149 extends m implements a<GetOperativeEventRequest> {
            final /* synthetic */ ServicesRegistry $this_registry;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass149(ServicesRegistry servicesRegistry) {
                super(0);
                this.$this_registry = servicesRegistry;
            }

            @Override // pc.a
            public final GetOperativeEventRequest invoke() {
                return new GetOperativeEventRequest((GetByteStringId) this.$this_registry.resolveService(new ServiceKey("", b0.a(GetByteStringId.class))), (DeviceInfoRepository) this.$this_registry.resolveService(new ServiceKey("", b0.a(DeviceInfoRepository.class))), (SessionRepository) this.$this_registry.resolveService(new ServiceKey("", b0.a(SessionRepository.class))), (CampaignRepository) this.$this_registry.resolveService(new ServiceKey("", b0.a(CampaignRepository.class))));
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$15, reason: invalid class name */
        public static final class AnonymousClass15 extends m implements a<j1> {
            final /* synthetic */ UnityAdsModule $moduleInstance;
            final /* synthetic */ ServicesRegistry $this_registry;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass15(UnityAdsModule unityAdsModule, ServicesRegistry servicesRegistry) {
                super(0);
                this.$moduleInstance = unityAdsModule;
                this.$this_registry = servicesRegistry;
            }

            @Override // pc.a
            public final j1 invoke() {
                return this.$moduleInstance.publicApiJob((DiagnosticEventRepository) this.$this_registry.resolveService(new ServiceKey("", b0.a(DiagnosticEventRepository.class))));
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$150, reason: invalid class name */
        public static final class AnonymousClass150 extends m implements a<HandleGatewayEventResponse> {
            public static final AnonymousClass150 INSTANCE = new AnonymousClass150();

            public AnonymousClass150() {
                super(0);
            }

            @Override // pc.a
            public final HandleGatewayEventResponse invoke() {
                return new AndroidHandleGatewayEventResponse();
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$151, reason: invalid class name */
        public static final class AnonymousClass151 extends m implements a<OperativeEventObserver> {
            final /* synthetic */ ServicesRegistry $this_registry;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass151(ServicesRegistry servicesRegistry) {
                super(0);
                this.$this_registry = servicesRegistry;
            }

            @Override // pc.a
            public final OperativeEventObserver invoke() {
                return new OperativeEventObserver((GetUniversalRequestForPayLoad) this.$this_registry.resolveService(new ServiceKey("", b0.a(GetUniversalRequestForPayLoad.class))), (y) this.$this_registry.resolveService(new ServiceKey(ServiceProvider.DEFAULT_DISPATCHER, b0.a(y.class))), (OperativeEventRepository) this.$this_registry.resolveService(new ServiceKey("", b0.a(OperativeEventRepository.class))), (UniversalRequestDataSource) this.$this_registry.resolveService(new ServiceKey("", b0.a(UniversalRequestDataSource.class))), (BackgroundWorker) this.$this_registry.resolveService(new ServiceKey("", b0.a(BackgroundWorker.class))), (UniversalRequestEventSender) this.$this_registry.resolveService(new ServiceKey(ServiceProvider.OPERATIVE_EVENT_SENDER, b0.a(UniversalRequestEventSender.class))), (GetRequestPolicy) this.$this_registry.resolveService(new ServiceKey(ServiceProvider.NAMED_OPERATIVE_REQ, b0.a(GetRequestPolicy.class))));
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$152, reason: invalid class name */
        public static final class AnonymousClass152 extends m implements a<TransactionEventObserver> {
            final /* synthetic */ ServicesRegistry $this_registry;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass152(ServicesRegistry servicesRegistry) {
                super(0);
                this.$this_registry = servicesRegistry;
            }

            @Override // pc.a
            public final TransactionEventObserver invoke() {
                return new TransactionEventObserver((GetUniversalRequestForPayLoad) this.$this_registry.resolveService(new ServiceKey("", b0.a(GetUniversalRequestForPayLoad.class))), (c0) this.$this_registry.resolveService(new ServiceKey(ServiceProvider.NAMED_TRANSACTION_SCOPE, b0.a(c0.class))), (TransactionEventRepository) this.$this_registry.resolveService(new ServiceKey("", b0.a(TransactionEventRepository.class))), (GatewayClient) this.$this_registry.resolveService(new ServiceKey("", b0.a(GatewayClient.class))), (GetRequestPolicy) this.$this_registry.resolveService(new ServiceKey(ServiceProvider.NAMED_OTHER_REQ, b0.a(GetRequestPolicy.class))), (ByteStringDataSource) this.$this_registry.resolveService(new ServiceKey(ServiceProvider.DATA_STORE_IAP_TRANSACTION, b0.a(ByteStringDataSource.class))));
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$153, reason: invalid class name */
        public static final class AnonymousClass153 extends m implements a<UniversalRequestTtlValidator> {
            public static final AnonymousClass153 INSTANCE = new AnonymousClass153();

            public AnonymousClass153() {
                super(0);
            }

            @Override // pc.a
            public final UniversalRequestTtlValidator invoke() {
                return new CommonUniversalRequestTtlValidator();
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$154, reason: invalid class name */
        public static final class AnonymousClass154 extends m implements a<UniversalRequestEventSender> {
            final /* synthetic */ ServicesRegistry $this_registry;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass154(ServicesRegistry servicesRegistry) {
                super(0);
                this.$this_registry = servicesRegistry;
            }

            @Override // pc.a
            public final UniversalRequestEventSender invoke() {
                return new UniversalRequestEventSender((GatewayClient) this.$this_registry.resolveService(new ServiceKey("", b0.a(GatewayClient.class))), (HandleGatewayEventResponse) this.$this_registry.resolveService(new ServiceKey("", b0.a(HandleGatewayEventResponse.class))), (UniversalRequestTtlValidator) this.$this_registry.resolveService(new ServiceKey("", b0.a(UniversalRequestTtlValidator.class))), null, 8, null);
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$155, reason: invalid class name */
        public static final class AnonymousClass155 extends m implements a<UniversalRequestEventSender> {
            final /* synthetic */ ServicesRegistry $this_registry;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass155(ServicesRegistry servicesRegistry) {
                super(0);
                this.$this_registry = servicesRegistry;
            }

            @Override // pc.a
            public final UniversalRequestEventSender invoke() {
                return new UniversalRequestEventSender((GatewayClient) this.$this_registry.resolveService(new ServiceKey("", b0.a(GatewayClient.class))), (HandleGatewayEventResponse) this.$this_registry.resolveService(new ServiceKey("", b0.a(HandleGatewayEventResponse.class))), (UniversalRequestTtlValidator) this.$this_registry.resolveService(new ServiceKey("", b0.a(UniversalRequestTtlValidator.class))), OperationType.DIAGNOSTIC_EVENT);
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$156, reason: invalid class name */
        public static final class AnonymousClass156 extends m implements a<UniversalRequestEventSender> {
            final /* synthetic */ ServicesRegistry $this_registry;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass156(ServicesRegistry servicesRegistry) {
                super(0);
                this.$this_registry = servicesRegistry;
            }

            @Override // pc.a
            public final UniversalRequestEventSender invoke() {
                return new UniversalRequestEventSender((GatewayClient) this.$this_registry.resolveService(new ServiceKey("", b0.a(GatewayClient.class))), (HandleGatewayEventResponse) this.$this_registry.resolveService(new ServiceKey("", b0.a(HandleGatewayEventResponse.class))), (UniversalRequestTtlValidator) this.$this_registry.resolveService(new ServiceKey("", b0.a(UniversalRequestTtlValidator.class))), OperationType.OPERATIVE_EVENT);
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$157, reason: invalid class name */
        public static final class AnonymousClass157 extends m implements a<OmFinishSession> {
            final /* synthetic */ ServicesRegistry $this_registry;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass157(ServicesRegistry servicesRegistry) {
                super(0);
                this.$this_registry = servicesRegistry;
            }

            @Override // pc.a
            public final OmFinishSession invoke() {
                return new AndroidOmFinishSession((OpenMeasurementRepository) this.$this_registry.resolveService(new ServiceKey("", b0.a(OpenMeasurementRepository.class))), (SendDiagnosticEvent) this.$this_registry.resolveService(new ServiceKey("", b0.a(SendDiagnosticEvent.class))));
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$158, reason: invalid class name */
        public static final class AnonymousClass158 extends m implements a<OmImpressionOccurred> {
            final /* synthetic */ ServicesRegistry $this_registry;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass158(ServicesRegistry servicesRegistry) {
                super(0);
                this.$this_registry = servicesRegistry;
            }

            @Override // pc.a
            public final OmImpressionOccurred invoke() {
                return new AndroidOmImpressionOccurred((OpenMeasurementRepository) this.$this_registry.resolveService(new ServiceKey("", b0.a(OpenMeasurementRepository.class))), (SendDiagnosticEvent) this.$this_registry.resolveService(new ServiceKey("", b0.a(SendDiagnosticEvent.class))));
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$159, reason: invalid class name */
        public static final class AnonymousClass159 extends m implements a<AndroidOmInteraction> {
            final /* synthetic */ ServicesRegistry $this_registry;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass159(ServicesRegistry servicesRegistry) {
                super(0);
                this.$this_registry = servicesRegistry;
            }

            @Override // pc.a
            public final AndroidOmInteraction invoke() {
                return new AndroidOmStartSession((OpenMeasurementRepository) this.$this_registry.resolveService(new ServiceKey("", b0.a(OpenMeasurementRepository.class))), (SendDiagnosticEvent) this.$this_registry.resolveService(new ServiceKey("", b0.a(SendDiagnosticEvent.class))));
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$16, reason: invalid class name */
        public static final class AnonymousClass16 extends m implements a<ForceAlternativeFlow> {
            public static final AnonymousClass16 INSTANCE = new AnonymousClass16();

            public AnonymousClass16() {
                super(0);
            }

            @Override // pc.a
            public final ForceAlternativeFlow invoke() {
                return new ForceAlternativeFlow();
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$160, reason: invalid class name */
        public static final class AnonymousClass160 extends m implements a<GetOmData> {
            final /* synthetic */ ServicesRegistry $this_registry;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass160(ServicesRegistry servicesRegistry) {
                super(0);
                this.$this_registry = servicesRegistry;
            }

            @Override // pc.a
            public final GetOmData invoke() {
                return new CommonGetOmData((OpenMeasurementRepository) this.$this_registry.resolveService(new ServiceKey("", b0.a(OpenMeasurementRepository.class))));
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$161, reason: invalid class name */
        public static final class AnonymousClass161 extends m implements a<IsOMActivated> {
            final /* synthetic */ ServicesRegistry $this_registry;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass161(ServicesRegistry servicesRegistry) {
                super(0);
                this.$this_registry = servicesRegistry;
            }

            @Override // pc.a
            public final IsOMActivated invoke() {
                return new CommonIsOMActivated((OpenMeasurementRepository) this.$this_registry.resolveService(new ServiceKey("", b0.a(OpenMeasurementRepository.class))));
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$162, reason: invalid class name */
        public static final class AnonymousClass162 extends m implements a<InitializeOMSDK> {
            final /* synthetic */ ServicesRegistry $this_registry;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass162(ServicesRegistry servicesRegistry) {
                super(0);
                this.$this_registry = servicesRegistry;
            }

            @Override // pc.a
            public final InitializeOMSDK invoke() {
                return new AndroidInitializeOMSDK((Context) this.$this_registry.resolveService(new ServiceKey("", b0.a(Context.class))), (SendDiagnosticEvent) this.$this_registry.resolveService(new ServiceKey("", b0.a(SendDiagnosticEvent.class))), (SessionRepository) this.$this_registry.resolveService(new ServiceKey("", b0.a(SessionRepository.class))), (OpenMeasurementRepository) this.$this_registry.resolveService(new ServiceKey("", b0.a(OpenMeasurementRepository.class))));
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$163, reason: invalid class name */
        public static final class AnonymousClass163 extends m implements a<FlattenerRulesUseCase> {
            public static final AnonymousClass163 INSTANCE = new AnonymousClass163();

            public AnonymousClass163() {
                super(0);
            }

            @Override // pc.a
            public final FlattenerRulesUseCase invoke() {
                return new DeveloperConsentFlattenerRulesUseCase();
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$164, reason: invalid class name */
        public static final class AnonymousClass164 extends m implements a<FlattenerRulesUseCase> {
            public static final AnonymousClass164 INSTANCE = new AnonymousClass164();

            public AnonymousClass164() {
                super(0);
            }

            @Override // pc.a
            public final FlattenerRulesUseCase invoke() {
                return new LegacyUserConsentFlattenerRulesUseCase();
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$165, reason: invalid class name */
        public static final class AnonymousClass165 extends m implements a<BackgroundWorker> {
            final /* synthetic */ ServicesRegistry $this_registry;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass165(ServicesRegistry servicesRegistry) {
                super(0);
                this.$this_registry = servicesRegistry;
            }

            @Override // pc.a
            public final BackgroundWorker invoke() {
                return new BackgroundWorker((Context) this.$this_registry.resolveService(new ServiceKey("", b0.a(Context.class))));
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$166, reason: invalid class name */
        public static final class AnonymousClass166 extends m implements a<DiagnosticEventRequestWorkModifier> {
            final /* synthetic */ ServicesRegistry $this_registry;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass166(ServicesRegistry servicesRegistry) {
                super(0);
                this.$this_registry = servicesRegistry;
            }

            @Override // pc.a
            public final DiagnosticEventRequestWorkModifier invoke() {
                return new DiagnosticEventRequestWorkModifier((SessionRepository) this.$this_registry.resolveService(new ServiceKey("", b0.a(SessionRepository.class))));
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$167, reason: invalid class name */
        public static final class AnonymousClass167 extends m implements a<GatewayClient> {
            final /* synthetic */ ServicesRegistry $this_registry;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass167(ServicesRegistry servicesRegistry) {
                super(0);
                this.$this_registry = servicesRegistry;
            }

            @Override // pc.a
            public final GatewayClient invoke() {
                return new CommonGatewayClient((HttpClientProvider) this.$this_registry.resolveService(new ServiceKey("", b0.a(HttpClientProvider.class))), (HandleGatewayUniversalResponse) this.$this_registry.resolveService(new ServiceKey("", b0.a(HandleGatewayUniversalResponse.class))), (SendDiagnosticEvent) this.$this_registry.resolveService(new ServiceKey("", b0.a(SendDiagnosticEvent.class))), (SessionRepository) this.$this_registry.resolveService(new ServiceKey("", b0.a(SessionRepository.class))), (RequestUrlFactory) this.$this_registry.resolveService(new ServiceKey("", b0.a(RequestUrlFactory.class))));
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$168, reason: invalid class name */
        public static final class AnonymousClass168 extends m implements a<z> {
            final /* synthetic */ ServicesRegistry $this_registry;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass168(ServicesRegistry servicesRegistry) {
                super(0);
                this.$this_registry = servicesRegistry;
            }

            @Override // pc.a
            public final z invoke() {
                return new SDKErrorHandler((y) this.$this_registry.resolveService(new ServiceKey(ServiceProvider.DEFAULT_DISPATCHER, b0.a(y.class))), (AlternativeFlowReader) this.$this_registry.resolveService(new ServiceKey("", b0.a(AlternativeFlowReader.class))), (SendDiagnosticEvent) this.$this_registry.resolveService(new ServiceKey("", b0.a(SendDiagnosticEvent.class))), (SDKMetricsSender) this.$this_registry.resolveService(new ServiceKey("", b0.a(SDKMetricsSender.class))));
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$169, reason: invalid class name */
        public static final class AnonymousClass169 extends m implements a<TokenStorage> {
            public static final AnonymousClass169 INSTANCE = new AnonymousClass169();

            public AnonymousClass169() {
                super(0);
            }

            @Override // pc.a
            public final TokenStorage invoke() {
                return new InMemoryTokenStorage();
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$17, reason: invalid class name */
        public static final class AnonymousClass17 extends m implements a<ByteStringDataSource> {
            final /* synthetic */ ServicesRegistry $this_registry;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass17(ServicesRegistry servicesRegistry) {
                super(0);
                this.$this_registry = servicesRegistry;
            }

            @Override // pc.a
            public final ByteStringDataSource invoke() {
                return new AndroidLegacyConfigStoreDataSource((StorageManager) this.$this_registry.resolveService(new ServiceKey("", b0.a(StorageManager.class))));
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$170, reason: invalid class name */
        public static final class AnonymousClass170 extends m implements a<VolumeChange> {
            public static final AnonymousClass170 INSTANCE = new AnonymousClass170();

            public AnonymousClass170() {
                super(0);
            }

            @Override // pc.a
            public final VolumeChange invoke() {
                return new VolumeChangeContentObserver();
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$171, reason: invalid class name */
        public static final class AnonymousClass171 extends m implements a<ConfigFileFromLocalStorage> {
            final /* synthetic */ ServicesRegistry $this_registry;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass171(ServicesRegistry servicesRegistry) {
                super(0);
                this.$this_registry = servicesRegistry;
            }

            @Override // pc.a
            public final ConfigFileFromLocalStorage invoke() {
                return new ConfigFileFromLocalStorage((ISDKDispatchers) this.$this_registry.resolveService(new ServiceKey("", b0.a(ISDKDispatchers.class))));
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$172, reason: invalid class name */
        public static final class AnonymousClass172 extends m implements a<InitializeSDK> {
            final /* synthetic */ ServicesRegistry $this_registry;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass172(ServicesRegistry servicesRegistry) {
                super(0);
                this.$this_registry = servicesRegistry;
            }

            @Override // pc.a
            public final InitializeSDK invoke() {
                return new InitializeSDK((ISDKDispatchers) this.$this_registry.resolveService(new ServiceKey("", b0.a(ISDKDispatchers.class))), (ConfigFileFromLocalStorage) this.$this_registry.resolveService(new ServiceKey("", b0.a(ConfigFileFromLocalStorage.class))), (InitializeStateReset) this.$this_registry.resolveService(new ServiceKey("", b0.a(InitializeStateReset.class))), (InitializeStateError) this.$this_registry.resolveService(new ServiceKey("", b0.a(InitializeStateError.class))), (InitializeStateConfig) this.$this_registry.resolveService(new ServiceKey("", b0.a(InitializeStateConfig.class))), (InitializeStateCreate) this.$this_registry.resolveService(new ServiceKey("", b0.a(InitializeStateCreate.class))), (InitializeStateLoadCache) this.$this_registry.resolveService(new ServiceKey("", b0.a(InitializeStateLoadCache.class))), (InitializeStateLoadWeb) this.$this_registry.resolveService(new ServiceKey("", b0.a(InitializeStateLoadWeb.class))), (InitializeStateComplete) this.$this_registry.resolveService(new ServiceKey("", b0.a(InitializeStateComplete.class))));
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$173, reason: invalid class name */
        public static final class AnonymousClass173 extends m implements a<InitializeStateComplete> {
            final /* synthetic */ ServicesRegistry $this_registry;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass173(ServicesRegistry servicesRegistry) {
                super(0);
                this.$this_registry = servicesRegistry;
            }

            @Override // pc.a
            public final InitializeStateComplete invoke() {
                return new InitializeStateComplete((i) this.$this_registry.resolveService(new ServiceKey(ServiceProvider.DATA_STORE_NATIVE_CONFIG, b0.a(i.class))), (ISDKDispatchers) this.$this_registry.resolveService(new ServiceKey("", b0.a(ISDKDispatchers.class))));
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$174, reason: invalid class name */
        public static final class AnonymousClass174 extends m implements a<InitializeStateConfig> {
            final /* synthetic */ ServicesRegistry $this_registry;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass174(ServicesRegistry servicesRegistry) {
                super(0);
                this.$this_registry = servicesRegistry;
            }

            @Override // pc.a
            public final InitializeStateConfig invoke() {
                return new InitializeStateConfig((ISDKDispatchers) this.$this_registry.resolveService(new ServiceKey("", b0.a(ISDKDispatchers.class))), (InitializeStateConfigWithLoader) this.$this_registry.resolveService(new ServiceKey("", b0.a(InitializeStateConfigWithLoader.class))));
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$175, reason: invalid class name */
        public static final class AnonymousClass175 extends m implements a<InitializeStateConfigWithLoader> {
            final /* synthetic */ ServicesRegistry $this_registry;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass175(ServicesRegistry servicesRegistry) {
                super(0);
                this.$this_registry = servicesRegistry;
            }

            @Override // pc.a
            public final InitializeStateConfigWithLoader invoke() {
                return new InitializeStateConfigWithLoader((ISDKDispatchers) this.$this_registry.resolveService(new ServiceKey("", b0.a(ISDKDispatchers.class))), (InitializeStateNetworkError) this.$this_registry.resolveService(new ServiceKey("", b0.a(InitializeStateNetworkError.class))), (TokenStorage) this.$this_registry.resolveService(new ServiceKey("", b0.a(TokenStorage.class))), (SDKMetricsSender) this.$this_registry.resolveService(new ServiceKey("", b0.a(SDKMetricsSender.class))));
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$176, reason: invalid class name */
        public static final class AnonymousClass176 extends m implements a<InitializeStateCreate> {
            final /* synthetic */ ServicesRegistry $this_registry;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass176(ServicesRegistry servicesRegistry) {
                super(0);
                this.$this_registry = servicesRegistry;
            }

            @Override // pc.a
            public final InitializeStateCreate invoke() {
                return new InitializeStateCreate((ISDKDispatchers) this.$this_registry.resolveService(new ServiceKey("", b0.a(ISDKDispatchers.class))));
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$177, reason: invalid class name */
        public static final class AnonymousClass177 extends m implements a<InitializeStateError> {
            final /* synthetic */ ServicesRegistry $this_registry;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass177(ServicesRegistry servicesRegistry) {
                super(0);
                this.$this_registry = servicesRegistry;
            }

            @Override // pc.a
            public final InitializeStateError invoke() {
                return new InitializeStateError((ISDKDispatchers) this.$this_registry.resolveService(new ServiceKey("", b0.a(ISDKDispatchers.class))));
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$178, reason: invalid class name */
        public static final class AnonymousClass178 extends m implements a<InitializeStateLoadCache> {
            final /* synthetic */ ServicesRegistry $this_registry;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass178(ServicesRegistry servicesRegistry) {
                super(0);
                this.$this_registry = servicesRegistry;
            }

            @Override // pc.a
            public final InitializeStateLoadCache invoke() {
                return new InitializeStateLoadCache((ISDKDispatchers) this.$this_registry.resolveService(new ServiceKey("", b0.a(ISDKDispatchers.class))));
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$179, reason: invalid class name */
        public static final class AnonymousClass179 extends m implements a<InitializeStateLoadWeb> {
            final /* synthetic */ ServicesRegistry $this_registry;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass179(ServicesRegistry servicesRegistry) {
                super(0);
                this.$this_registry = servicesRegistry;
            }

            @Override // pc.a
            public final InitializeStateLoadWeb invoke() {
                return new InitializeStateLoadWeb((ISDKDispatchers) this.$this_registry.resolveService(new ServiceKey("", b0.a(ISDKDispatchers.class))), (InitializeStateNetworkError) this.$this_registry.resolveService(new ServiceKey("", b0.a(InitializeStateNetworkError.class))), (HttpClientProvider) this.$this_registry.resolveService(new ServiceKey("", b0.a(HttpClientProvider.class))));
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$18, reason: invalid class name */
        public static final class AnonymousClass18 extends m implements a<i<ByteStringStoreOuterClass.ByteStringStore>> {
            final /* synthetic */ UnityAdsModule $moduleInstance;
            final /* synthetic */ ServicesRegistry $this_registry;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass18(UnityAdsModule unityAdsModule, ServicesRegistry servicesRegistry) {
                super(0);
                this.$moduleInstance = unityAdsModule;
                this.$this_registry = servicesRegistry;
            }

            @Override // pc.a
            public final i<ByteStringStoreOuterClass.ByteStringStore> invoke() {
                return this.$moduleInstance.privacyDataStore((Context) this.$this_registry.resolveService(new ServiceKey("", b0.a(Context.class))), (y) this.$this_registry.resolveService(new ServiceKey(ServiceProvider.IO_DISPATCHER, b0.a(y.class))));
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$180, reason: invalid class name */
        public static final class AnonymousClass180 extends m implements a<InitializeStateReset> {
            final /* synthetic */ ServicesRegistry $this_registry;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass180(ServicesRegistry servicesRegistry) {
                super(0);
                this.$this_registry = servicesRegistry;
            }

            @Override // pc.a
            public final InitializeStateReset invoke() {
                return new InitializeStateReset((ISDKDispatchers) this.$this_registry.resolveService(new ServiceKey("", b0.a(ISDKDispatchers.class))));
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$181, reason: invalid class name */
        public static final class AnonymousClass181 extends m implements a<StoreMonitor> {
            final /* synthetic */ ServicesRegistry $this_registry;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass181(ServicesRegistry servicesRegistry) {
                super(0);
                this.$this_registry = servicesRegistry;
            }

            @Override // pc.a
            public final StoreMonitor invoke() {
                return new StoreMonitor((StoreExceptionHandler) this.$this_registry.resolveService(new ServiceKey("", b0.a(StoreExceptionHandler.class))));
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$182, reason: invalid class name */
        public static final class AnonymousClass182 extends m implements a<StoreWebViewEventSender> {
            final /* synthetic */ ServicesRegistry $this_registry;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass182(ServicesRegistry servicesRegistry) {
                super(0);
                this.$this_registry = servicesRegistry;
            }

            @Override // pc.a
            public final StoreWebViewEventSender invoke() {
                return new StoreWebViewEventSender((IEventSender) this.$this_registry.resolveService(new ServiceKey("", b0.a(IEventSender.class))));
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$183, reason: invalid class name */
        public static final class AnonymousClass183 extends m implements a<StoreExceptionHandler> {
            public static final AnonymousClass183 INSTANCE = new AnonymousClass183();

            public AnonymousClass183() {
                super(0);
            }

            @Override // pc.a
            public final StoreExceptionHandler invoke() {
                return new GatewayStoreExceptionHandler();
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$184, reason: invalid class name */
        public static final class AnonymousClass184 extends m implements a<StoreEventListenerFactory> {
            final /* synthetic */ ServicesRegistry $this_registry;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass184(ServicesRegistry servicesRegistry) {
                super(0);
                this.$this_registry = servicesRegistry;
            }

            @Override // pc.a
            public final StoreEventListenerFactory invoke() {
                return new StoreEventListenerFactory((StoreWebViewEventSender) this.$this_registry.resolveService(new ServiceKey("", b0.a(StoreWebViewEventSender.class))));
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$185, reason: invalid class name */
        public static final class AnonymousClass185 extends m implements a<ConfigurationReader> {
            public static final AnonymousClass185 INSTANCE = new AnonymousClass185();

            public AnonymousClass185() {
                super(0);
            }

            @Override // pc.a
            public final ConfigurationReader invoke() {
                return new ConfigurationReader();
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$186, reason: invalid class name */
        public static final class AnonymousClass186 extends m implements a<AndroidAttribution> {
            final /* synthetic */ ServicesRegistry $this_registry;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass186(ServicesRegistry servicesRegistry) {
                super(0);
                this.$this_registry = servicesRegistry;
            }

            @Override // pc.a
            public final AndroidAttribution invoke() {
                return new AndroidAttribution((Context) this.$this_registry.resolveService(new ServiceKey("", b0.a(Context.class))), (ISDKDispatchers) this.$this_registry.resolveService(new ServiceKey("", b0.a(ISDKDispatchers.class))), (SessionRepository) this.$this_registry.resolveService(new ServiceKey("", b0.a(SessionRepository.class))));
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$187, reason: invalid class name */
        public static final class AnonymousClass187 extends m implements a<AdPlayerScope> {
            final /* synthetic */ ServicesRegistry $this_registry;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass187(ServicesRegistry servicesRegistry) {
                super(0);
                this.$this_registry = servicesRegistry;
            }

            @Override // pc.a
            public final AdPlayerScope invoke() {
                return new AdPlayerScope((y) this.$this_registry.resolveService(new ServiceKey(ServiceProvider.DEFAULT_DISPATCHER, b0.a(y.class))), (z) this.$this_registry.resolveService(new ServiceKey(ServiceProvider.NAMED_SDK, b0.a(z.class))));
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$188, reason: invalid class name */
        public static final class AnonymousClass188 extends m implements a<AndroidWebViewClient> {
            final /* synthetic */ ServicesRegistry $this_registry;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass188(ServicesRegistry servicesRegistry) {
                super(0);
                this.$this_registry = servicesRegistry;
            }

            @Override // pc.a
            public final AndroidWebViewClient invoke() {
                return new AndroidWebViewClient((GetCachedAsset) this.$this_registry.resolveService(new ServiceKey("", b0.a(GetCachedAsset.class))), (SendDiagnosticEvent) this.$this_registry.resolveService(new ServiceKey("", b0.a(SendDiagnosticEvent.class))));
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$189, reason: invalid class name */
        public static final class AnonymousClass189 extends m implements a<AndroidGetWebViewContainerUseCase> {
            final /* synthetic */ ServicesRegistry $this_registry;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass189(ServicesRegistry servicesRegistry) {
                super(0);
                this.$this_registry = servicesRegistry;
            }

            @Override // pc.a
            public final AndroidGetWebViewContainerUseCase invoke() {
                return new AndroidGetWebViewContainerUseCase((Context) this.$this_registry.resolveService(new ServiceKey("", b0.a(Context.class))), (AndroidWebViewClient) this.$this_registry.resolveService(new ServiceKey("", b0.a(AndroidWebViewClient.class))), (SendWebViewClientErrorDiagnostics) this.$this_registry.resolveService(new ServiceKey("", b0.a(SendWebViewClientErrorDiagnostics.class))), (y) this.$this_registry.resolveService(new ServiceKey(ServiceProvider.MAIN_DISPATCHER, b0.a(y.class))), (y) this.$this_registry.resolveService(new ServiceKey(ServiceProvider.DEFAULT_DISPATCHER, b0.a(y.class))));
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$19, reason: invalid class name */
        public static final class AnonymousClass19 extends m implements a<ByteStringDataSource> {
            final /* synthetic */ UnityAdsModule $moduleInstance;
            final /* synthetic */ ServicesRegistry $this_registry;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass19(UnityAdsModule unityAdsModule, ServicesRegistry servicesRegistry) {
                super(0);
                this.$moduleInstance = unityAdsModule;
                this.$this_registry = servicesRegistry;
            }

            @Override // pc.a
            public final ByteStringDataSource invoke() {
                return this.$moduleInstance.privacyDataStore((i) this.$this_registry.resolveService(new ServiceKey(ServiceProvider.DATA_STORE_PRIVACY, b0.a(i.class))));
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$190, reason: invalid class name */
        public static final class AnonymousClass190 extends m implements a<Load> {
            final /* synthetic */ ServicesRegistry $this_registry;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass190(ServicesRegistry servicesRegistry) {
                super(0);
                this.$this_registry = servicesRegistry;
            }

            @Override // pc.a
            public final Load invoke() {
                return new AndroidLoad((y) this.$this_registry.resolveService(new ServiceKey(ServiceProvider.DEFAULT_DISPATCHER, b0.a(y.class))), (GetAdRequest) this.$this_registry.resolveService(new ServiceKey("", b0.a(GetAdRequest.class))), (GetAdPlayerConfigRequest) this.$this_registry.resolveService(new ServiceKey("", b0.a(GetAdPlayerConfigRequest.class))), (GetRequestPolicy) this.$this_registry.resolveService(new ServiceKey(ServiceProvider.NAMED_AD_REQ, b0.a(GetRequestPolicy.class))), (HandleGatewayAdResponse) this.$this_registry.resolveService(new ServiceKey("", b0.a(HandleGatewayAdResponse.class))), (SessionRepository) this.$this_registry.resolveService(new ServiceKey("", b0.a(SessionRepository.class))), (GatewayClient) this.$this_registry.resolveService(new ServiceKey("", b0.a(GatewayClient.class))), (AdRepository) this.$this_registry.resolveService(new ServiceKey("", b0.a(AdRepository.class))), (SendDiagnosticEvent) this.$this_registry.resolveService(new ServiceKey("", b0.a(SendDiagnosticEvent.class))), (ValidateExtrasSize) this.$this_registry.resolveService(new ServiceKey("", b0.a(ValidateExtrasSize.class))));
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$191, reason: invalid class name */
        public static final class AnonymousClass191 extends m implements a<AwaitInitialization> {
            final /* synthetic */ ServicesRegistry $this_registry;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass191(ServicesRegistry servicesRegistry) {
                super(0);
                this.$this_registry = servicesRegistry;
            }

            @Override // pc.a
            public final AwaitInitialization invoke() {
                return new CommonAwaitInitialization((SessionRepository) this.$this_registry.resolveService(new ServiceKey("", b0.a(SessionRepository.class))));
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$192, reason: invalid class name */
        public static final class AnonymousClass192 extends m implements a<GetAsyncHeaderBiddingToken> {
            final /* synthetic */ ServicesRegistry $this_registry;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass192(ServicesRegistry servicesRegistry) {
                super(0);
                this.$this_registry = servicesRegistry;
            }

            @Override // pc.a
            public final GetAsyncHeaderBiddingToken invoke() {
                return new CommonInitAwaitingGetHeaderBiddingToken((GetHeaderBiddingToken) this.$this_registry.resolveService(new ServiceKey("", b0.a(GetHeaderBiddingToken.class))), (SendDiagnosticEvent) this.$this_registry.resolveService(new ServiceKey("", b0.a(SendDiagnosticEvent.class))), (GetInitializationState) this.$this_registry.resolveService(new ServiceKey("", b0.a(GetInitializationState.class))), (AwaitInitialization) this.$this_registry.resolveService(new ServiceKey("", b0.a(AwaitInitialization.class))), (SessionRepository) this.$this_registry.resolveService(new ServiceKey("", b0.a(SessionRepository.class))), (SafeCallbackInvoke) this.$this_registry.resolveService(new ServiceKey("", b0.a(SafeCallbackInvoke.class))), (Logger) this.$this_registry.resolveService(new ServiceKey("", b0.a(Logger.class))));
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$193, reason: invalid class name */
        public static final class AnonymousClass193 extends m implements a<GetAdPlayer> {
            final /* synthetic */ ServicesRegistry $this_registry;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass193(ServicesRegistry servicesRegistry) {
                super(0);
                this.$this_registry = servicesRegistry;
            }

            @Override // pc.a
            public final GetAdPlayer invoke() {
                return new CommonGetAdPlayer((DeviceInfoRepository) this.$this_registry.resolveService(new ServiceKey("", b0.a(DeviceInfoRepository.class))), (SessionRepository) this.$this_registry.resolveService(new ServiceKey("", b0.a(SessionRepository.class))), (SendDiagnosticEvent) this.$this_registry.resolveService(new ServiceKey("", b0.a(SendDiagnosticEvent.class))), (y) this.$this_registry.resolveService(new ServiceKey(ServiceProvider.DEFAULT_DISPATCHER, b0.a(y.class))), (c0) this.$this_registry.resolveService(new ServiceKey("", b0.a(AdPlayerScope.class))), (OpenMeasurementRepository) this.$this_registry.resolveService(new ServiceKey("", b0.a(OpenMeasurementRepository.class))), (ScarManager) this.$this_registry.resolveService(new ServiceKey("", b0.a(ScarManager.class))), (OfferwallManager) this.$this_registry.resolveService(new ServiceKey("", b0.a(OfferwallManager.class))), (AdRepository) this.$this_registry.resolveService(new ServiceKey("", b0.a(AdRepository.class))), (LifecycleDataSource) this.$this_registry.resolveService(new ServiceKey("", b0.a(LifecycleDataSource.class))), (OrientationRepository) this.$this_registry.resolveService(new ServiceKey("", b0.a(OrientationRepository.class))), (Context) this.$this_registry.resolveService(new ServiceKey("", b0.a(Context.class))));
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$194, reason: invalid class name */
        public static final class AnonymousClass194 extends m implements a<CacheWebViewAssets> {
            final /* synthetic */ ServicesRegistry $this_registry;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass194(ServicesRegistry servicesRegistry) {
                super(0);
                this.$this_registry = servicesRegistry;
            }

            @Override // pc.a
            public final CacheWebViewAssets invoke() {
                return new AndroidCacheWebViewAssets((CacheRepository) this.$this_registry.resolveService(new ServiceKey("", b0.a(CacheRepository.class))), (SessionRepository) this.$this_registry.resolveService(new ServiceKey("", b0.a(SessionRepository.class))));
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$195, reason: invalid class name */
        public static final class AnonymousClass195 extends m implements a<HandleGatewayAdResponse> {
            final /* synthetic */ ServicesRegistry $this_registry;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass195(ServicesRegistry servicesRegistry) {
                super(0);
                this.$this_registry = servicesRegistry;
            }

            @Override // pc.a
            public final HandleGatewayAdResponse invoke() {
                return new AndroidHandleGatewayAdResponse((AdRepository) this.$this_registry.resolveService(new ServiceKey("", b0.a(AdRepository.class))), (AndroidGetWebViewContainerUseCase) this.$this_registry.resolveService(new ServiceKey("", b0.a(AndroidGetWebViewContainerUseCase.class))), (GetWebViewBridgeUseCase) this.$this_registry.resolveService(new ServiceKey("", b0.a(GetWebViewBridgeUseCase.class))), (DeviceInfoRepository) this.$this_registry.resolveService(new ServiceKey("", b0.a(DeviceInfoRepository.class))), (HandleInvocationsFromAdViewer) this.$this_registry.resolveService(new ServiceKey("", b0.a(HandleInvocationsFromAdViewer.class))), (CampaignRepository) this.$this_registry.resolveService(new ServiceKey("", b0.a(CampaignRepository.class))), (SendDiagnosticEvent) this.$this_registry.resolveService(new ServiceKey("", b0.a(SendDiagnosticEvent.class))), (GetOperativeEventApi) this.$this_registry.resolveService(new ServiceKey("", b0.a(GetOperativeEventApi.class))), (GetLatestWebViewConfiguration) this.$this_registry.resolveService(new ServiceKey("", b0.a(GetLatestWebViewConfiguration.class))), (AdPlayerScope) this.$this_registry.resolveService(new ServiceKey("", b0.a(AdPlayerScope.class))), (GetAdPlayer) this.$this_registry.resolveService(new ServiceKey("", b0.a(GetAdPlayer.class))), (CacheWebViewAssets) this.$this_registry.resolveService(new ServiceKey("", b0.a(CacheWebViewAssets.class))));
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$196, reason: invalid class name */
        public static final class AnonymousClass196 extends m implements a<HandleInvocationsFromAdViewer> {
            public static final AnonymousClass196 INSTANCE = new AnonymousClass196();

            public AnonymousClass196() {
                super(0);
            }

            @Override // pc.a
            public final HandleInvocationsFromAdViewer invoke() {
                return new HandleInvocationsFromAdViewer();
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$197, reason: invalid class name */
        public static final class AnonymousClass197 extends m implements a<LegacyLoadUseCase> {
            final /* synthetic */ ServicesRegistry $this_registry;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass197(ServicesRegistry servicesRegistry) {
                super(0);
                this.$this_registry = servicesRegistry;
            }

            @Override // pc.a
            public final LegacyLoadUseCase invoke() {
                return new LegacyLoadUseCase((Load) this.$this_registry.resolveService(new ServiceKey("", b0.a(Load.class))), (SendDiagnosticEvent) this.$this_registry.resolveService(new ServiceKey("", b0.a(SendDiagnosticEvent.class))), (GetInitializationState) this.$this_registry.resolveService(new ServiceKey("", b0.a(GetInitializationState.class))), (AwaitInitialization) this.$this_registry.resolveService(new ServiceKey("", b0.a(AwaitInitialization.class))), (SessionRepository) this.$this_registry.resolveService(new ServiceKey("", b0.a(SessionRepository.class))), (AdRepository) this.$this_registry.resolveService(new ServiceKey("", b0.a(AdRepository.class))), (SafeCallbackInvoke) this.$this_registry.resolveService(new ServiceKey("", b0.a(SafeCallbackInvoke.class))), (CleanUpWhenOpportunityExpires) this.$this_registry.resolveService(new ServiceKey("", b0.a(CleanUpWhenOpportunityExpires.class))), (Logger) this.$this_registry.resolveService(new ServiceKey("", b0.a(Logger.class))));
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$198, reason: invalid class name */
        public static final class AnonymousClass198 extends m implements a<SafeCallbackInvoke> {
            final /* synthetic */ ServicesRegistry $this_registry;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass198(ServicesRegistry servicesRegistry) {
                super(0);
                this.$this_registry = servicesRegistry;
            }

            @Override // pc.a
            public final SafeCallbackInvoke invoke() {
                return new CommonSafeCallbackInvoke((y) this.$this_registry.resolveService(new ServiceKey(ServiceProvider.MAIN_DISPATCHER, b0.a(y.class))));
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$199, reason: invalid class name */
        public static final class AnonymousClass199 extends m implements a<InitializeStateNetworkError> {
            final /* synthetic */ ServicesRegistry $this_registry;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass199(ServicesRegistry servicesRegistry) {
                super(0);
                this.$this_registry = servicesRegistry;
            }

            @Override // pc.a
            public final InitializeStateNetworkError invoke() {
                return new InitializeStateNetworkError((ISDKDispatchers) this.$this_registry.resolveService(new ServiceKey("", b0.a(ISDKDispatchers.class))));
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$2, reason: invalid class name */
        public static final class AnonymousClass2 extends m implements a<y> {
            final /* synthetic */ UnityAdsModule $moduleInstance;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass2(UnityAdsModule unityAdsModule) {
                super(0);
                this.$moduleInstance = unityAdsModule;
            }

            @Override // pc.a
            public final y invoke() {
                return this.$moduleInstance.mainDispatcher();
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$20, reason: invalid class name */
        public static final class AnonymousClass20 extends m implements a<i<ByteStringStoreOuterClass.ByteStringStore>> {
            final /* synthetic */ UnityAdsModule $moduleInstance;
            final /* synthetic */ ServicesRegistry $this_registry;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass20(UnityAdsModule unityAdsModule, ServicesRegistry servicesRegistry) {
                super(0);
                this.$moduleInstance = unityAdsModule;
                this.$this_registry = servicesRegistry;
            }

            @Override // pc.a
            public final i<ByteStringStoreOuterClass.ByteStringStore> invoke() {
                return this.$moduleInstance.privacyFsmDataStore((Context) this.$this_registry.resolveService(new ServiceKey("", b0.a(Context.class))), (y) this.$this_registry.resolveService(new ServiceKey(ServiceProvider.IO_DISPATCHER, b0.a(y.class))));
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$200, reason: invalid class name */
        public static final class AnonymousClass200 extends m implements a<CoroutineTimer> {
            final /* synthetic */ ServicesRegistry $this_registry;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass200(ServicesRegistry servicesRegistry) {
                super(0);
                this.$this_registry = servicesRegistry;
            }

            @Override // pc.a
            public final CoroutineTimer invoke() {
                return new CommonCoroutineTimer((y) this.$this_registry.resolveService(new ServiceKey(ServiceProvider.DEFAULT_DISPATCHER, b0.a(y.class))));
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$201, reason: invalid class name */
        public static final class AnonymousClass201 extends m implements a<IEventSender> {
            public static final AnonymousClass201 INSTANCE = new AnonymousClass201();

            public AnonymousClass201() {
                super(0);
            }

            @Override // pc.a
            public final IEventSender invoke() {
                return SharedInstances.INSTANCE.getWebViewEventSender();
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$202, reason: invalid class name */
        public static final class AnonymousClass202 extends m implements a<SetGameId> {
            final /* synthetic */ ServicesRegistry $this_registry;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass202(ServicesRegistry servicesRegistry) {
                super(0);
                this.$this_registry = servicesRegistry;
            }

            @Override // pc.a
            public final SetGameId invoke() {
                return new CommonSetGameId((SessionRepository) this.$this_registry.resolveService(new ServiceKey("", b0.a(SessionRepository.class))));
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$203, reason: invalid class name */
        public static final class AnonymousClass203 extends m implements a<GetGameId> {
            final /* synthetic */ ServicesRegistry $this_registry;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass203(ServicesRegistry servicesRegistry) {
                super(0);
                this.$this_registry = servicesRegistry;
            }

            @Override // pc.a
            public final GetGameId invoke() {
                return new CommonGetGameId((SessionRepository) this.$this_registry.resolveService(new ServiceKey("", b0.a(SessionRepository.class))));
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$204, reason: invalid class name */
        public static final class AnonymousClass204 extends m implements a<ValidateGameId> {
            final /* synthetic */ ServicesRegistry $this_registry;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass204(ServicesRegistry servicesRegistry) {
                super(0);
                this.$this_registry = servicesRegistry;
            }

            @Override // pc.a
            public final ValidateGameId invoke() {
                return new CommonValidateGameId((GetGameId) this.$this_registry.resolveService(new ServiceKey("", b0.a(GetGameId.class))), (SetGameId) this.$this_registry.resolveService(new ServiceKey("", b0.a(SetGameId.class))));
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$205, reason: invalid class name */
        public static final class AnonymousClass205 extends m implements a<ValidateExtrasSize> {
            final /* synthetic */ ServicesRegistry $this_registry;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass205(ServicesRegistry servicesRegistry) {
                super(0);
                this.$this_registry = servicesRegistry;
            }

            @Override // pc.a
            public final ValidateExtrasSize invoke() {
                return new ValidateExtrasSize((SessionRepository) this.$this_registry.resolveService(new ServiceKey("", b0.a(SessionRepository.class))), (SendDiagnosticEvent) this.$this_registry.resolveService(new ServiceKey("", b0.a(SendDiagnosticEvent.class))));
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$206, reason: invalid class name */
        public static final class AnonymousClass206 extends m implements a<ShouldAllowInitialization> {
            final /* synthetic */ ServicesRegistry $this_registry;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass206(ServicesRegistry servicesRegistry) {
                super(0);
                this.$this_registry = servicesRegistry;
            }

            @Override // pc.a
            public final ShouldAllowInitialization invoke() {
                return new CommonShouldAllowInitialization((AlternativeFlowReader) this.$this_registry.resolveService(new ServiceKey("", b0.a(AlternativeFlowReader.class))), (CheckForGameIdAndTestModeChanges) this.$this_registry.resolveService(new ServiceKey("", b0.a(CheckForGameIdAndTestModeChanges.class))), (GetInitializationState) this.$this_registry.resolveService(new ServiceKey("", b0.a(GetInitializationState.class))), (SetInitializationState) this.$this_registry.resolveService(new ServiceKey("", b0.a(SetInitializationState.class))), (ValidateGameId) this.$this_registry.resolveService(new ServiceKey("", b0.a(ValidateGameId.class))));
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$207, reason: invalid class name */
        public static final class AnonymousClass207 extends m implements a<CheckForGameIdAndTestModeChanges> {
            final /* synthetic */ ServicesRegistry $this_registry;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass207(ServicesRegistry servicesRegistry) {
                super(0);
                this.$this_registry = servicesRegistry;
            }

            @Override // pc.a
            public final CheckForGameIdAndTestModeChanges invoke() {
                return new CommonCheckForGameIdAndTestModeChanges((GetGameId) this.$this_registry.resolveService(new ServiceKey("", b0.a(GetGameId.class))), (SendDiagnosticEvent) this.$this_registry.resolveService(new ServiceKey("", b0.a(SendDiagnosticEvent.class))));
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$208, reason: invalid class name */
        public static final class AnonymousClass208 extends m implements a<DownloadPriorityQueue> {
            public static final AnonymousClass208 INSTANCE = new AnonymousClass208();

            public AnonymousClass208() {
                super(0);
            }

            @Override // pc.a
            public final DownloadPriorityQueue invoke() {
                return new DownloadPriorityQueue();
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$209, reason: invalid class name */
        public static final class AnonymousClass209 extends m implements a<CleanupDirectory> {
            final /* synthetic */ ServicesRegistry $this_registry;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass209(ServicesRegistry servicesRegistry) {
                super(0);
                this.$this_registry = servicesRegistry;
            }

            @Override // pc.a
            public final CleanupDirectory invoke() {
                return new CleanupDirectory((Logger) this.$this_registry.resolveService(new ServiceKey("", b0.a(Logger.class))));
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$21, reason: invalid class name */
        public static final class AnonymousClass21 extends m implements a<ByteStringDataSource> {
            final /* synthetic */ UnityAdsModule $moduleInstance;
            final /* synthetic */ ServicesRegistry $this_registry;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass21(UnityAdsModule unityAdsModule, ServicesRegistry servicesRegistry) {
                super(0);
                this.$moduleInstance = unityAdsModule;
                this.$this_registry = servicesRegistry;
            }

            @Override // pc.a
            public final ByteStringDataSource invoke() {
                return this.$moduleInstance.privacyFsmDataStore((i) this.$this_registry.resolveService(new ServiceKey(ServiceProvider.DATA_STORE_PRIVACY_FSM, b0.a(i.class))));
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$210, reason: invalid class name */
        public static final class AnonymousClass210 extends m implements a<FocusRepository> {
            final /* synthetic */ ServicesRegistry $this_registry;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass210(ServicesRegistry servicesRegistry) {
                super(0);
                this.$this_registry = servicesRegistry;
            }

            @Override // pc.a
            public final FocusRepository invoke() {
                return new FocusRepository((AndroidGetLifecycleFlow) this.$this_registry.resolveService(new ServiceKey("", b0.a(AndroidGetLifecycleFlow.class))), (y) this.$this_registry.resolveService(new ServiceKey(ServiceProvider.DEFAULT_DISPATCHER, b0.a(y.class))));
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$211, reason: invalid class name */
        public static final class AnonymousClass211 extends m implements a<AndroidGetIsAdActivity> {
            final /* synthetic */ ServicesRegistry $this_registry;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass211(ServicesRegistry servicesRegistry) {
                super(0);
                this.$this_registry = servicesRegistry;
            }

            @Override // pc.a
            public final AndroidGetIsAdActivity invoke() {
                return new AndroidGetIsAdActivity((SessionRepository) this.$this_registry.resolveService(new ServiceKey("", b0.a(SessionRepository.class))));
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$212, reason: invalid class name */
        public static final class AnonymousClass212 extends m implements a<AndroidGetLifecycleFlow> {
            final /* synthetic */ ServicesRegistry $this_registry;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass212(ServicesRegistry servicesRegistry) {
                super(0);
                this.$this_registry = servicesRegistry;
            }

            @Override // pc.a
            public final AndroidGetLifecycleFlow invoke() {
                return new AndroidGetLifecycleFlow((Context) this.$this_registry.resolveService(new ServiceKey("", b0.a(Context.class))));
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$213, reason: invalid class name */
        public static final class AnonymousClass213 extends m implements a<AndroidHandleFocusCounters> {
            final /* synthetic */ ServicesRegistry $this_registry;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass213(ServicesRegistry servicesRegistry) {
                super(0);
                this.$this_registry = servicesRegistry;
            }

            @Override // pc.a
            public final AndroidHandleFocusCounters invoke() {
                return new AndroidHandleFocusCounters((SessionRepository) this.$this_registry.resolveService(new ServiceKey("", b0.a(SessionRepository.class))), (FocusRepository) this.$this_registry.resolveService(new ServiceKey("", b0.a(FocusRepository.class))), (AndroidGetIsAdActivity) this.$this_registry.resolveService(new ServiceKey("", b0.a(AndroidGetIsAdActivity.class))), (y) this.$this_registry.resolveService(new ServiceKey(ServiceProvider.DEFAULT_DISPATCHER, b0.a(y.class))), null, 16, null);
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$214, reason: invalid class name */
        public static final class AnonymousClass214 extends m implements a<OfferwallAdapterBridge> {
            final /* synthetic */ ServicesRegistry $this_registry;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass214(ServicesRegistry servicesRegistry) {
                super(0);
                this.$this_registry = servicesRegistry;
            }

            @Override // pc.a
            public final OfferwallAdapterBridge invoke() {
                return new OfferwallAdapterBridge((c0) this.$this_registry.resolveService(new ServiceKey(ServiceProvider.NAMED_OFFERWALL_SCOPE, b0.a(c0.class))));
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$215, reason: invalid class name */
        public static final class AnonymousClass215 extends m implements a<OfferwallManager> {
            final /* synthetic */ ServicesRegistry $this_registry;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass215(ServicesRegistry servicesRegistry) {
                super(0);
                this.$this_registry = servicesRegistry;
            }

            @Override // pc.a
            public final OfferwallManager invoke() {
                return new AndroidOfferwallManager((OfferwallAdapterBridge) this.$this_registry.resolveService(new ServiceKey("", b0.a(OfferwallAdapterBridge.class))));
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$216, reason: invalid class name */
        public static final class AnonymousClass216 extends m implements a<LoadOfferwallAd> {
            final /* synthetic */ ServicesRegistry $this_registry;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass216(ServicesRegistry servicesRegistry) {
                super(0);
                this.$this_registry = servicesRegistry;
            }

            @Override // pc.a
            public final LoadOfferwallAd invoke() {
                return new LoadOfferwallAd((OfferwallManager) this.$this_registry.resolveService(new ServiceKey("", b0.a(OfferwallManager.class))));
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$217, reason: invalid class name */
        public static final class AnonymousClass217 extends m implements a<GetIsOfferwallAdReady> {
            final /* synthetic */ ServicesRegistry $this_registry;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass217(ServicesRegistry servicesRegistry) {
                super(0);
                this.$this_registry = servicesRegistry;
            }

            @Override // pc.a
            public final GetIsOfferwallAdReady invoke() {
                return new GetIsOfferwallAdReady((OfferwallManager) this.$this_registry.resolveService(new ServiceKey("", b0.a(OfferwallManager.class))));
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$218, reason: invalid class name */
        public static final class AnonymousClass218 extends m implements a<FIdDataSource> {
            final /* synthetic */ ServicesRegistry $this_registry;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass218(ServicesRegistry servicesRegistry) {
                super(0);
                this.$this_registry = servicesRegistry;
            }

            @Override // pc.a
            public final FIdDataSource invoke() {
                return new CachedFIdDataSource((y) this.$this_registry.resolveService(new ServiceKey(ServiceProvider.IO_DISPATCHER, b0.a(y.class))), new AndroidFIdDataSource((Context) this.$this_registry.resolveService(new ServiceKey("", b0.a(Context.class)))));
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$219, reason: invalid class name */
        public static final class AnonymousClass219 extends m implements a<FIdExistenceDataSource> {
            public static final AnonymousClass219 INSTANCE = new AnonymousClass219();

            public AnonymousClass219() {
                super(0);
            }

            @Override // pc.a
            public final FIdExistenceDataSource invoke() {
                return new AndroidFIdExistenceDataSource("TryRoom");
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$22, reason: invalid class name */
        public static final class AnonymousClass22 extends m implements a<i<ByteStringStoreOuterClass.ByteStringStore>> {
            final /* synthetic */ UnityAdsModule $moduleInstance;
            final /* synthetic */ ServicesRegistry $this_registry;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass22(UnityAdsModule unityAdsModule, ServicesRegistry servicesRegistry) {
                super(0);
                this.$moduleInstance = unityAdsModule;
                this.$this_registry = servicesRegistry;
            }

            @Override // pc.a
            public final i<ByteStringStoreOuterClass.ByteStringStore> invoke() {
                return this.$moduleInstance.nativeConfigurationDataStore((Context) this.$this_registry.resolveService(new ServiceKey("", b0.a(Context.class))), (y) this.$this_registry.resolveService(new ServiceKey(ServiceProvider.IO_DISPATCHER, b0.a(y.class))));
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$220, reason: invalid class name */
        public static final class AnonymousClass220 extends m implements a<CleanUpWhenOpportunityExpires> {
            final /* synthetic */ ServicesRegistry $this_registry;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass220(ServicesRegistry servicesRegistry) {
                super(0);
                this.$this_registry = servicesRegistry;
            }

            @Override // pc.a
            public final CleanUpWhenOpportunityExpires invoke() {
                return new CleanUpWhenOpportunityExpires((y) this.$this_registry.resolveService(new ServiceKey(ServiceProvider.DEFAULT_DISPATCHER, b0.a(y.class))));
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$221, reason: invalid class name */
        public static final class AnonymousClass221 extends m implements a<OrientationRepository> {
            final /* synthetic */ ServicesRegistry $this_registry;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass221(ServicesRegistry servicesRegistry) {
                super(0);
                this.$this_registry = servicesRegistry;
            }

            @Override // pc.a
            public final OrientationRepository invoke() {
                return new OrientationRepository((AndroidGetLifecycleFlow) this.$this_registry.resolveService(new ServiceKey("", b0.a(AndroidGetLifecycleFlow.class))), (y) this.$this_registry.resolveService(new ServiceKey(ServiceProvider.DEFAULT_DISPATCHER, b0.a(y.class))));
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$222, reason: invalid class name */
        public static final class AnonymousClass222 extends m implements a<AndroidAppSetIdDataSource> {
            final /* synthetic */ ServicesRegistry $this_registry;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass222(ServicesRegistry servicesRegistry) {
                super(0);
                this.$this_registry = servicesRegistry;
            }

            @Override // pc.a
            public final AndroidAppSetIdDataSource invoke() {
                return new AndroidAppSetIdDataSource((Context) this.$this_registry.resolveService(new ServiceKey("", b0.a(Context.class))));
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$223, reason: invalid class name */
        public static final class AnonymousClass223 extends m implements a<AndroidUnityInfoDataSource> {
            final /* synthetic */ ServicesRegistry $this_registry;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass223(ServicesRegistry servicesRegistry) {
                super(0);
                this.$this_registry = servicesRegistry;
            }

            @Override // pc.a
            public final AndroidUnityInfoDataSource invoke() {
                return new AndroidUnityInfoDataSource((Context) this.$this_registry.resolveService(new ServiceKey("", b0.a(Context.class))));
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$224, reason: invalid class name */
        public static final class AnonymousClass224 extends m implements a<InstallReferrerDataSource> {
            final /* synthetic */ ServicesRegistry $this_registry;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass224(ServicesRegistry servicesRegistry) {
                super(0);
                this.$this_registry = servicesRegistry;
            }

            @Override // pc.a
            public final InstallReferrerDataSource invoke() {
                return new AndroidInstallReferrerDataSource((Context) this.$this_registry.resolveService(new ServiceKey("", b0.a(Context.class))), (SendDiagnosticEvent) this.$this_registry.resolveService(new ServiceKey("", b0.a(SendDiagnosticEvent.class))));
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$225, reason: invalid class name */
        public static final class AnonymousClass225 extends m implements a<HandleDebugSettings> {
            final /* synthetic */ ServicesRegistry $this_registry;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass225(ServicesRegistry servicesRegistry) {
                super(0);
                this.$this_registry = servicesRegistry;
            }

            @Override // pc.a
            public final HandleDebugSettings invoke() {
                return new HandleDebugSettings((Logger) this.$this_registry.resolveService(new ServiceKey("", b0.a(Logger.class))));
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$226, reason: invalid class name */
        public static final class AnonymousClass226 extends m implements a<Logger> {
            final /* synthetic */ ServicesRegistry $this_registry;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass226(ServicesRegistry servicesRegistry) {
                super(0);
                this.$this_registry = servicesRegistry;
            }

            @Override // pc.a
            public final Logger invoke() {
                return new UnityLogger((SessionRepository) this.$this_registry.resolveService(new ServiceKey("", b0.a(SessionRepository.class))), (CreateFile) this.$this_registry.resolveService(new ServiceKey("", b0.a(CreateFile.class))));
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$227, reason: invalid class name */
        public static final class AnonymousClass227 extends m implements a<IsBillingClientAvailable> {
            public static final AnonymousClass227 INSTANCE = new AnonymousClass227();

            public AnonymousClass227() {
                super(0);
            }

            @Override // pc.a
            public final IsBillingClientAvailable invoke() {
                return new IsBillingClientAvailable();
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$228, reason: invalid class name */
        public static final class AnonymousClass228 extends m implements a<UnityBootConfigDataSource> {
            final /* synthetic */ ServicesRegistry $this_registry;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass228(ServicesRegistry servicesRegistry) {
                super(0);
                this.$this_registry = servicesRegistry;
            }

            @Override // pc.a
            public final UnityBootConfigDataSource invoke() {
                return new AndroidUnityBootConfigDataSource((Context) this.$this_registry.resolveService(new ServiceKey("", b0.a(Context.class))));
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$229, reason: invalid class name */
        public static final class AnonymousClass229 extends m implements a<GetSafeguardedInitializationPolicy> {
            public static final AnonymousClass229 INSTANCE = new AnonymousClass229();

            public AnonymousClass229() {
                super(0);
            }

            @Override // pc.a
            public final GetSafeguardedInitializationPolicy invoke() {
                return new AndroidGetSafeguardedInitializationPolicy();
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$23, reason: invalid class name */
        public static final class AnonymousClass23 extends m implements a<ByteStringDataSource> {
            final /* synthetic */ UnityAdsModule $moduleInstance;
            final /* synthetic */ ServicesRegistry $this_registry;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass23(UnityAdsModule unityAdsModule, ServicesRegistry servicesRegistry) {
                super(0);
                this.$moduleInstance = unityAdsModule;
                this.$this_registry = servicesRegistry;
            }

            @Override // pc.a
            public final ByteStringDataSource invoke() {
                return this.$moduleInstance.nativeConfigurationDataStore((i) this.$this_registry.resolveService(new ServiceKey(ServiceProvider.DATA_STORE_NATIVE_CONFIG, b0.a(i.class))));
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$230, reason: invalid class name */
        public static final class AnonymousClass230 extends m implements a<RequestUrlFactory> {
            final /* synthetic */ ServicesRegistry $this_registry;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass230(ServicesRegistry servicesRegistry) {
                super(0);
                this.$this_registry = servicesRegistry;
            }

            @Override // pc.a
            public final RequestUrlFactory invoke() {
                return new AndroidRequestUrlFactory((SessionRepository) this.$this_registry.resolveService(new ServiceKey("", b0.a(SessionRepository.class))));
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$24, reason: invalid class name */
        public static final class AnonymousClass24 extends m implements a<i<ByteStringStoreOuterClass.ByteStringStore>> {
            final /* synthetic */ UnityAdsModule $moduleInstance;
            final /* synthetic */ ServicesRegistry $this_registry;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass24(UnityAdsModule unityAdsModule, ServicesRegistry servicesRegistry) {
                super(0);
                this.$moduleInstance = unityAdsModule;
                this.$this_registry = servicesRegistry;
            }

            @Override // pc.a
            public final i<ByteStringStoreOuterClass.ByteStringStore> invoke() {
                return this.$moduleInstance.glInfoDataStore((Context) this.$this_registry.resolveService(new ServiceKey("", b0.a(Context.class))), (y) this.$this_registry.resolveService(new ServiceKey(ServiceProvider.IO_DISPATCHER, b0.a(y.class))), (d) this.$this_registry.resolveService(new ServiceKey(ServiceProvider.PREF_GL_INFO, b0.a(d.class))));
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$25, reason: invalid class name */
        public static final class AnonymousClass25 extends m implements a<ByteStringDataSource> {
            final /* synthetic */ UnityAdsModule $moduleInstance;
            final /* synthetic */ ServicesRegistry $this_registry;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass25(UnityAdsModule unityAdsModule, ServicesRegistry servicesRegistry) {
                super(0);
                this.$moduleInstance = unityAdsModule;
                this.$this_registry = servicesRegistry;
            }

            @Override // pc.a
            public final ByteStringDataSource invoke() {
                return this.$moduleInstance.glInfoDataStore((i) this.$this_registry.resolveService(new ServiceKey(ServiceProvider.DATA_STORE_GL_INFO, b0.a(i.class))));
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$26, reason: invalid class name */
        public static final class AnonymousClass26 extends m implements a<UniversalRequestDataStoreProvider> {
            final /* synthetic */ ServicesRegistry $this_registry;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass26(ServicesRegistry servicesRegistry) {
                super(0);
                this.$this_registry = servicesRegistry;
            }

            @Override // pc.a
            public final UniversalRequestDataStoreProvider invoke() {
                return new UniversalRequestDataStoreProvider((Context) this.$this_registry.resolveService(new ServiceKey("", b0.a(Context.class))), (y) this.$this_registry.resolveService(new ServiceKey(ServiceProvider.IO_DISPATCHER, b0.a(y.class))));
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$27, reason: invalid class name */
        public static final class AnonymousClass27 extends m implements a<i<ByteStringStoreOuterClass.ByteStringStore>> {
            final /* synthetic */ UnityAdsModule $moduleInstance;
            final /* synthetic */ ServicesRegistry $this_registry;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass27(UnityAdsModule unityAdsModule, ServicesRegistry servicesRegistry) {
                super(0);
                this.$moduleInstance = unityAdsModule;
                this.$this_registry = servicesRegistry;
            }

            @Override // pc.a
            public final i<ByteStringStoreOuterClass.ByteStringStore> invoke() {
                return this.$moduleInstance.iapTransactionDataStore((Context) this.$this_registry.resolveService(new ServiceKey("", b0.a(Context.class))), (y) this.$this_registry.resolveService(new ServiceKey(ServiceProvider.IO_DISPATCHER, b0.a(y.class))));
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$28, reason: invalid class name */
        public static final class AnonymousClass28 extends m implements a<ByteStringDataSource> {
            final /* synthetic */ UnityAdsModule $moduleInstance;
            final /* synthetic */ ServicesRegistry $this_registry;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass28(UnityAdsModule unityAdsModule, ServicesRegistry servicesRegistry) {
                super(0);
                this.$moduleInstance = unityAdsModule;
                this.$this_registry = servicesRegistry;
            }

            @Override // pc.a
            public final ByteStringDataSource invoke() {
                return this.$moduleInstance.iapTransactionDataStore((i) this.$this_registry.resolveService(new ServiceKey(ServiceProvider.DATA_STORE_IAP_TRANSACTION, b0.a(i.class))));
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$29, reason: invalid class name */
        public static final class AnonymousClass29 extends m implements a<i<WebviewConfigurationStore.WebViewConfigurationStore>> {
            final /* synthetic */ UnityAdsModule $moduleInstance;
            final /* synthetic */ ServicesRegistry $this_registry;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass29(UnityAdsModule unityAdsModule, ServicesRegistry servicesRegistry) {
                super(0);
                this.$moduleInstance = unityAdsModule;
                this.$this_registry = servicesRegistry;
            }

            @Override // pc.a
            public final i<WebviewConfigurationStore.WebViewConfigurationStore> invoke() {
                return this.$moduleInstance.webViewConfigurationDataStore((Context) this.$this_registry.resolveService(new ServiceKey("", b0.a(Context.class))), (y) this.$this_registry.resolveService(new ServiceKey(ServiceProvider.IO_DISPATCHER, b0.a(y.class))));
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$3, reason: invalid class name */
        public static final class AnonymousClass3 extends m implements a<y> {
            final /* synthetic */ UnityAdsModule $moduleInstance;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass3(UnityAdsModule unityAdsModule) {
                super(0);
                this.$moduleInstance = unityAdsModule;
            }

            @Override // pc.a
            public final y invoke() {
                return this.$moduleInstance.defaultDispatcher();
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$30, reason: invalid class name */
        public static final class AnonymousClass30 extends m implements a<AsyncTokenStorage> {
            final /* synthetic */ UnityAdsModule $moduleInstance;
            final /* synthetic */ ServicesRegistry $this_registry;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass30(UnityAdsModule unityAdsModule, ServicesRegistry servicesRegistry) {
                super(0);
                this.$moduleInstance = unityAdsModule;
                this.$this_registry = servicesRegistry;
            }

            @Override // pc.a
            public final AsyncTokenStorage invoke() {
                return this.$moduleInstance.asyncTokenStorage((TokenStorage) this.$this_registry.resolveService(new ServiceKey("", b0.a(TokenStorage.class))), (SDKMetricsSender) this.$this_registry.resolveService(new ServiceKey("", b0.a(SDKMetricsSender.class))));
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$31, reason: invalid class name */
        public static final class AnonymousClass31 extends m implements a<VolumeChangeMonitor> {
            final /* synthetic */ UnityAdsModule $moduleInstance;
            final /* synthetic */ ServicesRegistry $this_registry;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass31(UnityAdsModule unityAdsModule, ServicesRegistry servicesRegistry) {
                super(0);
                this.$moduleInstance = unityAdsModule;
                this.$this_registry = servicesRegistry;
            }

            @Override // pc.a
            public final VolumeChangeMonitor invoke() {
                return this.$moduleInstance.volumeChangeMonitor((VolumeChange) this.$this_registry.resolveService(new ServiceKey("", b0.a(VolumeChange.class))));
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$32, reason: invalid class name */
        public static final class AnonymousClass32 extends m implements a<JsonStorage> {
            final /* synthetic */ UnityAdsModule $moduleInstance;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass32(UnityAdsModule unityAdsModule) {
                super(0);
                this.$moduleInstance = unityAdsModule;
            }

            @Override // pc.a
            public final JsonStorage invoke() {
                return this.$moduleInstance.publicJsonStorage();
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$33, reason: invalid class name */
        public static final class AnonymousClass33 extends m implements a<JsonStorage> {
            final /* synthetic */ UnityAdsModule $moduleInstance;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass33(UnityAdsModule unityAdsModule) {
                super(0);
                this.$moduleInstance = unityAdsModule;
            }

            @Override // pc.a
            public final JsonStorage invoke() {
                return this.$moduleInstance.privateJsonStorage();
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$34, reason: invalid class name */
        public static final class AnonymousClass34 extends m implements a<JsonStorage> {
            final /* synthetic */ UnityAdsModule $moduleInstance;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass34(UnityAdsModule unityAdsModule) {
                super(0);
                this.$moduleInstance = unityAdsModule;
            }

            @Override // pc.a
            public final JsonStorage invoke() {
                return this.$moduleInstance.memoryJsonStorage();
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$35, reason: invalid class name */
        public static final class AnonymousClass35 extends m implements a<NativeConfigurationOuterClass.NativeConfiguration> {
            final /* synthetic */ UnityAdsModule $moduleInstance;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass35(UnityAdsModule unityAdsModule) {
                super(0);
                this.$moduleInstance = unityAdsModule;
            }

            @Override // pc.a
            public final NativeConfigurationOuterClass.NativeConfiguration invoke() {
                return this.$moduleInstance.defaultNativeConfiguration();
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$36, reason: invalid class name */
        public static final class AnonymousClass36 extends m implements a<MeasurementsService> {
            final /* synthetic */ UnityAdsModule $moduleInstance;
            final /* synthetic */ ServicesRegistry $this_registry;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass36(UnityAdsModule unityAdsModule, ServicesRegistry servicesRegistry) {
                super(0);
                this.$moduleInstance = unityAdsModule;
                this.$this_registry = servicesRegistry;
            }

            @Override // pc.a
            public final MeasurementsService invoke() {
                return this.$moduleInstance.measurementService((Context) this.$this_registry.resolveService(new ServiceKey("", b0.a(Context.class))), (ISDKDispatchers) this.$this_registry.resolveService(new ServiceKey("", b0.a(ISDKDispatchers.class))));
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$37, reason: invalid class name */
        public static final class AnonymousClass37 extends m implements a<TopicsService> {
            final /* synthetic */ UnityAdsModule $moduleInstance;
            final /* synthetic */ ServicesRegistry $this_registry;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass37(UnityAdsModule unityAdsModule, ServicesRegistry servicesRegistry) {
                super(0);
                this.$moduleInstance = unityAdsModule;
                this.$this_registry = servicesRegistry;
            }

            @Override // pc.a
            public final TopicsService invoke() {
                return this.$moduleInstance.topicsService((Context) this.$this_registry.resolveService(new ServiceKey("", b0.a(Context.class))), (ISDKDispatchers) this.$this_registry.resolveService(new ServiceKey("", b0.a(ISDKDispatchers.class))));
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$38, reason: invalid class name */
        public static final class AnonymousClass38 extends m implements a<CronetEngineBuilderFactory> {
            public static final AnonymousClass38 INSTANCE = new AnonymousClass38();

            public AnonymousClass38() {
                super(0);
            }

            @Override // pc.a
            public final CronetEngineBuilderFactory invoke() {
                return new CronetEngineBuilderFactory();
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$39, reason: invalid class name */
        public static final class AnonymousClass39 extends m implements a<HttpClientProvider> {
            final /* synthetic */ ServicesRegistry $this_registry;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass39(ServicesRegistry servicesRegistry) {
                super(0);
                this.$this_registry = servicesRegistry;
            }

            @Override // pc.a
            public final HttpClientProvider invoke() {
                return new AndroidHttpClientProvider((AlternativeFlowReader) this.$this_registry.resolveService(new ServiceKey("", b0.a(AlternativeFlowReader.class))), (ISDKDispatchers) this.$this_registry.resolveService(new ServiceKey("", b0.a(ISDKDispatchers.class))), (SendDiagnosticEvent) this.$this_registry.resolveService(new ServiceKey("", b0.a(SendDiagnosticEvent.class))), (Context) this.$this_registry.resolveService(new ServiceKey("", b0.a(Context.class))), (CronetEngineBuilderFactory) this.$this_registry.resolveService(new ServiceKey("", b0.a(CronetEngineBuilderFactory.class))), (MediationTraitsMetadataReader) this.$this_registry.resolveService(new ServiceKey("", b0.a(MediationTraitsMetadataReader.class))));
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$4, reason: invalid class name */
        public static final class AnonymousClass4 extends m implements a<y> {
            final /* synthetic */ UnityAdsModule $moduleInstance;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass4(UnityAdsModule unityAdsModule) {
                super(0);
                this.$moduleInstance = unityAdsModule;
            }

            @Override // pc.a
            public final y invoke() {
                return this.$moduleInstance.ioDispatcher();
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$40, reason: invalid class name */
        public static final class AnonymousClass40 extends m implements a<HttpClient> {
            final /* synthetic */ ServicesRegistry $this_registry;

            /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$40$1, reason: invalid class name and collision with other inner class name */
            @e(c = "com.unity3d.services.core.di.ServiceProvider$initialize$1$40$1", f = "ServiceProvider.kt", l = {480}, m = "invokeSuspend")
            public static final class C02021 extends ic.i implements p<c0, gc.d<? super HttpClient>, Object> {
                final /* synthetic */ ServicesRegistry $this_registry;
                int label;

                /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                public C02021(ServicesRegistry servicesRegistry, gc.d<? super C02021> dVar) {
                    super(2, dVar);
                    this.$this_registry = servicesRegistry;
                }

                @Override // ic.a
                public final gc.d<r> create(Object obj, gc.d<?> dVar) {
                    return new C02021(this.$this_registry, dVar);
                }

                @Override // pc.p
                public final Object invoke(c0 c0Var, gc.d<? super HttpClient> dVar) {
                    return ((C02021) create(c0Var, dVar)).invokeSuspend(r.f5602a);
                }

                @Override // ic.a
                public final Object invokeSuspend(Object obj) {
                    int i10 = this.label;
                    if (i10 != 0) {
                        if (i10 != 1) {
                            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                        }
                        cc.l.a(obj);
                        return obj;
                    }
                    cc.l.a(obj);
                    HttpClientProvider httpClientProvider = (HttpClientProvider) this.$this_registry.resolveService(new ServiceKey("", b0.a(HttpClientProvider.class)));
                    this.label = 1;
                    Object objInvoke = httpClientProvider.invoke(this);
                    hc.a aVar = hc.a.f23978a;
                    return objInvoke == aVar ? aVar : objInvoke;
                }
            }

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass40(ServicesRegistry servicesRegistry) {
                super(0);
                this.$this_registry = servicesRegistry;
            }

            @Override // pc.a
            public final HttpClient invoke() {
                return (HttpClient) f.c(g.f23466a, new C02021(this.$this_registry, null));
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$41, reason: invalid class name */
        public static final class AnonymousClass41 extends m implements a<MediationTraitsMetadataReader> {
            final /* synthetic */ ServicesRegistry $this_registry;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass41(ServicesRegistry servicesRegistry) {
                super(0);
                this.$this_registry = servicesRegistry;
            }

            @Override // pc.a
            public final MediationTraitsMetadataReader invoke() {
                return new MediationTraitsMetadataReader((JsonStorage) this.$this_registry.resolveService(new ServiceKey("MEMORY", b0.a(JsonStorage.class))));
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$42, reason: invalid class name */
        public static final class AnonymousClass42 extends m implements a<AlternativeFlowReader> {
            final /* synthetic */ ServicesRegistry $this_registry;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass42(ServicesRegistry servicesRegistry) {
                super(0);
                this.$this_registry = servicesRegistry;
            }

            @Override // pc.a
            public final AlternativeFlowReader invoke() {
                return new CommonAlternativeFlowReader((ConfigurationReader) this.$this_registry.resolveService(new ServiceKey("", b0.a(ConfigurationReader.class))), (SessionRepository) this.$this_registry.resolveService(new ServiceKey("", b0.a(SessionRepository.class))), (MediationTraitsMetadataReader) this.$this_registry.resolveService(new ServiceKey("", b0.a(MediationTraitsMetadataReader.class))), (ForceAlternativeFlow) this.$this_registry.resolveService(new ServiceKey("", b0.a(ForceAlternativeFlow.class))));
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$43, reason: invalid class name */
        public static final class AnonymousClass43 extends m implements a<TcfDataSource> {
            public static final AnonymousClass43 INSTANCE = new AnonymousClass43();

            public AnonymousClass43() {
                super(0);
            }

            @Override // pc.a
            public final TcfDataSource invoke() {
                return new AndroidTcfDataSource();
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$44, reason: invalid class name */
        public static final class AnonymousClass44 extends m implements a<TcfRepository> {
            final /* synthetic */ ServicesRegistry $this_registry;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass44(ServicesRegistry servicesRegistry) {
                super(0);
                this.$this_registry = servicesRegistry;
            }

            @Override // pc.a
            public final TcfRepository invoke() {
                return new AndroidTcfRepository((TcfDataSource) this.$this_registry.resolveService(new ServiceKey("", b0.a(TcfDataSource.class))));
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$45, reason: invalid class name */
        public static final class AnonymousClass45 extends m implements a<AndroidManifestIntPropertyReader> {
            final /* synthetic */ ServicesRegistry $this_registry;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass45(ServicesRegistry servicesRegistry) {
                super(0);
                this.$this_registry = servicesRegistry;
            }

            @Override // pc.a
            public final AndroidManifestIntPropertyReader invoke() {
                return new AndroidManifestIntPropertyReader((Context) this.$this_registry.resolveService(new ServiceKey("", b0.a(Context.class))));
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$46, reason: invalid class name */
        public static final class AnonymousClass46 extends m implements a<AndroidTestDataInfo> {
            final /* synthetic */ ServicesRegistry $this_registry;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass46(ServicesRegistry servicesRegistry) {
                super(0);
                this.$this_registry = servicesRegistry;
            }

            @Override // pc.a
            public final AndroidTestDataInfo invoke() {
                return new AndroidTestDataInfo((AndroidManifestIntPropertyReader) this.$this_registry.resolveService(new ServiceKey("", b0.a(AndroidManifestIntPropertyReader.class))));
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$47, reason: invalid class name */
        public static final class AnonymousClass47 extends m implements a<GameServerIdReader> {
            final /* synthetic */ ServicesRegistry $this_registry;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass47(ServicesRegistry servicesRegistry) {
                super(0);
                this.$this_registry = servicesRegistry;
            }

            @Override // pc.a
            public final GameServerIdReader invoke() {
                return new GameServerIdReader((JsonStorage) this.$this_registry.resolveService(new ServiceKey("PUBLIC", b0.a(JsonStorage.class))));
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$48, reason: invalid class name */
        public static final class AnonymousClass48 extends m implements a<StoreDataSource> {
            final /* synthetic */ ServicesRegistry $this_registry;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass48(ServicesRegistry servicesRegistry) {
                super(0);
                this.$this_registry = servicesRegistry;
            }

            @Override // pc.a
            public final StoreDataSource invoke() {
                return new AndroidStoreDataSource((Context) this.$this_registry.resolveService(new ServiceKey("", b0.a(Context.class))));
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$49, reason: invalid class name */
        public static final class AnonymousClass49 extends m implements a<AnalyticsDataSource> {
            public static final AnonymousClass49 INSTANCE = new AnonymousClass49();

            public AnonymousClass49() {
                super(0);
            }

            @Override // pc.a
            public final AnalyticsDataSource invoke() {
                return new AndroidAnalyticsDataSource();
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$5, reason: invalid class name */
        public static final class AnonymousClass5 extends m implements a<ISDKDispatchers> {
            final /* synthetic */ UnityAdsModule $moduleInstance;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass5(UnityAdsModule unityAdsModule) {
                super(0);
                this.$moduleInstance = unityAdsModule;
            }

            @Override // pc.a
            public final ISDKDispatchers invoke() {
                return this.$moduleInstance.sdkDispatchers();
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$50, reason: invalid class name */
        public static final class AnonymousClass50 extends m implements a<DeveloperConsentDataSource> {
            final /* synthetic */ ServicesRegistry $this_registry;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass50(ServicesRegistry servicesRegistry) {
                super(0);
                this.$this_registry = servicesRegistry;
            }

            @Override // pc.a
            public final DeveloperConsentDataSource invoke() {
                return new AndroidDeveloperConsentDataSource((FlattenerRulesUseCase) this.$this_registry.resolveService(new ServiceKey(ServiceProvider.DEV_CONSENT_PRIVACY_RULES, b0.a(FlattenerRulesUseCase.class))), (JsonStorage) this.$this_registry.resolveService(new ServiceKey("PUBLIC", b0.a(JsonStorage.class))), (SessionRepository) this.$this_registry.resolveService(new ServiceKey("", b0.a(SessionRepository.class))));
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$51, reason: invalid class name */
        public static final class AnonymousClass51 extends m implements a<DynamicDeviceInfoDataSource> {
            final /* synthetic */ ServicesRegistry $this_registry;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass51(ServicesRegistry servicesRegistry) {
                super(0);
                this.$this_registry = servicesRegistry;
            }

            @Override // pc.a
            public final DynamicDeviceInfoDataSource invoke() {
                return new AndroidDynamicDeviceInfoDataSource((Context) this.$this_registry.resolveService(new ServiceKey("", b0.a(Context.class))), (LifecycleDataSource) this.$this_registry.resolveService(new ServiceKey("", b0.a(LifecycleDataSource.class))));
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$52, reason: invalid class name */
        public static final class AnonymousClass52 extends m implements a<LegacyUserConsentDataSource> {
            final /* synthetic */ ServicesRegistry $this_registry;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass52(ServicesRegistry servicesRegistry) {
                super(0);
                this.$this_registry = servicesRegistry;
            }

            @Override // pc.a
            public final LegacyUserConsentDataSource invoke() {
                return new AndroidLegacyUserConsentDataSource((FlattenerRulesUseCase) this.$this_registry.resolveService(new ServiceKey(ServiceProvider.LEGACY_PRIVACY_RULES, b0.a(FlattenerRulesUseCase.class))), (JsonStorage) this.$this_registry.resolveService(new ServiceKey("PRIVATE", b0.a(JsonStorage.class))));
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$53, reason: invalid class name */
        public static final class AnonymousClass53 extends m implements a<LifecycleDataSource> {
            public static final AnonymousClass53 INSTANCE = new AnonymousClass53();

            public AnonymousClass53() {
                super(0);
            }

            @Override // pc.a
            public final LifecycleDataSource invoke() {
                return new AndroidLifecycleDataSource();
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$54, reason: invalid class name */
        public static final class AnonymousClass54 extends m implements a<CacheDataSource> {
            final /* synthetic */ ServicesRegistry $this_registry;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass54(ServicesRegistry servicesRegistry) {
                super(0);
                this.$this_registry = servicesRegistry;
            }

            @Override // pc.a
            public final CacheDataSource invoke() {
                return new AndroidLocalCacheDataSource((CreateFile) this.$this_registry.resolveService(new ServiceKey("", b0.a(CreateFile.class))), (GetFileExtensionFromUrl) this.$this_registry.resolveService(new ServiceKey("", b0.a(GetFileExtensionFromUrl.class))));
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$55, reason: invalid class name */
        public static final class AnonymousClass55 extends m implements a<CreateFile> {
            public static final AnonymousClass55 INSTANCE = new AnonymousClass55();

            public AnonymousClass55() {
                super(0);
            }

            @Override // pc.a
            public final CreateFile invoke() {
                return new CommonCreateFile();
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$56, reason: invalid class name */
        public static final class AnonymousClass56 extends m implements a<GetFileExtensionFromUrl> {
            final /* synthetic */ ServicesRegistry $this_registry;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass56(ServicesRegistry servicesRegistry) {
                super(0);
                this.$this_registry = servicesRegistry;
            }

            @Override // pc.a
            public final GetFileExtensionFromUrl invoke() {
                return new CommonGetFileExtensionFromUrl((RemoveUrlQuery) this.$this_registry.resolveService(new ServiceKey("", b0.a(RemoveUrlQuery.class))));
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$57, reason: invalid class name */
        public static final class AnonymousClass57 extends m implements a<RemoveUrlQuery> {
            public static final AnonymousClass57 INSTANCE = new AnonymousClass57();

            public AnonymousClass57() {
                super(0);
            }

            @Override // pc.a
            public final RemoveUrlQuery invoke() {
                return new AndroidRemoveUrlQuery();
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$58, reason: invalid class name */
        public static final class AnonymousClass58 extends m implements a<MediationDataSource> {
            final /* synthetic */ ServicesRegistry $this_registry;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass58(ServicesRegistry servicesRegistry) {
                super(0);
                this.$this_registry = servicesRegistry;
            }

            @Override // pc.a
            public final MediationDataSource invoke() {
                return new AndroidMediationDataSource((JsonStorage) this.$this_registry.resolveService(new ServiceKey("MEMORY", b0.a(JsonStorage.class))));
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$59, reason: invalid class name */
        public static final class AnonymousClass59 extends m implements a<PrivacyDeviceInfoDataSource> {
            final /* synthetic */ ServicesRegistry $this_registry;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass59(ServicesRegistry servicesRegistry) {
                super(0);
                this.$this_registry = servicesRegistry;
            }

            @Override // pc.a
            public final PrivacyDeviceInfoDataSource invoke() {
                return new AndroidPrivacyDeviceInfoDataSource((Context) this.$this_registry.resolveService(new ServiceKey("", b0.a(Context.class))), (FIdDataSource) this.$this_registry.resolveService(new ServiceKey("", b0.a(FIdDataSource.class))), (AndroidAppSetIdDataSource) this.$this_registry.resolveService(new ServiceKey("", b0.a(AndroidAppSetIdDataSource.class))));
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$6, reason: invalid class name */
        public static final class AnonymousClass6 extends m implements a<SDKMetricsSender> {
            final /* synthetic */ UnityAdsModule $moduleInstance;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass6(UnityAdsModule unityAdsModule) {
                super(0);
                this.$moduleInstance = unityAdsModule;
            }

            @Override // pc.a
            public final SDKMetricsSender invoke() {
                return this.$moduleInstance.sdkMetrics();
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$60, reason: invalid class name */
        public static final class AnonymousClass60 extends m implements a<CacheDataSource> {
            final /* synthetic */ ServicesRegistry $this_registry;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass60(ServicesRegistry servicesRegistry) {
                super(0);
                this.$this_registry = servicesRegistry;
            }

            @Override // pc.a
            public final CacheDataSource invoke() {
                return new AndroidRemoteCacheDataSource((y) this.$this_registry.resolveService(new ServiceKey(ServiceProvider.IO_DISPATCHER, b0.a(y.class))), (CreateFile) this.$this_registry.resolveService(new ServiceKey("", b0.a(CreateFile.class))), (GetFileExtensionFromUrl) this.$this_registry.resolveService(new ServiceKey("", b0.a(GetFileExtensionFromUrl.class))), (HttpClientProvider) this.$this_registry.resolveService(new ServiceKey("", b0.a(HttpClientProvider.class))));
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$61, reason: invalid class name */
        public static final class AnonymousClass61 extends m implements a<StaticDeviceInfoDataSource> {
            final /* synthetic */ ServicesRegistry $this_registry;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass61(ServicesRegistry servicesRegistry) {
                super(0);
                this.$this_registry = servicesRegistry;
            }

            @Override // pc.a
            public final StaticDeviceInfoDataSource invoke() {
                return new AndroidStaticDeviceInfoDataSource((Context) this.$this_registry.resolveService(new ServiceKey("", b0.a(Context.class))), (ByteStringDataSource) this.$this_registry.resolveService(new ServiceKey(ServiceProvider.DATA_STORE_GL_INFO, b0.a(ByteStringDataSource.class))), (AnalyticsDataSource) this.$this_registry.resolveService(new ServiceKey("", b0.a(AnalyticsDataSource.class))), (StoreDataSource) this.$this_registry.resolveService(new ServiceKey("", b0.a(StoreDataSource.class))), (UnityBootConfigDataSource) this.$this_registry.resolveService(new ServiceKey("", b0.a(UnityBootConfigDataSource.class))));
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$62, reason: invalid class name */
        public static final class AnonymousClass62 extends m implements a<d<ByteStringStoreOuterClass.ByteStringStore>> {
            final /* synthetic */ ServicesRegistry $this_registry;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass62(ServicesRegistry servicesRegistry) {
                super(0);
                this.$this_registry = servicesRegistry;
            }

            @Override // pc.a
            public final d<ByteStringStoreOuterClass.ByteStringStore> invoke() {
                return new FetchGLInfoDataMigration((GetOpenGLRendererInfo) this.$this_registry.resolveService(new ServiceKey("", b0.a(GetOpenGLRendererInfo.class))));
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$63, reason: invalid class name */
        public static final class AnonymousClass63 extends m implements a<UniversalRequestDataSource> {
            final /* synthetic */ ServicesRegistry $this_registry;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass63(ServicesRegistry servicesRegistry) {
                super(0);
                this.$this_registry = servicesRegistry;
            }

            @Override // pc.a
            public final UniversalRequestDataSource invoke() {
                return new UniversalRequestDataSource((UniversalRequestDataStoreProvider) this.$this_registry.resolveService(new ServiceKey("", b0.a(UniversalRequestDataStoreProvider.class))));
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$64, reason: invalid class name */
        public static final class AnonymousClass64 extends m implements a<WebviewConfigurationDataSource> {
            final /* synthetic */ ServicesRegistry $this_registry;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass64(ServicesRegistry servicesRegistry) {
                super(0);
                this.$this_registry = servicesRegistry;
            }

            @Override // pc.a
            public final WebviewConfigurationDataSource invoke() {
                return new WebviewConfigurationDataSource((i) this.$this_registry.resolveService(new ServiceKey(ServiceProvider.DATA_STORE_WEBVIEW_CONFIG, b0.a(i.class))));
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$65, reason: invalid class name */
        public static final class AnonymousClass65 extends m implements a<OmidManager> {
            public static final AnonymousClass65 INSTANCE = new AnonymousClass65();

            public AnonymousClass65() {
                super(0);
            }

            @Override // pc.a
            public final OmidManager invoke() {
                return new AndroidOmidManager();
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$66, reason: invalid class name */
        public static final class AnonymousClass66 extends m implements a<SDKPropertiesManager> {
            public static final AnonymousClass66 INSTANCE = new AnonymousClass66();

            public AnonymousClass66() {
                super(0);
            }

            @Override // pc.a
            public final SDKPropertiesManager invoke() {
                return new AndroidSDKPropertiesManager();
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$67, reason: invalid class name */
        public static final class AnonymousClass67 extends m implements a<StorageManager> {
            public static final AnonymousClass67 INSTANCE = new AnonymousClass67();

            public AnonymousClass67() {
                super(0);
            }

            @Override // pc.a
            public final StorageManager invoke() {
                return new AndroidStorageManager();
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$68, reason: invalid class name */
        public static final class AnonymousClass68 extends m implements a<BillingClientAdapter> {
            final /* synthetic */ ServicesRegistry $this_registry;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass68(ServicesRegistry servicesRegistry) {
                super(0);
                this.$this_registry = servicesRegistry;
            }

            @Override // pc.a
            public final BillingClientAdapter invoke() {
                return new BillingClientAdapterFactory().createBillingClientAdapter((Context) this.$this_registry.resolveService(new ServiceKey("", b0.a(Context.class))));
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$69, reason: invalid class name */
        public static final class AnonymousClass69 extends m implements a<ProductDetailsFetcher> {
            final /* synthetic */ ServicesRegistry $this_registry;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass69(ServicesRegistry servicesRegistry) {
                super(0);
                this.$this_registry = servicesRegistry;
            }

            @Override // pc.a
            public final ProductDetailsFetcher invoke() {
                return new ProductDetailsFetcherWithFallback(new CommonProductDetailsFetcher((BillingClientAdapter) this.$this_registry.resolveService(new ServiceKey("", b0.a(BillingClientAdapter.class))), "inapp"), new CommonProductDetailsFetcher((BillingClientAdapter) this.$this_registry.resolveService(new ServiceKey("", b0.a(BillingClientAdapter.class))), "subs"));
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$7, reason: invalid class name */
        public static final class AnonymousClass7 extends m implements a<c0> {
            final /* synthetic */ UnityAdsModule $moduleInstance;
            final /* synthetic */ ServicesRegistry $this_registry;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass7(UnityAdsModule unityAdsModule, ServicesRegistry servicesRegistry) {
                super(0);
                this.$moduleInstance = unityAdsModule;
                this.$this_registry = servicesRegistry;
            }

            @Override // pc.a
            public final c0 invoke() {
                return this.$moduleInstance.initCoroutineScope((ISDKDispatchers) this.$this_registry.resolveService(new ServiceKey("", b0.a(ISDKDispatchers.class))), (z) this.$this_registry.resolveService(new ServiceKey(ServiceProvider.NAMED_SDK, b0.a(z.class))), (j1) this.$this_registry.resolveService(new ServiceKey(ServiceProvider.NAMED_PUBLIC_JOB, b0.a(j1.class))));
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$70, reason: invalid class name */
        public static final class AnonymousClass70 extends m implements a<TransactionEventManager> {
            final /* synthetic */ ServicesRegistry $this_registry;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass70(ServicesRegistry servicesRegistry) {
                super(0);
                this.$this_registry = servicesRegistry;
            }

            @Override // pc.a
            public final TransactionEventManager invoke() {
                return new TransactionEventManager((c0) this.$this_registry.resolveService(new ServiceKey(ServiceProvider.NAMED_TRANSACTION_SCOPE, b0.a(c0.class))), (BillingClientAdapter) this.$this_registry.resolveService(new ServiceKey("", b0.a(BillingClientAdapter.class))), (GetTransactionData) this.$this_registry.resolveService(new ServiceKey("", b0.a(GetTransactionData.class))), (GetTransactionRequest) this.$this_registry.resolveService(new ServiceKey("", b0.a(GetTransactionRequest.class))), (TransactionEventRepository) this.$this_registry.resolveService(new ServiceKey("", b0.a(TransactionEventRepository.class))), (ByteStringDataSource) this.$this_registry.resolveService(new ServiceKey(ServiceProvider.DATA_STORE_IAP_TRANSACTION, b0.a(ByteStringDataSource.class))), (IsBillingClientAvailable) this.$this_registry.resolveService(new ServiceKey("", b0.a(IsBillingClientAvailable.class))), (SessionRepository) this.$this_registry.resolveService(new ServiceKey("", b0.a(SessionRepository.class))), (ProductDetailsFetcher) this.$this_registry.resolveService(new ServiceKey("", b0.a(ProductDetailsFetcher.class))), (Logger) this.$this_registry.resolveService(new ServiceKey("", b0.a(Logger.class))));
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$71, reason: invalid class name */
        public static final class AnonymousClass71 extends m implements a<AdRepository> {
            public static final AnonymousClass71 INSTANCE = new AnonymousClass71();

            public AnonymousClass71() {
                super(0);
            }

            @Override // pc.a
            public final AdRepository invoke() {
                return new AndroidAdRepository();
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$72, reason: invalid class name */
        public static final class AnonymousClass72 extends m implements a<CacheRepository> {
            final /* synthetic */ ServicesRegistry $this_registry;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass72(ServicesRegistry servicesRegistry) {
                super(0);
                this.$this_registry = servicesRegistry;
            }

            @Override // pc.a
            public final CacheRepository invoke() {
                return new AndroidCacheRepository((y) this.$this_registry.resolveService(new ServiceKey(ServiceProvider.IO_DISPATCHER, b0.a(y.class))), (GetCacheDirectory) this.$this_registry.resolveService(new ServiceKey("", b0.a(GetCacheDirectory.class))), (CacheDataSource) this.$this_registry.resolveService(new ServiceKey(ServiceProvider.NAMED_LOCAL, b0.a(CacheDataSource.class))), (CacheDataSource) this.$this_registry.resolveService(new ServiceKey(ServiceProvider.NAMED_REMOTE, b0.a(CacheDataSource.class))), (Context) this.$this_registry.resolveService(new ServiceKey("", b0.a(Context.class))), (SessionRepository) this.$this_registry.resolveService(new ServiceKey("", b0.a(SessionRepository.class))), (CleanupDirectory) this.$this_registry.resolveService(new ServiceKey("", b0.a(CleanupDirectory.class))), (DownloadPriorityQueue) this.$this_registry.resolveService(new ServiceKey("", b0.a(DownloadPriorityQueue.class))), (CreateFile) this.$this_registry.resolveService(new ServiceKey("", b0.a(CreateFile.class))));
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$73, reason: invalid class name */
        public static final class AnonymousClass73 extends m implements a<GetCacheDirectory> {
            public static final AnonymousClass73 INSTANCE = new AnonymousClass73();

            public AnonymousClass73() {
                super(0);
            }

            @Override // pc.a
            public final GetCacheDirectory invoke() {
                return new CommonGetCacheDirectory();
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$74, reason: invalid class name */
        public static final class AnonymousClass74 extends m implements a<CampaignRepository> {
            final /* synthetic */ ServicesRegistry $this_registry;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass74(ServicesRegistry servicesRegistry) {
                super(0);
                this.$this_registry = servicesRegistry;
            }

            @Override // pc.a
            public final CampaignRepository invoke() {
                return new AndroidCampaignRepository((GetSharedDataTimestamps) this.$this_registry.resolveService(new ServiceKey("", b0.a(GetSharedDataTimestamps.class))));
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$75, reason: invalid class name */
        public static final class AnonymousClass75 extends m implements a<DeveloperConsentRepository> {
            final /* synthetic */ ServicesRegistry $this_registry;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass75(ServicesRegistry servicesRegistry) {
                super(0);
                this.$this_registry = servicesRegistry;
            }

            @Override // pc.a
            public final DeveloperConsentRepository invoke() {
                return new AndroidDeveloperConsentRepository((DeveloperConsentDataSource) this.$this_registry.resolveService(new ServiceKey("", b0.a(DeveloperConsentDataSource.class))));
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$76, reason: invalid class name */
        public static final class AnonymousClass76 extends m implements a<DeviceInfoRepository> {
            final /* synthetic */ ServicesRegistry $this_registry;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass76(ServicesRegistry servicesRegistry) {
                super(0);
                this.$this_registry = servicesRegistry;
            }

            @Override // pc.a
            public final DeviceInfoRepository invoke() {
                return new AndroidDeviceInfoRepository((StaticDeviceInfoDataSource) this.$this_registry.resolveService(new ServiceKey("", b0.a(StaticDeviceInfoDataSource.class))), (DynamicDeviceInfoDataSource) this.$this_registry.resolveService(new ServiceKey("", b0.a(DynamicDeviceInfoDataSource.class))), (PrivacyDeviceInfoDataSource) this.$this_registry.resolveService(new ServiceKey("", b0.a(PrivacyDeviceInfoDataSource.class))), (SessionRepository) this.$this_registry.resolveService(new ServiceKey("", b0.a(SessionRepository.class))));
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$77, reason: invalid class name */
        public static final class AnonymousClass77 extends m implements a<DiagnosticEventRepository> {
            final /* synthetic */ ServicesRegistry $this_registry;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass77(ServicesRegistry servicesRegistry) {
                super(0);
                this.$this_registry = servicesRegistry;
            }

            @Override // pc.a
            public final DiagnosticEventRepository invoke() {
                return new AndroidDiagnosticEventRepository((CoroutineTimer) this.$this_registry.resolveService(new ServiceKey("", b0.a(CoroutineTimer.class))), (GetDiagnosticEventRequest) this.$this_registry.resolveService(new ServiceKey("", b0.a(GetDiagnosticEventRequest.class))), (y) this.$this_registry.resolveService(new ServiceKey(ServiceProvider.DEFAULT_DISPATCHER, b0.a(y.class))));
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$78, reason: invalid class name */
        public static final class AnonymousClass78 extends m implements a<LegacyUserConsentRepository> {
            final /* synthetic */ ServicesRegistry $this_registry;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass78(ServicesRegistry servicesRegistry) {
                super(0);
                this.$this_registry = servicesRegistry;
            }

            @Override // pc.a
            public final LegacyUserConsentRepository invoke() {
                return new AndroidLegacyUserConsentRepository((LegacyUserConsentDataSource) this.$this_registry.resolveService(new ServiceKey("", b0.a(LegacyUserConsentDataSource.class))));
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$79, reason: invalid class name */
        public static final class AnonymousClass79 extends m implements a<MediationProviderParser> {
            public static final AnonymousClass79 INSTANCE = new AnonymousClass79();

            public AnonymousClass79() {
                super(0);
            }

            @Override // pc.a
            public final MediationProviderParser invoke() {
                return new CommonMediationProviderParser();
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$8, reason: invalid class name */
        public static final class AnonymousClass8 extends m implements a<c0> {
            final /* synthetic */ UnityAdsModule $moduleInstance;
            final /* synthetic */ ServicesRegistry $this_registry;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass8(UnityAdsModule unityAdsModule, ServicesRegistry servicesRegistry) {
                super(0);
                this.$moduleInstance = unityAdsModule;
                this.$this_registry = servicesRegistry;
            }

            @Override // pc.a
            public final c0 invoke() {
                return this.$moduleInstance.loadCoroutineScope((ISDKDispatchers) this.$this_registry.resolveService(new ServiceKey("", b0.a(ISDKDispatchers.class))), (z) this.$this_registry.resolveService(new ServiceKey(ServiceProvider.NAMED_SDK, b0.a(z.class))), (j1) this.$this_registry.resolveService(new ServiceKey(ServiceProvider.NAMED_PUBLIC_JOB, b0.a(j1.class))));
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$80, reason: invalid class name */
        public static final class AnonymousClass80 extends m implements a<MediationInfoConverter> {
            final /* synthetic */ ServicesRegistry $this_registry;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass80(ServicesRegistry servicesRegistry) {
                super(0);
                this.$this_registry = servicesRegistry;
            }

            @Override // pc.a
            public final MediationInfoConverter invoke() {
                return new CommonMediationInfoConverter((MediationProviderParser) this.$this_registry.resolveService(new ServiceKey("", b0.a(MediationProviderParser.class))));
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$81, reason: invalid class name */
        public static final class AnonymousClass81 extends m implements a<MediationRepository> {
            final /* synthetic */ ServicesRegistry $this_registry;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass81(ServicesRegistry servicesRegistry) {
                super(0);
                this.$this_registry = servicesRegistry;
            }

            @Override // pc.a
            public final MediationRepository invoke() {
                return new AndroidMediationRepository((MediationDataSource) this.$this_registry.resolveService(new ServiceKey("", b0.a(MediationDataSource.class))), (MediationProviderParser) this.$this_registry.resolveService(new ServiceKey("", b0.a(MediationProviderParser.class))));
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$82, reason: invalid class name */
        public static final class AnonymousClass82 extends m implements a<OpenMeasurementRepository> {
            final /* synthetic */ ServicesRegistry $this_registry;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass82(ServicesRegistry servicesRegistry) {
                super(0);
                this.$this_registry = servicesRegistry;
            }

            @Override // pc.a
            public final OpenMeasurementRepository invoke() {
                return new AndroidOpenMeasurementRepository((y) this.$this_registry.resolveService(new ServiceKey(ServiceProvider.MAIN_DISPATCHER, b0.a(y.class))), (OmidManager) this.$this_registry.resolveService(new ServiceKey("", b0.a(OmidManager.class))));
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$83, reason: invalid class name */
        public static final class AnonymousClass83 extends m implements a<SessionRepository> {
            final /* synthetic */ ServicesRegistry $this_registry;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass83(ServicesRegistry servicesRegistry) {
                super(0);
                this.$this_registry = servicesRegistry;
            }

            @Override // pc.a
            public final SessionRepository invoke() {
                return new AndroidSessionRepository((ByteStringDataSource) this.$this_registry.resolveService(new ServiceKey(ServiceProvider.DATA_STORE_GATEWAY_CACHE, b0.a(ByteStringDataSource.class))), (ByteStringDataSource) this.$this_registry.resolveService(new ServiceKey(ServiceProvider.DATA_STORE_PRIVACY, b0.a(ByteStringDataSource.class))), (ByteStringDataSource) this.$this_registry.resolveService(new ServiceKey(ServiceProvider.DATA_STORE_PRIVACY_FSM, b0.a(ByteStringDataSource.class))), (ByteStringDataSource) this.$this_registry.resolveService(new ServiceKey(ServiceProvider.DATA_STORE_NATIVE_CONFIG, b0.a(ByteStringDataSource.class))), (AndroidUnityInfoDataSource) this.$this_registry.resolveService(new ServiceKey("", b0.a(AndroidUnityInfoDataSource.class))), (NativeConfigurationOuterClass.NativeConfiguration) this.$this_registry.resolveService(new ServiceKey("", b0.a(NativeConfigurationOuterClass.NativeConfiguration.class))), (y) this.$this_registry.resolveService(new ServiceKey(ServiceProvider.IO_DISPATCHER, b0.a(y.class))), (SendDiagnosticEvent) this.$this_registry.resolveService(new ServiceKey("", b0.a(SendDiagnosticEvent.class))));
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$84, reason: invalid class name */
        public static final class AnonymousClass84 extends m implements a<TransactionEventRepository> {
            public static final AnonymousClass84 INSTANCE = new AnonymousClass84();

            public AnonymousClass84() {
                super(0);
            }

            @Override // pc.a
            public final TransactionEventRepository invoke() {
                return new AndroidTransactionEventRepository();
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$85, reason: invalid class name */
        public static final class AnonymousClass85 extends m implements a<OperativeEventRepository> {
            public static final AnonymousClass85 INSTANCE = new AnonymousClass85();

            public AnonymousClass85() {
                super(0);
            }

            @Override // pc.a
            public final OperativeEventRepository invoke() {
                return new OperativeEventRepository();
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$86, reason: invalid class name */
        public static final class AnonymousClass86 extends m implements a<ExecuteAdViewerRequest> {
            final /* synthetic */ ServicesRegistry $this_registry;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass86(ServicesRegistry servicesRegistry) {
                super(0);
                this.$this_registry = servicesRegistry;
            }

            @Override // pc.a
            public final ExecuteAdViewerRequest invoke() {
                return new AndroidExecuteAdViewerRequest((y) this.$this_registry.resolveService(new ServiceKey(ServiceProvider.IO_DISPATCHER, b0.a(y.class))), (HttpClientProvider) this.$this_registry.resolveService(new ServiceKey("", b0.a(HttpClientProvider.class))), (GetCachedAsset) this.$this_registry.resolveService(new ServiceKey("", b0.a(GetCachedAsset.class))));
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$87, reason: invalid class name */
        public static final class AnonymousClass87 extends m implements a<GetByteStringId> {
            public static final AnonymousClass87 INSTANCE = new AnonymousClass87();

            public AnonymousClass87() {
                super(0);
            }

            @Override // pc.a
            public final GetByteStringId invoke() {
                return new AndroidGenerateByteStringId();
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$88, reason: invalid class name */
        public static final class AnonymousClass88 extends m implements a<IntentCreation> {
            public static final AnonymousClass88 INSTANCE = new AnonymousClass88();

            public AnonymousClass88() {
                super(0);
            }

            @Override // pc.a
            public final IntentCreation invoke() {
                return new AndroidIntentCreation();
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$89, reason: invalid class name */
        public static final class AnonymousClass89 extends m implements a<HandleOpenUrl> {
            final /* synthetic */ ServicesRegistry $this_registry;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass89(ServicesRegistry servicesRegistry) {
                super(0);
                this.$this_registry = servicesRegistry;
            }

            @Override // pc.a
            public final HandleOpenUrl invoke() {
                return new AndroidHandleOpenUrl((Context) this.$this_registry.resolveService(new ServiceKey("", b0.a(Context.class))), (IntentCreation) this.$this_registry.resolveService(new ServiceKey("", b0.a(IntentCreation.class))));
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$9, reason: invalid class name */
        public static final class AnonymousClass9 extends m implements a<c0> {
            final /* synthetic */ UnityAdsModule $moduleInstance;
            final /* synthetic */ ServicesRegistry $this_registry;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass9(UnityAdsModule unityAdsModule, ServicesRegistry servicesRegistry) {
                super(0);
                this.$moduleInstance = unityAdsModule;
                this.$this_registry = servicesRegistry;
            }

            @Override // pc.a
            public final c0 invoke() {
                return this.$moduleInstance.showCoroutineScope((ISDKDispatchers) this.$this_registry.resolveService(new ServiceKey("", b0.a(ISDKDispatchers.class))), (z) this.$this_registry.resolveService(new ServiceKey(ServiceProvider.NAMED_SDK, b0.a(z.class))), (j1) this.$this_registry.resolveService(new ServiceKey(ServiceProvider.NAMED_PUBLIC_JOB, b0.a(j1.class))));
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$90, reason: invalid class name */
        public static final class AnonymousClass90 extends m implements a<Refresh> {
            final /* synthetic */ ServicesRegistry $this_registry;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass90(ServicesRegistry servicesRegistry) {
                super(0);
                this.$this_registry = servicesRegistry;
            }

            @Override // pc.a
            public final Refresh invoke() {
                return new AndroidRefresh((y) this.$this_registry.resolveService(new ServiceKey(ServiceProvider.DEFAULT_DISPATCHER, b0.a(y.class))), (GetAdDataRefreshRequest) this.$this_registry.resolveService(new ServiceKey("", b0.a(GetAdDataRefreshRequest.class))), (GetRequestPolicy) this.$this_registry.resolveService(new ServiceKey(ServiceProvider.NAMED_AD_REQ, b0.a(GetRequestPolicy.class))), (GatewayClient) this.$this_registry.resolveService(new ServiceKey("", b0.a(GatewayClient.class))));
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$91, reason: invalid class name */
        public static final class AnonymousClass91 extends m implements a<SendDiagnosticEvent> {
            final /* synthetic */ ServicesRegistry $this_registry;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass91(ServicesRegistry servicesRegistry) {
                super(0);
                this.$this_registry = servicesRegistry;
            }

            @Override // pc.a
            public final SendDiagnosticEvent invoke() {
                return new AndroidSendDiagnosticEvent((DiagnosticEventRepository) this.$this_registry.resolveService(new ServiceKey("", b0.a(DiagnosticEventRepository.class))), (GetDiagnosticEventRequest) this.$this_registry.resolveService(new ServiceKey("", b0.a(GetDiagnosticEventRequest.class))), (LifecycleDataSource) this.$this_registry.resolveService(new ServiceKey("", b0.a(LifecycleDataSource.class))));
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$92, reason: invalid class name */
        public static final class AnonymousClass92 extends m implements a<SendWebViewClientErrorDiagnostics> {
            final /* synthetic */ ServicesRegistry $this_registry;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass92(ServicesRegistry servicesRegistry) {
                super(0);
                this.$this_registry = servicesRegistry;
            }

            @Override // pc.a
            public final SendWebViewClientErrorDiagnostics invoke() {
                return new AndroidSendWebViewClientErrorDiagnostics((SendDiagnosticEvent) this.$this_registry.resolveService(new ServiceKey("", b0.a(SendDiagnosticEvent.class))));
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$93, reason: invalid class name */
        public static final class AnonymousClass93 extends m implements a<Show> {
            final /* synthetic */ ServicesRegistry $this_registry;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass93(ServicesRegistry servicesRegistry) {
                super(0);
                this.$this_registry = servicesRegistry;
            }

            @Override // pc.a
            public final Show invoke() {
                return new AndroidShow((AdRepository) this.$this_registry.resolveService(new ServiceKey("", b0.a(AdRepository.class))), (GameServerIdReader) this.$this_registry.resolveService(new ServiceKey("", b0.a(GameServerIdReader.class))), (SendDiagnosticEvent) this.$this_registry.resolveService(new ServiceKey("", b0.a(SendDiagnosticEvent.class))), (ValidateExtrasSize) this.$this_registry.resolveService(new ServiceKey("", b0.a(ValidateExtrasSize.class))));
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$94, reason: invalid class name */
        public static final class AnonymousClass94 extends m implements a<CacheFile> {
            final /* synthetic */ ServicesRegistry $this_registry;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass94(ServicesRegistry servicesRegistry) {
                super(0);
                this.$this_registry = servicesRegistry;
            }

            @Override // pc.a
            public final CacheFile invoke() {
                return new CommonCacheFile((CacheRepository) this.$this_registry.resolveService(new ServiceKey("", b0.a(CacheRepository.class))), (SendDiagnosticEvent) this.$this_registry.resolveService(new ServiceKey("", b0.a(SendDiagnosticEvent.class))));
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$95, reason: invalid class name */
        public static final class AnonymousClass95 extends m implements a<CleanAssets> {
            final /* synthetic */ ServicesRegistry $this_registry;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass95(ServicesRegistry servicesRegistry) {
                super(0);
                this.$this_registry = servicesRegistry;
            }

            @Override // pc.a
            public final CleanAssets invoke() {
                return new CommonCleanAssets((CacheRepository) this.$this_registry.resolveService(new ServiceKey("", b0.a(CacheRepository.class))), (SendDiagnosticEvent) this.$this_registry.resolveService(new ServiceKey("", b0.a(SendDiagnosticEvent.class))));
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$96, reason: invalid class name */
        public static final class AnonymousClass96 extends m implements a<GetAdObject> {
            final /* synthetic */ ServicesRegistry $this_registry;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass96(ServicesRegistry servicesRegistry) {
                super(0);
                this.$this_registry = servicesRegistry;
            }

            @Override // pc.a
            public final GetAdObject invoke() {
                return new CommonGetAdObject((AdRepository) this.$this_registry.resolveService(new ServiceKey("", b0.a(AdRepository.class))));
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$97, reason: invalid class name */
        public static final class AnonymousClass97 extends m implements a<ScarEligibleEffectiveUseCase> {
            final /* synthetic */ ServicesRegistry $this_registry;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass97(ServicesRegistry servicesRegistry) {
                super(0);
                this.$this_registry = servicesRegistry;
            }

            @Override // pc.a
            public final ScarEligibleEffectiveUseCase invoke() {
                return new CommonScarEligibleEffectiveUseCase((SessionRepository) this.$this_registry.resolveService(new ServiceKey("", b0.a(SessionRepository.class))));
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$98, reason: invalid class name */
        public static final class AnonymousClass98 extends m implements a<GetHeaderBiddingToken> {
            final /* synthetic */ ServicesRegistry $this_registry;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass98(ServicesRegistry servicesRegistry) {
                super(0);
                this.$this_registry = servicesRegistry;
            }

            @Override // pc.a
            public final GetHeaderBiddingToken invoke() {
                return new CommonGetHeaderBiddingToken((BuildHeaderBiddingToken) this.$this_registry.resolveService(new ServiceKey("", b0.a(BuildHeaderBiddingToken.class))), (FetchSignalsAndSendUseCase) this.$this_registry.resolveService(new ServiceKey("", b0.a(FetchSignalsAndSendUseCase.class))), (ScarEligibleEffectiveUseCase) this.$this_registry.resolveService(new ServiceKey("", b0.a(ScarEligibleEffectiveUseCase.class))));
            }
        }

        /* JADX INFO: renamed from: com.unity3d.services.core.di.ServiceProvider$initialize$1$99, reason: invalid class name */
        public static final class AnonymousClass99 extends m implements a<BuildHeaderBiddingToken> {
            final /* synthetic */ ServicesRegistry $this_registry;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass99(ServicesRegistry servicesRegistry) {
                super(0);
                this.$this_registry = servicesRegistry;
            }

            @Override // pc.a
            public final BuildHeaderBiddingToken invoke() {
                return new AndroidBuildHeaderBiddingToken((GetByteStringId) this.$this_registry.resolveService(new ServiceKey("", b0.a(GetByteStringId.class))), (GetClientInfo) this.$this_registry.resolveService(new ServiceKey("", b0.a(GetClientInfo.class))), (GetSharedDataTimestamps) this.$this_registry.resolveService(new ServiceKey("", b0.a(GetSharedDataTimestamps.class))), (GetLimitedSessionToken) this.$this_registry.resolveService(new ServiceKey("", b0.a(GetLimitedSessionToken.class))), (GetInitializationData) this.$this_registry.resolveService(new ServiceKey("", b0.a(GetInitializationData.class))), (DeviceInfoRepository) this.$this_registry.resolveService(new ServiceKey("", b0.a(DeviceInfoRepository.class))), (SessionRepository) this.$this_registry.resolveService(new ServiceKey("", b0.a(SessionRepository.class))), (CampaignRepository) this.$this_registry.resolveService(new ServiceKey("", b0.a(CampaignRepository.class))), (TcfRepository) this.$this_registry.resolveService(new ServiceKey("", b0.a(TcfRepository.class))), (AndroidTestDataInfo) this.$this_registry.resolveService(new ServiceKey("", b0.a(AndroidTestDataInfo.class))), (OfferwallManager) this.$this_registry.resolveService(new ServiceKey("", b0.a(OfferwallManager.class))), (MediationInfoConverter) this.$this_registry.resolveService(new ServiceKey("", b0.a(MediationInfoConverter.class))));
            }
        }

        public AnonymousClass1() {
            super(1);
        }

        @Override // pc.l
        public /* bridge */ /* synthetic */ Object invoke(Object obj) {
            invoke((ServicesRegistry) obj);
            return r.f5602a;
        }

        public final void invoke(ServicesRegistry servicesRegistry) {
            UnityAdsModule unityAdsModule = new UnityAdsModule();
            servicesRegistry.updateService(new ServiceKey("", b0.a(Context.class)), cc.f.i(C02011.INSTANCE));
            servicesRegistry.updateService(new ServiceKey(ServiceProvider.MAIN_DISPATCHER, b0.a(y.class)), cc.f.i(new AnonymousClass2(unityAdsModule)));
            servicesRegistry.updateService(new ServiceKey(ServiceProvider.DEFAULT_DISPATCHER, b0.a(y.class)), cc.f.i(new AnonymousClass3(unityAdsModule)));
            servicesRegistry.updateService(new ServiceKey(ServiceProvider.IO_DISPATCHER, b0.a(y.class)), cc.f.i(new AnonymousClass4(unityAdsModule)));
            servicesRegistry.updateService(new ServiceKey("", b0.a(ISDKDispatchers.class)), cc.f.i(new AnonymousClass5(unityAdsModule)));
            servicesRegistry.updateService(new ServiceKey("", b0.a(SDKMetricsSender.class)), cc.f.i(new AnonymousClass6(unityAdsModule)));
            servicesRegistry.updateService(new ServiceKey(ServiceProvider.NAMED_INIT_SCOPE, b0.a(c0.class)), ServiceFactoryKt.factoryOf(new AnonymousClass7(unityAdsModule, servicesRegistry)));
            servicesRegistry.updateService(new ServiceKey(ServiceProvider.NAMED_LOAD_SCOPE, b0.a(c0.class)), ServiceFactoryKt.factoryOf(new AnonymousClass8(unityAdsModule, servicesRegistry)));
            servicesRegistry.updateService(new ServiceKey(ServiceProvider.NAMED_SHOW_SCOPE, b0.a(c0.class)), ServiceFactoryKt.factoryOf(new AnonymousClass9(unityAdsModule, servicesRegistry)));
            servicesRegistry.updateService(new ServiceKey(ServiceProvider.NAMED_TRANSACTION_SCOPE, b0.a(c0.class)), ServiceFactoryKt.factoryOf(new AnonymousClass10(unityAdsModule, servicesRegistry)));
            servicesRegistry.updateService(new ServiceKey(ServiceProvider.NAMED_GET_TOKEN_SCOPE, b0.a(c0.class)), ServiceFactoryKt.factoryOf(new AnonymousClass11(unityAdsModule, servicesRegistry)));
            servicesRegistry.updateService(new ServiceKey(ServiceProvider.NAMED_SCAR_SCOPE, b0.a(c0.class)), ServiceFactoryKt.factoryOf(new AnonymousClass12(unityAdsModule, servicesRegistry)));
            servicesRegistry.updateService(new ServiceKey(ServiceProvider.NAMED_OFFERWALL_SCOPE, b0.a(c0.class)), ServiceFactoryKt.factoryOf(new AnonymousClass13(unityAdsModule, servicesRegistry)));
            servicesRegistry.updateService(new ServiceKey(ServiceProvider.NAMED_OMID_SCOPE, b0.a(c0.class)), ServiceFactoryKt.factoryOf(new AnonymousClass14(unityAdsModule, servicesRegistry)));
            servicesRegistry.updateService(new ServiceKey(ServiceProvider.NAMED_PUBLIC_JOB, b0.a(j1.class)), ServiceFactoryKt.factoryOf(new AnonymousClass15(unityAdsModule, servicesRegistry)));
            servicesRegistry.updateService(new ServiceKey("", b0.a(ForceAlternativeFlow.class)), cc.f.i(AnonymousClass16.INSTANCE));
            servicesRegistry.updateService(new ServiceKey(ServiceProvider.DATA_STORE_GATEWAY_CACHE, b0.a(ByteStringDataSource.class)), cc.f.i(new AnonymousClass17(servicesRegistry)));
            servicesRegistry.updateService(new ServiceKey(ServiceProvider.DATA_STORE_PRIVACY, b0.a(i.class)), cc.f.i(new AnonymousClass18(unityAdsModule, servicesRegistry)));
            servicesRegistry.updateService(new ServiceKey(ServiceProvider.DATA_STORE_PRIVACY, b0.a(ByteStringDataSource.class)), cc.f.i(new AnonymousClass19(unityAdsModule, servicesRegistry)));
            servicesRegistry.updateService(new ServiceKey(ServiceProvider.DATA_STORE_PRIVACY_FSM, b0.a(i.class)), cc.f.i(new AnonymousClass20(unityAdsModule, servicesRegistry)));
            servicesRegistry.updateService(new ServiceKey(ServiceProvider.DATA_STORE_PRIVACY_FSM, b0.a(ByteStringDataSource.class)), cc.f.i(new AnonymousClass21(unityAdsModule, servicesRegistry)));
            servicesRegistry.updateService(new ServiceKey(ServiceProvider.DATA_STORE_NATIVE_CONFIG, b0.a(i.class)), cc.f.i(new AnonymousClass22(unityAdsModule, servicesRegistry)));
            servicesRegistry.updateService(new ServiceKey(ServiceProvider.DATA_STORE_NATIVE_CONFIG, b0.a(ByteStringDataSource.class)), cc.f.i(new AnonymousClass23(unityAdsModule, servicesRegistry)));
            servicesRegistry.updateService(new ServiceKey(ServiceProvider.DATA_STORE_GL_INFO, b0.a(i.class)), cc.f.i(new AnonymousClass24(unityAdsModule, servicesRegistry)));
            servicesRegistry.updateService(new ServiceKey(ServiceProvider.DATA_STORE_GL_INFO, b0.a(ByteStringDataSource.class)), cc.f.i(new AnonymousClass25(unityAdsModule, servicesRegistry)));
            servicesRegistry.updateService(new ServiceKey("", b0.a(UniversalRequestDataStoreProvider.class)), cc.f.i(new AnonymousClass26(servicesRegistry)));
            servicesRegistry.updateService(new ServiceKey(ServiceProvider.DATA_STORE_IAP_TRANSACTION, b0.a(i.class)), cc.f.i(new AnonymousClass27(unityAdsModule, servicesRegistry)));
            servicesRegistry.updateService(new ServiceKey(ServiceProvider.DATA_STORE_IAP_TRANSACTION, b0.a(ByteStringDataSource.class)), cc.f.i(new AnonymousClass28(unityAdsModule, servicesRegistry)));
            servicesRegistry.updateService(new ServiceKey(ServiceProvider.DATA_STORE_WEBVIEW_CONFIG, b0.a(i.class)), cc.f.i(new AnonymousClass29(unityAdsModule, servicesRegistry)));
            servicesRegistry.updateService(new ServiceKey("", b0.a(AsyncTokenStorage.class)), cc.f.i(new AnonymousClass30(unityAdsModule, servicesRegistry)));
            servicesRegistry.updateService(new ServiceKey("", b0.a(VolumeChangeMonitor.class)), cc.f.i(new AnonymousClass31(unityAdsModule, servicesRegistry)));
            servicesRegistry.updateService(new ServiceKey("PUBLIC", b0.a(JsonStorage.class)), cc.f.i(new AnonymousClass32(unityAdsModule)));
            servicesRegistry.updateService(new ServiceKey("PRIVATE", b0.a(JsonStorage.class)), cc.f.i(new AnonymousClass33(unityAdsModule)));
            servicesRegistry.updateService(new ServiceKey("MEMORY", b0.a(JsonStorage.class)), cc.f.i(new AnonymousClass34(unityAdsModule)));
            servicesRegistry.updateService(new ServiceKey("", b0.a(NativeConfigurationOuterClass.NativeConfiguration.class)), cc.f.i(new AnonymousClass35(unityAdsModule)));
            servicesRegistry.updateService(new ServiceKey("", b0.a(MeasurementsService.class)), cc.f.i(new AnonymousClass36(unityAdsModule, servicesRegistry)));
            servicesRegistry.updateService(new ServiceKey("", b0.a(TopicsService.class)), cc.f.i(new AnonymousClass37(unityAdsModule, servicesRegistry)));
            servicesRegistry.updateService(new ServiceKey("", b0.a(CronetEngineBuilderFactory.class)), cc.f.i(AnonymousClass38.INSTANCE));
            servicesRegistry.updateService(new ServiceKey("", b0.a(HttpClientProvider.class)), cc.f.i(new AnonymousClass39(servicesRegistry)));
            servicesRegistry.updateService(new ServiceKey("", b0.a(HttpClient.class)), cc.f.i(new AnonymousClass40(servicesRegistry)));
            servicesRegistry.updateService(new ServiceKey("", b0.a(MediationTraitsMetadataReader.class)), ServiceFactoryKt.factoryOf(new AnonymousClass41(servicesRegistry)));
            servicesRegistry.updateService(new ServiceKey("", b0.a(AlternativeFlowReader.class)), cc.f.i(new AnonymousClass42(servicesRegistry)));
            servicesRegistry.updateService(new ServiceKey("", b0.a(TcfDataSource.class)), cc.f.i(AnonymousClass43.INSTANCE));
            servicesRegistry.updateService(new ServiceKey("", b0.a(TcfRepository.class)), cc.f.i(new AnonymousClass44(servicesRegistry)));
            servicesRegistry.updateService(new ServiceKey("", b0.a(AndroidManifestIntPropertyReader.class)), cc.f.i(new AnonymousClass45(servicesRegistry)));
            servicesRegistry.updateService(new ServiceKey("", b0.a(AndroidTestDataInfo.class)), cc.f.i(new AnonymousClass46(servicesRegistry)));
            servicesRegistry.updateService(new ServiceKey("", b0.a(GameServerIdReader.class)), cc.f.i(new AnonymousClass47(servicesRegistry)));
            servicesRegistry.updateService(new ServiceKey("", b0.a(StoreDataSource.class)), cc.f.i(new AnonymousClass48(servicesRegistry)));
            servicesRegistry.updateService(new ServiceKey("", b0.a(AnalyticsDataSource.class)), cc.f.i(AnonymousClass49.INSTANCE));
            servicesRegistry.updateService(new ServiceKey("", b0.a(DeveloperConsentDataSource.class)), cc.f.i(new AnonymousClass50(servicesRegistry)));
            servicesRegistry.updateService(new ServiceKey("", b0.a(DynamicDeviceInfoDataSource.class)), cc.f.i(new AnonymousClass51(servicesRegistry)));
            servicesRegistry.updateService(new ServiceKey("", b0.a(LegacyUserConsentDataSource.class)), cc.f.i(new AnonymousClass52(servicesRegistry)));
            servicesRegistry.updateService(new ServiceKey("", b0.a(LifecycleDataSource.class)), cc.f.i(AnonymousClass53.INSTANCE));
            servicesRegistry.updateService(new ServiceKey(ServiceProvider.NAMED_LOCAL, b0.a(CacheDataSource.class)), cc.f.i(new AnonymousClass54(servicesRegistry)));
            servicesRegistry.updateService(new ServiceKey("", b0.a(CreateFile.class)), cc.f.i(AnonymousClass55.INSTANCE));
            servicesRegistry.updateService(new ServiceKey("", b0.a(GetFileExtensionFromUrl.class)), cc.f.i(new AnonymousClass56(servicesRegistry)));
            servicesRegistry.updateService(new ServiceKey("", b0.a(RemoveUrlQuery.class)), cc.f.i(AnonymousClass57.INSTANCE));
            servicesRegistry.updateService(new ServiceKey("", b0.a(MediationDataSource.class)), cc.f.i(new AnonymousClass58(servicesRegistry)));
            servicesRegistry.updateService(new ServiceKey("", b0.a(PrivacyDeviceInfoDataSource.class)), cc.f.i(new AnonymousClass59(servicesRegistry)));
            servicesRegistry.updateService(new ServiceKey(ServiceProvider.NAMED_REMOTE, b0.a(CacheDataSource.class)), cc.f.i(new AnonymousClass60(servicesRegistry)));
            servicesRegistry.updateService(new ServiceKey("", b0.a(StaticDeviceInfoDataSource.class)), cc.f.i(new AnonymousClass61(servicesRegistry)));
            servicesRegistry.updateService(new ServiceKey(ServiceProvider.PREF_GL_INFO, b0.a(d.class)), cc.f.i(new AnonymousClass62(servicesRegistry)));
            servicesRegistry.updateService(new ServiceKey("", b0.a(UniversalRequestDataSource.class)), cc.f.i(new AnonymousClass63(servicesRegistry)));
            servicesRegistry.updateService(new ServiceKey("", b0.a(WebviewConfigurationDataSource.class)), cc.f.i(new AnonymousClass64(servicesRegistry)));
            servicesRegistry.updateService(new ServiceKey("", b0.a(OmidManager.class)), cc.f.i(AnonymousClass65.INSTANCE));
            servicesRegistry.updateService(new ServiceKey("", b0.a(SDKPropertiesManager.class)), cc.f.i(AnonymousClass66.INSTANCE));
            servicesRegistry.updateService(new ServiceKey("", b0.a(StorageManager.class)), cc.f.i(AnonymousClass67.INSTANCE));
            servicesRegistry.updateService(new ServiceKey("", b0.a(BillingClientAdapter.class)), cc.f.i(new AnonymousClass68(servicesRegistry)));
            servicesRegistry.updateService(new ServiceKey("", b0.a(ProductDetailsFetcher.class)), cc.f.i(new AnonymousClass69(servicesRegistry)));
            servicesRegistry.updateService(new ServiceKey("", b0.a(TransactionEventManager.class)), cc.f.i(new AnonymousClass70(servicesRegistry)));
            servicesRegistry.updateService(new ServiceKey("", b0.a(AdRepository.class)), cc.f.i(AnonymousClass71.INSTANCE));
            servicesRegistry.updateService(new ServiceKey("", b0.a(CacheRepository.class)), cc.f.i(new AnonymousClass72(servicesRegistry)));
            servicesRegistry.updateService(new ServiceKey("", b0.a(GetCacheDirectory.class)), cc.f.i(AnonymousClass73.INSTANCE));
            servicesRegistry.updateService(new ServiceKey("", b0.a(CampaignRepository.class)), cc.f.i(new AnonymousClass74(servicesRegistry)));
            servicesRegistry.updateService(new ServiceKey("", b0.a(DeveloperConsentRepository.class)), cc.f.i(new AnonymousClass75(servicesRegistry)));
            servicesRegistry.updateService(new ServiceKey("", b0.a(DeviceInfoRepository.class)), cc.f.i(new AnonymousClass76(servicesRegistry)));
            servicesRegistry.updateService(new ServiceKey("", b0.a(DiagnosticEventRepository.class)), cc.f.i(new AnonymousClass77(servicesRegistry)));
            servicesRegistry.updateService(new ServiceKey("", b0.a(LegacyUserConsentRepository.class)), cc.f.i(new AnonymousClass78(servicesRegistry)));
            servicesRegistry.updateService(new ServiceKey("", b0.a(MediationProviderParser.class)), cc.f.i(AnonymousClass79.INSTANCE));
            servicesRegistry.updateService(new ServiceKey("", b0.a(MediationInfoConverter.class)), cc.f.i(new AnonymousClass80(servicesRegistry)));
            servicesRegistry.updateService(new ServiceKey("", b0.a(MediationRepository.class)), cc.f.i(new AnonymousClass81(servicesRegistry)));
            servicesRegistry.updateService(new ServiceKey("", b0.a(OpenMeasurementRepository.class)), cc.f.i(new AnonymousClass82(servicesRegistry)));
            servicesRegistry.updateService(new ServiceKey("", b0.a(SessionRepository.class)), cc.f.i(new AnonymousClass83(servicesRegistry)));
            servicesRegistry.updateService(new ServiceKey("", b0.a(TransactionEventRepository.class)), cc.f.i(AnonymousClass84.INSTANCE));
            servicesRegistry.updateService(new ServiceKey("", b0.a(OperativeEventRepository.class)), cc.f.i(AnonymousClass85.INSTANCE));
            servicesRegistry.updateService(new ServiceKey("", b0.a(ExecuteAdViewerRequest.class)), cc.f.i(new AnonymousClass86(servicesRegistry)));
            servicesRegistry.updateService(new ServiceKey("", b0.a(GetByteStringId.class)), cc.f.i(AnonymousClass87.INSTANCE));
            servicesRegistry.updateService(new ServiceKey("", b0.a(IntentCreation.class)), ServiceFactoryKt.factoryOf(AnonymousClass88.INSTANCE));
            servicesRegistry.updateService(new ServiceKey("", b0.a(HandleOpenUrl.class)), ServiceFactoryKt.factoryOf(new AnonymousClass89(servicesRegistry)));
            servicesRegistry.updateService(new ServiceKey("", b0.a(Refresh.class)), cc.f.i(new AnonymousClass90(servicesRegistry)));
            servicesRegistry.updateService(new ServiceKey("", b0.a(SendDiagnosticEvent.class)), cc.f.i(new AnonymousClass91(servicesRegistry)));
            servicesRegistry.updateService(new ServiceKey("", b0.a(SendWebViewClientErrorDiagnostics.class)), cc.f.i(new AnonymousClass92(servicesRegistry)));
            servicesRegistry.updateService(new ServiceKey("", b0.a(Show.class)), cc.f.i(new AnonymousClass93(servicesRegistry)));
            servicesRegistry.updateService(new ServiceKey("", b0.a(CacheFile.class)), cc.f.i(new AnonymousClass94(servicesRegistry)));
            servicesRegistry.updateService(new ServiceKey("", b0.a(CleanAssets.class)), cc.f.i(new AnonymousClass95(servicesRegistry)));
            servicesRegistry.updateService(new ServiceKey("", b0.a(GetAdObject.class)), cc.f.i(new AnonymousClass96(servicesRegistry)));
            servicesRegistry.updateService(new ServiceKey("", b0.a(ScarEligibleEffectiveUseCase.class)), ServiceFactoryKt.factoryOf(new AnonymousClass97(servicesRegistry)));
            servicesRegistry.updateService(new ServiceKey("", b0.a(GetHeaderBiddingToken.class)), ServiceFactoryKt.factoryOf(new AnonymousClass98(servicesRegistry)));
            servicesRegistry.updateService(new ServiceKey("", b0.a(BuildHeaderBiddingToken.class)), ServiceFactoryKt.factoryOf(new AnonymousClass99(servicesRegistry)));
            servicesRegistry.updateService(new ServiceKey("", b0.a(TokenNumberProvider.class)), ServiceFactoryKt.factoryOf(new AnonymousClass100(servicesRegistry)));
            servicesRegistry.updateService(new ServiceKey("", b0.a(GetInitializationData.class)), cc.f.i(new AnonymousClass101(servicesRegistry)));
            servicesRegistry.updateService(new ServiceKey("", b0.a(MediationInitBlobMetadataReader.class)), ServiceFactoryKt.factoryOf(new AnonymousClass102(servicesRegistry)));
            servicesRegistry.updateService(new ServiceKey("", b0.a(GetInitializationRequestPayload.class)), cc.f.i(new AnonymousClass103(servicesRegistry)));
            servicesRegistry.updateService(new ServiceKey("", b0.a(GetInitializationState.class)), cc.f.i(new AnonymousClass104(servicesRegistry)));
            servicesRegistry.updateService(new ServiceKey("", b0.a(GetIsFileCache.class)), cc.f.i(new AnonymousClass105(servicesRegistry)));
            servicesRegistry.updateService(new ServiceKey("", b0.a(SetInitializationState.class)), cc.f.i(new AnonymousClass106(servicesRegistry)));
            servicesRegistry.updateService(new ServiceKey(ServiceProvider.NAMED_AD_REQ, b0.a(GetRequestPolicy.class)), cc.f.i(new AnonymousClass107(servicesRegistry)));
            servicesRegistry.updateService(new ServiceKey("", b0.a(GetAdDataRefreshRequest.class)), cc.f.i(new AnonymousClass108(servicesRegistry)));
            servicesRegistry.updateService(new ServiceKey("", b0.a(GetAdPlayerConfigRequest.class)), cc.f.i(new AnonymousClass109(servicesRegistry)));
            servicesRegistry.updateService(new ServiceKey("", b0.a(AndroidGetAdPlayerContext.class)), cc.f.i(new AnonymousClass110(servicesRegistry)));
            servicesRegistry.updateService(new ServiceKey("", b0.a(GetAdRequest.class)), cc.f.i(new AnonymousClass111(servicesRegistry)));
            servicesRegistry.updateService(new ServiceKey("", b0.a(GetHbTokenEventRequest.class)), cc.f.i(AnonymousClass112.INSTANCE));
            servicesRegistry.updateService(new ServiceKey("", b0.a(CommonScarEventReceiver.class)), cc.f.i(new AnonymousClass113(servicesRegistry)));
            servicesRegistry.updateService(new ServiceKey("", b0.a(GMAScarAdapterBridge.class)), cc.f.i(new AnonymousClass114(servicesRegistry)));
            servicesRegistry.updateService(new ServiceKey("", b0.a(ScarTimeHackFixer.class)), cc.f.i(new AnonymousClass115(servicesRegistry)));
            servicesRegistry.updateService(new ServiceKey("", b0.a(ScarManager.class)), cc.f.i(new AnonymousClass116(servicesRegistry)));
            servicesRegistry.updateService(new ServiceKey("", b0.a(FetchSignalsAndSendUseCase.class)), cc.f.i(new AnonymousClass117(servicesRegistry)));
            servicesRegistry.updateService(new ServiceKey("", b0.a(LoadScarAd.class)), cc.f.i(new AnonymousClass118(servicesRegistry)));
            servicesRegistry.updateService(new ServiceKey("", b0.a(HandleGetTokenRequest.class)), cc.f.i(new AnonymousClass119(servicesRegistry)));
            servicesRegistry.updateService(new ServiceKey("", b0.a(GetClientInfo.class)), cc.f.i(new AnonymousClass120(servicesRegistry)));
            servicesRegistry.updateService(new ServiceKey("", b0.a(GetInitializationCompletedRequest.class)), cc.f.i(new AnonymousClass121(servicesRegistry)));
            servicesRegistry.updateService(new ServiceKey("", b0.a(GetInitializationRequest.class)), cc.f.i(new AnonymousClass122(servicesRegistry)));
            servicesRegistry.updateService(new ServiceKey("", b0.a(GetLimitedSessionToken.class)), cc.f.i(new AnonymousClass123(servicesRegistry)));
            servicesRegistry.updateService(new ServiceKey("", b0.a(GetOpenGLRendererInfo.class)), cc.f.i(new AnonymousClass124(servicesRegistry)));
            servicesRegistry.updateService(new ServiceKey("", b0.a(GetSharedDataTimestamps.class)), cc.f.i(AnonymousClass125.INSTANCE));
            servicesRegistry.updateService(new ServiceKey("", b0.a(GetUniversalRequestForPayLoad.class)), cc.f.i(new AnonymousClass126(servicesRegistry)));
            servicesRegistry.updateService(new ServiceKey("", b0.a(GetUniversalRequestSharedData.class)), cc.f.i(new AnonymousClass127(servicesRegistry)));
            servicesRegistry.updateService(new ServiceKey("", b0.a(GetCachedAsset.class)), cc.f.i(new AnonymousClass128(servicesRegistry)));
            servicesRegistry.updateService(new ServiceKey("", b0.a(GetWebViewBridgeUseCase.class)), cc.f.i(new AnonymousClass129(servicesRegistry)));
            servicesRegistry.updateService(new ServiceKey(ServiceProvider.NAMED_INIT_REQ, b0.a(GetRequestPolicy.class)), cc.f.i(new AnonymousClass130(servicesRegistry)));
            servicesRegistry.updateService(new ServiceKey("", b0.a(GetLatestWebViewConfiguration.class)), cc.f.i(new AnonymousClass131(servicesRegistry)));
            servicesRegistry.updateService(new ServiceKey(ServiceProvider.NAMED_OPERATIVE_REQ, b0.a(GetRequestPolicy.class)), cc.f.i(new AnonymousClass132(servicesRegistry)));
            servicesRegistry.updateService(new ServiceKey(ServiceProvider.NAMED_OTHER_REQ, b0.a(GetRequestPolicy.class)), cc.f.i(new AnonymousClass133(servicesRegistry)));
            servicesRegistry.updateService(new ServiceKey("", b0.a(GetPrivacyUpdateRequest.class)), cc.f.i(new AnonymousClass134(servicesRegistry)));
            servicesRegistry.updateService(new ServiceKey("", b0.a(HandleGatewayInitializationResponse.class)), cc.f.i(new AnonymousClass135(servicesRegistry)));
            servicesRegistry.updateService(new ServiceKey("", b0.a(HandleGatewayUniversalResponse.class)), cc.f.i(new AnonymousClass136(servicesRegistry)));
            servicesRegistry.updateService(new ServiceKey("", b0.a(InitializeBoldSDK.class)), cc.f.i(new AnonymousClass137(servicesRegistry)));
            servicesRegistry.updateService(new ServiceKey("", b0.a(LegacyShowUseCase.class)), ServiceFactoryKt.factoryOf(new AnonymousClass138(servicesRegistry)));
            servicesRegistry.updateService(new ServiceKey("", b0.a(SendPrivacyUpdateRequest.class)), cc.f.i(new AnonymousClass139(servicesRegistry)));
            servicesRegistry.updateService(new ServiceKey("", b0.a(TriggerInitializationCompletedRequest.class)), cc.f.i(new AnonymousClass140(servicesRegistry)));
            servicesRegistry.updateService(new ServiceKey("", b0.a(TriggerInitializeListener.class)), cc.f.i(new AnonymousClass141(servicesRegistry)));
            servicesRegistry.updateService(new ServiceKey("", b0.a(DiagnosticEventObserver.class)), cc.f.i(new AnonymousClass142(servicesRegistry)));
            servicesRegistry.updateService(new ServiceKey("", b0.a(EventObservers.class)), cc.f.i(new AnonymousClass143(servicesRegistry)));
            servicesRegistry.updateService(new ServiceKey("", b0.a(GetTransactionData.class)), cc.f.i(new AnonymousClass144(servicesRegistry)));
            servicesRegistry.updateService(new ServiceKey("", b0.a(GetTransactionRequest.class)), cc.f.i(new AnonymousClass145(servicesRegistry)));
            servicesRegistry.updateService(new ServiceKey("", b0.a(GetDiagnosticEventBatchRequest.class)), cc.f.i(AnonymousClass146.INSTANCE));
            servicesRegistry.updateService(new ServiceKey("", b0.a(GetDiagnosticEventRequest.class)), cc.f.i(new AnonymousClass147(servicesRegistry)));
            servicesRegistry.updateService(new ServiceKey("", b0.a(GetOperativeEventApi.class)), cc.f.i(new AnonymousClass148(servicesRegistry)));
            servicesRegistry.updateService(new ServiceKey("", b0.a(GetOperativeEventRequest.class)), cc.f.i(new AnonymousClass149(servicesRegistry)));
            servicesRegistry.updateService(new ServiceKey("", b0.a(HandleGatewayEventResponse.class)), cc.f.i(AnonymousClass150.INSTANCE));
            servicesRegistry.updateService(new ServiceKey("", b0.a(OperativeEventObserver.class)), cc.f.i(new AnonymousClass151(servicesRegistry)));
            servicesRegistry.updateService(new ServiceKey("", b0.a(TransactionEventObserver.class)), cc.f.i(new AnonymousClass152(servicesRegistry)));
            servicesRegistry.updateService(new ServiceKey("", b0.a(UniversalRequestTtlValidator.class)), cc.f.i(AnonymousClass153.INSTANCE));
            servicesRegistry.updateService(new ServiceKey("universal", b0.a(UniversalRequestEventSender.class)), ServiceFactoryKt.factoryOf(new AnonymousClass154(servicesRegistry)));
            servicesRegistry.updateService(new ServiceKey(ServiceProvider.DIAGNOSTICS_EVENT_SENDER, b0.a(UniversalRequestEventSender.class)), ServiceFactoryKt.factoryOf(new AnonymousClass155(servicesRegistry)));
            servicesRegistry.updateService(new ServiceKey(ServiceProvider.OPERATIVE_EVENT_SENDER, b0.a(UniversalRequestEventSender.class)), ServiceFactoryKt.factoryOf(new AnonymousClass156(servicesRegistry)));
            servicesRegistry.updateService(new ServiceKey("", b0.a(OmFinishSession.class)), cc.f.i(new AnonymousClass157(servicesRegistry)));
            servicesRegistry.updateService(new ServiceKey("", b0.a(OmImpressionOccurred.class)), cc.f.i(new AnonymousClass158(servicesRegistry)));
            servicesRegistry.updateService(new ServiceKey("", b0.a(AndroidOmInteraction.class)), cc.f.i(new AnonymousClass159(servicesRegistry)));
            servicesRegistry.updateService(new ServiceKey("", b0.a(GetOmData.class)), cc.f.i(new AnonymousClass160(servicesRegistry)));
            servicesRegistry.updateService(new ServiceKey("", b0.a(IsOMActivated.class)), cc.f.i(new AnonymousClass161(servicesRegistry)));
            servicesRegistry.updateService(new ServiceKey("", b0.a(InitializeOMSDK.class)), cc.f.i(new AnonymousClass162(servicesRegistry)));
            servicesRegistry.updateService(new ServiceKey(ServiceProvider.DEV_CONSENT_PRIVACY_RULES, b0.a(FlattenerRulesUseCase.class)), cc.f.i(AnonymousClass163.INSTANCE));
            servicesRegistry.updateService(new ServiceKey(ServiceProvider.LEGACY_PRIVACY_RULES, b0.a(FlattenerRulesUseCase.class)), cc.f.i(AnonymousClass164.INSTANCE));
            servicesRegistry.updateService(new ServiceKey("", b0.a(BackgroundWorker.class)), cc.f.i(new AnonymousClass165(servicesRegistry)));
            servicesRegistry.updateService(new ServiceKey("", b0.a(DiagnosticEventRequestWorkModifier.class)), cc.f.i(new AnonymousClass166(servicesRegistry)));
            servicesRegistry.updateService(new ServiceKey("", b0.a(GatewayClient.class)), cc.f.i(new AnonymousClass167(servicesRegistry)));
            servicesRegistry.updateService(new ServiceKey(ServiceProvider.NAMED_SDK, b0.a(z.class)), cc.f.i(new AnonymousClass168(servicesRegistry)));
            servicesRegistry.updateService(new ServiceKey("", b0.a(TokenStorage.class)), cc.f.i(AnonymousClass169.INSTANCE));
            servicesRegistry.updateService(new ServiceKey("", b0.a(VolumeChange.class)), cc.f.i(AnonymousClass170.INSTANCE));
            servicesRegistry.updateService(new ServiceKey("", b0.a(ConfigFileFromLocalStorage.class)), cc.f.i(new AnonymousClass171(servicesRegistry)));
            servicesRegistry.updateService(new ServiceKey("", b0.a(InitializeSDK.class)), cc.f.i(new AnonymousClass172(servicesRegistry)));
            servicesRegistry.updateService(new ServiceKey("", b0.a(InitializeStateComplete.class)), cc.f.i(new AnonymousClass173(servicesRegistry)));
            servicesRegistry.updateService(new ServiceKey("", b0.a(InitializeStateConfig.class)), cc.f.i(new AnonymousClass174(servicesRegistry)));
            servicesRegistry.updateService(new ServiceKey("", b0.a(InitializeStateConfigWithLoader.class)), cc.f.i(new AnonymousClass175(servicesRegistry)));
            servicesRegistry.updateService(new ServiceKey("", b0.a(InitializeStateCreate.class)), cc.f.i(new AnonymousClass176(servicesRegistry)));
            servicesRegistry.updateService(new ServiceKey("", b0.a(InitializeStateError.class)), cc.f.i(new AnonymousClass177(servicesRegistry)));
            servicesRegistry.updateService(new ServiceKey("", b0.a(InitializeStateLoadCache.class)), cc.f.i(new AnonymousClass178(servicesRegistry)));
            servicesRegistry.updateService(new ServiceKey("", b0.a(InitializeStateLoadWeb.class)), cc.f.i(new AnonymousClass179(servicesRegistry)));
            servicesRegistry.updateService(new ServiceKey("", b0.a(InitializeStateReset.class)), cc.f.i(new AnonymousClass180(servicesRegistry)));
            servicesRegistry.updateService(new ServiceKey("", b0.a(StoreMonitor.class)), cc.f.i(new AnonymousClass181(servicesRegistry)));
            servicesRegistry.updateService(new ServiceKey("", b0.a(StoreWebViewEventSender.class)), cc.f.i(new AnonymousClass182(servicesRegistry)));
            servicesRegistry.updateService(new ServiceKey("", b0.a(StoreExceptionHandler.class)), cc.f.i(AnonymousClass183.INSTANCE));
            servicesRegistry.updateService(new ServiceKey("", b0.a(StoreEventListenerFactory.class)), cc.f.i(new AnonymousClass184(servicesRegistry)));
            servicesRegistry.updateService(new ServiceKey("", b0.a(ConfigurationReader.class)), cc.f.i(AnonymousClass185.INSTANCE));
            servicesRegistry.updateService(new ServiceKey("", b0.a(AndroidAttribution.class)), cc.f.i(new AnonymousClass186(servicesRegistry)));
            servicesRegistry.updateService(new ServiceKey("", b0.a(AdPlayerScope.class)), ServiceFactoryKt.factoryOf(new AnonymousClass187(servicesRegistry)));
            servicesRegistry.updateService(new ServiceKey("", b0.a(AndroidWebViewClient.class)), ServiceFactoryKt.factoryOf(new AnonymousClass188(servicesRegistry)));
            servicesRegistry.updateService(new ServiceKey("", b0.a(AndroidGetWebViewContainerUseCase.class)), ServiceFactoryKt.factoryOf(new AnonymousClass189(servicesRegistry)));
            servicesRegistry.updateService(new ServiceKey("", b0.a(Load.class)), ServiceFactoryKt.factoryOf(new AnonymousClass190(servicesRegistry)));
            servicesRegistry.updateService(new ServiceKey("", b0.a(AwaitInitialization.class)), ServiceFactoryKt.factoryOf(new AnonymousClass191(servicesRegistry)));
            servicesRegistry.updateService(new ServiceKey("", b0.a(GetAsyncHeaderBiddingToken.class)), ServiceFactoryKt.factoryOf(new AnonymousClass192(servicesRegistry)));
            servicesRegistry.updateService(new ServiceKey("", b0.a(GetAdPlayer.class)), ServiceFactoryKt.factoryOf(new AnonymousClass193(servicesRegistry)));
            servicesRegistry.updateService(new ServiceKey("", b0.a(CacheWebViewAssets.class)), cc.f.i(new AnonymousClass194(servicesRegistry)));
            servicesRegistry.updateService(new ServiceKey("", b0.a(HandleGatewayAdResponse.class)), ServiceFactoryKt.factoryOf(new AnonymousClass195(servicesRegistry)));
            servicesRegistry.updateService(new ServiceKey("", b0.a(HandleInvocationsFromAdViewer.class)), ServiceFactoryKt.factoryOf(AnonymousClass196.INSTANCE));
            servicesRegistry.updateService(new ServiceKey("", b0.a(LegacyLoadUseCase.class)), ServiceFactoryKt.factoryOf(new AnonymousClass197(servicesRegistry)));
            servicesRegistry.updateService(new ServiceKey("", b0.a(SafeCallbackInvoke.class)), cc.f.i(new AnonymousClass198(servicesRegistry)));
            servicesRegistry.updateService(new ServiceKey("", b0.a(InitializeStateNetworkError.class)), ServiceFactoryKt.factoryOf(new AnonymousClass199(servicesRegistry)));
            servicesRegistry.updateService(new ServiceKey("", b0.a(CoroutineTimer.class)), ServiceFactoryKt.factoryOf(new AnonymousClass200(servicesRegistry)));
            servicesRegistry.updateService(new ServiceKey("", b0.a(IEventSender.class)), cc.f.i(AnonymousClass201.INSTANCE));
            servicesRegistry.updateService(new ServiceKey("", b0.a(SetGameId.class)), cc.f.i(new AnonymousClass202(servicesRegistry)));
            servicesRegistry.updateService(new ServiceKey("", b0.a(GetGameId.class)), cc.f.i(new AnonymousClass203(servicesRegistry)));
            servicesRegistry.updateService(new ServiceKey("", b0.a(ValidateGameId.class)), cc.f.i(new AnonymousClass204(servicesRegistry)));
            servicesRegistry.updateService(new ServiceKey("", b0.a(ValidateExtrasSize.class)), cc.f.i(new AnonymousClass205(servicesRegistry)));
            servicesRegistry.updateService(new ServiceKey("", b0.a(ShouldAllowInitialization.class)), cc.f.i(new AnonymousClass206(servicesRegistry)));
            servicesRegistry.updateService(new ServiceKey("", b0.a(CheckForGameIdAndTestModeChanges.class)), cc.f.i(new AnonymousClass207(servicesRegistry)));
            servicesRegistry.updateService(new ServiceKey("", b0.a(DownloadPriorityQueue.class)), cc.f.i(AnonymousClass208.INSTANCE));
            servicesRegistry.updateService(new ServiceKey("", b0.a(CleanupDirectory.class)), cc.f.i(new AnonymousClass209(servicesRegistry)));
            servicesRegistry.updateService(new ServiceKey("", b0.a(FocusRepository.class)), cc.f.i(new AnonymousClass210(servicesRegistry)));
            servicesRegistry.updateService(new ServiceKey("", b0.a(AndroidGetIsAdActivity.class)), cc.f.i(new AnonymousClass211(servicesRegistry)));
            servicesRegistry.updateService(new ServiceKey("", b0.a(AndroidGetLifecycleFlow.class)), cc.f.i(new AnonymousClass212(servicesRegistry)));
            servicesRegistry.updateService(new ServiceKey("", b0.a(AndroidHandleFocusCounters.class)), cc.f.i(new AnonymousClass213(servicesRegistry)));
            servicesRegistry.updateService(new ServiceKey("", b0.a(OfferwallAdapterBridge.class)), cc.f.i(new AnonymousClass214(servicesRegistry)));
            servicesRegistry.updateService(new ServiceKey("", b0.a(OfferwallManager.class)), cc.f.i(new AnonymousClass215(servicesRegistry)));
            servicesRegistry.updateService(new ServiceKey("", b0.a(LoadOfferwallAd.class)), cc.f.i(new AnonymousClass216(servicesRegistry)));
            servicesRegistry.updateService(new ServiceKey("", b0.a(GetIsOfferwallAdReady.class)), cc.f.i(new AnonymousClass217(servicesRegistry)));
            servicesRegistry.updateService(new ServiceKey("", b0.a(FIdDataSource.class)), cc.f.i(new AnonymousClass218(servicesRegistry)));
            servicesRegistry.updateService(new ServiceKey("", b0.a(FIdExistenceDataSource.class)), cc.f.i(AnonymousClass219.INSTANCE));
            servicesRegistry.updateService(new ServiceKey("", b0.a(CleanUpWhenOpportunityExpires.class)), cc.f.i(new AnonymousClass220(servicesRegistry)));
            servicesRegistry.updateService(new ServiceKey("", b0.a(OrientationRepository.class)), cc.f.i(new AnonymousClass221(servicesRegistry)));
            servicesRegistry.updateService(new ServiceKey("", b0.a(AndroidAppSetIdDataSource.class)), cc.f.i(new AnonymousClass222(servicesRegistry)));
            servicesRegistry.updateService(new ServiceKey("", b0.a(AndroidUnityInfoDataSource.class)), cc.f.i(new AnonymousClass223(servicesRegistry)));
            servicesRegistry.updateService(new ServiceKey("", b0.a(InstallReferrerDataSource.class)), cc.f.i(new AnonymousClass224(servicesRegistry)));
            servicesRegistry.updateService(new ServiceKey("", b0.a(HandleDebugSettings.class)), cc.f.i(new AnonymousClass225(servicesRegistry)));
            servicesRegistry.updateService(new ServiceKey("", b0.a(Logger.class)), cc.f.i(new AnonymousClass226(servicesRegistry)));
            servicesRegistry.updateService(new ServiceKey("", b0.a(IsBillingClientAvailable.class)), cc.f.i(AnonymousClass227.INSTANCE));
            servicesRegistry.updateService(new ServiceKey("", b0.a(UnityBootConfigDataSource.class)), cc.f.i(new AnonymousClass228(servicesRegistry)));
            servicesRegistry.updateService(new ServiceKey("", b0.a(GetSafeguardedInitializationPolicy.class)), cc.f.i(AnonymousClass229.INSTANCE));
            servicesRegistry.updateService(new ServiceKey("", b0.a(RequestUrlFactory.class)), ServiceFactoryKt.factoryOf(new AnonymousClass230(servicesRegistry)));
        }
    }

    static {
        ServiceProvider serviceProvider = new ServiceProvider();
        INSTANCE = serviceProvider;
        serviceRegistry = serviceProvider.initialize();
    }

    private ServiceProvider() {
    }

    @Override // com.unity3d.services.core.di.IServiceProvider
    public IServicesRegistry getRegistry() {
        return serviceRegistry;
    }

    @Override // com.unity3d.services.core.di.IServiceProvider
    public IServicesRegistry initialize() {
        return ServicesRegistryKt.registry(AnonymousClass1.INSTANCE);
    }
}
