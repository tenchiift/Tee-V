###### Class com.huawei.openalliance.ad.ppskit.ip (com.huawei.openalliance.ad.ppskit.ip)
.class public Lcom/huawei/openalliance/ad/ppskit/ip;
.super Ljava/lang/Object;


# static fields
.field private static final a:Ljava/lang/String; = "diskcache"

.field private static final b:Ljava/lang/String; = "new_diskcache"


# instance fields
.field private c:Lcom/huawei/openalliance/ad/ppskit/iq;

.field private d:Lcom/huawei/openalliance/ad/ppskit/ir;

.field private final e:[B

.field private f:Ljava/lang/String;

.field private g:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    new-array v0, v0, [B

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ip;->e:[B

    const-string v0, "DiskCacheManager_"

    invoke-static {v0, p2}, Landroidx/appcompat/widget/y;->e(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ip;->f:Ljava/lang/String;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/ip;->g:Ljava/lang/String;

    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/ip;->k(Landroid/content/Context;Ljava/lang/String;)Z

    return-void
.end method

.method private a(Landroid/content/Context;Z)Lcom/huawei/openalliance/ad/ppskit/iq;
    .registers 6

    const-string v0, "init diskcache error:"

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/ip;->e:[B

    monitor-enter v1

    :try_start_5
    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/ip;->c:Lcom/huawei/openalliance/ad/ppskit/iq;

    if-nez v2, :cond_18

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/ip;->f:Ljava/lang/String;

    const-string v0, "fileDiskCache is null, recreate"

    invoke-static {p2, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/ip;->g:Ljava/lang/String;

    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/ip;->k(Landroid/content/Context;Ljava/lang/String;)Z

    goto :goto_43

    :catchall_16
    move-exception p1

    goto :goto_47

    :cond_18
    if-eqz p2, :cond_43

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/iq;->a()Ljava/io/File;

    move-result-object p2
    :try_end_1e
    .catchall {:try_start_5 .. :try_end_1e} :catchall_16

    if-eqz p2, :cond_29

    :try_start_20
    invoke-virtual {p2}, Ljava/io/File;->exists()Z

    move-result p2

    if-nez p2, :cond_43

    goto :goto_29

    :catch_27
    move-exception p1

    goto :goto_32

    :cond_29
    :goto_29
    const/4 p2, 0x0

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/ip;->c:Lcom/huawei/openalliance/ad/ppskit/iq;

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/ip;->g:Ljava/lang/String;

    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/ip;->k(Landroid/content/Context;Ljava/lang/String;)Z
    :try_end_31
    .catch Ljava/lang/Exception; {:try_start_20 .. :try_end_31} :catch_27
    .catchall {:try_start_20 .. :try_end_31} :catchall_16

    goto :goto_43

    :goto_32
    :try_start_32
    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/ip;->f:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_43
    :goto_43
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/ip;->c:Lcom/huawei/openalliance/ad/ppskit/iq;

    monitor-exit v1

    return-object p1

    :goto_47
    monitor-exit v1
    :try_end_48
    .catchall {:try_start_32 .. :try_end_48} :catchall_16

    throw p1
.end method

.method public static a(Landroid/content/Context;Ljava/lang/String;)Ljava/io/File;
    .registers 7

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->f(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object p0

    if-nez p0, :cond_c

    const/4 p0, 0x0

    return-object p0

    :cond_c
    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/String;)Z

    move-result v0

    const-string v1, "pps"

    if-nez v0, :cond_33

    const-string v0, "normal"

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->d(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1d

    goto :goto_33

    :cond_1d
    new-instance v0, Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v3, Ljava/io/File;->separator:Ljava/lang/String;

    const-string v4, "new_diskcache"

    invoke-static {v2, v3, v1, v3, v4}, La0/f;->d(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v2, v3, p1}, La0/a;->c(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p0, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0

    :cond_33
    :goto_33
    new-instance p1, Ljava/io/File;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v2, Ljava/io/File;->separator:Ljava/lang/String;

    const-string v3, "diskcache"

    invoke-static {v0, v2, v1, v2, v3}, Landroidx/transition/j;->g(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, p0, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object p1
.end method

.method public static b(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "diskcache://"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/da;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static c(Ljava/lang/String;)Z
    .registers 2

    if-eqz p0, :cond_c

    const-string v0, "diskcache://"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_c

    const/4 p0, 0x1

    return p0

    :cond_c
    const/4 p0, 0x0

    return p0
.end method

.method public static d(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    if-eqz p0, :cond_11

    const-string v0, "diskcache://"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_11

    const/16 v0, 0xc

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_11
    const/4 p0, 0x0

    return-object p0
.end method

.method private k(Landroid/content/Context;Ljava/lang/String;)Z
    .registers 10

    const/4 v0, 0x0

    if-nez p1, :cond_4

    return v0

    :cond_4
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1, p2}, Lcom/huawei/openalliance/ad/ppskit/ip;->a(Landroid/content/Context;Ljava/lang/String;)Ljava/io/File;

    move-result-object v1

    if-nez v1, :cond_f

    return v0

    :cond_f
    :try_start_f
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x1d

    if-lt v2, v3, :cond_1f

    new-instance v2, Lcom/huawei/openalliance/ad/ppskit/ir;

    invoke-direct {v2, v1}, Lcom/huawei/openalliance/ad/ppskit/ir;-><init>(Ljava/io/File;)V

    :goto_1a
    iput-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/ip;->d:Lcom/huawei/openalliance/ad/ppskit/ir;

    goto :goto_29

    :catchall_1d
    move-exception v2

    goto :goto_2f

    :cond_1f
    new-instance v2, Lcom/huawei/openalliance/ad/ppskit/ir;

    invoke-virtual {v1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Lcom/huawei/openalliance/ad/ppskit/ir;-><init>(Ljava/lang/String;)V

    goto :goto_1a

    :goto_29
    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/ip;->d:Lcom/huawei/openalliance/ad/ppskit/ir;

    invoke-virtual {v2}, Landroid/os/FileObserver;->startWatching()V
    :try_end_2e
    .catchall {:try_start_f .. :try_end_2e} :catchall_1d

    goto :goto_49

    :goto_2f
    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/ip;->f:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v4

    const-string v5, "start fileListener failed, "

    invoke-virtual {v5, v4}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v3, 0x3

    invoke-static {v3, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(ILjava/lang/Throwable;)V

    const/4 v2, 0x0

    iput-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/ip;->d:Lcom/huawei/openalliance/ad/ppskit/ir;

    :goto_49
    :try_start_49
    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/handlers/ConfigSpHandler;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/jw;

    move-result-object v2

    invoke-interface {v2}, Lcom/huawei/openalliance/ad/ppskit/jw;->T()J

    move-result-wide v3

    const-wide/32 v5, 0x100000

    mul-long v3, v3, v5

    invoke-interface {v2}, Lcom/huawei/openalliance/ad/ppskit/jw;->U()I

    move-result v5

    new-instance v6, Lcom/huawei/openalliance/ad/ppskit/iq;

    invoke-direct {v6, v1, v3, v4, v5}, Lcom/huawei/openalliance/ad/ppskit/iq;-><init>(Ljava/io/File;JI)V

    iput-object v6, p0, Lcom/huawei/openalliance/ad/ppskit/ip;->c:Lcom/huawei/openalliance/ad/ppskit/iq;

    invoke-virtual {v6, p0}, Lcom/huawei/openalliance/ad/ppskit/iq;->a(Lcom/huawei/openalliance/ad/ppskit/ip;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/ip;->c:Lcom/huawei/openalliance/ad/ppskit/iq;

    invoke-interface {v2}, Lcom/huawei/openalliance/ad/ppskit/jw;->J()Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/iq;->b(J)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/ip;->c:Lcom/huawei/openalliance/ad/ppskit/iq;

    new-instance v2, Lcom/huawei/openalliance/ad/ppskit/in;

    invoke-direct {v2, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/in;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/iq;->a(Lcom/huawei/openalliance/ad/ppskit/is;)V
    :try_end_7b
    .catchall {:try_start_49 .. :try_end_7b} :catchall_7d

    const/4 p1, 0x1

    return p1

    :catchall_7d
    move-exception p1

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/ip;->f:Ljava/lang/String;

    const-string v1, "Unable to create disk cache "

    invoke-static {v1, p2, p1}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return v0
.end method


# virtual methods
.method public a(Landroid/content/Context;)J
    .registers 4

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/huawei/openalliance/ad/ppskit/ip;->a(Landroid/content/Context;Z)Lcom/huawei/openalliance/ad/ppskit/iq;

    move-result-object p1

    if-nez p1, :cond_a

    const-wide/16 v0, 0x0

    return-wide v0

    :cond_a
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/iq;->b()J

    move-result-wide v0

    return-wide v0
.end method

.method public a()V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ip;->e:[B

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/ip;->c:Lcom/huawei/openalliance/ad/ppskit/iq;

    const/4 v2, 0x0

    if-eqz v1, :cond_d

    iput-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/ip;->c:Lcom/huawei/openalliance/ad/ppskit/iq;

    goto :goto_d

    :catchall_b
    move-exception v1

    goto :goto_18

    :cond_d
    :goto_d
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/ip;->d:Lcom/huawei/openalliance/ad/ppskit/ir;

    if-eqz v1, :cond_16

    invoke-virtual {v1}, Landroid/os/FileObserver;->stopWatching()V

    iput-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/ip;->d:Lcom/huawei/openalliance/ad/ppskit/ir;

    :cond_16
    monitor-exit v0

    return-void

    :goto_18
    monitor-exit v0
    :try_end_19
    .catchall {:try_start_3 .. :try_end_19} :catchall_b

    throw v1
.end method

.method public a(Landroid/content/Context;I)V
    .registers 4

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/huawei/openalliance/ad/ppskit/ip;->a(Landroid/content/Context;Z)Lcom/huawei/openalliance/ad/ppskit/iq;

    move-result-object p1

    if-nez p1, :cond_8

    return-void

    :cond_8
    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/iq;->a(I)V

    return-void
.end method

.method public a(Landroid/content/Context;J)V
    .registers 5

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/huawei/openalliance/ad/ppskit/ip;->a(Landroid/content/Context;Z)Lcom/huawei/openalliance/ad/ppskit/iq;

    move-result-object p1

    if-nez p1, :cond_8

    return-void

    :cond_8
    invoke-virtual {p1, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/iq;->a(J)V

    return-void
.end method

.method public a(Landroid/content/Context;Ljava/lang/String;I)V
    .registers 5

    const/4 v0, 0x1

    invoke-direct {p0, p1, v0}, Lcom/huawei/openalliance/ad/ppskit/ip;->a(Landroid/content/Context;Z)Lcom/huawei/openalliance/ad/ppskit/iq;

    move-result-object p1

    if-nez p1, :cond_f

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/ip;->f:Ljava/lang/String;

    const-string p2, "fileDiskCache is null"

    invoke-static {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_f
    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/ip;->d(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1c

    invoke-virtual {p1, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/iq;->a(Ljava/lang/String;I)V

    :cond_1c
    return-void
.end method

.method public a(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentResource;)Z
    .registers 8

    const/4 v0, 0x1

    invoke-direct {p0, p1, v0}, Lcom/huawei/openalliance/ad/ppskit/ip;->a(Landroid/content/Context;Z)Lcom/huawei/openalliance/ad/ppskit/iq;

    move-result-object p1

    const/4 v1, 0x0

    if-nez p1, :cond_10

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/ip;->f:Ljava/lang/String;

    const-string p2, "fileDiskCache is null"

    invoke-static {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return v1

    :cond_10
    if-eqz p4, :cond_17

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/ip;->g:Ljava/lang/String;

    invoke-virtual {p4, v2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentResource;->e(Ljava/lang/String;)V

    :cond_17
    invoke-static {p3}, Lcom/huawei/openalliance/ad/ppskit/ip;->d(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    if-eqz p3, :cond_32

    if-eqz p2, :cond_32

    invoke-virtual {p2}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_32

    :try_start_25
    invoke-virtual {p1, p3, p2, p4}, Lcom/huawei/openalliance/ad/ppskit/iq;->a(Ljava/lang/String;Ljava/io/File;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentResource;)V
    :try_end_28
    .catch Ljava/lang/Exception; {:try_start_25 .. :try_end_28} :catch_29

    return v0

    :catch_29
    move-exception p1

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/ip;->f:Ljava/lang/String;

    const-string p3, "putOuterFileToCache "

    invoke-static {p1, p3, p2}, Lcom/applovin/impl/mediation/ads/d;->e(Ljava/lang/Exception;Ljava/lang/String;Ljava/lang/String;)V

    return v1

    :cond_32
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/ip;->f:Ljava/lang/String;

    const-string p2, "param error"

    invoke-static {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return v1
.end method

.method public a(Ljava/lang/String;)Z
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ip;->d:Lcom/huawei/openalliance/ad/ppskit/ir;

    if-eqz v0, :cond_9

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/ir;->a(Ljava/lang/String;)Z

    move-result p1

    return p1

    :cond_9
    const/4 p1, 0x0

    return p1
.end method

.method public b(Landroid/content/Context;)I
    .registers 3

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/huawei/openalliance/ad/ppskit/ip;->a(Landroid/content/Context;Z)Lcom/huawei/openalliance/ad/ppskit/iq;

    move-result-object p1

    if-nez p1, :cond_8

    return v0

    :cond_8
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/iq;->c()I

    move-result p1

    return p1
.end method

.method public b()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ip;->g:Ljava/lang/String;

    return-object v0
.end method

.method public b(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/huawei/openalliance/ad/ppskit/ip;->a(Landroid/content/Context;Z)Lcom/huawei/openalliance/ad/ppskit/iq;

    move-result-object p1

    if-nez p1, :cond_a

    const-string p1, ""

    return-object p1

    :cond_a
    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/iq;->c(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public b(Landroid/content/Context;J)V
    .registers 5

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/huawei/openalliance/ad/ppskit/ip;->a(Landroid/content/Context;Z)Lcom/huawei/openalliance/ad/ppskit/iq;

    move-result-object p1

    if-nez p1, :cond_8

    return-void

    :cond_8
    invoke-virtual {p1, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/iq;->b(J)V

    return-void
.end method

.method public b(Landroid/content/Context;Ljava/lang/String;I)V
    .registers 5

    const/4 v0, 0x1

    invoke-direct {p0, p1, v0}, Lcom/huawei/openalliance/ad/ppskit/ip;->a(Landroid/content/Context;Z)Lcom/huawei/openalliance/ad/ppskit/iq;

    move-result-object p1

    if-nez p1, :cond_f

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/ip;->f:Ljava/lang/String;

    const-string p2, "fileDiskCache is null"

    invoke-static {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_f
    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/ip;->d(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1c

    invoke-virtual {p1, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/iq;->b(Ljava/lang/String;I)V

    :cond_1c
    return-void
.end method

.method public c(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/ip;->d(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    if-eqz p2, :cond_b

    invoke-virtual {p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/ip;->b(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_b
    const-string p1, ""

    return-object p1
.end method

.method public d(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const-string v1, ""

    if-eqz v0, :cond_9

    return-object v1

    :cond_9
    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/ip;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/ip;->f(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_14

    return-object p2

    :cond_14
    return-object v1
.end method

.method public e(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const-string v1, ""

    if-eqz v0, :cond_9

    return-object v1

    :cond_9
    invoke-virtual {p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/ip;->f(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_10

    return-object p2

    :cond_10
    return-object v1
.end method

.method public e(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/ip;->g:Ljava/lang/String;

    return-void
.end method

.method public f(Landroid/content/Context;Ljava/lang/String;)Z
    .registers 3

    invoke-virtual {p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/ip;->c(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_e

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/ao;->c(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_e

    const/4 p1, 0x1

    return p1

    :cond_e
    const/4 p1, 0x0

    return p1
.end method

.method public g(Landroid/content/Context;Ljava/lang/String;)Z
    .registers 3

    invoke-virtual {p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/ip;->c(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p2

    if-nez p2, :cond_17

    new-instance p2, Ljava/io/File;

    invoke-direct {p2, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/utils/ao;->a(Ljava/io/File;)Z

    move-result p1

    if-eqz p1, :cond_17

    const/4 p1, 0x1

    return p1

    :cond_17
    const/4 p1, 0x0

    return p1
.end method

.method public h(Landroid/content/Context;Ljava/lang/String;)V
    .registers 4

    const/4 v0, 0x1

    invoke-direct {p0, p1, v0}, Lcom/huawei/openalliance/ad/ppskit/ip;->a(Landroid/content/Context;Z)Lcom/huawei/openalliance/ad/ppskit/iq;

    move-result-object p1

    if-nez p1, :cond_f

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/ip;->f:Ljava/lang/String;

    const-string p2, "fileDiskCache is null"

    invoke-static {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_f
    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/ip;->d(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1c

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/iq;->a(Ljava/lang/String;)V

    :cond_1c
    return-void
.end method

.method public i(Landroid/content/Context;Ljava/lang/String;)I
    .registers 5

    const/4 v0, 0x1

    invoke-direct {p0, p1, v0}, Lcom/huawei/openalliance/ad/ppskit/ip;->a(Landroid/content/Context;Z)Lcom/huawei/openalliance/ad/ppskit/iq;

    move-result-object p1

    const/4 v0, 0x0

    if-nez p1, :cond_10

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/ip;->f:Ljava/lang/String;

    const-string p2, "fileDiskCache is null"

    invoke-static {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return v0

    :cond_10
    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/ip;->d(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1f

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/iq;->b(Ljava/lang/String;)I

    move-result p1

    return p1

    :cond_1f
    return v0
.end method

.method public j(Landroid/content/Context;Ljava/lang/String;)V
    .registers 4

    const/4 v0, 0x1

    invoke-direct {p0, p1, v0}, Lcom/huawei/openalliance/ad/ppskit/ip;->a(Landroid/content/Context;Z)Lcom/huawei/openalliance/ad/ppskit/iq;

    move-result-object p1

    if-nez p1, :cond_8

    goto :goto_1a

    :cond_8
    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/ip;->d(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    if-eqz p2, :cond_1a

    :try_start_e
    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/iq;->d(Ljava/lang/String;)V
    :try_end_11
    .catch Ljava/lang/Exception; {:try_start_e .. :try_end_11} :catch_12

    return-void

    :catch_12
    move-exception p1

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/ip;->f:Ljava/lang/String;

    const-string v0, "deleteCacheFile "

    invoke-static {p1, v0, p2}, Lcom/applovin/impl/mediation/ads/d;->e(Ljava/lang/Exception;Ljava/lang/String;Ljava/lang/String;)V

    :cond_1a
    :goto_1a
    return-void
.end method
