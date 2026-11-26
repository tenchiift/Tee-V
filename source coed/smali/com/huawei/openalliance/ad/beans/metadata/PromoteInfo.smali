###### Class com.huawei.openalliance.ad.beans.metadata.PromoteInfo (com.huawei.openalliance.ad.beans.metadata.PromoteInfo)
.class public Lcom/huawei/openalliance/ad/beans/metadata/PromoteInfo;
.super Ljava/lang/Object;


# instance fields
.field private name:Ljava/lang/String;

.field private type:I


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public Code()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/beans/metadata/PromoteInfo;->type:I

    return v0
.end method

.method public Code(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/beans/metadata/PromoteInfo;->type:I

    return-void
.end method

.method public Code(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/beans/metadata/PromoteInfo;->name:Ljava/lang/String;

    return-void
.end method

.method public V()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/beans/metadata/PromoteInfo;->name:Ljava/lang/String;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/ax;->V(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
