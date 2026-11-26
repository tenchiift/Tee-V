###### Class com.huawei.openalliance.ad.ppskit.beans.metadata.Rule (com.huawei.openalliance.ad.ppskit.beans.metadata.Rule)
.class public Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Rule;
.super Lcom/huawei/openalliance/ad/ppskit/beans/base/RspBean;


# static fields
.field private static final TAG:Ljava/lang/String; = "Rule"


# instance fields
.field private noShowTime:J

.field private skippedAdMaxTimes:I

.field private skippedAdMinTimes:I

.field private timeScope:I


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/beans/base/RspBean;-><init>()V

    return-void
.end method


# virtual methods
.method public a()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Rule;->timeScope:I

    return v0
.end method

.method public a(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Rule;->timeScope:I

    return-void
.end method

.method public a(J)V
    .registers 3

    iput-wide p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Rule;->noShowTime:J

    return-void
.end method

.method public b()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Rule;->skippedAdMinTimes:I

    return v0
.end method

.method public b(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Rule;->skippedAdMinTimes:I

    return-void
.end method

.method public c()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Rule;->skippedAdMaxTimes:I

    return v0
.end method

.method public c(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Rule;->skippedAdMaxTimes:I

    return-void
.end method

.method public d()J
    .registers 3

    iget-wide v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Rule;->noShowTime:J

    return-wide v0
.end method
