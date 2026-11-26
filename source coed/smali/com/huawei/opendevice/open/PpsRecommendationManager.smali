###### Class com.huawei.opendevice.open.PpsRecommendationManager (com.huawei.opendevice.open.PpsRecommendationManager)
.class public Lcom/huawei/opendevice/open/PpsRecommendationManager;
.super Ljava/lang/Object;


# static fields
.field public static c:Lcom/huawei/opendevice/open/PpsRecommendationManager;

.field public static final d:[B


# instance fields
.field public final a:Lcom/google/android/gms/internal/cast/h;

.field public final b:Ljava/lang/Object;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/4 v0, 0x0

    new-array v0, v0, [B

    sput-object v0, Lcom/huawei/opendevice/open/PpsRecommendationManager;->d:[B

    return-void
.end method

.method private constructor <init>()V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/huawei/opendevice/open/PpsRecommendationManager;->b:Ljava/lang/Object;

    new-instance v0, Lcom/google/android/gms/internal/cast/h;

    invoke-static {}, Lcom/huawei/hms/app/CoreApplication;->getCoreBaseContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    invoke-virtual {v1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->f(Landroid/content/Context;)Landroid/content/Context;

    move-result-object v1

    iput-object v1, v0, Lcom/google/android/gms/internal/cast/h;->a:Ljava/lang/Object;

    iput-object v0, p0, Lcom/huawei/opendevice/open/PpsRecommendationManager;->a:Lcom/google/android/gms/internal/cast/h;

    return-void
.end method

.method public static getInstance()Lcom/huawei/opendevice/open/PpsRecommendationManager;
    .registers 2
    .annotation build Lcom/huawei/openalliance/ad/ppskit/annotations/OuterVisible;
    .end annotation

    sget-object v0, Lcom/huawei/opendevice/open/PpsRecommendationManager;->d:[B

    monitor-enter v0

    :try_start_3
    sget-object v1, Lcom/huawei/opendevice/open/PpsRecommendationManager;->c:Lcom/huawei/opendevice/open/PpsRecommendationManager;

    if-nez v1, :cond_11

    new-instance v1, Lcom/huawei/opendevice/open/PpsRecommendationManager;

    invoke-direct {v1}, Lcom/huawei/opendevice/open/PpsRecommendationManager;-><init>()V

    sput-object v1, Lcom/huawei/opendevice/open/PpsRecommendationManager;->c:Lcom/huawei/opendevice/open/PpsRecommendationManager;

    goto :goto_11

    :catchall_f
    move-exception v1

    goto :goto_15

    :cond_11
    :goto_11
    sget-object v1, Lcom/huawei/opendevice/open/PpsRecommendationManager;->c:Lcom/huawei/opendevice/open/PpsRecommendationManager;

    monitor-exit v0

    return-object v1

    :goto_15
    monitor-exit v0
    :try_end_16
    .catchall {:try_start_3 .. :try_end_16} :catchall_f

    throw v1
.end method


# virtual methods
.method public getIntelligentRecommendationSwitch()Ljava/lang/String;
    .registers 7
    .annotation build Lcom/huawei/openalliance/ad/ppskit/annotations/OuterVisible;
    .end annotation

    iget-object v0, p0, Lcom/huawei/opendevice/open/PpsRecommendationManager;->b:Ljava/lang/Object;

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Lcom/huawei/opendevice/open/PpsRecommendationManager;->a:Lcom/google/android/gms/internal/cast/h;

    iget-object v1, v1, Lcom/google/android/gms/internal/cast/h;->a:Ljava/lang/Object;

    check-cast v1, Landroid/content/Context;

    const-string v2, "pps_recommendation"

    const/4 v3, 0x4

    invoke-virtual {v1, v2, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "ads_brain_switch"

    const-string v3, ""

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_1c

    :try_start_18
    monitor-exit v0

    return-object v1

    :catchall_1a
    move-exception v1

    goto :goto_36

    :catchall_1c
    move-exception v1

    const-string v2, "PpsRecommendationManager"

    const-string v3, "getIntelligentRecommendationSwitch ex: %s"

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/Object;

    const/4 v5, 0x0

    aput-object v1, v4, v5

    invoke-static {v2, v3, v4}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    const-string v1, ""

    monitor-exit v0

    return-object v1

    :goto_36
    monitor-exit v0
    :try_end_37
    .catchall {:try_start_18 .. :try_end_37} :catchall_1a

    throw v1
.end method
