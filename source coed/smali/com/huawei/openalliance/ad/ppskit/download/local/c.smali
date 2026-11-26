###### Class com.huawei.openalliance.ad.ppskit.download.local.c (com.huawei.openalliance.ad.ppskit.download.local.c)
.class public Lcom/huawei/openalliance/ad/ppskit/download/local/c;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/download/local/base/a;
.implements Lcom/huawei/openalliance/ad/ppskit/download/local/e;
.implements Lcom/huawei/openalliance/ad/ppskit/msgnotify/b;


# static fields
.field private static final a:Ljava/lang/String; = "AppLocalDownloadDelegate"

.field private static d:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/reflect/Method;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private b:Landroid/content/Context;

.field private c:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/Set<",
            "Lcom/huawei/openalliance/ad/ppskit/download/local/base/e;",
            ">;>;"
        }
    .end annotation
.end field

.field private e:Landroid/content/BroadcastReceiver;

.field private f:Landroid/content/BroadcastReceiver;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/huawei/openalliance/ad/ppskit/download/local/c;->d:Ljava/util/Map;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 7

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lj$/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Lj$/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/local/c;->c:Ljava/util/Map;

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/download/local/c$1;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/download/local/c$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/download/local/c;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/local/c;->e:Landroid/content/BroadcastReceiver;

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/download/local/c$2;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/download/local/c$2;-><init>(Lcom/huawei/openalliance/ad/ppskit/download/local/c;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/local/c;->f:Landroid/content/BroadcastReceiver;

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/local/c;->b:Landroid/content/Context;

    :try_start_1e
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    const-string v1, "huawei.intent.action.DOWNLOAD"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/download/local/c;->b:Landroid/content/Context;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/download/local/c;->e:Landroid/content/BroadcastReceiver;

    const-string v3, "com.huawei.permission.app.DOWNLOAD"

    const/4 v4, 0x0

    invoke-virtual {v1, v2, v0, v3, v4}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;)Landroid/content/Intent;

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/msgnotify/PersistentMessageCenter;->getInstance()Lcom/huawei/openalliance/ad/ppskit/msgnotify/PersistentMessageCenter;

    move-result-object v0

    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p1

    const-string v1, "appInnerNotification"

    invoke-virtual {v0, p1, v1, p0}, Lcom/huawei/openalliance/ad/ppskit/msgnotify/PersistentMessageCenter;->a(Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/msgnotify/b;)V

    new-instance p1, Landroid/content/IntentFilter;

    const-string v0, "android.intent.action.PACKAGE_ADDED"

    invoke-direct {p1, v0}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    const-string v0, "android.intent.action.PACKAGE_REMOVED"

    invoke-virtual {p1, v0}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v0, "android.intent.action.PACKAGE_REPLACED"

    invoke-virtual {p1, v0}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v0, "package"

    invoke-virtual {p1, v0}, Landroid/content/IntentFilter;->addDataScheme(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/local/c;->b:Landroid/content/Context;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/download/local/c;->f:Landroid/content/BroadcastReceiver;

    invoke-virtual {v0, v1, p1}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/download/local/c;->a()V
    :try_end_5f
    .catchall {:try_start_1e .. :try_end_5f} :catchall_60

    return-void

    :catchall_60
    const-string p1, "AppLocalDownloadDelegate"

    const-string v0, "registerReceiver Exception"

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private declared-synchronized a(Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;)Ljava/util/Set;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;",
            ")",
            "Ljava/util/Set<",
            "Lcom/huawei/openalliance/ad/ppskit/download/local/base/e;",
            ">;"
        }
    .end annotation

    monitor-enter p0

    if-eqz p1, :cond_1a

    :try_start_3
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1a

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->getPackageName()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/download/local/c;->a(Ljava/lang/String;)Ljava/util/Set;

    move-result-object p1
    :try_end_15
    .catchall {:try_start_3 .. :try_end_15} :catchall_17

    monitor-exit p0

    return-object p1

    :catchall_17
    move-exception p1

    :try_start_18
    monitor-exit p0
    :try_end_19
    .catchall {:try_start_18 .. :try_end_19} :catchall_17

    throw p1

    :cond_1a
    monitor-exit p0

    const/4 p1, 0x0

    return-object p1
