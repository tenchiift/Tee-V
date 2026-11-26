###### Class com.huawei.openalliance.ad.ppskit.download.app.m (com.huawei.openalliance.ad.ppskit.download.app.m)
.class public Lcom/huawei/openalliance/ad/ppskit/download/app/m;
.super Ljava/lang/Object;


# static fields
.field private static final a:Ljava/lang/String; = "GPDownloadManager"

.field private static final b:I = 0xdbba0

.field private static final c:[B

.field private static final d:[B

.field private static e:Lcom/huawei/openalliance/ad/ppskit/download/app/m;


# instance fields
.field private f:Landroid/content/Context;

.field private g:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;",
            ">;"
        }
    .end annotation
.end field

.field private h:Landroid/content/BroadcastReceiver;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    const/4 v0, 0x0

    new-array v1, v0, [B

    sput-object v1, Lcom/huawei/openalliance/ad/ppskit/download/app/m;->c:[B

    new-array v0, v0, [B

    sput-object v0, Lcom/huawei/openalliance/ad/ppskit/download/app/m;->d:[B

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lj$/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Lj$/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/m;->g:Ljava/util/Map;

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/download/app/m$1;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/download/app/m$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/download/app/m;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/m;->h:Landroid/content/BroadcastReceiver;

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/m;->f:Landroid/content/Context;

    new-instance p1, Landroid/content/IntentFilter;

    const-string v0, "android.intent.action.PACKAGE_ADDED"

    invoke-direct {p1, v0}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    const-string v0, "package"

    invoke-virtual {p1, v0}, Landroid/content/IntentFilter;->addDataScheme(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/m;->f:Landroid/content/Context;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/m;->h:Landroid/content/BroadcastReceiver;

    invoke-virtual {v0, v1, p1}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    return-void
.end method

.method public static a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/download/app/m;
    .registers 3

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/download/app/m;->c:[B

    monitor-enter v0

    :try_start_3
    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/download/app/m;->e:Lcom/huawei/openalliance/ad/ppskit/download/app/m;

    if-nez v1, :cond_11

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/download/app/m;

    invoke-direct {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/download/app/m;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/huawei/openalliance/ad/ppskit/download/app/m;->e:Lcom/huawei/openalliance/ad/ppskit/download/app/m;

    goto :goto_11

    :catchall_f
    move-exception p0

    goto :goto_15

    :cond_11
    :goto_11
    sget-object p0, Lcom/huawei/openalliance/ad/ppskit/download/app/m;->e:Lcom/huawei/openalliance/ad/ppskit/download/app/m;

    monitor-exit v0

    return-object p0

    :goto_15
    monitor-exit v0
    :try_end_16
    .catchall {:try_start_3 .. :try_end_16} :catchall_f

    throw p0
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/download/app/m;Ljava/lang/String;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/download/app/m;->a(Ljava/lang/String;)V

    return-void
.end method

.method private a(Ljava/lang/String;)V
    .registers 14

    const-string v0, "GPDownloadManager"

    const-string v1, "dealWithAdd"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/download/app/m;->d:[B

    monitor-enter v1

    :try_start_a
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/m;->g:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7e

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/m;->g:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/m;->g:Ljava/util/Map;

    invoke-interface {v2, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    const-string p1, "GPDownloadManager"

    const-string v2, "task size after remove: %s"

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/m;->g:Ljava/util/Map;

    invoke-interface {v3}, Ljava/util/Map;->size()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/Object;

    const/4 v5, 0x0

    aput-object v3, v4, v5

    invoke-static {p1, v2, v4}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;->R()Lcom/huawei/openalliance/ad/ppskit/ve;

    move-result-object v6

    if-eqz v6, :cond_7e

    invoke-interface {v6}, Lcom/huawei/openalliance/ad/ppskit/ve;->a()Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    move-result-object p1

    if-eqz p1, :cond_7e

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->P()Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    move-result-object v2

    if-nez v2, :cond_49

    goto :goto_7e

    :cond_49
    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;->S()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;->V()Ljava/lang/Integer;

    move-result-object v8

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->O()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->P()Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    move-result-object v2

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->m()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;->Y()Ljava/lang/String;

    move-result-object v11

    invoke-interface/range {v6 .. v11}, Lcom/huawei/openalliance/ad/ppskit/ve;->a(Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/ao;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/m;->f:Landroid/content/Context;

    invoke-direct {v0, v2}, Lcom/huawei/openalliance/ad/ppskit/ao;-><init>(Landroid/content/Context;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->P()Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    move-result-object v2

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->m()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, p1, v2}, Lcom/huawei/openalliance/ad/ppskit/ao;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/lang/String;)V

    goto :goto_7e

    :catchall_7b
    move-exception v0

    move-object p1, v0

    goto :goto_80

    :cond_7e
    :goto_7e
    monitor-exit v1

    return-void

    :goto_80
    monitor-exit v1
    :try_end_81
    .catchall {:try_start_a .. :try_end_81} :catchall_7b

    throw p1
.end method


# virtual methods
.method public a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;)V
    .registers 14

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/download/app/m;->d:[B

    monitor-enter v0

    :try_start_3
    const-string v1, "GPDownloadManager"

    const-string v2, "task size before: %s"

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/m;->g:Ljava/util/Map;

    invoke-interface {v3}, Ljava/util/Map;->size()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v4, 0x1

    new-array v5, v4, [Ljava/lang/Object;

    const/4 v6, 0x0

    aput-object v3, v5, v6

    invoke-static {v1, v2, v5}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    new-instance v1, Lj$/util/concurrent/ConcurrentHashMap;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/m;->g:Ljava/util/Map;

    invoke-direct {v1, v2}, Lj$/util/concurrent/ConcurrentHashMap;-><init>(Ljava/util/Map;)V

    invoke-virtual {v1}, Lj$/util/concurrent/ConcurrentHashMap;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_29
    :goto_29
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const/4 v3, 0x2

    if-eqz v2, :cond_77

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    const-string v5, "GPDownloadManager"

    const-string v7, "entry key: %s time: %s"

    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v8

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;

    invoke-virtual {v9}, Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;->ak()J

    move-result-wide v9

    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    new-array v3, v3, [Ljava/lang/Object;

    aput-object v8, v3, v6

    aput-object v9, v3, v4

    invoke-static {v5, v7, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;

    invoke-virtual {v3}, Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;->ak()J

    move-result-wide v9

    sub-long/2addr v7, v9

    const-wide/32 v9, 0xdbba0

    cmp-long v3, v7, v9

    if-lez v3, :cond_29

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/m;->g:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    invoke-interface {v3, v2}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_29

    :catchall_75
    move-exception p1

    goto :goto_b2

    :cond_77
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/m;->g:Ljava/util/Map;

    invoke-interface {v1, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string p2, "GPDownloadManager"

    const-string v1, "task size after: %s, packageName: %s time: %s"

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/m;->g:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->size()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iget-object v5, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/m;->g:Ljava/util/Map;

    invoke-interface {v5, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    if-eqz v5, :cond_a3

    iget-object v5, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/m;->g:Ljava/util/Map;

    invoke-interface {v5, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;

    invoke-virtual {v5}, Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;->ak()J

    move-result-wide v7

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    goto :goto_a4

    :cond_a3
    const/4 v5, 0x0

    :goto_a4
    const/4 v7, 0x3

    new-array v7, v7, [Ljava/lang/Object;

    aput-object v2, v7, v6

    aput-object p1, v7, v4

    aput-object v5, v7, v3

    invoke-static {p2, v1, v7}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    monitor-exit v0

    return-void

    :goto_b2
    monitor-exit v0
    :try_end_b3
    .catchall {:try_start_3 .. :try_end_b3} :catchall_75

    throw p1
.end method

###### Class com.huawei.openalliance.ad.ppskit.download.app.m.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.download.app.m$1)
.class Lcom/huawei/openalliance/ad/ppskit/download/app/m$1;
.super Landroid/content/BroadcastReceiver;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/download/app/m;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/download/app/m;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/m$1;->a:Lcom/huawei/openalliance/ad/ppskit/download/app/m;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 5

    if-nez p2, :cond_3

    goto :goto_2f

    :cond_3
    invoke-virtual {p2}, Landroid/content/Intent;->getDataString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const-string v1, "GPDownloadManager"

    if-eqz v0, :cond_15

    const-string p1, "itRer dataString is empty"

    invoke-static {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_15
    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    :try_start_1b
    const-string v0, "android.intent.action.PACKAGE_ADDED"

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_2f

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/m$1;->a:Lcom/huawei/openalliance/ad/ppskit/download/app/m;

    invoke-static {p2, p1}, Lcom/huawei/openalliance/ad/ppskit/download/app/m;->a(Lcom/huawei/openalliance/ad/ppskit/download/app/m;Ljava/lang/String;)V
    :try_end_2c
    .catchall {:try_start_1b .. :try_end_2c} :catchall_2d

    return-void

    :catchall_2d
    move-exception p1

    goto :goto_30

    :cond_2f
    :goto_2f
    return-void

    :goto_30
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x1

    new-array p2, p2, [Ljava/lang/Object;

    const/4 v0, 0x0

    aput-object p1, p2, v0

    const-string p1, "itRer: %s"

    invoke-static {v1, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method
