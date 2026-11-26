###### Class b5.m (b5.m)
.class public final Lb5/m;
.super Ljava/lang/Object;


# instance fields
.field public a:[B

.field public b:I

.field public c:I


# direct methods
.method public constructor <init>(I)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-array p1, p1, [B

    iput-object p1, p0, Lb5/m;->a:[B

    array-length p1, p1

    iput p1, p0, Lb5/m;->c:I

    return-void
.end method

.method public constructor <init>([B)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lb5/m;->a:[B

    array-length p1, p1

    iput p1, p0, Lb5/m;->c:I

    return-void
.end method

.method public constructor <init>([BI)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lb5/m;->a:[B

    iput p2, p0, Lb5/m;->c:I

    return-void
.end method


# virtual methods
.method public final a()I
    .registers 3

    iget v0, p0, Lb5/m;->c:I

    iget v1, p0, Lb5/m;->b:I

    sub-int/2addr v0, v1

    return v0
.end method

.method public final b()I
    .registers 2

    iget-object v0, p0, Lb5/m;->a:[B

    if-nez v0, :cond_6

    const/4 v0, 0x0

    return v0

    :cond_6
    array-length v0, v0

    return v0
.end method

.method public final c(I[BI)V
    .registers 6

    iget-object v0, p0, Lb5/m;->a:[B

    iget v1, p0, Lb5/m;->b:I

    invoke-static {v0, v1, p2, p1, p3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget p1, p0, Lb5/m;->b:I

    add-int/2addr p1, p3

    iput p1, p0, Lb5/m;->b:I

    return-void
.end method

.method public final d(Lb5/l;I)V
    .registers 5

    iget-object v0, p1, Lb5/l;->b:[B

    const/4 v1, 0x0

    invoke-virtual {p0, v1, v0, p2}, Lb5/m;->c(I[BI)V

    invoke-virtual {p1, v1}, Lb5/l;->i(I)V

    return-void
.end method

.method public final e()I
    .registers 6

    iget-object v0, p0, Lb5/m;->a:[B

    iget v1, p0, Lb5/m;->b:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lb5/m;->b:I

    aget-byte v3, v0, v1

    and-int/lit16 v3, v3, 0xff

    shl-int/lit8 v3, v3, 0x18

    add-int/lit8 v4, v1, 0x2

    iput v4, p0, Lb5/m;->b:I

    aget-byte v2, v0, v2

    and-int/lit16 v2, v2, 0xff

    shl-int/lit8 v2, v2, 0x10

    or-int/2addr v2, v3

    add-int/lit8 v3, v1, 0x3

    iput v3, p0, Lb5/m;->b:I

    aget-byte v4, v0, v4

    and-int/lit16 v4, v4, 0xff

    shl-int/lit8 v4, v4, 0x8

    or-int/2addr v2, v4

    add-int/lit8 v1, v1, 0x4

    iput v1, p0, Lb5/m;->b:I

    aget-byte v0, v0, v3

    and-int/lit16 v0, v0, 0xff

    or-int/2addr v0, v2

    return v0
.end method

.method public final f()Ljava/lang/String;
    .registers 9

    invoke-virtual {p0}, Lb5/m;->a()I

    move-result v0

    if-nez v0, :cond_8

    const/4 v0, 0x0

    return-object v0

    :cond_8
    iget v0, p0, Lb5/m;->b:I

    :goto_a
    iget v1, p0, Lb5/m;->c:I

    const/16 v2, 0xd

    const/16 v3, 0xa

    if-ge v0, v1, :cond_1d

    iget-object v1, p0, Lb5/m;->a:[B

    aget-byte v1, v1, v0

    if-eq v1, v3, :cond_1d

    if-eq v1, v2, :cond_1d

    add-int/lit8 v0, v0, 0x1

    goto :goto_a

    :cond_1d
    iget v1, p0, Lb5/m;->b:I

    sub-int v4, v0, v1

    const/4 v5, 0x3

    if-lt v4, v5, :cond_3f

    iget-object v4, p0, Lb5/m;->a:[B

    aget-byte v6, v4, v1

    const/16 v7, -0x11

    if-ne v6, v7, :cond_3f

    add-int/lit8 v6, v1, 0x1

    aget-byte v6, v4, v6

    const/16 v7, -0x45

    if-ne v6, v7, :cond_3f

    add-int/lit8 v6, v1, 0x2

    aget-byte v4, v4, v6

    const/16 v6, -0x41

    if-ne v4, v6, :cond_3f

    add-int/2addr v1, v5

    iput v1, p0, Lb5/m;->b:I

    :cond_3f
    new-instance v1, Ljava/lang/String;

    iget-object v4, p0, Lb5/m;->a:[B

    iget v5, p0, Lb5/m;->b:I

    sub-int v6, v0, v5

    invoke-direct {v1, v4, v5, v6}, Ljava/lang/String;-><init>([BII)V

    iput v0, p0, Lb5/m;->b:I

    iget v4, p0, Lb5/m;->c:I

    if-ne v0, v4, :cond_51

    goto :goto_68

    :cond_51
    iget-object v5, p0, Lb5/m;->a:[B

    aget-byte v6, v5, v0

    if-ne v6, v2, :cond_5e

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lb5/m;->b:I

    if-ne v0, v4, :cond_5e

    goto :goto_68

    :cond_5e
    iget v0, p0, Lb5/m;->b:I

    aget-byte v2, v5, v0

    if-ne v2, v3, :cond_68

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lb5/m;->b:I

    :cond_68
    :goto_68
    return-object v1
.end method

.method public final g()I
    .registers 6

    iget-object v0, p0, Lb5/m;->a:[B

    iget v1, p0, Lb5/m;->b:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lb5/m;->b:I

    aget-byte v3, v0, v1

    and-int/lit16 v3, v3, 0xff

    add-int/lit8 v4, v1, 0x2

    iput v4, p0, Lb5/m;->b:I

    aget-byte v2, v0, v2

    and-int/lit16 v2, v2, 0xff

    shl-int/lit8 v2, v2, 0x8

    or-int/2addr v2, v3

    add-int/lit8 v3, v1, 0x3

    iput v3, p0, Lb5/m;->b:I

    aget-byte v4, v0, v4

    and-int/lit16 v4, v4, 0xff

    shl-int/lit8 v4, v4, 0x10

    or-int/2addr v2, v4

    add-int/lit8 v1, v1, 0x4

    iput v1, p0, Lb5/m;->b:I

    aget-byte v0, v0, v3

    and-int/lit16 v0, v0, 0xff

    shl-int/lit8 v0, v0, 0x18

    or-int/2addr v0, v2

    return v0
.end method

.method public final h()J
    .registers 11

    iget-object v0, p0, Lb5/m;->a:[B

    iget v1, p0, Lb5/m;->b:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lb5/m;->b:I

    aget-byte v3, v0, v1

    int-to-long v3, v3

    const-wide/16 v5, 0xff

    and-long/2addr v3, v5

    add-int/lit8 v7, v1, 0x2

    iput v7, p0, Lb5/m;->b:I

    aget-byte v2, v0, v2

    int-to-long v8, v2

    and-long/2addr v8, v5

    const/16 v2, 0x8

    shl-long/2addr v8, v2

    or-long/2addr v3, v8

    add-int/lit8 v2, v1, 0x3

    iput v2, p0, Lb5/m;->b:I

    aget-byte v7, v0, v7

    int-to-long v7, v7

    and-long/2addr v7, v5

    const/16 v9, 0x10

    shl-long/2addr v7, v9

    or-long/2addr v3, v7

    add-int/lit8 v1, v1, 0x4

    iput v1, p0, Lb5/m;->b:I

    aget-byte v0, v0, v2

    int-to-long v0, v0

    and-long/2addr v0, v5

    const/16 v2, 0x18

    shl-long/2addr v0, v2

    or-long/2addr v0, v3

    return-wide v0
.end method

.method public final i()I
    .registers 5

    iget-object v0, p0, Lb5/m;->a:[B

    iget v1, p0, Lb5/m;->b:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lb5/m;->b:I

    aget-byte v3, v0, v1

    and-int/lit16 v3, v3, 0xff

    add-int/lit8 v1, v1, 0x2

    iput v1, p0, Lb5/m;->b:I

    aget-byte v0, v0, v2

    and-int/lit16 v0, v0, 0xff

    shl-int/lit8 v0, v0, 0x8

    or-int/2addr v0, v3

    return v0
.end method

.method public final j()J
    .registers 11

    iget-object v0, p0, Lb5/m;->a:[B

    iget v1, p0, Lb5/m;->b:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lb5/m;->b:I

    aget-byte v3, v0, v1

    int-to-long v3, v3

    const-wide/16 v5, 0xff

    and-long/2addr v3, v5

    const/16 v7, 0x38

    shl-long/2addr v3, v7

    add-int/lit8 v7, v1, 0x2

    iput v7, p0, Lb5/m;->b:I

    aget-byte v2, v0, v2

    int-to-long v8, v2

    and-long/2addr v8, v5

    const/16 v2, 0x30

    shl-long/2addr v8, v2

    or-long/2addr v3, v8

    add-int/lit8 v2, v1, 0x3

    iput v2, p0, Lb5/m;->b:I

    aget-byte v7, v0, v7

    int-to-long v7, v7

    and-long/2addr v7, v5

    const/16 v9, 0x28

    shl-long/2addr v7, v9

    or-long/2addr v3, v7

    add-int/lit8 v7, v1, 0x4

    iput v7, p0, Lb5/m;->b:I

    aget-byte v2, v0, v2

    int-to-long v8, v2

    and-long/2addr v8, v5

    const/16 v2, 0x20

    shl-long/2addr v8, v2

    or-long/2addr v3, v8

    add-int/lit8 v2, v1, 0x5

    iput v2, p0, Lb5/m;->b:I

    aget-byte v7, v0, v7

    int-to-long v7, v7

    and-long/2addr v7, v5

    const/16 v9, 0x18

    shl-long/2addr v7, v9

    or-long/2addr v3, v7

    add-int/lit8 v7, v1, 0x6

    iput v7, p0, Lb5/m;->b:I

    aget-byte v2, v0, v2

    int-to-long v8, v2

    and-long/2addr v8, v5

    const/16 v2, 0x10

    shl-long/2addr v8, v2

    or-long/2addr v3, v8

    add-int/lit8 v2, v1, 0x7

    iput v2, p0, Lb5/m;->b:I

    aget-byte v7, v0, v7

    int-to-long v7, v7

    and-long/2addr v7, v5

    const/16 v9, 0x8

    shl-long/2addr v7, v9

    or-long/2addr v3, v7

    add-int/2addr v1, v9

    iput v1, p0, Lb5/m;->b:I

    aget-byte v0, v0, v2

    int-to-long v0, v0

    and-long/2addr v0, v5

    or-long/2addr v0, v3

    return-wide v0
.end method

.method public final k(I)Ljava/lang/String;
    .registers 3

    invoke-static {}, Ljava/nio/charset/Charset;->defaultCharset()Ljava/nio/charset/Charset;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lb5/m;->l(ILjava/nio/charset/Charset;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public final l(ILjava/nio/charset/Charset;)Ljava/lang/String;
    .registers 6

    new-instance v0, Ljava/lang/String;

    iget-object v1, p0, Lb5/m;->a:[B

    iget v2, p0, Lb5/m;->b:I

    invoke-direct {v0, v1, v2, p1, p2}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    iget p2, p0, Lb5/m;->b:I

    add-int/2addr p2, p1

    iput p2, p0, Lb5/m;->b:I

    return-object v0
.end method

.method public final m()I
    .registers 5

    invoke-virtual {p0}, Lb5/m;->n()I

    move-result v0

    invoke-virtual {p0}, Lb5/m;->n()I

    move-result v1

    invoke-virtual {p0}, Lb5/m;->n()I

    move-result v2

    invoke-virtual {p0}, Lb5/m;->n()I

    move-result v3

    shl-int/lit8 v0, v0, 0x15

    shl-int/lit8 v1, v1, 0xe

    or-int/2addr v0, v1

    shl-int/lit8 v1, v2, 0x7

    or-int/2addr v0, v1

    or-int/2addr v0, v3

    return v0
.end method

.method public final n()I
    .registers 4

    iget-object v0, p0, Lb5/m;->a:[B

    iget v1, p0, Lb5/m;->b:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lb5/m;->b:I

    aget-byte v0, v0, v1

    and-int/lit16 v0, v0, 0xff

    return v0
.end method

.method public final o()J
    .registers 11

    iget-object v0, p0, Lb5/m;->a:[B

    iget v1, p0, Lb5/m;->b:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lb5/m;->b:I

    aget-byte v3, v0, v1

    int-to-long v3, v3

    const-wide/16 v5, 0xff

    and-long/2addr v3, v5

    const/16 v7, 0x18

    shl-long/2addr v3, v7

    add-int/lit8 v7, v1, 0x2

    iput v7, p0, Lb5/m;->b:I

    aget-byte v2, v0, v2

    int-to-long v8, v2

    and-long/2addr v8, v5

    const/16 v2, 0x10

    shl-long/2addr v8, v2

    or-long/2addr v3, v8

    add-int/lit8 v2, v1, 0x3

    iput v2, p0, Lb5/m;->b:I

    aget-byte v7, v0, v7

    int-to-long v7, v7

    and-long/2addr v7, v5

    const/16 v9, 0x8

    shl-long/2addr v7, v9

    or-long/2addr v3, v7

    add-int/lit8 v1, v1, 0x4

    iput v1, p0, Lb5/m;->b:I

    aget-byte v0, v0, v2

    int-to-long v0, v0

    and-long/2addr v0, v5

    or-long/2addr v0, v3

    return-wide v0
.end method

.method public final p()I
    .registers 6

    iget-object v0, p0, Lb5/m;->a:[B

    iget v1, p0, Lb5/m;->b:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lb5/m;->b:I

    aget-byte v3, v0, v1

    and-int/lit16 v3, v3, 0xff

    shl-int/lit8 v3, v3, 0x10

    add-int/lit8 v4, v1, 0x2

    iput v4, p0, Lb5/m;->b:I

    aget-byte v2, v0, v2

    and-int/lit16 v2, v2, 0xff

    shl-int/lit8 v2, v2, 0x8

    or-int/2addr v2, v3

    add-int/lit8 v1, v1, 0x3

    iput v1, p0, Lb5/m;->b:I

    aget-byte v0, v0, v4

    and-int/lit16 v0, v0, 0xff

    or-int/2addr v0, v2

    return v0
.end method

.method public final q()I
    .registers 4

    invoke-virtual {p0}, Lb5/m;->e()I

    move-result v0

    if-ltz v0, :cond_7

    return v0

    :cond_7
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "Top bit not zero: "

    invoke-static {v0, v2}, Landroidx/appcompat/view/menu/r;->f(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public final r()J
    .registers 6

    invoke-virtual {p0}, Lb5/m;->j()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-ltz v4, :cond_b

    return-wide v0

    :cond_b
    new-instance v2, Ljava/lang/IllegalStateException;

    const-string v3, "Top bit not zero: "

    invoke-static {v0, v1, v3}, Landroidx/appcompat/view/menu/r;->g(JLjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v2, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v2
.end method

.method public final s()I
    .registers 5

    iget-object v0, p0, Lb5/m;->a:[B

    iget v1, p0, Lb5/m;->b:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lb5/m;->b:I

    aget-byte v3, v0, v1

    and-int/lit16 v3, v3, 0xff

    shl-int/lit8 v3, v3, 0x8

    add-int/lit8 v1, v1, 0x2

    iput v1, p0, Lb5/m;->b:I

    aget-byte v0, v0, v2

    and-int/lit16 v0, v0, 0xff

    or-int/2addr v0, v3

    return v0
.end method

.method public final t()V
    .registers 2

    const/4 v0, 0x0

    iput v0, p0, Lb5/m;->b:I

    iput v0, p0, Lb5/m;->c:I

    return-void
.end method

.method public final u(I[B)V
    .registers 3

    iput-object p2, p0, Lb5/m;->a:[B

    iput p1, p0, Lb5/m;->c:I

    const/4 p1, 0x0

    iput p1, p0, Lb5/m;->b:I

    return-void
.end method

.method public final v(I)V
    .registers 3

    if-ltz p1, :cond_9

    iget-object v0, p0, Lb5/m;->a:[B

    array-length v0, v0

    if-gt p1, v0, :cond_9

    const/4 v0, 0x1

    goto :goto_a

    :cond_9
    const/4 v0, 0x0

    :goto_a
    invoke-static {v0}, La1/h;->d(Z)V

    iput p1, p0, Lb5/m;->c:I

    return-void
.end method

.method public final w(I)V
    .registers 3

    if-ltz p1, :cond_8

    iget v0, p0, Lb5/m;->c:I

    if-gt p1, v0, :cond_8

    const/4 v0, 0x1

    goto :goto_9

    :cond_8
    const/4 v0, 0x0

    :goto_9
    invoke-static {v0}, La1/h;->d(Z)V

    iput p1, p0, Lb5/m;->b:I

    return-void
.end method

.method public final x(I)V
    .registers 3

    iget v0, p0, Lb5/m;->b:I

    add-int/2addr v0, p1

    invoke-virtual {p0, v0}, Lb5/m;->w(I)V

    return-void
.end method
