###### Class com.unity3d.ads.adplayer.ExposedFunctionLocation (com.unity3d.ads.adplayer.ExposedFunctionLocation)
.class public final Lcom/unity3d/ads/adplayer/ExposedFunctionLocation;
.super Ljava/lang/Object;


# static fields
.field public static final ATTRIBUTION_REGISTER_CLICK:Ljava/lang/String; = "com.unity3d.services.ads.api.AdViewer.attributionRegisterClick"

.field public static final ATTRIBUTION_REGISTER_VIEW:Ljava/lang/String; = "com.unity3d.services.ads.api.AdViewer.attributionRegisterView"

.field public static final BROADCAST_EVENT:Ljava/lang/String; = "com.unity3d.services.ads.api.AdViewer.broadcastEvent"

.field public static final CANCEL_SHOW_TIMEOUT:Ljava/lang/String; = "com.unity3d.services.ads.api.AdViewer.cancelShowTimeout"

.field public static final CLICKED:Ljava/lang/String; = "com.unity3d.services.ads.api.AdViewer.clicked"

.field public static final COMPLETED:Ljava/lang/String; = "com.unity3d.services.ads.api.AdViewer.completed"

.field public static final DOWNLOAD:Ljava/lang/String; = "com.unity3d.services.ads.api.AdViewer.download"

.field public static final FAILED:Ljava/lang/String; = "com.unity3d.services.ads.api.AdViewer.failed"

.field public static final GET_AD_CONTEXT:Ljava/lang/String; = "com.unity3d.services.ads.api.AdViewer.getAdContext"

.field public static final GET_ALLOWED_PII:Ljava/lang/String; = "com.unity3d.services.ads.api.AdViewer.getPrivacyAllowedPii"

.field public static final GET_CONNECTION_TYPE:Ljava/lang/String; = "com.unity3d.services.core.api.DeviceInfo.getConnectionType"

.field public static final GET_DEVICE_MAX_VOLUME:Ljava/lang/String; = "com.unity3d.services.core.api.DeviceInfo.getDeviceMaxVolume"

.field public static final GET_DEVICE_VOLUME:Ljava/lang/String; = "com.unity3d.services.core.api.DeviceInfo.getDeviceVolume"

.field public static final GET_EXTRA:Ljava/lang/String; = "com.unity3d.services.ads.api.AdViewer.getExtra"

.field public static final GET_PRIVACY:Ljava/lang/String; = "com.unity3d.services.ads.api.AdViewer.getPrivacyPayload"

.field public static final GET_PRIVACY_FSM:Ljava/lang/String; = "com.unity3d.services.ads.api.AdViewer.getPrivacyFsm"

.field public static final GET_SCREEN_HEIGHT:Ljava/lang/String; = "com.unity3d.services.core.api.DeviceInfo.getScreenHeight"

.field public static final GET_SCREEN_WIDTH:Ljava/lang/String; = "com.unity3d.services.core.api.DeviceInfo.getScreenWidth"

.field public static final GET_SESSION_TOKEN:Ljava/lang/String; = "com.unity3d.services.ads.api.AdViewer.getSessionToken"

.field public static final HEADER_BIDDING_TOKEN_INCREMENT_STARTS:Ljava/lang/String; = "com.unity3d.services.ads.api.AdViewer.hbTokenIncrementStarts"

.field public static final HEADER_BIDDING_TOKEN_INCREMENT_WINS:Ljava/lang/String; = "com.unity3d.services.ads.api.AdViewer.hbTokenIncrementWins"

.field public static final HEADER_BIDDING_TOKEN_RESET:Ljava/lang/String; = "com.unity3d.services.ads.api.AdViewer.hbTokenReset"

.field public static final INCREMENT_BANNER_IMPRESSION_COUNT:Ljava/lang/String; = "com.unity3d.services.ads.api.AdViewer.incrementBannerImpressionCount"

.field public static final INSTANCE:Lcom/unity3d/ads/adplayer/ExposedFunctionLocation;

.field public static final IS_ATTRIBUTION_AVAILABLE:Ljava/lang/String; = "com.unity3d.services.ads.api.AdViewer.isAttributionAvailable"

.field public static final IS_FILE_CACHED:Ljava/lang/String; = "com.unity3d.services.ads.api.AdViewer.isFileCached"

.field public static final IS_OFFERWALL_AD_READY:Ljava/lang/String; = "com.unity3d.services.ads.api.AdViewer.isOfferwallAdReady"

.field public static final LEFT_APPLICATION:Ljava/lang/String; = "com.unity3d.services.ads.api.AdViewer.leftApplication"

.field public static final LOAD_COMPLETE:Ljava/lang/String; = "com.unity3d.services.ads.api.AdViewer.loadComplete"

.field public static final LOAD_ERROR:Ljava/lang/String; = "com.unity3d.services.ads.api.AdViewer.loadError"

.field public static final LOAD_OFFERWALL_AD:Ljava/lang/String; = "com.unity3d.services.ads.api.AdViewer.loadOfferwallAd"

