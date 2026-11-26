###### Class com.huawei.openalliance.ad.ppskit.we (com.huawei.openalliance.ad.ppskit.we)
.class public Lcom/huawei/openalliance/ad/ppskit/we;
.super Ljava/lang/Object;


# static fields
.field private static final a:[B

.field private static final b:Ljava/lang/String; = "GlobalInstallReceiver"

.field private static d:Lcom/huawei/openalliance/ad/ppskit/we;


# instance fields
.field private c:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Landroid/content/BroadcastReceiver;",
            "Landroid/content/IntentFilter;",
            ">;"
        }
    .end annotation
.end field

.field private e:Z

.field private f:Landroid/content/BroadcastReceiver;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/4 v0, 0x0

    new-array v0, v0, [B

    sput-object v0, Lcom/huawei/openalliance/ad/ppskit/we;->a:[B

    return-void
.end method

.method private constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/we;->c:Ljava/util/Map;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/we;->e:Z

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/we$1;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/we$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/we;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/we;->f:Landroid/content/BroadcastReceiver;

    return-void
.end method

.method public static a()Lcom/huawei/openalliance/ad/ppskit/we;
    .registers 2

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/we;->a:[B

    monitor-enter v0

    :try_start_3
    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/we;->d:Lcom/huawei/openalliance/ad/ppskit/we;

    if-nez v1, :cond_11

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/we;

    invoke-direct {v1}, Lcom/huawei/openalliance/ad/ppskit/we;-><init>()V

    sput-object v1, Lcom/huawei/openalliance/ad/ppskit/we;->d:Lcom/huawei/openalliance/ad/ppskit/we;

    goto :goto_11

    :catchall_f
    move-exception v1

    goto :goto_15

    :cond_11
    :goto_11
    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/we;->d:Lcom/huawei/openalliance/ad/ppskit/we;

    monitor-exit v0

    return-object v1

    :goto_15
    monitor-exit v0
    :try_end_16
    .catchall {:try_start_3 .. :try_end_16} :catchall_f

    throw v1
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/we;)Ljava/util/Map;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/we;->c:Ljava/util/Map;

    return-object p0
.end method


# virtual methods
.method public a(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)V
    .registers 4

    if-nez p1, :cond_3

    return-void

    :cond_3
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/we;->c:Ljava/util/Map;

    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public a(Landroid/content/Context;)V
    .registers 5

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/we;->e:Z

    if-eqz v0, :cond_5

    return-void

    :cond_5
    const/4 v0, 0x1

    :try_start_6
    new-instance v1, Landroid/content/IntentFilter;

    const-string v2, "android.intent.action.PACKAGE_REMOVED"

    invoke-direct {v1, v2}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    const-string v2, "package"

    invoke-virtual {v1, v2}, Landroid/content/IntentFilter;->addDataScheme(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/we;->f:Landroid/content/BroadcastReceiver;

    invoke-virtual {p1, v2, v1}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/we;->e:Z
    :try_end_19
    .catchall {:try_start_6 .. :try_end_19} :catchall_1a

    return-void

    :catchall_1a
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    const-string p1, "GlobalInstallReceiver"

    const-string v1, "registerGlobalInstallReceiver e: %s"

    invoke-static {p1, v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method public b(Landroid/content/Context;)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/we;->f:Landroid/content/BroadcastReceiver;

    invoke-virtual {p1, v0}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.we.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.we$1)
.class Lcom/huawei/openalliance/ad/ppskit/we$1;
.super Landroid/content/BroadcastReceiver;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/we;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/we;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/we$1;->a:Lcom/huawei/openalliance/ad/ppskit/we;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 4

    if-nez p2, :cond_3

    return-void

    :cond_3
    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/we$1$1;

    invoke-direct {v0, p0, p2, p1}, Lcom/huawei/openalliance/ad/ppskit/we$1$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/we$1;Landroid/content/Intent;Landroid/content/Context;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dn;->a(Ljava/lang/Runnable;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.we.AnonymousClass1.RunnableC01771 (com.huawei.openalliance.ad.ppskit.we$1$1)
.class Lcom/huawei/openalliance/ad/ppskit/we$1$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Landroid/content/Intent;

.field final synthetic b:Landroid/content/Context;

.field final synthetic c:Lcom/huawei/openalliance/ad/ppskit/we$1;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/we$1;Landroid/content/Intent;Landroid/content/Context;)V
    .registers 4

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/we$1$1;->c:Lcom/huawei/openalliance/ad/ppskit/we$1;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/we$1$1;->a:Landroid/content/Intent;

    iput-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/we$1$1;->b:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/we$1$1;->a:Landroid/content/Intent;

    invoke-virtual {v0}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/we$1$1;->c:Lcom/huawei/openalliance/ad/ppskit/we$1;

    iget-object v1, v1, Lcom/huawei/openalliance/ad/ppskit/we$1;->a:Lcom/huawei/openalliance/ad/ppskit/we;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/we;->a(Lcom/huawei/openalliance/ad/ppskit/we;)Ljava/util/Map;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_16
    :goto_16
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3e

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/content/BroadcastReceiver;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/content/IntentFilter;

    if-eqz v2, :cond_16

    invoke-virtual {v2, v0}, Landroid/content/IntentFilter;->matchAction(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_16

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/we$1$1;->b:Landroid/content/Context;

    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/we$1$1;->a:Landroid/content/Intent;

    invoke-virtual {v3, v2, v4}, Landroid/content/BroadcastReceiver;->onReceive(Landroid/content/Context;Landroid/content/Intent;)V

    goto :goto_16

    :cond_3e
    return-void
.end method
