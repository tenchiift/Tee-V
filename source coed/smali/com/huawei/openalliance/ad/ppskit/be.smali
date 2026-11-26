###### Class com.huawei.openalliance.ad.ppskit.be (com.huawei.openalliance.ad.ppskit.be)
.class public Lcom/huawei/openalliance/ad/ppskit/be;
.super Ljava/lang/Object;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a(Ljava/lang/annotation/Annotation;)Lcom/huawei/openalliance/ad/ppskit/bf;
    .registers 1

    instance-of p0, p0, Lcom/huawei/openalliance/ad/ppskit/annotations/h;

    if-eqz p0, :cond_a

    new-instance p0, Lcom/huawei/openalliance/ad/ppskit/bg;

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/bg;-><init>()V

    return-object p0

    :cond_a
    const/4 p0, 0x0

    return-object p0
.end method