.field public static final LOAD_SCAR_AD:Ljava/lang/String; = "com.unity3d.services.ads.api.AdViewer.loadScarAd"

.field public static final MARK_CAMPAIGN_STATE_SHOWN:Ljava/lang/String; = "com.unity3d.services.ads.api.AdViewer.markCampaignStateAsShown"

.field public static final OM_FINISH_SESSION:Ljava/lang/String; = "com.unity3d.services.ads.api.AdViewer.omidFinishSession"

.field public static final OM_GET_DATA:Ljava/lang/String; = "com.unity3d.services.ads.api.AdViewer.omidGetData"

.field public static final OM_IMPRESSION:Ljava/lang/String; = "com.unity3d.services.ads.api.AdViewer.omidImpression"

.field public static final OM_START_SESSION:Ljava/lang/String; = "com.unity3d.services.ads.api.AdViewer.omidStartSession"

.field public static final OPEN_URL:Ljava/lang/String; = "com.unity3d.services.ads.api.AdViewer.openUrl"

.field public static final RECEIVED_REWARD:Ljava/lang/String; = "com.unity3d.services.ads.api.AdViewer.receivedReward"

.field public static final REFRESH_AD_DATA:Ljava/lang/String; = "com.unity3d.services.ads.api.AdViewer.refreshAdData"

.field public static final REQUEST_GET:Ljava/lang/String; = "com.unity3d.services.core.api.Request.get"

.field public static final REQUEST_HEAD:Ljava/lang/String; = "com.unity3d.services.core.api.Request.head"

.field public static final REQUEST_POST:Ljava/lang/String; = "com.unity3d.services.core.api.Request.post"

.field public static final SEND_DIAGNOSTIC_EVENT:Ljava/lang/String; = "com.unity3d.services.ads.api.AdViewer.sendDiagnosticEvent"

.field public static final SEND_OPERATIVE_EVENT:Ljava/lang/String; = "com.unity3d.services.ads.api.AdViewer.sendOperativeEvent"

.field public static final SEND_PRIVACY_UPDATE_REQUEST:Ljava/lang/String; = "com.unity3d.services.ads.api.AdViewer.sendPrivacyUpdateRequest"

.field public static final SET_ALLOWED_PII:Ljava/lang/String; = "com.unity3d.services.ads.api.AdViewer.setPrivacyAllowedPii"

.field public static final SET_OPPORTUNITY_TTL:Ljava/lang/String; = "com.unity3d.services.ads.api.AdViewer.setOpportunityTTL"

.field public static final SET_ORIENTATION:Ljava/lang/String; = "com.unity3d.services.ads.api.AdViewer.setOrientation"

.field public static final SET_PRIVACY:Ljava/lang/String; = "com.unity3d.services.ads.api.AdViewer.setPrivacyPayload"

.field public static final SET_PRIVACY_FSM:Ljava/lang/String; = "com.unity3d.services.ads.api.AdViewer.setPrivacyFsm"

.field public static final SHOW_OFFERWALL_AD:Ljava/lang/String; = "com.unity3d.services.ads.api.AdViewer.showOfferwallAd"

.field public static final SHOW_SCAR_AD:Ljava/lang/String; = "com.unity3d.services.ads.api.AdViewer.showScarAd"

.field public static final STARTED:Ljava/lang/String; = "com.unity3d.services.ads.api.AdViewer.started"

.field public static final STORAGE_CLEAR:Ljava/lang/String; = "com.unity3d.services.core.api.Storage.clear"

.field public static final STORAGE_DELETE:Ljava/lang/String; = "com.unity3d.services.core.api.Storage.delete"

.field public static final STORAGE_GET:Ljava/lang/String; = "com.unity3d.services.core.api.Storage.get"

.field public static final STORAGE_GET_KEYS:Ljava/lang/String; = "com.unity3d.services.core.api.Storage.getKeys"

.field public static final STORAGE_READ:Ljava/lang/String; = "com.unity3d.services.core.api.Storage.read"

.field public static final STORAGE_SET:Ljava/lang/String; = "com.unity3d.services.core.api.Storage.set"

.field public static final STORAGE_WRITE:Ljava/lang/String; = "com.unity3d.services.core.api.Storage.write"

.field public static final UPDATE_CAMPAIGN_STATE:Ljava/lang/String; = "com.unity3d.services.ads.api.AdViewer.updateCampaignState"

.field public static final UPDATE_TRACKING_TOKEN:Ljava/lang/String; = "com.unity3d.services.ads.api.AdViewer.updateTrackingToken"


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lcom/unity3d/ads/adplayer/ExposedFunctionLocation;

    invoke-direct {v0}, Lcom/unity3d/ads/adplayer/ExposedFunctionLocation;-><init>()V

    sput-object v0, Lcom/unity3d/ads/adplayer/ExposedFunctionLocation;->INSTANCE:Lcom/unity3d/ads/adplayer/ExposedFunctionLocation;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
