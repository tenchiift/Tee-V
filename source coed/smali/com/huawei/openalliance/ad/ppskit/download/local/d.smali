###### Class com.huawei.openalliance.ad.ppskit.download.local.d (com.huawei.openalliance.ad.ppskit.download.local.d)
.class public Lcom/huawei/openalliance/ad/ppskit/download/local/d;
.super Lcom/huawei/openalliance/ad/ppskit/download/local/base/b;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/huawei/openalliance/ad/ppskit/download/local/base/b<",
        "Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;",
        ">;"
    }
.end annotation


# static fields
.field private static final d:Ljava/lang/String; = "ApDnMgr"

.field private static final e:[B

.field private static f:Lcom/huawei/openalliance/ad/ppskit/download/local/d;


# instance fields
.field private g:Lcom/huawei/openalliance/ad/ppskit/download/local/c;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/4 v0, 0x0

    new-array v0, v0, [B

    sput-object v0, Lcom/huawei/openalliance/ad/ppskit/download/local/d;->e:[B

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;)V
    .registers 3

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/download/local/base/b;-><init>(Landroid/content/Context;)V

    invoke-super {p0}, Lcom/huawei/openalliance/ad/ppskit/download/local/base/b;->b()V

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/download/local/c;

    invoke-direct {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/download/local/c;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/local/d;->g:Lcom/huawei/openalliance/ad/ppskit/download/local/c;

    invoke-super {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/download/local/base/b;->a(Lcom/huawei/openalliance/ad/ppskit/download/local/base/a;)V

    return-void
.end method

.method public static a()Lcom/huawei/openalliance/ad/ppskit/download/local/d;
    .registers 3

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/download/local/d;->e:[B

    monitor-enter v0

    :try_start_3
    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/download/local/d;->f:Lcom/huawei/openalliance/ad/ppskit/download/local/d;

    if-eqz v1, :cond_b

    monitor-exit v0

    return-object v1

    :catchall_9
    move-exception v1

    goto :goto_13

    :cond_b
    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/jc;

    const-string v2, "AppLocalDownloadManager instance is not init!"

    invoke-direct {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/jc;-><init>(Ljava/lang/String;)V

    throw v1

    :goto_13
    monitor-exit v0
    :try_end_14
    .catchall {:try_start_3 .. :try_end_14} :catchall_9

    throw v1
.end method

.method public static a(Landroid/content/Context;)V
    .registers 3

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/download/local/d;->e:[B

    monitor-enter v0

    :try_start_3
    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/download/local/d;->f:Lcom/huawei/openalliance/ad/ppskit/download/local/d;

    if-nez v1, :cond_11

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/download/local/d;

    invoke-direct {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/download/local/d;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/huawei/openalliance/ad/ppskit/download/local/d;->f:Lcom/huawei/openalliance/ad/ppskit/download/local/d;

    goto :goto_11

    :catchall_f
    move-exception p0

    goto :goto_13

    :cond_11
    :goto_11
    monitor-exit v0

    return-void

    :goto_13
    monitor-exit v0
    :try_end_14
    .catchall {:try_start_3 .. :try_end_14} :catchall_f

    throw p0
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/download/local/d;Lcom/huawei/openalliance/ad/ppskit/download/local/base/LocalDownloadTask;)V
    .registers 2

    invoke-super {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/download/local/base/b;->a(Lcom/huawei/openalliance/ad/ppskit/download/local/base/LocalDownloadTask;)V

    return-void
.end method

.method public static synthetic b(Lcom/huawei/openalliance/ad/ppskit/download/local/d;Lcom/huawei/openalliance/ad/ppskit/download/local/base/LocalDownloadTask;)Z
    .registers 2

    invoke-super {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/download/local/base/b;->c(Lcom/huawei/openalliance/ad/ppskit/download/local/base/LocalDownloadTask;)Z

    move-result p0

    return p0
.end method

.method private static c(Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;)Z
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

.method private e(Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;)Z
    .registers 7

    const/4 v0, 0x0

    if-nez p1, :cond_4

    return v0

    :cond_4
    :goto_4
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;->q()Z

    move-result v1

    const/4 v2, 0x1

    const-string v3, "ApDnMgr"

    if-eqz v1, :cond_2a

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;->o()Ljava/lang/String;

    move-result-object v1

    new-array v4, v2, [Ljava/lang/Object;

    aput-object v1, v4, v0

    const-string v1, "switch next install way succ, curInstallWay:%s"

    invoke-static {v3, v1, v4}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;->r()Z

    move-result v1

    if-eqz v1, :cond_29

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/download/local/base/b;->a:Landroid/content/Context;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->f(Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_29

    goto :goto_4

    :cond_29
    return v2

    :cond_2a
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;->o()Ljava/lang/String;

    move-result-object p1

    new-array v1, v2, [Ljava/lang/Object;

    aput-object p1, v1, v0

    const-string p1, "switch next install way fail, curInstallWay:%s"

    invoke-static {v3, p1, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return v0
.end method

.method private f(Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;)Z
    .registers 4

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;->m()Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    move-result-object p1

    if-eqz p1, :cond_12

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/uriaction/b;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/download/local/base/b;->a:Landroid/content/Context;

    invoke-direct {v0, v1, p1}, Lcom/huawei/openalliance/ad/ppskit/uriaction/b;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/uriaction/b;->a()Z

    move-result p1

    return p1

    :cond_12
    const/4 p1, 0x0

    return p1
.end method


# virtual methods
.method public a(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;
    .registers 5

    invoke-super {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/download/local/base/b;->b(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/download/local/base/LocalDownloadTask;

    move-result-object v0

    instance-of v1, v0, Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;

    if-eqz v1, :cond_b

    check-cast v0, Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;

    goto :goto_c

    :cond_b
    const/4 v0, 0x0

    :goto_c
    if-nez v0, :cond_36

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    invoke-direct {v1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;-><init>()V

    invoke-virtual {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->a(Ljava/lang/String;)V

    const-string p1, "5"

    invoke-virtual {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->o(Ljava/lang/String;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/download/local/base/b;->a:Landroid/content/Context;

    const-class v2, Lcom/huawei/openalliance/ad/ppskit/download/local/RemoteAppDownloadTask;

    invoke-static {p1, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/download/local/a;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/huawei/openalliance/ad/ppskit/download/local/RemoteAppDownloadTask;

    if-eqz p1, :cond_36

    const-string v0, "ApDnMgr"

    const-string v2, " remote task is exist, create proxy task"

    invoke-static {v0, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p1, v1}, Lcom/huawei/openalliance/ad/ppskit/download/local/RemoteAppDownloadTask;->a(Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;)Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;

    move-result-object p1

    invoke-super {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/download/local/base/b;->a(Lcom/huawei/openalliance/ad/ppskit/download/local/base/LocalDownloadTask;)V

    return-object p1

    :cond_36
    return-object v0
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V
    .registers 3

    const-string p1, "ApDnMgr"

    const-string v0, "user cancel"

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;)V
    .registers 5

    if-nez p1, :cond_3

    goto :goto_20

    :cond_3
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;->p()Z

    move-result v0

    if-eqz v0, :cond_2c

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;->a()Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    move-result-object v0

    if-eqz v0, :cond_21

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->l()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_21

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/download/local/d;->f(Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;)Z

    move-result v0

    if-nez v0, :cond_20

    goto :goto_21

    :cond_20
    :goto_20
    return-void

    :cond_21
    :goto_21
    const-string v0, "ApDnMgr"

    const-string v1, "can not open Ag detail"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/download/local/d;->d(Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;)Z

    return-void

    :cond_2c
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/local/base/b;->a:Landroid/content/Context;

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/download/local/d$1;

    invoke-direct {v1, p0, p1}, Lcom/huawei/openalliance/ad/ppskit/download/local/d$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/download/local/d;Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;)V

    const-class v2, Ljava/lang/String;

    invoke-static {v0, p1, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/download/local/a;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;Lcom/huawei/openalliance/ad/ppskit/lf;Ljava/lang/Class;)V

    return-void
.end method

.method public bridge synthetic a(Lcom/huawei/openalliance/ad/ppskit/download/local/base/LocalDownloadTask;)V
    .registers 2

    check-cast p1, Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/download/local/d;->a(Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;)V

    return-void
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;)V
    .registers 5

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/download/local/d;->c(Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;)Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    :cond_7
    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/download/local/d;->b(Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;)Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;

    move-result-object v0

    if-nez v0, :cond_25

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, " removeTask failed:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->getPackageName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "ApDnMgr"

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_25
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/download/local/base/b;->a:Landroid/content/Context;

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/download/local/d$2;

    invoke-direct {v1, p0, v0}, Lcom/huawei/openalliance/ad/ppskit/download/local/d$2;-><init>(Lcom/huawei/openalliance/ad/ppskit/download/local/d;Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;)V

    const-class v2, Ljava/lang/String;

    invoke-static {p1, v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/download/local/a;->c(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;Lcom/huawei/openalliance/ad/ppskit/lf;Ljava/lang/Class;)V

    return-void
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;Lcom/huawei/openalliance/ad/ppskit/download/local/base/e;)V
    .registers 4

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/download/local/d;->c(Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;)Z

    move-result v0

    if-nez v0, :cond_f

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/local/d;->g:Lcom/huawei/openalliance/ad/ppskit/download/local/c;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->getPackageName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/download/local/c;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/download/local/base/e;)V

    :cond_f
    return-void
.end method

.method public b(Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;)Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;
    .registers 5

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/download/local/d;->c(Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_8

    return-object v1

    :cond_8
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-super {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/download/local/base/b;->b(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/download/local/base/LocalDownloadTask;

    move-result-object v0

    if-eqz v0, :cond_19

    instance-of v2, v0, Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;

    if-eqz v2, :cond_19

    check-cast v0, Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;

    return-object v0

    :cond_19
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/local/base/b;->a:Landroid/content/Context;

    const-class v2, Lcom/huawei/openalliance/ad/ppskit/download/local/RemoteAppDownloadTask;

    invoke-static {v0, p1, v2}, Lcom/huawei/openalliance/ad/ppskit/download/local/a;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/huawei/openalliance/ad/ppskit/download/local/RemoteAppDownloadTask;

    if-eqz v0, :cond_34

    const-string v1, "ApDnMgr"

    const-string v2, " remote task is exist, create proxy task"

    invoke-static {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/download/local/RemoteAppDownloadTask;->a(Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;)Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;

    move-result-object p1

    invoke-super {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/download/local/base/b;->a(Lcom/huawei/openalliance/ad/ppskit/download/local/base/LocalDownloadTask;)V

    return-object p1

    :cond_34
    return-object v1
.end method

.method public synthetic b(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/download/local/base/LocalDownloadTask;
    .registers 2

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/download/local/d;->a(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;

    move-result-object p1

    return-object p1
.end method

.method public b(Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;)V
    .registers 5

    if-nez p1, :cond_3

    return-void

    :cond_3
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/local/base/b;->a:Landroid/content/Context;

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/download/local/d$a;

    invoke-direct {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/download/local/d$a;-><init>(Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;)V

    const-class v2, Ljava/lang/String;

    invoke-static {v0, p1, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/download/local/a;->b(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;Lcom/huawei/openalliance/ad/ppskit/lf;Ljava/lang/Class;)V

    return-void
.end method

.method public b(Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;Lcom/huawei/openalliance/ad/ppskit/download/local/base/e;)V
    .registers 4

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/download/local/d;->c(Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;)Z

    move-result v0

    if-nez v0, :cond_f

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/local/d;->g:Lcom/huawei/openalliance/ad/ppskit/download/local/c;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->getPackageName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/download/local/c;->b(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/download/local/base/e;)V

    :cond_f
    return-void
.end method

.method public c(Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;)V
    .registers 5

    if-nez p1, :cond_3

    return-void

    :cond_3
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/local/base/b;->a:Landroid/content/Context;

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/download/local/d$a;

    invoke-direct {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/download/local/d$a;-><init>(Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;)V

    const-class v2, Ljava/lang/String;

    invoke-static {v0, p1, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/download/local/a;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;Lcom/huawei/openalliance/ad/ppskit/lf;Ljava/lang/Class;)V

    return-void
.end method

.method public d(Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;)Z
    .registers 3

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/download/local/d;->e(Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;)Z

    move-result v0

    if-eqz v0, :cond_e

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/download/local/base/b;->b(Lcom/huawei/openalliance/ad/ppskit/download/local/base/LocalDownloadTask;)V

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/download/local/d;->a(Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;)V

    const/4 p1, 0x1

    return p1

    :cond_e
    const/4 p1, 0x0

    return p1
.end method

###### Class com.huawei.openalliance.ad.ppskit.download.local.d.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.download.local.d$1)
.class Lcom/huawei/openalliance/ad/ppskit/download/local/d$1;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/lf;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/huawei/openalliance/ad/ppskit/lf<",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/download/local/d;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/download/local/d;Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/download/local/d$1;->b:Lcom/huawei/openalliance/ad/ppskit/download/local/d;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/download/local/d$1;->a:Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/lb;)V
    .registers 3

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/lb;->b()I

    move-result p1

    const/4 p2, -0x1

    if-eq p1, p2, :cond_e

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/download/local/d$1;->b:Lcom/huawei/openalliance/ad/ppskit/download/local/d;

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/download/local/d$1;->a:Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;

    invoke-static {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/download/local/d;->a(Lcom/huawei/openalliance/ad/ppskit/download/local/d;Lcom/huawei/openalliance/ad/ppskit/download/local/base/LocalDownloadTask;)V

    :cond_e
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.download.local.d.AnonymousClass2 (com.huawei.openalliance.ad.ppskit.download.local.d$2)
.class Lcom/huawei/openalliance/ad/ppskit/download/local/d$2;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/lf;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/huawei/openalliance/ad/ppskit/lf<",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/download/local/d;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/download/local/d;Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/download/local/d$2;->b:Lcom/huawei/openalliance/ad/ppskit/download/local/d;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/download/local/d$2;->a:Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/lb;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lcom/huawei/openalliance/ad/ppskit/lb<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/lb;->b()I

    move-result p1

    const/16 v0, 0xc8

    if-ne p1, v0, :cond_38

    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/lb;->a()Ljava/lang/Object;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_38

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/download/local/d$2;->b:Lcom/huawei/openalliance/ad/ppskit/download/local/d;

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/download/local/d$2;->a:Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;

    invoke-static {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/download/local/d;->b(Lcom/huawei/openalliance/ad/ppskit/download/local/d;Lcom/huawei/openalliance/ad/ppskit/download/local/base/LocalDownloadTask;)Z

    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, " removeTask task is success:"

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/download/local/d$2;->a:Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;->g()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "ApDnMgr"

    invoke-static {p2, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_38
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.download.local.d.a (com.huawei.openalliance.ad.ppskit.download.local.d$a)
.class Lcom/huawei/openalliance/ad/ppskit/download/local/d$a;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/lf;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/huawei/openalliance/ad/ppskit/lf<",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# instance fields
.field private a:Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/download/local/d$a;->a:Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;

    return-void
.end method


# virtual methods
.method public a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/lb;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lcom/huawei/openalliance/ad/ppskit/lb<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/lb;->b()I

    move-result p1

    const/4 p2, -0x1

    if-eq p1, p2, :cond_24

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/download/local/d$a;->a:Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;

    if-eqz p1, :cond_24

    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, " onRemoteCallResult task is success:"

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/download/local/d$a;->a:Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;->g()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "ApDnMgr"

    invoke-static {p2, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_24
    return-void
.end method
