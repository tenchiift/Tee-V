###### Class com.huawei.hms.ads.eb (com.huawei.hms.ads.eb)
.class Lcom/huawei/hms/ads/eb;
.super Ljava/lang/Object;


# instance fields
.field private final B:I

.field private final C:I

.field private final Code:[F

.field private final D:I

.field private final F:Ljava/nio/FloatBuffer;

.field private final I:I

.field private final L:I

.field private final S:[F

.field private final V:Ljava/nio/FloatBuffer;

.field private final Z:I


# direct methods
.method public constructor <init>([FLjava/nio/FloatBuffer;IIII[FLjava/nio/FloatBuffer;II)V
    .registers 11

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/huawei/hms/ads/eb;->Code:[F

    iput-object p2, p0, Lcom/huawei/hms/ads/eb;->V:Ljava/nio/FloatBuffer;

    iput p3, p0, Lcom/huawei/hms/ads/eb;->I:I

    iput p4, p0, Lcom/huawei/hms/ads/eb;->Z:I

    iput p5, p0, Lcom/huawei/hms/ads/eb;->B:I

    iput p6, p0, Lcom/huawei/hms/ads/eb;->C:I

    iput-object p7, p0, Lcom/huawei/hms/ads/eb;->S:[F

    iput-object p8, p0, Lcom/huawei/hms/ads/eb;->F:Ljava/nio/FloatBuffer;

    iput p9, p0, Lcom/huawei/hms/ads/eb;->D:I

    iput p10, p0, Lcom/huawei/hms/ads/eb;->L:I

    return-void
.end method


# virtual methods
.method public B()I
    .registers 2

    iget v0, p0, Lcom/huawei/hms/ads/eb;->B:I

    return v0
.end method

.method public C()I
    .registers 2

    iget v0, p0, Lcom/huawei/hms/ads/eb;->C:I

    return v0
.end method

.method public Code()[F
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/eb;->Code:[F

    return-object v0
.end method

.method public D()I
    .registers 2

    iget v0, p0, Lcom/huawei/hms/ads/eb;->D:I

    return v0
.end method

.method public F()Ljava/nio/FloatBuffer;
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/eb;->F:Ljava/nio/FloatBuffer;

    return-object v0
.end method

.method public I()I
    .registers 2

    iget v0, p0, Lcom/huawei/hms/ads/eb;->I:I

    return v0
.end method

.method public L()I
    .registers 2

    iget v0, p0, Lcom/huawei/hms/ads/eb;->L:I

    return v0
.end method

.method public S()[F
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/eb;->S:[F

    return-object v0
.end method

.method public V()Ljava/nio/FloatBuffer;
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/eb;->V:Ljava/nio/FloatBuffer;

    return-object v0
.end method

.method public Z()I
    .registers 2

    iget v0, p0, Lcom/huawei/hms/ads/eb;->Z:I

    return v0
.end method
