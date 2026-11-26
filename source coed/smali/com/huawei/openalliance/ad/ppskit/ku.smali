###### Class com.huawei.openalliance.ad.ppskit.ku (com.huawei.openalliance.ad.ppskit.ku)
.class public Lcom/huawei/openalliance/ad/ppskit/ku;
.super Ljava/lang/Object;


# static fields
.field private static volatile a:Lcom/huawei/openalliance/ad/ppskit/kt;

.field private static final b:[B


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/4 v0, 0x0

    new-array v0, v0, [B

    sput-object v0, Lcom/huawei/openalliance/ad/ppskit/ku;->b:[B

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kt;
    .registers 3

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/ku;->a:Lcom/huawei/openalliance/ad/ppskit/kt;

    if-eqz v0, :cond_7

    sget-object p0, Lcom/huawei/openalliance/ad/ppskit/ku;->a:Lcom/huawei/openalliance/ad/ppskit/kt;

    return-object p0

    :cond_7
    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/ku;->b:[B

    monitor-enter v0

    :try_start_a
    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/ku;->a:Lcom/huawei/openalliance/ad/ppskit/kt;

    if-nez v1, :cond_18

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/kv;

    invoke-direct {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/kv;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/huawei/openalliance/ad/ppskit/ku;->a:Lcom/huawei/openalliance/ad/ppskit/kt;

    goto :goto_18

    :catchall_16
    move-exception p0

    goto :goto_1c

    :cond_18
    :goto_18
    sget-object p0, Lcom/huawei/openalliance/ad/ppskit/ku;->a:Lcom/huawei/openalliance/ad/ppskit/kt;

    monitor-exit v0

    return-object p0

    :goto_1c
    monitor-exit v0
    :try_end_1d
    .catchall {:try_start_a .. :try_end_1d} :catchall_16

    throw p0
.end method

.method public static a(Lcom/huawei/openalliance/ad/ppskit/kt;)V
    .registers 2

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/ku;->b:[B

    monitor-enter v0

    :try_start_3
    sput-object p0, Lcom/huawei/openalliance/ad/ppskit/ku;->a:Lcom/huawei/openalliance/ad/ppskit/kt;

    monitor-exit v0

    return-void

    :catchall_7
    move-exception p0

    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw p0
.end method
