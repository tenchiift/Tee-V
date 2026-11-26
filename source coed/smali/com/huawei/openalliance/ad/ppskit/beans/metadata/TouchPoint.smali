###### Class com.huawei.openalliance.ad.ppskit.beans.metadata.TouchPoint (com.huawei.openalliance.ad.ppskit.beans.metadata.TouchPoint)
.class public Lcom/huawei/openalliance/ad/ppskit/beans/metadata/TouchPoint;
.super Ljava/lang/Object;


# instance fields
.field private rawX:I

.field private rawY:I

.field private taskId:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(IILjava/lang/String;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/TouchPoint;->rawX:I

    iput p2, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/TouchPoint;->rawY:I

    iput-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/TouchPoint;->taskId:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public a()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/TouchPoint;->rawX:I

    return v0
.end method

.method public a(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/TouchPoint;->rawX:I

    return-void
.end method

.method public a(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/TouchPoint;->taskId:Ljava/lang/String;

    return-void
.end method

.method public b()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/TouchPoint;->rawY:I

    return v0
.end method

.method public b(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/TouchPoint;->rawY:I

    return-void
.end method

.method public c()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/TouchPoint;->taskId:Ljava/lang/String;

    return-object v0
.end method
