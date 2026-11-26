###### Class com.huawei.openalliance.ad.ppskit.t (com.huawei.openalliance.ad.ppskit.t)
.class public Lcom/huawei/openalliance/ad/ppskit/t;
.super Ljava/lang/Object;


# static fields
.field private static final a:Ljava/lang/String; = "GrsManager"

.field private static volatile b:Lcom/huawei/openalliance/ad/ppskit/ak;

.field private static final c:[B


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/4 v0, 0x0

    new-array v0, v0, [B

    sput-object v0, Lcom/huawei/openalliance/ad/ppskit/t;->c:[B

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/ak;
    .registers 3

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/t;->b:Lcom/huawei/openalliance/ad/ppskit/ak;

    if-nez v0, :cond_37

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/t;->c:[B

    monitor-enter v0

    :try_start_7
    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/t;->b:Lcom/huawei/openalliance/ad/ppskit/ak;

    if-nez v1, :cond_33

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/s;->f(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_21

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/ar;->c()Z

    move-result v1

    if-eqz v1, :cond_21

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/ad;

    invoke-direct {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/ad;-><init>(Landroid/content/Context;)V

    :goto_1c
    sput-object v1, Lcom/huawei/openalliance/ad/ppskit/t;->b:Lcom/huawei/openalliance/ad/ppskit/ak;

    goto :goto_33

    :catchall_1f
    move-exception p0

    goto :goto_35

    :cond_21
    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/ar;->a()Z

    move-result v1

    if-eqz v1, :cond_2d

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/af;

    invoke-direct {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/af;-><init>(Landroid/content/Context;)V

    goto :goto_1c

    :cond_2d
    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/ah;

    invoke-direct {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/ah;-><init>(Landroid/content/Context;)V

    goto :goto_1c

    :cond_33
    :goto_33
    monitor-exit v0

    goto :goto_37

    :goto_35
    monitor-exit v0
    :try_end_36
    .catchall {:try_start_7 .. :try_end_36} :catchall_1f

    throw p0

    :cond_37
    :goto_37
    sget-object p0, Lcom/huawei/openalliance/ad/ppskit/t;->b:Lcom/huawei/openalliance/ad/ppskit/ak;

    return-object p0
.end method
