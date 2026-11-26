###### Class com.huawei.hms.ads.jd (com.huawei.hms.ads.jd)
.class public Lcom/huawei/hms/ads/jd;
.super Ljava/lang/Object;


# static fields
.field public static Code:I = 0x0

.field private static final V:Ljava/lang/String; = "AdRequester"


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static synthetic Code(Landroid/content/Context;)J
    .registers 3

    invoke-static {p0}, Lcom/huawei/hms/ads/jd;->V(Landroid/content/Context;)J

    move-result-wide v0

    return-wide v0
.end method

.method private static Code(Ljava/lang/Boolean;)Ljava/lang/Boolean;
    .registers 2

    invoke-static {}, Lcom/huawei/openalliance/ad/utils/r;->V()Z

    move-result v0

    if-eqz p0, :cond_7

    return-object p0

    :cond_7
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static Code()V
    .registers 1

    const/4 v0, 0x0

    sput v0, Lcom/huawei/hms/ads/jd;->Code:I

    return-void
.end method

.method private static Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;)V
    .registers 3

    new-instance v0, Lcom/huawei/hms/ads/jd$1;

    invoke-direct {v0, p1, p0}, Lcom/huawei/hms/ads/jd$1;-><init>(Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;Landroid/content/Context;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/g;->Code(Ljava/lang/Runnable;)V

    return-void
.end method

.method public static Code(Landroid/content/Context;Ljava/lang/String;Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;Ljava/lang/String;Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Ljava/lang/Class;)V
    .registers 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Landroid/content/Context;",
            "Ljava/lang/String;",
            "Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;",
            "Ljava/lang/String;",
            "Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback<",
            "TT;>;",
            "Ljava/lang/Class<",
            "TT;>;)V"
        }
    .end annotation

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    new-instance v2, Lcom/huawei/hms/ads/jd$a;

    invoke-direct {v2, v0, p4}, Lcom/huawei/hms/ads/jd$a;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;)V

    :try_start_e
    invoke-static {v0}, Lcom/huawei/hms/ads/ec;->Code(Landroid/content/Context;)Lcom/huawei/hms/ads/ec;

    move-result-object p4

    invoke-virtual {p4}, Lcom/huawei/hms/ads/ec;->r()Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p2, p4}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->Code(Ljava/lang/String;)V

    invoke-static {v0}, Lcom/huawei/hms/ads/ec;->Code(Landroid/content/Context;)Lcom/huawei/hms/ads/ec;

    move-result-object p4

    invoke-virtual {p4}, Lcom/huawei/hms/ads/ec;->g()Z

    move-result p4

    invoke-virtual {p2, p4}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->V(Z)V

    invoke-static {p0}, Lcom/huawei/openalliance/ad/inter/HiAd;->Code(Landroid/content/Context;)Lcom/huawei/openalliance/ad/inter/HiAd;

    move-result-object p4

    invoke-virtual {p4}, Lcom/huawei/openalliance/ad/inter/HiAd;->I()Ljava/lang/Integer;

    move-result-object p4

    invoke-virtual {p2, p4}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->D(Ljava/lang/Integer;)V

    invoke-static {p0}, Lcom/huawei/openalliance/ad/utils/d;->d(Landroid/content/Context;)Ljava/lang/Integer;

    move-result-object p4

    invoke-virtual {p2, p4}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->a(Ljava/lang/Integer;)V

    invoke-static {}, Lcom/huawei/hms/ads/g;->Code()Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p2, p4}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->Z(Ljava/lang/String;)V

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->B()Lcom/huawei/hms/ads/RequestOptions;

    move-result-object p4

    if-nez p4, :cond_4b

    new-instance p4, Lcom/huawei/hms/ads/RequestOptions;

    invoke-direct {p4}, Lcom/huawei/hms/ads/RequestOptions;-><init>()V

    invoke-virtual {p2, p4}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->Code(Lcom/huawei/hms/ads/RequestOptions;)V

    :cond_4b
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v3

    invoke-virtual {p4}, Lcom/huawei/hms/ads/RequestOptions;->getConsent()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4
    :try_end_5b
    .catch Lorg/json/JSONException; {:try_start_e .. :try_end_5b} :catch_120

    const-string v5, ""

    if-eqz v4, :cond_68

    :try_start_5f
    const-string v4, "IABTCF_TCString"

    invoke-interface {v3, v4, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p4, v4}, Lcom/huawei/hms/ads/RequestOptions;->Code(Ljava/lang/String;)V

    :cond_68
    const-string v4, "IABTCF_AddtlConsent"

    invoke-interface {v3, v4, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p4, v4}, Lcom/huawei/hms/ads/RequestOptions;->V(Ljava/lang/String;)V

    const-string v4, "IABTCF_HCString"

    invoke-interface {v3, v4, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p4, v3}, Lcom/huawei/hms/ads/RequestOptions;->I(Ljava/lang/String;)V

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->Z()Lcom/huawei/openalliance/ad/beans/metadata/Location;

    move-result-object v3

    const/4 v4, 0x0

    if-eqz v3, :cond_8a

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->Z()Lcom/huawei/openalliance/ad/beans/metadata/Location;

    move-result-object v3

    invoke-virtual {v3}, Lcom/huawei/openalliance/ad/beans/metadata/Location;->Code()Lcom/huawei/openalliance/ad/beans/metadata/Location;

    move-result-object v3

    goto :goto_8b

    :cond_8a
    move-object v3, v4

    :goto_8b
    invoke-static {v0, p4, v3}, Lcom/huawei/openalliance/ad/utils/af;->Code(Landroid/content/Context;Lcom/huawei/hms/ads/RequestOptions;Lcom/huawei/openalliance/ad/beans/metadata/Location;)Lcom/huawei/openalliance/ad/beans/metadata/Location;

    move-result-object v3

    invoke-virtual {p2, v3}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->Code(Lcom/huawei/openalliance/ad/beans/metadata/Location;)V

    invoke-virtual {v3}, Lcom/huawei/openalliance/ad/beans/metadata/Location;->S()Lcom/huawei/openalliance/ad/beans/inner/b;

    move-result-object v3

    invoke-virtual {v3}, Lcom/huawei/openalliance/ad/beans/inner/b;->Code()I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {p2, v5}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->C(Ljava/lang/Integer;)V

    invoke-virtual {v3}, Lcom/huawei/openalliance/ad/beans/inner/b;->V()I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {p2, v5}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->S(Ljava/lang/Integer;)V

    invoke-virtual {v3}, Lcom/huawei/openalliance/ad/beans/inner/b;->I()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {p2, v3}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->F(Ljava/lang/Integer;)V

    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Lcom/huawei/hms/ads/jd;->Code(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_c4

    invoke-virtual {p2, v4}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->Code(Lcom/huawei/hms/ads/App;)V

    :cond_c4
    invoke-static {p0}, Lcom/huawei/hms/ads/cl;->Code(Landroid/content/Context;)Lcom/huawei/hms/ads/cw;

    move-result-object v3

    invoke-interface {v3}, Lcom/huawei/hms/ads/cw;->V()Z

    move-result v3

    if-eqz v3, :cond_d5

    invoke-static {p0}, Lcom/huawei/openalliance/ad/utils/a;->Code(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p2, v3}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->I(Ljava/lang/String;)V

    :cond_d5
    invoke-static {p0}, Lcom/huawei/hms/ads/ec;->Code(Landroid/content/Context;)Lcom/huawei/hms/ads/ec;

    move-result-object v3

    invoke-virtual {v3}, Lcom/huawei/hms/ads/ec;->ae()Z

    move-result v3

    if-eqz v3, :cond_f2

    const-string v3, "reqSplashAd"

    invoke-static {p1, v3}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_f2

    invoke-static {p0}, Lcom/huawei/hms/ads/je;->Code(Landroid/content/Context;)Lcom/huawei/hms/ads/je;

    move-result-object p0

    invoke-virtual {p0}, Lcom/huawei/hms/ads/je;->Code()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p2, p0}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->B(Ljava/lang/String;)V

    :cond_f2
    invoke-virtual {p4}, Lcom/huawei/hms/ads/RequestOptions;->D()Ljava/lang/Boolean;

    move-result-object p0

    invoke-static {p0}, Lcom/huawei/hms/ads/jd;->Code(Ljava/lang/Boolean;)Ljava/lang/Boolean;

    move-result-object p0

    invoke-virtual {p4, p0}, Lcom/huawei/hms/ads/RequestOptions;->Code(Ljava/lang/Boolean;)V

    const-string p0, "adSlotParam"

    invoke-static {p2}, Lcom/huawei/openalliance/ad/utils/aa;->V(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p4

    invoke-virtual {v1, p0, p4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p0, "content"

    invoke-virtual {v1, p0, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p0, "sdk_kit_ipc_start_ts"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p3

    invoke-virtual {v1, p0, p3, p4}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ipc/g;->V(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ipc/g;

    move-result-object p0

    invoke-virtual {v1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p0, p1, p3, v2, p5}, Lcom/huawei/openalliance/ad/ipc/g;->Code(Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Ljava/lang/Class;)V
    :try_end_11f
    .catch Lorg/json/JSONException; {:try_start_5f .. :try_end_11f} :catch_120

    goto :goto_136

    :catch_120
    const-string p0, "AdRequester"

    const-string p3, "requestAd JSONException"

    invoke-static {p0, p3}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    new-instance p0, Lcom/huawei/openalliance/ad/ipc/CallResult;

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ipc/CallResult;-><init>()V

    const/4 p4, -0x1

    invoke-virtual {p0, p4}, Lcom/huawei/openalliance/ad/ipc/CallResult;->setCode(I)V

    invoke-virtual {p0, p3}, Lcom/huawei/openalliance/ad/ipc/CallResult;->setMsg(Ljava/lang/String;)V

    invoke-virtual {v2, p1, p0}, Lcom/huawei/hms/ads/jd$a;->onRemoteCallResult(Ljava/lang/String;Lcom/huawei/openalliance/ad/ipc/CallResult;)V

    :goto_136
    invoke-static {v0, p2}, Lcom/huawei/hms/ads/jd;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;)V

    return-void
.end method

.method private static Code(Landroid/content/Context;Ljava/lang/String;)Z
    .registers 2

    invoke-static {p0, p1}, Lcom/huawei/openalliance/ad/utils/f;->B(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Lcom/huawei/openalliance/ad/constant/cu;->Code(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method private static I()Ljava/util/List;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x0

    :try_start_1
    invoke-static {}, Lcom/huawei/hms/ads/g;->V()Lcom/huawei/hms/ads/uiengine/d;

    move-result-object v1

    if-eqz v1, :cond_26

    invoke-static {}, Lcom/huawei/hms/ads/g;->V()Lcom/huawei/hms/ads/uiengine/d;

    move-result-object v1

    invoke-interface {v1, v0}, Lcom/huawei/hms/ads/uiengine/d;->Code(Landroid/os/Bundle;)Ljava/util/List;

    move-result-object v0
    :try_end_f
    .catchall {:try_start_1 .. :try_end_f} :catchall_10

    return-object v0

    :catchall_10
    move-exception v1

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v1, v2, v3

    const-string v1, "AdRequester"

    const-string v3, "get blackTptIdList err: %s"

    invoke-static {v1, v3, v2}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_26
    return-object v0
.end method

.method private static I(Landroid/content/Context;)Z
    .registers 1

    invoke-static {p0}, Lcom/huawei/hms/ads/ec;->Code(Landroid/content/Context;)Lcom/huawei/hms/ads/ec;

    move-result-object p0

    invoke-virtual {p0}, Lcom/huawei/hms/ads/ec;->u()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_10

    const/4 p0, 0x1

    return p0

    :cond_10
    const/4 p0, 0x0

    return p0
.end method

.method private static V(Landroid/content/Context;)J
    .registers 6

    invoke-static {p0}, Lcom/huawei/hms/ads/ec;->Code(Landroid/content/Context;)Lcom/huawei/hms/ads/ec;

    move-result-object v0

    invoke-static {p0}, Lcom/huawei/hms/ads/jd;->Z(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_17

    sget v1, Lcom/huawei/hms/ads/jd;->Code:I

    const/16 v2, 0xa

    if-gt v1, v2, :cond_17

    add-int/lit8 v1, v1, 0x1

    sput v1, Lcom/huawei/hms/ads/jd;->Code:I

    const-wide/16 v0, 0x0

    return-wide v0

    :cond_17
    invoke-virtual {v0}, Lcom/huawei/hms/ads/ec;->i()I

    move-result v1

    int-to-long v1, v1

    invoke-static {p0}, Lcom/huawei/hms/ads/jd;->I(Landroid/content/Context;)Z

    move-result p0

    if-eqz p0, :cond_27

    invoke-virtual {v0}, Lcom/huawei/hms/ads/ec;->v()I

    move-result p0

    int-to-long v1, p0

    :cond_27
    const-wide/32 v3, 0xea60

    mul-long v1, v1, v3

    return-wide v1
.end method

.method public static synthetic V()Ljava/util/List;
    .registers 1

    invoke-static {}, Lcom/huawei/hms/ads/jd;->I()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method private static Z(Landroid/content/Context;)Z
    .registers 1

    invoke-static {p0}, Lcom/huawei/openalliance/ad/inter/HiAd;->Code(Landroid/content/Context;)Lcom/huawei/openalliance/ad/inter/HiAd;

    move-result-object p0

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/inter/HiAd;->Z()Z

    move-result p0

    if-eqz p0, :cond_c

    const/4 p0, 0x1

    return p0

    :cond_c
    const/4 p0, 0x0

    return p0
.end method

###### Class com.huawei.hms.ads.jd.AnonymousClass1 (com.huawei.hms.ads.jd$1)
.class final Lcom/huawei/hms/ads/jd$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;

.field final synthetic V:Landroid/content/Context;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;Landroid/content/Context;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/hms/ads/jd$1;->Code:Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;

    iput-object p2, p0, Lcom/huawei/hms/ads/jd$1;->V:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 8

    iget-object v0, p0, Lcom/huawei/hms/ads/jd$1;->Code:Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;

    if-eqz v0, :cond_ab

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->Code()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_ab

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    if-lez v1, :cond_ab

    iget-object v1, p0, Lcom/huawei/hms/ads/jd$1;->V:Landroid/content/Context;

    invoke-static {v1}, Lcom/huawei/hms/ads/ec;->Code(Landroid/content/Context;)Lcom/huawei/hms/ads/ec;

    move-result-object v1

    invoke-virtual {v1}, Lcom/huawei/hms/ads/ec;->j()J

    move-result-wide v1

    iget-object v3, p0, Lcom/huawei/hms/ads/jd$1;->V:Landroid/content/Context;

    invoke-static {v3}, Lcom/huawei/hms/ads/jd;->Code(Landroid/content/Context;)J

    move-result-wide v3

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    sub-long/2addr v5, v1

    cmp-long v1, v5, v3

    if-lez v1, :cond_ab

    const/4 v1, 0x0

    :try_start_2a
    invoke-static {}, Lcom/huawei/openalliance/ad/utils/w;->I()Z

    move-result v2

    if-nez v2, :cond_42

    iget-object v2, p0, Lcom/huawei/hms/ads/jd$1;->V:Landroid/content/Context;

    invoke-static {v2}, Lcom/huawei/openalliance/ad/utils/w;->F(Landroid/content/Context;)Z

    move-result v2

    if-eqz v2, :cond_39

    goto :goto_42

    :cond_39
    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    goto :goto_84

    :catchall_40
    move-exception v0

    goto :goto_97

    :cond_42
    :goto_42
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    const-string v3, "slotid"

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v2, v3, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v0, "sdk_type"

    iget-object v3, p0, Lcom/huawei/hms/ads/jd$1;->V:Landroid/content/Context;

    invoke-static {v3}, Lcom/huawei/openalliance/ad/utils/d;->d(Landroid/content/Context;)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v0, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v0, "uiEngineVer"

    invoke-static {}, Lcom/huawei/hms/ads/g;->Code()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v0, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v0, "sha256"

    iget-object v3, p0, Lcom/huawei/hms/ads/jd$1;->V:Landroid/content/Context;

    invoke-static {v3}, Lcom/huawei/hms/ads/ec;->Code(Landroid/content/Context;)Lcom/huawei/hms/ads/ec;

    move-result-object v3

    invoke-virtual {v3}, Lcom/huawei/hms/ads/ec;->al()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v0, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v0, "blackIdList"

    invoke-static {}, Lcom/huawei/hms/ads/jd;->V()Ljava/util/List;

    move-result-object v3

    invoke-static {v3}, Lcom/huawei/openalliance/ad/utils/aa;->V(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v0, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-virtual {v2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_84
    iget-object v2, p0, Lcom/huawei/hms/ads/jd$1;->V:Landroid/content/Context;

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ipc/g;->V(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ipc/g;

    move-result-object v2

    const-string v3, "reqConfig"

    new-instance v4, Lcom/huawei/hms/ads/jd$1$1;

    invoke-direct {v4, p0}, Lcom/huawei/hms/ads/jd$1$1;-><init>(Lcom/huawei/hms/ads/jd$1;)V

    const-class v5, Lcom/huawei/openalliance/ad/beans/server/AppConfigRsp;

    invoke-virtual {v2, v3, v0, v4, v5}, Lcom/huawei/openalliance/ad/ipc/g;->Code(Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Ljava/lang/Class;)V
    :try_end_96
    .catchall {:try_start_2a .. :try_end_96} :catchall_40

    return-void

    :goto_97
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    aput-object v0, v2, v1

    const-string v0, "AdRequester"

    const-string v1, "requestConfig err: %s"

    invoke-static {v0, v1, v2}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_ab
    return-void
.end method

###### Class com.huawei.hms.ads.jd.AnonymousClass1.C01251 (com.huawei.hms.ads.jd$1$1)
.class Lcom/huawei/hms/ads/jd$1$1;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback<",
        "Lcom/huawei/openalliance/ad/beans/server/AppConfigRsp;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/hms/ads/jd$1;


# direct methods
.method public constructor <init>(Lcom/huawei/hms/ads/jd$1;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/hms/ads/jd$1$1;->Code:Lcom/huawei/hms/ads/jd$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onRemoteCallResult(Ljava/lang/String;Lcom/huawei/openalliance/ad/ipc/CallResult;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lcom/huawei/openalliance/ad/ipc/CallResult<",
            "Lcom/huawei/openalliance/ad/beans/server/AppConfigRsp;",
            ">;)V"
        }
    .end annotation

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ipc/CallResult;->getData()Ljava/lang/Object;

    move-result-object p1

    if-eqz p1, :cond_2f

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ipc/CallResult;->getData()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/huawei/openalliance/ad/beans/server/AppConfigRsp;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/beans/server/AppConfigRsp;->Code()I

    move-result p2

    const/16 v0, 0xce

    if-ne p2, v0, :cond_24

    iget-object p1, p0, Lcom/huawei/hms/ads/jd$1$1;->Code:Lcom/huawei/hms/ads/jd$1;

    iget-object p1, p1, Lcom/huawei/hms/ads/jd$1;->V:Landroid/content/Context;

    invoke-static {p1}, Lcom/huawei/hms/ads/ec;->Code(Landroid/content/Context;)Lcom/huawei/hms/ads/ec;

    move-result-object p1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Lcom/huawei/hms/ads/ec;->Code(J)V

    return-void

    :cond_24
    iget-object p2, p0, Lcom/huawei/hms/ads/jd$1$1;->Code:Lcom/huawei/hms/ads/jd$1;

    iget-object p2, p2, Lcom/huawei/hms/ads/jd$1;->V:Landroid/content/Context;

    invoke-static {p2}, Lcom/huawei/hms/ads/ec;->Code(Landroid/content/Context;)Lcom/huawei/hms/ads/ec;

    move-result-object p2

    invoke-virtual {p2, p1}, Lcom/huawei/hms/ads/ec;->Code(Lcom/huawei/openalliance/ad/beans/server/AppConfigRsp;)V

    :cond_2f
    return-void
.end method

###### Class com.huawei.hms.ads.jd.a (com.huawei.hms.ads.jd$a)
.class Lcom/huawei/hms/ads/jd$a;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;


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
        "Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback<",
        "TT;>;"
    }
.end annotation


# instance fields
.field private Code:Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback<",
            "TT;>;"
        }
    .end annotation
.end field

.field private V:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback<",
            "TT;>;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lcom/huawei/hms/ads/jd$a;->Code:Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/hms/ads/jd$a;->V:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public onRemoteCallResult(Ljava/lang/String;Lcom/huawei/openalliance/ad/ipc/CallResult;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lcom/huawei/openalliance/ad/ipc/CallResult<",
            "TT;>;)V"
        }
    .end annotation

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ipc/CallResult;->getCode()I

    move-result v0

    const/16 v1, 0xc9

    if-ne v0, v1, :cond_2a

    :try_start_8
    new-instance p1, Lorg/json/JSONObject;

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ipc/CallResult;->getMsg()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p2, "adPreloadIntv"

    const/4 v0, 0x0

    invoke-virtual {p1, p2, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p1

    iget-object p2, p0, Lcom/huawei/hms/ads/jd$a;->V:Landroid/content/Context;

    invoke-static {p2}, Lcom/huawei/hms/ads/ec;->Code(Landroid/content/Context;)Lcom/huawei/hms/ads/ec;

    move-result-object p2

    invoke-virtual {p2, p1}, Lcom/huawei/hms/ads/ec;->I(I)V
    :try_end_21
    .catch Lorg/json/JSONException; {:try_start_8 .. :try_end_21} :catch_22

    return-void

    :catch_22
    const-string p1, "AdRequester"

    const-string p2, "parse ad config JSONException"

    invoke-static {p1, p2}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_2a
    iget-object v0, p0, Lcom/huawei/hms/ads/jd$a;->Code:Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;

    if-eqz v0, :cond_31

    invoke-interface {v0, p1, p2}, Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;->onRemoteCallResult(Ljava/lang/String;Lcom/huawei/openalliance/ad/ipc/CallResult;)V

    :cond_31
    return-void
.end method
