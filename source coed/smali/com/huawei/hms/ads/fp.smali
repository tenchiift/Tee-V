###### Class com.huawei.hms.ads.fp (com.huawei.hms.ads.fp)
.class public Lcom/huawei/hms/ads/fp;
.super Ljava/lang/Object;


# static fields
.field private static final Code:Ljava/lang/String; = "fp"


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static Code(ILcom/huawei/hms/ads/ka;)Lcom/huawei/hms/ads/fo;
    .registers 6

    sget-object v0, Lcom/huawei/hms/ads/fp;->Code:Ljava/lang/String;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v1, v2, v3

    const-string v1, "create ad mediator: %s"

    invoke-static {v0, v1, v2}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    const/4 v0, 0x2

    if-eq p0, v0, :cond_1e

    const/4 v0, 0x3

    if-ne p0, v0, :cond_18

    goto :goto_1e

    :cond_18
    new-instance p0, Lcom/huawei/hms/ads/fq;

    invoke-direct {p0, p1}, Lcom/huawei/hms/ads/fq;-><init>(Lcom/huawei/hms/ads/ka;)V

    return-object p0

    :cond_1e
    :goto_1e
    new-instance p0, Lcom/huawei/hms/ads/fr;

    invoke-direct {p0, p1}, Lcom/huawei/hms/ads/fr;-><init>(Lcom/huawei/hms/ads/ka;)V

    return-object p0
.end method
