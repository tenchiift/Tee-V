###### Class xe.a (xe.a)
.class public final Lxe/a;
.super Lk7/c;


# instance fields
.field public a:I

.field public b:I

.field public final c:[B

.field public d:I


# direct methods
.method public constructor <init>(Lqe/a;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Lxe/a;->a:I

    iput v0, p0, Lxe/a;->b:I

    const v0, 0xfffb

    invoke-virtual {p1, v0}, Lqe/a;->a(I)[B

    move-result-object p1

    iput-object p1, p0, Lxe/a;->c:[B

    array-length p1, p1

    iput p1, p0, Lxe/a;->d:I

    return-void
.end method


# virtual methods
.method public final s([SI)I
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Lxe/a;->u()V

    aget-short v0, p1, p2

    iget v1, p0, Lxe/a;->a:I

    ushr-int/lit8 v1, v1, 0xb

    mul-int v1, v1, v0

    iget v2, p0, Lxe/a;->b:I

    const/high16 v3, -0x80000000

    xor-int/2addr v2, v3

    xor-int/2addr v3, v1

    invoke-static {v2, v3}, Ljava/lang/Integer;->compare(II)I

    move-result v2

    if-gez v2, :cond_23

    iput v1, p0, Lxe/a;->a:I

    rsub-int v1, v0, 0x800

    ushr-int/lit8 v1, v1, 0x5

    add-int/2addr v0, v1

    int-to-short v0, v0

    aput-short v0, p1, p2

    const/4 p1, 0x0

    return p1

    :cond_23
    iget v2, p0, Lxe/a;->a:I

    sub-int/2addr v2, v1

    iput v2, p0, Lxe/a;->a:I

    iget v2, p0, Lxe/a;->b:I

    sub-int/2addr v2, v1

    iput v2, p0, Lxe/a;->b:I

    ushr-int/lit8 v1, v0, 0x5

    sub-int/2addr v0, v1

    int-to-short v0, v0

    aput-short v0, p1, p2

    const/4 p1, 0x1

    return p1
.end method

.method public final t([S)I
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x1

    :cond_1
    shl-int/lit8 v1, v0, 0x1

    invoke-virtual {p0, p1, v0}, Lxe/a;->s([SI)I

    move-result v0

    or-int/2addr v0, v1

    array-length v1, p1

    if-lt v0, v1, :cond_1

    array-length p1, p1

    sub-int/2addr v0, p1

    return v0
.end method

.method public final u()V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget v0, p0, Lxe/a;->a:I

    const/high16 v1, -0x1000000

    and-int/2addr v1, v0

    if-nez v1, :cond_25

    :try_start_7
    iget v1, p0, Lxe/a;->b:I

    shl-int/lit8 v1, v1, 0x8

    iget-object v2, p0, Lxe/a;->c:[B

    iget v3, p0, Lxe/a;->d:I

    add-int/lit8 v4, v3, 0x1

    iput v4, p0, Lxe/a;->d:I

    aget-byte v2, v2, v3

    and-int/lit16 v2, v2, 0xff

    or-int/2addr v1, v2

    iput v1, p0, Lxe/a;->b:I

    shl-int/lit8 v0, v0, 0x8

    iput v0, p0, Lxe/a;->a:I
    :try_end_1e
    .catch Ljava/lang/ArrayIndexOutOfBoundsException; {:try_start_7 .. :try_end_1e} :catch_1f

    return-void

    :catch_1f
    new-instance v0, Lqe/f;

    invoke-direct {v0}, Lqe/f;-><init>()V

    throw v0

    :cond_25
    return-void
.end method
