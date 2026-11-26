###### Class f7.f (f7.f)
.class public final Lf7/f;
.super Ljava/lang/Object;


# static fields
.field public static final i:[Ljava/lang/String;

.field public static final j:[Ljava/lang/String;

.field public static final k:[F

.field public static final l:[F

.field public static final m:[F


# instance fields
.field public a:I

.field public b:Lf7/f$a;

.field public c:I

.field public d:I

.field public e:I

.field public f:I

.field public g:I

.field public h:I


# direct methods
.method static constructor <clinit>()V
    .registers 9

    const-string v7, "  vTexCoords = (uTexMatrix * vec3(aTexCoords, 1)).xy;"

    const-string v8, "}"

    const-string v0, "uniform mat4 uMvpMatrix;"

    const-string v1, "uniform mat3 uTexMatrix;"

    const-string v2, "attribute vec4 aPosition;"

    const-string v3, "attribute vec2 aTexCoords;"

    const-string v4, "varying vec2 vTexCoords;"

    const-string v5, "void main() {"

    const-string v6, "  gl_Position = uMvpMatrix * aPosition;"

    filled-new-array/range {v0 .. v8}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lf7/f;->i:[Ljava/lang/String;

    const-string v6, "  gl_FragColor = texture2D(uTexture, vTexCoords);"

    const-string v7, "}"

    const-string v1, "#extension GL_OES_EGL_image_external : require"

    const-string v2, "precision mediump float;"

    const-string v3, "uniform samplerExternalOES uTexture;"

    const-string v4, "varying vec2 vTexCoords;"

    const-string v5, "void main() {"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lf7/f;->j:[Ljava/lang/String;

    const/16 v0, 0x9

    new-array v1, v0, [F

    fill-array-data v1, :array_44

    sput-object v1, Lf7/f;->k:[F

    new-array v1, v0, [F

    fill-array-data v1, :array_5a

    sput-object v1, Lf7/f;->l:[F

    new-array v0, v0, [F

    fill-array-data v0, :array_70

    sput-object v0, Lf7/f;->m:[F

    return-void

    :array_44
    .array-data 4
        0x3f800000    # 1.0f
        0x0
        0x0
        0x0
        -0x40800000    # -1.0f
        0x0
        0x0
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
    .end array-data

    :array_5a
    .array-data 4
        0x3f800000    # 1.0f
        0x0
        0x0
        0x0
        -0x41000000    # -0.5f
        0x0
        0x0
        0x3f000000    # 0.5f
        0x3f800000    # 1.0f
    .end array-data

    :array_70
    .array-data 4
        0x3f000000    # 0.5f
        0x0
        0x0
        0x0
        -0x40800000    # -1.0f
        0x0
        0x0
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method public static a(Lf7/d;)Z
    .registers 5

    iget-object v0, p0, Lf7/d;->a:Lf7/d$a;

    iget-object p0, p0, Lf7/d;->b:Lf7/d$a;

    iget-object v0, v0, Lf7/d$a;->a:[Lf7/d$b;

    array-length v1, v0

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-ne v1, v3, :cond_1d

    aget-object v0, v0, v2

    iget v0, v0, Lf7/d$b;->a:I

    if-nez v0, :cond_1d

    iget-object p0, p0, Lf7/d$a;->a:[Lf7/d$b;

    array-length v0, p0

    if-ne v0, v3, :cond_1d

    aget-object p0, p0, v2

    iget p0, p0, Lf7/d$b;->a:I

    if-nez p0, :cond_1d

    return v3

    :cond_1d
    return v2
.end method

###### Class f7.f.a (f7.f$a)
.class public final Lf7/f$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# instance fields
.field public final a:I

.field public final b:Ljava/nio/FloatBuffer;

.field public final c:Ljava/nio/FloatBuffer;

.field public final d:I


# direct methods
.method public constructor <init>(Lf7/d$b;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iget-object v0, p1, Lf7/d$b;->c:[F

    array-length v1, v0

    div-int/lit8 v1, v1, 0x3

    iput v1, p0, Lf7/f$a;->a:I

    invoke-static {v0}, Ld7/j;->e([F)Ljava/nio/FloatBuffer;

    move-result-object v0

    iput-object v0, p0, Lf7/f$a;->b:Ljava/nio/FloatBuffer;

    iget-object v0, p1, Lf7/d$b;->d:[F

    invoke-static {v0}, Ld7/j;->e([F)Ljava/nio/FloatBuffer;

    move-result-object v0

    iput-object v0, p0, Lf7/f$a;->c:Ljava/nio/FloatBuffer;

    iget p1, p1, Lf7/d$b;->b:I

    const/4 v0, 0x1

    if-eq p1, v0, :cond_28

    const/4 v0, 0x2

    if-eq p1, v0, :cond_24

    const/4 p1, 0x4

    iput p1, p0, Lf7/f$a;->d:I

    return-void

    :cond_24
    const/4 p1, 0x6

    iput p1, p0, Lf7/f$a;->d:I

    return-void

    :cond_28
    const/4 p1, 0x5

    iput p1, p0, Lf7/f$a;->d:I

    return-void
.end method
