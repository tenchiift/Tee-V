###### Class com.huawei.openalliance.ad.ppskit.download.app.e (com.huawei.openalliance.ad.ppskit.download.app.e)
.class public Lcom/huawei/openalliance/ad/ppskit/download/app/e;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/download/d;


# static fields
.field private static final a:Ljava/lang/String; = "AppDownloadDelegate"

.field private static final b:Ljava/lang/String; = "com.huawei.browser"

.field private static final c:Ljava/lang/String; = "packageName"

.field private static final f:Ljava/lang/String; = "autoOpen"


# instance fields
.field private d:Landroid/content/Context;

.field private e:Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;

.field private g:Z

.field private h:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/WeakHashMap<",
            "Lcom/huawei/openalliance/ad/ppskit/download/s;",
            "Ljava/lang/Object;",
            ">;>;"
        }
    .end annotation
.end field

.field private i:Landroid/content/BroadcastReceiver;

.field private j:Landroid/content/BroadcastReceiver;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 5

    const-string v0, "AppDownloadDelegate"

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v1, Lj$/util/concurrent/ConcurrentHashMap;

    invoke-direct {v1}, Lj$/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/e;->h:Ljava/util/Map;

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/download/app/e$5;

    invoke-direct {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/download/app/e$5;-><init>(Lcom/huawei/openalliance/ad/ppskit/download/app/e;)V

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/e;->i:Landroid/content/BroadcastReceiver;

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/download/app/e$6;

    invoke-direct {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/download/app/e$6;-><init>(Lcom/huawei/openalliance/ad/ppskit/download/app/e;)V

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/e;->j:Landroid/content/BroadcastReceiver;

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/e;->d:Landroid/content/Context;

    :try_start_20
    new-instance p1, Landroid/content/IntentFilter;

    const-string v1, "android.intent.action.PACKAGE_ADDED"

    invoke-direct {p1, v1}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    const-string v1, "android.intent.action.PACKAGE_REMOVED"

    invoke-virtual {p1, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "android.intent.action.PACKAGE_REPLACED"

    invoke-virtual {p1, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "android.intent.action.PACKAGE_DATA_CLEARED"

    invoke-virtual {p1, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "package"

    invoke-virtual {p1, v1}, Landroid/content/IntentFilter;->addDataScheme(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/e;->d:Landroid/content/Context;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/e;->i:Landroid/content/BroadcastReceiver;

    invoke-virtual {v1, v2, p1}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;
    :try_end_42
    .catch Ljava/lang/IllegalStateException; {:try_start_20 .. :try_end_42} :catch_49
    .catch Ljava/lang/Exception; {:try_start_20 .. :try_end_42} :catch_43

    return-void

    :catch_43
    const-string p1, "registerReceiver Exception"

    :goto_45
    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_4c

    :catch_49
    const-string p1, "registerReceiver IllegalStateException"

    goto :goto_45

    :goto_4c
    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/download/app/e;)Landroid/content/Context;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/e;->d:Landroid/content/Context;

    return-object p0
.end method

.method private declared-synchronized a(Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;)Ljava/util/WeakHashMap;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;",
            ")",
            "Ljava/util/WeakHashMap<",
            "Lcom/huawei/openalliance/ad/ppskit/download/s;",
            "Ljava/lang/Object;",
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

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/download/app/e;->a(Ljava/lang/String;)Ljava/util/WeakHashMap;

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

.method private declared-synchronized a(Ljava/lang/String;)Ljava/util/WeakHashMap;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/WeakHashMap<",
            "Lcom/huawei/openalliance/ad/ppskit/download/s;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    monitor-enter p0

    :try_start_1
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/e;->h:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/WeakHashMap;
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

.method private a(Landroid/content/Context;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;)V
    .registers 10

    const-string v0, "AppDownloadDelegate"

    if-eqz p2, :cond_87

    if-eqz p3, :cond_87

    invoke-virtual {p3}, Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;->Q()Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    move-result-object v1

    if-nez v1, :cond_e

    goto/16 :goto_87

    :cond_e
    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/handlers/af;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kl;

    move-result-object v1

    invoke-virtual {p3}, Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;->v()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/kl;->bJ(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v1, :cond_2c

    invoke-virtual {p3}, Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;->v()Ljava/lang/String;

    move-result-object p1

    new-array p2, v3, [Ljava/lang/Object;

    aput-object p1, p2, v2

    const-string p1, "media forbidden auto open after install caller %s"

    invoke-static {v0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void

    :cond_2c
    invoke-virtual {p3}, Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;->Q()Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    move-result-object v1

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->E()I

    move-result v1

    if-eq v1, v3, :cond_3c

    const-string p1, "no need auto open"

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_3c
    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->b(Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_47

    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    goto :goto_4b

    :cond_47
    invoke-virtual {p3}, Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;->v()Ljava/lang/String;

    move-result-object v1

    :goto_4b
    invoke-static {p1, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->e(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_65

    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-static {p1, v4}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->e(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_65

    new-array p1, v3, [Ljava/lang/Object;

    aput-object v1, p1, v2

    const-string p2, "no need auto open due to caller background, caller:%s"

    invoke-static {v0, p2, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void

    :cond_65
    invoke-static {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/download/app/h;->b(Landroid/content/Context;Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/download/app/h;

    move-result-object v4

    if-eqz v4, :cond_86

    const/4 v5, 0x2

    new-array v5, v5, [Ljava/lang/Object;

    aput-object p2, v5, v2

    aput-object v1, v5, v3

    const-string p2, "auto open app package target %s, caller %s."

    invoke-static {v0, p2, v5}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-virtual {p3}, Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;->Q()Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    move-result-object p2

    invoke-virtual {p3}, Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;->D()Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    move-result-object v0

    invoke-virtual {p3}, Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;->V()Ljava/lang/Integer;

    move-result-object p3

    invoke-virtual {v4, p1, p2, v0, p3}, Lcom/huawei/openalliance/ad/ppskit/download/app/h;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/lang/Integer;)Z

    :cond_86
    return-void

    :cond_87
    :goto_87
    const-string p1, "auto open invalid para"

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private a(Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;Ljava/lang/String;)V
    .registers 6

    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    const-string v1, "huawei.intent.action.DOWNLOAD"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "appDownloadMethod"

    invoke-virtual {v0, v1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;->Q()Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    move-result-object v1

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "appPackageName"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "downloadProgress"

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->m()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const-string v1, "downloadStatus"

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->j()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;->Q()Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    move-result-object v1

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/bq;->b(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "appInfo"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "pauseReason"

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->q()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const-string v1, "onDownloadStart"

    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5e

    const-string v1, "agd_event_reason"

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->O()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "agd_install_type"

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;->an()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    :cond_5e
    const-string v1, "onSilentInstallFailed"

    invoke-virtual {v1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_6f

    const-string p2, "install_result"

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;->Z()I

    move-result v1

    invoke-virtual {v0, p2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    :cond_6f
    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/e;->d:Landroid/content/Context;

    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->b(Landroid/content/Context;)Z

    move-result p2

    if-nez p2, :cond_8d

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;->af()Z

    move-result p1

    if-nez p1, :cond_8d

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/msgnotify/PersistentMessageCenter;->getInstance()Lcom/huawei/openalliance/ad/ppskit/msgnotify/PersistentMessageCenter;

    move-result-object p1

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/e;->d:Landroid/content/Context;

    invoke-virtual {p2}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p2

    const-string v1, "appInnerNotification"

    invoke-virtual {p1, p2, v1, v0}, Lcom/huawei/openalliance/ad/ppskit/msgnotify/PersistentMessageCenter;->notifyMessage(Ljava/lang/String;Ljava/lang/String;Landroid/content/Intent;)V

    return-void

    :cond_8d
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/e;->d:Landroid/content/Context;

    invoke-virtual {p1, v0}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/download/app/e;Landroid/content/Context;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;)V
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/download/app/e;->a(Landroid/content/Context;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;)V

    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/download/app/e;Ljava/lang/String;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/download/app/e;->b(Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/download/app/e;Ljava/lang/String;Ljava/lang/String;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/download/app/e;->a(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private a(Ljava/lang/String;Ljava/lang/String;)V
    .registers 6

    invoke-direct {p0, p2}, Lcom/huawei/openalliance/ad/ppskit/download/app/e;->a(Ljava/lang/String;)Ljava/util/WeakHashMap;

    move-result-object v0

    if-eqz v0, :cond_3a

    invoke-virtual {v0}, Ljava/util/WeakHashMap;->size()I

    move-result v1

    if-lez v1, :cond_3a

    invoke-virtual {v0}, Ljava/util/WeakHashMap;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_14
    :goto_14
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3a

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/huawei/openalliance/ad/ppskit/download/s;

    if-eqz v1, :cond_14

    const-string v2, "android.intent.action.PACKAGE_ADDED"

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2e

    invoke-interface {v1, p2}, Lcom/huawei/openalliance/ad/ppskit/download/s;->a(Ljava/lang/String;)V

    goto :goto_14

    :cond_2e
    const-string v2, "android.intent.action.PACKAGE_REMOVED"

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_14

    invoke-interface {v1, p2}, Lcom/huawei/openalliance/ad/ppskit/download/s;->b(Ljava/lang/String;)V

    goto :goto_14

    :cond_3a
    return-void
.end method

.method private a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;)Z
    .registers 9

    const/4 v0, 0x0

    const-string v1, "AppDownloadDelegate"

    if-eqz p2, :cond_12

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;->S()I

    move-result p2

    const/4 v2, 0x2

    if-ne p2, v2, :cond_12

    const-string p1, "not show fullScreen dialog: install source is 2"

    invoke-static {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return v0

    :cond_12
    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/ao;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/e;->d:Landroid/content/Context;

    invoke-direct {p2, v2}, Lcom/huawei/openalliance/ad/ppskit/ao;-><init>(Landroid/content/Context;)V

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/e;->d:Landroid/content/Context;

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/handlers/af;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kl;

    move-result-object v2

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->ac()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v2, v3}, Lcom/huawei/openalliance/ad/ppskit/kl;->bt(Ljava/lang/String;)Z

    move-result v2

    const/4 v3, 0x0

    const-string v4, ""

    if-nez v2, :cond_37

    const-string v2, "not show fullScreen dialog: media not allow show dialog"

    invoke-static {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "6"

    invoke-virtual {p2, v4, p1, v1, v3}, Lcom/huawei/openalliance/ad/ppskit/ao;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/ax;)V

    return v0

    :cond_37
    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/e;->d:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v5

    invoke-static {v2, v5}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->e(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_5b

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/e;->d:Landroid/content/Context;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->ac()Ljava/lang/String;

    move-result-object v5

    invoke-static {v2, v5}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->e(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_50

    goto :goto_5b

    :cond_50
    const-string v2, "not show fullScreen dialog: app status is not Foreground"

    invoke-static {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "7"

    invoke-virtual {p2, v4, p1, v1, v3}, Lcom/huawei/openalliance/ad/ppskit/ao;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/ax;)V

    return v0

    :cond_5b
    :goto_5b
    const/4 p1, 0x1

    return p1
.end method

.method public static synthetic b(Lcom/huawei/openalliance/ad/ppskit/download/app/e;)Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/e;->e:Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;

    return-object p0
.end method

.method private b(Ljava/lang/String;)V
    .registers 9

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/e;->d:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/download/app/g;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/download/app/g;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/download/app/g;->c(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/e;->e:Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;

    if-eqz v0, :cond_d8

    const/4 v1, 0x6

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->c(I)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/e;->e:Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;->R()Lcom/huawei/openalliance/ad/ppskit/ve;

    move-result-object v1

    if-eqz v1, :cond_4e

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/e;->e:Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;->S()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/e;->e:Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;->V()Ljava/lang/Integer;

    move-result-object v3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/e;->e:Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->O()Ljava/lang/String;

    move-result-object v4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/e;->e:Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;->an()Ljava/lang/String;

    move-result-object v5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/e;->e:Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;->Y()Ljava/lang/String;

    move-result-object v6

    invoke-interface/range {v1 .. v6}, Lcom/huawei/openalliance/ad/ppskit/ve;->a(Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/ao;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/e;->d:Landroid/content/Context;

    invoke-direct {v0, v2}, Lcom/huawei/openalliance/ad/ppskit/ao;-><init>(Landroid/content/Context;)V

    invoke-interface {v1}, Lcom/huawei/openalliance/ad/ppskit/ve;->a()Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v0, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/ao;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/lang/String;)V

    :cond_4e
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/e;->e:Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/download/app/e;->o(Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;)V

    if-eqz v1, :cond_68

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/e;->d:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/s;->b(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_68

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/e;->d:Landroid/content/Context;

    invoke-interface {v1}, Lcom/huawei/openalliance/ad/ppskit/ve;->a()Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    move-result-object v1

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/e;->e:Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;

    invoke-virtual {p0, v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/download/app/e;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;)V

    :cond_68
    const-string v0, "auto open app"

    const-string v1, "AppDownloadDelegate"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/e;->e:Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;->v()Ljava/lang/String;

    move-result-object v0

    const-string v2, "com.huawei.browser"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c1

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/e;->g:Z

    if-nez v0, :cond_82

    goto :goto_c1

    :cond_82
    const-string p1, "auto open app from browser"

    invoke-static {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    new-instance p1, Landroid/content/IntentFilter;

    invoke-direct {p1}, Landroid/content/IntentFilter;-><init>()V

    const-string v0, "huawei.intent.action.AUTO_OPEN_APP"

    invoke-virtual {p1, v0}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/e;->d:Landroid/content/Context;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/e;->j:Landroid/content/BroadcastReceiver;

    invoke-virtual {v0, v2, p1}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    const-string p1, "send broadcast"

    invoke-static {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    new-instance p1, Landroid/content/Intent;

    invoke-direct {p1}, Landroid/content/Intent;-><init>()V

    const-string v0, "huawei.intent.action.CHECK_AUTO_OPEN_APP"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/e;->e:Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;->v()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/e;->e:Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;->o()Ljava/lang/String;

    move-result-object v0

    const-string v1, "packageName"

    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/e;->d:Landroid/content/Context;

    invoke-virtual {v0, p1}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    goto :goto_cd

    :cond_c1
    :goto_c1
    const-string v0, "auto open app from other"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/e;->d:Landroid/content/Context;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/e;->e:Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;

    invoke-direct {p0, v0, p1, v1}, Lcom/huawei/openalliance/ad/ppskit/download/app/e;->a(Landroid/content/Context;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;)V

    :goto_cd
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/e;->d:Landroid/content/Context;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/download/app/g;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/download/app/g;

    move-result-object p1

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/e;->e:Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/download/app/g;->f(Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;)Z

    :cond_d8
    return-void
.end method

.method private m(Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;)V
    .registers 4

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;->Q()Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/download/app/e;->a(Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;)Ljava/util/WeakHashMap;

    move-result-object v0

    if-eqz v0, :cond_2a

    invoke-virtual {v0}, Ljava/util/WeakHashMap;->size()I

    move-result v1

    if-lez v1, :cond_2a

    invoke-virtual {v0}, Ljava/util/WeakHashMap;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_18
    :goto_18
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2a

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/huawei/openalliance/ad/ppskit/download/s;

    if-eqz v1, :cond_18

    invoke-interface {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/download/s;->a(Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;)V

    goto :goto_18

    :cond_2a
    return-void
.end method

.method private n(Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;)V
    .registers 4

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;->Q()Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/download/app/e;->a(Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;)Ljava/util/WeakHashMap;

    move-result-object v0

    if-eqz v0, :cond_2a

    invoke-virtual {v0}, Ljava/util/WeakHashMap;->size()I

    move-result v1

    if-lez v1, :cond_2a

    invoke-virtual {v0}, Ljava/util/WeakHashMap;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_18
    :goto_18
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2a

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/huawei/openalliance/ad/ppskit/download/s;

    if-eqz v1, :cond_18

    invoke-interface {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/download/s;->b(Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;)V

    goto :goto_18

    :cond_2a
    return-void
.end method

.method private o(Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;)V
    .registers 9

    if-eqz p1, :cond_99

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;->Q()Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    move-result-object v0

    if-nez v0, :cond_a

    goto/16 :goto_99

    :cond_a
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;->Q()Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->p()I

    move-result v1

    const/4 v2, 0x1

    if-eq v1, v2, :cond_17

    goto/16 :goto_99

    :cond_17
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/e;->d:Landroid/content/Context;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->b(Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_26

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/e;->d:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    goto :goto_2a

    :cond_26
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;->v()Ljava/lang/String;

    move-result-object v1

    :goto_2a
    new-array v3, v2, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object v1, v3, v4

    const-string v5, "AppDownloadDelegate"

    const-string v6, "notification pkg:%s"

    invoke-static {v5, v6, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->p()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    new-array v2, v2, [Ljava/lang/Object;

    aput-object v3, v2, v4

    const-string v3, "popNotify: %s"

    invoke-static {v5, v3, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    new-instance v2, Landroid/content/Intent;

    invoke-direct {v2}, Landroid/content/Intent;-><init>()V

    const-string v3, "huawei.intent.action.NOTIFICATON"

    invoke-virtual {v2, v3}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/e;->d:Landroid/content/Context;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;->D()Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;

    move-result-object v3

    const-string v4, "contentRecord"

    invoke-static {v3}, Lcom/huawei/openalliance/ad/ppskit/utils/bq;->b(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v4, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v3, "unique_id"

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->getUniqueId()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v3, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v0, "download_source"

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;->V()Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v0, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/io/Serializable;)Landroid/content/Intent;

    const-string v0, "source_package_name"

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;->v()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, v0, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    invoke-virtual {v2, v1}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/e;->d:Landroid/content/Context;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->b(Landroid/content/Context;)Z

    move-result p1

    if-nez p1, :cond_94

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/msgnotify/PersistentMessageCenter;->getInstance()Lcom/huawei/openalliance/ad/ppskit/msgnotify/PersistentMessageCenter;

    move-result-object p1

    const-string v0, "appInnerNotification"

    invoke-virtual {p1, v1, v0, v2}, Lcom/huawei/openalliance/ad/ppskit/msgnotify/PersistentMessageCenter;->notifyMessage(Ljava/lang/String;Ljava/lang/String;Landroid/content/Intent;)V

    return-void

    :cond_94
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/e;->d:Landroid/content/Context;

    invoke-virtual {p1, v2}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    :cond_99
    :goto_99
    return-void
.end method


# virtual methods
.method public a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;)V
    .registers 10

    const-string v0, "AppDownloadDelegate"

    if-eqz p2, :cond_9e

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->P()Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    move-result-object v1

    if-nez v1, :cond_c

    goto/16 :goto_9e

    :cond_c
    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->P()Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    move-result-object v1

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->q()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x1

    new-array v4, v3, [Ljava/lang/Object;

    const/4 v5, 0x0

    aput-object v2, v4, v5

    const-string v2, "fullScrnNotify: %s"

    invoke-static {v0, v2, v4}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->q()I

    move-result v2

    if-nez v2, :cond_3f

    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "showInstalledNotifyDialog fail: fullScrnNotify "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->q()I

    move-result p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_3f
    :try_start_3f
    invoke-direct {p0, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/download/app/e;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;)Z

    move-result v1

    if-nez v1, :cond_4d

    const-string p1, "not show InstalledNotifyActivity"

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :catchall_4b
    move-exception p1

    goto :goto_8c

    :cond_4d
    new-instance v1, Landroid/content/Intent;

    const-class v2, Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity;

    invoke-direct {v1, p1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/high16 v2, 0x30080000

    invoke-virtual {v1, v2}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    const-string v2, "contentRecord"

    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/utils/bq;->b(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v1, v2, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string p2, ""

    if-eqz p3, :cond_7e

    invoke-virtual {p3}, Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;->Q()Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    move-result-object v2

    if-eqz v2, :cond_7e

    invoke-virtual {p3}, Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;->Q()Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    move-result-object v2

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->getUniqueId()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_7e

    invoke-virtual {p3}, Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;->Q()Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    move-result-object p2

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->getUniqueId()Ljava/lang/String;

    move-result-object p2

    :cond_7e
    const-string p3, "unique_id"

    invoke-virtual {v1, p3, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    sget-object p2, Lcom/huawei/openalliance/ad/ppskit/constant/aw;->ko:Landroid/content/ClipData;

    invoke-virtual {v1, p2}, Landroid/content/Intent;->setClipData(Landroid/content/ClipData;)V

    invoke-virtual {p1, v1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_8b
    .catchall {:try_start_3f .. :try_end_8b} :catchall_4b

    return-void

    :goto_8c
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    new-array p2, v3, [Ljava/lang/Object;

    aput-object p1, p2, v5

    const-string p1, "start installed notify activity error: %s"

    invoke-static {v0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void

    :cond_9e
    :goto_9e
    const-string p1, "showInstalledNotifyDialog fail: contentRecord or appInfo is null"

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public bridge synthetic a(Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;)V
    .registers 2

    check-cast p1, Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/download/app/e;->a(Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;)V

    return-void
.end method

.method public bridge synthetic a(Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;Z)V
    .registers 3

    check-cast p1, Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;

    invoke-virtual {p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/download/app/e;->a(Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;Z)V

    return-void
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;)V
    .registers 3

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/download/app/e;->n(Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;)V

    const-string v0, "onDownloadWaiting"

    invoke-direct {p0, p1, v0}, Lcom/huawei/openalliance/ad/ppskit/download/app/e;->a(Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;Ljava/lang/String;)V

    return-void
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;Z)V
    .registers 11

    if-eqz p2, :cond_3a

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->j()I

    move-result p2

    const/4 v0, 0x3

    if-eq p2, v0, :cond_3a

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;->R()Lcom/huawei/openalliance/ad/ppskit/ve;

    move-result-object v1

    if-eqz v1, :cond_3a

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->H()Lcom/huawei/openalliance/ad/ppskit/beans/inner/DownloadBlockInfo;

    move-result-object v4

    if-eqz v4, :cond_1f

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->d()J

    move-result-wide v2

    invoke-virtual {v4, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/DownloadBlockInfo;->b(J)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->I()V

    :cond_1f
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;->V()Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;->T()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->O()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;->an()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;->Y()Ljava/lang/String;

    move-result-object v7

    invoke-interface/range {v1 .. v7}, Lcom/huawei/openalliance/ad/ppskit/ve;->a(Ljava/lang/Integer;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/inner/DownloadBlockInfo;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->a(Lcom/huawei/openalliance/ad/ppskit/beans/inner/DownloadBlockInfo;)V

    :cond_3a
    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->f(I)V

    const-wide/16 v0, 0x0

    invoke-virtual {p1, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->b(J)V

    invoke-virtual {p1, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->c(J)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->j()I

    move-result p2

    const/4 v0, 0x6

    const/4 v1, 0x4

    if-eq p2, v0, :cond_56

    invoke-virtual {p1, v1}, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->c(I)V

    const-string p2, "onDownloadDeleted"

    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/download/app/e;->a(Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;Ljava/lang/String;)V

    :cond_56
    invoke-virtual {p1, v1}, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->c(I)V

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/download/app/e;->n(Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;)V

    return-void
.end method

.method public declared-synchronized a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/download/s;)V
    .registers 5

    monitor-enter p0

    :try_start_1
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/e;->h:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/WeakHashMap;

    if-nez v0, :cond_18

    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/e;->h:Ljava/util/Map;

    invoke-interface {v1, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_18

    :catchall_16
    move-exception p1

    goto :goto_1e

    :cond_18
    :goto_18
    const/4 p1, 0x0

    invoke-virtual {v0, p2, p1}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1c
    .catchall {:try_start_1 .. :try_end_1c} :catchall_16

    monitor-exit p0

    return-void

    :goto_1e
    :try_start_1e
    monitor-exit p0
    :try_end_1f
    .catchall {:try_start_1e .. :try_end_1f} :catchall_16

    throw p1
.end method

.method public a(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/e;->g:Z

    return-void
.end method

.method public synthetic b(Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;)V
    .registers 2

    check-cast p1, Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/download/app/e;->e(Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;)V

    return-void
.end method

.method public bridge synthetic b(Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;Z)V
    .registers 3

    check-cast p1, Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;

    invoke-virtual {p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/download/app/e;->b(Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;Z)V

    return-void
.end method

.method public b(Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;)V
    .registers 8

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;->R()Lcom/huawei/openalliance/ad/ppskit/ve;

    move-result-object v0

    if-eqz v0, :cond_27

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->h()J

    move-result-wide v1

    const-wide/16 v3, 0x0

    cmp-long v5, v1, v3

    if-gtz v5, :cond_27

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;->V()Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;->T()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->O()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;->an()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;->Y()Ljava/lang/String;

    move-result-object v5

    invoke-interface/range {v0 .. v5}, Lcom/huawei/openalliance/ad/ppskit/ve;->a(Ljava/lang/Integer;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :cond_27
    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/download/app/e;->n(Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;)V

    const-string v0, "onDownloadStart"

    invoke-direct {p0, p1, v0}, Lcom/huawei/openalliance/ad/ppskit/download/app/e;->a(Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;Ljava/lang/String;)V

    return-void
.end method

.method public b(Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;Z)V
    .registers 11

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;->R()Lcom/huawei/openalliance/ad/ppskit/ve;

    move-result-object v0

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->M()Z

    move-result p2

    if-nez p2, :cond_3b

    if-eqz v0, :cond_3b

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->q()I

    move-result v3

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->H()Lcom/huawei/openalliance/ad/ppskit/beans/inner/DownloadBlockInfo;

    move-result-object v4

    if-eqz v4, :cond_20

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->d()J

    move-result-wide v1

    invoke-virtual {v4, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/DownloadBlockInfo;->b(J)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->I()V

    :cond_20
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;->V()Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;->T()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->O()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;->an()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;->Y()Ljava/lang/String;

    move-result-object v7

    invoke-interface/range {v0 .. v7}, Lcom/huawei/openalliance/ad/ppskit/ve;->a(Ljava/lang/Integer;Ljava/lang/String;ILcom/huawei/openalliance/ad/ppskit/beans/inner/DownloadBlockInfo;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->a(Lcom/huawei/openalliance/ad/ppskit/beans/inner/DownloadBlockInfo;)V

    :cond_3b
    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->c(I)V

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/download/app/e;->n(Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;)V

    const-string p2, "onDownloadPaused"

    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/download/app/e;->a(Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;Ljava/lang/String;)V

    return-void
.end method

.method public declared-synchronized b(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/download/s;)V
    .registers 5

    monitor-enter p0

    :try_start_1
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/e;->h:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/WeakHashMap;

    if-eqz v0, :cond_22

    invoke-virtual {v0}, Ljava/util/WeakHashMap;->size()I

    move-result v1

    if-lez v1, :cond_22

    invoke-virtual {v0, p2}, Ljava/util/WeakHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/util/WeakHashMap;->size()I

    move-result p2

    if-gtz p2, :cond_22

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/e;->h:Ljava/util/Map;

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

.method public synthetic c(Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;)V
    .registers 2

    check-cast p1, Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/download/app/e;->b(Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;)V

    return-void
.end method

.method public bridge synthetic c(Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;Z)V
    .registers 3

    check-cast p1, Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;

    invoke-virtual {p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/download/app/e;->c(Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;Z)V

    return-void
.end method

.method public c(Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;)V
    .registers 3

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/download/app/e;->m(Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;)V

    const-string v0, "onDownloadProgress"

    invoke-direct {p0, p1, v0}, Lcom/huawei/openalliance/ad/ppskit/download/app/e;->a(Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;Ljava/lang/String;)V

    return-void
.end method

.method public c(Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;Z)V
    .registers 9

    if-eqz p2, :cond_1f

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;->R()Lcom/huawei/openalliance/ad/ppskit/ve;

    move-result-object v0

    if-eqz v0, :cond_1f

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;->V()Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;->T()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->O()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;->an()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;->Y()Ljava/lang/String;

    move-result-object v5

    invoke-interface/range {v0 .. v5}, Lcom/huawei/openalliance/ad/ppskit/ve;->b(Ljava/lang/Integer;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :cond_1f
    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/download/app/e;->n(Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;)V

    const-string p2, "onDownloadResumed"

    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/download/app/e;->a(Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;Ljava/lang/String;)V

    return-void
.end method

.method public synthetic d(Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;)V
    .registers 2

    check-cast p1, Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/download/app/e;->c(Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;)V

    return-void
.end method

.method public d(Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;)V
    .registers 9

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;->R()Lcom/huawei/openalliance/ad/ppskit/ve;

    move-result-object v0

    if-eqz v0, :cond_25

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;->V()Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;->T()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->H()Lcom/huawei/openalliance/ad/ppskit/beans/inner/DownloadBlockInfo;

    move-result-object v3

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->O()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;->an()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;->Y()Ljava/lang/String;

    move-result-object v6

    invoke-interface/range {v0 .. v6}, Lcom/huawei/openalliance/ad/ppskit/ve;->b(Ljava/lang/Integer;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/inner/DownloadBlockInfo;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->a(Lcom/huawei/openalliance/ad/ppskit/beans/inner/DownloadBlockInfo;)V

    :cond_25
    const-string v0, "onDownloadSuccess"

    invoke-direct {p0, p1, v0}, Lcom/huawei/openalliance/ad/ppskit/download/app/e;->a(Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;->K()Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask$a;

    move-result-object v0

    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask$a;->a:Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask$a;

    if-ne v0, v1, :cond_35

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/download/app/e;->h(Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;)V

    :cond_35
    return-void
.end method

.method public synthetic e(Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;)V
    .registers 2

    check-cast p1, Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/download/app/e;->d(Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;)V

    return-void
.end method

.method public e(Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;)V
    .registers 2

    return-void
.end method

.method public bridge synthetic f(Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;)V
    .registers 2

    check-cast p1, Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/download/app/e;->f(Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;)V

    return-void
.end method

.method public f(Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;)V
    .registers 3

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/download/app/e$1;

    invoke-direct {v0, p0, p1}, Lcom/huawei/openalliance/ad/ppskit/download/app/e$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/download/app/e;Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dn;->a(Ljava/lang/Runnable;)V

    return-void
.end method

.method public bridge synthetic g(Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;)V
    .registers 2

    check-cast p1, Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/download/app/e;->g(Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;)V

    return-void
.end method

.method public g(Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;)V
    .registers 10

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;->R()Lcom/huawei/openalliance/ad/ppskit/ve;

    move-result-object v0

    if-eqz v0, :cond_29

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->k()I

    move-result v3

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;->V()Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;->T()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->H()Lcom/huawei/openalliance/ad/ppskit/beans/inner/DownloadBlockInfo;

    move-result-object v4

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->O()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;->an()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;->Y()Ljava/lang/String;

    move-result-object v7

    invoke-interface/range {v0 .. v7}, Lcom/huawei/openalliance/ad/ppskit/ve;->b(Ljava/lang/Integer;Ljava/lang/String;ILcom/huawei/openalliance/ad/ppskit/beans/inner/DownloadBlockInfo;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->a(Lcom/huawei/openalliance/ad/ppskit/beans/inner/DownloadBlockInfo;)V

    :cond_29
    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/download/app/e;->n(Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->k()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_3c

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/download/app/e$2;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/download/app/e$2;-><init>(Lcom/huawei/openalliance/ad/ppskit/download/app/e;)V

    :goto_38
    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dn;->a(Ljava/lang/Runnable;)V

    goto :goto_5f

    :cond_3c
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->k()I

    move-result v0

    const/4 v1, 0x3

    if-eq v0, v1, :cond_59

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->k()I

    move-result v0

    const/4 v1, 0x4

    if-ne v0, v1, :cond_4b

    goto :goto_59

    :cond_4b
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->k()I

    move-result v0

    const/16 v1, 0x76

    if-ne v0, v1, :cond_5f

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/download/app/e$4;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/download/app/e$4;-><init>(Lcom/huawei/openalliance/ad/ppskit/download/app/e;)V

    goto :goto_38

    :cond_59
    :goto_59
    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/download/app/e$3;

    invoke-direct {v0, p0, p1}, Lcom/huawei/openalliance/ad/ppskit/download/app/e$3;-><init>(Lcom/huawei/openalliance/ad/ppskit/download/app/e;Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;)V

    goto :goto_38

    :cond_5f
    :goto_5f
    const-string v0, "onDownloadFail"

    invoke-direct {p0, p1, v0}, Lcom/huawei/openalliance/ad/ppskit/download/app/e;->a(Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/e;->d:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/download/app/g;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/download/app/g;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/download/app/g;->g(Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;)V

    return-void
.end method

.method public h(Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;)V
    .registers 4

    const-string v0, "AppDownloadDelegate"

    const-string v1, "onAppStartInstall start"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/download/app/e;->i(Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;)V

    return-void
.end method

.method public i(Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;)V
    .registers 3

    const-string p1, "AppDownloadDelegate"

    const-string v0, "installApp start"

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public j(Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;)V
    .registers 4

    const-string v0, "AppDownloadDelegate"

    const-string v1, "onSilentInstallStart"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x5

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->c(I)V

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/download/app/e;->n(Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;)V

    invoke-direct {p0, p1, v1}, Lcom/huawei/openalliance/ad/ppskit/download/app/e;->a(Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;Ljava/lang/String;)V

    return-void
.end method

.method public k(Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;)V
    .registers 4

    const-string v0, "AppDownloadDelegate"

    const-string v1, "install apk failed"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x3

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->c(I)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->e()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/ao;->c(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_25

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->f(I)V

    const-wide/16 v0, 0x0

    invoke-virtual {p1, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->b(J)V

    invoke-virtual {p1, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->c(J)V

    const/4 v0, 0x4

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->c(I)V

    :cond_25
    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/download/app/e;->n(Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;)V

    const-string v0, "onSilentInstallFailed"

    invoke-direct {p0, p1, v0}, Lcom/huawei/openalliance/ad/ppskit/download/app/e;->a(Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;->Z()I

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_3d

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/e;->d:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/download/app/g;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/download/app/g;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/download/app/g;->g(Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;)V

    :cond_3d
    return-void
.end method

.method public l(Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;)V
    .registers 4

    const-string v0, "AppDownloadDelegate"

    const-string v1, "install apk failed from ag"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->f(I)V

    const-wide/16 v0, 0x0

    invoke-virtual {p1, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->b(J)V

    invoke-virtual {p1, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->c(J)V

    const/4 v0, 0x4

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->c(I)V

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/download/app/e;->n(Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;)V

    const-string v0, "onSilentInstallFailed"

    invoke-direct {p0, p1, v0}, Lcom/huawei/openalliance/ad/ppskit/download/app/e;->a(Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;Ljava/lang/String;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.download.app.e.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.download.app.e$1)
.class Lcom/huawei/openalliance/ad/ppskit/download/app/e$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/download/app/e;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/download/app/e;Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/e$1;->b:Lcom/huawei/openalliance/ad/ppskit/download/app/e;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/e$1;->a:Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/e$1;->a:Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;->Q()Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->getAppName()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/e$1;->b:Lcom/huawei/openalliance/ad/ppskit/download/app/e;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/download/app/e;->a(Lcom/huawei/openalliance/ad/ppskit/download/app/e;)Landroid/content/Context;

    move-result-object v1

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v0, v2, v3

    const v0, 0x7f130263

    invoke-virtual {v1, v0, v2}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/e$1;->b:Lcom/huawei/openalliance/ad/ppskit/download/app/e;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/download/app/e;->a(Lcom/huawei/openalliance/ad/ppskit/download/app/e;)Landroid/content/Context;

    move-result-object v1

    invoke-static {v1, v0, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.download.app.e.AnonymousClass2 (com.huawei.openalliance.ad.ppskit.download.app.e$2)
.class Lcom/huawei/openalliance/ad/ppskit/download/app/e$2;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/download/app/e;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/download/app/e;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/e$2;->a:Lcom/huawei/openalliance/ad/ppskit/download/app/e;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/e$2;->a:Lcom/huawei/openalliance/ad/ppskit/download/app/e;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/download/app/e;->a(Lcom/huawei/openalliance/ad/ppskit/download/app/e;)Landroid/content/Context;

    move-result-object v0

    const v1, 0x7f130260

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.download.app.e.AnonymousClass3 (com.huawei.openalliance.ad.ppskit.download.app.e$3)
.class Lcom/huawei/openalliance/ad/ppskit/download/app/e$3;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/download/app/e;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/download/app/e;Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/e$3;->b:Lcom/huawei/openalliance/ad/ppskit/download/app/e;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/e$3;->a:Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/e$3;->a:Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;->Q()Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->getAppName()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/e$3;->b:Lcom/huawei/openalliance/ad/ppskit/download/app/e;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/download/app/e;->a(Lcom/huawei/openalliance/ad/ppskit/download/app/e;)Landroid/content/Context;

    move-result-object v1

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v0, v2, v3

    const v0, 0x7f13025b

    invoke-virtual {v1, v0, v2}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/e$3;->b:Lcom/huawei/openalliance/ad/ppskit/download/app/e;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/download/app/e;->a(Lcom/huawei/openalliance/ad/ppskit/download/app/e;)Landroid/content/Context;

    move-result-object v1

    invoke-static {v1, v0, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.download.app.e.AnonymousClass4 (com.huawei.openalliance.ad.ppskit.download.app.e$4)
.class Lcom/huawei/openalliance/ad/ppskit/download/app/e$4;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/download/app/e;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/download/app/e;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/e$4;->a:Lcom/huawei/openalliance/ad/ppskit/download/app/e;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/e$4;->a:Lcom/huawei/openalliance/ad/ppskit/download/app/e;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/download/app/e;->a(Lcom/huawei/openalliance/ad/ppskit/download/app/e;)Landroid/content/Context;

    move-result-object v0

    const v1, 0x7f1302ad

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/e$4;->a:Lcom/huawei/openalliance/ad/ppskit/download/app/e;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/download/app/e;->a(Lcom/huawei/openalliance/ad/ppskit/download/app/e;)Landroid/content/Context;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {v1, v0, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.download.app.e.AnonymousClass5 (com.huawei.openalliance.ad.ppskit.download.app.e$5)
.class Lcom/huawei/openalliance/ad/ppskit/download/app/e$5;
.super Landroid/content/BroadcastReceiver;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/download/app/e;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/download/app/e;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/e$5;->a:Lcom/huawei/openalliance/ad/ppskit/download/app/e;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 12

    const-string v0, "get param from intent error"

    const-string v1, "AppDownloadDelegate"

    const-string v2, "installReceiver.onReceive, dataString is empty, action:"

    if-nez p2, :cond_a

    goto/16 :goto_ea

    :cond_a
    :try_start_a
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p2}, Landroid/content/Intent;->getDataString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_2e

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :catchall_28
    move-exception p1

    goto/16 :goto_d3

    :catch_2b
    move-exception p1

    goto/16 :goto_d9

    :cond_2e
    const/16 v2, 0x8

    invoke-virtual {v4, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->z(Landroid/content/Context;)Z

    move-result v4
    :try_end_38
    .catch Ljava/lang/IllegalStateException; {:try_start_a .. :try_end_38} :catch_2b
    .catchall {:try_start_a .. :try_end_38} :catchall_28

    const/4 v5, 0x1

    const/4 v6, 0x2

    const/4 v7, 0x0

    const-string v8, "installReceiver.onReceive, action:%s, pkg: %s"

    if-eqz v4, :cond_49

    :try_start_3f
    new-array v4, v6, [Ljava/lang/Object;

    aput-object v3, v4, v7

    aput-object v2, v4, v5

    invoke-static {v1, v8, v4}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_52

    :cond_49
    new-array v4, v6, [Ljava/lang/Object;

    aput-object v3, v4, v7

    aput-object v2, v4, v5

    invoke-static {v1, v8, v4}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :goto_52
    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/e$5;->a:Lcom/huawei/openalliance/ad/ppskit/download/app/e;

    invoke-static {v4, v3, v2}, Lcom/huawei/openalliance/ad/ppskit/download/app/e;->a(Lcom/huawei/openalliance/ad/ppskit/download/app/e;Ljava/lang/String;Ljava/lang/String;)V

    const-string v4, "android.intent.action.PACKAGE_ADDED"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_69

    new-instance p1, Lcom/huawei/openalliance/ad/ppskit/download/app/e$5$1;

    invoke-direct {p1, p0, v2}, Lcom/huawei/openalliance/ad/ppskit/download/app/e$5$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/download/app/e$5;Ljava/lang/String;)V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->e(Ljava/lang/Runnable;)V

    goto/16 :goto_ea

    :cond_69
    const-string v4, "android.intent.action.PACKAGE_DATA_CLEARED"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4
    :try_end_6f
    .catch Ljava/lang/IllegalStateException; {:try_start_3f .. :try_end_6f} :catch_2b
    .catchall {:try_start_3f .. :try_end_6f} :catchall_28

    const-string v5, "com.huawei.appmarket"

    if-eqz v4, :cond_a0

    :try_start_73
    invoke-virtual {p2}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p2

    invoke-virtual {p2}, Landroid/net/Uri;->getSchemeSpecificPart()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_87

    const-string p1, "a bad intent"

    :goto_83
    invoke-static {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_87
    invoke-virtual {p2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_ea

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/download/app/g;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/download/app/g;

    move-result-object p1

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/download/app/g;->i()Lcom/huawei/openalliance/ad/ppskit/download/n;

    move-result-object p1

    if-eqz p1, :cond_ea

    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/download/app/e$5$2;

    invoke-direct {p2, p0, p1}, Lcom/huawei/openalliance/ad/ppskit/download/app/e$5$2;-><init>(Lcom/huawei/openalliance/ad/ppskit/download/app/e$5;Lcom/huawei/openalliance/ad/ppskit/download/n;)V

    :goto_9c
    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->g(Ljava/lang/Runnable;)V

    goto :goto_ea

    :cond_a0
    const-string v4, "android.intent.action.PACKAGE_REMOVED"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_ea

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_b1

    const-string p1, "a bad removed intent"

    goto :goto_83

    :cond_b1
    invoke-virtual {v2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2
    :try_end_b5
    .catch Ljava/lang/IllegalStateException; {:try_start_73 .. :try_end_b5} :catch_2b
    .catchall {:try_start_73 .. :try_end_b5} :catchall_28

    if-eqz v2, :cond_ea

    :try_start_b7
    const-string v2, "android.intent.extra.REPLACING"

    invoke-virtual {p2, v2, v7}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v7
    :try_end_bd
    .catch Ljava/lang/RuntimeException; {:try_start_b7 .. :try_end_bd} :catch_be
    .catchall {:try_start_b7 .. :try_end_bd} :catchall_be

    goto :goto_c1

    :catch_be
    :catchall_be
    :try_start_be
    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;)V

    :goto_c1
    if-nez v7, :cond_ea

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/download/app/g;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/download/app/g;

    move-result-object p1

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/download/app/g;->i()Lcom/huawei/openalliance/ad/ppskit/download/n;

    move-result-object p1

    if-eqz p1, :cond_ea

    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/download/app/e$5$3;

    invoke-direct {p2, p0, p1}, Lcom/huawei/openalliance/ad/ppskit/download/app/e$5$3;-><init>(Lcom/huawei/openalliance/ad/ppskit/download/app/e$5;Lcom/huawei/openalliance/ad/ppskit/download/n;)V
    :try_end_d2
    .catch Ljava/lang/IllegalStateException; {:try_start_be .. :try_end_d2} :catch_2b
    .catchall {:try_start_be .. :try_end_d2} :catchall_28

    goto :goto_9c

    :goto_d3
    const-string p2, "installReceiver.onReceive Exception:"

    invoke-static {p2, v1, p1}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_ea

    :goto_d9
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    const-string p2, "installReceiver.onReceive IllegalStateException:"

    invoke-virtual {p2, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_ea
    :goto_ea
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.download.app.e.AnonymousClass5.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.download.app.e$5$1)
.class Lcom/huawei/openalliance/ad/ppskit/download/app/e$5$1;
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

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/download/app/e$5;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/download/app/e$5;Ljava/lang/String;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/e$5$1;->b:Lcom/huawei/openalliance/ad/ppskit/download/app/e$5;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/e$5$1;->a:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/e$5$1;->b:Lcom/huawei/openalliance/ad/ppskit/download/app/e$5;

    iget-object v0, v0, Lcom/huawei/openalliance/ad/ppskit/download/app/e$5;->a:Lcom/huawei/openalliance/ad/ppskit/download/app/e;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/e$5$1;->a:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/download/app/e;->a(Lcom/huawei/openalliance/ad/ppskit/download/app/e;Ljava/lang/String;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.download.app.e.AnonymousClass5.AnonymousClass2 (com.huawei.openalliance.ad.ppskit.download.app.e$5$2)
.class Lcom/huawei/openalliance/ad/ppskit/download/app/e$5$2;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/download/n;

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/download/app/e$5;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/download/app/e$5;Lcom/huawei/openalliance/ad/ppskit/download/n;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/e$5$2;->b:Lcom/huawei/openalliance/ad/ppskit/download/app/e$5;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/e$5$2;->a:Lcom/huawei/openalliance/ad/ppskit/download/n;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/e$5$2;->a:Lcom/huawei/openalliance/ad/ppskit/download/n;

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/ppskit/download/n;->b()V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.download.app.e.AnonymousClass5.AnonymousClass3 (com.huawei.openalliance.ad.ppskit.download.app.e$5$3)
.class Lcom/huawei/openalliance/ad/ppskit/download/app/e$5$3;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/download/n;

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/download/app/e$5;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/download/app/e$5;Lcom/huawei/openalliance/ad/ppskit/download/n;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/e$5$3;->b:Lcom/huawei/openalliance/ad/ppskit/download/app/e$5;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/e$5$3;->a:Lcom/huawei/openalliance/ad/ppskit/download/n;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/e$5$3;->a:Lcom/huawei/openalliance/ad/ppskit/download/n;

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/ppskit/download/n;->b()V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.download.app.e.AnonymousClass6 (com.huawei.openalliance.ad.ppskit.download.app.e$6)
.class Lcom/huawei/openalliance/ad/ppskit/download/app/e$6;
.super Landroid/content/BroadcastReceiver;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/download/app/e;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/download/app/e;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/e$6;->a:Lcom/huawei/openalliance/ad/ppskit/download/app/e;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 5

    const-string v0, "AppDownloadDelegate"

    const-string v1, "get back is need auto open app"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "autoOpen"

    const/4 v1, 0x1

    invoke-virtual {p2, v0, v1}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result p2

    if-eqz p2, :cond_23

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/e$6;->a:Lcom/huawei/openalliance/ad/ppskit/download/app/e;

    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/download/app/e;->b(Lcom/huawei/openalliance/ad/ppskit/download/app/e;)Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;->o()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/e$6;->a:Lcom/huawei/openalliance/ad/ppskit/download/app/e;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/download/app/e;->b(Lcom/huawei/openalliance/ad/ppskit/download/app/e;)Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;

    move-result-object v1

    invoke-static {p2, p1, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/download/app/e;->a(Lcom/huawei/openalliance/ad/ppskit/download/app/e;Landroid/content/Context;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;)V

    :cond_23
    return-void
.end method
