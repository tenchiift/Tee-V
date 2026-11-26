###### Class com.huawei.openalliance.ad.ppskit.download.app.g (com.huawei.openalliance.ad.ppskit.download.app.g)
.class public Lcom/huawei/openalliance/ad/ppskit/download/app/g;
.super Lcom/huawei/openalliance/ad/ppskit/download/e;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/download/o;
.implements Lcom/huawei/openalliance/ad/ppskit/download/p;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/huawei/openalliance/ad/ppskit/download/e<",
        "Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;",
        ">;",
        "Lcom/huawei/openalliance/ad/ppskit/download/o<",
        "Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;",
        ">;",
        "Lcom/huawei/openalliance/ad/ppskit/download/p<",
        "Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;",
        ">;"
    }
.end annotation


# static fields
.field private static final i:Ljava/lang/String; = "AppDownloadManager"

.field private static final j:Ljava/lang/String; = "tmp"

.field private static final k:Ljava/lang/String; = ".apk"

.field private static final l:[B

.field private static m:Lcom/huawei/openalliance/ad/ppskit/download/app/g;


# instance fields
.field g:Lcom/huawei/openalliance/ad/ppskit/download/n;

.field h:Lcom/huawei/openalliance/ad/ppskit/download/q;

.field private n:Lcom/huawei/openalliance/ad/ppskit/download/app/e;

.field private o:Lcom/huawei/openalliance/ad/ppskit/download/app/g$a;

.field private p:Landroid/content/BroadcastReceiver;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/4 v0, 0x0

    new-array v0, v0, [B

    sput-object v0, Lcom/huawei/openalliance/ad/ppskit/download/app/g;->l:[B

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;)V
    .registers 7

    const-string v0, "AppDownloadManager"

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/download/e;-><init>(Landroid/content/Context;)V

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/download/app/g$4;

    invoke-direct {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/download/app/g$4;-><init>(Lcom/huawei/openalliance/ad/ppskit/download/app/g;)V

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/g;->p:Landroid/content/BroadcastReceiver;

    :try_start_c
    invoke-super {p0}, Lcom/huawei/openalliance/ad/ppskit/download/e;->a()V

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/download/app/e;

    invoke-direct {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/download/app/e;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/g;->n:Lcom/huawei/openalliance/ad/ppskit/download/app/e;

    invoke-super {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/download/e;->a(Lcom/huawei/openalliance/ad/ppskit/download/d;)V

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/download/app/g$1;

    invoke-direct {v1, p0, p1}, Lcom/huawei/openalliance/ad/ppskit/download/app/g$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/download/app/g;Landroid/content/Context;)V

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->d(Ljava/lang/Runnable;)V

    const-string v1, " init AppDownloadManager process:%s"

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->e()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object v2, v3, v4

    invoke-static {v0, v1, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x18

    if-ge v1, v2, :cond_4d

    new-instance v1, Landroid/content/IntentFilter;

    const-string v2, "android.net.conn.CONNECTIVITY_CHANGE"

    invoke-direct {v1, v2}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    const-string v2, "android.net.wifi.WIFI_STATE_CHANGED"

    invoke-virtual {v1, v2}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v2, "android.net.wifi.STATE_CHANGE"

    invoke-virtual {v1, v2}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/g;->p:Landroid/content/BroadcastReceiver;

    invoke-virtual {p1, v2, v1}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    return-void

    :cond_4d
    new-instance p1, Lcom/huawei/openalliance/ad/ppskit/download/app/g$a;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/download/e;->b:Landroid/content/Context;

    invoke-direct {p1, p0, v1}, Lcom/huawei/openalliance/ad/ppskit/download/app/g$a;-><init>(Lcom/huawei/openalliance/ad/ppskit/download/app/g;Landroid/content/Context;)V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/g;->o:Lcom/huawei/openalliance/ad/ppskit/download/app/g$a;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/download/app/g$a;->a()V
    :try_end_59
    .catch Ljava/lang/IllegalStateException; {:try_start_c .. :try_end_59} :catch_60
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_59} :catch_5a

    return-void

    :catch_5a
    const-string p1, "init exception"

    :goto_5c
    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_63

    :catch_60
    const-string p1, "init IllegalStateException"

    goto :goto_5c

    :goto_63
    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/download/app/g;)Landroid/content/Context;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/download/e;->b:Landroid/content/Context;

    return-object p0
.end method

.method private a(Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;Ljava/io/File;Z)Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;
    .registers 5

    const/4 p1, 0x0

    return-object p1
.end method

.method public static a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/download/app/g;
    .registers 3

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/download/app/g;->l:[B

    monitor-enter v0

    :try_start_3
    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/download/app/g;->m:Lcom/huawei/openalliance/ad/ppskit/download/app/g;

    if-nez v1, :cond_11

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/download/app/g;

    invoke-direct {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/download/app/g;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/huawei/openalliance/ad/ppskit/download/app/g;->m:Lcom/huawei/openalliance/ad/ppskit/download/app/g;

    goto :goto_11

    :catchall_f
    move-exception p0

    goto :goto_15

    :cond_11
    :goto_11
    sget-object p0, Lcom/huawei/openalliance/ad/ppskit/download/app/g;->m:Lcom/huawei/openalliance/ad/ppskit/download/app/g;

    monitor-exit v0

    return-object p0

    :goto_15
    monitor-exit v0
    :try_end_16
    .catchall {:try_start_3 .. :try_end_16} :catchall_f

    throw p0
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/download/app/g;Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/download/e;->c:Ljava/lang/String;

    return-object p1
.end method

.method private a(Ljava/util/List;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;",
            ">;)V"
        }
    .end annotation

    return-void
.end method

.method private a(Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;I)Z
    .registers 3

    if-eqz p1, :cond_e

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->a(Ljava/lang/Integer;)Z

    move-result p1

    if-eqz p1, :cond_e

    const/4 p1, 0x1

    return p1

    :cond_e
    const/4 p1, 0x0

    return p1
.end method

.method private static a(Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;)Z
    .registers 7

    const/4 v0, 0x1

    if-eqz p0, :cond_5e

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_e

    goto :goto_5e

    :cond_e
    const/4 v1, 0x5

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    if-eqz p1, :cond_1f

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;->W()Ljava/lang/Integer;

    move-result-object v2

    if-eqz v2, :cond_1f

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;->W()Ljava/lang/Integer;

    move-result-object v1

    :cond_1f
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->h(I)Ljava/lang/String;

    move-result-object p1

    const-string v1, "5"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_5d

    const-string v1, "6"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5d

    const-string v1, "8"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_5d

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->getDownloadUrl()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_5c

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/download/app/g;->g(Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;)Z

    move-result p1

    if-nez p1, :cond_5c

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->getFileSize()J

    move-result-wide p0

    const-wide/16 v3, 0x0

    cmp-long v1, p0, v3

    if-gtz v1, :cond_5b

    goto :goto_5c

    :cond_5b
    return v2

    :cond_5c
    :goto_5c
    return v0

    :cond_5d
    return v2

    :cond_5e
    :goto_5e
    return v0
.end method

.method public static synthetic b(Lcom/huawei/openalliance/ad/ppskit/download/app/g;)Landroid/content/Context;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/download/e;->b:Landroid/content/Context;

    return-object p0
.end method

.method public static synthetic b(Landroid/content/Context;)Ljava/lang/String;
    .registers 1

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/download/app/g;->c(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static c(Landroid/content/Context;)Ljava/lang/String;
    .registers 4

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->f(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/db;->a(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object p0, Ljava/io/File;->separator:Ljava/lang/String;

    const-string v1, "pps"

    const-string v2, "apk"

    invoke-static {v0, p0, v1, p0, v2}, Landroidx/transition/j;->g(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic c(Lcom/huawei/openalliance/ad/ppskit/download/app/g;)V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/download/app/g;->j()V

    return-void
.end method

.method private static f(Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;)Z
    .registers 2

    const/4 v0, 0x0

    invoke-static {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/download/app/g;->a(Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;)Z

    move-result p0

    return p0
.end method

.method private static g(Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;)Z
    .registers 3

    const/4 v0, 0x1

    if-nez p0, :cond_4

    return v0

    :cond_4
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->isCheckSha256()Z

    move-result v1

    if-eqz v1, :cond_15

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->getSha256()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_15

    return v0

    :cond_15
    const/4 p0, 0x0

    return p0
.end method

.method private static h(Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;)Z
    .registers 1

    if-eqz p0, :cond_f

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->getPackageName()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_d

    goto :goto_f

    :cond_d
    const/4 p0, 0x0

    return p0

    :cond_f
    :goto_f
    const/4 p0, 0x1

    return p0
.end method

.method private i(Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;)Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;
    .registers 2

    const/4 p1, 0x0

    return-object p1
.end method

.method private j()V
    .registers 1

    return-void
.end method


# virtual methods
.method public synthetic a(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;
    .registers 2

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/download/app/g;->c(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;

    move-result-object p1

    return-object p1
.end method

.method public a(I)V
    .registers 2

    return-void
.end method

.method public bridge synthetic a(Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;I)V
    .registers 3

    check-cast p1, Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;

    invoke-virtual {p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/download/app/g;->a(Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;I)V

    return-void
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;I)V
    .registers 6

    if-nez p1, :cond_3

    return-void

    :cond_3
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;->A()Ljava/lang/String;

    move-result-object v0

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    const/4 v0, 0x1

    aput-object p2, v1, v0

    const-string p2, "AppDownloadManager"

    const-string v0, "onDownloadFailure task contentid: %s, errorCode: %s"

    invoke-static {p2, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/download/e;->j(Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;)V

    return-void
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/download/n;)V
    .registers 2

    return-void
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/download/q;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/g;->h:Lcom/huawei/openalliance/ad/ppskit/download/q;

    return-void
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;Lcom/huawei/openalliance/ad/ppskit/download/s;)V
    .registers 4

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/download/app/g;->f(Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;)Z

    move-result v0

    if-nez v0, :cond_f

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/g;->n:Lcom/huawei/openalliance/ad/ppskit/download/app/e;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->getPackageName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/download/app/e;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/download/s;)V

    :cond_f
    return-void
.end method

.method public a(Ljava/lang/String;ILjava/lang/String;)V
    .registers 4

    return-void
.end method

.method public a(Z)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/g;->n:Lcom/huawei/openalliance/ad/ppskit/download/app/e;

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/download/app/e;->a(Z)V

    return-void
.end method

.method public bridge synthetic a(Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;Z)Z
    .registers 3

    check-cast p1, Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;

    invoke-virtual {p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/download/app/g;->a(Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;Z)Z

    move-result p1

    return p1
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;)Z
    .registers 2

    const/4 p1, 0x0

    return p1
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;Z)Z
    .registers 3

    const/4 p1, 0x0

    return p1
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;)Z
    .registers 2

    const/4 p1, 0x0

    return p1
.end method

.method public synthetic a_(Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;)V
    .registers 2

    check-cast p1, Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/download/app/g;->o(Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;)V

    return-void
.end method

.method public synthetic a_(Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;I)V
    .registers 3

    check-cast p1, Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;

    invoke-virtual {p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/download/app/g;->b(Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;I)V

    return-void
.end method

.method public b()V
    .registers 5

    const-string v0, "AppDownloadManager"

    invoke-super {p0}, Lcom/huawei/openalliance/ad/ppskit/download/e;->b()V

    :try_start_5
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x18

    if-ge v1, v2, :cond_15

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/download/e;->b:Landroid/content/Context;

    if-eqz v3, :cond_15

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/g;->p:Landroid/content/BroadcastReceiver;

    invoke-virtual {v3, v1}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    return-void

    :cond_15
    if-lt v1, v2, :cond_28

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/g;->o:Lcom/huawei/openalliance/ad/ppskit/download/app/g$a;

    if-eqz v1, :cond_28

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/download/app/g$a;->b()V
    :try_end_1e
    .catch Ljava/lang/IllegalStateException; {:try_start_5 .. :try_end_1e} :catch_25
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_1e} :catch_1f

    return-void

    :catch_1f
    const-string v1, "unregisterReceiver exception"

    :goto_21
    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_28

    :catch_25
    const-string v1, "unregisterReceiver IllegalStateException"

    goto :goto_21

    :cond_28
    :goto_28
    return-void
.end method

.method public bridge synthetic b(Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;Z)V
    .registers 3

    check-cast p1, Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;

    invoke-virtual {p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/download/app/g;->b(Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;Z)V

    return-void
.end method

.method public b(Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/g;->n:Lcom/huawei/openalliance/ad/ppskit/download/app/e;

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/download/app/e;->h(Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;)V

    return-void
.end method

.method public b(Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;I)V
    .registers 3

    if-nez p1, :cond_3

    return-void

    :cond_3
    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/g;->n:Lcom/huawei/openalliance/ad/ppskit/download/app/e;

    invoke-virtual {p2, p1}, Lcom/huawei/openalliance/ad/ppskit/download/app/e;->l(Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;)V

    return-void
.end method

.method public b(Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;Z)V
    .registers 3

    if-nez p1, :cond_3

    return-void

    :cond_3
    invoke-virtual {p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/download/e;->d(Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;Z)V

    return-void
.end method

.method public b(Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;Lcom/huawei/openalliance/ad/ppskit/download/s;)V
    .registers 4

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/download/app/g;->f(Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;)Z

    move-result v0

    if-nez v0, :cond_f

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/g;->n:Lcom/huawei/openalliance/ad/ppskit/download/app/e;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->getPackageName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/download/app/e;->b(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/download/s;)V

    :cond_f
    return-void
.end method

.method public b(Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;)Z
    .registers 2

    const/4 p1, 0x0

    return p1
.end method

.method public synthetic b_(Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;)V
    .registers 2

    check-cast p1, Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/download/app/g;->n(Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;)V

    return-void
.end method

.method public c(Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;)Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;
    .registers 2

    const/4 p1, 0x0

    return-object p1
.end method

.method public c(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;
    .registers 2

    const/4 p1, 0x0

    return-object p1
.end method

.method public c(Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;)V
    .registers 2

    return-void
.end method

.method public synthetic c(Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;)Z
    .registers 2

    check-cast p1, Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/download/app/g;->a(Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;)Z

    move-result p1

    return p1
.end method

.method public synthetic c_(Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;)V
    .registers 2

    check-cast p1, Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/download/app/g;->m(Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;)V

    return-void
.end method

.method public d(Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;)Ljava/lang/String;
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/e;->c:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_15

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/download/app/g$2;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/download/app/g$2;-><init>(Lcom/huawei/openalliance/ad/ppskit/download/app/g;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dg;->b(Ljava/util/concurrent/Callable;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/e;->c:Ljava/lang/String;

    :cond_15
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/download/e;->c:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->getPackageName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ".apk"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public synthetic d(Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;)V
    .registers 2

    check-cast p1, Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/download/app/g;->g(Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;)V

    return-void
.end method

.method public d(Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/g;->n:Lcom/huawei/openalliance/ad/ppskit/download/app/e;

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/download/app/e;->j(Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;)V

    return-void
.end method

.method public synthetic d_(Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;)V
    .registers 2

    check-cast p1, Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/download/app/g;->l(Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;)V

    return-void
.end method

.method public e(Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;)Ljava/lang/String;
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/e;->c:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_15

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/download/app/g$3;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/download/app/g$3;-><init>(Lcom/huawei/openalliance/ad/ppskit/download/app/g;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dg;->b(Ljava/util/concurrent/Callable;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/e;->c:Ljava/lang/String;

    :cond_15
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/download/e;->c:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "tmp"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->getPackageName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ".apk"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public e(Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/g;->n:Lcom/huawei/openalliance/ad/ppskit/download/app/e;

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/download/app/e;->k(Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;)V

    return-void
.end method

.method public synthetic e_(Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;)V
    .registers 2

    check-cast p1, Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/download/app/g;->k(Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;)V

    return-void
.end method

.method public f(Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;)Z
    .registers 2

    const/4 p1, 0x0

    return p1
.end method

.method public synthetic f_(Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;)V
    .registers 2

    check-cast p1, Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/download/app/g;->j(Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;)V

    return-void
.end method

.method public g(Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;)V
    .registers 2

    return-void
.end method

.method public synthetic g_(Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;)V
    .registers 2

    check-cast p1, Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/download/app/g;->i(Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;)V

    return-void
.end method

.method public h()Lcom/huawei/openalliance/ad/ppskit/download/q;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/g;->h:Lcom/huawei/openalliance/ad/ppskit/download/q;

    return-object v0
.end method

.method public h(Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;)V
    .registers 2

    if-nez p1, :cond_3

    return-void

    :cond_3
    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/download/e;->e(Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;)V

    return-void
.end method

.method public synthetic h_(Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;)V
    .registers 2

    check-cast p1, Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/download/app/g;->h(Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;)V

    return-void
.end method

.method public i()Lcom/huawei/openalliance/ad/ppskit/download/n;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/g;->g:Lcom/huawei/openalliance/ad/ppskit/download/n;

    return-object v0
.end method

.method public i(Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;)V
    .registers 2

    return-void
.end method

.method public j(Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;)V
    .registers 2

    if-nez p1, :cond_3

    return-void

    :cond_3
    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/download/e;->g(Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;)V

    return-void
.end method

.method public synthetic k(Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;)V
    .registers 2

    check-cast p1, Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/download/app/g;->p(Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;)V

    return-void
.end method

.method public k(Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;)V
    .registers 3

    if-nez p1, :cond_3

    return-void

    :cond_3
    const/4 v0, 0x1

    invoke-virtual {p0, p1, v0}, Lcom/huawei/openalliance/ad/ppskit/download/e;->c(Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;Z)V

    return-void
.end method

.method public synthetic l(Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;)V
    .registers 2

    check-cast p1, Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/download/app/g;->d(Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;)V

    return-void
.end method

.method public l(Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;)V
    .registers 3

    if-nez p1, :cond_3

    return-void

    :cond_3
    const/4 v0, 0x1

    invoke-virtual {p0, p1, v0}, Lcom/huawei/openalliance/ad/ppskit/download/e;->a_(Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;Z)V

    return-void
.end method

.method public synthetic m(Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;)V
    .registers 2

    check-cast p1, Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/download/app/g;->e(Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;)V

    return-void
.end method

.method public m(Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;)V
    .registers 3

    if-nez p1, :cond_3

    return-void

    :cond_3
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->m()I

    move-result v0

    invoke-virtual {p0, p1, v0}, Lcom/huawei/openalliance/ad/ppskit/download/e;->b(Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;I)V

    return-void
.end method

.method public n(Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;)V
    .registers 3

    if-nez p1, :cond_3

    goto :goto_a

    :cond_3
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/e;->d:Lcom/huawei/openalliance/ad/ppskit/download/d;

    if-eqz v0, :cond_a

    invoke-interface {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/download/d;->e(Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;)V

    :cond_a
    :goto_a
    return-void
.end method

.method public o(Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;)V
    .registers 2

    if-nez p1, :cond_3

    return-void

    :cond_3
    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/download/app/g;->d(Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;)V

    return-void
.end method

.method public p(Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;)V
    .registers 3

    const-string p1, "AppDownloadManager"

    const-string v0, "onInstallSuccess"

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.download.app.g.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.download.app.g$1)
.class Lcom/huawei/openalliance/ad/ppskit/download/app/g$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Landroid/content/Context;

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/download/app/g;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/download/app/g;Landroid/content/Context;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/g$1;->b:Lcom/huawei/openalliance/ad/ppskit/download/app/g;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/g$1;->a:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/g$1;->b:Lcom/huawei/openalliance/ad/ppskit/download/app/g;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/g$1;->a:Landroid/content/Context;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/download/app/g;->b(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/download/app/g;->a(Lcom/huawei/openalliance/ad/ppskit/download/app/g;Ljava/lang/String;)Ljava/lang/String;

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.download.app.g.AnonymousClass2 (com.huawei.openalliance.ad.ppskit.download.app.g$2)
.class Lcom/huawei/openalliance/ad/ppskit/download/app/g$2;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/util/concurrent/Callable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/concurrent/Callable<",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/download/app/g;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/download/app/g;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/g$2;->a:Lcom/huawei/openalliance/ad/ppskit/download/app/g;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/g$2;->a:Lcom/huawei/openalliance/ad/ppskit/download/app/g;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/download/app/g;->a(Lcom/huawei/openalliance/ad/ppskit/download/app/g;)Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/download/app/g;->b(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public synthetic call()Ljava/lang/Object;
    .registers 2

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/download/app/g$2;->a()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class com.huawei.openalliance.ad.ppskit.download.app.g.AnonymousClass3 (com.huawei.openalliance.ad.ppskit.download.app.g$3)
.class Lcom/huawei/openalliance/ad/ppskit/download/app/g$3;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/util/concurrent/Callable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/concurrent/Callable<",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/download/app/g;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/download/app/g;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/g$3;->a:Lcom/huawei/openalliance/ad/ppskit/download/app/g;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/g$3;->a:Lcom/huawei/openalliance/ad/ppskit/download/app/g;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/download/app/g;->b(Lcom/huawei/openalliance/ad/ppskit/download/app/g;)Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/download/app/g;->b(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public synthetic call()Ljava/lang/Object;
    .registers 2

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/download/app/g$3;->a()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class com.huawei.openalliance.ad.ppskit.download.app.g.AnonymousClass4 (com.huawei.openalliance.ad.ppskit.download.app.g$4)
.class Lcom/huawei/openalliance/ad/ppskit/download/app/g$4;
.super Landroid/content/BroadcastReceiver;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/download/app/g;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/download/app/g;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/g$4;->a:Lcom/huawei/openalliance/ad/ppskit/download/app/g;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 6

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result v0

    const-string v1, "AppDownloadManager"

    if-eqz v0, :cond_17

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p2

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p2, v0, v2

    const-string p2, "netReceiver.onReceive, action:%s"

    invoke-static {v1, p2, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_17
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/handlers/af;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kl;

    move-result-object p2

    invoke-interface {p2}, Lcom/huawei/openalliance/ad/ppskit/kl;->c()Z

    move-result p2

    if-nez p2, :cond_2b

    const-string p1, "user info is not enabled"

    invoke-static {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_2b
    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/download/app/g$4$1;

    invoke-direct {p2, p0, p1}, Lcom/huawei/openalliance/ad/ppskit/download/app/g$4$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/download/app/g$4;Landroid/content/Context;)V

    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->e(Ljava/lang/Runnable;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.download.app.g.AnonymousClass4.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.download.app.g$4$1)
.class Lcom/huawei/openalliance/ad/ppskit/download/app/g$4$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Landroid/content/Context;

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/download/app/g$4;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/download/app/g$4;Landroid/content/Context;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/g$4$1;->b:Lcom/huawei/openalliance/ad/ppskit/download/app/g$4;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/g$4$1;->a:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/g$4$1;->a:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/cf;->e(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_18

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/g$4$1;->a:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/cf;->c(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_18

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/g$4$1;->b:Lcom/huawei/openalliance/ad/ppskit/download/app/g$4;

    iget-object v0, v0, Lcom/huawei/openalliance/ad/ppskit/download/app/g$4;->a:Lcom/huawei/openalliance/ad/ppskit/download/app/g;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/download/app/g;->c(Lcom/huawei/openalliance/ad/ppskit/download/app/g;)V

    return-void

    :cond_18
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/g$4$1;->a:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/cf;->e(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_2a

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/g$4$1;->a:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/cf;->c(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_29

    goto :goto_2a

    :cond_29
    return-void

    :cond_2a
    :goto_2a
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/g$4$1;->b:Lcom/huawei/openalliance/ad/ppskit/download/app/g$4;

    iget-object v0, v0, Lcom/huawei/openalliance/ad/ppskit/download/app/g$4;->a:Lcom/huawei/openalliance/ad/ppskit/download/app/g;

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/download/app/g;->a(I)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.download.app.g.a (com.huawei.openalliance.ad.ppskit.download.app.g$a)
.class Lcom/huawei/openalliance/ad/ppskit/download/app/g$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "a"
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/download/app/g;

.field private final b:Landroid/content/Context;

.field private c:Landroid/net/ConnectivityManager$NetworkCallback;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/download/app/g;Landroid/content/Context;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/g$a;->a:Lcom/huawei/openalliance/ad/ppskit/download/app/g;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance p1, Lcom/huawei/openalliance/ad/ppskit/download/app/g$a$1;

    invoke-direct {p1, p0}, Lcom/huawei/openalliance/ad/ppskit/download/app/g$a$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/download/app/g$a;)V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/g$a;->c:Landroid/net/ConnectivityManager$NetworkCallback;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/g$a;->b:Landroid/content/Context;

    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/download/app/g$a;)Landroid/content/Context;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/g$a;->b:Landroid/content/Context;

    return-object p0
.end method


# virtual methods
.method public a()V
    .registers 5

    :try_start_0
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/g$a;->b:Landroid/content/Context;

    const-string v1, "connectivity"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/ConnectivityManager;

    new-instance v1, Landroid/net/NetworkRequest$Builder;

    invoke-direct {v1}, Landroid/net/NetworkRequest$Builder;-><init>()V

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/net/NetworkRequest$Builder;->addTransportType(I)Landroid/net/NetworkRequest$Builder;

    move-result-object v2

    const/4 v3, 0x3

    invoke-virtual {v2, v3}, Landroid/net/NetworkRequest$Builder;->addTransportType(I)Landroid/net/NetworkRequest$Builder;

    move-result-object v2

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/net/NetworkRequest$Builder;->addTransportType(I)Landroid/net/NetworkRequest$Builder;

    invoke-virtual {v1}, Landroid/net/NetworkRequest$Builder;->build()Landroid/net/NetworkRequest;

    move-result-object v1

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/g$a;->c:Landroid/net/ConnectivityManager$NetworkCallback;

    invoke-virtual {v0, v1, v2}, Landroid/net/ConnectivityManager;->registerNetworkCallback(Landroid/net/NetworkRequest;Landroid/net/ConnectivityManager$NetworkCallback;)V
    :try_end_26
    .catchall {:try_start_0 .. :try_end_26} :catchall_27

    return-void

    :catchall_27
    const-string v0, "AppDownloadManager"

    const-string v1, "register all network callback exception."

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public b()V
    .registers 4

    :try_start_0
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/g$a;->c:Landroid/net/ConnectivityManager$NetworkCallback;

    if-eqz v0, :cond_19

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/g$a;->b:Landroid/content/Context;

    const-string v1, "connectivity"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/ConnectivityManager;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/g$a;->c:Landroid/net/ConnectivityManager$NetworkCallback;

    invoke-virtual {v0, v1}, Landroid/net/ConnectivityManager;->unregisterNetworkCallback(Landroid/net/ConnectivityManager$NetworkCallback;)V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/g$a;->c:Landroid/net/ConnectivityManager$NetworkCallback;
    :try_end_16
    .catchall {:try_start_0 .. :try_end_16} :catchall_17

    return-void

    :catchall_17
    move-exception v0

    goto :goto_1a

    :cond_19
    return-void

    :goto_1a
    const-string v1, "AppDownloadManager"

    const-string v2, "destroy "

    invoke-static {v2, v1, v0}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.download.app.g.a.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.download.app.g$a$1)
.class Lcom/huawei/openalliance/ad/ppskit/download/app/g$a$1;
.super Landroid/net/ConnectivityManager$NetworkCallback;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/download/app/g$a;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/download/app/g$a;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/g$a$1;->a:Lcom/huawei/openalliance/ad/ppskit/download/app/g$a;

    invoke-direct {p0}, Landroid/net/ConnectivityManager$NetworkCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onAvailable(Landroid/net/Network;)V
    .registers 6

    invoke-super {p0, p1}, Landroid/net/ConnectivityManager$NetworkCallback;->onAvailable(Landroid/net/Network;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/g$a$1;->a:Lcom/huawei/openalliance/ad/ppskit/download/app/g$a;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/download/app/g$a;->a(Lcom/huawei/openalliance/ad/ppskit/download/app/g$a;)Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result v0

    const-string v1, "AppDownloadManager"

    if-eqz v0, :cond_28

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/cf;->d(Landroid/content/Context;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v0, v2, v3

    const-string v0, "net onAvailable, active netType: %s, [0:UNKNOWN, 1:ETHERNET, 2:WIFI, 4/5/6/7:2G/3G/4G/5G]"

    invoke-static {v1, v0, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_28
    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/handlers/af;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kl;

    move-result-object v0

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/ppskit/kl;->c()Z

    move-result v0

    if-nez v0, :cond_38

    const-string p1, "user info is not enabled"

    invoke-static {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_38
    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/download/app/g$a$1$1;

    invoke-direct {v0, p0, p1}, Lcom/huawei/openalliance/ad/ppskit/download/app/g$a$1$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/download/app/g$a$1;Landroid/content/Context;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->e(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onLost(Landroid/net/Network;)V
    .registers 6

    invoke-super {p0, p1}, Landroid/net/ConnectivityManager$NetworkCallback;->onLost(Landroid/net/Network;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/g$a$1;->a:Lcom/huawei/openalliance/ad/ppskit/download/app/g$a;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/download/app/g$a;->a(Lcom/huawei/openalliance/ad/ppskit/download/app/g$a;)Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result v0

    const-string v1, "AppDownloadManager"

    if-eqz v0, :cond_28

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/cf;->d(Landroid/content/Context;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v0, v2, v3

    const-string v0, "net onLost, active netType: %s, [0:UNKNOWN, 1:ETHERNET, 2:WIFI, 4/5/6/7:2G/3G/4G/5G]"

    invoke-static {v1, v0, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_28
    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/handlers/af;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kl;

    move-result-object v0

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/ppskit/kl;->c()Z

    move-result v0

    if-nez v0, :cond_38

    const-string p1, "user info is not enabled"

    invoke-static {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_38
    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/download/app/g$a$1$2;

    invoke-direct {v0, p0, p1}, Lcom/huawei/openalliance/ad/ppskit/download/app/g$a$1$2;-><init>(Lcom/huawei/openalliance/ad/ppskit/download/app/g$a$1;Landroid/content/Context;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->e(Ljava/lang/Runnable;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.download.app.g.a.AnonymousClass1.RunnableC01511 (com.huawei.openalliance.ad.ppskit.download.app.g$a$1$1)
.class Lcom/huawei/openalliance/ad/ppskit/download/app/g$a$1$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Landroid/content/Context;

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/download/app/g$a$1;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/download/app/g$a$1;Landroid/content/Context;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/g$a$1$1;->b:Lcom/huawei/openalliance/ad/ppskit/download/app/g$a$1;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/g$a$1$1;->a:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/g$a$1$1;->a:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/cf;->e(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_1a

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/g$a$1$1;->a:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/cf;->c(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_1a

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/g$a$1$1;->b:Lcom/huawei/openalliance/ad/ppskit/download/app/g$a$1;

    iget-object v0, v0, Lcom/huawei/openalliance/ad/ppskit/download/app/g$a$1;->a:Lcom/huawei/openalliance/ad/ppskit/download/app/g$a;

    iget-object v0, v0, Lcom/huawei/openalliance/ad/ppskit/download/app/g$a;->a:Lcom/huawei/openalliance/ad/ppskit/download/app/g;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/download/app/g;->c(Lcom/huawei/openalliance/ad/ppskit/download/app/g;)V

    return-void

    :cond_1a
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/g$a$1$1;->a:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/cf;->e(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_2c

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/g$a$1$1;->a:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/cf;->c(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_2b

    goto :goto_2c

    :cond_2b
    return-void

    :cond_2c
    :goto_2c
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/g$a$1$1;->b:Lcom/huawei/openalliance/ad/ppskit/download/app/g$a$1;

    iget-object v0, v0, Lcom/huawei/openalliance/ad/ppskit/download/app/g$a$1;->a:Lcom/huawei/openalliance/ad/ppskit/download/app/g$a;

    iget-object v0, v0, Lcom/huawei/openalliance/ad/ppskit/download/app/g$a;->a:Lcom/huawei/openalliance/ad/ppskit/download/app/g;

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/download/app/g;->a(I)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.download.app.g.a.AnonymousClass1.AnonymousClass2 (com.huawei.openalliance.ad.ppskit.download.app.g$a$1$2)
.class Lcom/huawei/openalliance/ad/ppskit/download/app/g$a$1$2;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Landroid/content/Context;

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/download/app/g$a$1;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/download/app/g$a$1;Landroid/content/Context;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/g$a$1$2;->b:Lcom/huawei/openalliance/ad/ppskit/download/app/g$a$1;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/g$a$1$2;->a:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/g$a$1$2;->a:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/cf;->e(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_1a

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/g$a$1$2;->a:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/cf;->c(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_1a

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/g$a$1$2;->b:Lcom/huawei/openalliance/ad/ppskit/download/app/g$a$1;

    iget-object v0, v0, Lcom/huawei/openalliance/ad/ppskit/download/app/g$a$1;->a:Lcom/huawei/openalliance/ad/ppskit/download/app/g$a;

    iget-object v0, v0, Lcom/huawei/openalliance/ad/ppskit/download/app/g$a;->a:Lcom/huawei/openalliance/ad/ppskit/download/app/g;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/download/app/g;->c(Lcom/huawei/openalliance/ad/ppskit/download/app/g;)V

    return-void

    :cond_1a
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/g$a$1$2;->a:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/cf;->e(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_2c

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/g$a$1$2;->a:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/cf;->c(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_2b

    goto :goto_2c

    :cond_2b
    return-void

    :cond_2c
    :goto_2c
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/g$a$1$2;->b:Lcom/huawei/openalliance/ad/ppskit/download/app/g$a$1;

    iget-object v0, v0, Lcom/huawei/openalliance/ad/ppskit/download/app/g$a$1;->a:Lcom/huawei/openalliance/ad/ppskit/download/app/g$a;

    iget-object v0, v0, Lcom/huawei/openalliance/ad/ppskit/download/app/g$a;->a:Lcom/huawei/openalliance/ad/ppskit/download/app/g;

    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/download/app/g;->a(I)V

    return-void
.end method
