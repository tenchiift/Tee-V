###### Class com.huawei.hms.ads.dz (com.huawei.hms.ads.dz)
.class public Lcom/huawei/hms/ads/dz;
.super Ljava/lang/Object;


# static fields
.field private static final Code:[F


# instance fields
.field private B:F

.field private C:F

.field private D:Z

.field private final F:[F

.field private I:I

.field private final L:[F

.field private S:F

.field private final V:Lcom/huawei/hms/ads/dy;

.field private Z:F


# direct methods
.method static constructor <clinit>()V
    .registers 2

    const/16 v0, 0x10

    new-array v0, v0, [F

    sput-object v0, Lcom/huawei/hms/ads/dz;->Code:[F

    const/4 v1, 0x0

    invoke-static {v0, v1}, Landroid/opengl/Matrix;->setIdentityM([FI)V

    return-void
.end method

.method public constructor <init>(Lcom/huawei/hms/ads/dy;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    iput v0, p0, Lcom/huawei/hms/ads/dz;->I:I

    const/16 v0, 0x10

    new-array v1, v0, [F

    iput-object v1, p0, Lcom/huawei/hms/ads/dz;->F:[F

    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/huawei/hms/ads/dz;->D:Z

    new-array v0, v0, [F

    iput-object v0, p0, Lcom/huawei/hms/ads/dz;->L:[F

    iput-object p1, p0, Lcom/huawei/hms/ads/dz;->V:Lcom/huawei/hms/ads/dy;

    return-void
.end method

.method private Code()V
    .registers 6

    iget-object v0, p0, Lcom/huawei/hms/ads/dz;->F:[F

    const/4 v1, 0x0

    invoke-static {v0, v1}, Landroid/opengl/Matrix;->setIdentityM([FI)V

    iget v2, p0, Lcom/huawei/hms/ads/dz;->C:F

    iget v3, p0, Lcom/huawei/hms/ads/dz;->S:F

    const/4 v4, 0x0

    invoke-static {v0, v1, v2, v3, v4}, Landroid/opengl/Matrix;->translateM([FIFFF)V

    iget v2, p0, Lcom/huawei/hms/ads/dz;->Z:F

    iget v3, p0, Lcom/huawei/hms/ads/dz;->B:F

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-static {v0, v1, v2, v3, v4}, Landroid/opengl/Matrix;->scaleM([FIFFF)V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/huawei/hms/ads/dz;->D:Z

    return-void
.end method

.method private V()[F
    .registers 2

    iget-boolean v0, p0, Lcom/huawei/hms/ads/dz;->D:Z

    if-nez v0, :cond_7

    invoke-direct {p0}, Lcom/huawei/hms/ads/dz;->Code()V

    :cond_7
    iget-object v0, p0, Lcom/huawei/hms/ads/dz;->F:[F

    return-object v0
.end method


# virtual methods
.method public Code(FF)V
    .registers 3

    iput p1, p0, Lcom/huawei/hms/ads/dz;->Z:F

    iput p2, p0, Lcom/huawei/hms/ads/dz;->B:F

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/huawei/hms/ads/dz;->D:Z

    return-void
.end method

.method public Code(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/hms/ads/dz;->I:I

    return-void
.end method

.method public Code(Lcom/huawei/hms/ads/ea;[F)V
    .registers 21

    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/huawei/hms/ads/dz;->L:[F

    invoke-direct {v0}, Lcom/huawei/hms/ads/dz;->V()[F

    move-result-object v5

    const/4 v6, 0x0

    const/4 v2, 0x0

    const/4 v4, 0x0

    move-object/from16 v3, p2

    invoke-static/range {v1 .. v6}, Landroid/opengl/Matrix;->multiplyMM([FI[FI[FI)V

    new-instance v7, Lcom/huawei/hms/ads/eb;

    iget-object v8, v0, Lcom/huawei/hms/ads/dz;->L:[F

    iget-object v1, v0, Lcom/huawei/hms/ads/dz;->V:Lcom/huawei/hms/ads/dy;

    invoke-virtual {v1}, Lcom/huawei/hms/ads/dy;->Code()Ljava/nio/FloatBuffer;

    move-result-object v9

    iget-object v1, v0, Lcom/huawei/hms/ads/dz;->V:Lcom/huawei/hms/ads/dy;

    invoke-virtual {v1}, Lcom/huawei/hms/ads/dy;->I()I

    move-result v11

    iget-object v1, v0, Lcom/huawei/hms/ads/dz;->V:Lcom/huawei/hms/ads/dy;

    invoke-virtual {v1}, Lcom/huawei/hms/ads/dy;->C()I

    move-result v12

    iget-object v1, v0, Lcom/huawei/hms/ads/dz;->V:Lcom/huawei/hms/ads/dy;

    invoke-virtual {v1}, Lcom/huawei/hms/ads/dy;->Z()I

    move-result v13

    sget-object v14, Lcom/huawei/hms/ads/dz;->Code:[F

    iget-object v1, v0, Lcom/huawei/hms/ads/dz;->V:Lcom/huawei/hms/ads/dy;

    invoke-virtual {v1}, Lcom/huawei/hms/ads/dy;->V()Ljava/nio/FloatBuffer;

    move-result-object v15

    iget v1, v0, Lcom/huawei/hms/ads/dz;->I:I

    iget-object v2, v0, Lcom/huawei/hms/ads/dz;->V:Lcom/huawei/hms/ads/dy;

    invoke-virtual {v2}, Lcom/huawei/hms/ads/dy;->B()I

    move-result v17

    const/4 v10, 0x0

    move/from16 v16, v1

    invoke-direct/range {v7 .. v17}, Lcom/huawei/hms/ads/eb;-><init>([FLjava/nio/FloatBuffer;IIII[FLjava/nio/FloatBuffer;II)V

    move-object/from16 v1, p1

    invoke-virtual {v1, v7}, Lcom/huawei/hms/ads/ea;->Code(Lcom/huawei/hms/ads/eb;)V

    return-void
.end method

.method public V(FF)V
    .registers 3

    iput p1, p0, Lcom/huawei/hms/ads/dz;->C:F

    iput p2, p0, Lcom/huawei/hms/ads/dz;->S:F

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/huawei/hms/ads/dz;->D:Z

    return-void
.end method
