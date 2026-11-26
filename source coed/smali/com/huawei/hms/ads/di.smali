###### Class com.huawei.hms.ads.di (com.huawei.hms.ads.di)
.class public Lcom/huawei/hms/ads/di;
.super Ljava/lang/Object;


# static fields
.field private static V:Lcom/huawei/hms/ads/di;

.field private static final Z:[B


# instance fields
.field private B:Landroid/content/BroadcastReceiver;

.field private I:Landroid/content/Context;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/4 v0, 0x0

    new-array v0, v0, [B

    sput-object v0, Lcom/huawei/hms/ads/di;->Z:[B

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/hms/ads/di;->I:Landroid/content/Context;

    return-void
.end method

.method public static synthetic Code(Lcom/huawei/hms/ads/di;Landroid/content/BroadcastReceiver;)Landroid/content/BroadcastReceiver;
    .registers 2

    iput-object p1, p0, Lcom/huawei/hms/ads/di;->B:Landroid/content/BroadcastReceiver;

    return-object p1
.end method

.method public static synthetic Code(Lcom/huawei/hms/ads/di;)Landroid/content/Context;
    .registers 1

    iget-object p0, p0, Lcom/huawei/hms/ads/di;->I:Landroid/content/Context;

    return-object p0
.end method

.method public static Code(Landroid/content/Context;)Lcom/huawei/hms/ads/di;
    .registers 1

    invoke-static {p0}, Lcom/huawei/hms/ads/di;->V(Landroid/content/Context;)Lcom/huawei/hms/ads/di;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic I()Lcom/huawei/hms/ads/di;
    .registers 1

    sget-object v0, Lcom/huawei/hms/ads/di;->V:Lcom/huawei/hms/ads/di;

    return-object v0
.end method

.method public static synthetic V(Lcom/huawei/hms/ads/di;)Landroid/content/BroadcastReceiver;
    .registers 1

    iget-object p0, p0, Lcom/huawei/hms/ads/di;->B:Landroid/content/BroadcastReceiver;

    return-object p0
.end method

.method private static V(Landroid/content/Context;)Lcom/huawei/hms/ads/di;
    .registers 3

    sget-object v0, Lcom/huawei/hms/ads/di;->Z:[B

    monitor-enter v0

    :try_start_3
    sget-object v1, Lcom/huawei/hms/ads/di;->V:Lcom/huawei/hms/ads/di;

    if-nez v1, :cond_11

    new-instance v1, Lcom/huawei/hms/ads/di;

    invoke-direct {v1, p0}, Lcom/huawei/hms/ads/di;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/huawei/hms/ads/di;->V:Lcom/huawei/hms/ads/di;

    goto :goto_11

    :catchall_f
    move-exception p0

    goto :goto_15

    :cond_11
    :goto_11
    sget-object p0, Lcom/huawei/hms/ads/di;->V:Lcom/huawei/hms/ads/di;

    monitor-exit v0

    return-object p0

    :goto_15
    monitor-exit v0
    :try_end_16
    .catchall {:try_start_3 .. :try_end_16} :catchall_f

    throw p0
.end method


# virtual methods
.method public Code()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/di;->B:Landroid/content/BroadcastReceiver;

    if-eqz v0, :cond_7

    invoke-virtual {p0}, Lcom/huawei/hms/ads/di;->V()V

    :cond_7
    new-instance v0, Lcom/huawei/hms/ads/di$1;

    invoke-direct {v0, p0}, Lcom/huawei/hms/ads/di$1;-><init>(Lcom/huawei/hms/ads/di;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/bd;->Code(Ljava/lang/Runnable;)V

    return-void
.end method

.method public V()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/hms/ads/di;->B:Landroid/content/BroadcastReceiver;

    if-eqz v0, :cond_c

    new-instance v0, Lcom/huawei/hms/ads/di$2;

    invoke-direct {v0, p0}, Lcom/huawei/hms/ads/di$2;-><init>(Lcom/huawei/hms/ads/di;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/bd;->Code(Ljava/lang/Runnable;)V

    :cond_c
    iget-object v0, p0, Lcom/huawei/hms/ads/di;->I:Landroid/content/Context;

    const-string v1, "reward_status_receive"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/msgnotify/b;->Code(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

###### Class com.huawei.hms.ads.di.AnonymousClass1 (com.huawei.hms.ads.di$1)
.class Lcom/huawei/hms/ads/di$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/hms/ads/di;


# direct methods
.method public constructor <init>(Lcom/huawei/hms/ads/di;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/hms/ads/di$1;->Code:Lcom/huawei/hms/ads/di;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    new-instance v0, Landroid/content/IntentFilter;

    const-string v1, "com.huawei.hms.pps.action.PPS_REWARD_STATUS_CHANGED"

    invoke-direct {v0, v1}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/huawei/hms/ads/di$1;->Code:Lcom/huawei/hms/ads/di;

    new-instance v2, Lcom/huawei/hms/ads/di$a;

    const/4 v3, 0x0

    invoke-direct {v2, v3}, Lcom/huawei/hms/ads/di$a;-><init>(Lcom/huawei/hms/ads/di$1;)V

    invoke-static {v1, v2}, Lcom/huawei/hms/ads/di;->Code(Lcom/huawei/hms/ads/di;Landroid/content/BroadcastReceiver;)Landroid/content/BroadcastReceiver;

    iget-object v1, p0, Lcom/huawei/hms/ads/di$1;->Code:Lcom/huawei/hms/ads/di;

    invoke-static {v1}, Lcom/huawei/hms/ads/di;->Code(Lcom/huawei/hms/ads/di;)Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/huawei/openalliance/ad/utils/w;->B(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_30

    iget-object v1, p0, Lcom/huawei/hms/ads/di$1;->Code:Lcom/huawei/hms/ads/di;

    invoke-static {v1}, Lcom/huawei/hms/ads/di;->Code(Lcom/huawei/hms/ads/di;)Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Lcom/huawei/hms/ads/di$1;->Code:Lcom/huawei/hms/ads/di;

    invoke-static {v2}, Lcom/huawei/hms/ads/di;->V(Lcom/huawei/hms/ads/di;)Landroid/content/BroadcastReceiver;

    move-result-object v2

    const-string v4, "com.huawei.permission.app.DOWNLOAD"

    invoke-virtual {v1, v2, v0, v4, v3}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;)Landroid/content/Intent;

    goto :goto_40

    :cond_30
    iget-object v0, p0, Lcom/huawei/hms/ads/di$1;->Code:Lcom/huawei/hms/ads/di;

    invoke-static {v0}, Lcom/huawei/hms/ads/di;->Code(Lcom/huawei/hms/ads/di;)Landroid/content/Context;

    move-result-object v0

    new-instance v1, Lcom/huawei/hms/ads/di$1$1;

    invoke-direct {v1, p0}, Lcom/huawei/hms/ads/di$1$1;-><init>(Lcom/huawei/hms/ads/di$1;)V

    const-string v2, "reward_status_receive"

    invoke-static {v0, v2, v1}, Lcom/huawei/openalliance/ad/msgnotify/b;->Code(Landroid/content/Context;Ljava/lang/String;Lcom/huawei/openalliance/ad/msgnotify/NotifyCallback;)V

    :goto_40
    const-string v0, "RewardAdStatusHandler"

    const-string v1, "registerPPSReceiver"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

###### Class com.huawei.hms.ads.di.AnonymousClass1.C01061 (com.huawei.hms.ads.di$1$1)
.class Lcom/huawei/hms/ads/di$1$1;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/msgnotify/NotifyCallback;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/hms/ads/di$1;


# direct methods
.method public constructor <init>(Lcom/huawei/hms/ads/di$1;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/hms/ads/di$1$1;->Code:Lcom/huawei/hms/ads/di$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onMessageNotify(Ljava/lang/String;Landroid/content/Intent;)V
    .registers 3

    new-instance p1, Lcom/huawei/hms/ads/di$1$1$1;

    invoke-direct {p1, p0, p2}, Lcom/huawei/hms/ads/di$1$1$1;-><init>(Lcom/huawei/hms/ads/di$1$1;Landroid/content/Intent;)V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/utils/bd;->Code(Ljava/lang/Runnable;)V

    return-void
.end method

###### Class com.huawei.hms.ads.di.AnonymousClass1.C01061.RunnableC01071 (com.huawei.hms.ads.di$1$1$1)
.class Lcom/huawei/hms/ads/di$1$1$1;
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

.field final synthetic V:Lcom/huawei/hms/ads/di$1$1;


# direct methods
.method public constructor <init>(Lcom/huawei/hms/ads/di$1$1;Landroid/content/Intent;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/hms/ads/di$1$1$1;->V:Lcom/huawei/hms/ads/di$1$1;

    iput-object p2, p0, Lcom/huawei/hms/ads/di$1$1$1;->Code:Landroid/content/Intent;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    iget-object v0, p0, Lcom/huawei/hms/ads/di$1$1$1;->V:Lcom/huawei/hms/ads/di$1$1;

    iget-object v0, v0, Lcom/huawei/hms/ads/di$1$1;->Code:Lcom/huawei/hms/ads/di$1;

    iget-object v0, v0, Lcom/huawei/hms/ads/di$1;->Code:Lcom/huawei/hms/ads/di;

    invoke-static {v0}, Lcom/huawei/hms/ads/di;->V(Lcom/huawei/hms/ads/di;)Landroid/content/BroadcastReceiver;

    move-result-object v0

    if-eqz v0, :cond_25

    iget-object v0, p0, Lcom/huawei/hms/ads/di$1$1$1;->V:Lcom/huawei/hms/ads/di$1$1;

    iget-object v0, v0, Lcom/huawei/hms/ads/di$1$1;->Code:Lcom/huawei/hms/ads/di$1;

    iget-object v0, v0, Lcom/huawei/hms/ads/di$1;->Code:Lcom/huawei/hms/ads/di;

    invoke-static {v0}, Lcom/huawei/hms/ads/di;->V(Lcom/huawei/hms/ads/di;)Landroid/content/BroadcastReceiver;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/hms/ads/di$1$1$1;->V:Lcom/huawei/hms/ads/di$1$1;

    iget-object v1, v1, Lcom/huawei/hms/ads/di$1$1;->Code:Lcom/huawei/hms/ads/di$1;

    iget-object v1, v1, Lcom/huawei/hms/ads/di$1;->Code:Lcom/huawei/hms/ads/di;

    invoke-static {v1}, Lcom/huawei/hms/ads/di;->Code(Lcom/huawei/hms/ads/di;)Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Lcom/huawei/hms/ads/di$1$1$1;->Code:Landroid/content/Intent;

    invoke-virtual {v0, v1, v2}, Landroid/content/BroadcastReceiver;->onReceive(Landroid/content/Context;Landroid/content/Intent;)V

    :cond_25
    return-void
.end method

###### Class com.huawei.hms.ads.di.AnonymousClass2 (com.huawei.hms.ads.di$2)
.class Lcom/huawei/hms/ads/di$2;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/hms/ads/di;


# direct methods
.method public constructor <init>(Lcom/huawei/hms/ads/di;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/hms/ads/di$2;->Code:Lcom/huawei/hms/ads/di;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    const-string v0, "RewardAdStatusHandler"

    const-string v1, "unregister error,"

    const/4 v2, 0x0

    :try_start_5
    const-string v3, "unregisterPPSReceiver"

    invoke-static {v0, v3}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v3, p0, Lcom/huawei/hms/ads/di$2;->Code:Lcom/huawei/hms/ads/di;

    invoke-static {v3}, Lcom/huawei/hms/ads/di;->Code(Lcom/huawei/hms/ads/di;)Landroid/content/Context;

    move-result-object v3

    iget-object v4, p0, Lcom/huawei/hms/ads/di$2;->Code:Lcom/huawei/hms/ads/di;

    invoke-static {v4}, Lcom/huawei/hms/ads/di;->V(Lcom/huawei/hms/ads/di;)Landroid/content/BroadcastReceiver;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
    :try_end_19
    .catchall {:try_start_5 .. :try_end_19} :catchall_1f

    :goto_19
    iget-object v0, p0, Lcom/huawei/hms/ads/di$2;->Code:Lcom/huawei/hms/ads/di;

    invoke-static {v0, v2}, Lcom/huawei/hms/ads/di;->Code(Lcom/huawei/hms/ads/di;Landroid/content/BroadcastReceiver;)Landroid/content/BroadcastReceiver;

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

    iget-object v1, p0, Lcom/huawei/hms/ads/di$2;->Code:Lcom/huawei/hms/ads/di;

    invoke-static {v1, v2}, Lcom/huawei/hms/ads/di;->Code(Lcom/huawei/hms/ads/di;Landroid/content/BroadcastReceiver;)Landroid/content/BroadcastReceiver;

    throw v0
.end method

###### Class com.huawei.hms.ads.di.a (com.huawei.hms.ads.di$a)
.class Lcom/huawei/hms/ads/di$a;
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

.method public synthetic constructor <init>(Lcom/huawei/hms/ads/di$1;)V
    .registers 2

    invoke-direct {p0}, Lcom/huawei/hms/ads/di$a;-><init>()V

    return-void
.end method

.method private Code(ILcom/huawei/openalliance/ad/inter/listeners/h;)Z
    .registers 6

    const/4 v0, 0x0

    if-nez p2, :cond_4

    return v0

    :cond_4
    const/16 v1, 0x8

    const/4 v2, 0x1

    if-ne v1, p1, :cond_d

    invoke-interface {p2}, Lcom/huawei/openalliance/ad/inter/listeners/h;->S()V

    return v2

    :cond_d
    const/16 v1, 0x9

    if-ne v1, p1, :cond_15

    invoke-interface {p2}, Lcom/huawei/openalliance/ad/inter/listeners/h;->C()V

    return v2

    :cond_15
    return v0
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 13

    const-string v0, "handler reward status changed error,"

    const-string v1, "status:"

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "onReceive:"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "RewardAdStatusHandler"

    invoke-static {v3, v2}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    const-string v2, "com.huawei.hms.pps.action.PPS_REWARD_STATUS_CHANGED"

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_d6

    :try_start_27
    invoke-static {}, Lcom/huawei/hms/ads/dg;->Code()Lcom/huawei/openalliance/ad/inter/data/i;

    move-result-object v2

    if-eqz v2, :cond_c4

    instance-of v4, v2, Lcom/huawei/openalliance/ad/inter/data/r;

    if-nez v4, :cond_33

    goto/16 :goto_c4

    :cond_33
    check-cast v2, Lcom/huawei/openalliance/ad/inter/data/r;

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/inter/data/r;->Y()Lcom/huawei/openalliance/ad/inter/listeners/g;

    move-result-object v4

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/inter/data/r;->I()Lcom/huawei/openalliance/ad/inter/listeners/h;

    move-result-object v5

    const-string v6, "reward_ad_status"

    const/4 v7, -0x1

    invoke-virtual {p2, v6, v7}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v6

    const-string v8, "show_id"

    invoke-virtual {p2, v8}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v3, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0, v6, v5}, Lcom/huawei/hms/ads/di$a;->Code(ILcom/huawei/openalliance/ad/inter/listeners/h;)Z

    move-result v1

    if-eqz v1, :cond_61

    goto/16 :goto_d6

    :cond_61
    if-nez v4, :cond_6d

    const-string p1, "there is no status listener"

    :goto_65
    invoke-static {v3, p1}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :catchall_69
    move-exception p1

    goto :goto_c7

    :catch_6b
    move-exception p1

    goto :goto_c7

    :cond_6d
    const/4 v1, 0x1

    packed-switch v6, :pswitch_data_d8

    goto :goto_d6

    :pswitch_72
    invoke-static {}, Lcom/huawei/hms/ads/di;->I()Lcom/huawei/hms/ads/di;

    move-result-object p1

    if-eqz p1, :cond_d6

    invoke-static {}, Lcom/huawei/hms/ads/di;->I()Lcom/huawei/hms/ads/di;

    move-result-object p1

    invoke-virtual {p1}, Lcom/huawei/hms/ads/di;->V()V

    return-void

    :pswitch_80
    const-string p1, "reward_ad_error"

    invoke-virtual {p2, p1, v7}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    const-string v1, "reward_ad_extra"

    invoke-virtual {p2, v1, v7}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p2

    invoke-interface {v4, p1, p2}, Lcom/huawei/openalliance/ad/inter/listeners/g;->Code(II)V

    return-void

    :pswitch_90
    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/inter/data/r;->C()Z

    move-result p2

    if-nez p2, :cond_d6

    invoke-interface {v4}, Lcom/huawei/openalliance/ad/inter/listeners/g;->B()V

    invoke-virtual {v2, v1}, Lcom/huawei/openalliance/ad/inter/data/r;->Code(Z)V

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/inter/data/c;->m()Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    move-result-object p2

    invoke-virtual {p2, v8}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->I(Ljava/lang/String;)V

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/inter/data/c;->G()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/inter/data/c;->H()Ljava/lang/String;

    move-result-object v2

    const-string v4, ""

    invoke-static {p1, p2, v1, v2, v4}, Lcom/huawei/hms/ads/jh;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :pswitch_b1
    invoke-interface {v4}, Lcom/huawei/openalliance/ad/inter/listeners/g;->Z()V

    return-void

    :pswitch_b5
    invoke-interface {v4}, Lcom/huawei/openalliance/ad/inter/listeners/g;->I()V

    return-void

    :pswitch_b9
    invoke-interface {v4}, Lcom/huawei/openalliance/ad/inter/listeners/g;->V()V

    return-void

    :pswitch_bd
    invoke-interface {v4}, Lcom/huawei/openalliance/ad/inter/listeners/g;->Code()V

    invoke-virtual {v2, v1}, Lcom/huawei/openalliance/ad/inter/data/r;->V(Z)V

    return-void

    :cond_c4
    :goto_c4
    const-string p1, "can not get reward"
    :try_end_c6
    .catch Ljava/lang/Exception; {:try_start_27 .. :try_end_c6} :catch_6b
    .catchall {:try_start_27 .. :try_end_c6} :catchall_69

    goto :goto_65

    :goto_c7
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v3, p1}, Lcom/huawei/hms/ads/ex;->Z(Ljava/lang/String;Ljava/lang/String;)V

    :cond_d6
    :goto_d6
    return-void

    nop

    :pswitch_data_d8
    .packed-switch 0x1
        :pswitch_bd
        :pswitch_b9
        :pswitch_b5
        :pswitch_b1
        :pswitch_90
        :pswitch_80
        :pswitch_72
    .end packed-switch
.end method
