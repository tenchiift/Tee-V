###### Class com.huawei.openalliance.ad.inter.data.k (com.huawei.openalliance.ad.inter.data.k)
.class public Lcom/huawei/openalliance/ad/inter/data/k;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/io/Serializable;


# static fields
.field private static final Code:J = 0x1d015dcL


# instance fields
.field private B:I

.field private C:I

.field private D:Ljava/lang/String;

.field private F:Z

.field private I:Ljava/lang/String;

.field private S:Ljava/lang/String;

.field private V:Ljava/lang/String;

.field private Z:I


# direct methods
.method public constructor <init>()V
    .registers 2
    .annotation build Lcom/huawei/openalliance/ad/annotations/b;
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Lcom/huawei/openalliance/ad/inter/data/k;->Z:I

    iput v0, p0, Lcom/huawei/openalliance/ad/inter/data/k;->B:I

    return-void
.end method

.method public constructor <init>(Lcom/huawei/openalliance/ad/beans/metadata/ImageInfo;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Lcom/huawei/openalliance/ad/inter/data/k;->Z:I

    iput v0, p0, Lcom/huawei/openalliance/ad/inter/data/k;->B:I

    if-eqz p1, :cond_65

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/beans/metadata/ImageInfo;->I()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/huawei/openalliance/ad/inter/data/k;->V:Ljava/lang/String;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/beans/metadata/ImageInfo;->I()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/huawei/openalliance/ad/inter/data/k;->I:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_3e

    iget-object v1, p0, Lcom/huawei/openalliance/ad/inter/data/k;->I:Ljava/lang/String;

    sget-object v2, Lcom/huawei/openalliance/ad/constant/bx;->Code:Lcom/huawei/openalliance/ad/constant/bx;

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/constant/bx;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_3e

    iget-object v1, p0, Lcom/huawei/openalliance/ad/inter/data/k;->I:Ljava/lang/String;

    sget-object v2, Lcom/huawei/openalliance/ad/constant/bx;->V:Lcom/huawei/openalliance/ad/constant/bx;

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/constant/bx;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_3e

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/beans/metadata/ImageInfo;->F()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/huawei/openalliance/ad/inter/data/k;->I:Ljava/lang/String;

    :cond_3e
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/beans/metadata/ImageInfo;->Z()I

    move-result v1

    iput v1, p0, Lcom/huawei/openalliance/ad/inter/data/k;->Z:I

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/beans/metadata/ImageInfo;->B()I

    move-result v1

    iput v1, p0, Lcom/huawei/openalliance/ad/inter/data/k;->B:I

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/beans/metadata/ImageInfo;->Code()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/huawei/openalliance/ad/inter/data/k;->S:Ljava/lang/String;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/beans/metadata/ImageInfo;->V()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/huawei/openalliance/ad/inter/data/k;->D:Ljava/lang/String;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/beans/metadata/ImageInfo;->C()I

    move-result v1

    iput v1, p0, Lcom/huawei/openalliance/ad/inter/data/k;->C:I

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/beans/metadata/ImageInfo;->S()I

    move-result p1

    if-nez p1, :cond_63

    const/4 v0, 0x1

    :cond_63
    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/inter/data/k;->F:Z

    :cond_65
    return-void
.end method


# virtual methods
.method public B()I
    .registers 2
    .annotation build Lcom/huawei/openalliance/ad/annotations/b;
    .end annotation

    iget v0, p0, Lcom/huawei/openalliance/ad/inter/data/k;->B:I

    return v0
.end method

.method public C()I
    .registers 2
    .annotation build Lcom/huawei/openalliance/ad/annotations/b;
    .end annotation

    iget v0, p0, Lcom/huawei/openalliance/ad/inter/data/k;->Z:I

    return v0
.end method

.method public Code(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/inter/data/k;->I:Ljava/lang/String;

    return-void
.end method

.method public Code()Z
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/data/k;->V:Ljava/lang/String;

    if-eqz v0, :cond_12

    sget-object v1, Lcom/huawei/openalliance/ad/constant/bx;->Z:Lcom/huawei/openalliance/ad/constant/bx;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/constant/bx;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_12

    const/4 v0, 0x1

    return v0

    :cond_12
    const/4 v0, 0x0

    return v0
.end method

.method public D()Ljava/lang/String;
    .registers 2
    .annotation build Lcom/huawei/openalliance/ad/annotations/b;
    .end annotation

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/data/k;->I:Ljava/lang/String;

    return-object v0
.end method

.method public F()I
    .registers 2
    .annotation build Lcom/huawei/openalliance/ad/annotations/b;
    .end annotation

    iget v0, p0, Lcom/huawei/openalliance/ad/inter/data/k;->C:I

    return v0
.end method

.method public I()Ljava/lang/String;
    .registers 2
    .annotation build Lcom/huawei/openalliance/ad/annotations/b;
    .end annotation

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/data/k;->S:Ljava/lang/String;

    return-object v0
.end method

.method public S()Z
    .registers 2
    .annotation build Lcom/huawei/openalliance/ad/annotations/b;
    .end annotation

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/inter/data/k;->F:Z

    return v0
.end method

.method public V()Ljava/lang/String;
    .registers 2
    .annotation build Lcom/huawei/openalliance/ad/annotations/b;
    .end annotation

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/data/k;->D:Ljava/lang/String;

    return-object v0
.end method

.method public Z()Ljava/lang/String;
    .registers 2
    .annotation build Lcom/huawei/openalliance/ad/annotations/b;
    .end annotation

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/data/k;->V:Ljava/lang/String;

    return-object v0
.end method
