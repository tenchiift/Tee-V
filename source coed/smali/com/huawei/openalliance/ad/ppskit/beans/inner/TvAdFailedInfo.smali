###### Class com.huawei.openalliance.ad.ppskit.beans.inner.TvAdFailedInfo (com.huawei.openalliance.ad.ppskit.beans.inner.TvAdFailedInfo)
.class public Lcom/huawei/openalliance/ad/ppskit/beans/inner/TvAdFailedInfo;
.super Ljava/lang/Object;


# instance fields
.field private brand:Ljava/lang/String;

.field private errCode:I

.field private playMode:I

.field private slotId:Ljava/lang/String;

.field private startMode:I

.field private timestamp:J


# direct methods
.method public constructor <init>(JILjava/lang/String;ILjava/lang/String;I)V
    .registers 8

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/TvAdFailedInfo;->timestamp:J

    iput p3, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/TvAdFailedInfo;->startMode:I

    iput-object p4, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/TvAdFailedInfo;->slotId:Ljava/lang/String;

    iput p5, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/TvAdFailedInfo;->playMode:I

    iput-object p6, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/TvAdFailedInfo;->brand:Ljava/lang/String;

    iput p7, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/TvAdFailedInfo;->errCode:I

    return-void
.end method


# virtual methods
.method public a()J
    .registers 3

    iget-wide v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/TvAdFailedInfo;->timestamp:J

    return-wide v0
.end method

.method public b()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/TvAdFailedInfo;->startMode:I

    return v0
.end method

.method public c()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/TvAdFailedInfo;->slotId:Ljava/lang/String;

    return-object v0
.end method

.method public d()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/TvAdFailedInfo;->playMode:I

    return v0
.end method

.method public e()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/TvAdFailedInfo;->brand:Ljava/lang/String;

    return-object v0
.end method

.method public f()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/TvAdFailedInfo;->errCode:I

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "TvAdFailedInfo{timestamp="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/TvAdFailedInfo;->timestamp:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", startMode="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/TvAdFailedInfo;->startMode:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", slotId=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/TvAdFailedInfo;->slotId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\', playMode="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/TvAdFailedInfo;->playMode:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", brand=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/TvAdFailedInfo;->brand:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\', errCode="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/TvAdFailedInfo;->errCode:I

    const/16 v2, 0x7d

    invoke-static {v0, v1, v2}, Landroidx/appcompat/widget/y;->f(Ljava/lang/StringBuilder;IC)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
