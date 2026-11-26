###### Class com.huawei.hms.ads.cq (com.huawei.hms.ads.cq)
.class public Lcom/huawei/hms/ads/cq;
.super Lcom/huawei/hms/ads/cn;


# static fields
.field private static I:Lcom/huawei/hms/ads/cw;

.field private static final Z:[B


# instance fields
.field private B:Lcom/huawei/openalliance/ad/utils/k;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/4 v0, 0x0

    new-array v0, v0, [B

    sput-object v0, Lcom/huawei/hms/ads/cq;->Z:[B

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;)V
    .registers 3

    invoke-direct {p0, p1}, Lcom/huawei/hms/ads/cn;-><init>(Landroid/content/Context;)V

    new-instance v0, Lcom/huawei/openalliance/ad/utils/k;

    invoke-direct {v0, p1}, Lcom/huawei/openalliance/ad/utils/k;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/huawei/hms/ads/cq;->B:Lcom/huawei/openalliance/ad/utils/k;

    return-void
.end method

.method private static I(Landroid/content/Context;)Lcom/huawei/hms/ads/cw;
    .registers 3

    sget-object v0, Lcom/huawei/hms/ads/cq;->Z:[B

    monitor-enter v0

    :try_start_3
    sget-object v1, Lcom/huawei/hms/ads/cq;->I:Lcom/huawei/hms/ads/cw;

    if-nez v1, :cond_11

    new-instance v1, Lcom/huawei/hms/ads/cq;

    invoke-direct {v1, p0}, Lcom/huawei/hms/ads/cq;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/huawei/hms/ads/cq;->I:Lcom/huawei/hms/ads/cw;

    goto :goto_11

    :catchall_f
    move-exception p0

    goto :goto_15

    :cond_11
    :goto_11
    sget-object p0, Lcom/huawei/hms/ads/cq;->I:Lcom/huawei/hms/ads/cw;

    monitor-exit v0

    return-object p0

    :goto_15
    monitor-exit v0
    :try_end_16
    .catchall {:try_start_3 .. :try_end_16} :catchall_f

    throw p0
.end method

.method public static V(Landroid/content/Context;)Lcom/huawei/hms/ads/cw;
    .registers 1

    invoke-static {p0}, Lcom/huawei/hms/ads/cq;->I(Landroid/content/Context;)Lcom/huawei/hms/ads/cw;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public Code()Z
    .registers 3

    iget-object v0, p0, Lcom/huawei/hms/ads/cq;->B:Lcom/huawei/openalliance/ad/utils/k;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/utils/k;->Code()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CN"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method public I()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public V()Z
    .registers 2

    invoke-virtual {p0}, Lcom/huawei/hms/ads/cq;->Code()Z

    move-result v0

    return v0
.end method
