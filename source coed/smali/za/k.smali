###### Class za.k (za.k)
.class public final Lza/k;
.super Ljava/lang/Object;


# instance fields
.field public a:Z

.field public b:I

.field public c:I

.field public d:Z

.field public e:I

.field public f:I

.field public g:Landroid/graphics/LinearGradient;

.field public h:Landroid/graphics/LinearGradient;

.field public final i:Landroid/graphics/Rect;

.field public final j:Landroid/graphics/Paint;


# direct methods
.method public constructor <init>()V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Lza/k;->i:Landroid/graphics/Rect;

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lza/k;->j:Landroid/graphics/Paint;

    new-instance v1, Landroid/graphics/PorterDuffXfermode;

    sget-object v2, Landroid/graphics/PorterDuff$Mode;->DST_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v1, v2}, Landroid/graphics/PorterDuffXfermode;-><init>(Landroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setDither(Z)V

    return-void
.end method


# virtual methods
.method public final a(II)Landroid/graphics/LinearGradient;
    .registers 11

    int-to-float p1, p1

    int-to-float p2, p2

    sub-float/2addr p1, p2

    iget p2, p0, Lza/k;->f:I

    int-to-float p2, p2

    sub-float v3, p1, p2

    new-instance v0, Landroid/graphics/LinearGradient;

    iget p1, p0, Lza/k;->e:I

    int-to-float p1, p1

    sub-float v1, v3, p1

    const/4 v6, 0x0

    sget-object v7, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v2, 0x0

    const/4 v4, 0x0

    const/high16 v5, -0x1000000

    invoke-direct/range {v0 .. v7}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    return-object v0
.end method

.method public final b(II)Landroid/graphics/LinearGradient;
    .registers 11

    int-to-float p1, p1

    int-to-float p2, p2

    sub-float/2addr p1, p2

    iget p2, p0, Lza/k;->f:I

    int-to-float p2, p2

    sub-float v4, p1, p2

    new-instance v0, Landroid/graphics/LinearGradient;

    iget p1, p0, Lza/k;->e:I

    int-to-float p1, p1

    sub-float v2, v4, p1

    const/4 v6, 0x0

    sget-object v7, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v1, 0x0

    const/4 v3, 0x0

    const/high16 v5, -0x1000000

    invoke-direct/range {v0 .. v7}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    return-object v0
.end method
