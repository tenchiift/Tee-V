###### Class com.huawei.hms.ads.dj (com.huawei.hms.ads.dj)
.class public Lcom/huawei/hms/ads/dj;
.super Ljava/lang/Object;


# static fields
.field private static I:Lcom/huawei/hms/ads/dj;

.field private static final V:[B


# instance fields
.field private B:Landroid/content/BroadcastReceiver;

.field private Z:Landroid/content/Context;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/4 v0, 0x0

    new-array v0, v0, [B

    sput-object v0, Lcom/huawei/hms/ads/dj;->V:[B

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    if-eqz p1, :cond_b

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/hms/ads/dj;->Z:Landroid/content/Context;

    :cond_b
    return-void
.end method

.method public static synthetic Code(Lcom/huawei/hms/ads/dj;Landroid/content/BroadcastReceiver;)Landroid/content/BroadcastReceiver;
    .registers 2

    iput-object p1, p0, Lcom/huawei/hms/ads/dj;->B:Landroid/content/BroadcastReceiver;

    return-object p1
.end method

.method public static synthetic Code(Lcom/huawei/hms/ads/dj;)Landroid/content/Context;
    .registers 1

    iget-object p0, p0, Lcom/huawei/hms/ads/dj;->Z:Landroid/content/Context;

    return-object p0
.end method

.method public static Code(Landroid/content/Context;)Lcom/huawei/hms/ads/dj;
    .registers 1

    invoke-static {p0}, Lcom/huawei/hms/ads/dj;->V(Landroid/content/Context;)Lcom/huawei/hms/ads/dj;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic I()Lcom/huawei/hms/ads/dj;
    .registers 1

    sget-object v0, Lcom/huawei/hms/ads/dj;->I:Lcom/huawei/hms/ads/dj;

    return-object v0
.end method

.method public static synthetic V(Lcom/huawei/hms/ads/dj;)Landroid/content/BroadcastReceiver;
    .registers 1

    iget-object p0, p0, Lcom/huawei/hms/ads/dj;->B:Landroid/content/BroadcastReceiver;

    return-object p0
.end method

.method private static declared-synchronized V(Landroid/content/Context;)Lcom/huawei/hms/ads/dj;
    .registers 4

    const-class v0, Lcom/huawei/hms/ads/dj;

    monitor-enter v0

    :try_start_3
    sget-object v1, Lcom/huawei/hms/ads/dj;->V:[B

    monitor-enter v1
    :try_end_6
    .catchall {:try_start_3 .. :try_end_6} :catchall_1b

    :try_start_6
    sget-object v2, Lcom/huawei/hms/ads/dj;->I:Lcom/huawei/hms/ads/dj;

    if-nez v2, :cond_14

    new-instance v2, Lcom/huawei/hms/ads/dj;

    invoke-direct {v2, p0}, Lcom/huawei/hms/ads/dj;-><init>(Landroid/content/Context;)V

    sput-object v2, Lcom/huawei/hms/ads/dj;->I:Lcom/huawei/hms/ads/dj;

    goto :goto_14

    :catchall_12
    move-exception p0

    goto :goto_19

    :cond_14
    :goto_14
    sget-object p0, Lcom/huawei/hms/ads/dj;->I:Lcom/huawei/hms/ads/dj;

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
    .registers 3

    new-instance v0, Lcom/huawei/hms/ads/dj$a;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/huawei/hms/ads/dj$a;-><init>(Lcom/huawei/hms/ads/dj$1;)V

    invoke-virtual {p0, v0}, Lcom/huawei/hms/ads/dj;->Code(Landroid/content/BroadcastReceiver;)V

    return-void
.end method

.method public Code(Landroid/content/BroadcastReceiver;)V
    .registers 4

    const-string v0, "SplashAdInteractConfigHandler"

    const-string v1, "registerPpsReceiver "

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/hms/ads/dj;->B:Landroid/content/BroadcastReceiver;

    if-eqz v0, :cond_e

    invoke-virtual {p0}, Lcom/huawei/hms/ads/dj;->V()V

    :cond_e
    new-instance v0, Lcom/huawei/hms/ads/dj$1;

    invoke-direct {v0, p0, p1}, Lcom/huawei/hms/ads/dj$1;-><init>(Lcom/huawei/hms/ads/dj;Landroid/content/BroadcastReceiver;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/bd;->Code(Ljava/lang/Runnable;)V

    return-void
.end method

.method public V()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/dj;->B:Landroid/content/BroadcastReceiver;

    if-eqz v0, :cond_c

    new-instance v0, Lcom/huawei/hms/ads/dj$2;

    invoke-direct {v0, p0}, Lcom/huawei/hms/ads/dj$2;-><init>(Lcom/huawei/hms/ads/dj;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/bd;->Code(Ljava/lang/Runnable;)V

    :cond_c
    return-void
.end method

###### Class com.huawei.hms.ads.dj.AnonymousClass1 (com.huawei.hms.ads.dj$1)
.class Lcom/huawei/hms/ads/dj$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Landroid/content/BroadcastReceiver;

.field final synthetic V:Lcom/huawei/hms/ads/dj;


# direct methods
.method public constructor <init>(Lcom/huawei/hms/ads/dj;Landroid/content/BroadcastReceiver;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/hms/ads/dj$1;->V:Lcom/huawei/hms/ads/dj;

    iput-object p2, p0, Lcom/huawei/hms/ads/dj$1;->Code:Landroid/content/BroadcastReceiver;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    new-instance v0, Landroid/content/IntentFilter;

    const-string v1, "com.huawei.hms.pps.action.PPS_SPLASH_INTERACT_CLOSE_CONFIG_CHANGED"

    invoke-direct {v0, v1}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/huawei/hms/ads/dj$1;->V:Lcom/huawei/hms/ads/dj;

    iget-object v2, p0, Lcom/huawei/hms/ads/dj$1;->Code:Landroid/content/BroadcastReceiver;

    invoke-static {v1, v2}, Lcom/huawei/hms/ads/dj;->Code(Lcom/huawei/hms/ads/dj;Landroid/content/BroadcastReceiver;)Landroid/content/BroadcastReceiver;

    iget-object v1, p0, Lcom/huawei/hms/ads/dj$1;->V:Lcom/huawei/hms/ads/dj;

    invoke-static {v1}, Lcom/huawei/hms/ads/dj;->Code(Lcom/huawei/hms/ads/dj;)Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/huawei/openalliance/ad/utils/w;->B(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_2d

    iget-object v1, p0, Lcom/huawei/hms/ads/dj$1;->V:Lcom/huawei/hms/ads/dj;

    invoke-static {v1}, Lcom/huawei/hms/ads/dj;->Code(Lcom/huawei/hms/ads/dj;)Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Lcom/huawei/hms/ads/dj$1;->V:Lcom/huawei/hms/ads/dj;

    invoke-static {v2}, Lcom/huawei/hms/ads/dj;->V(Lcom/huawei/hms/ads/dj;)Landroid/content/BroadcastReceiver;

    move-result-object v2

    const-string v3, "com.huawei.permission.app.DOWNLOAD"

    const/4 v4, 0x0

    invoke-virtual {v1, v2, v0, v3, v4}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;)Landroid/content/Intent;

    goto :goto_3d

    :cond_2d
    iget-object v0, p0, Lcom/huawei/hms/ads/dj$1;->V:Lcom/huawei/hms/ads/dj;

    invoke-static {v0}, Lcom/huawei/hms/ads/dj;->Code(Lcom/huawei/hms/ads/dj;)Landroid/content/Context;

    move-result-object v0

    new-instance v1, Lcom/huawei/hms/ads/dj$1$1;

    invoke-direct {v1, p0}, Lcom/huawei/hms/ads/dj$1$1;-><init>(Lcom/huawei/hms/ads/dj$1;)V

    const-string v2, "splash_interact_close_config_receive"

    invoke-static {v0, v2, v1}, Lcom/huawei/openalliance/ad/msgnotify/b;->Code(Landroid/content/Context;Ljava/lang/String;Lcom/huawei/openalliance/ad/msgnotify/NotifyCallback;)V

    :goto_3d
    const-string v0, "SplashAdInteractConfigHandler"

    const-string v1, "registerPpsReceiver"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

###### Class com.huawei.hms.ads.dj.AnonymousClass1.C01081 (com.huawei.hms.ads.dj$1$1)
.class Lcom/huawei/hms/ads/dj$1$1;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/msgnotify/NotifyCallback;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/hms/ads/dj$1;


# direct methods
.method public constructor <init>(Lcom/huawei/hms/ads/dj$1;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/hms/ads/dj$1$1;->Code:Lcom/huawei/hms/ads/dj$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onMessageNotify(Ljava/lang/String;Landroid/content/Intent;)V
    .registers 4

    iget-object p1, p0, Lcom/huawei/hms/ads/dj$1$1;->Code:Lcom/huawei/hms/ads/dj$1;

    iget-object p1, p1, Lcom/huawei/hms/ads/dj$1;->V:Lcom/huawei/hms/ads/dj;

    invoke-static {p1}, Lcom/huawei/hms/ads/dj;->V(Lcom/huawei/hms/ads/dj;)Landroid/content/BroadcastReceiver;

    move-result-object p1

    if-eqz p1, :cond_1d

    iget-object p1, p0, Lcom/huawei/hms/ads/dj$1$1;->Code:Lcom/huawei/hms/ads/dj$1;

    iget-object p1, p1, Lcom/huawei/hms/ads/dj$1;->V:Lcom/huawei/hms/ads/dj;

    invoke-static {p1}, Lcom/huawei/hms/ads/dj;->V(Lcom/huawei/hms/ads/dj;)Landroid/content/BroadcastReceiver;

    move-result-object p1

    iget-object v0, p0, Lcom/huawei/hms/ads/dj$1$1;->Code:Lcom/huawei/hms/ads/dj$1;

    iget-object v0, v0, Lcom/huawei/hms/ads/dj$1;->V:Lcom/huawei/hms/ads/dj;

    invoke-static {v0}, Lcom/huawei/hms/ads/dj;->Code(Lcom/huawei/hms/ads/dj;)Landroid/content/Context;

    move-result-object v0

    invoke-virtual {p1, v0, p2}, Landroid/content/BroadcastReceiver;->onReceive(Landroid/content/Context;Landroid/content/Intent;)V

    :cond_1d
    return-void
.end method

###### Class com.huawei.hms.ads.dj.AnonymousClass2 (com.huawei.hms.ads.dj$2)
.class Lcom/huawei/hms/ads/dj$2;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/hms/ads/dj;


# direct methods
.method public constructor <init>(Lcom/huawei/hms/ads/dj;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/hms/ads/dj$2;->Code:Lcom/huawei/hms/ads/dj;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    const-string v0, "SplashAdInteractConfigHandler"

    const-string v1, "unregister error,"

    const/4 v2, 0x0

    :try_start_5
    const-string v3, "unregisterPpsReceiver"

    invoke-static {v0, v3}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v3, p0, Lcom/huawei/hms/ads/dj$2;->Code:Lcom/huawei/hms/ads/dj;

    invoke-static {v3}, Lcom/huawei/hms/ads/dj;->Code(Lcom/huawei/hms/ads/dj;)Landroid/content/Context;

    move-result-object v3

    iget-object v4, p0, Lcom/huawei/hms/ads/dj$2;->Code:Lcom/huawei/hms/ads/dj;

    invoke-static {v4}, Lcom/huawei/hms/ads/dj;->V(Lcom/huawei/hms/ads/dj;)Landroid/content/BroadcastReceiver;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
    :try_end_19
    .catchall {:try_start_5 .. :try_end_19} :catchall_1f

    :goto_19
    iget-object v0, p0, Lcom/huawei/hms/ads/dj$2;->Code:Lcom/huawei/hms/ads/dj;

    invoke-static {v0, v2}, Lcom/huawei/hms/ads/dj;->Code(Lcom/huawei/hms/ads/dj;Landroid/content/BroadcastReceiver;)Landroid/content/BroadcastReceiver;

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

    iget-object v1, p0, Lcom/huawei/hms/ads/dj$2;->Code:Lcom/huawei/hms/ads/dj;

    invoke-static {v1, v2}, Lcom/huawei/hms/ads/dj;->Code(Lcom/huawei/hms/ads/dj;Landroid/content/BroadcastReceiver;)Landroid/content/BroadcastReceiver;

    throw v0
.end method

###### Class com.huawei.hms.ads.dj.a (com.huawei.hms.ads.dj$a)
.class Lcom/huawei/hms/ads/dj$a;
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

.method public synthetic constructor <init>(Lcom/huawei/hms/ads/dj$1;)V
    .registers 2

    invoke-direct {p0}, Lcom/huawei/hms/ads/dj$a;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 5

    :try_start_0
    const-string v0, "com.huawei.hms.pps.action.PPS_SPLASH_INTERACT_CLOSE_CONFIG_CHANGED"

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_30

    const-string v0, "splash_interact_close_expiretime"

    invoke-virtual {p2, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p1}, Lcom/huawei/hms/ads/ec;->Code(Landroid/content/Context;)Lcom/huawei/hms/ads/ec;

    move-result-object p1

    invoke-virtual {p1, p2}, Lcom/huawei/hms/ads/ec;->B(Ljava/lang/String;)V
    :try_end_19
    .catchall {:try_start_0 .. :try_end_19} :catchall_1a

    goto :goto_30

    :catchall_1a
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x1

    new-array p2, p2, [Ljava/lang/Object;

    const/4 v0, 0x0

    aput-object p1, p2, v0

    const-string p1, "SplashAdInteractConfigHandler"

    const-string v0, "SplashAdBroadcastReceiver error: %s"

    invoke-static {p1, v0, p2}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_30
    :goto_30
    invoke-static {}, Lcom/huawei/hms/ads/dj;->I()Lcom/huawei/hms/ads/dj;

    move-result-object p1

    invoke-virtual {p1}, Lcom/huawei/hms/ads/dj;->V()V

    return-void
.end method
