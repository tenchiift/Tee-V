###### Class m4.g (m4.g)
.class public final Lm4/g;
.super Ljava/lang/Object;


# instance fields
.field public final a:[B

.field public final b:I

.field public c:I

.field public d:I


# direct methods
.method public constructor <init>([B)V
    .registers 3

    array-length v0, p1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lm4/g;->a:[B

    mul-int/lit8 v0, v0, 0x8

    iput v0, p0, Lm4/g;->b:I

    return-void
.end method


# virtual methods
.method public final a()Z
    .registers 3

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lm4/g;->b(I)I

    move-result v1

    if-ne v1, v0, :cond_8

    return v0

    :cond_8
    const/4 v0, 0x0

    return v0
.end method

.method public final b(I)I
    .registers 14

    iget v0, p0, Lm4/g;->c:I

    const/16 v1, 0x8

    mul-int/lit8 v0, v0, 0x8

    iget v2, p0, Lm4/g;->d:I

    add-int/2addr v0, v2

    add-int/2addr v0, p1

    iget v2, p0, Lm4/g;->b:I

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-gt v0, v2, :cond_12

    const/4 v0, 0x1

    goto :goto_13

    :cond_12
    const/4 v0, 0x0

    :goto_13
    invoke-static {v0}, La1/h;->f(Z)V

    if-nez p1, :cond_19

    return v4

    :cond_19
    iget v0, p0, Lm4/g;->d:I

    const/16 v2, 0xff

    iget-object v5, p0, Lm4/g;->a:[B

    if-eqz v0, :cond_3e

    rsub-int/lit8 v0, v0, 0x8

    invoke-static {p1, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    rsub-int/lit8 v6, v0, 0x8

    ushr-int v6, v2, v6

    iget v7, p0, Lm4/g;->c:I

    aget-byte v8, v5, v7

    iget v9, p0, Lm4/g;->d:I

    ushr-int/2addr v8, v9

    and-int/2addr v6, v8

    add-int/2addr v9, v0

    iput v9, p0, Lm4/g;->d:I

    if-ne v9, v1, :cond_40

    add-int/2addr v7, v3

    iput v7, p0, Lm4/g;->c:I

    iput v4, p0, Lm4/g;->d:I

    goto :goto_40

    :cond_3e
    const/4 v0, 0x0

    const/4 v6, 0x0

    :cond_40
    :goto_40
    sub-int v3, p1, v0

    const/4 v7, 0x7

    if-le v3, v7, :cond_5d

    div-int/2addr v3, v1

    :goto_46
    if-ge v4, v3, :cond_5d

    int-to-long v6, v6

    iget v1, p0, Lm4/g;->c:I

    add-int/lit8 v8, v1, 0x1

    iput v8, p0, Lm4/g;->c:I

    aget-byte v1, v5, v1

    int-to-long v8, v1

    const-wide/16 v10, 0xff

    and-long/2addr v8, v10

    shl-long/2addr v8, v0

    or-long/2addr v6, v8

    long-to-int v6, v6

    add-int/lit8 v0, v0, 0x8

    add-int/lit8 v4, v4, 0x1

    goto :goto_46

    :cond_5d
    if-le p1, v0, :cond_72

    sub-int/2addr p1, v0

    rsub-int/lit8 v1, p1, 0x8

    ushr-int v1, v2, v1

    iget v2, p0, Lm4/g;->c:I

    aget-byte v2, v5, v2

    and-int/2addr v1, v2

    shl-int v0, v1, v0

    or-int/2addr v0, v6

    iget v1, p0, Lm4/g;->d:I

    add-int/2addr v1, p1

    iput v1, p0, Lm4/g;->d:I

    return v0

    :cond_72
    return v6
.end method

.method public final c(I)V
    .registers 5

    iget v0, p0, Lm4/g;->c:I

    mul-int/lit8 v0, v0, 0x8

    iget v1, p0, Lm4/g;->d:I

    add-int/2addr v0, v1

    add-int/2addr v0, p1

    iget v1, p0, Lm4/g;->b:I

    const/4 v2, 0x1

    if-gt v0, v1, :cond_f

    const/4 v0, 0x1

    goto :goto_10

    :cond_f
    const/4 v0, 0x0

    :goto_10
    invoke-static {v0}, La1/h;->f(Z)V

    iget v0, p0, Lm4/g;->c:I

    div-int/lit8 v1, p1, 0x8

    add-int/2addr v1, v0

    iput v1, p0, Lm4/g;->c:I

    iget v0, p0, Lm4/g;->d:I

    rem-int/lit8 p1, p1, 0x8

    add-int/2addr p1, v0

    iput p1, p0, Lm4/g;->d:I

    const/4 v0, 0x7

    if-le p1, v0, :cond_2b

    add-int/2addr v1, v2

    iput v1, p0, Lm4/g;->c:I

    add-int/lit8 p1, p1, -0x8

    iput p1, p0, Lm4/g;->d:I

    :cond_2b
    return-void
.end method
