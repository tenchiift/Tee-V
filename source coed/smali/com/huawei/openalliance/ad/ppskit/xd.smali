###### Class com.huawei.openalliance.ad.ppskit.xd (com.huawei.openalliance.ad.ppskit.xd)
.class public Lcom/huawei/openalliance/ad/ppskit/xd;
.super Ljava/lang/Object;


# static fields
.field private static volatile a:Lcom/huawei/openalliance/ad/ppskit/xc;

.field private static final b:[B


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/4 v0, 0x0

    new-array v0, v0, [B

    sput-object v0, Lcom/huawei/openalliance/ad/ppskit/xd;->b:[B

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a()Lcom/huawei/openalliance/ad/ppskit/xc;
    .registers 2

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/xd;->a:Lcom/huawei/openalliance/ad/ppskit/xc;

    if-eqz v0, :cond_7

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/xd;->a:Lcom/huawei/openalliance/ad/ppskit/xc;

    return-object v0

    :cond_7
    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/xd;->b:[B

    monitor-enter v0

    :try_start_a
    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/xd;->a:Lcom/huawei/openalliance/ad/ppskit/xc;

    if-nez v1, :cond_18

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/xa;

    invoke-direct {v1}, Lcom/huawei/openalliance/ad/ppskit/xa;-><init>()V

    sput-object v1, Lcom/huawei/openalliance/ad/ppskit/xd;->a:Lcom/huawei/openalliance/ad/ppskit/xc;

    goto :goto_18

    :catchall_16
    move-exception v1

    goto :goto_1c

    :cond_18
    :goto_18
    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/xd;->a:Lcom/huawei/openalliance/ad/ppskit/xc;

    monitor-exit v0

    return-object v1

    :goto_1c
    monitor-exit v0
    :try_end_1d
    .catchall {:try_start_a .. :try_end_1d} :catchall_16

    throw v1
.end method

.method public static a(Lcom/huawei/openalliance/ad/ppskit/xc;)V
    .registers 2

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/xd;->b:[B

    monitor-enter v0

    :try_start_3
    sput-object p0, Lcom/huawei/openalliance/ad/ppskit/xd;->a:Lcom/huawei/openalliance/ad/ppskit/xc;

    monitor-exit v0

    return-void

    :catchall_7
    move-exception p0

    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw p0
.end method
