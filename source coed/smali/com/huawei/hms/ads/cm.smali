###### Class com.huawei.hms.ads.cm (com.huawei.hms.ads.cm)
.class public Lcom/huawei/hms/ads/cm;
.super Ljava/lang/Object;


# static fields
.field private static volatile Code:Lcom/huawei/hms/ads/cx;

.field private static final V:[B


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/4 v0, 0x0

    new-array v0, v0, [B

    sput-object v0, Lcom/huawei/hms/ads/cm;->V:[B

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static Code(Landroid/content/Context;)Lcom/huawei/hms/ads/cx;
    .registers 3

    sget-object v0, Lcom/huawei/hms/ads/cm;->Code:Lcom/huawei/hms/ads/cx;

    if-nez v0, :cond_23

    sget-object v0, Lcom/huawei/hms/ads/cm;->V:[B

    monitor-enter v0

    :try_start_7
    sget-object v1, Lcom/huawei/hms/ads/cm;->Code:Lcom/huawei/hms/ads/cx;

    if-nez v1, :cond_1f

    invoke-static {p0}, Lcom/huawei/hms/ads/cl;->Z(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_1a

    invoke-static {p0}, Lcom/huawei/hms/ads/cs;->Code(Landroid/content/Context;)Lcom/huawei/hms/ads/cx;

    move-result-object p0

    :goto_15
    sput-object p0, Lcom/huawei/hms/ads/cm;->Code:Lcom/huawei/hms/ads/cx;

    goto :goto_1f

    :catchall_18
    move-exception p0

    goto :goto_21

    :cond_1a
    invoke-static {p0}, Lcom/huawei/hms/ads/cu;->Code(Landroid/content/Context;)Lcom/huawei/hms/ads/cx;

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
    sget-object p0, Lcom/huawei/hms/ads/cm;->Code:Lcom/huawei/hms/ads/cx;

    return-object p0
.end method
