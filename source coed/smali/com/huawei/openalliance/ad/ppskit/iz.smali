###### Class com.huawei.openalliance.ad.ppskit.iz (com.huawei.openalliance.ad.ppskit.iz)
.class public Lcom/huawei/openalliance/ad/ppskit/iz;
.super Lcom/huawei/openalliance/ad/ppskit/download/e;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/huawei/openalliance/ad/ppskit/download/e<",
        "Lcom/huawei/openalliance/ad/ppskit/ja;",
        ">;"
    }
.end annotation


# static fields
.field private static final g:Ljava/lang/String; = "VideoDownloadManager"

.field private static final h:Ljava/lang/String; = "tmp"

.field private static final i:Ljava/lang/String; = ".tmp"

.field private static j:Lcom/huawei/openalliance/ad/ppskit/iz;

.field private static final k:[B


# instance fields
.field private l:Lcom/huawei/openalliance/ad/ppskit/iy;

.field private m:Lcom/huawei/openalliance/ad/ppskit/iz$a;

.field private n:Landroid/content/BroadcastReceiver;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/4 v0, 0x0

    new-array v0, v0, [B

    sput-object v0, Lcom/huawei/openalliance/ad/ppskit/iz;->k:[B

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;)V
    .registers 4

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/download/e;-><init>(Landroid/content/Context;)V

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/iz$4;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/iz$4;-><init>(Lcom/huawei/openalliance/ad/ppskit/iz;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/iz;->n:Landroid/content/BroadcastReceiver;

    :try_start_a
    invoke-super {p0}, Lcom/huawei/openalliance/ad/ppskit/download/e;->a()V

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/iy;

    invoke-direct {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/iy;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/iz;->l:Lcom/huawei/openalliance/ad/ppskit/iy;

    invoke-super {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/download/e;->a(Lcom/huawei/openalliance/ad/ppskit/download/d;)V

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/iz$1;

    invoke-direct {v0, p0, p1}, Lcom/huawei/openalliance/ad/ppskit/iz$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/iz;Landroid/content/Context;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->d(Ljava/lang/Runnable;)V

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x18

    if-ge v0, v1, :cond_3c

    new-instance v0, Landroid/content/IntentFilter;

    const-string v1, "android.net.conn.CONNECTIVITY_CHANGE"

    invoke-direct {v0, v1}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    const-string v1, "android.net.wifi.WIFI_STATE_CHANGED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "android.net.wifi.STATE_CHANGE"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/iz;->n:Landroid/content/BroadcastReceiver;

    invoke-virtual {p1, v1, v0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    return-void

    :cond_3c
    new-instance p1, Lcom/huawei/openalliance/ad/ppskit/iz$a;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/e;->b:Landroid/content/Context;

    invoke-direct {p1, p0, v0}, Lcom/huawei/openalliance/ad/ppskit/iz$a;-><init>(Lcom/huawei/openalliance/ad/ppskit/iz;Landroid/content/Context;)V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/iz;->m:Lcom/huawei/openalliance/ad/ppskit/iz$a;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/iz$a;->a()V
    :try_end_48
    .catchall {:try_start_a .. :try_end_48} :catchall_49

    return-void

    :catchall_49
    const-string p1, "VideoDownloadManager"

    const-string v0, "initialize exception"

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/iz;)Landroid/content/Context;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/download/e;->b:Landroid/content/Context;

    return-object p0
.end method

.method private a(Lcom/huawei/openalliance/ad/ppskit/ix;Lcom/huawei/openalliance/ad/ppskit/ja;)Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentResource;
    .registers 5

    if-eqz p2, :cond_5c

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/ja;->A()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_5c

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentResource;

    invoke-direct {v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentResource;-><init>()V

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/ja;->U()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentResource;->a(I)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/ix;->a()Ljava/lang/Integer;

    move-result-object v1

    if-nez v1, :cond_2a

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/ja;->U()I

    move-result v1

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/io;->a(I)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    :cond_2a
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentResource;->b(I)V

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/ja;->A()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentResource;->c(Ljava/lang/String;)V

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/ja;->Q()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentResource;->b(Ljava/lang/String;)V

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/ja;->o()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentResource;->a(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/ix;->m()Z

    move-result p2

    xor-int/lit8 p2, p2, 0x1

    invoke-virtual {v0, p2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentResource;->c(I)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/ix;->m()Z

    move-result p1

    if-eqz p1, :cond_57

    const/4 p1, 0x3

    goto :goto_58

    :cond_57
    const/4 p1, 0x2

    :goto_58
    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentResource;->f(I)V

    return-object v0

    :cond_5c
    const/4 p1, 0x0

    return-object p1
.end method

.method public static a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/iz;
    .registers 3

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/iz;->k:[B

    monitor-enter v0

    :try_start_3
    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/iz;->j:Lcom/huawei/openalliance/ad/ppskit/iz;

    if-nez v1, :cond_11

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/iz;

    invoke-direct {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/iz;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/huawei/openalliance/ad/ppskit/iz;->j:Lcom/huawei/openalliance/ad/ppskit/iz;

    goto :goto_11

    :catchall_f
    move-exception p0

    goto :goto_15

    :cond_11
    :goto_11
    sget-object p0, Lcom/huawei/openalliance/ad/ppskit/iz;->j:Lcom/huawei/openalliance/ad/ppskit/iz;

    monitor-exit v0

    return-object p0

    :goto_15
    monitor-exit v0
    :try_end_16
    .catchall {:try_start_3 .. :try_end_16} :catchall_f

    throw p0
.end method

.method public static a(Landroid/content/Context;Ljava/lang/String;IZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/ja;
    .registers 9

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/ja$a;

    invoke-direct {v0}, Lcom/huawei/openalliance/ad/ppskit/ja$a;-><init>()V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/ja$a;->a(Z)Lcom/huawei/openalliance/ad/ppskit/ja$a;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/ja$a;->a(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/ja$a;

    move-result-object p1

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/ja$a;->a(I)Lcom/huawei/openalliance/ad/ppskit/ja$a;

    move-result-object p1

    invoke-virtual {p1, p4}, Lcom/huawei/openalliance/ad/ppskit/ja$a;->b(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/ja$a;

    move-result-object p1

    invoke-virtual {p1, p5}, Lcom/huawei/openalliance/ad/ppskit/ja$a;->c(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/ja$a;

    move-result-object p1

    invoke-virtual {p1, p6}, Lcom/huawei/openalliance/ad/ppskit/ja$a;->d(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/ja$a;

    move-result-object p1

    invoke-virtual {p1, p0}, Lcom/huawei/openalliance/ad/ppskit/ja$a;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/ja;

    move-result-object p0

    invoke-virtual {p0, p3}, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->e(Z)V

    return-object p0
.end method

.method private a(Lcom/huawei/openalliance/ad/ppskit/ja;IZLjava/lang/String;Ljava/io/File;)Lcom/huawei/openalliance/ad/ppskit/ja;
    .registers 14

    invoke-virtual {p5}, Ljava/io/File;->length()J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->b(J)V

    int-to-long v2, p2

    const-wide/16 v4, 0x0

    const/4 v6, 0x0

    cmp-long v7, v0, v2

    if-eqz v7, :cond_28

    if-nez p2, :cond_12

    goto :goto_28

    :cond_12
    if-gez v7, :cond_1e

    const-wide/16 p2, 0x64

    mul-long v0, v0, p2

    div-long/2addr v0, v2

    long-to-int p2, v0

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->f(I)V

    return-object p1

    :cond_1e
    invoke-static {p5}, Lcom/huawei/openalliance/ad/ppskit/utils/ao;->b(Ljava/io/File;)V

    invoke-virtual {p1, v6}, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->f(I)V

    invoke-virtual {p1, v4, v5}, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->b(J)V

    return-object p1

    :cond_28
    :goto_28
    if-eqz p3, :cond_3b

    invoke-static {p4, p5}, Lcom/huawei/openalliance/ad/ppskit/utils/ao;->a(Ljava/lang/String;Ljava/io/File;)Z

    move-result p2

    if-eqz p2, :cond_31

    goto :goto_3b

    :cond_31
    invoke-virtual {p1, v4, v5}, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->b(J)V

    invoke-virtual {p1, v6}, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->f(I)V

    invoke-static {p5}, Lcom/huawei/openalliance/ad/ppskit/utils/ao;->b(Ljava/io/File;)V

    return-object p1

    :cond_3b
    :goto_3b
    const/16 p2, 0x64

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->f(I)V

    const/4 p2, 0x3

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->c(I)V

    return-object p1
.end method

.method private a(Ljava/lang/String;IZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/ja;
    .registers 17

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_8

    return-object v1

    :cond_8
    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/download/e;->b:Landroid/content/Context;

    move-object v3, p1

    move v4, p2

    move v5, p3

    move-object v6, p4

    move-object v7, p5

    move-object v8, p6

    invoke-static/range {v2 .. v8}, Lcom/huawei/openalliance/ad/ppskit/iz;->a(Landroid/content/Context;Ljava/lang/String;IZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/ja;

    move-result-object p1

    invoke-static/range {p7 .. p7}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p5

    if-eqz p5, :cond_1d

    const-string p5, "normal"

    goto :goto_1f

    :cond_1d
    move-object/from16 p5, p7

    :goto_1f
    invoke-virtual {p1, p5}, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->i(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/e;->b:Landroid/content/Context;

    invoke-static {v0, p5}, Lcom/huawei/openalliance/ad/ppskit/im;->a(Landroid/content/Context;Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/ip;

    move-result-object p5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/e;->b:Landroid/content/Context;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->e()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p5, v0, v2}, Lcom/huawei/openalliance/ad/ppskit/ip;->c(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p5

    invoke-static {p5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_3d

    new-instance v1, Ljava/io/File;

    invoke-direct {v1, p5}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    :cond_3d
    if-eqz v1, :cond_4d

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result p5

    if-nez p5, :cond_46

    goto :goto_4d

    :cond_46
    move-object v3, p0

    move-object v4, p1

    move v5, p2

    move v6, p3

    move-object v7, p4

    move-object v8, v1

    goto :goto_5d

    :cond_4d
    :goto_4d
    new-instance v1, Ljava/io/File;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->f()Ljava/lang/String;

    move-result-object p5

    invoke-direct {v1, p5}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result p5

    if-nez p5, :cond_46

    return-object p1

    :goto_5d
    invoke-direct/range {v3 .. v8}, Lcom/huawei/openalliance/ad/ppskit/iz;->a(Lcom/huawei/openalliance/ad/ppskit/ja;IZLjava/lang/String;Ljava/io/File;)Lcom/huawei/openalliance/ad/ppskit/ja;

    move-result-object p1

    return-object p1
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/iz;Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/download/e;->c:Ljava/lang/String;

    return-object p1
.end method

.method private a(Ljava/lang/String;[Ljava/lang/String;)V
    .registers 12

    array-length v0, p2

    const/4 v1, 0x0

    :goto_2
    if-ge v1, v0, :cond_51

    aget-object v2, p2, v1

    const-string v3, ".tmp"

    invoke-virtual {v2, v3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_f

    goto :goto_4e

    :cond_f
    new-instance v3, Ljava/io/File;

    invoke-static {p1, v2}, La9/a;->d(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/io/File;->isDirectory()Z

    move-result v4

    if-eqz v4, :cond_1f

    goto :goto_4e

    :cond_1f
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    invoke-virtual {v3}, Ljava/io/File;->lastModified()J

    move-result-wide v6

    sub-long/2addr v4, v6

    const-wide/32 v6, 0xa4cb800

    cmp-long v8, v4, v6

    if-lez v8, :cond_4e

    const-string v4, "VideoDownloadManager"

    const-string v5, "remove timeout file"

    invoke-static {v4, v5}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/iz;->d(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/huawei/openalliance/ad/ppskit/download/e;->a(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;

    move-result-object v2

    if-eqz v2, :cond_4b

    instance-of v4, v2, Lcom/huawei/openalliance/ad/ppskit/ja;

    if-eqz v4, :cond_4b

    check-cast v2, Lcom/huawei/openalliance/ad/ppskit/ja;

    const/4 v3, 0x1

    invoke-virtual {p0, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/iz;->a(Lcom/huawei/openalliance/ad/ppskit/ja;Z)Z

    goto :goto_4e

    :cond_4b
    invoke-static {v3}, Lcom/huawei/openalliance/ad/ppskit/utils/ao;->b(Ljava/io/File;)V

    :cond_4e
    :goto_4e
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_51
    return-void
.end method

.method private a(Ljava/util/List;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/ppskit/ja;",
            ">;)V"
        }
    .end annotation

    invoke-static {p1}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_7
    :goto_7
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_26

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/huawei/openalliance/ad/ppskit/ja;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->q()I

    move-result v1

    const/4 v2, 0x2

    if-eq v1, v2, :cond_21

    const/16 v2, 0x64

    if-eq v1, v2, :cond_21

    const/4 v2, 0x3

    if-ne v1, v2, :cond_7

    :cond_21
    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/download/e;->a(Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;Z)Z

    goto :goto_7

    :cond_26
    return-void
.end method

.method public static synthetic b(Landroid/content/Context;)Ljava/lang/String;
    .registers 1

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/iz;->c(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private b(Lcom/huawei/openalliance/ad/ppskit/ix;Lcom/huawei/openalliance/ad/ppskit/ja;)V
    .registers 4

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/ix;->h()Z

    move-result v0

    invoke-virtual {p2, v0}, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->a(Z)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/ix;->l()I

    move-result v0

    invoke-virtual {p2, v0}, Lcom/huawei/openalliance/ad/ppskit/ja;->i(I)V

    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/iz;->a(Lcom/huawei/openalliance/ad/ppskit/ix;Lcom/huawei/openalliance/ad/ppskit/ja;)Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentResource;

    move-result-object p1

    invoke-virtual {p2, p1}, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentResource;)V

    return-void
.end method

.method public static synthetic b(Lcom/huawei/openalliance/ad/ppskit/iz;)V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/iz;->j()V

    return-void
.end method

.method private static c(Landroid/content/Context;)Ljava/lang/String;
    .registers 4

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return-object v0

    :cond_4
    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->f(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object p0

    if-nez p0, :cond_f

    return-object v0

    :cond_f
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/ao;->g(Ljava/io/File;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object p0, Ljava/io/File;->separator:Ljava/lang/String;

    const-string v1, "hiad"

    const-string v2, "placement"

    invoke-static {v0, p0, v1, p0, v2}, Landroidx/transition/j;->g(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static d(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    const-string v0, ".tmp"

    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    if-lez v0, :cond_e

    const/4 v1, 0x0

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_e
    const/4 p0, 0x0

    return-object p0
.end method

.method private j()V
    .registers 4

    :try_start_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/download/e;->c:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "tmp"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/io/File;

    invoke-direct {v1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->list()[Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_2d

    array-length v2, v1

    if-gtz v2, :cond_2a

    goto :goto_2d

    :cond_2a
    invoke-direct {p0, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/iz;->a(Ljava/lang/String;[Ljava/lang/String;)V
    :try_end_2d
    .catchall {:try_start_0 .. :try_end_2d} :catchall_2e

    :cond_2d
    :goto_2d
    return-void

    :catchall_2e
    const-string v0, "VideoDownloadManager"

    const-string v1, "deleteTimeoutFile exception"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public a(Lcom/huawei/openalliance/ad/ppskit/ix;)Lcom/huawei/openalliance/ad/ppskit/ja;
    .registers 15

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/ix;->c()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const-string v1, "VideoDownloadManager"

    const/4 v2, 0x0

    if-eqz v0, :cond_13

    const-string p1, "downloadVideo - empty video url"

    invoke-static {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-object v2

    :cond_13
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/ix;->g()Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/download/e;->a(Ljava/lang/Integer;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/ix;->c()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/da;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/download/e;->a(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;

    move-result-object v0

    instance-of v3, v0, Lcom/huawei/openalliance/ad/ppskit/ja;

    if-eqz v3, :cond_2e

    move-object v3, v0

    check-cast v3, Lcom/huawei/openalliance/ad/ppskit/ja;

    goto :goto_2f

    :cond_2e
    move-object v3, v2

    :goto_2f
    const/4 v4, 0x1

    if-nez v3, :cond_6c

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/ix;->c()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/ix;->d()I

    move-result v7

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/ix;->e()Z

    move-result v8

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/ix;->f()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/ix;->j()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/ix;->k()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/ix;->b()Ljava/lang/String;

    move-result-object v12

    move-object v5, p0

    invoke-direct/range {v5 .. v12}, Lcom/huawei/openalliance/ad/ppskit/iz;->a(Ljava/lang/String;IZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/ja;

    move-result-object v3

    if-nez v3, :cond_56

    return-object v2

    :cond_56
    invoke-direct {p0, p1, v3}, Lcom/huawei/openalliance/ad/ppskit/iz;->b(Lcom/huawei/openalliance/ad/ppskit/ix;Lcom/huawei/openalliance/ad/ppskit/ja;)V

    invoke-virtual {v3}, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->m()I

    move-result v0

    const/16 v1, 0x64

    if-lt v0, v1, :cond_68

    invoke-virtual {v3, v4}, Lcom/huawei/openalliance/ad/ppskit/ja;->g(Z)V

    invoke-virtual {p0, v3}, Lcom/huawei/openalliance/ad/ppskit/download/e;->h(Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;)V

    goto :goto_85

    :cond_68
    invoke-virtual {p0, v3}, Lcom/huawei/openalliance/ad/ppskit/iz;->a(Lcom/huawei/openalliance/ad/ppskit/ja;)Z

    goto :goto_85

    :cond_6c
    move-object v5, p0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->o()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dp;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-array v2, v4, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object v0, v2, v4

    const-string v0, "downloadVideo - task %s is already in queue, resume it"

    invoke-static {v1, v0, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-direct {p0, p1, v3}, Lcom/huawei/openalliance/ad/ppskit/iz;->b(Lcom/huawei/openalliance/ad/ppskit/ix;Lcom/huawei/openalliance/ad/ppskit/ja;)V

    invoke-virtual {p0, v3, v4}, Lcom/huawei/openalliance/ad/ppskit/download/e;->a(Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;Z)Z

    :goto_85
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/ix;->i()I

    move-result p1

    invoke-virtual {v3, p1}, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->e(I)V

    return-object v3
.end method

.method public a(I)V
    .registers 8

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/e;->f:Lcom/huawei/openalliance/ad/ppskit/download/g;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/download/g;->d()Ljava/util/List;

    move-result-object v0

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x1

    const-string v4, "VideoDownloadManager"

    if-eqz v1, :cond_21

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    new-array v5, v3, [Ljava/lang/Object;

    aput-object v1, v5, v2

    const-string v1, "pauseAllTask.begin, task.size:%s"

    invoke-static {v4, v1, v5}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_21
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_25
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_35

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/huawei/openalliance/ad/ppskit/ja;

    invoke-virtual {p0, v5, p1}, Lcom/huawei/openalliance/ad/ppskit/download/e;->b_(Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;I)V

    goto :goto_25

    :cond_35
    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result p1

    if-eqz p1, :cond_4c

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    new-array v0, v3, [Ljava/lang/Object;

    aput-object p1, v0, v2

    const-string p1, "pauseAllTask.end, task.size:%s"

    invoke-static {v4, p1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_4c
    return-void
.end method

.method public a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/download/d;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lcom/huawei/openalliance/ad/ppskit/download/d<",
            "Lcom/huawei/openalliance/ad/ppskit/ja;",
            ">;)V"
        }
    .end annotation

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    :cond_7
    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/da;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/iz;->l:Lcom/huawei/openalliance/ad/ppskit/iy;

    invoke-virtual {v0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/iy;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/download/d;)V

    return-void
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/ja;)Z
    .registers 6

    const/4 v0, 0x0

    const-string v1, "VideoDownloadManager"

    if-nez p1, :cond_b

    const-string p1, "cannot add task, task is null"

    invoke-static {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return v0

    :cond_b
    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result v2

    if-eqz v2, :cond_23

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/ja;->o()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/utils/dp;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    aput-object v2, v3, v0

    const-string v0, "addTask, taskid:%s"

    invoke-static {v1, v0, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_23
    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/iz$3;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/iz$3;-><init>(Lcom/huawei/openalliance/ad/ppskit/iz;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->a(Ljava/lang/Runnable;)V

    invoke-super {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/download/e;->c(Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;)Z

    move-result p1

    return p1
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/ja;Z)Z
    .registers 4

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0, p2}, Lcom/huawei/openalliance/ad/ppskit/download/e;->a(Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;ZZ)Z

    move-result p1

    return p1
.end method

.method public b()V
    .registers 4

    invoke-super {p0}, Lcom/huawei/openalliance/ad/ppskit/download/e;->b()V

    :try_start_3
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x18

    if-ge v0, v1, :cond_13

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/download/e;->b:Landroid/content/Context;

    if-eqz v2, :cond_13

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/iz;->n:Landroid/content/BroadcastReceiver;

    invoke-virtual {v2, v0}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    return-void

    :cond_13
    if-lt v0, v1, :cond_1c

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/iz;->m:Lcom/huawei/openalliance/ad/ppskit/iz$a;

    if-eqz v0, :cond_1c

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/iz$a;->b()V
    :try_end_1c
    .catchall {:try_start_3 .. :try_end_1c} :catchall_1d

    :cond_1c
    return-void

    :catchall_1d
    const-string v0, "VideoDownloadManager"

    const-string v1, "unregisterReceiver exception"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public b(I)V
    .registers 7

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/e;->f:Lcom/huawei/openalliance/ad/ppskit/download/g;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/download/g;->c()Ljava/util/List;

    move-result-object v0

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_21

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    aput-object v1, v3, v2

    const-string v1, "VideoDownloadManager"

    const-string v4, "resumeAllTask, task.size:%s"

    invoke-static {v1, v4, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_21
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    if-gtz v1, :cond_28

    goto :goto_45

    :cond_28
    invoke-static {v0}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_2f
    :goto_2f
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_45

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/huawei/openalliance/ad/ppskit/ja;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->q()I

    move-result v3

    if-ne v3, p1, :cond_2f

    invoke-virtual {p0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/download/e;->a(Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;Z)Z

    goto :goto_2f

    :cond_45
    :goto_45
    return-void
.end method

.method public b(Lcom/huawei/openalliance/ad/ppskit/ja;)V
    .registers 3

    if-nez p1, :cond_3

    return-void

    :cond_3
    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/huawei/openalliance/ad/ppskit/download/e;->b_(Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;I)V

    return-void
.end method

.method public b(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/download/d;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lcom/huawei/openalliance/ad/ppskit/download/d<",
            "Lcom/huawei/openalliance/ad/ppskit/ja;",
            ">;)V"
        }
    .end annotation

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    :cond_7
    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/da;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/iz;->l:Lcom/huawei/openalliance/ad/ppskit/iy;

    invoke-virtual {v0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/iy;->b(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/download/d;)V

    return-void
.end method

.method public c(Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/e;->c:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_15

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/iz$2;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/iz$2;-><init>(Lcom/huawei/openalliance/ad/ppskit/iz;)V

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

    const-string v2, "tmp"

    invoke-static {v0, v1, v2, v1, p1}, La0/f;->d(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, ".tmp"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public synthetic c(Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;)Z
    .registers 2

    check-cast p1, Lcom/huawei/openalliance/ad/ppskit/ja;

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/iz;->a(Lcom/huawei/openalliance/ad/ppskit/ja;)Z

    move-result p1

    return p1
.end method

.method public h()V
    .registers 2

    const/16 v0, 0x64

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/iz;->a(I)V

    return-void
.end method

.method public i()V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/e;->f:Lcom/huawei/openalliance/ad/ppskit/download/g;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/download/g;->c()Ljava/util/List;

    move-result-object v0

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result v1

    if-eqz v1, :cond_21

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v1, v2, v3

    const-string v1, "VideoDownloadManager"

    const-string v3, "resumeAllTask, task.size:%s"

    invoke-static {v1, v3, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_21
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    if-gtz v1, :cond_28

    return-void

    :cond_28
    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/iz;->a(Ljava/util/List;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.iz.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.iz$1)
.class Lcom/huawei/openalliance/ad/ppskit/iz$1;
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

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/iz;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/iz;Landroid/content/Context;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/iz$1;->b:Lcom/huawei/openalliance/ad/ppskit/iz;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/iz$1;->a:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/iz$1;->b:Lcom/huawei/openalliance/ad/ppskit/iz;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/iz$1;->a:Landroid/content/Context;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/iz;->b(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/iz;->a(Lcom/huawei/openalliance/ad/ppskit/iz;Ljava/lang/String;)Ljava/lang/String;

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.iz.AnonymousClass2 (com.huawei.openalliance.ad.ppskit.iz$2)
.class Lcom/huawei/openalliance/ad/ppskit/iz$2;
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
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/iz;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/iz;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/iz$2;->a:Lcom/huawei/openalliance/ad/ppskit/iz;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/iz$2;->a:Lcom/huawei/openalliance/ad/ppskit/iz;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/iz;->a(Lcom/huawei/openalliance/ad/ppskit/iz;)Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/iz;->b(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public synthetic call()Ljava/lang/Object;
    .registers 2

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/iz$2;->a()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class com.huawei.openalliance.ad.ppskit.iz.AnonymousClass3 (com.huawei.openalliance.ad.ppskit.iz$3)
.class Lcom/huawei/openalliance/ad/ppskit/iz$3;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/iz;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/iz;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/iz$3;->a:Lcom/huawei/openalliance/ad/ppskit/iz;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/iz$3;->a:Lcom/huawei/openalliance/ad/ppskit/iz;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/iz;->b(Lcom/huawei/openalliance/ad/ppskit/iz;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.iz.AnonymousClass4 (com.huawei.openalliance.ad.ppskit.iz$4)
.class Lcom/huawei/openalliance/ad/ppskit/iz$4;
.super Landroid/content/BroadcastReceiver;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/iz;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/iz;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/iz$4;->a:Lcom/huawei/openalliance/ad/ppskit/iz;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 5

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result v0

    if-eqz v0, :cond_17

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p2

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p2, v0, v1

    const-string p2, "VideoDownloadManager"

    const-string v1, "networkReceiver.onReceive, action:%s"

    invoke-static {p2, v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_17
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/iz$4$1;

    invoke-direct {p2, p0, p1}, Lcom/huawei/openalliance/ad/ppskit/iz$4$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/iz$4;Landroid/content/Context;)V

    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->e(Ljava/lang/Runnable;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.iz.AnonymousClass4.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.iz$4$1)
.class Lcom/huawei/openalliance/ad/ppskit/iz$4$1;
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

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/iz$4;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/iz$4;Landroid/content/Context;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/iz$4$1;->b:Lcom/huawei/openalliance/ad/ppskit/iz$4;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/iz$4$1;->a:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/iz$4$1;->a:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/cf;->e(Landroid/content/Context;)Z

    move-result v0

    const/4 v1, 0x2

    if-eqz v0, :cond_22

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/iz$4$1;->a:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/cf;->c(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_12

    goto :goto_22

    :cond_12
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/iz$4$1;->a:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/cf;->c(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_21

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/iz$4$1;->b:Lcom/huawei/openalliance/ad/ppskit/iz$4;

    iget-object v0, v0, Lcom/huawei/openalliance/ad/ppskit/iz$4;->a:Lcom/huawei/openalliance/ad/ppskit/iz;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/iz;->b(I)V

    :cond_21
    return-void

    :cond_22
    :goto_22
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/iz$4$1;->b:Lcom/huawei/openalliance/ad/ppskit/iz$4;

    iget-object v0, v0, Lcom/huawei/openalliance/ad/ppskit/iz$4;->a:Lcom/huawei/openalliance/ad/ppskit/iz;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/iz;->a(I)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.iz.a (com.huawei.openalliance.ad.ppskit.iz$a)
.class Lcom/huawei/openalliance/ad/ppskit/iz$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "a"
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/iz;

.field private final b:Landroid/content/Context;

.field private c:Landroid/net/ConnectivityManager$NetworkCallback;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/iz;Landroid/content/Context;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/iz$a;->a:Lcom/huawei/openalliance/ad/ppskit/iz;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance p1, Lcom/huawei/openalliance/ad/ppskit/iz$a$1;

    invoke-direct {p1, p0}, Lcom/huawei/openalliance/ad/ppskit/iz$a$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/iz$a;)V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/iz$a;->c:Landroid/net/ConnectivityManager$NetworkCallback;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/iz$a;->b:Landroid/content/Context;

    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/iz$a;)Landroid/content/Context;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/iz$a;->b:Landroid/content/Context;

    return-object p0
.end method


# virtual methods
.method public a()V
    .registers 5

    :try_start_0
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/iz$a;->b:Landroid/content/Context;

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

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/iz$a;->c:Landroid/net/ConnectivityManager$NetworkCallback;

    invoke-virtual {v0, v1, v2}, Landroid/net/ConnectivityManager;->registerNetworkCallback(Landroid/net/NetworkRequest;Landroid/net/ConnectivityManager$NetworkCallback;)V
    :try_end_26
    .catchall {:try_start_0 .. :try_end_26} :catchall_27

    return-void

    :catchall_27
    const-string v0, "VideoDownloadManager"

    const-string v1, "register all network callback exception."

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public b()V
    .registers 4

    :try_start_0
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/iz$a;->c:Landroid/net/ConnectivityManager$NetworkCallback;

    if-eqz v0, :cond_19

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/iz$a;->b:Landroid/content/Context;

    const-string v1, "connectivity"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/ConnectivityManager;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/iz$a;->c:Landroid/net/ConnectivityManager$NetworkCallback;

    invoke-virtual {v0, v1}, Landroid/net/ConnectivityManager;->unregisterNetworkCallback(Landroid/net/ConnectivityManager$NetworkCallback;)V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/iz$a;->c:Landroid/net/ConnectivityManager$NetworkCallback;
    :try_end_16
    .catchall {:try_start_0 .. :try_end_16} :catchall_17

    return-void

    :catchall_17
    move-exception v0

    goto :goto_1a

    :cond_19
    return-void

    :goto_1a
    const-string v1, "VideoDownloadManager"

    const-string v2, "destroy "

    invoke-static {v2, v1, v0}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.iz.a.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.iz$a$1)
.class Lcom/huawei/openalliance/ad/ppskit/iz$a$1;
.super Landroid/net/ConnectivityManager$NetworkCallback;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/iz$a;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/iz$a;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/iz$a$1;->a:Lcom/huawei/openalliance/ad/ppskit/iz$a;

    invoke-direct {p0}, Landroid/net/ConnectivityManager$NetworkCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onAvailable(Landroid/net/Network;)V
    .registers 5

    invoke-super {p0, p1}, Landroid/net/ConnectivityManager$NetworkCallback;->onAvailable(Landroid/net/Network;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/iz$a$1;->a:Lcom/huawei/openalliance/ad/ppskit/iz$a;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/iz$a;->a(Lcom/huawei/openalliance/ad/ppskit/iz$a;)Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result v0

    if-eqz v0, :cond_28

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/cf;->d(Landroid/content/Context;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    const-string v0, "VideoDownloadManager"

    const-string v2, "net onAvailable, active netType: %s, [0:UNKNOWN, 1:ETHERNET, 2:WIFI, 4/5/6/7:2G/3G/4G/5G]"

    invoke-static {v0, v2, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_28
    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/iz$a$1$1;

    invoke-direct {v0, p0, p1}, Lcom/huawei/openalliance/ad/ppskit/iz$a$1$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/iz$a$1;Landroid/content/Context;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->e(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onLost(Landroid/net/Network;)V
    .registers 5

    invoke-super {p0, p1}, Landroid/net/ConnectivityManager$NetworkCallback;->onLost(Landroid/net/Network;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/iz$a$1;->a:Lcom/huawei/openalliance/ad/ppskit/iz$a;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/iz$a;->a(Lcom/huawei/openalliance/ad/ppskit/iz$a;)Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result v0

    if-eqz v0, :cond_28

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/cf;->d(Landroid/content/Context;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    const-string v0, "VideoDownloadManager"

    const-string v2, "net onLost, active netType: %s, [0:UNKNOWN, 1:ETHERNET, 2:WIFI, 4/5/6/7:2G/3G/4G/5G]"

    invoke-static {v0, v2, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_28
    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/iz$a$1$2;

    invoke-direct {v0, p0, p1}, Lcom/huawei/openalliance/ad/ppskit/iz$a$1$2;-><init>(Lcom/huawei/openalliance/ad/ppskit/iz$a$1;Landroid/content/Context;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->e(Ljava/lang/Runnable;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.iz.a.AnonymousClass1.RunnableC01551 (com.huawei.openalliance.ad.ppskit.iz$a$1$1)
.class Lcom/huawei/openalliance/ad/ppskit/iz$a$1$1;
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

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/iz$a$1;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/iz$a$1;Landroid/content/Context;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/iz$a$1$1;->b:Lcom/huawei/openalliance/ad/ppskit/iz$a$1;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/iz$a$1$1;->a:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/iz$a$1$1;->a:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/cf;->e(Landroid/content/Context;)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v1, v2, v3

    const-string v1, "VideoDownloadManager"

    const-string v3, "network connected: %s"

    invoke-static {v1, v3, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    if-eqz v0, :cond_2b

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/iz$a$1$1;->a:Landroid/content/Context;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/cf;->c(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_2b

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/iz$a$1$1;->b:Lcom/huawei/openalliance/ad/ppskit/iz$a$1;

    iget-object v0, v0, Lcom/huawei/openalliance/ad/ppskit/iz$a$1;->a:Lcom/huawei/openalliance/ad/ppskit/iz$a;

    iget-object v0, v0, Lcom/huawei/openalliance/ad/ppskit/iz$a;->a:Lcom/huawei/openalliance/ad/ppskit/iz;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/iz;->i()V

    return-void

    :cond_2b
    if-eqz v0, :cond_37

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/iz$a$1$1;->a:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/cf;->c(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_36

    goto :goto_37

    :cond_36
    return-void

    :cond_37
    :goto_37
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/iz$a$1$1;->b:Lcom/huawei/openalliance/ad/ppskit/iz$a$1;

    iget-object v0, v0, Lcom/huawei/openalliance/ad/ppskit/iz$a$1;->a:Lcom/huawei/openalliance/ad/ppskit/iz$a;

    iget-object v0, v0, Lcom/huawei/openalliance/ad/ppskit/iz$a;->a:Lcom/huawei/openalliance/ad/ppskit/iz;

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/iz;->a(I)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.iz.a.AnonymousClass1.AnonymousClass2 (com.huawei.openalliance.ad.ppskit.iz$a$1$2)
.class Lcom/huawei/openalliance/ad/ppskit/iz$a$1$2;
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

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/iz$a$1;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/iz$a$1;Landroid/content/Context;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/iz$a$1$2;->b:Lcom/huawei/openalliance/ad/ppskit/iz$a$1;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/iz$a$1$2;->a:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/iz$a$1$2;->a:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/cf;->e(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_1a

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/iz$a$1$2;->a:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/cf;->c(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_1a

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/iz$a$1$2;->b:Lcom/huawei/openalliance/ad/ppskit/iz$a$1;

    iget-object v0, v0, Lcom/huawei/openalliance/ad/ppskit/iz$a$1;->a:Lcom/huawei/openalliance/ad/ppskit/iz$a;

    iget-object v0, v0, Lcom/huawei/openalliance/ad/ppskit/iz$a;->a:Lcom/huawei/openalliance/ad/ppskit/iz;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/iz;->i()V

    return-void

    :cond_1a
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/iz$a$1$2;->a:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/cf;->e(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_2c

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/iz$a$1$2;->a:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/cf;->c(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_2b

    goto :goto_2c

    :cond_2b
    return-void

    :cond_2c
    :goto_2c
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/iz$a$1$2;->b:Lcom/huawei/openalliance/ad/ppskit/iz$a$1;

    iget-object v0, v0, Lcom/huawei/openalliance/ad/ppskit/iz$a$1;->a:Lcom/huawei/openalliance/ad/ppskit/iz$a;

    iget-object v0, v0, Lcom/huawei/openalliance/ad/ppskit/iz$a;->a:Lcom/huawei/openalliance/ad/ppskit/iz;

    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/iz;->a(I)V

    return-void
.end method
