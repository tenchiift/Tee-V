###### Class com.huawei.openalliance.ad.ppskit.mp (com.huawei.openalliance.ad.ppskit.mp)
.class public Lcom/huawei/openalliance/ad/ppskit/mp;
.super Ljava/lang/Object;


# static fields
.field private static final a:Ljava/lang/String; = "DataUseageManager"

.field private static final b:[B

.field private static c:Lcom/huawei/openalliance/ad/ppskit/mp;

.field private static final d:[B

.field private static e:Lj$/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lj$/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field private static f:Z


# direct methods
.method static constructor <clinit>()V
    .registers 2

    const/4 v0, 0x0

    new-array v1, v0, [B

    sput-object v1, Lcom/huawei/openalliance/ad/ppskit/mp;->b:[B

    new-array v1, v0, [B

    sput-object v1, Lcom/huawei/openalliance/ad/ppskit/mp;->d:[B

    new-instance v1, Lj$/util/concurrent/ConcurrentHashMap;

    invoke-direct {v1}, Lj$/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v1, Lcom/huawei/openalliance/ad/ppskit/mp;->e:Lj$/util/concurrent/ConcurrentHashMap;

    sput-boolean v0, Lcom/huawei/openalliance/ad/ppskit/mp;->f:Z

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a()Lcom/huawei/openalliance/ad/ppskit/mp;
    .registers 1

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/mp;->d()Lcom/huawei/openalliance/ad/ppskit/mp;

    move-result-object v0

    return-object v0
.end method

.method public static a(Z)V
    .registers 1

    sput-boolean p0, Lcom/huawei/openalliance/ad/ppskit/mp;->f:Z

    return-void
.end method

.method private static d()Lcom/huawei/openalliance/ad/ppskit/mp;
    .registers 2

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/mp;->b:[B

    monitor-enter v0

    :try_start_3
    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/mp;->c:Lcom/huawei/openalliance/ad/ppskit/mp;

    if-nez v1, :cond_11

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/mp;

    invoke-direct {v1}, Lcom/huawei/openalliance/ad/ppskit/mp;-><init>()V

    sput-object v1, Lcom/huawei/openalliance/ad/ppskit/mp;->c:Lcom/huawei/openalliance/ad/ppskit/mp;

    goto :goto_11

    :catchall_f
    move-exception v1

    goto :goto_15

    :cond_11
    :goto_11
    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/mp;->c:Lcom/huawei/openalliance/ad/ppskit/mp;

    monitor-exit v0

    return-object v1

    :goto_15
    monitor-exit v0
    :try_end_16
    .catchall {:try_start_3 .. :try_end_16} :catchall_f

    throw v1
.end method


# virtual methods
.method public a(Ljava/lang/String;)J
    .registers 7

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/mp;->d:[B

    monitor-enter v0

    :try_start_3
    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/mp;->e:Lj$/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v1, p1}, Lj$/util/concurrent/ConcurrentHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1b

    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/mp;->e:Lj$/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v1, p1}, Lj$/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    monitor-exit v0

    return-wide v1

    :catchall_19
    move-exception p1

    goto :goto_28

    :cond_1b
    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/mp;->e:Lj$/util/concurrent/ConcurrentHashMap;

    const-wide/16 v2, 0x0

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-virtual {v1, p1, v4}, Lj$/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    monitor-exit v0

    return-wide v2

    :goto_28
    monitor-exit v0
    :try_end_29
    .catchall {:try_start_3 .. :try_end_29} :catchall_19

    throw p1
.end method

.method public a(Ljava/lang/String;J)V
    .registers 7

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/mp;->d:[B

    monitor-enter v0

    :try_start_3
    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/mp;->e:Lj$/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v1, p1}, Lj$/util/concurrent/ConcurrentHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_24

    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/mp;->e:Lj$/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v1, p1}, Lj$/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Long;

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    add-long/2addr v1, p2

    sget-object p2, Lcom/huawei/openalliance/ad/ppskit/mp;->e:Lj$/util/concurrent/ConcurrentHashMap;

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p3

    invoke-virtual {p2, p1, p3}, Lj$/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_2d

    :catchall_22
    move-exception p1

    goto :goto_2f

    :cond_24
    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/mp;->e:Lj$/util/concurrent/ConcurrentHashMap;

    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    invoke-virtual {v1, p1, p2}, Lj$/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :goto_2d
    monitor-exit v0

    return-void

    :goto_2f
    monitor-exit v0
    :try_end_30
    .catchall {:try_start_3 .. :try_end_30} :catchall_22

    throw p1
.end method

.method public b(Z)V
    .registers 3

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/mp;->d:[B

    monitor-enter v0

    :try_start_3
    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/mp;->a(Z)V

    monitor-exit v0

    return-void

    :catchall_8
    move-exception p1

    monitor-exit v0
    :try_end_a
    .catchall {:try_start_3 .. :try_end_a} :catchall_8

    throw p1
.end method

.method public b()Z
    .registers 3

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/mp;->d:[B

    monitor-enter v0

    :try_start_3
    sget-boolean v1, Lcom/huawei/openalliance/ad/ppskit/mp;->f:Z

    monitor-exit v0

    return v1

    :catchall_7
    move-exception v1

    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw v1
.end method

.method public c()V
    .registers 3

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/mp;->d:[B

    monitor-enter v0

    :try_start_3
    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/mp;->e:Lj$/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v1}, Lj$/util/concurrent/ConcurrentHashMap;->clear()V

    const/4 v1, 0x0

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/mp;->a(Z)V

    monitor-exit v0

    return-void

    :catchall_e
    move-exception v1

    monitor-exit v0
    :try_end_10
    .catchall {:try_start_3 .. :try_end_10} :catchall_e

    throw v1
.end method
