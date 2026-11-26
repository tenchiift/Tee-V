###### Class com.huawei.openalliance.ad.beans.metadata.v3.openrtb.Title (com.huawei.openalliance.ad.beans.metadata.v3.openrtb.Title)
.class public Lcom/huawei/openalliance/ad/beans/metadata/v3/openrtb/Title;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/io/Serializable;


# static fields
.field private static final serialVersionUID:J = 0x33aeb6d0c69505daL


# instance fields
.field private len:I

.field private text:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public Code()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/beans/metadata/v3/openrtb/Title;->text:Ljava/lang/String;

    return-object v0
.end method

.method public Code(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/beans/metadata/v3/openrtb/Title;->len:I

    return-void
.end method

.method public Code(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/beans/metadata/v3/openrtb/Title;->text:Ljava/lang/String;

    return-void
.end method

.method public V()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/beans/metadata/v3/openrtb/Title;->len:I

    return v0
.end method
