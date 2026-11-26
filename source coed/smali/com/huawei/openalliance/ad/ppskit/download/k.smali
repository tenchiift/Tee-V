###### Class com.huawei.openalliance.ad.ppskit.download.k (com.huawei.openalliance.ad.ppskit.download.k)
.class public Lcom/huawei/openalliance/ad/ppskit/download/k;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# static fields
.field private static final a:Ljava/lang/String; = "DownloadWorker"

.field private static final b:I = 0x2710

.field private static final c:I = 0x3

.field private static final d:I = 0x1f4


# instance fields
.field private e:Landroid/content/Context;

.field private f:Lcom/huawei/openalliance/ad/ppskit/download/e;

.field private g:Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;

.field private h:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lcom/huawei/openalliance/ad/ppskit/download/f;",
            ">;"
        }
    .end annotation
.end field

.field private i:Z

.field private j:Z

.field private final k:[B

.field private l:I

.field private m:Z


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/download/e;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/k;->i:Z

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/k;->j:Z

    new-array v0, v0, [B

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/k;->k:[B

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/k;->m:Z

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/download/k;->f:Lcom/huawei/openalliance/ad/ppskit/download/e;

    iget-object p1, p1, Lcom/huawei/openalliance/ad/ppskit/download/e;->b:Landroid/content/Context;

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/download/k;->e:Landroid/content/Context;

    return-void
.end method

.method private a(Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;Ljava/io/File;)Lcom/huawei/openalliance/ad/ppskit/download/f;
    .registers 11

    const/4 v0, 0x1

    const/4 v1, 0x0

    :try_start_2
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->t()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2
    :try_end_a
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_a} :catch_31
    .catch Lcom/huawei/openalliance/ad/ppskit/je; {:try_start_2 .. :try_end_a} :catch_2f
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_2 .. :try_end_a} :catch_2d
    .catch Ljava/security/KeyStoreException; {:try_start_2 .. :try_end_a} :catch_2b
    .catch Ljava/lang/IllegalStateException; {:try_start_2 .. :try_end_a} :catch_29

    const/4 v3, 0x0

    const-string v4, "DownloadWorker"

    if-nez v2, :cond_33

    :try_start_f
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->u()I

    move-result v2

    iget-object v5, p0, Lcom/huawei/openalliance/ad/ppskit/download/k;->f:Lcom/huawei/openalliance/ad/ppskit/download/e;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->v()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Lcom/huawei/openalliance/ad/ppskit/download/e;->b(Ljava/lang/String;)I

    move-result v5

    if-ge v2, v5, :cond_33

    const-string v2, "create connection with redirected url"

    invoke-static {v4, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->t()Ljava/lang/String;

    move-result-object v2

    goto :goto_5c

    :catch_29
    move-exception p1

    goto :goto_78

    :catch_2b
    move-exception p1

    goto :goto_7c

    :catch_2d
    move-exception p1

    goto :goto_80

    :catch_2f
    move-exception p1

    goto :goto_84

    :catch_31
    move-exception p2

    goto :goto_88

    :cond_33
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->s()Z

    move-result v2

    if-eqz v2, :cond_53

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->c()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_53

    const-string v2, "create connection with safe url"

    invoke-static {v4, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->c()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v1}, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->f(Ljava/lang/String;)V

    invoke-virtual {p1, v3}, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->h(I)V

    goto :goto_5c

    :cond_53
    const-string v2, "create connection with normal url"

    invoke-static {v4, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->b()Ljava/lang/String;

    move-result-object v2

    :goto_5c
    const-string v5, "url: %s"

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/utils/dp;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    new-array v7, v0, [Ljava/lang/Object;

    aput-object v6, v7, v3

    invoke-static {v4, v5, v7}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/download/k;->e:Landroid/content/Context;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->h()J

    move-result-wide v4

    invoke-static {v3, v2, v4, v5}, Lcom/huawei/openalliance/ad/ppskit/download/f;->a(Landroid/content/Context;Ljava/lang/String;J)Lcom/huawei/openalliance/ad/ppskit/download/f;

    move-result-object v1

    invoke-direct {p0, v1, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/download/k;->a(Lcom/huawei/openalliance/ad/ppskit/download/f;Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;Ljava/io/File;)Lcom/huawei/openalliance/ad/ppskit/download/f;

    move-result-object p1
    :try_end_77
    .catch Ljava/io/IOException; {:try_start_f .. :try_end_77} :catch_31
    .catch Lcom/huawei/openalliance/ad/ppskit/je; {:try_start_f .. :try_end_77} :catch_2f
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_f .. :try_end_77} :catch_2d
    .catch Ljava/security/KeyStoreException; {:try_start_f .. :try_end_77} :catch_2b
    .catch Ljava/lang/IllegalStateException; {:try_start_f .. :try_end_77} :catch_29

    return-object p1

    :goto_78
    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    throw p1

    :goto_7c
    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    throw p1

    :goto_80
    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    throw p1

    :goto_84
    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    throw p1

    :goto_88
    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->d(I)V

    throw p2
.end method

.method private a(Lcom/huawei/openalliance/ad/ppskit/download/f;Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;Ljava/io/File;)Lcom/huawei/openalliance/ad/ppskit/download/f;
    .registers 15

    const-string v0, "checkConn start"

    const-string v1, "DownloadWorker"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x0

    const/4 v2, 0x2

    const/4 v3, 0x1

    :try_start_a
    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/download/j;->a(Lcom/huawei/openalliance/ad/ppskit/download/f;)J

    move-result-wide v4
    :try_end_e
    .catch Lcom/huawei/openalliance/ad/ppskit/download/j$a; {:try_start_a .. :try_end_e} :catch_4a

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->g()J

    move-result-wide v6

    const-wide/16 v8, 0x0

    cmp-long v10, v6, v8

    if-lez v10, :cond_44

    cmp-long v6, v4, v8

    if-lez v6, :cond_44

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->g()J

    move-result-wide v6

    cmp-long v8, v6, v4

    if-eqz v8, :cond_44

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->g()J

    move-result-wide v6

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    new-array v2, v2, [Ljava/lang/Object;

    aput-object v6, v2, v0

    aput-object v4, v2, v3

    const-string v0, "task size:%s, header size:%s"

    invoke-static {v1, v0, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    const-string v0, "checkConn - may be hijacked, switch to safe url"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0, p1, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/download/k;->b(Lcom/huawei/openalliance/ad/ppskit/download/f;Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;Ljava/io/File;)Lcom/huawei/openalliance/ad/ppskit/download/f;

    move-result-object p1

    :cond_44
    const-string p2, "checkConn end"

    invoke-static {v1, p2}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-object p1

    :catch_4a
    move-exception v4

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->u()I

    move-result v5

    add-int/2addr v5, v3

    invoke-virtual {p2, v5}, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->h(I)V

    invoke-virtual {v4}, Lcom/huawei/openalliance/ad/ppskit/download/j$a;->a()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p2, v4}, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->f(Ljava/lang/String;)V

    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/download/k;->f:Lcom/huawei/openalliance/ad/ppskit/download/e;

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->v()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Lcom/huawei/openalliance/ad/ppskit/download/e;->b(Ljava/lang/String;)I

    move-result v4

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->u()I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    new-array v2, v2, [Ljava/lang/Object;

    aput-object v5, v2, v0

    aput-object v6, v2, v3

    const-string v0, "checkConn - url is redirected [count: %d, max: %d]"

    invoke-static {v1, v0, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->t()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_98

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->u()I

    move-result v0

    if-gt v0, v4, :cond_98

    const-string v0, "checkConn - connect with redirected url"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    invoke-direct {p0, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/download/k;->a(Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;Ljava/io/File;)Lcom/huawei/openalliance/ad/ppskit/download/f;

    move-result-object p1

    return-object p1

    :cond_98
    invoke-direct {p0, p1, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/download/k;->b(Lcom/huawei/openalliance/ad/ppskit/download/f;Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;Ljava/io/File;)Lcom/huawei/openalliance/ad/ppskit/download/f;

    move-result-object p1

    return-object p1
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/download/k;)Lcom/huawei/openalliance/ad/ppskit/download/f;
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/download/k;->d()Lcom/huawei/openalliance/ad/ppskit/download/f;

    move-result-object p0

    return-object p0
.end method

.method private a(Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;JJLcom/huawei/openalliance/ad/ppskit/beans/inner/DownloadBlockInfo;)V
    .registers 15

    const-string v0, "DownloadWorker"

    const-wide/16 v1, 0x0

    cmp-long v3, p2, v1

    if-nez v3, :cond_e

    const-string p1, "speed log - no start time"

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_e
    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->d()J

    move-result-wide v3

    sub-long v5, v3, p2

    cmp-long v7, v5, v1

    if-lez v7, :cond_86

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->r()Z

    move-result v1

    if-nez v1, :cond_35

    if-eqz p6, :cond_21

    goto :goto_26

    :cond_21
    new-instance p6, Lcom/huawei/openalliance/ad/ppskit/beans/inner/DownloadBlockInfo;

    invoke-direct {p6}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/DownloadBlockInfo;-><init>()V

    :goto_26
    invoke-virtual {p6, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/DownloadBlockInfo;->a(J)V

    invoke-virtual {p6, v3, v4}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/DownloadBlockInfo;->b(J)V

    invoke-virtual {p6, p4, p5}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/DownloadBlockInfo;->c(J)V

    invoke-virtual {p1, p6}, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->a(Lcom/huawei/openalliance/ad/ppskit/beans/inner/DownloadBlockInfo;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->I()V

    :cond_35
    const-wide/32 p1, 0x186a0

    mul-long p1, p1, p4

    div-long/2addr p1, v5

    const-wide/16 v1, 0x64

    div-long/2addr p1, v1

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p3

    invoke-static {p4, p5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p6

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const/4 v2, 0x3

    new-array v3, v2, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object p3, v3, v4

    const/4 p3, 0x1

    aput-object p6, v3, p3

    const/4 p6, 0x2

    aput-object v1, v3, p6

    const-string v1, "download complete - total time: %d(ms) total download size: %d(bytes) avg. speed: %d(bytes/s)"

    invoke-static {v0, v1, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lx;->a()Lcom/huawei/openalliance/ad/ppskit/lx;

    move-result-object v1

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-static {p4, p5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p4

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/download/k;->e:Landroid/content/Context;

    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/utils/cf;->d(Landroid/content/Context;)I

    move-result p2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    const/4 p5, 0x4

    new-array p5, p5, [Ljava/lang/Object;

    aput-object v3, p5, v4

    aput-object p4, p5, p3

    aput-object p1, p5, p6

    aput-object p2, p5, v2

    const-string p1, "download complete - total time: %d(ms) total download size: %d(bytes) avg. speed: %d(bytes/s), network type: %d"

    invoke-virtual {v1, v0, p1, p5}, Lcom/huawei/openalliance/ad/ppskit/lx;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void

    :cond_86
    const-string p1, "speed log - duration <= 0"

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private declared-synchronized a(Lcom/huawei/openalliance/ad/ppskit/download/f;)V
    .registers 3

    monitor-enter p0

    :try_start_1
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/k;->h:Ljava/lang/ref/WeakReference;
    :try_end_8
    .catchall {:try_start_1 .. :try_end_8} :catchall_a

    monitor-exit p0

    return-void

    :catchall_a
    move-exception p1

    :try_start_b
    monitor-exit p0
    :try_end_c
    .catchall {:try_start_b .. :try_end_c} :catchall_a

    throw p1
.end method

.method private a(Z)V
    .registers 5

    const-string v0, "DownloadWorker"

    if-eqz p1, :cond_11

    :try_start_4
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/download/k;->f:Lcom/huawei/openalliance/ad/ppskit/download/e;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/download/k;->g:Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;

    invoke-virtual {p1, v1}, Lcom/huawei/openalliance/ad/ppskit/download/e;->j(Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;)V
    :try_end_b
    .catchall {:try_start_4 .. :try_end_b} :catchall_c

    goto :goto_11

    :catchall_c
    const-string p1, "call manager.onDownloadFail Exception"

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_11
    :goto_11
    :try_start_11
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/download/k;->c()Z

    move-result p1

    if-eqz p1, :cond_26

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/download/k;->g:Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->q()I

    move-result p1

    const/4 v1, 0x1

    if-ne p1, v1, :cond_26

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/download/k;->g:Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;

    const/4 v1, 0x0

    invoke-virtual {p1, v1}, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->e(I)V

    :cond_26
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/download/k;->g:Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;

    const/4 v1, 0x0

    invoke-virtual {p1, v1}, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->a(Lcom/huawei/openalliance/ad/ppskit/download/k;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/download/k;->f:Lcom/huawei/openalliance/ad/ppskit/download/e;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/download/k;->g:Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;

    invoke-virtual {p1, v2}, Lcom/huawei/openalliance/ad/ppskit/download/e;->a(Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;)V

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/download/k;->g:Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;
    :try_end_35
    .catchall {:try_start_11 .. :try_end_35} :catchall_36

    goto :goto_3b

    :catchall_36
    const-string p1, "run Exception"

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;)V

    :goto_3b
    return-void
.end method

.method private static a(Lcom/huawei/openalliance/ad/ppskit/download/f;Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;)Z
    .registers 6

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->h()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long p1, v0, v2

    if-lez p1, :cond_15

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/download/f;->b()I

    move-result p0

    const/16 p1, 0xce

    if-ne p0, p1, :cond_13

    goto :goto_15

    :cond_13
    const/4 p0, 0x0

    return p0

    :cond_15
    :goto_15
    const/4 p0, 0x1

    return p0
.end method

.method private b(Lcom/huawei/openalliance/ad/ppskit/download/f;Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;Ljava/io/File;)Lcom/huawei/openalliance/ad/ppskit/download/f;
    .registers 9

    const-string v0, "checkConn - try Safe Url"

    const-string v1, "DownloadWorker"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->s()Z

    move-result v0

    const/4 v2, 0x0

    const-wide/16 v3, 0x0

    if-nez v0, :cond_3e

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->c()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_3e

    invoke-static {p3}, Lcom/huawei/openalliance/ad/ppskit/utils/ao;->e(Ljava/io/File;)Z

    move-result v0

    if-eqz v0, :cond_3e

    const-string v0, "checkConn - switch to safe url ok"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    invoke-virtual {p2, v3, v4}, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->b(J)V

    invoke-virtual {p2, v3, v4}, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->c(J)V

    const/4 p1, 0x1

    invoke-virtual {p2, p1}, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->c(Z)V

    invoke-virtual {p2, v2}, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->f(Ljava/lang/String;)V

    const/4 p1, 0x0

    invoke-virtual {p2, p1}, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->h(I)V

    invoke-direct {p0, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/download/k;->a(Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;Ljava/io/File;)Lcom/huawei/openalliance/ad/ppskit/download/f;

    move-result-object p1

    return-object p1

    :cond_3e
    const-string v0, "checkConn - fail to switch to safe url, stop downloading"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x3

    invoke-virtual {p2, v0}, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->d(I)V

    invoke-virtual {p3}, Ljava/io/File;->length()J

    move-result-wide v0

    cmp-long p2, v0, v3

    if-gtz p2, :cond_52

    invoke-static {p3}, Lcom/huawei/openalliance/ad/ppskit/utils/ao;->b(Ljava/io/File;)V

    :cond_52
    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    return-object v2
.end method

.method private declared-synchronized b(Z)V
    .registers 2

    monitor-enter p0

    :try_start_1
    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/download/k;->i:Z
    :try_end_3
    .catchall {:try_start_1 .. :try_end_3} :catchall_5

    monitor-exit p0

    return-void

    :catchall_5
    move-exception p1

    :try_start_6
    monitor-exit p0
    :try_end_7
    .catchall {:try_start_6 .. :try_end_7} :catchall_5

    throw p1
.end method

.method private b()Z
    .registers 3

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/download/k;->c()Z

    move-result v0

    if-nez v0, :cond_13

    const-wide/16 v0, 0x64

    :try_start_8
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_b
    .catch Ljava/lang/InterruptedException; {:try_start_8 .. :try_end_b} :catch_c

    goto :goto_13

    :catch_c
    const-string v0, "DownloadWorker"

    const-string v1, "exception occur when wait for sync cancel"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_13
    :goto_13
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/download/k;->c()Z

    move-result v0

    if-eqz v0, :cond_1b

    const/4 v0, 0x0

    return v0

    :cond_1b
    const/4 v0, 0x1

    return v0
.end method

.method private b(Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;)Z
    .registers 9

    const-string v0, "DownloadWorker"

    :try_start_2
    const-string v1, "takeTask, taskId:%s, priority:%s, seqNum:%s"

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->o()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->l()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->n()J

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    const/4 v5, 0x3

    new-array v5, v5, [Ljava/lang/Object;

    const/4 v6, 0x0

    aput-object v2, v5, v6

    const/4 v2, 0x1

    aput-object v3, v5, v2

    const/4 v3, 0x2

    aput-object v4, v5, v3

    invoke-static {v0, v1, v5}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    const/4 v1, 0x0

    invoke-virtual {p1, v1}, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->a(Lcom/huawei/openalliance/ad/ppskit/beans/inner/DownloadBlockInfo;)V

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/download/k;->c(Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;)Z

    move-result v1

    if-nez v1, :cond_41

    const-string v1, "executeTask, network error, taskId:%s"

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->o()Ljava/lang/String;

    move-result-object v3

    new-array v2, v2, [Ljava/lang/Object;

    aput-object v3, v2, v6

    invoke-static {v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return v6

    :catchall_3f
    move-exception v1

    goto :goto_51

    :cond_41
    invoke-virtual {p1, p0}, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->a(Lcom/huawei/openalliance/ad/ppskit/download/k;)V

    invoke-virtual {p1, v3}, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->e(I)V

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/download/k;->d(Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;)Z

    move-result v1

    if-eqz v1, :cond_50

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/download/k;->d(Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;)Z
    :try_end_50
    .catchall {:try_start_2 .. :try_end_50} :catchall_3f

    :cond_50
    return v6

    :goto_51
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "executeTask Exception, taskId:"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->o()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/dp;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x5

    invoke-static {p1, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(ILjava/lang/Throwable;)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/download/k;->b()Z

    move-result p1

    return p1
.end method

.method private b(Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;Ljava/io/File;)Z
    .registers 8

    const-string v0, "download complete"

    const-string v1, "DownloadWorker"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/download/k;->c()Z

    move-result v0

    if-nez v0, :cond_69

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->L()Z

    move-result v0

    if-eqz v0, :cond_35

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->d()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, p2}, Lcom/huawei/openalliance/ad/ppskit/utils/ao;->a(Ljava/lang/String;Ljava/io/File;)Z

    move-result v0

    if-nez v0, :cond_35

    const-string v0, "onDownloadCompleted, check file sha256 failed"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/download/k;->c(Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;Ljava/io/File;)Z

    move-result v0

    if-nez v0, :cond_34

    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/utils/ao;->b(Ljava/io/File;)V

    const/4 p2, 0x4

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->d(I)V

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/download/k;->f:Lcom/huawei/openalliance/ad/ppskit/download/e;

    invoke-virtual {p2, p1}, Lcom/huawei/openalliance/ad/ppskit/download/e;->j(Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;)V

    :cond_34
    return v0

    :cond_35
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->P()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_41

    const-string v0, "normal"

    :cond_41
    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/download/k;->e:Landroid/content/Context;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->e()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->N()Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentResource;

    move-result-object v4

    invoke-static {v2, p2, v3, v4, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/ao;->a(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentResource;Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_63

    const-string p2, "download success"

    invoke-static {v1, p2}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/download/k;->f:Lcom/huawei/openalliance/ad/ppskit/download/e;

    const/16 v0, 0x64

    invoke-virtual {p2, p1, v0}, Lcom/huawei/openalliance/ad/ppskit/download/e;->b(Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;I)V

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/download/k;->f:Lcom/huawei/openalliance/ad/ppskit/download/e;

    invoke-virtual {p2, p1}, Lcom/huawei/openalliance/ad/ppskit/download/e;->h(Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;)V

    goto :goto_7c

    :cond_63
    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/download/k;->f:Lcom/huawei/openalliance/ad/ppskit/download/e;

    invoke-virtual {p2, p1}, Lcom/huawei/openalliance/ad/ppskit/download/e;->j(Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;)V

    goto :goto_7c

    :cond_69
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->r()Z

    move-result v0

    if-eqz v0, :cond_7c

    const-string v0, "onDownloadCompleted - task is cancelled"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/utils/ao;->b(Ljava/io/File;)V

    const-wide/16 v0, 0x0

    invoke-virtual {p1, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->b(J)V

    :cond_7c
    :goto_7c
    const/4 p1, 0x0

    return p1
.end method

.method private declared-synchronized c()Z
    .registers 2

    monitor-enter p0

    :try_start_1
    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/k;->i:Z
    :try_end_3
    .catchall {:try_start_1 .. :try_end_3} :catchall_5

    monitor-exit p0

    return v0

    :catchall_5
    move-exception v0

    :try_start_6
    monitor-exit p0
    :try_end_7
    .catchall {:try_start_6 .. :try_end_7} :catchall_5

    throw v0
.end method

.method private c(Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;)Z
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/k;->f:Lcom/huawei/openalliance/ad/ppskit/download/e;

    iget-object v0, v0, Lcom/huawei/openalliance/ad/ppskit/download/e;->b:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/cf;->e(Landroid/content/Context;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_15

    const/4 v0, 0x5

    :goto_c
    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->d(I)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/k;->f:Lcom/huawei/openalliance/ad/ppskit/download/e;

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/download/e;->j(Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;)V

    return v1

    :cond_15
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->p()Z

    move-result v0

    if-nez v0, :cond_27

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/k;->f:Lcom/huawei/openalliance/ad/ppskit/download/e;

    iget-object v0, v0, Lcom/huawei/openalliance/ad/ppskit/download/e;->b:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/cf;->c(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_27

    const/4 v0, 0x6

    goto :goto_c

    :cond_27
    const/4 p1, 0x1

    return p1
.end method

.method private c(Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;Ljava/io/File;)Z
    .registers 7

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->s()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_35

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->c()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_35

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/k;->e:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/cf;->c(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_35

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->c(Z)V

    const-wide/16 v2, 0x0

    invoke-virtual {p1, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->b(J)V

    invoke-virtual {p1, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->c(J)V

    const/4 v2, 0x0

    invoke-virtual {p1, v2}, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->f(Ljava/lang/String;)V

    invoke-virtual {p1, v1}, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->h(I)V

    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/utils/ao;->b(Ljava/io/File;)V

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/download/k;->f:Lcom/huawei/openalliance/ad/ppskit/download/e;

    invoke-virtual {p2, p1}, Lcom/huawei/openalliance/ad/ppskit/download/e;->i(Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;)V

    return v0

    :cond_35
    return v1
.end method

.method private declared-synchronized d()Lcom/huawei/openalliance/ad/ppskit/download/f;
    .registers 2

    monitor-enter p0

    :try_start_1
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/k;->h:Ljava/lang/ref/WeakReference;

    if-eqz v0, :cond_e

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/huawei/openalliance/ad/ppskit/download/f;
    :try_end_b
    .catchall {:try_start_1 .. :try_end_b} :catchall_c

    goto :goto_f

    :catchall_c
    move-exception v0

    goto :goto_11

    :cond_e
    const/4 v0, 0x0

    :goto_f
    monitor-exit p0

    return-object v0

    :goto_11
    :try_start_11
    monitor-exit p0
    :try_end_12
    .catchall {:try_start_11 .. :try_end_12} :catchall_c

    throw v0
.end method

.method private d(Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;)Z
    .registers 36

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    const-string v0, "need control speed: "

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->a(Lcom/huawei/openalliance/ad/ppskit/beans/inner/DownloadBlockInfo;)V

    const/4 v4, 0x0

    invoke-direct {v1, v4}, Lcom/huawei/openalliance/ad/ppskit/download/k;->b(Z)V

    iget-object v5, v1, Lcom/huawei/openalliance/ad/ppskit/download/k;->e:Landroid/content/Context;

    invoke-static {v5, v2}, Lcom/huawei/openalliance/ad/ppskit/download/j;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;)Z

    move-result v5

    const/4 v6, 0x1

    const/16 v7, 0x64

    const-string v8, "DownloadWorker"

    if-eqz v5, :cond_35

    const-string v0, "download - file already downloaded"

    invoke-static {v8, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    instance-of v0, v2, Lcom/huawei/openalliance/ad/ppskit/ja;

    if-eqz v0, :cond_2a

    move-object v0, v2

    check-cast v0, Lcom/huawei/openalliance/ad/ppskit/ja;

    invoke-virtual {v0, v6}, Lcom/huawei/openalliance/ad/ppskit/ja;->g(Z)V

    :cond_2a
    iget-object v0, v1, Lcom/huawei/openalliance/ad/ppskit/download/k;->f:Lcom/huawei/openalliance/ad/ppskit/download/e;

    invoke-virtual {v0, v2, v7}, Lcom/huawei/openalliance/ad/ppskit/download/e;->b(Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;I)V

    iget-object v0, v1, Lcom/huawei/openalliance/ad/ppskit/download/k;->f:Lcom/huawei/openalliance/ad/ppskit/download/e;

    invoke-virtual {v0, v2}, Lcom/huawei/openalliance/ad/ppskit/download/e;->h(Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;)V

    return v4

    :cond_35
    invoke-direct/range {p0 .. p1}, Lcom/huawei/openalliance/ad/ppskit/download/k;->e(Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;)Ljava/io/File;

    move-result-object v9

    :try_start_39
    invoke-direct {v1, v2, v9}, Lcom/huawei/openalliance/ad/ppskit/download/k;->a(Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;Ljava/io/File;)Lcom/huawei/openalliance/ad/ppskit/download/f;

    move-result-object v12
    :try_end_3d
    .catch Ljava/io/IOException; {:try_start_39 .. :try_end_3d} :catch_2ac
    .catchall {:try_start_39 .. :try_end_3d} :catchall_2a5

    if-nez v12, :cond_62

    :try_start_3f
    iget-object v0, v1, Lcom/huawei/openalliance/ad/ppskit/download/k;->f:Lcom/huawei/openalliance/ad/ppskit/download/e;

    invoke-virtual {v0, v2}, Lcom/huawei/openalliance/ad/ppskit/download/e;->j(Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;)V
    :try_end_44
    .catch Ljava/io/IOException; {:try_start_3f .. :try_end_44} :catch_56
    .catchall {:try_start_3f .. :try_end_44} :catchall_50

    invoke-static {v3}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    invoke-static {v3}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    if-eqz v12, :cond_4f

    invoke-static {v12}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    :cond_4f
    return v4

    :catchall_50
    move-exception v0

    move-object v11, v3

    :goto_52
    move-object/from16 v21, v12

    goto/16 :goto_2be

    :catch_56
    move-exception v0

    move-object v7, v3

    move-object v10, v7

    move-object v11, v10

    move-object/from16 v21, v12

    const-wide/16 v3, 0x0

    const-wide/16 v5, 0x0

    goto/16 :goto_2ba

    :cond_62
    :try_start_62
    invoke-direct {v1, v12}, Lcom/huawei/openalliance/ad/ppskit/download/k;->a(Lcom/huawei/openalliance/ad/ppskit/download/f;)V

    invoke-static {v12}, Lcom/huawei/openalliance/ad/ppskit/download/j;->b(Lcom/huawei/openalliance/ad/ppskit/download/f;)Lcom/huawei/openalliance/ad/ppskit/beans/inner/HttpConnection;

    move-result-object v5

    invoke-virtual {v2, v5}, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->a(Lcom/huawei/openalliance/ad/ppskit/beans/inner/HttpConnection;)V

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->h()J

    move-result-wide v13

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->g()J

    move-result-wide v15
    :try_end_74
    .catch Ljava/io/IOException; {:try_start_62 .. :try_end_74} :catch_29c
    .catchall {:try_start_62 .. :try_end_74} :catchall_290

    const-wide/16 v17, 0x0

    sub-long v10, v15, v13

    :try_start_78
    invoke-virtual {v2, v13, v14}, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->c(J)V

    invoke-virtual {v9}, Ljava/io/File;->getParent()Ljava/lang/String;

    move-result-object v5

    invoke-static {v10, v11, v5}, Lcom/huawei/openalliance/ad/ppskit/utils/ao;->a(JLjava/lang/String;)Z

    move-result v5
    :try_end_83
    .catch Ljava/io/IOException; {:try_start_78 .. :try_end_83} :catch_297
    .catchall {:try_start_78 .. :try_end_83} :catchall_290

    move-object/from16 v19, v3

    const/4 v3, 0x2

    if-nez v5, :cond_ae

    :try_start_88
    invoke-virtual {v2, v3}, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->d(I)V

    iget-object v0, v1, Lcom/huawei/openalliance/ad/ppskit/download/k;->f:Lcom/huawei/openalliance/ad/ppskit/download/e;

    invoke-virtual {v0, v2}, Lcom/huawei/openalliance/ad/ppskit/download/e;->j(Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;)V
    :try_end_90
    .catch Ljava/io/IOException; {:try_start_88 .. :try_end_90} :catch_a2
    .catchall {:try_start_88 .. :try_end_90} :catchall_9a

    invoke-static/range {v19 .. v19}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    invoke-static/range {v19 .. v19}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    invoke-static {v12}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    return v4

    :catchall_9a
    move-exception v0

    move-object/from16 v21, v12

    move-object/from16 v3, v19

    :goto_9f
    move-object v11, v3

    goto/16 :goto_2be

    :catch_a2
    move-exception v0

    :goto_a3
    move-object/from16 v21, v12

    :goto_a5
    move-wide/from16 v3, v17

    move-wide v5, v3

    move-object/from16 v7, v19

    move-object v10, v7

    move-object v11, v10

    goto/16 :goto_2ba

    :cond_ae
    :try_start_ae
    iget-boolean v5, v1, Lcom/huawei/openalliance/ad/ppskit/download/k;->m:Z

    if-eqz v5, :cond_bf

    invoke-direct {v1}, Lcom/huawei/openalliance/ad/ppskit/download/k;->c()Z

    move-result v5

    if-nez v5, :cond_bf

    iput-boolean v4, v1, Lcom/huawei/openalliance/ad/ppskit/download/k;->m:Z

    iget-object v5, v1, Lcom/huawei/openalliance/ad/ppskit/download/k;->f:Lcom/huawei/openalliance/ad/ppskit/download/e;

    invoke-virtual {v5, v2}, Lcom/huawei/openalliance/ad/ppskit/download/e;->g(Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;)V

    :cond_bf
    const-string v5, "download start, totalSize: %s leftSize: %s"

    invoke-static/range {v15 .. v16}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v20

    invoke-static {v10, v11}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v10
    :try_end_c9
    .catch Ljava/io/IOException; {:try_start_ae .. :try_end_c9} :catch_a2
    .catchall {:try_start_ae .. :try_end_c9} :catchall_9a

    :try_start_c9
    new-array v3, v3, [Ljava/lang/Object;

    aput-object v20, v3, v4

    aput-object v10, v3, v6
    :try_end_cf
    .catch Ljava/io/IOException; {:try_start_c9 .. :try_end_cf} :catch_28d
    .catchall {:try_start_c9 .. :try_end_cf} :catchall_9a

    :try_start_cf
    invoke-static {v8, v5, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v3, v1, Lcom/huawei/openalliance/ad/ppskit/download/k;->f:Lcom/huawei/openalliance/ad/ppskit/download/e;

    invoke-virtual {v3}, Lcom/huawei/openalliance/ad/ppskit/download/e;->e()I

    move-result v3

    new-instance v10, Ljava/io/BufferedInputStream;

    invoke-virtual {v12}, Lcom/huawei/openalliance/ad/ppskit/download/f;->a()Ljava/io/InputStream;

    move-result-object v5

    invoke-direct {v10, v5, v3}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;I)V
    :try_end_e1
    .catch Ljava/io/IOException; {:try_start_cf .. :try_end_e1} :catch_a2
    .catchall {:try_start_cf .. :try_end_e1} :catchall_9a

    :try_start_e1
    invoke-static {v12, v2}, Lcom/huawei/openalliance/ad/ppskit/download/k;->a(Lcom/huawei/openalliance/ad/ppskit/download/f;Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;)Z

    move-result v5
    :try_end_e5
    .catch Ljava/io/IOException; {:try_start_e1 .. :try_end_e5} :catch_101
    .catchall {:try_start_e1 .. :try_end_e5} :catchall_287

    if-nez v5, :cond_10c

    :try_start_e7
    invoke-virtual {v10, v13, v14}, Ljava/io/InputStream;->skip(J)J

    move-result-wide v20

    const-string v5, "server doesn\'t support continuous download, %s bytes skipped"

    invoke-static/range {v20 .. v21}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v11

    new-array v6, v6, [Ljava/lang/Object;

    aput-object v11, v6, v4

    invoke-static {v8, v5, v6}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_f8
    .catch Ljava/io/IOException; {:try_start_e7 .. :try_end_f8} :catch_101
    .catchall {:try_start_e7 .. :try_end_f8} :catchall_f9

    goto :goto_10c

    :catchall_f9
    move-exception v0

    move-object v3, v10

    move-object/from16 v21, v12

    :goto_fd
    move-object/from16 v11, v19

    goto/16 :goto_2be

    :catch_101
    move-exception v0

    move-object/from16 v21, v12

    move-wide/from16 v3, v17

    move-wide v5, v3

    move-object/from16 v7, v19

    move-object v11, v7

    goto/16 :goto_2ba

    :cond_10c
    :goto_10c
    :try_start_10c
    new-instance v11, Ljava/io/RandomAccessFile;

    const-string v5, "rwd"

    invoke-direct {v11, v9, v5}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V
    :try_end_113
    .catch Ljava/io/IOException; {:try_start_10c .. :try_end_113} :catch_101
    .catchall {:try_start_10c .. :try_end_113} :catchall_287

    :try_start_113
    invoke-virtual {v11, v13, v14}, Ljava/io/RandomAccessFile;->seek(J)V

    new-array v5, v3, [B

    new-instance v6, Lcom/huawei/openalliance/ad/ppskit/download/u;

    iget-object v7, v1, Lcom/huawei/openalliance/ad/ppskit/download/k;->f:Lcom/huawei/openalliance/ad/ppskit/download/e;

    invoke-direct {v6, v7, v3}, Lcom/huawei/openalliance/ad/ppskit/download/u;-><init>(Lcom/huawei/openalliance/ad/ppskit/download/e;I)V

    invoke-virtual {v6}, Lcom/huawei/openalliance/ad/ppskit/download/u;->a()Lcom/huawei/openalliance/ad/ppskit/download/u$a;

    move-result-object v3

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v0, v3, Lcom/huawei/openalliance/ad/ppskit/download/u$a;->b:Z

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v8, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    move-object v7, v5

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->d()J

    move-result-wide v4
    :try_end_139
    .catch Ljava/io/IOException; {:try_start_113 .. :try_end_139} :catch_280
    .catchall {:try_start_113 .. :try_end_139} :catchall_267

    move-object/from16 v21, v7

    :try_start_13b
    new-instance v7, Lcom/huawei/openalliance/ad/ppskit/beans/inner/DownloadBlockInfo;

    invoke-direct {v7}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/DownloadBlockInfo;-><init>()V
    :try_end_140
    .catch Ljava/io/IOException; {:try_start_13b .. :try_end_140} :catch_277
    .catchall {:try_start_13b .. :try_end_140} :catchall_267

    :try_start_140
    invoke-virtual {v7, v4, v5}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/DownloadBlockInfo;->a(J)V

    invoke-virtual {v2, v7}, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->a(Lcom/huawei/openalliance/ad/ppskit/beans/inner/DownloadBlockInfo;)V
    :try_end_146
    .catch Ljava/io/IOException; {:try_start_140 .. :try_end_146} :catch_270
    .catchall {:try_start_140 .. :try_end_146} :catchall_267

    move-wide/from16 v22, v17

    move-wide/from16 v25, v22

    const/16 v19, 0x0

    const/16 v24, 0x0

    :goto_14e
    :try_start_14e
    iget v0, v3, Lcom/huawei/openalliance/ad/ppskit/download/u$a;->a:I
    :try_end_150
    .catch Ljava/io/IOException; {:try_start_14e .. :try_end_150} :catch_269
    .catchall {:try_start_14e .. :try_end_150} :catchall_267

    move-object/from16 v27, v3

    move-wide/from16 v28, v4

    move-object/from16 v3, v21

    const/4 v4, 0x0

    :try_start_157
    invoke-virtual {v10, v3, v4, v0}, Ljava/io/InputStream;->read([BII)I

    move-result v5
    :try_end_15b
    .catch Ljava/io/IOException; {:try_start_157 .. :try_end_15b} :catch_171
    .catchall {:try_start_157 .. :try_end_15b} :catchall_267

    if-lez v5, :cond_168

    :try_start_15d
    invoke-direct {v1}, Lcom/huawei/openalliance/ad/ppskit/download/k;->c()Z

    move-result v4
    :try_end_161
    .catch Ljava/io/IOException; {:try_start_15d .. :try_end_161} :catch_237
    .catchall {:try_start_15d .. :try_end_161} :catchall_231

    if-eqz v4, :cond_17a

    :try_start_163
    const-string v0, "download canceled"

    invoke-static {v8, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_168
    .catch Ljava/io/IOException; {:try_start_163 .. :try_end_168} :catch_171
    .catchall {:try_start_163 .. :try_end_168} :catchall_16d

    :cond_168
    move-object v5, v1

    move-object/from16 v21, v12

    goto/16 :goto_23b

    :catchall_16d
    move-exception v0

    move-object v3, v10

    goto/16 :goto_52

    :catch_171
    move-exception v0

    :goto_172
    move-object/from16 v21, v12

    :goto_174
    move-wide/from16 v5, v22

    :goto_176
    move-wide/from16 v3, v28

    goto/16 :goto_2ba

    :cond_17a
    int-to-long v0, v5

    move-object/from16 v21, v12

    move-wide/from16 v30, v13

    add-long v12, v22, v0

    :try_start_181
    invoke-virtual {v7, v12, v13}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/DownloadBlockInfo;->c(J)V

    invoke-virtual {v6, v5}, Lcom/huawei/openalliance/ad/ppskit/download/u;->a(I)V

    const/4 v4, 0x0

    invoke-virtual {v11, v3, v4, v5}, Ljava/io/RandomAccessFile;->write([BII)V
    :try_end_18b
    .catch Ljava/io/IOException; {:try_start_181 .. :try_end_18b} :catch_1e6
    .catchall {:try_start_181 .. :try_end_18b} :catchall_1e2

    add-long v0, v30, v0

    cmp-long v5, v15, v17

    if-lez v5, :cond_1b0

    const-wide/16 v22, 0x64

    mul-long v22, v22, v0

    move v14, v5

    :try_start_196
    div-long v4, v22, v15

    long-to-int v5, v4

    const/4 v4, 0x0

    invoke-static {v4, v5}, Ljava/lang/Math;->max(II)I

    move-result v5

    const/16 v4, 0x64

    invoke-static {v4, v5}, Ljava/lang/Math;->min(II)I

    move-result v19
    :try_end_1a4
    .catch Ljava/io/IOException; {:try_start_196 .. :try_end_1a4} :catch_1ab
    .catchall {:try_start_196 .. :try_end_1a4} :catchall_1a7

    :goto_1a4
    move/from16 v4, v19

    goto :goto_1b2

    :catchall_1a7
    move-exception v0

    :goto_1a8
    move-object v3, v10

    goto/16 :goto_2be

    :catch_1ab
    move-exception v0

    move-object/from16 v1, p0

    :goto_1ae
    move-wide v5, v12

    goto :goto_176

    :cond_1b0
    move v14, v5

    goto :goto_1a4

    :goto_1b2
    :try_start_1b2
    invoke-virtual {v2, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->b(J)V

    cmp-long v5, v0, v15

    if-lez v5, :cond_1ea

    if-lez v14, :cond_1ea

    const-string v0, "downloading, check file size failed"

    invoke-static {v8, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1c0
    .catch Ljava/io/IOException; {:try_start_1b2 .. :try_end_1c0} :catch_1e6
    .catchall {:try_start_1b2 .. :try_end_1c0} :catchall_1e2

    move-object/from16 v5, p0

    :try_start_1c2
    invoke-direct {v5, v2, v9}, Lcom/huawei/openalliance/ad/ppskit/download/k;->c(Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;Ljava/io/File;)Z

    move-result v0

    if-nez v0, :cond_1d8

    invoke-static {v9}, Lcom/huawei/openalliance/ad/ppskit/utils/ao;->b(Ljava/io/File;)V

    const/4 v1, 0x3

    invoke-virtual {v2, v1}, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->d(I)V

    iget-object v1, v5, Lcom/huawei/openalliance/ad/ppskit/download/k;->f:Lcom/huawei/openalliance/ad/ppskit/download/e;

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/download/e;->j(Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;)V
    :try_end_1d4
    .catch Ljava/io/IOException; {:try_start_1c2 .. :try_end_1d4} :catch_1d5
    .catchall {:try_start_1c2 .. :try_end_1d4} :catchall_1a7

    goto :goto_1d8

    :catch_1d5
    move-exception v0

    :goto_1d6
    move-object v1, v5

    goto :goto_1ae

    :cond_1d8
    :goto_1d8
    invoke-static {v10}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    invoke-static {v11}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    invoke-static/range {v21 .. v21}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    return v0

    :catchall_1e2
    move-exception v0

    move-object/from16 v5, p0

    goto :goto_1a8

    :catch_1e6
    move-exception v0

    move-object/from16 v5, p0

    goto :goto_1d6

    :cond_1ea
    move-object/from16 v5, p0

    :try_start_1ec
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v22

    if-lez v14, :cond_208

    sub-int v14, v4, v24

    move-wide/from16 v30, v0

    const/16 v0, 0xa

    if-ge v14, v0, :cond_205

    sub-long v0, v22, v25

    const-wide/16 v32, 0x3e8

    cmp-long v14, v0, v32

    if-gtz v14, :cond_205

    :goto_202
    const/16 v0, 0x64

    goto :goto_20b

    :cond_205
    const/16 v0, 0x64

    goto :goto_20d

    :cond_208
    move-wide/from16 v30, v0

    goto :goto_202

    :goto_20b
    if-ne v4, v0, :cond_227

    :goto_20d
    iget-object v1, v5, Lcom/huawei/openalliance/ad/ppskit/download/k;->f:Lcom/huawei/openalliance/ad/ppskit/download/e;

    invoke-virtual {v1, v2, v4}, Lcom/huawei/openalliance/ad/ppskit/download/e;->b(Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;I)V
    :try_end_212
    .catch Ljava/io/IOException; {:try_start_1ec .. :try_end_212} :catch_1d5
    .catchall {:try_start_1ec .. :try_end_212} :catchall_1a7

    move/from16 v19, v4

    move/from16 v24, v19

    move-object v1, v5

    move-wide/from16 v25, v22

    move-wide/from16 v4, v28

    move-wide/from16 v22, v12

    move-object/from16 v12, v21

    :goto_21f
    move-wide/from16 v13, v30

    move-object/from16 v21, v3

    move-object/from16 v3, v27

    goto/16 :goto_14e

    :cond_227
    move/from16 v19, v4

    move-object v1, v5

    move-wide/from16 v22, v12

    move-object/from16 v12, v21

    move-wide/from16 v4, v28

    goto :goto_21f

    :catchall_231
    move-exception v0

    move-object v5, v1

    :goto_233
    move-object/from16 v21, v12

    goto/16 :goto_1a8

    :catch_237
    move-exception v0

    move-object v5, v1

    goto/16 :goto_172

    :goto_23b
    :try_start_23b
    instance-of v0, v2, Lcom/huawei/openalliance/ad/ppskit/ja;
    :try_end_23d
    .catch Ljava/io/IOException; {:try_start_23b .. :try_end_23d} :catch_253
    .catchall {:try_start_23b .. :try_end_23d} :catchall_263

    if-eqz v0, :cond_24d

    :try_start_23f
    move-object v0, v2

    check-cast v0, Lcom/huawei/openalliance/ad/ppskit/ja;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/ja;->b(Ljava/lang/Long;)V
    :try_end_24d
    .catch Ljava/io/IOException; {:try_start_23f .. :try_end_24d} :catch_253
    .catchall {:try_start_23f .. :try_end_24d} :catchall_1a7

    :cond_24d
    move-object v1, v5

    move-wide/from16 v5, v22

    move-wide/from16 v3, v28

    goto :goto_257

    :catch_253
    move-exception v0

    move-object v1, v5

    goto/16 :goto_174

    :goto_257
    :try_start_257
    invoke-direct/range {v1 .. v7}, Lcom/huawei/openalliance/ad/ppskit/download/k;->a(Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;JJLcom/huawei/openalliance/ad/ppskit/beans/inner/DownloadBlockInfo;)V

    invoke-direct {v1, v2, v9}, Lcom/huawei/openalliance/ad/ppskit/download/k;->b(Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;Ljava/io/File;)Z

    move-result v0
    :try_end_25e
    .catch Ljava/io/IOException; {:try_start_257 .. :try_end_25e} :catch_260
    .catchall {:try_start_257 .. :try_end_25e} :catchall_1a7

    goto/16 :goto_1d8

    :catch_260
    move-exception v0

    goto/16 :goto_2ba

    :catchall_263
    move-exception v0

    move-object v1, v5

    goto/16 :goto_1a8

    :catchall_267
    move-exception v0

    goto :goto_233

    :catch_269
    move-exception v0

    move-wide v3, v4

    move-object/from16 v21, v12

    move-wide/from16 v5, v22

    goto :goto_2ba

    :catch_270
    move-exception v0

    move-wide v3, v4

    move-object/from16 v21, v12

    move-wide/from16 v5, v17

    goto :goto_2ba

    :catch_277
    move-exception v0

    move-wide v3, v4

    move-object/from16 v21, v12

    move-wide/from16 v5, v17

    :goto_27d
    move-object/from16 v7, v19

    goto :goto_2ba

    :catch_280
    move-exception v0

    move-object/from16 v21, v12

    move-wide/from16 v3, v17

    move-wide v5, v3

    goto :goto_27d

    :catchall_287
    move-exception v0

    move-object/from16 v21, v12

    move-object v3, v10

    goto/16 :goto_fd

    :catch_28d
    move-exception v0

    goto/16 :goto_a3

    :catchall_290
    move-exception v0

    move-object/from16 v19, v3

    move-object/from16 v21, v12

    goto/16 :goto_9f

    :catch_297
    move-exception v0

    move-object/from16 v19, v3

    goto/16 :goto_a3

    :catch_29c
    move-exception v0

    move-object/from16 v19, v3

    move-object/from16 v21, v12

    const-wide/16 v17, 0x0

    goto/16 :goto_a5

    :catchall_2a5
    move-exception v0

    move-object/from16 v19, v3

    move-object v11, v3

    move-object/from16 v21, v11

    goto :goto_2be

    :catch_2ac
    move-exception v0

    move-object/from16 v19, v3

    const-wide/16 v17, 0x0

    move-wide/from16 v3, v17

    move-wide v5, v3

    move-object/from16 v7, v19

    move-object v10, v7

    move-object v11, v10

    move-object/from16 v21, v11

    :goto_2ba
    :try_start_2ba
    invoke-direct/range {v1 .. v7}, Lcom/huawei/openalliance/ad/ppskit/download/k;->a(Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;JJLcom/huawei/openalliance/ad/ppskit/beans/inner/DownloadBlockInfo;)V

    throw v0
    :try_end_2be
    .catchall {:try_start_2ba .. :try_end_2be} :catchall_1a7

    :goto_2be
    invoke-static {v3}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    invoke-static {v11}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    if-eqz v21, :cond_2c9

    invoke-static/range {v21 .. v21}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    :cond_2c9
    throw v0
.end method

.method private e(Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;)Ljava/io/File;
    .registers 6

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->f()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/io/File;

    invoke-direct {v1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_17

    invoke-virtual {v1}, Ljava/io/File;->length()J

    move-result-wide v2

    :goto_13
    invoke-virtual {p1, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->b(J)V

    return-object v1

    :cond_17
    invoke-virtual {v1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v2

    const-string v3, "DownloadWorker"

    if-eqz v2, :cond_29

    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result v2

    if-nez v2, :cond_2f

    :cond_29
    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/ao;->f(Ljava/io/File;)Z

    move-result v0

    if-eqz v0, :cond_45

    :cond_2f
    invoke-virtual {v1}, Ljava/io/File;->createNewFile()Z

    move-result v0

    if-eqz v0, :cond_38

    const-wide/16 v2, 0x0

    goto :goto_13

    :cond_38
    const-string p1, "failed to create new temp file"

    invoke-static {v3, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    new-instance p1, Ljava/io/IOException;

    const-string v0, "fail to create new temp file"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_45
    const-string p1, "failed to create dirs"

    invoke-static {v3, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    new-instance p1, Ljava/io/IOException;

    const-string v0, "fail to create dirs"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private e()Z
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/k;->k:[B

    monitor-enter v0

    :try_start_3
    iget-boolean v1, p0, Lcom/huawei/openalliance/ad/ppskit/download/k;->j:Z

    monitor-exit v0

    return v1

    :catchall_7
    move-exception v1

    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw v1
.end method


# virtual methods
.method public a()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/k;->k:[B

    monitor-enter v0

    const/4 v1, 0x1

    :try_start_4
    iput-boolean v1, p0, Lcom/huawei/openalliance/ad/ppskit/download/k;->j:Z

    monitor-exit v0

    return-void

    :catchall_8
    move-exception v1

    monitor-exit v0
    :try_end_a
    .catchall {:try_start_4 .. :try_end_a} :catchall_8

    throw v1
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;)V
    .registers 4

    if-eqz p1, :cond_3b

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/k;->g:Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_b

    goto :goto_3b

    :cond_b
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->K()Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask$a;

    move-result-object v0

    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask$a;->a:Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask$a;

    if-ne v0, v1, :cond_3b

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/download/k;->c()Z

    move-result v0

    if-nez v0, :cond_3b

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/download/k;->b(Z)V

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result v1

    if-eqz v1, :cond_33

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->o()Ljava/lang/String;

    move-result-object p1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    const-string p1, "DownloadWorker"

    const-string v1, "cancelCurrentTask, taskId:%s"

    invoke-static {p1, v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_33
    new-instance p1, Lcom/huawei/openalliance/ad/ppskit/download/k$1;

    invoke-direct {p1, p0}, Lcom/huawei/openalliance/ad/ppskit/download/k$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/download/k;)V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->d(Ljava/lang/Runnable;)V

    :cond_3b
    :goto_3b
    return-void
.end method

.method public run()V
    .registers 10

    const-string v0, "DownloadWorker"

    const-string v1, "[%s] running..."

    const/4 v2, 0x1

    new-array v3, v2, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object p0, v3, v4

    invoke-static {v0, v1, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/k;->g:Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;

    const/4 v0, 0x0

    :cond_11
    :goto_11
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/download/k;->e()Z

    move-result v1

    if-nez v1, :cond_e7

    :try_start_17
    monitor-enter p0
    :try_end_18
    .catchall {:try_start_17 .. :try_end_18} :catchall_90

    :goto_18
    :try_start_18
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/download/k;->f:Lcom/huawei/openalliance/ad/ppskit/download/e;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/download/e;->d()I

    move-result v1

    if-lez v1, :cond_32

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/download/k;->f:Lcom/huawei/openalliance/ad/ppskit/download/e;

    iget-object v1, v1, Lcom/huawei/openalliance/ad/ppskit/download/e;->b:Landroid/content/Context;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/cf;->e(Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_32

    const-wide/16 v5, 0x3e8

    invoke-virtual {p0, v5, v6}, Ljava/lang/Object;->wait(J)V

    goto :goto_18

    :catchall_30
    move-exception v1

    goto :goto_9d

    :cond_32
    monitor-exit p0
    :try_end_33
    .catchall {:try_start_18 .. :try_end_33} :catchall_30

    :try_start_33
    iput v4, p0, Lcom/huawei/openalliance/ad/ppskit/download/k;->l:I

    iput-boolean v2, p0, Lcom/huawei/openalliance/ad/ppskit/download/k;->m:Z

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/download/k;->f:Lcom/huawei/openalliance/ad/ppskit/download/e;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/download/e;->c()Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;

    move-result-object v1

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/download/k;->g:Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;

    if-eqz v1, :cond_94

    const/4 v0, 0x0

    :cond_42
    monitor-enter p0
    :try_end_43
    .catchall {:try_start_33 .. :try_end_43} :catchall_90

    if-eqz v0, :cond_7d

    :try_start_45
    iget v1, p0, Lcom/huawei/openalliance/ad/ppskit/download/k;->l:I

    sub-int/2addr v1, v2

    int-to-double v5, v1

    const-wide/high16 v7, 0x4000000000000000L    # 2.0

    invoke-static {v7, v8, v5, v6}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v5

    const-wide v7, 0x407f400000000000L    # 500.0

    mul-double v5, v5, v7

    double-to-long v5, v5

    const-string v1, "DownloadWorker"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "retry, interval:"

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v7, ", count:"

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v7, p0, Lcom/huawei/openalliance/ad/ppskit/download/k;->l:I

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0, v5, v6}, Ljava/lang/Object;->wait(J)V

    goto :goto_7d

    :catchall_7b
    move-exception v1

    goto :goto_92

    :cond_7d
    :goto_7d
    monitor-exit p0
    :try_end_7e
    .catchall {:try_start_45 .. :try_end_7e} :catchall_7b

    :try_start_7e
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/download/k;->g:Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;

    invoke-direct {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/download/k;->b(Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;)Z

    move-result v0

    if-eqz v0, :cond_94

    iget v1, p0, Lcom/huawei/openalliance/ad/ppskit/download/k;->l:I

    add-int/lit8 v3, v1, 0x1

    iput v3, p0, Lcom/huawei/openalliance/ad/ppskit/download/k;->l:I
    :try_end_8c
    .catchall {:try_start_7e .. :try_end_8c} :catchall_90

    const/4 v3, 0x3

    if-lt v1, v3, :cond_42

    goto :goto_94

    :catchall_90
    move-exception v1

    goto :goto_9f

    :goto_92
    :try_start_92
    monitor-exit p0
    :try_end_93
    .catchall {:try_start_92 .. :try_end_93} :catchall_7b

    :try_start_93
    throw v1
    :try_end_94
    .catchall {:try_start_93 .. :try_end_94} :catchall_90

    :cond_94
    :goto_94
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/download/k;->g:Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;

    if-eqz v1, :cond_11

    :goto_98
    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/download/k;->a(Z)V

    goto/16 :goto_11

    :goto_9d
    :try_start_9d
    monitor-exit p0
    :try_end_9e
    .catchall {:try_start_9d .. :try_end_9e} :catchall_30

    :try_start_9e
    throw v1
    :try_end_9f
    .catchall {:try_start_9e .. :try_end_9f} :catchall_90

    :goto_9f
    :try_start_9f
    const-string v3, "DownloadWorker"

    const-string v5, "run Throwable"

    invoke-static {v3, v5}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v3, 0x5

    invoke-static {v3, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(ILjava/lang/Throwable;)V

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/download/k;->g:Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;

    if-eqz v3, :cond_da

    instance-of v5, v3, Lcom/huawei/openalliance/ad/ppskit/ja;

    if-eqz v5, :cond_da

    check-cast v3, Lcom/huawei/openalliance/ad/ppskit/ja;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, ","

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Lcom/huawei/openalliance/ad/ppskit/ja;->m(Ljava/lang/String;)V
    :try_end_d7
    .catchall {:try_start_9f .. :try_end_d7} :catchall_d8

    goto :goto_da

    :catchall_d8
    move-exception v1

    goto :goto_df

    :cond_da
    :goto_da
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/download/k;->g:Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;

    if-eqz v1, :cond_11

    goto :goto_98

    :goto_df
    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/download/k;->g:Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;

    if-eqz v2, :cond_e6

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/download/k;->a(Z)V

    :cond_e6
    throw v1

    :cond_e7
    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 2

    const-string v0, "DownloadWorker"

    return-object v0
.end method

###### Class com.huawei.openalliance.ad.ppskit.download.k.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.download.k$1)
.class Lcom/huawei/openalliance/ad/ppskit/download/k$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/download/k;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/download/k;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/download/k$1;->a:Lcom/huawei/openalliance/ad/ppskit/download/k;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/k$1;->a:Lcom/huawei/openalliance/ad/ppskit/download/k;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/download/k;->a(Lcom/huawei/openalliance/ad/ppskit/download/k;)Lcom/huawei/openalliance/ad/ppskit/download/f;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    return-void
.end method
