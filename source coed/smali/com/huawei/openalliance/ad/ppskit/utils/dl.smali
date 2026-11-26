###### Class com.huawei.openalliance.ad.ppskit.utils.dl (com.huawei.openalliance.ad.ppskit.utils.dl)
.class public abstract Lcom/huawei/openalliance/ad/ppskit/utils/dl;
.super Ljava/lang/Object;


# static fields
.field private static final a:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field private static final b:I = 0xea60

.field private static final c:Ljava/lang/String; = "TimeIntervalControl"


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lj$/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Lj$/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/dl;->a:Ljava/util/Map;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a(Ljava/lang/String;)Z
    .registers 3

    const-wide/32 v0, 0xea60

    invoke-static {p0, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/dl;->a(Ljava/lang/String;J)Z

    move-result p0

    return p0
.end method

.method public static a(Ljava/lang/String;J)Z
    .registers 14

    const/4 v0, 0x1

    if-nez p0, :cond_4

    return v0

    :cond_4
    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/utils/dl;->a:Ljava/util/Map;

    invoke-interface {v1, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Long;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    const/4 v5, 0x2

    const/4 v6, 0x0

    const-string v7, "tag: %s isExpired %s"

    const-string v8, "TimeIntervalControl"

    if-eqz v2, :cond_3b

    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v9

    sub-long v9, v3, v9

    cmp-long v2, v9, p1

    if-lez v2, :cond_24

    const/4 p1, 0x1

    goto :goto_25

    :cond_24
    const/4 p1, 0x0

    :goto_25
    if-nez p1, :cond_3c

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result p2

    if-eqz p2, :cond_3a

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p2

    new-array v1, v5, [Ljava/lang/Object;

    aput-object p0, v1, v6

    aput-object p2, v1, v0

    invoke-static {v8, v7, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_3a
    return p1

    :cond_3b
    const/4 p1, 0x1

    :cond_3c
    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result p2

    if-eqz p2, :cond_4f

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p2

    new-array v2, v5, [Ljava/lang/Object;

    aput-object p0, v2, v6

    aput-object p2, v2, v0

    invoke-static {v8, v7, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_4f
    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    invoke-interface {v1, p0, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return p1
.end method