.end method

.method private declared-synchronized a(Ljava/lang/String;)Ljava/util/Set;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Set<",
            "Lcom/huawei/openalliance/ad/ppskit/download/local/base/e;",
            ">;"
        }
    .end annotation

    monitor-enter p0

    :try_start_1
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/local/c;->c:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Set;
    :try_end_9
    .catchall {:try_start_1 .. :try_end_9} :catchall_b

    monitor-exit p0

    return-object p1

    :catchall_b
    move-exception p1

    :try_start_c
    monitor-exit p0
    :try_end_d
    .catchall {:try_start_c .. :try_end_d} :catchall_b

    throw p1
.end method

.method private static a()V
    .registers 8

    const/4 v0, 0x1

    const/4 v1, 0x0

    :try_start_2
    const-class v2, Lcom/huawei/openalliance/ad/ppskit/download/local/c;

    invoke-virtual {v2}, Ljava/lang/Class;->getDeclaredMethods()[Ljava/lang/reflect/Method;

    move-result-object v2

    array-length v3, v2

    const/4 v4, 0x0

    :goto_a
    if-ge v4, v3, :cond_2e

    aget-object v5, v2, v4

    invoke-virtual {v5}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v6

    array-length v7, v6

    if-ne v7, v0, :cond_2b

    aget-object v6, v6, v1

    const-class v7, Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;

    invoke-virtual {v6, v7}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v6

    if-eqz v6, :cond_2b

    sget-object v6, Lcom/huawei/openalliance/ad/ppskit/download/local/c;->d:Ljava/util/Map;

    invoke-virtual {v5}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v7

    invoke-interface {v6, v7, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_28
    .catchall {:try_start_2 .. :try_end_28} :catchall_29

    goto :goto_2b

    :catchall_29
    move-exception v2

    goto :goto_2f

    :cond_2b
    :goto_2b
    add-int/lit8 v4, v4, 0x1

    goto :goto_a

    :cond_2e
    return-void

    :goto_2f
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    new-array v0, v0, [Ljava/lang/Object;

    aput-object v2, v0, v1

    const-string v1, "AppLocalDownloadDelegate"

    const-string v2, "transport=%s"

    invoke-static {v1, v2, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method private a(Landroid/content/Intent;Ljava/lang/String;)V
    .registers 9

    const-string v0, ""

    const-string v1, "AppLocalDownloadDelegate"

    const-string v2, "huawei.intent.action.DOWNLOAD"

    invoke-virtual {v2, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_8e

    :try_start_c
    const-string p2, "appPackageName"

    invoke-virtual {p1, p2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2
    :try_end_12
    .catchall {:try_start_c .. :try_end_12} :catchall_13

    goto :goto_19

    :catchall_13
    const-string p2, " get packageName occur errors."

    invoke-static {v1, p2}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    move-object p2, v0

    :goto_19
    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/download/local/d;->a()Lcom/huawei/openalliance/ad/ppskit/download/local/d;

    move-result-object v2

    invoke-virtual {v2, p2}, Lcom/huawei/openalliance/ad/ppskit/download/local/d;->a(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;

    move-result-object v2

    if-nez v2, :cond_38

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, " task is null, pkg="

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0, p2}, Lcom/huawei/openalliance/ad/ppskit/download/local/c;->b(Ljava/lang/String;)V

    return-void

    :cond_38
    invoke-direct {p0, v2, p1}, Lcom/huawei/openalliance/ad/ppskit/download/local/c;->a(Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;Landroid/content/Intent;)V

    :try_start_3b
    const-string p2, "appDownloadMethod"

    invoke-virtual {p1, p2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_41
    .catchall {:try_start_3b .. :try_end_41} :catchall_42

    goto :goto_47

    :catchall_42
    const-string p1, " get methodName occur errors."

    invoke-static {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    :goto_47
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_4e

    goto :goto_8e

    :cond_4e
    const-string p1, "onDownloadDeleted"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_5e

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/download/local/d;->a()Lcom/huawei/openalliance/ad/ppskit/download/local/d;

    move-result-object p1

    invoke-virtual {p1, v2}, Lcom/huawei/openalliance/ad/ppskit/download/local/base/b;->c(Lcom/huawei/openalliance/ad/ppskit/download/local/base/LocalDownloadTask;)Z

    return-void

    :cond_5e
    sget-object p1, Lcom/huawei/openalliance/ad/ppskit/download/local/c;->d:Ljava/util/Map;

    invoke-interface {p1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/reflect/Method;

    if-eqz p1, :cond_85

    const/4 p2, 0x0

    const/4 v3, 0x1

    :try_start_6a
    const-string v4, "methodName:%s"

    new-array v5, v3, [Ljava/lang/Object;

    aput-object v0, v5, p2

    invoke-static {v1, v4, v5}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    new-array v4, v3, [Ljava/lang/Object;

    aput-object v2, v4, p2

    invoke-virtual {p1, p0, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_7a
    .catchall {:try_start_6a .. :try_end_7a} :catchall_7b

    goto :goto_8e

    :catchall_7b
    new-array p1, v3, [Ljava/lang/Object;

    aput-object v0, p1, p2

    const-string p2, "itex=%s"

    invoke-static {v1, p2, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_8e

    :cond_85
    const-string p1, "method is not find"

    invoke-virtual {p1, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_8e
    :goto_8e
    return-void
.end method

.method private a(Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;I)V
    .registers 7

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/download/local/base/LocalDownloadTask;->u()J

    move-result-wide v0

    int-to-long v2, p2

    mul-long v0, v0, v2

    const-wide/16 v2, 0x64

    div-long/2addr v0, v2

    invoke-virtual {p1, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/download/local/base/LocalDownloadTask;->b(J)V

    return-void
.end method

.method private a(Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;Landroid/content/Intent;)V
    .registers 5

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/activity/SafeIntent;

    invoke-direct {v0, p2}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeIntent;-><init>(Landroid/content/Intent;)V

    const-string p2, "downloadStatus"

    const/4 v1, 0x0

    invoke-virtual {v0, p2, v1}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeIntent;->getIntExtra(Ljava/lang/String;I)I

    move-result p2

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/download/local/base/LocalDownloadTask;->c(I)V

    const-string p2, "downloadProgress"

    invoke-virtual {v0, p2, v1}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeIntent;->getIntExtra(Ljava/lang/String;I)I

    move-result p2

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/download/local/base/LocalDownloadTask;->e(I)V

    const-string p2, "pauseReason"

    invoke-virtual {v0, p2, v1}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeIntent;->getIntExtra(Ljava/lang/String;I)I

    move-result p2

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/download/local/base/LocalDownloadTask;->f(I)V

    const-string p2, "install_result"

    invoke-virtual {v0, p2, v1}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeIntent;->getIntExtra(Ljava/lang/String;I)I

    move-result p2

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;->a(I)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/download/local/base/LocalDownloadTask;->getProgress()I

    move-result p2

    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/download/local/c;->a(Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;I)V

    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/download/local/c;Landroid/content/Intent;Ljava/lang/String;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/download/local/c;->a(Landroid/content/Intent;Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/download/local/c;Ljava/lang/String;Ljava/lang/String;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/download/local/c;->a(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private a(Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    invoke-direct {p0, p2}, Lcom/huawei/openalliance/ad/ppskit/download/local/c;->a(Ljava/lang/String;)Ljava/util/Set;

    move-result-object v0

    if-eqz v0, :cond_48

    invoke-interface {v0}, Ljava/util/Set;->size()I

    move-result v1

    if-lez v1, :cond_48

    const-string v1, "android.intent.action.PACKAGE_ADDED"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2a

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_18
    :goto_18
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_48

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/huawei/openalliance/ad/ppskit/download/local/base/e;

    if-eqz v0, :cond_18

    invoke-interface {v0, p2}, Lcom/huawei/openalliance/ad/ppskit/download/local/base/e;->b(Ljava/lang/String;)V

    goto :goto_18

    :cond_2a
    const-string v1, "android.intent.action.PACKAGE_REMOVED"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_48

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_36
    :goto_36
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_48

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/huawei/openalliance/ad/ppskit/download/local/base/e;

    if-eqz v0, :cond_36

    invoke-interface {v0, p2}, Lcom/huawei/openalliance/ad/ppskit/download/local/base/e;->c(Ljava/lang/String;)V

    goto :goto_36

    :cond_48
    return-void
.end method

.method private b(Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;)V
    .registers 4

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;->a()Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/download/local/c;->a(Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;)Ljava/util/Set;

    move-result-object v0

    if-eqz v0, :cond_24

    invoke-interface {v0}, Ljava/util/Set;->size()I

    move-result v1

    if-lez v1, :cond_24

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_14
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_24

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/huawei/openalliance/ad/ppskit/download/local/base/e;

    invoke-interface {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/download/local/base/e;->a(Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;)V

    goto :goto_14

    :cond_24
    return-void
.end method

.method private b(Ljava/lang/String;)V
    .registers 6

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const-string v1, "AppLocalDownloadDelegate"

    if-eqz v0, :cond_e

    const-string p1, " packageName is empty."

    invoke-static {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_e
    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/download/local/c;->a(Ljava/lang/String;)Ljava/util/Set;

    move-result-object v0

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v0, v2, v3

    const-string v3, " findAndRefreshTask list:%s"

    invoke-static {v1, v3, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    if-eqz v0, :cond_39

    invoke-interface {v0}, Ljava/util/Set;->size()I

    move-result v1

    if-lez v1, :cond_39

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_29
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_39

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/huawei/openalliance/ad/ppskit/download/local/base/e;

    invoke-interface {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/download/local/base/e;->a(Ljava/lang/String;)V

    goto :goto_29

    :cond_39
    return-void
.end method

.method private c(Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;)V
    .registers 5

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;->a()Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/download/local/c;->a(Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;)Ljava/util/Set;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, " list:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "AppLocalDownloadDelegate"

    invoke-static {v2, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz v0, :cond_37

    invoke-interface {v0}, Ljava/util/Set;->size()I

    move-result v1

    if-lez v1, :cond_37

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_27
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_37

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/huawei/openalliance/ad/ppskit/download/local/base/e;

    invoke-interface {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/download/local/base/e;->b(Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;)V

    goto :goto_27

    :cond_37
    return-void
.end method


# virtual methods
.method public a(Ljava/lang/String;Landroid/content/Intent;)V
    .registers 6

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const-string v1, "AppLocalDownloadDelegate"

    if-nez v0, :cond_1e

    if-nez p2, :cond_b

    goto :goto_1e

    :cond_b
    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v0, v2

    const-string p1, "onMessageNotify msgName:%s"

    invoke-static {v1, p1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/download/local/c;->e:Landroid/content/BroadcastReceiver;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/local/c;->b:Landroid/content/Context;

    invoke-virtual {p1, v0, p2}, Landroid/content/BroadcastReceiver;->onReceive(Landroid/content/Context;Landroid/content/Intent;)V

    return-void

    :cond_1e
    :goto_1e
    const-string p1, "msgName or msgData is empty!"

    invoke-static {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public declared-synchronized a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/download/local/base/e;)V
    .registers 5

    monitor-enter p0

    :try_start_1
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/local/c;->c:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Set;

    if-nez v0, :cond_18

    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/download/local/c;->c:Ljava/util/Map;

    invoke-interface {v1, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_18

    :catchall_16
    move-exception p1

    goto :goto_1d

    :cond_18
    :goto_18
    invoke-interface {v0, p2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z
    :try_end_1b
    .catchall {:try_start_1 .. :try_end_1b} :catchall_16

    monitor-exit p0

    return-void

    :goto_1d
    :try_start_1d
    monitor-exit p0
    :try_end_1e
    .catchall {:try_start_1d .. :try_end_1e} :catchall_16

    throw p1
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;)Z
    .registers 3

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/download/local/d;->a()Lcom/huawei/openalliance/ad/ppskit/download/local/d;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/download/local/d;->d(Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;)Z

    move-result p1

    return p1
.end method

.method public bridge synthetic a(Lcom/huawei/openalliance/ad/ppskit/download/local/base/LocalDownloadTask;)Z
    .registers 2

    check-cast p1, Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/download/local/c;->a(Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;)Z

    move-result p1

    return p1
.end method

.method public declared-synchronized b(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/download/local/base/e;)V
    .registers 5

    monitor-enter p0

    :try_start_1
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/local/c;->c:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Set;

    if-eqz v0, :cond_22

    invoke-interface {v0}, Ljava/util/Set;->size()I

    move-result v1

    if-lez v1, :cond_22

    invoke-interface {v0, p2}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    invoke-interface {v0}, Ljava/util/Set;->size()I

    move-result p2

    if-gtz p2, :cond_22

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/download/local/c;->c:Ljava/util/Map;

    invoke-interface {p2, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1f
    .catchall {:try_start_1 .. :try_end_1f} :catchall_20

    goto :goto_22

    :catchall_20
    move-exception p1

    goto :goto_24

    :cond_22
    :goto_22
    monitor-exit p0

    return-void

    :goto_24
    :try_start_24
    monitor-exit p0
    :try_end_25
    .catchall {:try_start_24 .. :try_end_25} :catchall_20

    throw p1
.end method

.method public onAppInstalled(Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;)V
    .registers 3
    .annotation build Lcom/huawei/openalliance/ad/ppskit/annotations/OuterVisible;
    .end annotation

    if-eqz p1, :cond_10

    const/4 v0, 0x6

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/download/local/base/LocalDownloadTask;->c(I)V

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/download/local/c;->c(Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;)V

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/download/local/d;->a()Lcom/huawei/openalliance/ad/ppskit/download/local/d;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/download/local/base/b;->b(Lcom/huawei/openalliance/ad/ppskit/download/local/base/LocalDownloadTask;)V

    :cond_10
    return-void
.end method

.method public bridge synthetic onAppInstalled(Lcom/huawei/openalliance/ad/ppskit/download/local/base/LocalDownloadTask;)V
    .registers 2
    .annotation build Lcom/huawei/openalliance/ad/ppskit/annotations/OuterVisible;
    .end annotation

    check-cast p1, Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/download/local/c;->onAppInstalled(Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;)V

    return-void
.end method

.method public onAppUnInstalled(Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;)V
    .registers 4
    .annotation build Lcom/huawei/openalliance/ad/ppskit/annotations/OuterVisible;
    .end annotation

    if-eqz p1, :cond_2a

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;->a()Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    move-result-object p1

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->getPackageName()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/download/local/c;->a(Ljava/lang/String;)Ljava/util/Set;

    move-result-object v0

    if-eqz v0, :cond_2a

    invoke-interface {v0}, Ljava/util/Set;->size()I

    move-result v1

    if-lez v1, :cond_2a

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2a

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/huawei/openalliance/ad/ppskit/download/local/base/e;

    invoke-interface {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/download/local/base/e;->c(Ljava/lang/String;)V

    goto :goto_1a

    :cond_2a
    return-void
.end method

.method public bridge synthetic onAppUnInstalled(Lcom/huawei/openalliance/ad/ppskit/download/local/base/LocalDownloadTask;)V
    .registers 2
    .annotation build Lcom/huawei/openalliance/ad/ppskit/annotations/OuterVisible;
    .end annotation

    check-cast p1, Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/download/local/c;->onAppUnInstalled(Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;)V

    return-void
.end method

.method public onDownloadDeleted(Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;)V
    .registers 4
    .annotation build Lcom/huawei/openalliance/ad/ppskit/annotations/OuterVisible;
    .end annotation

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/download/local/base/LocalDownloadTask;->e(I)V

    const-wide/16 v0, 0x0

    invoke-virtual {p1, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/download/local/base/LocalDownloadTask;->b(J)V

    const/4 v0, 0x4

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/download/local/base/LocalDownloadTask;->c(I)V

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/download/local/c;->c(Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;)V

    return-void
.end method

.method public bridge synthetic onDownloadDeleted(Lcom/huawei/openalliance/ad/ppskit/download/local/base/LocalDownloadTask;)V
    .registers 2
    .annotation build Lcom/huawei/openalliance/ad/ppskit/annotations/OuterVisible;
    .end annotation

    check-cast p1, Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/download/local/c;->onDownloadDeleted(Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;)V

    return-void
.end method

.method public onDownloadFail(Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;)V
    .registers 3
    .annotation build Lcom/huawei/openalliance/ad/ppskit/annotations/OuterVisible;
    .end annotation

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/download/local/c;->a(Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;)Z

    move-result v0

    if-nez v0, :cond_9

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/download/local/c;->c(Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;)V

    :cond_9
    return-void
.end method

.method public bridge synthetic onDownloadFail(Lcom/huawei/openalliance/ad/ppskit/download/local/base/LocalDownloadTask;)V
    .registers 2
    .annotation build Lcom/huawei/openalliance/ad/ppskit/annotations/OuterVisible;
    .end annotation

    check-cast p1, Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/download/local/c;->onDownloadFail(Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;)V

    return-void
.end method

.method public onDownloadPaused(Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;)V
    .registers 2
    .annotation build Lcom/huawei/openalliance/ad/ppskit/annotations/OuterVisible;
    .end annotation

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/download/local/c;->c(Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;)V

    return-void
.end method

.method public bridge synthetic onDownloadPaused(Lcom/huawei/openalliance/ad/ppskit/download/local/base/LocalDownloadTask;)V
    .registers 2
    .annotation build Lcom/huawei/openalliance/ad/ppskit/annotations/OuterVisible;
    .end annotation

    check-cast p1, Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/download/local/c;->onDownloadPaused(Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;)V

    return-void
.end method

.method public onDownloadProgress(Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;)V
    .registers 2
    .annotation build Lcom/huawei/openalliance/ad/ppskit/annotations/OuterVisible;
    .end annotation

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/download/local/c;->b(Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;)V

    return-void
.end method

.method public bridge synthetic onDownloadProgress(Lcom/huawei/openalliance/ad/ppskit/download/local/base/LocalDownloadTask;)V
    .registers 2
    .annotation build Lcom/huawei/openalliance/ad/ppskit/annotations/OuterVisible;
    .end annotation

    check-cast p1, Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/download/local/c;->onDownloadProgress(Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;)V

    return-void
.end method

.method public onDownloadResumed(Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;)V
    .registers 2
    .annotation build Lcom/huawei/openalliance/ad/ppskit/annotations/OuterVisible;
    .end annotation

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/download/local/c;->c(Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;)V

    return-void
.end method

.method public bridge synthetic onDownloadResumed(Lcom/huawei/openalliance/ad/ppskit/download/local/base/LocalDownloadTask;)V
    .registers 2
    .annotation build Lcom/huawei/openalliance/ad/ppskit/annotations/OuterVisible;
    .end annotation

    check-cast p1, Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/download/local/c;->onDownloadResumed(Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;)V

    return-void
.end method

.method public onDownloadStart(Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;)V
    .registers 2
    .annotation build Lcom/huawei/openalliance/ad/ppskit/annotations/OuterVisible;
    .end annotation

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/download/local/c;->c(Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;)V

    return-void
.end method

.method public bridge synthetic onDownloadStart(Lcom/huawei/openalliance/ad/ppskit/download/local/base/LocalDownloadTask;)V
    .registers 2
    .annotation build Lcom/huawei/openalliance/ad/ppskit/annotations/OuterVisible;
    .end annotation

    check-cast p1, Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/download/local/c;->onDownloadStart(Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;)V

    return-void
.end method

.method public onDownloadSuccess(Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;)V
    .registers 2
    .annotation build Lcom/huawei/openalliance/ad/ppskit/annotations/OuterVisible;
    .end annotation

    return-void
.end method

.method public bridge synthetic onDownloadSuccess(Lcom/huawei/openalliance/ad/ppskit/download/local/base/LocalDownloadTask;)V
    .registers 2
    .annotation build Lcom/huawei/openalliance/ad/ppskit/annotations/OuterVisible;
    .end annotation

    check-cast p1, Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/download/local/c;->onDownloadSuccess(Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;)V

    return-void
.end method

.method public onDownloadWaiting(Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;)V
    .registers 2
    .annotation build Lcom/huawei/openalliance/ad/ppskit/annotations/OuterVisible;
    .end annotation

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/download/local/c;->c(Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;)V

    return-void
.end method

.method public bridge synthetic onDownloadWaiting(Lcom/huawei/openalliance/ad/ppskit/download/local/base/LocalDownloadTask;)V
    .registers 2
    .annotation build Lcom/huawei/openalliance/ad/ppskit/annotations/OuterVisible;
    .end annotation

    check-cast p1, Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/download/local/c;->onDownloadWaiting(Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;)V

    return-void
.end method

.method public onSilentInstallFailed(Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;)V
    .registers 6
    .annotation build Lcom/huawei/openalliance/ad/ppskit/annotations/OuterVisible;
    .end annotation

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;->n()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v1, 0x1

    new-array v2, v1, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v0, v2, v3

    const-string v0, "AppLocalDownloadDelegate"

    const-string v3, "install apk failed, reason: %s"

    invoke-static {v0, v3, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;->n()I

    move-result v0

    if-ne v0, v1, :cond_1c

    goto :goto_23

    :cond_1c
    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/download/local/c;->a(Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;)Z

    move-result v0

    if-eqz v0, :cond_23

    return-void

    :cond_23
    :goto_23
    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/download/local/c;->c(Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;)V

    return-void
.end method

.method public bridge synthetic onSilentInstallFailed(Lcom/huawei/openalliance/ad/ppskit/download/local/base/LocalDownloadTask;)V
    .registers 2
    .annotation build Lcom/huawei/openalliance/ad/ppskit/annotations/OuterVisible;
    .end annotation

    check-cast p1, Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/download/local/c;->onSilentInstallFailed(Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;)V

    return-void
.end method

.method public onSilentInstallStart(Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;)V
    .registers 2
    .annotation build Lcom/huawei/openalliance/ad/ppskit/annotations/OuterVisible;
    .end annotation

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/download/local/c;->c(Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;)V

    return-void
.end method

.method public bridge synthetic onSilentInstallStart(Lcom/huawei/openalliance/ad/ppskit/download/local/base/LocalDownloadTask;)V
    .registers 2
    .annotation build Lcom/huawei/openalliance/ad/ppskit/annotations/OuterVisible;
    .end annotation

    check-cast p1, Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/download/local/c;->onSilentInstallStart(Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;)V

    return-void
.end method

.method public onSilentInstallSuccess(Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;)V
    .registers 2
    .annotation build Lcom/huawei/openalliance/ad/ppskit/annotations/OuterVisible;
    .end annotation

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/download/local/c;->c(Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;)V

    return-void
.end method

.method public bridge synthetic onSilentInstallSuccess(Lcom/huawei/openalliance/ad/ppskit/download/local/base/LocalDownloadTask;)V
    .registers 2
    .annotation build Lcom/huawei/openalliance/ad/ppskit/annotations/OuterVisible;
    .end annotation

    check-cast p1, Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/download/local/c;->onSilentInstallSuccess(Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;)V

    return-void
.end method

.method public onSystemInstallStart(Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;)V
    .registers 2
    .annotation build Lcom/huawei/openalliance/ad/ppskit/annotations/OuterVisible;
    .end annotation

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/download/local/c;->c(Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;)V

    return-void
.end method

.method public bridge synthetic onSystemInstallStart(Lcom/huawei/openalliance/ad/ppskit/download/local/base/LocalDownloadTask;)V
    .registers 2
    .annotation build Lcom/huawei/openalliance/ad/ppskit/annotations/OuterVisible;
    .end annotation

    check-cast p1, Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/download/local/c;->onSystemInstallStart(Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.download.local.c.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.download.local.c$1)
.class Lcom/huawei/openalliance/ad/ppskit/download/local/c$1;
.super Landroid/content/BroadcastReceiver;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/download/local/c;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/download/local/c;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/download/local/c$1;->a:Lcom/huawei/openalliance/ad/ppskit/download/local/c;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 7

    const-string p1, "AppLocalDownloadDelegate"

    if-nez p2, :cond_5

    return-void

    :cond_5
    :try_start_5
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    const-string v1, "appRe action: %s"

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v0, v2, v3

    invoke-static {p1, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/download/local/c$1;->a:Lcom/huawei/openalliance/ad/ppskit/download/local/c;

    invoke-static {v1, p2, v0}, Lcom/huawei/openalliance/ad/ppskit/download/local/c;->a(Lcom/huawei/openalliance/ad/ppskit/download/local/c;Landroid/content/Intent;Ljava/lang/String;)V
    :try_end_19
    .catchall {:try_start_5 .. :try_end_19} :catchall_1a

    return-void

    :catchall_1a
    move-exception p2

    const-string v0, "appRe "

    invoke-static {v0, p1, p2}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.download.local.c.AnonymousClass2 (com.huawei.openalliance.ad.ppskit.download.local.c$2)
.class Lcom/huawei/openalliance/ad/ppskit/download/local/c$2;
.super Landroid/content/BroadcastReceiver;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/download/local/c;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/download/local/c;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/download/local/c$2;->a:Lcom/huawei/openalliance/ad/ppskit/download/local/c;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 9

    const-string v0, "AppLocalDownloadDelegate"

    const-string v1, "itRe dataString is empty, "

    if-nez p2, :cond_7

    goto :goto_5b

    :cond_7
    :try_start_7
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v2

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->z(Landroid/content/Context;)Z

    move-result p1
    :try_end_f
    .catchall {:try_start_7 .. :try_end_f} :catchall_1d

    const/4 v3, 0x0

    const/4 v4, 0x1

    const-string v5, "itRe action: %s"

    if-eqz p1, :cond_1f

    :try_start_15
    new-array p1, v4, [Ljava/lang/Object;

    aput-object v2, p1, v3

    invoke-static {v0, v5, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_26

    :catchall_1d
    move-exception p1

    goto :goto_5c

    :cond_1f
    new-array p1, v4, [Ljava/lang/Object;

    aput-object v2, p1, v3

    invoke-static {v0, v5, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :goto_26
    invoke-virtual {p2}, Landroid/content/Intent;->getDataString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p2

    if-eqz p2, :cond_40

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_40
    const/16 p2, 0x8

    invoke-virtual {p1, p2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/download/local/c$2;->a:Lcom/huawei/openalliance/ad/ppskit/download/local/c;

    invoke-static {p2, v2, p1}, Lcom/huawei/openalliance/ad/ppskit/download/local/c;->a(Lcom/huawei/openalliance/ad/ppskit/download/local/c;Ljava/lang/String;Ljava/lang/String;)V

    const-string p2, "android.intent.action.PACKAGE_ADDED"

    invoke-virtual {p2, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_5b

    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/download/local/c$2$1;

    invoke-direct {p2, p0, p1}, Lcom/huawei/openalliance/ad/ppskit/download/local/c$2$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/download/local/c$2;Ljava/lang/String;)V

    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->d(Ljava/lang/Runnable;)V
    :try_end_5b
    .catchall {:try_start_15 .. :try_end_5b} :catchall_1d

    :cond_5b
    :goto_5b
    return-void

    :goto_5c
    const-string p2, "itRe:"

    invoke-static {p2, v0, p1}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.download.local.c.AnonymousClass2.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.download.local.c$2$1)
.class Lcom/huawei/openalliance/ad/ppskit/download/local/c$2$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljava/lang/String;

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/download/local/c$2;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/download/local/c$2;Ljava/lang/String;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/download/local/c$2$1;->b:Lcom/huawei/openalliance/ad/ppskit/download/local/c$2;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/download/local/c$2$1;->a:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/download/local/d;->a()Lcom/huawei/openalliance/ad/ppskit/download/local/d;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/download/local/c$2$1;->a:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/download/local/d;->a(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/download/local/c$2$1;->b:Lcom/huawei/openalliance/ad/ppskit/download/local/c$2;

    iget-object v1, v1, Lcom/huawei/openalliance/ad/ppskit/download/local/c$2;->a:Lcom/huawei/openalliance/ad/ppskit/download/local/c;

    invoke-virtual {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/download/local/c;->onAppInstalled(Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;)V

    return-void
.end method
