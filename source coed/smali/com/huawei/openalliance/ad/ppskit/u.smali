###### Class com.huawei.openalliance.ad.ppskit.u (com.huawei.openalliance.ad.ppskit.u)
.class public Lcom/huawei/openalliance/ad/ppskit/u;
.super Ljava/lang/Object;


# static fields
.field private static volatile a:Lcom/huawei/openalliance/ad/ppskit/al;

.field private static final b:[B


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/4 v0, 0x0

    new-array v0, v0, [B

    sput-object v0, Lcom/huawei/openalliance/ad/ppskit/u;->b:[B

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/al;
    .registers 3

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/u;->a:Lcom/huawei/openalliance/ad/ppskit/al;

    if-nez v0, :cond_23

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/u;->b:[B

    monitor-enter v0

    :try_start_7
    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/u;->a:Lcom/huawei/openalliance/ad/ppskit/al;

    if-nez v1, :cond_1f

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/s;->e(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_1a

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/ac;->b(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/al;

    move-result-object p0

    :goto_15
    sput-object p0, Lcom/huawei/openalliance/ad/ppskit/u;->a:Lcom/huawei/openalliance/ad/ppskit/al;

    goto :goto_1f

    :catchall_18
    move-exception p0

    goto :goto_21

    :cond_1a
    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/ag;->b(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/al;

    move-result-object p0

    goto :goto_15

    :cond_1f
    :goto_1f
    monitor-exit v0

    goto :goto_23

    :goto_21
    monitor-exit v0
    :try_end_22
    .catchall {:try_start_7 .. :try_end_22} :catchall_18

    throw p0

    :cond_23
    :goto_23
    sget-object p0, Lcom/huawei/openalliance/ad/ppskit/u;->a:Lcom/huawei/openalliance/ad/ppskit/al;

    return-object p0
.end method
