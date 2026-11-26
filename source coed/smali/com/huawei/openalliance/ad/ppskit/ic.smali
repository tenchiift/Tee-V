###### Class com.huawei.openalliance.ad.ppskit.ic (com.huawei.openalliance.ad.ppskit.ic)
.class public abstract Lcom/huawei/openalliance/ad/ppskit/ic;
.super Ljava/lang/Object;


# static fields
.field private static final a:Ljava/lang/String; = "GlobalDataShare"

.field private static b:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/GlobalShareData;

.field private static c:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/GlobalShareData;

.field private static d:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static e:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/CachedContentTplate;",
            ">;>;"
        }
    .end annotation
.end field

.field private static final f:[B

.field private static final g:[B

.field private static h:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;",
            ">;"
        }
    .end annotation
.end field

.field private static i:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 2

    const/4 v0, 0x0

    new-array v1, v0, [B

    sput-object v1, Lcom/huawei/openalliance/ad/ppskit/ic;->f:[B

    new-array v0, v0, [B

    sput-object v0, Lcom/huawei/openalliance/ad/ppskit/ic;->g:[B

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/huawei/openalliance/ad/ppskit/ic;->h:Ljava/util/HashMap;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/huawei/openalliance/ad/ppskit/ic;->i:Ljava/util/HashMap;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/GlobalShareData;
    .registers 2

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/ic;->f:[B

    monitor-enter v0

    :try_start_3
    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/ic;->b:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/GlobalShareData;

    monitor-exit v0

    return-object v1

    :catchall_7
    move-exception v1

    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw v1
.end method

.method public static a(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;
    .registers 3

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/ic;->f:[B

    monitor-enter v0

    :try_start_3
    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/ic;->h:Ljava/util/HashMap;

    invoke-virtual {v1, p0}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_17

    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/ic;->h:Ljava/util/HashMap;

    invoke-virtual {v1, p0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    monitor-exit v0

    return-object p0

    :catchall_15
    move-exception p0

    goto :goto_1a

    :cond_17
    const/4 p0, 0x0

    monitor-exit v0

    return-object p0

    :goto_1a
    monitor-exit v0
    :try_end_1b
    .catchall {:try_start_3 .. :try_end_1b} :catchall_15

    throw p0
.end method

.method public static a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/GlobalShareData;)V
    .registers 3

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/ic;->f:[B

    monitor-enter v0

    if-nez p0, :cond_12

    :try_start_5
    const-string p0, "GlobalDataShare"

    const-string v1, "set contentRecord null"

    invoke-static {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p0, 0x0

    sput-object p0, Lcom/huawei/openalliance/ad/ppskit/ic;->b:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/GlobalShareData;

    goto :goto_14

    :catchall_10
    move-exception p0

    goto :goto_16

    :cond_12
    sput-object p0, Lcom/huawei/openalliance/ad/ppskit/ic;->b:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/GlobalShareData;

    :goto_14
    monitor-exit v0

    return-void

    :goto_16
    monitor-exit v0
    :try_end_17
    .catchall {:try_start_5 .. :try_end_17} :catchall_10

    throw p0
.end method

.method public static a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V
    .registers 4

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/ic;->f:[B

    monitor-enter v0

    if-nez p0, :cond_14

    :try_start_5
    const-string p0, "GlobalDataShare"

    const-string p1, "set normal splash ad null"

    invoke-static {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    sget-object p0, Lcom/huawei/openalliance/ad/ppskit/ic;->h:Ljava/util/HashMap;

    invoke-virtual {p0}, Ljava/util/HashMap;->clear()V

    goto :goto_19

    :catchall_12
    move-exception p0

    goto :goto_1b

    :cond_14
    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/ic;->h:Ljava/util/HashMap;

    invoke-virtual {v1, p0, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :goto_19
    monitor-exit v0

    return-void

    :goto_1b
    monitor-exit v0
    :try_end_1c
    .catchall {:try_start_5 .. :try_end_1c} :catchall_12

    throw p0
.end method

.method public static a(Ljava/util/List;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/ic;->f:[B

    monitor-enter v0

    :try_start_3
    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result v1

    if-eqz v1, :cond_16

    const-string p0, "GlobalDataShare"

    const-string v1, "set kit cached contentIds null"

    invoke-static {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p0, 0x0

    sput-object p0, Lcom/huawei/openalliance/ad/ppskit/ic;->d:Ljava/util/List;

    goto :goto_18

    :catchall_14
    move-exception p0

    goto :goto_1a

    :cond_16
    sput-object p0, Lcom/huawei/openalliance/ad/ppskit/ic;->d:Ljava/util/List;

    :goto_18
    monitor-exit v0

    return-void

    :goto_1a
    monitor-exit v0
    :try_end_1b
    .catchall {:try_start_3 .. :try_end_1b} :catchall_14

    throw p0
.end method

.method public static a(Ljava/util/Map;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/CachedContentTplate;",
            ">;>;)V"
        }
    .end annotation

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/ic;->f:[B

    monitor-enter v0

    :try_start_3
    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/bv;->a(Ljava/util/Map;)Z

    move-result v1

    if-eqz v1, :cond_16

    const-string p0, "GlobalDataShare"

    const-string v1, "set kit cached templateIds null"

    invoke-static {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p0, 0x0

    sput-object p0, Lcom/huawei/openalliance/ad/ppskit/ic;->e:Ljava/util/Map;

    goto :goto_18

    :catchall_14
    move-exception p0

    goto :goto_1a

    :cond_16
    sput-object p0, Lcom/huawei/openalliance/ad/ppskit/ic;->e:Ljava/util/Map;

    :goto_18
    monitor-exit v0

    return-void

    :goto_1a
    monitor-exit v0
    :try_end_1b
    .catchall {:try_start_3 .. :try_end_1b} :catchall_14

    throw p0
.end method

.method public static b()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/GlobalShareData;
    .registers 2

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/ic;->g:[B

    monitor-enter v0

    :try_start_3
    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/ic;->c:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/GlobalShareData;

    monitor-exit v0

    return-object v1

    :catchall_7
    move-exception v1

    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw v1
.end method

.method public static b(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;
    .registers 3

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/ic;->f:[B

    monitor-enter v0

    :try_start_3
    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/ic;->i:Ljava/util/HashMap;

    invoke-virtual {v1, p0}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_17

    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/ic;->i:Ljava/util/HashMap;

    invoke-virtual {v1, p0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    monitor-exit v0

    return-object p0

    :catchall_15
    move-exception p0

    goto :goto_1a

    :cond_17
    const/4 p0, 0x0

    monitor-exit v0

    return-object p0

    :goto_1a
    monitor-exit v0
    :try_end_1b
    .catchall {:try_start_3 .. :try_end_1b} :catchall_15

    throw p0
.end method

.method public static b(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/GlobalShareData;)V
    .registers 3

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/ic;->g:[B

    monitor-enter v0

    if-nez p0, :cond_12

    :try_start_5
    const-string p0, "GlobalDataShare"

    const-string v1, "set contentRecord null"

    invoke-static {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p0, 0x0

    sput-object p0, Lcom/huawei/openalliance/ad/ppskit/ic;->c:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/GlobalShareData;

    goto :goto_14

    :catchall_10
    move-exception p0

    goto :goto_16

    :cond_12
    sput-object p0, Lcom/huawei/openalliance/ad/ppskit/ic;->c:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/GlobalShareData;

    :goto_14
    monitor-exit v0

    return-void

    :goto_16
    monitor-exit v0
    :try_end_17
    .catchall {:try_start_5 .. :try_end_17} :catchall_10

    throw p0
.end method

.method public static b(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V
    .registers 4

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/ic;->f:[B

    monitor-enter v0

    if-nez p0, :cond_14

    :try_start_5
    const-string p0, "GlobalDataShare"

    const-string p1, "set spare splash ad null"

    invoke-static {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    sget-object p0, Lcom/huawei/openalliance/ad/ppskit/ic;->i:Ljava/util/HashMap;

    invoke-virtual {p0}, Ljava/util/HashMap;->clear()V

    goto :goto_19

    :catchall_12
    move-exception p0

    goto :goto_1b

    :cond_14
    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/ic;->i:Ljava/util/HashMap;

    invoke-virtual {v1, p0, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :goto_19
    monitor-exit v0

    return-void

    :goto_1b
    monitor-exit v0
    :try_end_1c
    .catchall {:try_start_5 .. :try_end_1c} :catchall_12

    throw p0
.end method

.method public static c()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/ic;->f:[B

    monitor-enter v0

    :try_start_3
    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/ic;->d:Ljava/util/List;

    monitor-exit v0

    return-object v1

    :catchall_7
    move-exception v1

    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw v1
.end method

.method public static d()Ljava/util/Map;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/CachedContentTplate;",
            ">;>;"
        }
    .end annotation

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/ic;->f:[B

    monitor-enter v0

    :try_start_3
    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/ic;->e:Ljava/util/Map;

    monitor-exit v0

    return-object v1

    :catchall_7
    move-exception v1

    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw v1
.end method
