###### Class com.huawei.openalliance.ad.download.app.e (com.huawei.openalliance.ad.download.app.e)
.class public Lcom/huawei/openalliance/ad/download/app/e;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/download/DownloadListener;
.implements Lcom/huawei/openalliance/ad/download/e;
.implements Lcom/huawei/openalliance/ad/msgnotify/NotifyCallback;


# static fields
.field private static B:Ljava/util/Map; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/reflect/Method;",
            ">;"
        }
    .end annotation
.end field

.field private static final Code:Ljava/lang/String; = "ApDnDe"


# instance fields
.field private C:Landroid/content/BroadcastReceiver;

.field private I:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/Set<",
            "Lcom/huawei/openalliance/ad/download/g;",
            ">;>;"
        }
    .end annotation
.end field

.field private S:Landroid/content/BroadcastReceiver;

.field private V:Landroid/content/Context;

.field private Z:Lcom/huawei/openalliance/ad/inter/listeners/AppDownloadListener;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/huawei/openalliance/ad/download/app/e;->B:Ljava/util/Map;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 7

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lj$/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Lj$/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/download/app/e;->I:Ljava/util/Map;

    new-instance v0, Lcom/huawei/openalliance/ad/download/app/e$1;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/download/app/e$1;-><init>(Lcom/huawei/openalliance/ad/download/app/e;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/download/app/e;->C:Landroid/content/BroadcastReceiver;

    new-instance v0, Lcom/huawei/openalliance/ad/download/app/e$2;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/download/app/e$2;-><init>(Lcom/huawei/openalliance/ad/download/app/e;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/download/app/e;->S:Landroid/content/BroadcastReceiver;

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/download/app/e;->V:Landroid/content/Context;

    :try_start_1e
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    const-string v1, "huawei.intent.action.DOWNLOAD"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "huawei.intent.action.OPEN"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "com.huawei.hms.pps.action.PPS_APP_OPEN"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "huawei.intent.action.PENDINGINTENT"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "huawei.intent.action.NOTIFICATON"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "huawei.intent.action.PPS_APP_USER_CANCEL"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/download/app/e;->V:Landroid/content/Context;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/download/app/e;->C:Landroid/content/BroadcastReceiver;

    const-string v3, "com.huawei.permission.app.DOWNLOAD"

    const/4 v4, 0x0

    invoke-virtual {v1, v2, v0, v3, v4}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;)Landroid/content/Intent;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/download/app/e;->V:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/w;->B(Landroid/content/Context;)Z

    move-result v0
    :try_end_51
    .catchall {:try_start_1e .. :try_end_51} :catchall_59

    const-string v1, "appInnerNotification"

    if-eqz v0, :cond_5b

    :try_start_55
    invoke-static {p1, v1, p0}, Lcom/huawei/openalliance/ad/msgnotify/b;->Code(Landroid/content/Context;Ljava/lang/String;Lcom/huawei/openalliance/ad/msgnotify/NotifyCallback;)V

    goto :goto_5e

    :catchall_59
    move-exception p1

    goto :goto_8b

    :cond_5b
    invoke-static {p1, v1, p0}, Lcom/huawei/openalliance/ad/msgnotify/b;->V(Landroid/content/Context;Ljava/lang/String;Lcom/huawei/openalliance/ad/msgnotify/NotifyCallback;)V

    :goto_5e
    new-instance v0, Landroid/content/IntentFilter;

    const-string v1, "android.intent.action.PACKAGE_ADDED"

    invoke-direct {v0, v1}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    const-string v1, "android.intent.action.PACKAGE_REMOVED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "android.intent.action.PACKAGE_REPLACED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "android.intent.action.PACKAGE_DATA_CLEARED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "package"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addDataScheme(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/download/app/e;->V:Landroid/content/Context;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/download/app/e;->S:Landroid/content/BroadcastReceiver;

    invoke-virtual {v1, v2, v0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    invoke-static {p1}, Lcom/huawei/hms/ads/gj;->Code(Landroid/content/Context;)Lcom/huawei/hms/ads/gj;

    move-result-object p1

    invoke-virtual {p1}, Lcom/huawei/hms/ads/gj;->Code()V

    invoke-static {}, Lcom/huawei/openalliance/ad/download/app/e;->Code()V
    :try_end_8a
    .catchall {:try_start_55 .. :try_end_8a} :catchall_59

    return-void

    :goto_8b
    const-string v0, "ApDnDe"

    const-string v1, "registerReceiver "

    invoke-static {v1, v0, p1}, Landroidx/appcompat/widget/x;->g(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method private B(Landroid/content/Intent;)V
    .registers 8

    const-string v0, "ApDnDe"

    if-nez p1, :cond_a

    const-string p1, "msgData is empty!"

    invoke-static {v0, p1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_a
    new-instance v1, Lcom/huawei/openalliance/ad/utils/SafeIntent;

    invoke-direct {v1, p1}, Lcom/huawei/openalliance/ad/utils/SafeIntent;-><init>(Landroid/content/Intent;)V

    const-string p1, "source_package_name"

    invoke-virtual {v1, p1}, Lcom/huawei/openalliance/ad/utils/SafeIntent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_29

    iget-object v2, p0, Lcom/huawei/openalliance/ad/download/app/e;->V:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_29

    const-string p1, "sourcePackageName not equals packageName."

    invoke-static {v0, p1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_29
    const-string p1, "contentRecord"

    invoke-virtual {v1, p1}, Lcom/huawei/openalliance/ad/utils/SafeIntent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {}, Lcom/huawei/hms/ads/ex;->Code()Z

    move-result v2

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-eqz v2, :cond_44

    invoke-static {p1}, Lcom/huawei/openalliance/ad/utils/bf;->Code(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-array v5, v4, [Ljava/lang/Object;

    aput-object v2, v5, v3

    const-string v2, "sendNotify content: %s"

    invoke-static {v0, v2, v5}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_44
    const-class v2, Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    new-array v3, v3, [Ljava/lang/Class;

    invoke-static {p1, v2, v3}, Lcom/huawei/openalliance/ad/utils/aa;->V(Ljava/lang/String;Ljava/lang/Class;[Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    if-nez p1, :cond_56

    const-string p1, " contentData is empty."

    invoke-static {v0, p1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_56
    const-string v0, "unique_id"

    invoke-virtual {v1, v0}, Lcom/huawei/openalliance/ad/utils/SafeIntent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->x()Lcom/huawei/openalliance/ad/inter/data/AppInfo;

    move-result-object v2

    if-eqz v2, :cond_85

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/inter/data/AppInfo;->n()I

    move-result v3

    if-ne v3, v4, :cond_85

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/inter/data/AppInfo;->o()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_85

    const-string v2, "download_source"

    invoke-virtual {v1, v2, v4}, Lcom/huawei/openalliance/ad/utils/SafeIntent;->getIntExtra(Ljava/lang/String;I)I

    move-result v1

    new-instance v2, Lcom/huawei/hms/ads/gc;

    iget-object v3, p0, Lcom/huawei/openalliance/ad/download/app/e;->V:Landroid/content/Context;

    invoke-direct {v2, v3, p1, v0}, Lcom/huawei/hms/ads/gc;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Lcom/huawei/hms/ads/gc;->Code(I)V

    invoke-virtual {v2}, Lcom/huawei/hms/ads/gc;->I()V

    :cond_85
    return-void
.end method

.method private declared-synchronized Code(Lcom/huawei/openalliance/ad/inter/data/AppInfo;)Ljava/util/Set;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/huawei/openalliance/ad/inter/data/AppInfo;",
            ")",
            "Ljava/util/Set<",
            "Lcom/huawei/openalliance/ad/download/g;",
            ">;"
        }
    .end annotation

    monitor-enter p0

    if-eqz p1, :cond_1a

    :try_start_3
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AppInfo;->Code()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1a

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AppInfo;->Code()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/download/app/e;->V(Ljava/lang/String;)Ljava/util/Set;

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

.method private static Code()V
    .registers 8

    const/4 v0, 0x1

    const/4 v1, 0x0

    :try_start_2
    const-class v2, Lcom/huawei/openalliance/ad/download/app/e;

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

    const-class v7, Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;

    invoke-virtual {v6, v7}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v6

    if-eqz v6, :cond_2b

    sget-object v6, Lcom/huawei/openalliance/ad/download/app/e;->B:Ljava/util/Map;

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
    invoke-virtual {v2}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v3

    new-array v0, v0, [Ljava/lang/Object;

    aput-object v3, v0, v1

    const-string v1, "ApDnDe"

    const-string v3, "transport=%s"

    invoke-static {v1, v3, v0}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    const-string v2, "transport="

    invoke-virtual {v2, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/huawei/hms/ads/ex;->Z(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private Code(Landroid/content/Intent;)V
    .registers 4

    :try_start_0
    invoke-static {p1}, Lcom/huawei/openalliance/ad/download/app/e;->V(Landroid/content/Intent;)Lcom/huawei/openalliance/ad/inter/data/AppInfo;

    move-result-object p1

    if-nez p1, :cond_7

    goto :goto_13

    :cond_7
    invoke-static {}, Lcom/huawei/openalliance/ad/download/a;->Code()Lcom/huawei/openalliance/ad/download/a;

    move-result-object v0

    if-eqz v0, :cond_13

    invoke-interface {v0, p1}, Lcom/huawei/openalliance/ad/inter/listeners/AppDownloadListener;->V(Lcom/huawei/openalliance/ad/inter/data/AppInfo;)V
    :try_end_10
    .catchall {:try_start_0 .. :try_end_10} :catchall_11

    return-void

    :catchall_11
    move-exception p1

    goto :goto_14

    :cond_13
    :goto_13
    return-void

    :goto_14
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    const-string p1, "ApDnDe"

    const-string v1, "onUserCancel ex: %s"

    invoke-static {p1, v1, v0}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method private Code(Landroid/content/Intent;Ljava/lang/String;)V
    .registers 9

    new-instance v0, Lcom/huawei/openalliance/ad/utils/SafeIntent;

    invoke-direct {v0, p1}, Lcom/huawei/openalliance/ad/utils/SafeIntent;-><init>(Landroid/content/Intent;)V

    const-string p1, "huawei.intent.action.DOWNLOAD"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    const-string v1, "appPackageName"

    const-string v2, "ApDnDe"

    if-eqz p1, :cond_ae

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/utils/SafeIntent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {}, Lcom/huawei/openalliance/ad/download/app/g;->I()Lcom/huawei/openalliance/ad/download/app/g;

    move-result-object p2

    invoke-virtual {p2, p1}, Lcom/huawei/openalliance/ad/download/app/g;->V(Ljava/lang/String;)Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;

    move-result-object p2

    if-nez p2, :cond_34

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, " task is null, pkg="

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v2, p2}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/download/app/e;->I(Ljava/lang/String;)V

    return-void

    :cond_34
    const-string p1, "appInfo"

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/utils/SafeIntent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    const/4 v3, 0x0

    if-nez v1, :cond_5d

    const-class v1, Lcom/huawei/openalliance/ad/inter/data/AppInfo;

    new-array v4, v3, [Ljava/lang/Class;

    invoke-static {p1, v1, v4}, Lcom/huawei/openalliance/ad/utils/aa;->V(Ljava/lang/String;Ljava/lang/Class;[Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/huawei/openalliance/ad/inter/data/AppInfo;

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;->L()Lcom/huawei/openalliance/ad/inter/data/AppInfo;

    move-result-object v1

    if-eqz p1, :cond_5d

    const-string v4, "update appInfo from remote task."

    invoke-static {v2, v4}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AppInfo;->e()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Lcom/huawei/openalliance/ad/inter/data/AppInfo;->V(Ljava/lang/String;)V

    :cond_5d
    invoke-direct {p0, p2, v0}, Lcom/huawei/openalliance/ad/download/app/e;->Code(Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;Landroid/content/Intent;)V

    const-string p1, "appDownloadMethod"

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/utils/SafeIntent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_6e

    goto/16 :goto_f6

    :cond_6e
    const-string v0, "onDownloadDeleted"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7e

    invoke-static {}, Lcom/huawei/openalliance/ad/download/app/g;->I()Lcom/huawei/openalliance/ad/download/app/g;

    move-result-object p1

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/download/b;->I(Lcom/huawei/openalliance/ad/download/DownloadTask;)Z

    return-void

    :cond_7e
    sget-object v0, Lcom/huawei/openalliance/ad/download/app/e;->B:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/reflect/Method;

    if-eqz v0, :cond_f6

    const/4 v1, 0x1

    :try_start_89
    const-string v4, "methodName:%s"

    new-array v5, v1, [Ljava/lang/Object;

    aput-object p1, v5, v3

    invoke-static {v2, v4, v5}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    new-array v4, v1, [Ljava/lang/Object;

    aput-object p2, v4, v3

    invoke-virtual {v0, p0, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_99
    .catch Ljava/lang/IllegalAccessException; {:try_start_89 .. :try_end_99} :catch_a4
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_89 .. :try_end_99} :catch_9a

    goto :goto_f6

    :catch_9a
    new-array p2, v1, [Ljava/lang/Object;

    aput-object p1, p2, v3

    const-string p1, "itex=%s"

    invoke-static {v2, p1, p2}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_f6

    :catch_a4
    new-array p2, v1, [Ljava/lang/Object;

    aput-object p1, p2, v3

    const-string p1, "ilex=%s"

    invoke-static {v2, p1, p2}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_f6

    :cond_ae
    const-string p1, "huawei.intent.action.OPEN"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_c2

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/utils/SafeIntent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iget-object p2, p0, Lcom/huawei/openalliance/ad/download/app/e;->Z:Lcom/huawei/openalliance/ad/inter/listeners/AppDownloadListener;

    if-eqz p2, :cond_f6

    invoke-interface {p2, p1}, Lcom/huawei/openalliance/ad/inter/listeners/AppDownloadListener;->Code(Ljava/lang/String;)V

    return-void

    :cond_c2
    const-string p1, "com.huawei.hms.pps.action.PPS_APP_OPEN"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_ce

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/download/app/e;->I(Landroid/content/Intent;)V

    return-void

    :cond_ce
    const-string p1, "huawei.intent.action.PENDINGINTENT"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_df

    const-string p1, "request intent"

    invoke-static {v2, p1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/download/app/e;->Z(Landroid/content/Intent;)V

    return-void

    :cond_df
    const-string p1, "huawei.intent.action.NOTIFICATON"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_eb

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/download/app/e;->B(Landroid/content/Intent;)V

    return-void

    :cond_eb
    const-string p1, "huawei.intent.action.PPS_APP_USER_CANCEL"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_f6

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/download/app/e;->Code(Landroid/content/Intent;)V

    :cond_f6
    :goto_f6
    return-void
.end method

.method private Code(Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;I)V
    .registers 7

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/download/DownloadTask;->I()J

    move-result-wide v0

    int-to-long v2, p2

    mul-long v0, v0, v2

    const-wide/16 v2, 0x64

    div-long/2addr v0, v2

    invoke-virtual {p1, v0, v1}, Lcom/huawei/openalliance/ad/download/DownloadTask;->V(J)V

    return-void
.end method

.method private Code(Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;Landroid/content/Intent;)V
    .registers 5

    new-instance v0, Lcom/huawei/openalliance/ad/utils/SafeIntent;

    invoke-direct {v0, p2}, Lcom/huawei/openalliance/ad/utils/SafeIntent;-><init>(Landroid/content/Intent;)V

    const-string p2, "downloadStatus"

    const/4 v1, 0x0

    invoke-virtual {v0, p2, v1}, Lcom/huawei/openalliance/ad/utils/SafeIntent;->getIntExtra(Ljava/lang/String;I)I

    move-result p2

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/download/DownloadTask;->Code(I)V

    const-string p2, "downloadProgress"

    invoke-virtual {v0, p2, v1}, Lcom/huawei/openalliance/ad/utils/SafeIntent;->getIntExtra(Ljava/lang/String;I)I

    move-result p2

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/download/DownloadTask;->I(I)V

    const-string p2, "pauseReason"

    invoke-virtual {v0, p2, v1}, Lcom/huawei/openalliance/ad/utils/SafeIntent;->getIntExtra(Ljava/lang/String;I)I

    move-result p2

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/download/DownloadTask;->Z(I)V

    const-string p2, "install_result"

    invoke-virtual {v0, p2, v1}, Lcom/huawei/openalliance/ad/utils/SafeIntent;->getIntExtra(Ljava/lang/String;I)I

    move-result p2

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;->B(I)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/download/DownloadTask;->S()I

    move-result p2

    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/download/app/e;->Code(Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;I)V

    return-void
.end method

.method public static synthetic Code(Lcom/huawei/openalliance/ad/download/app/e;Landroid/content/Intent;Ljava/lang/String;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/download/app/e;->Code(Landroid/content/Intent;Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic Code(Lcom/huawei/openalliance/ad/download/app/e;Ljava/lang/String;Ljava/lang/String;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/download/app/e;->Code(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private Code(Lcom/huawei/openalliance/ad/download/app/k;Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;)V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/download/app/e;->Z:Lcom/huawei/openalliance/ad/inter/listeners/AppDownloadListener;

    if-eqz v0, :cond_b

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;->L()Lcom/huawei/openalliance/ad/inter/data/AppInfo;

    move-result-object p2

    invoke-interface {v0, p1, p2}, Lcom/huawei/openalliance/ad/inter/listeners/AppDownloadListener;->Code(Lcom/huawei/openalliance/ad/download/app/k;Lcom/huawei/openalliance/ad/inter/data/AppInfo;)V

    :cond_b
    return-void
.end method

.method private Code(Ljava/lang/String;Ljava/lang/String;)V
    .registers 6

    invoke-direct {p0, p2}, Lcom/huawei/openalliance/ad/download/app/e;->V(Ljava/lang/String;)Ljava/util/Set;

    move-result-object v0

    const-string v1, "android.intent.action.PACKAGE_REMOVED"

    if-eqz v0, :cond_48

    invoke-interface {v0}, Ljava/util/Set;->size()I

    move-result v2

    if-lez v2, :cond_48

    const-string v2, "android.intent.action.PACKAGE_ADDED"

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2c

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1a
    :goto_1a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_48

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/huawei/openalliance/ad/download/g;

    if-eqz v2, :cond_1a

    invoke-interface {v2, p2}, Lcom/huawei/openalliance/ad/download/g;->V(Ljava/lang/String;)V

    goto :goto_1a

    :cond_2c
    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_48

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_36
    :goto_36
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_48

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/huawei/openalliance/ad/download/g;

    if-eqz v2, :cond_36

    invoke-interface {v2, p2}, Lcom/huawei/openalliance/ad/download/g;->I(Ljava/lang/String;)V

    goto :goto_36

    :cond_48
    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_61

    iget-object p1, p0, Lcom/huawei/openalliance/ad/download/app/e;->Z:Lcom/huawei/openalliance/ad/inter/listeners/AppDownloadListener;

    if-eqz p1, :cond_61

    new-instance p1, Lcom/huawei/openalliance/ad/inter/data/AppInfo;

    invoke-direct {p1}, Lcom/huawei/openalliance/ad/inter/data/AppInfo;-><init>()V

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/inter/data/AppInfo;->L(Ljava/lang/String;)V

    iget-object p2, p0, Lcom/huawei/openalliance/ad/download/app/e;->Z:Lcom/huawei/openalliance/ad/inter/listeners/AppDownloadListener;

    sget-object v0, Lcom/huawei/openalliance/ad/download/app/k;->Code:Lcom/huawei/openalliance/ad/download/app/k;

    invoke-interface {p2, v0, p1}, Lcom/huawei/openalliance/ad/inter/listeners/AppDownloadListener;->Code(Lcom/huawei/openalliance/ad/download/app/k;Lcom/huawei/openalliance/ad/inter/data/AppInfo;)V

    :cond_61
    return-void
.end method

.method private I(Landroid/content/Intent;)V
    .registers 5

    const-string v0, "ApDnDe"

    :try_start_2
    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v1

    const-string v2, "com.huawei.hms.pps.action.PPS_APP_OPEN"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_25

    invoke-static {p1}, Lcom/huawei/openalliance/ad/download/app/e;->V(Landroid/content/Intent;)Lcom/huawei/openalliance/ad/inter/data/AppInfo;

    move-result-object p1

    if-nez p1, :cond_1c

    const-string p1, "appInfo is null"

    invoke-static {v0, p1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :catchall_1a
    move-exception p1

    goto :goto_26

    :cond_1c
    invoke-static {}, Lcom/huawei/openalliance/ad/download/a;->Code()Lcom/huawei/openalliance/ad/download/a;

    move-result-object v1

    if-eqz v1, :cond_25

    invoke-interface {v1, p1}, Lcom/huawei/openalliance/ad/inter/listeners/AppDownloadListener;->Code(Lcom/huawei/openalliance/ad/inter/data/AppInfo;)V
    :try_end_25
    .catchall {:try_start_2 .. :try_end_25} :catchall_1a

    :cond_25
    return-void

    :goto_26
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const-string p1, "exception: %s"

    invoke-static {v0, p1, v1}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method private I(Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;)V
    .registers 4

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;->L()Lcom/huawei/openalliance/ad/inter/data/AppInfo;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/download/app/e;->Code(Lcom/huawei/openalliance/ad/inter/data/AppInfo;)Ljava/util/Set;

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

    check-cast v1, Lcom/huawei/openalliance/ad/download/g;

    invoke-interface {v1, p1}, Lcom/huawei/openalliance/ad/download/g;->V(Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;)V

    goto :goto_14

    :cond_24
    return-void
.end method

.method private I(Ljava/lang/String;)V
    .registers 6

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const-string v1, "ApDnDe"

    if-eqz v0, :cond_e

    const-string p1, " packageName is empty."

    invoke-static {v1, p1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_e
    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/download/app/e;->V(Ljava/lang/String;)Ljava/util/Set;

    move-result-object v0

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v0, v2, v3

    const-string v3, " findAndRefreshTask list:%s"

    invoke-static {v1, v3, v2}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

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

    check-cast v1, Lcom/huawei/openalliance/ad/download/g;

    invoke-interface {v1, p1}, Lcom/huawei/openalliance/ad/download/g;->Code(Ljava/lang/String;)V

    goto :goto_29

    :cond_39
    return-void
.end method

.method private static V(Landroid/content/Intent;)Lcom/huawei/openalliance/ad/inter/data/AppInfo;
    .registers 3

    const-string v0, "appInfo"

    invoke-virtual {p0, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Class;

    const-class v1, Lcom/huawei/openalliance/ad/inter/data/AppInfo;

    invoke-static {p0, v1, v0}, Lcom/huawei/openalliance/ad/utils/aa;->V(Ljava/lang/String;Ljava/lang/Class;[Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/huawei/openalliance/ad/inter/data/AppInfo;

    return-object p0
.end method

.method private declared-synchronized V(Ljava/lang/String;)Ljava/util/Set;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Set<",
            "Lcom/huawei/openalliance/ad/download/g;",
            ">;"
        }
    .end annotation

    monitor-enter p0

    :try_start_1
    iget-object v0, p0, Lcom/huawei/openalliance/ad/download/app/e;->I:Ljava/util/Map;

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

.method private V(Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;)V
    .registers 4

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;->L()Lcom/huawei/openalliance/ad/inter/data/AppInfo;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/download/app/e;->Code(Lcom/huawei/openalliance/ad/inter/data/AppInfo;)Ljava/util/Set;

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

    check-cast v1, Lcom/huawei/openalliance/ad/download/g;

    invoke-interface {v1, p1}, Lcom/huawei/openalliance/ad/download/g;->Code(Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;)V

    goto :goto_14

    :cond_24
    return-void
.end method

.method private Z(Landroid/content/Intent;)V
    .registers 10

    const-string v0, "ag_action_name"

    const-string v1, "task.pkg"

    const-string v2, "pendingIntent.type"

    const-string v3, "pendingIntent"

    :try_start_8
    invoke-virtual {p1, v3}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v4

    check-cast v4, Landroid/app/PendingIntent;

    if-eqz v4, :cond_45

    new-instance v5, Landroid/content/Intent;

    invoke-direct {v5}, Landroid/content/Intent;-><init>()V

    iget-object v6, p0, Lcom/huawei/openalliance/ad/download/app/e;->V:Landroid/content/Context;

    const-class v7, Lcom/huawei/openalliance/ad/activity/AgProtocolActivity;

    invoke-virtual {v5, v6, v7}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    invoke-virtual {v5, v3, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    const/4 v3, 0x6

    invoke-virtual {p1, v2, v3}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v3

    invoke-virtual {v5, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    invoke-virtual {p1, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v5, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v5, v0, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const/high16 v0, 0x10080000

    invoke-virtual {v5, v0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    sget-object v0, Lcom/huawei/openalliance/ad/constant/w;->cH:Landroid/content/ClipData;

    invoke-virtual {v5, v0}, Landroid/content/Intent;->setClipData(Landroid/content/ClipData;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/download/app/e;->V:Landroid/content/Context;

    invoke-virtual {v0, v5}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    goto :goto_48

    :cond_45
    const/4 v2, 0x0

    const/4 v3, -0x1

    move-object p1, v2

    :goto_48
    iget-object v0, p0, Lcom/huawei/openalliance/ad/download/app/e;->V:Landroid/content/Context;

    const-string v1, "reqAgPendingIntent"

    invoke-static {v0, v3, v2, p1, v1}, Lcom/huawei/hms/ads/cz;->Code(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_4f
    .catchall {:try_start_8 .. :try_end_4f} :catchall_50

    return-void

    :catchall_50
    const-string p1, "ApDnDe"

    const-string v0, " requestAgProtocol error"

    invoke-static {p1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public Code(Lcom/huawei/openalliance/ad/inter/listeners/AppDownloadListener;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/download/app/e;->Z:Lcom/huawei/openalliance/ad/inter/listeners/AppDownloadListener;

    return-void
.end method

.method public Code(Ljava/lang/String;)V
    .registers 4

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_7

    goto :goto_1a

    :cond_7
    iget-object v0, p0, Lcom/huawei/openalliance/ad/download/app/e;->V:Landroid/content/Context;

    const-string v1, "notification"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/NotificationManager;

    if-eqz v0, :cond_1a

    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/app/NotificationManager;->cancel(I)V

    :cond_1a
    :goto_1a
    return-void
.end method

.method public declared-synchronized Code(Ljava/lang/String;Lcom/huawei/openalliance/ad/download/g;)V
    .registers 5

    monitor-enter p0

    :try_start_1
    iget-object v0, p0, Lcom/huawei/openalliance/ad/download/app/e;->I:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Set;

    if-nez v0, :cond_18

    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/download/app/e;->I:Ljava/util/Map;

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

.method public bridge synthetic Code(Lcom/huawei/openalliance/ad/download/DownloadTask;)Z
    .registers 2

    check-cast p1, Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/download/app/e;->Code(Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;)Z

    move-result p1

    return p1
.end method

.method public Code(Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;)Z
    .registers 3

    invoke-static {}, Lcom/huawei/openalliance/ad/download/app/g;->I()Lcom/huawei/openalliance/ad/download/app/g;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/download/app/g;->Z(Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;)Z

    move-result p1

    return p1
.end method

.method public declared-synchronized V(Ljava/lang/String;Lcom/huawei/openalliance/ad/download/g;)V
    .registers 5

    monitor-enter p0

    :try_start_1
    iget-object v0, p0, Lcom/huawei/openalliance/ad/download/app/e;->I:Ljava/util/Map;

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

    iget-object p2, p0, Lcom/huawei/openalliance/ad/download/app/e;->I:Ljava/util/Map;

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

.method public bridge synthetic onAppInstalled(Lcom/huawei/openalliance/ad/download/DownloadTask;)V
    .registers 2
    .annotation build Lcom/huawei/hms/ads/annotation/AllApi;
    .end annotation

    check-cast p1, Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/download/app/e;->onAppInstalled(Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;)V

    return-void
.end method

.method public onAppInstalled(Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;)V
    .registers 3
    .annotation build Lcom/huawei/hms/ads/annotation/AllApi;
    .end annotation

    if-eqz p1, :cond_16

    const/4 v0, 0x6

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/download/DownloadTask;->Code(I)V

    sget-object v0, Lcom/huawei/openalliance/ad/download/app/k;->a:Lcom/huawei/openalliance/ad/download/app/k;

    invoke-direct {p0, v0, p1}, Lcom/huawei/openalliance/ad/download/app/e;->Code(Lcom/huawei/openalliance/ad/download/app/k;Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;)V

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/download/app/e;->I(Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;)V

    new-instance v0, Lcom/huawei/openalliance/ad/download/app/n;

    invoke-direct {v0, p1}, Lcom/huawei/openalliance/ad/download/app/n;-><init>(Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;)V

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/download/app/n;->Code()V

    :cond_16
    return-void
.end method

.method public bridge synthetic onAppUnInstalled(Lcom/huawei/openalliance/ad/download/DownloadTask;)V
    .registers 2
    .annotation build Lcom/huawei/hms/ads/annotation/AllApi;
    .end annotation

    check-cast p1, Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/download/app/e;->onAppUnInstalled(Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;)V

    return-void
.end method

.method public onAppUnInstalled(Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;)V
    .registers 5
    .annotation build Lcom/huawei/hms/ads/annotation/AllApi;
    .end annotation

    if-eqz p1, :cond_2f

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;->L()Lcom/huawei/openalliance/ad/inter/data/AppInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/AppInfo;->Code()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/download/app/e;->V(Ljava/lang/String;)Ljava/util/Set;

    move-result-object v1

    if-eqz v1, :cond_2a

    invoke-interface {v1}, Ljava/util/Set;->size()I

    move-result v2

    if-lez v2, :cond_2a

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1a
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2a

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/huawei/openalliance/ad/download/g;

    invoke-interface {v2, v0}, Lcom/huawei/openalliance/ad/download/g;->I(Ljava/lang/String;)V

    goto :goto_1a

    :cond_2a
    sget-object v0, Lcom/huawei/openalliance/ad/download/app/k;->Code:Lcom/huawei/openalliance/ad/download/app/k;

    invoke-direct {p0, v0, p1}, Lcom/huawei/openalliance/ad/download/app/e;->Code(Lcom/huawei/openalliance/ad/download/app/k;Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;)V

    :cond_2f
    return-void
.end method

.method public bridge synthetic onDownloadDeleted(Lcom/huawei/openalliance/ad/download/DownloadTask;)V
    .registers 2
    .annotation build Lcom/huawei/hms/ads/annotation/AllApi;
    .end annotation

    check-cast p1, Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/download/app/e;->onDownloadDeleted(Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;)V

    return-void
.end method

.method public onDownloadDeleted(Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;)V
    .registers 4
    .annotation build Lcom/huawei/hms/ads/annotation/AllApi;
    .end annotation

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/download/DownloadTask;->I(I)V

    const-wide/16 v0, 0x0

    invoke-virtual {p1, v0, v1}, Lcom/huawei/openalliance/ad/download/DownloadTask;->V(J)V

    const/4 v0, 0x4

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/download/DownloadTask;->Code(I)V

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/download/app/e;->I(Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;)V

    sget-object v0, Lcom/huawei/openalliance/ad/download/app/k;->F:Lcom/huawei/openalliance/ad/download/app/k;

    invoke-direct {p0, v0, p1}, Lcom/huawei/openalliance/ad/download/app/e;->Code(Lcom/huawei/openalliance/ad/download/app/k;Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;)V

    return-void
.end method

.method public bridge synthetic onDownloadFail(Lcom/huawei/openalliance/ad/download/DownloadTask;)V
    .registers 2
    .annotation build Lcom/huawei/hms/ads/annotation/AllApi;
    .end annotation

    check-cast p1, Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/download/app/e;->onDownloadFail(Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;)V

    return-void
.end method

.method public onDownloadFail(Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;)V
    .registers 3
    .annotation build Lcom/huawei/hms/ads/annotation/AllApi;
    .end annotation

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/download/app/e;->Code(Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;)Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    :cond_7
    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/download/app/e;->I(Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;)V

    sget-object v0, Lcom/huawei/openalliance/ad/download/app/k;->F:Lcom/huawei/openalliance/ad/download/app/k;

    invoke-direct {p0, v0, p1}, Lcom/huawei/openalliance/ad/download/app/e;->Code(Lcom/huawei/openalliance/ad/download/app/k;Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;)V

    return-void
.end method

.method public bridge synthetic onDownloadPaused(Lcom/huawei/openalliance/ad/download/DownloadTask;)V
    .registers 2
    .annotation build Lcom/huawei/hms/ads/annotation/AllApi;
    .end annotation

    check-cast p1, Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/download/app/e;->onDownloadPaused(Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;)V

    return-void
.end method

.method public onDownloadPaused(Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;)V
    .registers 3
    .annotation build Lcom/huawei/hms/ads/annotation/AllApi;
    .end annotation

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/download/app/e;->I(Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;)V

    sget-object v0, Lcom/huawei/openalliance/ad/download/app/k;->B:Lcom/huawei/openalliance/ad/download/app/k;

    invoke-direct {p0, v0, p1}, Lcom/huawei/openalliance/ad/download/app/e;->Code(Lcom/huawei/openalliance/ad/download/app/k;Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;)V

    return-void
.end method

.method public bridge synthetic onDownloadProgress(Lcom/huawei/openalliance/ad/download/DownloadTask;)V
    .registers 2
    .annotation build Lcom/huawei/hms/ads/annotation/AllApi;
    .end annotation

    check-cast p1, Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/download/app/e;->onDownloadProgress(Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;)V

    return-void
.end method

.method public onDownloadProgress(Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;)V
    .registers 5
    .annotation build Lcom/huawei/hms/ads/annotation/AllApi;
    .end annotation

    iget-object v0, p0, Lcom/huawei/openalliance/ad/download/app/e;->Z:Lcom/huawei/openalliance/ad/inter/listeners/AppDownloadListener;

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-nez v0, :cond_8

    const/4 v0, 0x1

    goto :goto_9

    :cond_8
    const/4 v0, 0x0

    :goto_9
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    new-array v2, v2, [Ljava/lang/Object;

    aput-object v0, v2, v1

    const-string v0, "ApDnDe"

    const-string v1, "onDownloadProgress: %s"

    invoke-static {v0, v1, v2}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/download/app/e;->V(Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/download/app/e;->Z:Lcom/huawei/openalliance/ad/inter/listeners/AppDownloadListener;

    if-eqz v0, :cond_2a

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;->L()Lcom/huawei/openalliance/ad/inter/data/AppInfo;

    move-result-object v1

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/download/DownloadTask;->S()I

    move-result p1

    invoke-interface {v0, v1, p1}, Lcom/huawei/openalliance/ad/inter/listeners/AppDownloadListener;->Code(Lcom/huawei/openalliance/ad/inter/data/AppInfo;I)V

    :cond_2a
    return-void
.end method

.method public bridge synthetic onDownloadResumed(Lcom/huawei/openalliance/ad/download/DownloadTask;)V
    .registers 2
    .annotation build Lcom/huawei/hms/ads/annotation/AllApi;
    .end annotation

    check-cast p1, Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/download/app/e;->onDownloadResumed(Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;)V

    return-void
.end method

.method public onDownloadResumed(Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;)V
    .registers 3
    .annotation build Lcom/huawei/hms/ads/annotation/AllApi;
    .end annotation

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/download/app/e;->I(Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;)V

    sget-object v0, Lcom/huawei/openalliance/ad/download/app/k;->C:Lcom/huawei/openalliance/ad/download/app/k;

    invoke-direct {p0, v0, p1}, Lcom/huawei/openalliance/ad/download/app/e;->Code(Lcom/huawei/openalliance/ad/download/app/k;Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;)V

    return-void
.end method

.method public bridge synthetic onDownloadStart(Lcom/huawei/openalliance/ad/download/DownloadTask;)V
    .registers 2
    .annotation build Lcom/huawei/hms/ads/annotation/AllApi;
    .end annotation

    check-cast p1, Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/download/app/e;->onDownloadStart(Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;)V

    return-void
.end method

.method public onDownloadStart(Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;)V
    .registers 3
    .annotation build Lcom/huawei/hms/ads/annotation/AllApi;
    .end annotation

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/download/app/e;->I(Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;)V

    sget-object v0, Lcom/huawei/openalliance/ad/download/app/k;->Z:Lcom/huawei/openalliance/ad/download/app/k;

    invoke-direct {p0, v0, p1}, Lcom/huawei/openalliance/ad/download/app/e;->Code(Lcom/huawei/openalliance/ad/download/app/k;Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;)V

    return-void
.end method

.method public bridge synthetic onDownloadSuccess(Lcom/huawei/openalliance/ad/download/DownloadTask;)V
    .registers 2
    .annotation build Lcom/huawei/hms/ads/annotation/AllApi;
    .end annotation

    check-cast p1, Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/download/app/e;->onDownloadSuccess(Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;)V

    return-void
.end method

.method public onDownloadSuccess(Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;)V
    .registers 3
    .annotation build Lcom/huawei/hms/ads/annotation/AllApi;
    .end annotation

    sget-object v0, Lcom/huawei/openalliance/ad/download/app/k;->S:Lcom/huawei/openalliance/ad/download/app/k;

    invoke-direct {p0, v0, p1}, Lcom/huawei/openalliance/ad/download/app/e;->Code(Lcom/huawei/openalliance/ad/download/app/k;Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;)V

    return-void
.end method

.method public bridge synthetic onDownloadWaiting(Lcom/huawei/openalliance/ad/download/DownloadTask;)V
    .registers 2
    .annotation build Lcom/huawei/hms/ads/annotation/AllApi;
    .end annotation

    check-cast p1, Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/download/app/e;->onDownloadWaiting(Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;)V

    return-void
.end method

.method public onDownloadWaiting(Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;)V
    .registers 3
    .annotation build Lcom/huawei/hms/ads/annotation/AllApi;
    .end annotation

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/download/app/e;->I(Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;)V

    sget-object v0, Lcom/huawei/openalliance/ad/download/app/k;->I:Lcom/huawei/openalliance/ad/download/app/k;

    invoke-direct {p0, v0, p1}, Lcom/huawei/openalliance/ad/download/app/e;->Code(Lcom/huawei/openalliance/ad/download/app/k;Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;)V

    return-void
.end method

.method public onMessageNotify(Ljava/lang/String;Landroid/content/Intent;)V
    .registers 6

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const-string v1, "ApDnDe"

    if-nez v0, :cond_1e

    if-nez p2, :cond_b

    goto :goto_1e

    :cond_b
    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v0, v2

    const-string p1, "onMessageNotify msgName:%s"

    invoke-static {v1, p1, v0}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/download/app/e;->C:Landroid/content/BroadcastReceiver;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/download/app/e;->V:Landroid/content/Context;

    invoke-virtual {p1, v0, p2}, Landroid/content/BroadcastReceiver;->onReceive(Landroid/content/Context;Landroid/content/Intent;)V

    return-void

    :cond_1e
    :goto_1e
    const-string p1, "msgName or msgData is empty!"

    invoke-static {v1, p1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public bridge synthetic onSilentInstallFailed(Lcom/huawei/openalliance/ad/download/DownloadTask;)V
    .registers 2
    .annotation build Lcom/huawei/hms/ads/annotation/AllApi;
    .end annotation

    check-cast p1, Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/download/app/e;->onSilentInstallFailed(Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;)V

    return-void
.end method

.method public onSilentInstallFailed(Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;)V
    .registers 6
    .annotation build Lcom/huawei/hms/ads/annotation/AllApi;
    .end annotation

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;->n()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v1, 0x1

    new-array v2, v1, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v0, v2, v3

    const-string v0, "ApDnDe"

    const-string v3, "install apk failed, reason: %s"

    invoke-static {v0, v3, v2}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;->n()I

    move-result v0

    if-ne v0, v1, :cond_1c

    goto :goto_23

    :cond_1c
    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/download/app/e;->Code(Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;)Z

    move-result v0

    if-eqz v0, :cond_23

    return-void

    :cond_23
    :goto_23
    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/download/app/e;->I(Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/download/DownloadTask;->B()I

    move-result v0

    const/4 v1, 0x4

    if-ne v0, v1, :cond_33

    sget-object v0, Lcom/huawei/openalliance/ad/download/app/k;->Code:Lcom/huawei/openalliance/ad/download/app/k;

    :goto_2f
    invoke-direct {p0, v0, p1}, Lcom/huawei/openalliance/ad/download/app/e;->Code(Lcom/huawei/openalliance/ad/download/app/k;Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;)V

    return-void

    :cond_33
    sget-object v0, Lcom/huawei/openalliance/ad/download/app/k;->L:Lcom/huawei/openalliance/ad/download/app/k;

    goto :goto_2f
.end method

.method public bridge synthetic onSilentInstallStart(Lcom/huawei/openalliance/ad/download/DownloadTask;)V
    .registers 2
    .annotation build Lcom/huawei/hms/ads/annotation/AllApi;
    .end annotation

    check-cast p1, Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/download/app/e;->onSilentInstallStart(Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;)V

    return-void
.end method

.method public onSilentInstallStart(Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;)V
    .registers 3
    .annotation build Lcom/huawei/hms/ads/annotation/AllApi;
    .end annotation

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/download/app/e;->I(Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;)V

    sget-object v0, Lcom/huawei/openalliance/ad/download/app/k;->D:Lcom/huawei/openalliance/ad/download/app/k;

    invoke-direct {p0, v0, p1}, Lcom/huawei/openalliance/ad/download/app/e;->Code(Lcom/huawei/openalliance/ad/download/app/k;Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;)V

    return-void
.end method

.method public bridge synthetic onSilentInstallSuccess(Lcom/huawei/openalliance/ad/download/DownloadTask;)V
    .registers 2
    .annotation build Lcom/huawei/hms/ads/annotation/AllApi;
    .end annotation

    check-cast p1, Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/download/app/e;->onSilentInstallSuccess(Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;)V

    return-void
.end method

.method public onSilentInstallSuccess(Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;)V
    .registers 3
    .annotation build Lcom/huawei/hms/ads/annotation/AllApi;
    .end annotation

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/download/app/e;->I(Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;)V

    sget-object v0, Lcom/huawei/openalliance/ad/download/app/k;->a:Lcom/huawei/openalliance/ad/download/app/k;

    invoke-direct {p0, v0, p1}, Lcom/huawei/openalliance/ad/download/app/e;->Code(Lcom/huawei/openalliance/ad/download/app/k;Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;)V

    return-void
.end method

.method public bridge synthetic onSystemInstallStart(Lcom/huawei/openalliance/ad/download/DownloadTask;)V
    .registers 2
    .annotation build Lcom/huawei/hms/ads/annotation/AllApi;
    .end annotation

    check-cast p1, Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/download/app/e;->onSystemInstallStart(Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;)V

    return-void
.end method

.method public onSystemInstallStart(Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;)V
    .registers 3
    .annotation build Lcom/huawei/hms/ads/annotation/AllApi;
    .end annotation

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/download/app/e;->I(Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;)V

    sget-object v0, Lcom/huawei/openalliance/ad/download/app/k;->L:Lcom/huawei/openalliance/ad/download/app/k;

    invoke-direct {p0, v0, p1}, Lcom/huawei/openalliance/ad/download/app/e;->Code(Lcom/huawei/openalliance/ad/download/app/k;Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.download.app.e.AnonymousClass1 (com.huawei.openalliance.ad.download.app.e$1)
.class Lcom/huawei/openalliance/ad/download/app/e$1;
.super Landroid/content/BroadcastReceiver;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/download/app/e;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/download/app/e;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/download/app/e$1;->Code:Lcom/huawei/openalliance/ad/download/app/e;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 3

    if-nez p2, :cond_3

    return-void

    :cond_3
    new-instance p1, Lcom/huawei/openalliance/ad/download/app/e$1$1;

    invoke-direct {p1, p0, p2}, Lcom/huawei/openalliance/ad/download/app/e$1$1;-><init>(Lcom/huawei/openalliance/ad/download/app/e$1;Landroid/content/Intent;)V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/utils/g;->I(Ljava/lang/Runnable;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.download.app.e.AnonymousClass1.RunnableC01401 (com.huawei.openalliance.ad.download.app.e$1$1)
.class Lcom/huawei/openalliance/ad/download/app/e$1$1;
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

.field final synthetic V:Lcom/huawei/openalliance/ad/download/app/e$1;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/download/app/e$1;Landroid/content/Intent;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/download/app/e$1$1;->V:Lcom/huawei/openalliance/ad/download/app/e$1;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/download/app/e$1$1;->Code:Landroid/content/Intent;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 7

    const-string v0, "appRe "

    const-string v1, "ApDnDe"

    :try_start_4
    iget-object v2, p0, Lcom/huawei/openalliance/ad/download/app/e$1$1;->Code:Landroid/content/Intent;

    invoke-virtual {v2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v2

    const-string v3, "appRe action: %s"

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/Object;

    const/4 v5, 0x0

    aput-object v2, v4, v5

    invoke-static {v1, v3, v4}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v3, p0, Lcom/huawei/openalliance/ad/download/app/e$1$1;->V:Lcom/huawei/openalliance/ad/download/app/e$1;

    iget-object v3, v3, Lcom/huawei/openalliance/ad/download/app/e$1;->Code:Lcom/huawei/openalliance/ad/download/app/e;

    iget-object v4, p0, Lcom/huawei/openalliance/ad/download/app/e$1$1;->Code:Landroid/content/Intent;

    invoke-static {v3, v4, v2}, Lcom/huawei/openalliance/ad/download/app/e;->Code(Lcom/huawei/openalliance/ad/download/app/e;Landroid/content/Intent;Ljava/lang/String;)V
    :try_end_1e
    .catch Ljava/lang/IllegalStateException; {:try_start_4 .. :try_end_1e} :catch_21
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_1e} :catch_1f

    return-void

    :catch_1f
    move-exception v2

    goto :goto_22

    :catch_21
    move-exception v2

    :goto_22
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.download.app.e.AnonymousClass2 (com.huawei.openalliance.ad.download.app.e$2)
.class Lcom/huawei/openalliance/ad/download/app/e$2;
.super Landroid/content/BroadcastReceiver;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/download/app/e;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/download/app/e;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/download/app/e$2;->Code:Lcom/huawei/openalliance/ad/download/app/e;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 10

    const-string v0, "itRe:"

    const-string v1, "ApDnDe"

    const-string v2, "itRe dataString is empty, "

    if-nez p2, :cond_a

    goto/16 :goto_b8

    :cond_a
    :try_start_a
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v3

    const-string v4, "itRe action: %s"

    const/4 v5, 0x1

    new-array v5, v5, [Ljava/lang/Object;

    const/4 v6, 0x0

    aput-object v3, v5, v6

    invoke-static {v1, v4, v5}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-virtual {p2}, Landroid/content/Intent;->getDataString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_38

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :catch_33
    move-exception p1

    goto/16 :goto_a9

    :catch_36
    move-exception p1

    goto :goto_a9

    :cond_38
    const/16 v2, 0x8

    invoke-virtual {v4, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    iget-object v4, p0, Lcom/huawei/openalliance/ad/download/app/e$2;->Code:Lcom/huawei/openalliance/ad/download/app/e;

    invoke-static {v4, v3, v2}, Lcom/huawei/openalliance/ad/download/app/e;->Code(Lcom/huawei/openalliance/ad/download/app/e;Ljava/lang/String;Ljava/lang/String;)V

    const-string v4, "android.intent.action.PACKAGE_ADDED"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_54

    new-instance p1, Lcom/huawei/openalliance/ad/download/app/e$2$1;

    invoke-direct {p1, p0, v2}, Lcom/huawei/openalliance/ad/download/app/e$2$1;-><init>(Lcom/huawei/openalliance/ad/download/app/e$2;Ljava/lang/String;)V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/utils/g;->I(Ljava/lang/Runnable;)V

    return-void

    :cond_54
    const-string v4, "android.intent.action.PACKAGE_REMOVED"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_7d

    iget-object p2, p0, Lcom/huawei/openalliance/ad/download/app/e$2;->Code:Lcom/huawei/openalliance/ad/download/app/e;

    invoke-virtual {p2, v2}, Lcom/huawei/openalliance/ad/download/app/e;->Code(Ljava/lang/String;)V

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p2

    if-eqz p2, :cond_6a

    const-string p1, "a bad removed intent"

    goto :goto_95

    :cond_6a
    invoke-static {p1}, Lcom/huawei/openalliance/ad/utils/f;->I(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_b8

    new-instance p1, Lcom/huawei/openalliance/ad/download/app/e$2$2;

    invoke-direct {p1, p0}, Lcom/huawei/openalliance/ad/download/app/e$2$2;-><init>(Lcom/huawei/openalliance/ad/download/app/e$2;)V

    :goto_79
    invoke-static {p1}, Lcom/huawei/openalliance/ad/utils/bd;->Code(Ljava/lang/Runnable;)V

    return-void

    :cond_7d
    const-string v2, "android.intent.action.PACKAGE_DATA_CLEARED"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_b8

    invoke-virtual {p2}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p2

    invoke-virtual {p2}, Landroid/net/Uri;->getSchemeSpecificPart()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_99

    const-string p1, "a bad intent"

    :goto_95
    invoke-static {v1, p1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_99
    invoke-static {p1}, Lcom/huawei/openalliance/ad/utils/f;->I(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_b8

    new-instance p1, Lcom/huawei/openalliance/ad/download/app/e$2$3;

    invoke-direct {p1, p0}, Lcom/huawei/openalliance/ad/download/app/e$2$3;-><init>(Lcom/huawei/openalliance/ad/download/app/e$2;)V
    :try_end_a8
    .catch Ljava/lang/IllegalStateException; {:try_start_a .. :try_end_a8} :catch_36
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_a8} :catch_33

    goto :goto_79

    :goto_a9
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    :cond_b8
    :goto_b8
    return-void
.end method

###### Class com.huawei.openalliance.ad.download.app.e.AnonymousClass2.AnonymousClass1 (com.huawei.openalliance.ad.download.app.e$2$1)
.class Lcom/huawei/openalliance/ad/download/app/e$2$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Ljava/lang/String;

.field final synthetic V:Lcom/huawei/openalliance/ad/download/app/e$2;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/download/app/e$2;Ljava/lang/String;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/download/app/e$2$1;->V:Lcom/huawei/openalliance/ad/download/app/e$2;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/download/app/e$2$1;->Code:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    invoke-static {}, Lcom/huawei/openalliance/ad/download/app/g;->I()Lcom/huawei/openalliance/ad/download/app/g;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/download/app/e$2$1;->Code:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/download/app/g;->V(Ljava/lang/String;)Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/download/app/e$2$1;->V:Lcom/huawei/openalliance/ad/download/app/e$2;

    iget-object v1, v1, Lcom/huawei/openalliance/ad/download/app/e$2;->Code:Lcom/huawei/openalliance/ad/download/app/e;

    invoke-virtual {v1, v0}, Lcom/huawei/openalliance/ad/download/app/e;->onAppInstalled(Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.download.app.e.AnonymousClass2.RunnableC01412 (com.huawei.openalliance.ad.download.app.e$2$2)
.class Lcom/huawei/openalliance/ad/download/app/e$2$2;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/download/app/e$2;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/download/app/e$2;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/download/app/e$2$2;->Code:Lcom/huawei/openalliance/ad/download/app/e$2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    invoke-static {}, Lcom/huawei/openalliance/ad/download/app/g;->I()Lcom/huawei/openalliance/ad/download/app/g;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/download/b;->V()V

    return-void
.end method

###### Class com.huawei.openalliance.ad.download.app.e.AnonymousClass2.AnonymousClass3 (com.huawei.openalliance.ad.download.app.e$2$3)
.class Lcom/huawei/openalliance/ad/download/app/e$2$3;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/download/app/e$2;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/download/app/e$2;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/download/app/e$2$3;->Code:Lcom/huawei/openalliance/ad/download/app/e$2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    invoke-static {}, Lcom/huawei/openalliance/ad/download/app/g;->I()Lcom/huawei/openalliance/ad/download/app/g;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/download/b;->V()V

    return-void
.end method
