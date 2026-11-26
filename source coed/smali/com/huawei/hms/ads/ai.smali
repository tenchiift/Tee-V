###### Class com.huawei.hms.ads.ai (com.huawei.hms.ads.ai)
.class public Lcom/huawei/hms/ads/ai;
.super Ljava/lang/Object;


# static fields
.field private static final Code:Ljava/lang/String; = "JsbCmdManager"

.field private static final I:[B

.field private static V:Lcom/huawei/hms/ads/ai;


# instance fields
.field private final B:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final C:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Class<",
            "+",
            "Lcom/huawei/hms/ads/ad;",
            ">;>;"
        }
    .end annotation
.end field

.field private final Z:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/huawei/hms/ads/ad;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/4 v0, 0x0

    new-array v0, v0, [B

    sput-object v0, Lcom/huawei/hms/ads/ai;->I:[B

    return-void
.end method

.method private constructor <init>()V
    .registers 9

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/huawei/hms/ads/ai;->Z:Ljava/util/Map;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/huawei/hms/ads/ai;->B:Ljava/util/List;

    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    iput-object v1, p0, Lcom/huawei/hms/ads/ai;->C:Ljava/util/Map;

    const-string v2, "com.huawei.openalliance.ad.jsb.JsbNativeProxy"

    invoke-static {v2}, Lcom/huawei/openalliance/ad/utils/aq;->Code(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    const-string v4, "pps.native.request"

    invoke-interface {v1, v4, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static {v2}, Lcom/huawei/openalliance/ad/utils/aq;->Code(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    const-string v3, "pps.click.complianceele"

    invoke-interface {v1, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v2, "com.huawei.openalliance.ad.jsb.JsbRewardProxy"

    invoke-static {v2}, Lcom/huawei/openalliance/ad/utils/aq;->Code(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v4

    const-string v5, "pps.reward.request"

    invoke-interface {v1, v5, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v4, "com.huawei.openalliance.ad.jsb.JsbInterstitialProxy"

    invoke-static {v4}, Lcom/huawei/openalliance/ad/utils/aq;->Code(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v5

    const-string v6, "pps.interstitial.request"

    invoke-interface {v1, v6, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v5, "com.huawei.openalliance.ad.jsb.JsbPlacementProxy"

    invoke-static {v5}, Lcom/huawei/openalliance/ad/utils/aq;->Code(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v5

    const-string v6, "pps.placement.request"

    invoke-interface {v1, v6, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-class v5, Lcom/huawei/hms/ads/ae;

    const-string v6, "pps.action.click"

    invoke-interface {v1, v6, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v5, "pps.download.progress"

    const-class v7, Lcom/huawei/hms/ads/bb;

    invoke-interface {v1, v5, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v5, "pps.download.status"

    const-class v7, Lcom/huawei/hms/ads/bc;

    invoke-interface {v1, v5, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v5, "pps.download.start"

    const-class v7, Lcom/huawei/hms/ads/bg;

    invoke-interface {v1, v5, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v5, "pps.download.reserveapp"

    const-class v7, Lcom/huawei/hms/ads/be;

    invoke-interface {v1, v5, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v5, "pps.download.resume"

    const-class v7, Lcom/huawei/hms/ads/bf;

    invoke-interface {v1, v5, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v5, "pps.download.pause"

    const-class v7, Lcom/huawei/hms/ads/ba;

    invoke-interface {v1, v5, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v5, "pps.download.cancel"

    const-class v7, Lcom/huawei/hms/ads/at;

    invoke-interface {v1, v5, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v5, "pps.listener.appstatus"

    const-class v7, Lcom/huawei/hms/ads/az;

    invoke-interface {v1, v5, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v5, "pps.listener.appprogress"

    const-class v7, Lcom/huawei/hms/ads/ay;

    invoke-interface {v1, v5, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v5, "pps.listener.appopen"

    const-class v7, Lcom/huawei/hms/ads/av;

    invoke-interface {v1, v5, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v5, "pps.listener.downloadcancel"

    const-class v7, Lcom/huawei/hms/ads/aw;

    invoke-interface {v1, v5, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static {v2}, Lcom/huawei/openalliance/ad/utils/aq;->Code(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    const-string v5, "pps.activity.reward"

    invoke-interface {v1, v5, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static {v4}, Lcom/huawei/openalliance/ad/utils/aq;->Code(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    const-string v4, "pps.activity.interstitial"

    invoke-interface {v1, v4, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v2, "pps.event.showstart"

    const-class v7, Lcom/huawei/hms/ads/bq;

    invoke-interface {v1, v2, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v2, "pps.event.show"

    const-class v7, Lcom/huawei/hms/ads/bp;

    invoke-interface {v1, v2, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v2, "pps.event.close"

    const-class v7, Lcom/huawei/hms/ads/bk;

    invoke-interface {v1, v2, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v2, "pps.event.click"

    const-class v7, Lcom/huawei/hms/ads/bj;

    invoke-interface {v1, v2, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v2, "pps.event.playstart"

    const-class v7, Lcom/huawei/hms/ads/bo;

    invoke-interface {v1, v2, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v2, "pps.event.playpause"

    const-class v7, Lcom/huawei/hms/ads/bm;

    invoke-interface {v1, v2, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v2, "pps.event.playresume"

    const-class v7, Lcom/huawei/hms/ads/bn;

    invoke-interface {v1, v2, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v2, "pps.event.playend"

    const-class v7, Lcom/huawei/hms/ads/bl;

    invoke-interface {v1, v2, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v2, "pps.settings"

    const-class v7, Lcom/huawei/hms/ads/an;

    invoke-interface {v1, v2, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v2, "pps.process.whythisad"

    const-class v7, Lcom/huawei/hms/ads/am;

    invoke-interface {v1, v2, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v2, "pps.listener.appstatus.register"

    const-class v7, Lcom/huawei/hms/ads/bd;

    invoke-interface {v1, v2, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v2, "pps.listener.appstatus.unregister"

    const-class v7, Lcom/huawei/hms/ads/bh;

    invoke-interface {v1, v2, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v2, "pps.listener.appreservestatus"

    const-class v7, Lcom/huawei/hms/ads/au;

    invoke-interface {v1, v2, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v2, "com.huawei.hms.ads.consent.inter.Consent"

    invoke-static {v2}, Lcom/huawei/openalliance/ad/utils/aq;->Code(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    if-eqz v2, :cond_12b

    const-string v2, "pps.consent.query"

    const-class v7, Lcom/huawei/hms/ads/ap;

    invoke-interface {v1, v2, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v2, "pps.set.consentstatus"

    const-class v7, Lcom/huawei/hms/ads/ar;

    invoke-interface {v1, v2, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v2, "pps.set.consentpromise"

    const-class v7, Lcom/huawei/hms/ads/aq;

    invoke-interface {v1, v2, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_12b
    const-string v2, "pps.advertiserinfo.show"

    const-class v7, Lcom/huawei/hms/ads/ao;

    invoke-interface {v1, v2, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v2, "pps.feedback.click"

    const-class v7, Lcom/huawei/hms/ads/ak;

    invoke-interface {v1, v2, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v2, "pps.feedback.toggle"

    const-class v7, Lcom/huawei/hms/ads/al;

    invoke-interface {v1, v2, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-interface {v0, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public static Code()Lcom/huawei/hms/ads/ai;
    .registers 2

    sget-object v0, Lcom/huawei/hms/ads/ai;->I:[B

    monitor-enter v0

    :try_start_3
    sget-object v1, Lcom/huawei/hms/ads/ai;->V:Lcom/huawei/hms/ads/ai;

    if-nez v1, :cond_11

    new-instance v1, Lcom/huawei/hms/ads/ai;

    invoke-direct {v1}, Lcom/huawei/hms/ads/ai;-><init>()V

    sput-object v1, Lcom/huawei/hms/ads/ai;->V:Lcom/huawei/hms/ads/ai;

    goto :goto_11

    :catchall_f
    move-exception v1

    goto :goto_15

    :cond_11
    :goto_11
    sget-object v1, Lcom/huawei/hms/ads/ai;->V:Lcom/huawei/hms/ads/ai;

    monitor-exit v0

    return-object v1

    :goto_15
    monitor-exit v0
    :try_end_16
    .catchall {:try_start_3 .. :try_end_16} :catchall_f

    throw v1
.end method

.method public static synthetic Code(Landroid/content/Context;Lcom/huawei/hms/ads/ad;Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;)V
    .registers 5

    invoke-static {p0, p1, p2, p3, p4}, Lcom/huawei/hms/ads/ai;->V(Landroid/content/Context;Lcom/huawei/hms/ads/ad;Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;)V

    return-void
.end method

.method public static V(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p0, "_method"

    invoke-virtual {v0, p0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static V(Landroid/content/Context;Lcom/huawei/hms/ads/ad;Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;)V
    .registers 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lcom/huawei/hms/ads/ad;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    const/4 v0, 0x1

    const/4 v1, -0x1

    const-string v2, "JsbCmdManager"

    if-eqz p1, :cond_6a

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "call method: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {}, Lcom/huawei/hms/ads/ex;->Code()Z

    move-result v3

    const/4 v4, 0x0

    if-eqz v3, :cond_2b

    invoke-static {p3}, Lcom/huawei/openalliance/ad/utils/bf;->Code(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-array v5, v0, [Ljava/lang/Object;

    aput-object v3, v5, v4

    const-string v3, "param: %s"

    invoke-static {v2, v3, v5}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_2b
    :try_start_2b
    nop
    :try_end_2c
    .catchall {:try_start_2b .. :try_end_2c} :catchall_2d

    return-void

    :catchall_2d
    move-exception p0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    const/4 p3, 0x2

    new-array p3, p3, [Ljava/lang/Object;

    aput-object p2, p3, v4

    aput-object p1, p3, v0

    const-string p1, "call method %s, ex: %s"

    invoke-static {v2, p1, p3}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p3, ":"

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p4, p2, v1, p1, v0}, Lcom/huawei/hms/ads/ag;->Code(Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Ljava/lang/String;ILjava/lang/Object;Z)V

    const/4 p1, 0x3

    invoke-static {p1, p0}, Lcom/huawei/hms/ads/ex;->Code(ILjava/lang/Throwable;)V

    return-void

    :cond_6a
    const-string p0, "api for "

    const-string p1, " is not found"

    invoke-static {p0, p2, p1}, La0/a;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "call "

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {p4, p2, v1, p0, v0}, Lcom/huawei/hms/ads/ag;->Code(Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Ljava/lang/String;ILjava/lang/Object;Z)V

    return-void
.end method


# virtual methods
.method public Code(Ljava/lang/String;)Lcom/huawei/hms/ads/ad;
    .registers 9

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    const-string v2, "JsbCmdManager"

    if-eqz v0, :cond_f

    const-string p1, "get cmd, method is empty"

    :goto_b
    invoke-static {v2, p1}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    return-object v1

    :cond_f
    iget-object v0, p0, Lcom/huawei/hms/ads/ai;->Z:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/huawei/hms/ads/ad;

    if-nez v0, :cond_73

    const/4 v3, 0x1

    new-array v4, v3, [Ljava/lang/Object;

    const/4 v5, 0x0

    aput-object p1, v4, v5

    const-string v6, "create command %s"

    invoke-static {v2, v6, v4}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v4, p0, Lcom/huawei/hms/ads/ai;->C:Ljava/util/Map;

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

    check-cast v4, Lcom/huawei/hms/ads/ad;
    :try_end_43
    .catch Ljava/lang/InstantiationException; {:try_start_3d .. :try_end_43} :catch_5b
    .catchall {:try_start_3d .. :try_end_43} :catchall_45

    move-object v0, v4

    goto :goto_64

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

    invoke-static {v2, v3, v6}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_64

    :catch_5b
    new-array v3, v3, [Ljava/lang/Object;

    aput-object p1, v3, v5

    const-string v4, "get cmd %s Instantiation Exception"

    invoke-static {v2, v4, v3}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :goto_64
    if-nez v0, :cond_6e

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "no instance created for cmd: "

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    goto :goto_35

    :cond_6e
    iget-object v1, p0, Lcom/huawei/hms/ads/ai;->Z:Ljava/util/Map;

    invoke-interface {v1, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_73
    return-object v0
.end method

.method public Code(Ljava/lang/String;Landroid/content/Context;)Z
    .registers 3

    instance-of p2, p2, Landroid/app/Activity;

    if-eqz p2, :cond_e

    iget-object p2, p0, Lcom/huawei/hms/ads/ai;->B:Ljava/util/List;

    invoke-interface {p2, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_e

    const/4 p1, 0x1

    return p1

    :cond_e
    const/4 p1, 0x0

    return p1
.end method

.method public V()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/ai;->Z:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    return-void
.end method

###### Class com.huawei.hms.ads.ai.a (com.huawei.hms.ads.ai$a)
.class public Lcom/huawei/hms/ads/ai$a;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Ljava/lang/Runnable;"
    }
.end annotation


# instance fields
.field private B:Lcom/huawei/hms/ads/ad;

.field private final Code:Landroid/content/Context;

.field private final I:Ljava/lang/String;

.field private final V:Ljava/lang/String;

.field private final Z:Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/huawei/hms/ads/ad;Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lcom/huawei/hms/ads/ad;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/huawei/hms/ads/ai$a;->Code:Landroid/content/Context;

    iput-object p3, p0, Lcom/huawei/hms/ads/ai$a;->V:Ljava/lang/String;

    iput-object p4, p0, Lcom/huawei/hms/ads/ai$a;->I:Ljava/lang/String;

    iput-object p5, p0, Lcom/huawei/hms/ads/ai$a;->Z:Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;

    iput-object p2, p0, Lcom/huawei/hms/ads/ai$a;->B:Lcom/huawei/hms/ads/ad;

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    iget-object v0, p0, Lcom/huawei/hms/ads/ai$a;->Code:Landroid/content/Context;

    iget-object v1, p0, Lcom/huawei/hms/ads/ai$a;->B:Lcom/huawei/hms/ads/ad;

    iget-object v2, p0, Lcom/huawei/hms/ads/ai$a;->V:Ljava/lang/String;

    iget-object v3, p0, Lcom/huawei/hms/ads/ai$a;->I:Ljava/lang/String;

    iget-object v4, p0, Lcom/huawei/hms/ads/ai$a;->Z:Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;

    invoke-static {v0, v1, v2, v3, v4}, Lcom/huawei/hms/ads/ai;->Code(Landroid/content/Context;Lcom/huawei/hms/ads/ad;Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;)V

    return-void
.end method
