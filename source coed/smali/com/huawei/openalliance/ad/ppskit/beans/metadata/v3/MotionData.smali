###### Class com.huawei.openalliance.ad.ppskit.beans.metadata.v3.MotionData (com.huawei.openalliance.ad.ppskit.beans.metadata.v3.MotionData)
.class public Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/MotionData;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/io/Serializable;


# static fields
.field private static final serialVersionUID:J = 0x532c99b68a11a9b7L


# instance fields
.field private dataId:J

.field private duration:I

.field private filePath:Ljava/lang/String;

.field private format:Ljava/lang/String;

.field private height:I

.field private sha256:Ljava/lang/String;

.field private size:I

.field private url:Ljava/lang/String;

.field private width:I


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a()J
    .registers 3

    iget-wide v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/MotionData;->dataId:J

    return-wide v0
.end method

.method public a(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/MotionData;->width:I

    return-void
.end method

.method public a(J)V
    .registers 3

    iput-wide p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/MotionData;->dataId:J

    return-void
.end method

.method public a(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/MotionData;->format:Ljava/lang/String;

    return-void
.end method

.method public b()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/MotionData;->width:I

    return v0
.end method

.method public b(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/MotionData;->height:I

    return-void
.end method

.method public b(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/MotionData;->url:Ljava/lang/String;

    return-void
.end method

.method public c()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/MotionData;->height:I

    return v0
.end method

.method public c(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/MotionData;->size:I

    return-void
.end method

.method public c(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/MotionData;->sha256:Ljava/lang/String;

    return-void
.end method

.method public d()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/MotionData;->format:Ljava/lang/String;

    return-object v0
.end method

.method public d(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/MotionData;->duration:I

    return-void
.end method

.method public d(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/MotionData;->filePath:Ljava/lang/String;

    return-void
.end method

.method public e()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/MotionData;->size:I

    return v0
.end method

.method public f()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/MotionData;->duration:I

    return v0
.end method

.method public g()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/MotionData;->url:Ljava/lang/String;

    return-object v0
.end method

.method public h()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/MotionData;->sha256:Ljava/lang/String;

    return-object v0
.end method

.method public i()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/MotionData;->filePath:Ljava/lang/String;

    return-object v0
.end method
