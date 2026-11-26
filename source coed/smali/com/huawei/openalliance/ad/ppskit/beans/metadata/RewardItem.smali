###### Class com.huawei.openalliance.ad.ppskit.beans.metadata.RewardItem (com.huawei.openalliance.ad.ppskit.beans.metadata.RewardItem)
.class public Lcom/huawei/openalliance/ad/ppskit/beans/metadata/RewardItem;
.super Lcom/huawei/openalliance/ad/ppskit/beans/base/RspBean;

# interfaces
.implements Ljava/io/Serializable;


# static fields
.field private static final serialVersionUID:J = 0x1d011f4L


# instance fields
.field private amount:I

.field private type:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/beans/base/RspBean;-><init>()V

    return-void
.end method


# virtual methods
.method public a()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/RewardItem;->type:Ljava/lang/String;

    return-object v0
.end method

.method public a(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/RewardItem;->amount:I

    return-void
.end method

.method public a(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/RewardItem;->type:Ljava/lang/String;

    return-void
.end method

.method public b()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/RewardItem;->amount:I

    return v0
.end method
