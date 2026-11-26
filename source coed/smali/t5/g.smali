###### Class t5.g (t5.g)
.class public final Lt5/g;
.super Lt5/h;


# static fields
.field public static final o:[B


# instance fields
.field public n:Z


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/16 v0, 0x8

    new-array v0, v0, [B

    fill-array-data v0, :array_a

    sput-object v0, Lt5/g;->o:[B

    return-void

    :array_a
    .array-data 1
        0x4ft
        0x70t
        0x75t
        0x73t
        0x48t
        0x65t
        0x61t
        0x64t
    .end array-data
.end method


# virtual methods
.method public final b(Ld7/x;)J
    .registers 8

    iget-object p1, p1, Ld7/x;->a:[B

    const/4 v0, 0x0

    aget-byte v0, p1, v0

    and-int/lit16 v1, v0, 0xff

    const/4 v2, 0x3

    and-int/2addr v0, v2

    const/4 v3, 0x1

    if-eqz v0, :cond_16

    const/4 v4, 0x2

    if-eq v0, v3, :cond_17

    if-eq v0, v4, :cond_17

    aget-byte p1, p1, v3

    and-int/lit8 v4, p1, 0x3f

    goto :goto_17

    :cond_16
    const/4 v4, 0x1

    :cond_17
    :goto_17
    shr-int/lit8 p1, v1, 0x3

    and-int/lit8 v0, p1, 0x3

    const/16 v1, 0x10

    if-lt p1, v1, :cond_23

    const/16 p1, 0x9c4

    shl-int/2addr p1, v0

    goto :goto_35

    :cond_23
    const/16 v1, 0xc

    const/16 v5, 0x2710

    if-lt p1, v1, :cond_2d

    and-int/2addr p1, v3

    shl-int p1, v5, p1

    goto :goto_35

    :cond_2d
    if-ne v0, v2, :cond_33

    const p1, 0xea60

    goto :goto_35

    :cond_33
    shl-int p1, v5, v0

    :goto_35
    int-to-long v0, v4

    int-to-long v2, p1

    mul-long v0, v0, v2

    iget p1, p0, Lt5/h;->i:I

    int-to-long v2, p1

    mul-long v2, v2, v0

    const-wide/32 v0, 0xf4240

    div-long/2addr v2, v0

    return-wide v2
.end method

.method public final c(Ld7/x;JLt5/h$a;)Z
    .registers 7
    .annotation runtime Lorg/checkerframework/checker/nullness/qual/EnsuresNonNullIf;
        expression = {
            "#3.format"
        }
        result = false
    .end annotation

    iget-boolean p2, p0, Lt5/g;->n:Z

    const/4 p3, 0x1

    if-nez p2, :cond_33

    iget-object p2, p1, Ld7/x;->a:[B

    iget p1, p1, Ld7/x;->c:I

    invoke-static {p2, p1}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object p1

    const/16 p2, 0x9

    aget-byte p2, p1, p2

    and-int/lit16 p2, p2, 0xff

    invoke-static {p1}, Lzc/g0;->a([B)Ljava/util/ArrayList;

    move-result-object p1

    new-instance v0, Lcom/google/android/exoplayer2/Format$b;

    invoke-direct {v0}, Lcom/google/android/exoplayer2/Format$b;-><init>()V

    const-string v1, "audio/opus"

    iput-object v1, v0, Lcom/google/android/exoplayer2/Format$b;->k:Ljava/lang/String;

    iput p2, v0, Lcom/google/android/exoplayer2/Format$b;->x:I

    const p2, 0xbb80

    iput p2, v0, Lcom/google/android/exoplayer2/Format$b;->y:I

    iput-object p1, v0, Lcom/google/android/exoplayer2/Format$b;->m:Ljava/util/List;

    new-instance p1, Lcom/google/android/exoplayer2/Format;

    invoke-direct {p1, v0}, Lcom/google/android/exoplayer2/Format;-><init>(Lcom/google/android/exoplayer2/Format$b;)V

    iput-object p1, p4, Lt5/h$a;->a:Lcom/google/android/exoplayer2/Format;

    iput-boolean p3, p0, Lt5/g;->n:Z

    return p3

    :cond_33
    iget-object p2, p4, Lt5/h$a;->a:Lcom/google/android/exoplayer2/Format;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p1}, Ld7/x;->d()I

    move-result p2

    const p4, 0x4f707573

    const/4 v0, 0x0

    if-ne p2, p4, :cond_43

    goto :goto_44

    :cond_43
    const/4 p3, 0x0

    :goto_44
    invoke-virtual {p1, v0}, Ld7/x;->A(I)V

    return p3
.end method

.method public final d(Z)V
    .registers 2

    invoke-super {p0, p1}, Lt5/h;->d(Z)V

    if-eqz p1, :cond_8

    const/4 p1, 0x0

    iput-boolean p1, p0, Lt5/g;->n:Z

    :cond_8
    return-void
.end method
