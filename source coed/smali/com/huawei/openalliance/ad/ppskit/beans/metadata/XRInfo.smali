###### Class com.huawei.openalliance.ad.ppskit.beans.metadata.XRInfo (com.huawei.openalliance.ad.ppskit.beans.metadata.XRInfo)
.class public Lcom/huawei/openalliance/ad/ppskit/beans/metadata/XRInfo;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/io/Serializable;


# static fields
.field private static final serialVersionUID:J = 0x1d07784L


# instance fields
.field private bg:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ImageInfo;

.field private cta:Ljava/lang/String;

.field private df:Ljava/lang/String;

.field private downNet:I
    .annotation runtime Lcom/huawei/openalliance/ad/ppskit/annotations/h;
        b = Lcom/huawei/openalliance/ad/ppskit/constant/NetworkTypeForControl;
        c = 0x0
    .end annotation
.end field

.field private mfn:Ljava/lang/String;

.field private prv:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ImageInfo;

.field private title:Ljava/lang/String;

.field private xrFile:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ImageInfo;


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/XRInfo;->downNet:I

    return-void
.end method

.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ImageInfo;Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ImageInfo;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ImageInfo;Ljava/lang/String;Ljava/lang/String;I)V
    .registers 9

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/XRInfo;->xrFile:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ImageInfo;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/XRInfo;->mfn:Ljava/lang/String;

    iput-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/XRInfo;->df:Ljava/lang/String;

    iput-object p4, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/XRInfo;->bg:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ImageInfo;

    iput-object p5, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/XRInfo;->prv:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ImageInfo;

    iput-object p6, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/XRInfo;->title:Ljava/lang/String;

    iput-object p7, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/XRInfo;->cta:Ljava/lang/String;

    iput p8, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/XRInfo;->downNet:I

    return-void
.end method


# virtual methods
.method public a()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ImageInfo;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/XRInfo;->xrFile:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ImageInfo;

    return-object v0
.end method

.method public a(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/XRInfo;->downNet:I

    return-void
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ImageInfo;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/XRInfo;->xrFile:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ImageInfo;

    return-void
.end method

.method public a(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/XRInfo;->mfn:Ljava/lang/String;

    return-void
.end method

.method public b()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/XRInfo;->mfn:Ljava/lang/String;

    return-object v0
.end method

.method public b(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ImageInfo;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/XRInfo;->bg:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ImageInfo;

    return-void
.end method

.method public b(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/XRInfo;->df:Ljava/lang/String;

    return-void
.end method

.method public c()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/XRInfo;->df:Ljava/lang/String;

    return-object v0
.end method

.method public c(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ImageInfo;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/XRInfo;->prv:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ImageInfo;

    return-void
.end method

.method public c(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/XRInfo;->title:Ljava/lang/String;

    return-void
.end method

.method public d()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ImageInfo;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/XRInfo;->bg:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ImageInfo;

    return-object v0
.end method

.method public d(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/XRInfo;->cta:Ljava/lang/String;

    return-void
.end method

.method public e()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ImageInfo;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/XRInfo;->prv:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ImageInfo;

    return-object v0
.end method

.method public f()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/XRInfo;->title:Ljava/lang/String;

    return-object v0
.end method

.method public g()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/XRInfo;->cta:Ljava/lang/String;

    return-object v0
.end method

.method public h()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/XRInfo;->downNet:I

    return v0
.end method
