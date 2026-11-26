###### Class com.huawei.openalliance.ad.beans.metadata.v3.Asset (com.huawei.openalliance.ad.beans.metadata.v3.Asset)
.class public Lcom/huawei/openalliance/ad/beans/metadata/v3/Asset;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/io/Serializable;


# static fields
.field private static final serialVersionUID:J = 0x4738c6099c9c013dL


# instance fields
.field private alias:Ljava/lang/String;

.field private context:Ljava/lang/String;

.field private data:Lcom/huawei/openalliance/ad/beans/metadata/v3/openrtb/Data;

.field private filePath:Ljava/lang/String;

.field private id:I

.field private img:Lcom/huawei/openalliance/ad/beans/metadata/v3/openrtb/Image;

.field private title:Lcom/huawei/openalliance/ad/beans/metadata/v3/openrtb/Title;

.field private video:Lcom/huawei/openalliance/ad/beans/metadata/v3/openrtb/Video;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public B()Lcom/huawei/openalliance/ad/beans/metadata/v3/openrtb/Video;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/beans/metadata/v3/Asset;->video:Lcom/huawei/openalliance/ad/beans/metadata/v3/openrtb/Video;

    return-object v0
.end method

.method public C()Lcom/huawei/openalliance/ad/beans/metadata/v3/openrtb/Title;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/beans/metadata/v3/Asset;->title:Lcom/huawei/openalliance/ad/beans/metadata/v3/openrtb/Title;

    return-object v0
.end method

.method public Code()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/beans/metadata/v3/Asset;->id:I

    return v0
.end method

.method public Code(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/beans/metadata/v3/Asset;->id:I

    return-void
.end method

.method public Code(Lcom/huawei/openalliance/ad/beans/metadata/v3/openrtb/Data;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/beans/metadata/v3/Asset;->data:Lcom/huawei/openalliance/ad/beans/metadata/v3/openrtb/Data;

    return-void
.end method

.method public Code(Lcom/huawei/openalliance/ad/beans/metadata/v3/openrtb/Image;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/beans/metadata/v3/Asset;->img:Lcom/huawei/openalliance/ad/beans/metadata/v3/openrtb/Image;

    return-void
.end method

.method public Code(Lcom/huawei/openalliance/ad/beans/metadata/v3/openrtb/Title;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/beans/metadata/v3/Asset;->title:Lcom/huawei/openalliance/ad/beans/metadata/v3/openrtb/Title;

    return-void
.end method

.method public Code(Lcom/huawei/openalliance/ad/beans/metadata/v3/openrtb/Video;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/beans/metadata/v3/Asset;->video:Lcom/huawei/openalliance/ad/beans/metadata/v3/openrtb/Video;

    return-void
.end method

.method public Code(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/beans/metadata/v3/Asset;->alias:Ljava/lang/String;

    return-void
.end method

.method public F()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/beans/metadata/v3/Asset;->context:Ljava/lang/String;

    return-object v0
.end method

.method public I()Lcom/huawei/openalliance/ad/beans/metadata/v3/openrtb/Data;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/beans/metadata/v3/Asset;->data:Lcom/huawei/openalliance/ad/beans/metadata/v3/openrtb/Data;

    return-object v0
.end method

.method public I(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/beans/metadata/v3/Asset;->context:Ljava/lang/String;

    return-void
.end method

.method public S()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/beans/metadata/v3/Asset;->filePath:Ljava/lang/String;

    return-object v0
.end method

.method public V()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/beans/metadata/v3/Asset;->alias:Ljava/lang/String;

    return-object v0
.end method

.method public V(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/beans/metadata/v3/Asset;->filePath:Ljava/lang/String;

    return-void
.end method

.method public Z()Lcom/huawei/openalliance/ad/beans/metadata/v3/openrtb/Image;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/beans/metadata/v3/Asset;->img:Lcom/huawei/openalliance/ad/beans/metadata/v3/openrtb/Image;

    return-object v0
.end method
