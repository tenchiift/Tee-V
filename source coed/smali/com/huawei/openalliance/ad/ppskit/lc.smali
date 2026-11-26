###### Class com.huawei.openalliance.ad.ppskit.lc (com.huawei.openalliance.ad.ppskit.lc)
.class public Lcom/huawei/openalliance/ad/ppskit/lc;
.super Lcom/huawei/openalliance/ad/ppskit/le;


# static fields
.field private static final d:Ljava/lang/String; = "HmsApiServiceManager"

.field private static e:Lcom/huawei/openalliance/ad/ppskit/lc;

.field private static final f:[B


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/4 v0, 0x0

    new-array v0, v0, [B

    sput-object v0, Lcom/huawei/openalliance/ad/ppskit/lc;->f:[B

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/le;-><init>(Landroid/content/Context;)V

    return-void
.end method

.method public static a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/lc;
    .registers 3

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/lc;->f:[B

    monitor-enter v0

    :try_start_3
    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/lc;->e:Lcom/huawei/openalliance/ad/ppskit/lc;

    if-nez v1, :cond_11

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/lc;

    invoke-direct {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/lc;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/huawei/openalliance/ad/ppskit/lc;->e:Lcom/huawei/openalliance/ad/ppskit/lc;

    goto :goto_11

    :catchall_f
    move-exception p0

    goto :goto_15

    :cond_11
    :goto_11
    sget-object p0, Lcom/huawei/openalliance/ad/ppskit/lc;->e:Lcom/huawei/openalliance/ad/ppskit/lc;

    monitor-exit v0

    return-object p0

    :goto_15
    monitor-exit v0
    :try_end_16
    .catchall {:try_start_3 .. :try_end_16} :catchall_f

    throw p0
.end method


# virtual methods
.method public a()Ljava/lang/String;
    .registers 2

    const-string v0, "HmsApiServiceManager"

    return-object v0
.end method

.method public c()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/la;->b:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/n;->c(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
