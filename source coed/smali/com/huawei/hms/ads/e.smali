###### Class com.huawei.hms.ads.e (com.huawei.hms.ads.e)
.class public Lcom/huawei/hms/ads/e;
.super Ljava/lang/Object;


# static fields
.field private static final V:[B

.field private static Z:Lcom/huawei/hms/ads/e;


# instance fields
.field private B:Landroid/content/Context;

.field private C:Landroid/content/BroadcastReceiver;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/4 v0, 0x0

    new-array v0, v0, [B

    sput-object v0, Lcom/huawei/hms/ads/e;->V:[B

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    if-eqz p1, :cond_b

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/hms/ads/e;->B:Landroid/content/Context;

    :cond_b
    return-void
.end method

.method public static synthetic Code(Lcom/huawei/hms/ads/e;Landroid/content/BroadcastReceiver;)Landroid/content/BroadcastReceiver;
    .registers 2

    iput-object p1, p0, Lcom/huawei/hms/ads/e;->C:Landroid/content/BroadcastReceiver;

    return-object p1
.end method

.method public static synthetic Code(Lcom/huawei/hms/ads/e;)Landroid/content/Context;
    .registers 1

    iget-object p0, p0, Lcom/huawei/hms/ads/e;->B:Landroid/content/Context;

    return-object p0
.end method

.method public static Code(Landroid/content/Context;)Lcom/huawei/hms/ads/e;
    .registers 1

    invoke-static {p0}, Lcom/huawei/hms/ads/e;->V(Landroid/content/Context;)Lcom/huawei/hms/ads/e;

    move-result-object p0

    return-object p0
.end method

.method private I()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/hms/ads/e;->C:Landroid/content/BroadcastReceiver;

    if-eqz v0, :cond_c

    new-instance v0, Lcom/huawei/hms/ads/e$2;

    invoke-direct {v0, p0}, Lcom/huawei/hms/ads/e$2;-><init>(Lcom/huawei/hms/ads/e;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/bd;->Code(Ljava/lang/Runnable;)V

    :cond_c
    iget-object v0, p0, Lcom/huawei/hms/ads/e;->B:Landroid/content/Context;

    const-string v1, "interstitial_status_receive"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/msgnotify/b;->Code(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic I(Lcom/huawei/hms/ads/e;)V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/hms/ads/e;->I()V

    return-void
.end method

.method public static synthetic V(Lcom/huawei/hms/ads/e;)Landroid/content/BroadcastReceiver;
    .registers 1

    iget-object p0, p0, Lcom/huawei/hms/ads/e;->C:Landroid/content/BroadcastReceiver;

    return-object p0
.end method

.method public static synthetic V()Lcom/huawei/hms/ads/e;
    .registers 1

    sget-object v0, Lcom/huawei/hms/ads/e;->Z:Lcom/huawei/hms/ads/e;

    return-object v0
.end method

.method private static declared-synchronized V(Landroid/content/Context;)Lcom/huawei/hms/ads/e;
    .registers 4

    const-class v0, Lcom/huawei/hms/ads/e;

    monitor-enter v0

    :try_start_3
    sget-object v1, Lcom/huawei/hms/ads/e;->V:[B

    monitor-enter v1
    :try_end_6
    .catchall {:try_start_3 .. :try_end_6} :catchall_1b

    :try_start_6
    sget-object v2, Lcom/huawei/hms/ads/e;->Z:Lcom/huawei/hms/ads/e;

    if-nez v2, :cond_14

    new-instance v2, Lcom/huawei/hms/ads/e;

    invoke-direct {v2, p0}, Lcom/huawei/hms/ads/e;-><init>(Landroid/content/Context;)V

    sput-object v2, Lcom/huawei/hms/ads/e;->Z:Lcom/huawei/hms/ads/e;

    goto :goto_14

    :catchall_12
    move-exception p0

    goto :goto_19

    :cond_14
    :goto_14
    sget-object p0, Lcom/huawei/hms/ads/e;->Z:Lcom/huawei/hms/ads/e;

    monitor-exit v1
    :try_end_17
    .catchall {:try_start_6 .. :try_end_17} :catchall_12

    monitor-exit v0

    return-object p0

    :goto_19
    :try_start_19
    monitor-exit v1
    :try_end_1a
    .catchall {:try_start_19 .. :try_end_1a} :catchall_12

    :try_start_1a
    throw p0

    :catchall_1b
    move-exception p0

    monitor-exit v0
    :try_end_1d
    .catchall {:try_start_1a .. :try_end_1d} :catchall_1b

    throw p0
.end method


# virtual methods
.method public Code()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/e;->C:Landroid/content/BroadcastReceiver;

    if-eqz v0, :cond_7

    invoke-direct {p0}, Lcom/huawei/hms/ads/e;->I()V

    :cond_7
    new-instance v0, Lcom/huawei/hms/ads/e$1;

    invoke-direct {v0, p0}, Lcom/huawei/hms/ads/e$1;-><init>(Lcom/huawei/hms/ads/e;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/bd;->Code(Ljava/lang/Runnable;)V

    return-void
.end method

###### Class com.huawei.hms.ads.e.AnonymousClass1 (com.huawei.hms.ads.e$1)
.class Lcom/huawei/hms/ads/e$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/hms/ads/e;


# direct methods
.method public constructor <init>(Lcom/huawei/hms/ads/e;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/hms/ads/e$1;->Code:Lcom/huawei/hms/ads/e;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    new-instance v0, Landroid/content/IntentFilter;

    const-string v1, "com.huawei.hms.pps.action.PPS_INTERSTITIAL_STATUS_CHANGED"

    invoke-direct {v0, v1}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/huawei/hms/ads/e$1;->Code:Lcom/huawei/hms/ads/e;

    new-instance v2, Lcom/huawei/hms/ads/e$a;

    const/4 v3, 0x0

    invoke-direct {v2, v3}, Lcom/huawei/hms/ads/e$a;-><init>(Lcom/huawei/hms/ads/e$1;)V

    invoke-static {v1, v2}, Lcom/huawei/hms/ads/e;->Code(Lcom/huawei/hms/ads/e;Landroid/content/BroadcastReceiver;)Landroid/content/BroadcastReceiver;

    iget-object v1, p0, Lcom/huawei/hms/ads/e$1;->Code:Lcom/huawei/hms/ads/e;

    invoke-static {v1}, Lcom/huawei/hms/ads/e;->Code(Lcom/huawei/hms/ads/e;)Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/huawei/openalliance/ad/utils/w;->B(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_30

    iget-object v1, p0, Lcom/huawei/hms/ads/e$1;->Code:Lcom/huawei/hms/ads/e;

    invoke-static {v1}, Lcom/huawei/hms/ads/e;->Code(Lcom/huawei/hms/ads/e;)Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Lcom/huawei/hms/ads/e$1;->Code:Lcom/huawei/hms/ads/e;

    invoke-static {v2}, Lcom/huawei/hms/ads/e;->V(Lcom/huawei/hms/ads/e;)Landroid/content/BroadcastReceiver;

    move-result-object v2

    const-string v4, "com.huawei.permission.app.DOWNLOAD"

    invoke-virtual {v1, v2, v0, v4, v3}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;)Landroid/content/Intent;

    goto :goto_40

    :cond_30
    iget-object v0, p0, Lcom/huawei/hms/ads/e$1;->Code:Lcom/huawei/hms/ads/e;

    invoke-static {v0}, Lcom/huawei/hms/ads/e;->Code(Lcom/huawei/hms/ads/e;)Landroid/content/Context;

    move-result-object v0

    new-instance v1, Lcom/huawei/hms/ads/e$1$1;

    invoke-direct {v1, p0}, Lcom/huawei/hms/ads/e$1$1;-><init>(Lcom/huawei/hms/ads/e$1;)V

    const-string v2, "interstitial_status_receive"

    invoke-static {v0, v2, v1}, Lcom/huawei/openalliance/ad/msgnotify/b;->Code(Landroid/content/Context;Ljava/lang/String;Lcom/huawei/openalliance/ad/msgnotify/NotifyCallback;)V

    :goto_40
    const-string v0, "InterstitialAdStatusHandler"

    const-string v1, "registerPpsReceiver"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

###### Class com.huawei.hms.ads.e.AnonymousClass1.C01101 (com.huawei.hms.ads.e$1$1)
.class Lcom/huawei/hms/ads/e$1$1;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/msgnotify/NotifyCallback;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/hms/ads/e$1;


# direct methods
.method public constructor <init>(Lcom/huawei/hms/ads/e$1;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/hms/ads/e$1$1;->Code:Lcom/huawei/hms/ads/e$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onMessageNotify(Ljava/lang/String;Landroid/content/Intent;)V
    .registers 3

    new-instance p1, Lcom/huawei/hms/ads/e$1$1$1;

    invoke-direct {p1, p0, p2}, Lcom/huawei/hms/ads/e$1$1$1;-><init>(Lcom/huawei/hms/ads/e$1$1;Landroid/content/Intent;)V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/utils/bd;->Code(Ljava/lang/Runnable;)V

    return-void
.end method

###### Class com.huawei.hms.ads.e.AnonymousClass1.C01101.RunnableC01111 (com.huawei.hms.ads.e$1$1$1)
.class Lcom/huawei/hms/ads/e$1$1$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Landroid/content/Intent;

.field final synthetic V:Lcom/huawei/hms/ads/e$1$1;


# direct methods
.method public constructor <init>(Lcom/huawei/hms/ads/e$1$1;Landroid/content/Intent;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/hms/ads/e$1$1$1;->V:Lcom/huawei/hms/ads/e$1$1;

    iput-object p2, p0, Lcom/huawei/hms/ads/e$1$1$1;->Code:Landroid/content/Intent;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    iget-object v0, p0, Lcom/huawei/hms/ads/e$1$1$1;->V:Lcom/huawei/hms/ads/e$1$1;

    iget-object v0, v0, Lcom/huawei/hms/ads/e$1$1;->Code:Lcom/huawei/hms/ads/e$1;

    iget-object v0, v0, Lcom/huawei/hms/ads/e$1;->Code:Lcom/huawei/hms/ads/e;

    invoke-static {v0}, Lcom/huawei/hms/ads/e;->V(Lcom/huawei/hms/ads/e;)Landroid/content/BroadcastReceiver;

    move-result-object v0

    if-eqz v0, :cond_25

    iget-object v0, p0, Lcom/huawei/hms/ads/e$1$1$1;->V:Lcom/huawei/hms/ads/e$1$1;

    iget-object v0, v0, Lcom/huawei/hms/ads/e$1$1;->Code:Lcom/huawei/hms/ads/e$1;

    iget-object v0, v0, Lcom/huawei/hms/ads/e$1;->Code:Lcom/huawei/hms/ads/e;

    invoke-static {v0}, Lcom/huawei/hms/ads/e;->V(Lcom/huawei/hms/ads/e;)Landroid/content/BroadcastReceiver;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/hms/ads/e$1$1$1;->V:Lcom/huawei/hms/ads/e$1$1;

    iget-object v1, v1, Lcom/huawei/hms/ads/e$1$1;->Code:Lcom/huawei/hms/ads/e$1;

    iget-object v1, v1, Lcom/huawei/hms/ads/e$1;->Code:Lcom/huawei/hms/ads/e;

    invoke-static {v1}, Lcom/huawei/hms/ads/e;->Code(Lcom/huawei/hms/ads/e;)Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Lcom/huawei/hms/ads/e$1$1$1;->Code:Landroid/content/Intent;

    invoke-virtual {v0, v1, v2}, Landroid/content/BroadcastReceiver;->onReceive(Landroid/content/Context;Landroid/content/Intent;)V

    :cond_25
    return-void
.end method

###### Class com.huawei.hms.ads.e.AnonymousClass2 (com.huawei.hms.ads.e$2)
.class Lcom/huawei/hms/ads/e$2;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/hms/ads/e;


# direct methods
.method public constructor <init>(Lcom/huawei/hms/ads/e;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/hms/ads/e$2;->Code:Lcom/huawei/hms/ads/e;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    const-string v0, "InterstitialAdStatusHandler"

    const-string v1, "unregister error,"

    const/4 v2, 0x0

    :try_start_5
    const-string v3, "unregisterPpsReceiver"

    invoke-static {v0, v3}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v3, p0, Lcom/huawei/hms/ads/e$2;->Code:Lcom/huawei/hms/ads/e;

    invoke-static {v3}, Lcom/huawei/hms/ads/e;->Code(Lcom/huawei/hms/ads/e;)Landroid/content/Context;

    move-result-object v3

    iget-object v4, p0, Lcom/huawei/hms/ads/e$2;->Code:Lcom/huawei/hms/ads/e;

    invoke-static {v4}, Lcom/huawei/hms/ads/e;->V(Lcom/huawei/hms/ads/e;)Landroid/content/BroadcastReceiver;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
    :try_end_19
    .catchall {:try_start_5 .. :try_end_19} :catchall_1f

    :goto_19
    iget-object v0, p0, Lcom/huawei/hms/ads/e$2;->Code:Lcom/huawei/hms/ads/e;

    invoke-static {v0, v2}, Lcom/huawei/hms/ads/e;->Code(Lcom/huawei/hms/ads/e;Landroid/content/BroadcastReceiver;)Landroid/content/BroadcastReceiver;

    return-void

    :catchall_1f
    move-exception v3

    :try_start_20
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_2f
    .catchall {:try_start_20 .. :try_end_2f} :catchall_30

    goto :goto_19

    :catchall_30
    move-exception v0

    iget-object v1, p0, Lcom/huawei/hms/ads/e$2;->Code:Lcom/huawei/hms/ads/e;

    invoke-static {v1, v2}, Lcom/huawei/hms/ads/e;->Code(Lcom/huawei/hms/ads/e;Landroid/content/BroadcastReceiver;)Landroid/content/BroadcastReceiver;

    throw v0
.end method

###### Class com.huawei.hms.ads.e.a (com.huawei.hms.ads.e$a)
.class Lcom/huawei/hms/ads/e$a;
.super Landroid/content/BroadcastReceiver;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# direct methods
.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lcom/huawei/hms/ads/e$1;)V
    .registers 2

    invoke-direct {p0}, Lcom/huawei/hms/ads/e$a;-><init>()V

    return-void
.end method

.method private Code(ILcom/huawei/hms/ads/reward/RewardAdListener;)Z
    .registers 5

    const/4 v0, 0x0

    if-nez p2, :cond_4

    return v0

    :cond_4
    const/16 v1, 0x8

    if-ne p1, v1, :cond_c

    invoke-interface {p2}, Lcom/huawei/hms/ads/reward/RewardAdListener;->onRewardAdLeftApp()V

    return v0

    :cond_c
    const/16 v1, 0x9

    if-ne p1, v1, :cond_15

    invoke-interface {p2}, Lcom/huawei/hms/ads/reward/RewardAdListener;->onRewardAdStarted()V

    const/4 p1, 0x1

    return p1

    :cond_15
    return v0
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 12

    const-string v0, "handler interstitial status changed error,"

    const-string v1, "status:"

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "onReceive:"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "InterstitialAdStatusHandler"

    invoke-static {v3, v2}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    const-string v2, "com.huawei.hms.pps.action.PPS_INTERSTITIAL_STATUS_CHANGED"

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_c6

    :try_start_27
    invoke-static {}, Lcom/huawei/hms/ads/f;->Code()Lcom/huawei/hms/ads/inter/data/IInterstitialAd;

    move-result-object v2

    instance-of v4, v2, Lcom/huawei/hms/ads/inter/data/a;

    if-nez v4, :cond_3b

    const-string p1, "can not get interstitial ad."

    :goto_31
    invoke-static {v3, p1}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :catchall_35
    move-exception p1

    goto/16 :goto_b7

    :catch_38
    move-exception p1

    goto/16 :goto_b7

    :cond_3b
    check-cast v2, Lcom/huawei/hms/ads/inter/data/a;

    invoke-virtual {v2}, Lcom/huawei/hms/ads/inter/data/a;->I()Lcom/huawei/hms/ads/inter/listeners/IInterstitialAdStatusListener;

    move-result-object v4

    invoke-virtual {v2}, Lcom/huawei/hms/ads/inter/data/a;->Code()Lcom/huawei/hms/ads/reward/RewardAdListener;

    move-result-object v5

    const-string v6, "interstitial_ad_status"

    const/4 v7, -0x1

    invoke-virtual {p2, v6, v7}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v6

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v3, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0, v6, v5}, Lcom/huawei/hms/ads/e$a;->Code(ILcom/huawei/hms/ads/reward/RewardAdListener;)Z

    move-result v1

    if-eqz v1, :cond_62

    goto :goto_c6

    :cond_62
    if-nez v4, :cond_67

    const-string p1, "there is no status listener"

    goto :goto_31

    :cond_67
    const/4 v1, 0x1

    packed-switch v6, :pswitch_data_c8

    goto :goto_c6

    :pswitch_6c
    invoke-interface {v4}, Lcom/huawei/hms/ads/inter/listeners/IInterstitialAdStatusListener;->onLeftApp()V

    return-void

    :pswitch_70
    invoke-static {}, Lcom/huawei/hms/ads/e;->V()Lcom/huawei/hms/ads/e;

    move-result-object p1

    if-eqz p1, :cond_c6

    invoke-static {}, Lcom/huawei/hms/ads/e;->V()Lcom/huawei/hms/ads/e;

    move-result-object p1

    invoke-static {p1}, Lcom/huawei/hms/ads/e;->I(Lcom/huawei/hms/ads/e;)V

    return-void

    :pswitch_7e
    const-string p1, "interstitial_ad_error"

    invoke-virtual {p2, p1, v7}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    const-string v1, "interstitial_ad_extra"

    invoke-virtual {p2, v1, v7}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p2

    invoke-interface {v4, p1, p2}, Lcom/huawei/hms/ads/inter/listeners/IInterstitialAdStatusListener;->onAdError(II)V

    return-void

    :pswitch_8e
    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/inter/data/a;->C()Z

    move-result p2

    if-nez p2, :cond_c6

    nop

    invoke-virtual {v2, v1}, Lcom/huawei/openalliance/ad/inter/data/a;->Code(Z)V

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/inter/data/c;->m()Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    move-result-object p2

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/inter/data/c;->G()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/inter/data/c;->H()Ljava/lang/String;

    move-result-object v2

    const-string v4, ""

    invoke-static {p1, p2, v1, v2, v4}, Lcom/huawei/hms/ads/jh;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :pswitch_aa
    invoke-interface {v4}, Lcom/huawei/hms/ads/inter/listeners/IInterstitialAdStatusListener;->onAdClosed()V

    return-void

    :pswitch_ae
    nop

    return-void

    :pswitch_b0
    nop

    return-void

    :pswitch_b2
    nop

    invoke-virtual {v2, v1}, Lcom/huawei/openalliance/ad/inter/data/a;->V(Z)V
    :try_end_b6
    .catch Ljava/lang/Exception; {:try_start_27 .. :try_end_b6} :catch_38
    .catchall {:try_start_27 .. :try_end_b6} :catchall_35

    return-void

    :goto_b7
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v3, p1}, Lcom/huawei/hms/ads/ex;->Z(Ljava/lang/String;Ljava/lang/String;)V

    :cond_c6
    :goto_c6
    return-void

    nop

    :pswitch_data_c8
    .packed-switch 0x1
        :pswitch_b2
        :pswitch_b0
        :pswitch_ae
        :pswitch_aa
        :pswitch_8e
        :pswitch_7e
        :pswitch_70
        :pswitch_6c
    .end packed-switch
.end method
