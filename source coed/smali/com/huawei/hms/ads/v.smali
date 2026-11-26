###### Class com.huawei.hms.ads.v (com.huawei.hms.ads.v)
.class public Lcom/huawei/hms/ads/v;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/hms/ads/t;


# instance fields
.field private B:I

.field private C:Lcom/huawei/hms/ads/VideoConfiguration;

.field private Code:Z

.field private D:Lcom/huawei/hms/ads/AdSize;

.field private F:Ljava/lang/Integer;

.field private I:I

.field private L:I

.field private S:Z

.field private V:I

.field private Z:Z


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    iput v0, p0, Lcom/huawei/hms/ads/v;->B:I

    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/hms/ads/v;->F:Ljava/lang/Integer;

    const/4 v0, -0x1

    iput v0, p0, Lcom/huawei/hms/ads/v;->L:I

    return-void
.end method

.method private B(I)I
    .registers 3

    const/4 v0, 0x1

    if-eqz p1, :cond_d

    if-eq p1, v0, :cond_b

    const/4 v0, 0x2

    if-eq p1, v0, :cond_a

    const/4 p1, 0x0

    return p1

    :cond_a
    return v0

    :cond_b
    const/4 p1, 0x3

    return p1

    :cond_d
    return v0
.end method


# virtual methods
.method public B()I
    .registers 2

    iget v0, p0, Lcom/huawei/hms/ads/v;->B:I

    return v0
.end method

.method public C()Lcom/huawei/hms/ads/VideoConfiguration;
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/v;->C:Lcom/huawei/hms/ads/VideoConfiguration;

    return-object v0
.end method

.method public Code(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/hms/ads/v;->V:I

    invoke-direct {p0, p1}, Lcom/huawei/hms/ads/v;->B(I)I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/hms/ads/v;->F:Ljava/lang/Integer;

    return-void
.end method

.method public Code(Lcom/huawei/hms/ads/AdSize;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/hms/ads/v;->D:Lcom/huawei/hms/ads/AdSize;

    return-void
.end method

.method public Code(Lcom/huawei/hms/ads/VideoConfiguration;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/hms/ads/v;->C:Lcom/huawei/hms/ads/VideoConfiguration;

    return-void
.end method

.method public Code(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/hms/ads/v;->Code:Z

    return-void
.end method

.method public Code()Z
    .registers 2

    iget-boolean v0, p0, Lcom/huawei/hms/ads/v;->Code:Z

    return v0
.end method

.method public D()Lcom/huawei/hms/ads/AdSize;
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/v;->D:Lcom/huawei/hms/ads/AdSize;

    return-object v0
.end method

.method public F()Ljava/lang/Integer;
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/v;->F:Ljava/lang/Integer;

    return-object v0
.end method

.method public I()I
    .registers 2

    iget v0, p0, Lcom/huawei/hms/ads/v;->I:I

    return v0
.end method

.method public I(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/hms/ads/v;->B:I

    return-void
.end method

.method public I(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/hms/ads/v;->S:Z

    return-void
.end method

.method public L()I
    .registers 2

    iget v0, p0, Lcom/huawei/hms/ads/v;->L:I

    return v0
.end method

.method public S()Z
    .registers 2

    iget-boolean v0, p0, Lcom/huawei/hms/ads/v;->S:Z

    return v0
.end method

.method public V()I
    .registers 2

    iget v0, p0, Lcom/huawei/hms/ads/v;->V:I

    return v0
.end method

.method public V(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/hms/ads/v;->I:I

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/hms/ads/v;->F:Ljava/lang/Integer;

    return-void
.end method

.method public V(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/hms/ads/v;->Z:Z

    return-void
.end method

.method public Z(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/hms/ads/v;->L:I

    return-void
.end method

.method public Z()Z
    .registers 2

    iget-boolean v0, p0, Lcom/huawei/hms/ads/v;->Z:Z

    return v0
.end method
