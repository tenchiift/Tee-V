###### Class com.huawei.openalliance.ad.ppskit.bi (com.huawei.openalliance.ad.ppskit.bi)
.class public Lcom/huawei/openalliance/ad/ppskit/bi;
.super Ljava/lang/Object;


# static fields
.field private static final a:Ljava/lang/String; = "ApiCommandManager"

.field private static b:Lcom/huawei/openalliance/ad/ppskit/bi;

.field private static final c:[B


# instance fields
.field private final d:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/huawei/openalliance/ad/ppskit/fa;",
            ">;"
        }
    .end annotation
.end field

.field private final e:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Class<",
            "+",
            "Lcom/huawei/openalliance/ad/ppskit/fa;",
            ">;>;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/4 v0, 0x0

    new-array v0, v0, [B

    sput-object v0, Lcom/huawei/openalliance/ad/ppskit/bi;->c:[B

    return-void
.end method

.method private constructor <init>()V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/bi;->d:Ljava/util/Map;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/bi;->e:Ljava/util/Map;

    const-string v1, "reqConfig"

    const-class v2, Lcom/huawei/openalliance/ad/ppskit/ej;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "reqPreSplashAd"

    const-class v2, Lcom/huawei/openalliance/ad/ppskit/eh;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "reqSplashAd"

    const-class v2, Lcom/huawei/openalliance/ad/ppskit/ek;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "reqPreNativeAd"

    const-class v2, Lcom/huawei/openalliance/ad/ppskit/eg;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "reqNativeAd"

    const-class v2, Lcom/huawei/openalliance/ad/ppskit/ed;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "queryCacheSplashAd"

    const-class v2, Lcom/huawei/openalliance/ad/ppskit/da;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "updateContentOnAdLoad"

    const-class v2, Lcom/huawei/openalliance/ad/ppskit/ex;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "resetDisplayDateAndCount"

    const-class v2, Lcom/huawei/openalliance/ad/ppskit/el;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "reportShowEvent"

    const-class v2, Lcom/huawei/openalliance/ad/ppskit/he;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "reportShowStartEvent"

    const-class v2, Lcom/huawei/openalliance/ad/ppskit/hf;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "rptSoundBtnEvent"

    const-class v2, Lcom/huawei/openalliance/ad/ppskit/hg;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "rptVideoStateEvent"

    const-class v2, Lcom/huawei/openalliance/ad/ppskit/hi;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "rptClickEvent"

    const-class v2, Lcom/huawei/openalliance/ad/ppskit/gx;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "rptCloseEvt"

    const-class v2, Lcom/huawei/openalliance/ad/ppskit/gz;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "rptIntentOpenEvt"

    const-class v2, Lcom/huawei/openalliance/ad/ppskit/hb;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "rptAppOpenEvt"

    const-class v2, Lcom/huawei/openalliance/ad/ppskit/gw;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "startDownloadApp"

    const-class v2, Lcom/huawei/openalliance/ad/ppskit/gp;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "pauseDownloadApp"

    const-class v2, Lcom/huawei/openalliance/ad/ppskit/gl;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "resumeDownloadApp"

    const-class v2, Lcom/huawei/openalliance/ad/ppskit/gn;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "cancelDownloadApp"

    const-class v2, Lcom/huawei/openalliance/ad/ppskit/gc;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "reserveDownloadApp"

    const-class v2, Lcom/huawei/openalliance/ad/ppskit/gh;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "getDownloadStatus"

    const-class v2, Lcom/huawei/openalliance/ad/ppskit/gm;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "trafficReminderExceptionEvent"

    const-class v2, Lcom/huawei/openalliance/ad/ppskit/gr;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "reqPlaceAd"

    const-class v2, Lcom/huawei/openalliance/ad/ppskit/ee;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "reqRewardAd"

    const-class v2, Lcom/huawei/openalliance/ad/ppskit/ei;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "rptPlacePlayErr"

    const-class v2, Lcom/huawei/openalliance/ad/ppskit/ff;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "rptAdInvalidEvt"

    const-class v2, Lcom/huawei/openalliance/ad/ppskit/fg;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "downSourceFetcher"

    const-class v2, Lcom/huawei/openalliance/ad/ppskit/ge;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "startVideoCache"

    const-class v2, Lcom/huawei/openalliance/ad/ppskit/es;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "stopVideoCache"

    const-class v2, Lcom/huawei/openalliance/ad/ppskit/et;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "openDetailPage"

    const-class v2, Lcom/huawei/openalliance/ad/ppskit/cr;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "showReward"

    const-class v2, Lcom/huawei/openalliance/ad/ppskit/eq;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "reportWebOpen"

    const-class v2, Lcom/huawei/openalliance/ad/ppskit/hl;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "reportWebClose"

    const-class v2, Lcom/huawei/openalliance/ad/ppskit/hj;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "reportWebLoadFinish"

    const-class v2, Lcom/huawei/openalliance/ad/ppskit/hk;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "installDialogException"

    const-class v2, Lcom/huawei/openalliance/ad/ppskit/gk;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "syncAgProtocolStatus"

    const-class v2, Lcom/huawei/openalliance/ad/ppskit/gq;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "apistatistics"

    const-class v2, Lcom/huawei/openalliance/ad/ppskit/fi;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "adOnRewarded"

    const-class v2, Lcom/huawei/openalliance/ad/ppskit/gu;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "interstitial_ad_load"

    const-class v2, Lcom/huawei/openalliance/ad/ppskit/eb;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "reqPreInterstitialAd"

    const-class v2, Lcom/huawei/openalliance/ad/ppskit/ef;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "interstitial_ad_show"

    const-class v2, Lcom/huawei/openalliance/ad/ppskit/ep;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "rptAdServe"

    const-class v2, Lcom/huawei/openalliance/ad/ppskit/gv;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "AppNotificationExceptionCmd"

    const-class v2, Lcom/huawei/openalliance/ad/ppskit/ga;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "rptSplashFailedEvt"

    const-class v2, Lcom/huawei/openalliance/ad/ppskit/fs;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "startFatDownloadApp"

    const-class v2, Lcom/huawei/openalliance/ad/ppskit/gs;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "message_notify_handler"

    const-class v2, Lcom/huawei/openalliance/ad/ppskit/cl;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "message_notify_send"

    const-class v2, Lcom/huawei/openalliance/ad/ppskit/cm;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "rptInnerErrorEvent"

    const-class v2, Lcom/huawei/openalliance/ad/ppskit/fp;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "rptVideoStartCostTime"

    const-class v2, Lcom/huawei/openalliance/ad/ppskit/fx;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "reportVideoPlayException"

    const-class v2, Lcom/huawei/openalliance/ad/ppskit/fw;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "checkCachedVideo"

    const-class v2, Lcom/huawei/openalliance/ad/ppskit/bu;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "rptSplashDismissForExSplash"

    const-class v2, Lcom/huawei/openalliance/ad/ppskit/fu;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "rptLandingEvent"

    const-class v2, Lcom/huawei/openalliance/ad/ppskit/hc;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "rptReqAgPendingIntent"

    const-class v2, Lcom/huawei/openalliance/ad/ppskit/fr;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "rptAgApiCalledEvt"

    const-class v2, Lcom/huawei/openalliance/ad/ppskit/fh;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "arContentVertify"

    const-class v2, Lcom/huawei/openalliance/ad/ppskit/bo;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "openArDetailPage"

    const-class v2, Lcom/huawei/openalliance/ad/ppskit/co;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "openArDetailPageNew"

    const-class v2, Lcom/huawei/openalliance/ad/ppskit/cp;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "openArDetailPageNewParam"

    const-class v2, Lcom/huawei/openalliance/ad/ppskit/cq;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "rptKitVersion"

    const-class v2, Lcom/huawei/openalliance/ad/ppskit/di;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "queryAppPermissions"

    const-class v2, Lcom/huawei/openalliance/ad/ppskit/ea;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "getSpareSplashAd"

    const-class v2, Lcom/huawei/openalliance/ad/ppskit/cf;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "rptStartSpareSplashAd"

    const-class v2, Lcom/huawei/openalliance/ad/ppskit/fv;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "rptImageLoadFailedEvent"

    const-class v2, Lcom/huawei/openalliance/ad/ppskit/fo;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "getNormalSplashAd"

    const-class v2, Lcom/huawei/openalliance/ad/ppskit/ce;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "rptExLinkedEvent"

    const-class v2, Lcom/huawei/openalliance/ad/ppskit/fn;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "rptArLandingPageResult"

    const-class v2, Lcom/huawei/openalliance/ad/ppskit/fj;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "rptSplashAdTagClick"

    const-class v2, Lcom/huawei/openalliance/ad/ppskit/ft;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "apiReqConfig"

    const-class v2, Lcom/huawei/openalliance/ad/ppskit/bn;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "consentlookup"

    const-class v2, Lcom/huawei/openalliance/ad/ppskit/ck;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "reportconfirmresult"

    const-class v2, Lcom/huawei/openalliance/ad/ppskit/dr;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "oaidSettingException"

    const-class v2, Lcom/huawei/openalliance/ad/ppskit/hn;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "queryAdContentData"

    const-class v2, Lcom/huawei/openalliance/ad/ppskit/cx;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "delContentById"

    const-class v2, Lcom/huawei/openalliance/ad/ppskit/by;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "handleUriAction"

    const-class v2, Lcom/huawei/openalliance/ad/ppskit/cg;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "reportFullScreenNotify"

    const-class v2, Lcom/huawei/openalliance/ad/ppskit/gf;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "reqAdViaApi"

    const-class v2, Lcom/huawei/openalliance/ad/ppskit/dz;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "buildApiRequestBody"

    const-class v2, Lcom/huawei/openalliance/ad/ppskit/bm;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "queryPkgInfo"

    const-class v2, Lcom/huawei/openalliance/ad/ppskit/dj;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "reportEventFullScreenNotify"

    const-class v2, Lcom/huawei/openalliance/ad/ppskit/fm;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "queryActivityExist"

    const-class v2, Lcom/huawei/openalliance/ad/ppskit/cw;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "openAppMainPage"

    const-class v2, Lcom/huawei/openalliance/ad/ppskit/cn;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "recommendationSettingException"

    const-class v2, Lcom/huawei/openalliance/ad/ppskit/fd;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "rptAppInstallEvt"

    const-class v2, Lcom/huawei/openalliance/ad/ppskit/hd;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "remoteSharedPrefSet"

    const-class v2, Lcom/huawei/openalliance/ad/ppskit/dp;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "preRequest"

    const-class v2, Lcom/huawei/openalliance/ad/ppskit/cu;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "preloadWebView"

    const-class v2, Lcom/huawei/openalliance/ad/ppskit/cv;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "continueInstall"

    const-class v2, Lcom/huawei/openalliance/ad/ppskit/gd;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "reportInstallPermission"

    const-class v2, Lcom/huawei/openalliance/ad/ppskit/gg;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "reportClickPlayEvent"

    const-class v2, Lcom/huawei/openalliance/ad/ppskit/gy;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "rptFeedbackAction"

    const-class v2, Lcom/huawei/openalliance/ad/ppskit/fl;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "rptFeedbackEvt"

    const-class v2, Lcom/huawei/openalliance/ad/ppskit/ha;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "rptVastProgress"

    const-class v2, Lcom/huawei/openalliance/ad/ppskit/hh;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "setAutoOpen"

    const-class v2, Lcom/huawei/openalliance/ad/ppskit/go;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "queryContentPath"

    const-class v2, Lcom/huawei/openalliance/ad/ppskit/dg;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "downTContent"

    const-class v2, Lcom/huawei/openalliance/ad/ppskit/cc;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "rptDynamicLoaderResult"

    const-class v2, Lcom/huawei/openalliance/ad/ppskit/fk;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "reportNoCachePlayInCacheMode"

    const-class v2, Lcom/huawei/openalliance/ad/ppskit/fq;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "triggerQueryCachedContent"

    const-class v2, Lcom/huawei/openalliance/ad/ppskit/ev;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "openTransparencyPage"

    const-class v2, Lcom/huawei/openalliance/ad/ppskit/ct;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public static a()Lcom/huawei/openalliance/ad/ppskit/bi;
    .registers 2

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/bi;->c:[B

    monitor-enter v0

    :try_start_3
    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/bi;->b:Lcom/huawei/openalliance/ad/ppskit/bi;

    if-nez v1, :cond_11

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/bi;

    invoke-direct {v1}, Lcom/huawei/openalliance/ad/ppskit/bi;-><init>()V

    sput-object v1, Lcom/huawei/openalliance/ad/ppskit/bi;->b:Lcom/huawei/openalliance/ad/ppskit/bi;

    goto :goto_11

    :catchall_f
    move-exception v1

    goto :goto_15

    :cond_11
    :goto_11
    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/bi;->b:Lcom/huawei/openalliance/ad/ppskit/bi;

    monitor-exit v0

    return-object v1

    :goto_15
    monitor-exit v0
    :try_end_16
    .catchall {:try_start_3 .. :try_end_16} :catchall_f

    throw v1
.end method


# virtual methods
.method public a(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/fa;
    .registers 9

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    const-string v2, "ApiCommandManager"

    if-eqz v0, :cond_f

    const-string p1, "get cmd, method is empty"

    :goto_b
    invoke-static {v2, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-object v1

    :cond_f
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/bi;->d:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/huawei/openalliance/ad/ppskit/fa;

    if-nez v0, :cond_69

    const/4 v3, 0x1

    new-array v4, v3, [Ljava/lang/Object;

    const/4 v5, 0x0

    aput-object p1, v4, v5

    const-string v6, "create command %s"

    invoke-static {v2, v6, v4}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/bi;->e:Ljava/util/Map;

    invoke-interface {v4, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Class;

    if-nez v4, :cond_3d

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "no class found for cmd: "

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    :goto_35
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_b

    :cond_3d
    :try_start_3d
    invoke-virtual {v4}, Ljava/lang/Class;->newInstance()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/huawei/openalliance/ad/ppskit/fa;
    :try_end_43
    .catchall {:try_start_3d .. :try_end_43} :catchall_45

    move-object v0, v4

    goto :goto_5a

    :catchall_45
    move-exception v4

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v4

    const/4 v6, 0x2

    new-array v6, v6, [Ljava/lang/Object;

    aput-object p1, v6, v5

    aput-object v4, v6, v3

    const-string v3, "get cmd %s: %s"

    invoke-static {v2, v3, v6}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :goto_5a
    if-nez v0, :cond_64

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "no instance created for cmd: "

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    goto :goto_35

    :cond_64
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/bi;->d:Ljava/util/Map;

    invoke-interface {v1, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_69
    return-object v0
.end method

.method public a(Ljava/lang/String;Ljava/lang/Class;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/Class<",
            "+",
            "Lcom/huawei/openalliance/ad/ppskit/fa;",
            ">;)V"
        }
    .end annotation

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    const-string v1, "ApiCommandManager"

    const-string v2, "registerCommand %s"

    invoke-static {v1, v2, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/bi;->e:Ljava/util/Map;

    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public b()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/bi;->d:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    return-void
.end method
