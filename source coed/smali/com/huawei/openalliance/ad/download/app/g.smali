###### Class com.huawei.openalliance.ad.download.app.g (com.huawei.openalliance.ad.download.app.g)
.class public Lcom/huawei/openalliance/ad/download/app/g;
.super Lcom/huawei/openalliance/ad/download/b;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/huawei/openalliance/ad/download/b<",
        "Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;",
        ">;"
    }
.end annotation


# static fields
.field private static final B:[B

.field private static C:Lcom/huawei/openalliance/ad/download/app/g; = null

.field private static final Z:Ljava/lang/String; = "ApDnMgr"


# instance fields
.field private F:Lcom/huawei/openalliance/ad/download/app/e;

.field private S:Landroid/content/Context;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/4 v0, 0x0

    new-array v0, v0, [B

    sput-object v0, Lcom/huawei/openalliance/ad/download/app/g;->B:[B

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;)V
    .registers 3

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/download/b;-><init>(Landroid/content/Context;)V

    invoke-super {p0}, Lcom/huawei/openalliance/ad/download/b;->Code()V

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/download/app/g;->S:Landroid/content/Context;

    new-instance v0, Lcom/huawei/openalliance/ad/download/app/e;

    invoke-direct {v0, p1}, Lcom/huawei/openalliance/ad/download/app/e;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/download/app/g;->F:Lcom/huawei/openalliance/ad/download/app/e;

    invoke-super {p0, v0}, Lcom/huawei/openalliance/ad/download/b;->Code(Lcom/huawei/openalliance/ad/download/DownloadListener;)V

    return-void
.end method

.method private B(Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;)Z
    .registers 7

    const/4 v0, 0x0

    if-nez p1, :cond_4

    return v0

    :cond_4
    :goto_4
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;->l()Z

    move-result v1

    const/4 v2, 0x1

    const-string v3, "ApDnMgr"

    if-eqz v1, :cond_2a

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;->j()Ljava/lang/String;

    move-result-object v1

    new-array v4, v2, [Ljava/lang/Object;

    aput-object v1, v4, v0

    const-string v1, "switch next install way succ, curInstallWay:%s"

    invoke-static {v3, v1, v4}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;->m()Z

    move-result v1

    if-eqz v1, :cond_29

    iget-object v1, p0, Lcom/huawei/openalliance/ad/download/b;->Code:Landroid/content/Context;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/utils/w;->S(Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_29

    goto :goto_4

    :cond_29
    return v2

    :cond_2a
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;->j()Ljava/lang/String;

    move-result-object p1

    new-array v1, v2, [Ljava/lang/Object;

    aput-object p1, v1, v0

    const-string p1, "switch next install way fail, curInstallWay:%s"

    invoke-static {v3, p1, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return v0
.end method

.method private C(Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;)Z
    .registers 4

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;->f()Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    move-result-object p1

    if-eqz p1, :cond_12

    new-instance v0, Lcom/huawei/openalliance/ad/uriaction/b;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/download/b;->Code:Landroid/content/Context;

    invoke-direct {v0, v1, p1}, Lcom/huawei/openalliance/ad/uriaction/b;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/uriaction/b;->Code()Z

    move-result p1

    return p1

    :cond_12
    const/4 p1, 0x0

    return p1
.end method

.method public static Code(Landroid/content/Context;)V
    .registers 3

    sget-object v0, Lcom/huawei/openalliance/ad/download/app/g;->B:[B

    monitor-enter v0

    :try_start_3
    sget-object v1, Lcom/huawei/openalliance/ad/download/app/g;->C:Lcom/huawei/openalliance/ad/download/app/g;

    if-nez v1, :cond_11

    new-instance v1, Lcom/huawei/openalliance/ad/download/app/g;

    invoke-direct {v1, p0}, Lcom/huawei/openalliance/ad/download/app/g;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/huawei/openalliance/ad/download/app/g;->C:Lcom/huawei/openalliance/ad/download/app/g;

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

.method public static synthetic Code(Lcom/huawei/openalliance/ad/download/app/g;Lcom/huawei/openalliance/ad/download/DownloadTask;)V
    .registers 2

    invoke-super {p0, p1}, Lcom/huawei/openalliance/ad/download/b;->Code(Lcom/huawei/openalliance/ad/download/DownloadTask;)V

    return-void
.end method

.method public static I()Lcom/huawei/openalliance/ad/download/app/g;
    .registers 3

    sget-object v0, Lcom/huawei/openalliance/ad/download/app/g;->B:[B

    monitor-enter v0

    :try_start_3
    sget-object v1, Lcom/huawei/openalliance/ad/download/app/g;->C:Lcom/huawei/openalliance/ad/download/app/g;

    if-eqz v1, :cond_b

    monitor-exit v0

    return-object v1

    :catchall_9
    move-exception v1

    goto :goto_13

    :cond_b
    new-instance v1, Lcom/huawei/hms/ads/dq;

    const-string v2, "AppDownloadManager instance is not init!"

    invoke-direct {v1, v2}, Lcom/huawei/hms/ads/dq;-><init>(Ljava/lang/String;)V

    throw v1

    :goto_13
    monitor-exit v0
    :try_end_14
    .catchall {:try_start_3 .. :try_end_14} :catchall_9

    throw v1
.end method

.method public static synthetic V(Lcom/huawei/openalliance/ad/download/app/g;Lcom/huawei/openalliance/ad/download/DownloadTask;)Z
    .registers 2

    invoke-super {p0, p1}, Lcom/huawei/openalliance/ad/download/b;->I(Lcom/huawei/openalliance/ad/download/DownloadTask;)Z

    move-result p0

    return p0
.end method

.method private static V(Lcom/huawei/openalliance/ad/inter/data/AppInfo;)Z
    .registers 1

    if-eqz p0, :cond_f

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/inter/data/AppInfo;->Code()Ljava/lang/String;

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


# virtual methods
.method public synthetic Code(Ljava/lang/String;)Lcom/huawei/openalliance/ad/download/DownloadTask;
    .registers 2

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/download/app/g;->V(Ljava/lang/String;)Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;

    move-result-object p1

    return-object p1
.end method

.method public Code(Lcom/huawei/openalliance/ad/inter/data/AppInfo;)Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;
    .registers 5

    invoke-static {p1}, Lcom/huawei/openalliance/ad/download/app/g;->V(Lcom/huawei/openalliance/ad/inter/data/AppInfo;)Z

    move-result v0

    if-eqz v0, :cond_8

    const/4 p1, 0x0

    return-object p1

    :cond_8
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AppInfo;->Code()Ljava/lang/String;

    move-result-object v0

    invoke-super {p0, v0}, Lcom/huawei/openalliance/ad/download/b;->Code(Ljava/lang/String;)Lcom/huawei/openalliance/ad/download/DownloadTask;

    move-result-object v0

    check-cast v0, Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;

    if-nez v0, :cond_34

    iget-object v1, p0, Lcom/huawei/openalliance/ad/download/app/g;->S:Landroid/content/Context;

    const-class v2, Lcom/huawei/openalliance/ad/download/app/RemoteAppDownloadTask;

    invoke-static {v1, p1, v2}, Lcom/huawei/openalliance/ad/download/app/c;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AppInfo;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/huawei/openalliance/ad/download/app/RemoteAppDownloadTask;

    if-eqz v1, :cond_34

    const-string v0, " remote task is exist, create proxy task by appInfo"

    const-string v2, "ApDnMgr"

    invoke-static {v2, v0}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, " remote task is exist, create proxy task"

    invoke-static {v2, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Lcom/huawei/openalliance/ad/download/app/RemoteAppDownloadTask;->Code(Lcom/huawei/openalliance/ad/inter/data/AppInfo;)Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;

    move-result-object p1

    invoke-super {p0, p1}, Lcom/huawei/openalliance/ad/download/b;->Code(Lcom/huawei/openalliance/ad/download/DownloadTask;)V

    return-object p1

    :cond_34
    return-object v0
.end method

.method public bridge synthetic Code(Lcom/huawei/openalliance/ad/download/DownloadTask;)V
    .registers 2

    check-cast p1, Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/download/app/g;->Code(Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;)V

    return-void
.end method

.method public Code(Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;)V
    .registers 5

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;->k()Z

    move-result v0

    if-eqz v0, :cond_29

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;->L()Lcom/huawei/openalliance/ad/inter/data/AppInfo;

    move-result-object v0

    if-eqz v0, :cond_1e

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/AppInfo;->j()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1e

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/download/app/g;->C(Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;)Z

    move-result v0

    if-nez v0, :cond_1d

    goto :goto_1e

    :cond_1d
    return-void

    :cond_1e
    :goto_1e
    const-string v0, "ApDnMgr"

    const-string v1, "can not open Ag detail"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/download/app/g;->Z(Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;)Z

    return-void

    :cond_29
    iget-object v0, p0, Lcom/huawei/openalliance/ad/download/app/g;->S:Landroid/content/Context;

    new-instance v1, Lcom/huawei/openalliance/ad/download/app/g$1;

    invoke-direct {v1, p0, p1}, Lcom/huawei/openalliance/ad/download/app/g$1;-><init>(Lcom/huawei/openalliance/ad/download/app/g;Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;)V

    const-class v2, Ljava/lang/String;

    invoke-static {v0, p1, v1, v2}, Lcom/huawei/openalliance/ad/download/app/c;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Ljava/lang/Class;)V

    return-void
.end method

.method public Code(Lcom/huawei/openalliance/ad/inter/data/AppInfo;Lcom/huawei/openalliance/ad/download/app/g$a;)V
    .registers 5

    invoke-static {p1}, Lcom/huawei/openalliance/ad/download/app/g;->V(Lcom/huawei/openalliance/ad/inter/data/AppInfo;)Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    :cond_7
    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/download/app/g;->Code(Lcom/huawei/openalliance/ad/inter/data/AppInfo;)Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;

    move-result-object v0

    if-nez v0, :cond_25

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, " removeTask failed:"

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AppInfo;->Code()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "ApDnMgr"

    invoke-static {p2, p1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_25
    iget-object p1, p0, Lcom/huawei/openalliance/ad/download/app/g;->S:Landroid/content/Context;

    new-instance v1, Lcom/huawei/openalliance/ad/download/app/g$4;

    invoke-direct {v1, p0, v0, p2}, Lcom/huawei/openalliance/ad/download/app/g$4;-><init>(Lcom/huawei/openalliance/ad/download/app/g;Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;Lcom/huawei/openalliance/ad/download/app/g$a;)V

    const-class p2, Ljava/lang/String;

    invoke-static {p1, v0, v1, p2}, Lcom/huawei/openalliance/ad/download/app/c;->I(Landroid/content/Context;Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Ljava/lang/Class;)V

    return-void
.end method

.method public Code(Lcom/huawei/openalliance/ad/inter/data/AppInfo;Lcom/huawei/openalliance/ad/download/g;)V
    .registers 5

    invoke-static {p1}, Lcom/huawei/openalliance/ad/download/app/g;->V(Lcom/huawei/openalliance/ad/inter/data/AppInfo;)Z

    move-result v0

    if-nez v0, :cond_f

    iget-object v0, p0, Lcom/huawei/openalliance/ad/download/app/g;->F:Lcom/huawei/openalliance/ad/download/app/e;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AppInfo;->Code()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1, p2}, Lcom/huawei/openalliance/ad/download/app/e;->Code(Ljava/lang/String;Lcom/huawei/openalliance/ad/download/g;)V

    :cond_f
    invoke-static {p1}, Lcom/huawei/hms/ads/ch;->Code(Lcom/huawei/openalliance/ad/inter/data/AppInfo;)Z

    move-result v0

    if-eqz v0, :cond_22

    iget-object v0, p0, Lcom/huawei/openalliance/ad/download/b;->Code:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/download/app/b;->Code(Landroid/content/Context;)Lcom/huawei/openalliance/ad/download/app/b;

    move-result-object v0

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AppInfo;->O()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1, p2}, Lcom/huawei/openalliance/ad/download/app/b;->Code(Ljava/lang/String;Lcom/huawei/openalliance/ad/download/g;)V

    :cond_22
    return-void
.end method

.method public Code(Lcom/huawei/openalliance/ad/inter/listeners/AppDownloadListener;)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/download/app/g;->F:Lcom/huawei/openalliance/ad/download/app/e;

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/download/app/e;->Code(Lcom/huawei/openalliance/ad/inter/listeners/AppDownloadListener;)V

    return-void
.end method

.method public I(Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;)V
    .registers 5

    if-nez p1, :cond_3

    return-void

    :cond_3
    iget-object v0, p0, Lcom/huawei/openalliance/ad/download/app/g;->S:Landroid/content/Context;

    new-instance v1, Lcom/huawei/openalliance/ad/download/app/g$3;

    invoke-direct {v1, p0, p1}, Lcom/huawei/openalliance/ad/download/app/g$3;-><init>(Lcom/huawei/openalliance/ad/download/app/g;Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;)V

    const-class v2, Ljava/lang/String;

    invoke-static {v0, p1, v1, v2}, Lcom/huawei/openalliance/ad/download/app/c;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Ljava/lang/Class;)V

    return-void
.end method

.method public V(Ljava/lang/String;)Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;
    .registers 5

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_8

    const/4 p1, 0x0

    return-object p1

    :cond_8
    invoke-super {p0, p1}, Lcom/huawei/openalliance/ad/download/b;->Code(Ljava/lang/String;)Lcom/huawei/openalliance/ad/download/DownloadTask;

    move-result-object v0

    check-cast v0, Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;

    if-nez v0, :cond_38

    new-instance v1, Lcom/huawei/openalliance/ad/inter/data/AppInfo;

    invoke-direct {v1}, Lcom/huawei/openalliance/ad/inter/data/AppInfo;-><init>()V

    invoke-virtual {v1, p1}, Lcom/huawei/openalliance/ad/inter/data/AppInfo;->L(Ljava/lang/String;)V

    const-string p1, "5"

    invoke-virtual {v1, p1}, Lcom/huawei/openalliance/ad/inter/data/AppInfo;->I(Ljava/lang/String;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/download/app/g;->S:Landroid/content/Context;

    const-class v2, Lcom/huawei/openalliance/ad/download/app/RemoteAppDownloadTask;

    invoke-static {p1, v1, v2}, Lcom/huawei/openalliance/ad/download/app/c;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AppInfo;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/huawei/openalliance/ad/download/app/RemoteAppDownloadTask;

    if-eqz p1, :cond_38

    const-string v0, "ApDnMgr"

    const-string v2, " remote task is exist, create proxy task"

    invoke-static {v0, v2}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p1, v1}, Lcom/huawei/openalliance/ad/download/app/RemoteAppDownloadTask;->Code(Lcom/huawei/openalliance/ad/inter/data/AppInfo;)Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;

    move-result-object p1

    invoke-super {p0, p1}, Lcom/huawei/openalliance/ad/download/b;->Code(Lcom/huawei/openalliance/ad/download/DownloadTask;)V

    return-object p1

    :cond_38
    return-object v0
.end method

.method public V(Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;)V
    .registers 5

    if-nez p1, :cond_3

    return-void

    :cond_3
    iget-object v0, p0, Lcom/huawei/openalliance/ad/download/app/g;->S:Landroid/content/Context;

    new-instance v1, Lcom/huawei/openalliance/ad/download/app/g$2;

    invoke-direct {v1, p0, p1}, Lcom/huawei/openalliance/ad/download/app/g$2;-><init>(Lcom/huawei/openalliance/ad/download/app/g;Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;)V

    const-class v2, Ljava/lang/String;

    invoke-static {v0, p1, v1, v2}, Lcom/huawei/openalliance/ad/download/app/c;->V(Landroid/content/Context;Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Ljava/lang/Class;)V

    return-void
.end method

.method public V(Lcom/huawei/openalliance/ad/inter/data/AppInfo;Lcom/huawei/openalliance/ad/download/g;)V
    .registers 5

    invoke-static {p1}, Lcom/huawei/openalliance/ad/download/app/g;->V(Lcom/huawei/openalliance/ad/inter/data/AppInfo;)Z

    move-result v0

    if-nez v0, :cond_f

    iget-object v0, p0, Lcom/huawei/openalliance/ad/download/app/g;->F:Lcom/huawei/openalliance/ad/download/app/e;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AppInfo;->Code()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1, p2}, Lcom/huawei/openalliance/ad/download/app/e;->V(Ljava/lang/String;Lcom/huawei/openalliance/ad/download/g;)V

    :cond_f
    invoke-static {p1}, Lcom/huawei/hms/ads/ch;->Code(Lcom/huawei/openalliance/ad/inter/data/AppInfo;)Z

    move-result v0

    if-eqz v0, :cond_22

    iget-object v0, p0, Lcom/huawei/openalliance/ad/download/b;->Code:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/download/app/b;->Code(Landroid/content/Context;)Lcom/huawei/openalliance/ad/download/app/b;

    move-result-object v0

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AppInfo;->O()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1, p2}, Lcom/huawei/openalliance/ad/download/app/b;->V(Ljava/lang/String;Lcom/huawei/openalliance/ad/download/g;)V

    :cond_22
    return-void
.end method

.method public Z(Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;)Z
    .registers 3

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/download/app/g;->B(Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;)Z

    move-result v0

    if-eqz v0, :cond_e

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/download/b;->V(Lcom/huawei/openalliance/ad/download/DownloadTask;)V

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/download/app/g;->Code(Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;)V

    const/4 p1, 0x1

    return p1

    :cond_e
    const/4 p1, 0x0

    return p1
.end method

###### Class com.huawei.openalliance.ad.download.app.g.AnonymousClass1 (com.huawei.openalliance.ad.download.app.g$1)
.class Lcom/huawei/openalliance/ad/download/app/g$1;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback<",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;

.field final synthetic V:Lcom/huawei/openalliance/ad/download/app/g;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/download/app/g;Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/download/app/g$1;->V:Lcom/huawei/openalliance/ad/download/app/g;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/download/app/g$1;->Code:Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onRemoteCallResult(Ljava/lang/String;Lcom/huawei/openalliance/ad/ipc/CallResult;)V
    .registers 3

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ipc/CallResult;->getCode()I

    move-result p1

    const/4 p2, -0x1

    if-eq p1, p2, :cond_e

    iget-object p1, p0, Lcom/huawei/openalliance/ad/download/app/g$1;->V:Lcom/huawei/openalliance/ad/download/app/g;

    iget-object p2, p0, Lcom/huawei/openalliance/ad/download/app/g$1;->Code:Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;

    invoke-static {p1, p2}, Lcom/huawei/openalliance/ad/download/app/g;->Code(Lcom/huawei/openalliance/ad/download/app/g;Lcom/huawei/openalliance/ad/download/DownloadTask;)V

    :cond_e
    return-void
.end method

###### Class com.huawei.openalliance.ad.download.app.g.AnonymousClass2 (com.huawei.openalliance.ad.download.app.g$2)
.class Lcom/huawei/openalliance/ad/download/app/g$2;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback<",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;

.field final synthetic V:Lcom/huawei/openalliance/ad/download/app/g;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/download/app/g;Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/download/app/g$2;->V:Lcom/huawei/openalliance/ad/download/app/g;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/download/app/g$2;->Code:Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onRemoteCallResult(Ljava/lang/String;Lcom/huawei/openalliance/ad/ipc/CallResult;)V
    .registers 3

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ipc/CallResult;->getCode()I

    move-result p1

    const/4 p2, -0x1

    if-eq p1, p2, :cond_20

    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, " pause task is success:"

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p2, p0, Lcom/huawei/openalliance/ad/download/app/g$2;->Code:Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;->F()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "ApDnMgr"

    invoke-static {p2, p1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    :cond_20
    return-void
.end method

###### Class com.huawei.openalliance.ad.download.app.g.AnonymousClass3 (com.huawei.openalliance.ad.download.app.g$3)
.class Lcom/huawei/openalliance/ad/download/app/g$3;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback<",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;

.field final synthetic V:Lcom/huawei/openalliance/ad/download/app/g;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/download/app/g;Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/download/app/g$3;->V:Lcom/huawei/openalliance/ad/download/app/g;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/download/app/g$3;->Code:Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onRemoteCallResult(Ljava/lang/String;Lcom/huawei/openalliance/ad/ipc/CallResult;)V
    .registers 3

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ipc/CallResult;->getCode()I

    move-result p1

    const/4 p2, -0x1

    if-eq p1, p2, :cond_20

    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, " resume task is success:"

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p2, p0, Lcom/huawei/openalliance/ad/download/app/g$3;->Code:Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;->F()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "ApDnMgr"

    invoke-static {p2, p1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    :cond_20
    return-void
.end method

###### Class com.huawei.openalliance.ad.download.app.g.AnonymousClass4 (com.huawei.openalliance.ad.download.app.g$4)
.class Lcom/huawei/openalliance/ad/download/app/g$4;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback<",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;

.field final synthetic I:Lcom/huawei/openalliance/ad/download/app/g;

.field final synthetic V:Lcom/huawei/openalliance/ad/download/app/g$a;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/download/app/g;Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;Lcom/huawei/openalliance/ad/download/app/g$a;)V
    .registers 4

    iput-object p1, p0, Lcom/huawei/openalliance/ad/download/app/g$4;->I:Lcom/huawei/openalliance/ad/download/app/g;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/download/app/g$4;->Code:Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;

    iput-object p3, p0, Lcom/huawei/openalliance/ad/download/app/g$4;->V:Lcom/huawei/openalliance/ad/download/app/g$a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onRemoteCallResult(Ljava/lang/String;Lcom/huawei/openalliance/ad/ipc/CallResult;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lcom/huawei/openalliance/ad/ipc/CallResult<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ipc/CallResult;->getCode()I

    move-result p1

    const/16 v0, 0xc8

    if-ne p1, v0, :cond_40

    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ipc/CallResult;->getData()Ljava/lang/Object;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_40

    iget-object p1, p0, Lcom/huawei/openalliance/ad/download/app/g$4;->I:Lcom/huawei/openalliance/ad/download/app/g;

    iget-object p2, p0, Lcom/huawei/openalliance/ad/download/app/g$4;->Code:Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;

    invoke-static {p1, p2}, Lcom/huawei/openalliance/ad/download/app/g;->V(Lcom/huawei/openalliance/ad/download/app/g;Lcom/huawei/openalliance/ad/download/DownloadTask;)Z

    iget-object p1, p0, Lcom/huawei/openalliance/ad/download/app/g$4;->V:Lcom/huawei/openalliance/ad/download/app/g$a;

    if-eqz p1, :cond_27

    const/4 p2, 0x1

    invoke-interface {p1, p2}, Lcom/huawei/openalliance/ad/download/app/g$a;->Code(Z)V

    :cond_27
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, " removeTask task is success:"

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p2, p0, Lcom/huawei/openalliance/ad/download/app/g$4;->Code:Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;->F()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "ApDnMgr"

    invoke-static {p2, p1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    :cond_40
    return-void
.end method

###### Class com.huawei.openalliance.ad.download.app.g.a (com.huawei.openalliance.ad.download.app.g$a)
.class public interface abstract Lcom/huawei/openalliance/ad/download/app/g$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "a"
.end annotation


# virtual methods
.method public abstract Code(Z)V
.end method
