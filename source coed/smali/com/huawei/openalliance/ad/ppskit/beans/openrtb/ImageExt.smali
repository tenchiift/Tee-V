###### Class com.huawei.openalliance.ad.ppskit.beans.openrtb.ImageExt (com.huawei.openalliance.ad.ppskit.beans.openrtb.ImageExt)
.class public Lcom/huawei/openalliance/ad/ppskit/beans/openrtb/ImageExt;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/io/Serializable;


# static fields
.field private static final serialVersionUID:J = 0x98a9fc3a1cb5911L


# instance fields
.field private checkSHA256Flag:I

.field private format:Ljava/lang/String;

.field private sha256:Ljava/lang/String;

.field private size:J


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a()J
    .registers 3

    iget-wide v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/openrtb/ImageExt;->size:J

    return-wide v0
.end method

.method public a(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/openrtb/ImageExt;->checkSHA256Flag:I

    return-void
.end method

.method public a(J)V
    .registers 3

    iput-wide p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/openrtb/ImageExt;->size:J

    return-void
.end method

.method public a(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/openrtb/ImageExt;->sha256:Ljava/lang/String;

    return-void
.end method

.method public b()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/openrtb/ImageExt;->sha256:Ljava/lang/String;

    return-object v0
.end method

.method public b(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/openrtb/ImageExt;->format:Ljava/lang/String;

    return-void
.end method

.method public c()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/openrtb/ImageExt;->format:Ljava/lang/String;

    return-object v0
.end method

.method public d()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/openrtb/ImageExt;->checkSHA256Flag:I

    return v0
.end method
