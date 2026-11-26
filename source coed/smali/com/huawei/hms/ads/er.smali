###### Class com.huawei.hms.ads.er (com.huawei.hms.ads.er)
.class public Lcom/huawei/hms/ads/er;
.super Ljava/lang/Object;


# static fields
.field private static final Code:Ljava/lang/String; = "LinkedAdStatusHandler"

.field private static final I:I

.field private static final V:[B

.field private static Z:Lcom/huawei/hms/ads/er;


# instance fields
.field private B:Landroid/content/Context;

.field private C:Landroid/content/BroadcastReceiver;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/4 v0, 0x0

    new-array v0, v0, [B

    sput-object v0, Lcom/huawei/hms/ads/er;->V:[B

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    if-eqz p1, :cond_b

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/hms/ads/er;->B:Landroid/content/Context;

    :cond_b
    return-void
.end method

.method public static synthetic Code(Lcom/huawei/hms/ads/er;Landroid/content/BroadcastReceiver;)Landroid/content/BroadcastReceiver;
    .registers 2

    iput-object p1, p0, Lcom/huawei/hms/ads/er;->C:Landroid/content/BroadcastReceiver;

    return-object p1
.end method

.method public static synthetic Code(Lcom/huawei/hms/ads/er;)Landroid/content/Context;
    .registers 1

    iget-object p0, p0, Lcom/huawei/hms/ads/er;->B:Landroid/content/Context;

    return-object p0
.end method

.method public static Code(Landroid/content/Context;)Lcom/huawei/hms/ads/er;
    .registers 1

    invoke-static {p0}, Lcom/huawei/hms/ads/er;->V(Landroid/content/Context;)Lcom/huawei/hms/ads/er;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic V(Lcom/huawei/hms/ads/er;)Landroid/content/BroadcastReceiver;
    .registers 1

    iget-object p0, p0, Lcom/huawei/hms/ads/er;->C:Landroid/content/BroadcastReceiver;

    return-object p0
.end method

.method private static declared-synchronized V(Landroid/content/Context;)Lcom/huawei/hms/ads/er;
    .registers 4

    const-class v0, Lcom/huawei/hms/ads/er;

    monitor-enter v0

    :try_start_3
    sget-object v1, Lcom/huawei/hms/ads/er;->V:[B

    monitor-enter v1
    :try_end_6
    .catchall {:try_start_3 .. :try_end_6} :catchall_1b

    :try_start_6
    sget-object v2, Lcom/huawei/hms/ads/er;->Z:Lcom/huawei/hms/ads/er;

    if-nez v2, :cond_14

    new-instance v2, Lcom/huawei/hms/ads/er;

    invoke-direct {v2, p0}, Lcom/huawei/hms/ads/er;-><init>(Landroid/content/Context;)V

    sput-object v2, Lcom/huawei/hms/ads/er;->Z:Lcom/huawei/hms/ads/er;

    goto :goto_14

    :catchall_12
    move-exception p0

    goto :goto_19

    :cond_14
    :goto_14
    sget-object p0, Lcom/huawei/hms/ads/er;->Z:Lcom/huawei/hms/ads/er;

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

    new-instance v0, Lcom/huawei/hms/ads/er$a;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/huawei/hms/ads/er$a;-><init>(Lcom/huawei/hms/ads/er$1;)V

    invoke-virtual {p0, v0}, Lcom/huawei/hms/ads/er;->Code(Landroid/content/BroadcastReceiver;)V

    return-void
.end method

.method public Code(Landroid/content/BroadcastReceiver;)V
    .registers 4

    const-string v0, "LinkedAdStatusHandler"

    const-string v1, "registerPpsReceiver "

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/hms/ads/er;->C:Landroid/content/BroadcastReceiver;

    if-eqz v0, :cond_e

    invoke-virtual {p0}, Lcom/huawei/hms/ads/er;->V()V

    :cond_e
    new-instance v0, Lcom/huawei/hms/ads/er$1;

    invoke-direct {v0, p0, p1}, Lcom/huawei/hms/ads/er$1;-><init>(Lcom/huawei/hms/ads/er;Landroid/content/BroadcastReceiver;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/bd;->Code(Ljava/lang/Runnable;)V

    return-void
.end method

.method public V()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/hms/ads/er;->C:Landroid/content/BroadcastReceiver;

    if-eqz v0, :cond_c

    new-instance v0, Lcom/huawei/hms/ads/er$2;

    invoke-direct {v0, p0}, Lcom/huawei/hms/ads/er$2;-><init>(Lcom/huawei/hms/ads/er;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/bd;->Code(Ljava/lang/Runnable;)V

    :cond_c
    iget-object v0, p0, Lcom/huawei/hms/ads/er;->B:Landroid/content/Context;

    const-string v1, "linked_landing_status_receive"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/msgnotify/b;->Code(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

###### Class com.huawei.hms.ads.er.AnonymousClass1 (com.huawei.hms.ads.er$1)
.class Lcom/huawei/hms/ads/er$1;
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

.field final synthetic V:Lcom/huawei/hms/ads/er;


# direct methods
.method public constructor <init>(Lcom/huawei/hms/ads/er;Landroid/content/BroadcastReceiver;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/hms/ads/er$1;->V:Lcom/huawei/hms/ads/er;

    iput-object p2, p0, Lcom/huawei/hms/ads/er$1;->Code:Landroid/content/BroadcastReceiver;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    new-instance v0, Landroid/content/IntentFilter;

    const-string v1, "com.huawei.hms.pps.action.LINKED_AD_STATUS_CHANGED"

    invoke-direct {v0, v1}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    const-string v1, "com.huawei.hms.pps.action.AD_DETAIL_CLOSED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/huawei/hms/ads/er$1;->V:Lcom/huawei/hms/ads/er;

    iget-object v2, p0, Lcom/huawei/hms/ads/er$1;->Code:Landroid/content/BroadcastReceiver;

    invoke-static {v1, v2}, Lcom/huawei/hms/ads/er;->Code(Lcom/huawei/hms/ads/er;Landroid/content/BroadcastReceiver;)Landroid/content/BroadcastReceiver;

    iget-object v1, p0, Lcom/huawei/hms/ads/er$1;->V:Lcom/huawei/hms/ads/er;

    invoke-static {v1}, Lcom/huawei/hms/ads/er;->Code(Lcom/huawei/hms/ads/er;)Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/huawei/openalliance/ad/utils/w;->B(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_32

    iget-object v1, p0, Lcom/huawei/hms/ads/er$1;->V:Lcom/huawei/hms/ads/er;

    invoke-static {v1}, Lcom/huawei/hms/ads/er;->Code(Lcom/huawei/hms/ads/er;)Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Lcom/huawei/hms/ads/er$1;->V:Lcom/huawei/hms/ads/er;

    invoke-static {v2}, Lcom/huawei/hms/ads/er;->V(Lcom/huawei/hms/ads/er;)Landroid/content/BroadcastReceiver;

    move-result-object v2

    const-string v3, "com.huawei.permission.app.DOWNLOAD"

    const/4 v4, 0x0

    invoke-virtual {v1, v2, v0, v3, v4}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;)Landroid/content/Intent;

    goto :goto_42

    :cond_32
    iget-object v0, p0, Lcom/huawei/hms/ads/er$1;->V:Lcom/huawei/hms/ads/er;

    invoke-static {v0}, Lcom/huawei/hms/ads/er;->Code(Lcom/huawei/hms/ads/er;)Landroid/content/Context;

    move-result-object v0

    new-instance v1, Lcom/huawei/hms/ads/er$1$1;

    invoke-direct {v1, p0}, Lcom/huawei/hms/ads/er$1$1;-><init>(Lcom/huawei/hms/ads/er$1;)V

    const-string v2, "linked_landing_status_receive"

    invoke-static {v0, v2, v1}, Lcom/huawei/openalliance/ad/msgnotify/b;->Code(Landroid/content/Context;Ljava/lang/String;Lcom/huawei/openalliance/ad/msgnotify/NotifyCallback;)V

    :goto_42
    const-string v0, "LinkedAdStatusHandler"

    const-string v1, "registerPpsReceiver"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

###### Class com.huawei.hms.ads.er.AnonymousClass1.C01121 (com.huawei.hms.ads.er$1$1)
.class Lcom/huawei/hms/ads/er$1$1;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/msgnotify/NotifyCallback;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/hms/ads/er$1;


# direct methods
.method public constructor <init>(Lcom/huawei/hms/ads/er$1;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/hms/ads/er$1$1;->Code:Lcom/huawei/hms/ads/er$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onMessageNotify(Ljava/lang/String;Landroid/content/Intent;)V
    .registers 4

    iget-object p1, p0, Lcom/huawei/hms/ads/er$1$1;->Code:Lcom/huawei/hms/ads/er$1;

    iget-object p1, p1, Lcom/huawei/hms/ads/er$1;->V:Lcom/huawei/hms/ads/er;

    invoke-static {p1}, Lcom/huawei/hms/ads/er;->V(Lcom/huawei/hms/ads/er;)Landroid/content/BroadcastReceiver;

    move-result-object p1

    if-eqz p1, :cond_1d

    iget-object p1, p0, Lcom/huawei/hms/ads/er$1$1;->Code:Lcom/huawei/hms/ads/er$1;

    iget-object p1, p1, Lcom/huawei/hms/ads/er$1;->V:Lcom/huawei/hms/ads/er;

    invoke-static {p1}, Lcom/huawei/hms/ads/er;->V(Lcom/huawei/hms/ads/er;)Landroid/content/BroadcastReceiver;

    move-result-object p1

    iget-object v0, p0, Lcom/huawei/hms/ads/er$1$1;->Code:Lcom/huawei/hms/ads/er$1;

    iget-object v0, v0, Lcom/huawei/hms/ads/er$1;->V:Lcom/huawei/hms/ads/er;

    invoke-static {v0}, Lcom/huawei/hms/ads/er;->Code(Lcom/huawei/hms/ads/er;)Landroid/content/Context;

    move-result-object v0

    invoke-virtual {p1, v0, p2}, Landroid/content/BroadcastReceiver;->onReceive(Landroid/content/Context;Landroid/content/Intent;)V

    :cond_1d
    return-void
.end method

###### Class com.huawei.hms.ads.er.AnonymousClass2 (com.huawei.hms.ads.er$2)
.class Lcom/huawei/hms/ads/er$2;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/hms/ads/er;


# direct methods
.method public constructor <init>(Lcom/huawei/hms/ads/er;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/hms/ads/er$2;->Code:Lcom/huawei/hms/ads/er;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    const-string v0, "LinkedAdStatusHandler"

    const-string v1, "unregister error,"

    const/4 v2, 0x0

    :try_start_5
    const-string v3, "unregisterPpsReceiver"

    invoke-static {v0, v3}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v3, p0, Lcom/huawei/hms/ads/er$2;->Code:Lcom/huawei/hms/ads/er;

    invoke-static {v3}, Lcom/huawei/hms/ads/er;->Code(Lcom/huawei/hms/ads/er;)Landroid/content/Context;

    move-result-object v3

    iget-object v4, p0, Lcom/huawei/hms/ads/er$2;->Code:Lcom/huawei/hms/ads/er;

    invoke-static {v4}, Lcom/huawei/hms/ads/er;->V(Lcom/huawei/hms/ads/er;)Landroid/content/BroadcastReceiver;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
    :try_end_19
    .catchall {:try_start_5 .. :try_end_19} :catchall_1f

    :goto_19
    iget-object v0, p0, Lcom/huawei/hms/ads/er$2;->Code:Lcom/huawei/hms/ads/er;

    invoke-static {v0, v2}, Lcom/huawei/hms/ads/er;->Code(Lcom/huawei/hms/ads/er;Landroid/content/BroadcastReceiver;)Landroid/content/BroadcastReceiver;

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

    iget-object v1, p0, Lcom/huawei/hms/ads/er$2;->Code:Lcom/huawei/hms/ads/er;

    invoke-static {v1, v2}, Lcom/huawei/hms/ads/er;->Code(Lcom/huawei/hms/ads/er;Landroid/content/BroadcastReceiver;)Landroid/content/BroadcastReceiver;

    throw v0
.end method

###### Class com.huawei.hms.ads.er.a (com.huawei.hms.ads.er$a)
.class Lcom/huawei/hms/ads/er$a;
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

.method public synthetic constructor <init>(Lcom/huawei/hms/ads/er$1;)V
    .registers 2

    invoke-direct {p0}, Lcom/huawei/hms/ads/er$a;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 7

    const-string p1, "LinkedAdStatusHandler"

    const-string v0, "LinkedAdBroadcastReceiver playProgress "

    const/4 v1, 0x0

    :try_start_5
    const-string v2, "com.huawei.hms.pps.action.LINKED_AD_STATUS_CHANGED"

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3d

    const-string v2, "linked_ad_played_in_linked"

    invoke-virtual {p2, v2, v1}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v2

    const-string v3, "linked_ad_play_progress"

    invoke-virtual {p2, v3, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Lcom/huawei/hms/ads/ep;

    invoke-direct {v0}, Lcom/huawei/hms/ads/ep;-><init>()V

    invoke-virtual {v0, v2}, Lcom/huawei/hms/ads/ep;->V(Z)V

    invoke-virtual {v0, p2}, Lcom/huawei/hms/ads/ep;->Code(I)V

    invoke-static {v0}, Lcom/huawei/hms/ads/eq;->Code(Lcom/huawei/hms/ads/ep;)V
    :try_end_3a
    .catchall {:try_start_5 .. :try_end_3a} :catchall_3b

    return-void

    :catchall_3b
    move-exception p2

    goto :goto_3e

    :cond_3d
    return-void

    :goto_3e
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p2

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    aput-object p2, v0, v1

    const-string p2, "LinkedAdBroadcastReceiver error: %s"

    invoke-static {p1, p2, v0}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method
