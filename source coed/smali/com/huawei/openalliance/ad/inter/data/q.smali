###### Class com.huawei.openalliance.ad.inter.data.q (com.huawei.openalliance.ad.inter.data.q)
.class public Lcom/huawei/openalliance/ad/inter/data/q;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/io/Serializable;


# instance fields
.field private B:I

.field private C:I

.field private D:I

.field private F:Ljava/lang/String;

.field private I:Ljava/lang/String;

.field private L:I

.field private S:Ljava/lang/String;

.field private V:Ljava/lang/String;

.field private Z:J

.field private a:I

.field private b:J

.field private c:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Lcom/huawei/openalliance/ad/inter/data/q;->B:I

    iput v0, p0, Lcom/huawei/openalliance/ad/inter/data/q;->C:I

    const-string v1, "y"

    iput-object v1, p0, Lcom/huawei/openalliance/ad/inter/data/q;->F:Ljava/lang/String;

    iput v0, p0, Lcom/huawei/openalliance/ad/inter/data/q;->L:I

    return-void
.end method

.method public constructor <init>(Lcom/huawei/openalliance/ad/beans/metadata/MediaFile;J)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Lcom/huawei/openalliance/ad/inter/data/q;->B:I

    iput v0, p0, Lcom/huawei/openalliance/ad/inter/data/q;->C:I

    const-string v1, "y"

    iput-object v1, p0, Lcom/huawei/openalliance/ad/inter/data/q;->F:Ljava/lang/String;

    iput v0, p0, Lcom/huawei/openalliance/ad/inter/data/q;->L:I

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/beans/metadata/MediaFile;->Code()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/inter/data/q;->V:Ljava/lang/String;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/beans/metadata/MediaFile;->B()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/inter/data/q;->I:Ljava/lang/String;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/beans/metadata/MediaFile;->Z()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/huawei/openalliance/ad/inter/data/q;->Z:J

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/beans/metadata/MediaFile;->S()I

    move-result v0

    iput v0, p0, Lcom/huawei/openalliance/ad/inter/data/q;->D:I

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/beans/metadata/MediaFile;->F()I

    move-result v0

    iput v0, p0, Lcom/huawei/openalliance/ad/inter/data/q;->L:I

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/beans/metadata/MediaFile;->V()I

    move-result v0

    iput v0, p0, Lcom/huawei/openalliance/ad/inter/data/q;->B:I

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/beans/metadata/MediaFile;->I()I

    move-result v0

    iput v0, p0, Lcom/huawei/openalliance/ad/inter/data/q;->C:I

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/beans/metadata/MediaFile;->C()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/inter/data/q;->S:Ljava/lang/String;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/beans/metadata/MediaFile;->D()I

    move-result p1

    iput p1, p0, Lcom/huawei/openalliance/ad/inter/data/q;->a:I

    iput-wide p2, p0, Lcom/huawei/openalliance/ad/inter/data/q;->b:J

    return-void
.end method


# virtual methods
.method public C()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/data/q;->S:Ljava/lang/String;

    return-object v0
.end method

.method public Code(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/inter/data/q;->F:Ljava/lang/String;

    return-void
.end method

.method public I()Z
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/data/q;->I:Ljava/lang/String;

    const/4 v1, 0x1

    if-eqz v0, :cond_12

    sget-object v2, Lcom/huawei/openalliance/ad/constant/bx;->Z:Lcom/huawei/openalliance/ad/constant/bx;

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/constant/bx;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_12

    return v1

    :cond_12
    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/data/q;->c:Ljava/lang/String;

    if-eqz v0, :cond_23

    sget-object v2, Lcom/huawei/openalliance/ad/constant/bx;->Z:Lcom/huawei/openalliance/ad/constant/bx;

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/constant/bx;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_23

    return v1

    :cond_23
    const/4 v0, 0x0

    return v0
.end method

.method public L()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/inter/data/q;->D:I

    return v0
.end method

.method public S()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/data/q;->F:Ljava/lang/String;

    return-object v0
.end method

.method public V(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/inter/data/q;->c:Ljava/lang/String;

    return-void
.end method

.method public V()Z
    .registers 3

    const-string v0, "video/mp4"

    iget-object v1, p0, Lcom/huawei/openalliance/ad/inter/data/q;->V:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public Z()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/data/q;->I:Ljava/lang/String;

    return-object v0
.end method

.method public b()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/data/q;->V:Ljava/lang/String;

    return-object v0
.end method

.method public c()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/inter/data/q;->a:I

    return v0
.end method

.method public d()J
    .registers 3

    iget-wide v0, p0, Lcom/huawei/openalliance/ad/inter/data/q;->b:J

    return-wide v0
.end method

.method public e()Ljava/lang/String;
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/data/q;->I:Ljava/lang/String;

    if-eqz v0, :cond_13

    sget-object v1, Lcom/huawei/openalliance/ad/constant/bx;->Z:Lcom/huawei/openalliance/ad/constant/bx;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/constant/bx;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_13

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/data/q;->I:Ljava/lang/String;

    return-object v0

    :cond_13
    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/data/q;->c:Ljava/lang/String;

    return-object v0
.end method

.method public f()Ljava/lang/Float;
    .registers 3

    iget v0, p0, Lcom/huawei/openalliance/ad/inter/data/q;->B:I

    if-lez v0, :cond_10

    iget v1, p0, Lcom/huawei/openalliance/ad/inter/data/q;->C:I

    if-lez v1, :cond_10

    int-to-float v0, v0

    int-to-float v1, v1

    div-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    return-object v0

    :cond_10
    const/4 v0, 0x0

    return-object v0
.end method
