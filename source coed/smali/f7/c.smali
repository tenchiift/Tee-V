###### Class f7.c (f7.c)
.class public final Lf7/c;
.super Ljava/lang/Object;


# instance fields
.field public final a:[F

.field public final b:[F

.field public final c:Ld7/f0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ld7/f0<",
            "[F>;"
        }
    .end annotation
.end field

.field public d:Z


# direct methods
.method public constructor <init>()V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x10

    new-array v1, v0, [F

    iput-object v1, p0, Lf7/c;->a:[F

    new-array v0, v0, [F

    iput-object v0, p0, Lf7/c;->b:[F

    new-instance v0, Ld7/f0;

    invoke-direct {v0}, Ld7/f0;-><init>()V

    iput-object v0, p0, Lf7/c;->c:Ld7/f0;

    return-void
.end method

.method public static a([F[F)V
    .registers 8

    const/4 v0, 0x0

    invoke-static {p0, v0}, Landroid/opengl/Matrix;->setIdentityM([FI)V

    const/16 v1, 0xa

    aget v2, p1, v1

    mul-float v2, v2, v2

    const/16 v3, 0x8

    aget v4, p1, v3

    mul-float v4, v4, v4

    add-float/2addr v4, v2

    float-to-double v4, v4

    invoke-static {v4, v5}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v4

    double-to-float v2, v4

    aget v4, p1, v1

    div-float/2addr v4, v2

    aput v4, p0, v0

    aget p1, p1, v3

    div-float v0, p1, v2

    const/4 v5, 0x2

    aput v0, p0, v5

    neg-float p1, p1

    div-float/2addr p1, v2

    aput p1, p0, v3

    aput v4, p0, v1

    return-void
.end method
