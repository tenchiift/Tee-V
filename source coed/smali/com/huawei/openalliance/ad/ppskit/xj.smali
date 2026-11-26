###### Class com.huawei.openalliance.ad.ppskit.xj (com.huawei.openalliance.ad.ppskit.xj)
.class public Lcom/huawei/openalliance/ad/ppskit/xj;
.super Ljava/lang/Object;


# static fields
.field private static volatile a:Lcom/huawei/openalliance/ad/ppskit/xm;

.field private static final b:[B


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/4 v0, 0x0

    new-array v0, v0, [B

    sput-object v0, Lcom/huawei/openalliance/ad/ppskit/xj;->b:[B

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/xm;
    .registers 2

    sget-object p0, Lcom/huawei/openalliance/ad/ppskit/xj;->a:Lcom/huawei/openalliance/ad/ppskit/xm;

    if-eqz p0, :cond_7

    sget-object p0, Lcom/huawei/openalliance/ad/ppskit/xj;->a:Lcom/huawei/openalliance/ad/ppskit/xm;

    return-object p0

    :cond_7
    sget-object p0, Lcom/huawei/openalliance/ad/ppskit/xj;->b:[B

    monitor-enter p0

    :try_start_a
    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/xj;->a:Lcom/huawei/openalliance/ad/ppskit/xm;

    if-nez v0, :cond_18

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/xp;

    invoke-direct {v0}, Lcom/huawei/openalliance/ad/ppskit/xp;-><init>()V

    sput-object v0, Lcom/huawei/openalliance/ad/ppskit/xj;->a:Lcom/huawei/openalliance/ad/ppskit/xm;

    goto :goto_18

    :catchall_16
    move-exception v0

    goto :goto_1c

    :cond_18
    :goto_18
    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/xj;->a:Lcom/huawei/openalliance/ad/ppskit/xm;

    monitor-exit p0

    return-object v0

    :goto_1c
    monitor-exit p0
    :try_end_1d
    .catchall {:try_start_a .. :try_end_1d} :catchall_16

    throw v0
.end method

.method public static a(Lcom/huawei/openalliance/ad/ppskit/xm;)V
    .registers 2

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/xj;->b:[B

    monitor-enter v0

    :try_start_3
    sput-object p0, Lcom/huawei/openalliance/ad/ppskit/xj;->a:Lcom/huawei/openalliance/ad/ppskit/xm;

    monitor-exit v0

    return-void

    :catchall_7
    move-exception p0

    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw p0
.end method
