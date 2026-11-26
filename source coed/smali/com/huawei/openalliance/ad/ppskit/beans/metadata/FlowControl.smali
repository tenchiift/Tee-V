###### Class com.huawei.openalliance.ad.ppskit.beans.metadata.FlowControl (com.huawei.openalliance.ad.ppskit.beans.metadata.FlowControl)
.class public Lcom/huawei/openalliance/ad/ppskit/beans/metadata/FlowControl;
.super Ljava/lang/Object;


# instance fields
.field fcEndTime:J

.field fcRatio:I


# direct methods
.method public constructor <init>()V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/FlowControl;->fcRatio:I

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/FlowControl;->fcEndTime:J

    return-void
.end method


# virtual methods
.method public a()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/FlowControl;->fcRatio:I

    return v0
.end method

.method public a(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/FlowControl;->fcRatio:I

    return-void
.end method

.method public a(J)V
    .registers 3

    iput-wide p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/FlowControl;->fcEndTime:J

    return-void
.end method

.method public b()J
    .registers 3

    iget-wide v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/FlowControl;->fcEndTime:J

    return-wide v0
.end method
