###### Class com.huawei.openalliance.ad.beans.metadata.v3.openrtb.Data (com.huawei.openalliance.ad.beans.metadata.v3.openrtb.Data)
.class public Lcom/huawei/openalliance/ad/beans/metadata/v3/openrtb/Data;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/io/Serializable;


# static fields
.field private static final serialVersionUID:J = 0x392df54a9473389eL


# instance fields
.field private len:I

.field private type:I

.field private value:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public Code()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/beans/metadata/v3/openrtb/Data;->type:I

    return v0
.end method

.method public Code(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/beans/metadata/v3/openrtb/Data;->type:I

    return-void
.end method

.method public Code(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/beans/metadata/v3/openrtb/Data;->value:Ljava/lang/String;

    return-void
.end method

.method public I()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/beans/metadata/v3/openrtb/Data;->len:I

    return v0
.end method

.method public V()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/beans/metadata/v3/openrtb/Data;->value:Ljava/lang/String;

    return-object v0
.end method

.method public V(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/beans/metadata/v3/openrtb/Data;->len:I

    return-void
.end method
