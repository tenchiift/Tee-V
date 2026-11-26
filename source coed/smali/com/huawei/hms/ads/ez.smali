###### Class com.huawei.hms.ads.ez (com.huawei.hms.ads.ez)
.class public final Lcom/huawei/hms/ads/ez;
.super Lcom/huawei/hms/ads/ev;


# direct methods
.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/hms/ads/ev;-><init>()V

    return-void
.end method

.method public static Code()Lcom/huawei/hms/ads/fc;
    .registers 1

    new-instance v0, Lcom/huawei/hms/ads/ez;

    invoke-direct {v0}, Lcom/huawei/hms/ads/ez;-><init>()V

    return-object v0
.end method

.method private Code(Ljava/lang/String;ILjava/lang/String;)V
    .registers 5

    if-nez p1, :cond_3

    goto :goto_1e

    :cond_3
    const/4 v0, 0x3

    if-eq p2, v0, :cond_1e

    const/4 v0, 0x4

    if-eq p2, v0, :cond_1b

    const/4 v0, 0x5

    if-eq p2, v0, :cond_17

    const/4 v0, 0x6

    if-eq p2, v0, :cond_13

    invoke-static {p3, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_13
    invoke-static {p3, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_17
    invoke-static {p3, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_1b
    invoke-static {p3, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1e
    :goto_1e
    return-void
.end method


# virtual methods
.method public Code(Ljava/lang/String;Ljava/lang/String;)Lcom/huawei/hms/ads/fc;
    .registers 4

    iget-object v0, p0, Lcom/huawei/hms/ads/ev;->Code:Lcom/huawei/hms/ads/fc;

    if-eqz v0, :cond_7

    invoke-interface {v0, p1, p2}, Lcom/huawei/hms/ads/fc;->Code(Ljava/lang/String;Ljava/lang/String;)Lcom/huawei/hms/ads/fc;

    :cond_7
    return-object p0
.end method

.method public Code(Lcom/huawei/hms/ads/fe;ILjava/lang/String;)V
    .registers 5

    if-nez p1, :cond_3

    goto :goto_11

    :cond_3
    invoke-virtual {p1}, Lcom/huawei/hms/ads/fe;->V()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0, p2, p3}, Lcom/huawei/hms/ads/ez;->Code(Ljava/lang/String;ILjava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/hms/ads/ev;->Code:Lcom/huawei/hms/ads/fc;

    if-eqz v0, :cond_11

    invoke-interface {v0, p1, p2, p3}, Lcom/huawei/hms/ads/fc;->Code(Lcom/huawei/hms/ads/fe;ILjava/lang/String;)V

    :cond_11
    :goto_11
    return-void
.end method
