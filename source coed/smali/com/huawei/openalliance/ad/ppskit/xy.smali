###### Class com.huawei.openalliance.ad.ppskit.xy (com.huawei.openalliance.ad.ppskit.xy)
.class public Lcom/huawei/openalliance/ad/ppskit/xy;
.super Ljava/lang/Object;


# static fields
.field private static final a:Ljava/lang/String; = "ThreadMonitor"

.field private static final b:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/huawei/openalliance/ad/ppskit/xx;",
            ">;"
        }
    .end annotation
.end field

.field private static final c:[B

.field private static final d:J = 0x7530L

.field private static volatile e:J = 0x0L

.field private static final f:Z = true

.field private static volatile g:Ljava/io/File;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lj$/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Lj$/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v0, Lcom/huawei/openalliance/ad/ppskit/xy;->b:Ljava/util/Map;

    const/4 v0, 0x0

    new-array v0, v0, [B

    sput-object v0, Lcom/huawei/openalliance/ad/ppskit/xy;->c:[B

    const-wide/16 v0, 0x0

    sput-wide v0, Lcom/huawei/openalliance/ad/ppskit/xy;->e:J

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a()V
    .registers 2

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/xy;->d()Z

    move-result v0

    if-nez v0, :cond_7

    goto :goto_16

    :cond_7
    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/xy;->b()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/xy;->a(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_16

    const-string v1, "ThreadMonitor"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_16
    :goto_16
    return-void
.end method

.method public static a(Ljava/lang/Thread;J)V
    .registers 8

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/xy;->d()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    :cond_7
    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/xy;->c:[B

    monitor-enter v0

    :try_start_a
    invoke-virtual {p0}, Ljava/lang/Thread;->getThreadGroup()Ljava/lang/ThreadGroup;

    move-result-object v1

    if-eqz v1, :cond_17

    invoke-virtual {v1}, Ljava/lang/ThreadGroup;->getName()Ljava/lang/String;

    move-result-object v2

    goto :goto_19

    :catchall_15
    move-exception p0

    goto :goto_37

    :cond_17
    const-string v2, ""

    :goto_19
    sget-object v3, Lcom/huawei/openalliance/ad/ppskit/xy;->b:Ljava/util/Map;

    invoke-interface {v3, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/huawei/openalliance/ad/ppskit/xx;

    if-nez v4, :cond_2b

    new-instance v4, Lcom/huawei/openalliance/ad/ppskit/xx;

    invoke-direct {v4, v1}, Lcom/huawei/openalliance/ad/ppskit/xx;-><init>(Ljava/lang/ThreadGroup;)V

    invoke-interface {v3, v2, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_2b
    invoke-virtual {p0}, Ljava/lang/Thread;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v4, p0}, Lcom/huawei/openalliance/ad/ppskit/xx;->a(Ljava/lang/String;)V

    invoke-virtual {v4, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/xx;->a(J)V

    monitor-exit v0

    return-void

    :goto_37
    monitor-exit v0
    :try_end_38
    .catchall {:try_start_a .. :try_end_38} :catchall_15

    throw p0
.end method

.method private static a(Ljava/lang/String;)Z
    .registers 5

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/xy;->g:Ljava/io/File;

    const/4 v1, 0x0

    if-nez v0, :cond_58

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/i;->a()Lcom/huawei/openalliance/ad/ppskit/i;

    move-result-object v0

    if-eqz v0, :cond_57

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/i;->b()Landroid/content/Context;

    move-result-object v2

    if-eqz v2, :cond_57

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/i;->b()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->f(Landroid/content/Context;)Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/db;->e(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroidx/appcompat/app/q;->d(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v2, Ljava/io/File;->separator:Ljava/lang/String;

    const-string v3, "pps"

    invoke-static {v0, v2, v3}, La0/a;->c(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/io/File;

    invoke-direct {v2, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v3

    if-nez v3, :cond_42

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/utils/ao;->f(Ljava/io/File;)Z

    move-result v2

    if-nez v2, :cond_42

    const-string p0, "ThreadMonitor"

    const-string v0, "mkdir error"

    invoke-static {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return v1

    :cond_42
    new-instance v2, Ljava/io/File;

    const-string v3, "mt_dump"

    invoke-direct {v2, v0, v3}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x1

    invoke-virtual {v2, v0}, Ljava/io/File;->setReadable(Z)Z

    invoke-virtual {v2, v0}, Ljava/io/File;->setWritable(Z)Z

    invoke-virtual {v2, v1, v1}, Ljava/io/File;->setExecutable(ZZ)Z

    sput-object v2, Lcom/huawei/openalliance/ad/ppskit/xy;->g:Ljava/io/File;

    move-object v0, v2

    goto :goto_58

    :cond_57
    return v1

    :cond_58
    :goto_58
    invoke-static {v0, p0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/ao;->a(Ljava/io/File;Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method public static b()Ljava/lang/String;
    .registers 3

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/xy;->b:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_f
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_23

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/huawei/openalliance/ad/ppskit/xx;

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/xx;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_f

    :cond_23
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static c()Z
    .registers 7

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sget-wide v2, Lcom/huawei/openalliance/ad/ppskit/xy;->e:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0x7530

    cmp-long v6, v2, v4

    if-ltz v6, :cond_12

    sput-wide v0, Lcom/huawei/openalliance/ad/ppskit/xy;->e:J

    const/4 v0, 0x1

    return v0

    :cond_12
    const/4 v0, 0x0

    return v0
.end method

.method public static d()Z
    .registers 1

    const/4 v0, 0x1

    return v0
.end method
