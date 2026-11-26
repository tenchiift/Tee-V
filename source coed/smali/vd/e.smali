###### Class vd.e (vd.e)
.class public final Lvd/e;
.super Ljava/lang/Object;

# interfaces
.implements Lvd/g;
.implements Lvd/f;
.implements Ljava/lang/Cloneable;
.implements Ljava/nio/channels/ByteChannel;


# instance fields
.field public a:Lvd/d0;

.field public b:J


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final A(Ljava/lang/String;IILjava/nio/charset/Charset;)V
    .registers 6

    if-ltz p2, :cond_53

    if-lt p3, p2, :cond_41

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-gt p3, v0, :cond_24

    sget-object v0, Lxc/a;->b:Ljava/nio/charset/Charset;

    invoke-static {p4, v0}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_16

    invoke-virtual {p0, p2, p3, p1}, Lvd/e;->D(IILjava/lang/String;)V

    return-void

    :cond_16
    invoke-virtual {p1, p2, p3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1, p4}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    const/4 p2, 0x0

    array-length p3, p1

    invoke-virtual {p0, p1, p2, p3}, Lvd/e;->write([BII)V

    return-void

    :cond_24
    const-string p2, "endIndex > string.length: "

    const-string p4, " > "

    invoke-static {p3, p2, p4}, Landroidx/appcompat/widget/p;->b(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/IllegalArgumentException;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p2

    :cond_41
    const-string p1, "endIndex < beginIndex: "

    const-string p4, " < "

    invoke-static {p3, p1, p2, p4}, Landroidx/appcompat/widget/p;->a(ILjava/lang/String;ILjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/IllegalArgumentException;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p2

    :cond_53
    const-string p1, "beginIndex < 0: "

    invoke-static {p2, p1}, Landroidx/appcompat/view/menu/r;->f(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/IllegalArgumentException;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p2
.end method

.method public final C(Lvd/b0;)J
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-wide v0, p0, Lvd/e;->b:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-lez v4, :cond_b

    invoke-virtual {p1, p0, v0, v1}, Lvd/b0;->write(Lvd/e;J)V

    :cond_b
    return-wide v0
.end method

.method public final D(IILjava/lang/String;)V
    .registers 13

    if-ltz p1, :cond_13b

    if-lt p2, p1, :cond_129

    invoke-virtual {p3}, Ljava/lang/String;->length()I

    move-result v0

    if-gt p2, v0, :cond_10c

    :goto_a
    if-ge p1, p2, :cond_10b

    invoke-virtual {p3, p1}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v1, 0x80

    if-ge v0, v1, :cond_48

    const/4 v2, 0x1

    invoke-virtual {p0, v2}, Lvd/e;->p(I)Lvd/d0;

    move-result-object v2

    iget-object v3, v2, Lvd/d0;->a:[B

    iget v4, v2, Lvd/d0;->c:I

    sub-int/2addr v4, p1

    rsub-int v5, v4, 0x2000

    invoke-static {p2, v5}, Ljava/lang/Math;->min(II)I

    move-result v5

    add-int/lit8 v6, p1, 0x1

    add-int/2addr p1, v4

    int-to-byte v0, v0

    aput-byte v0, v3, p1

    :goto_2a
    move p1, v6

    if-ge p1, v5, :cond_3a

    invoke-virtual {p3, p1}, Ljava/lang/String;->charAt(I)C

    move-result v0

    if-ge v0, v1, :cond_3a

    add-int/lit8 v6, p1, 0x1

    add-int/2addr p1, v4

    int-to-byte v0, v0

    aput-byte v0, v3, p1

    goto :goto_2a

    :cond_3a
    add-int/2addr v4, p1

    iget v0, v2, Lvd/d0;->c:I

    sub-int/2addr v4, v0

    add-int/2addr v0, v4

    iput v0, v2, Lvd/d0;->c:I

    iget-wide v0, p0, Lvd/e;->b:J

    int-to-long v2, v4

    add-long/2addr v0, v2

    iput-wide v0, p0, Lvd/e;->b:J

    goto :goto_a

    :cond_48
    const/16 v2, 0x800

    if-ge v0, v2, :cond_71

    const/4 v2, 0x2

    invoke-virtual {p0, v2}, Lvd/e;->p(I)Lvd/d0;

    move-result-object v3

    iget-object v4, v3, Lvd/d0;->a:[B

    iget v5, v3, Lvd/d0;->c:I

    shr-int/lit8 v6, v0, 0x6

    or-int/lit16 v6, v6, 0xc0

    int-to-byte v6, v6

    aput-byte v6, v4, v5

    add-int/lit8 v6, v5, 0x1

    and-int/lit8 v0, v0, 0x3f

    or-int/2addr v0, v1

    int-to-byte v0, v0

    aput-byte v0, v4, v6

    add-int/2addr v5, v2

    iput v5, v3, Lvd/d0;->c:I

    iget-wide v0, p0, Lvd/e;->b:J

    const-wide/16 v2, 0x2

    add-long/2addr v0, v2

    iput-wide v0, p0, Lvd/e;->b:J

    :goto_6e
    add-int/lit8 p1, p1, 0x1

    goto :goto_a

    :cond_71
    const v2, 0xd800

    const/16 v3, 0x3f

    if-lt v0, v2, :cond_de

    const v2, 0xdfff

    if-le v0, v2, :cond_7e

    goto :goto_de

    :cond_7e
    add-int/lit8 v2, p1, 0x1

    if-ge v2, p2, :cond_87

    invoke-virtual {p3, v2}, Ljava/lang/String;->charAt(I)C

    move-result v4

    goto :goto_88

    :cond_87
    const/4 v4, 0x0

    :goto_88
    const v5, 0xdbff

    if-gt v0, v5, :cond_d8

    const v5, 0xdc00

    if-gt v5, v4, :cond_d8

    const v5, 0xe000

    if-ge v4, v5, :cond_d8

    and-int/lit16 v0, v0, 0x3ff

    shl-int/lit8 v0, v0, 0xa

    and-int/lit16 v2, v4, 0x3ff

    or-int/2addr v0, v2

    const/high16 v2, 0x10000

    add-int/2addr v0, v2

    const/4 v2, 0x4

    invoke-virtual {p0, v2}, Lvd/e;->p(I)Lvd/d0;

    move-result-object v4

    iget-object v5, v4, Lvd/d0;->a:[B

    iget v6, v4, Lvd/d0;->c:I

    shr-int/lit8 v7, v0, 0x12

    or-int/lit16 v7, v7, 0xf0

    int-to-byte v7, v7

    aput-byte v7, v5, v6

    add-int/lit8 v7, v6, 0x1

    shr-int/lit8 v8, v0, 0xc

    and-int/2addr v8, v3

    or-int/2addr v8, v1

    int-to-byte v8, v8

    aput-byte v8, v5, v7

    add-int/lit8 v7, v6, 0x2

    shr-int/lit8 v8, v0, 0x6

    and-int/2addr v8, v3

    or-int/2addr v8, v1

    int-to-byte v8, v8

    aput-byte v8, v5, v7

    add-int/lit8 v7, v6, 0x3

    and-int/2addr v0, v3

    or-int/2addr v0, v1

    int-to-byte v0, v0

    aput-byte v0, v5, v7

    add-int/2addr v6, v2

    iput v6, v4, Lvd/d0;->c:I

    iget-wide v0, p0, Lvd/e;->b:J

    const-wide/16 v2, 0x4

    add-long/2addr v0, v2

    iput-wide v0, p0, Lvd/e;->b:J

    add-int/lit8 p1, p1, 0x2

    goto/16 :goto_a

    :cond_d8
    invoke-virtual {p0, v3}, Lvd/e;->r(I)V

    move p1, v2

    goto/16 :goto_a

    :cond_de
    :goto_de
    const/4 v2, 0x3

    invoke-virtual {p0, v2}, Lvd/e;->p(I)Lvd/d0;

    move-result-object v4

    iget-object v5, v4, Lvd/d0;->a:[B

    iget v6, v4, Lvd/d0;->c:I

    shr-int/lit8 v7, v0, 0xc

    or-int/lit16 v7, v7, 0xe0

    int-to-byte v7, v7

    aput-byte v7, v5, v6

    add-int/lit8 v7, v6, 0x1

    shr-int/lit8 v8, v0, 0x6

    and-int/2addr v3, v8

    or-int/2addr v3, v1

    int-to-byte v3, v3

    aput-byte v3, v5, v7

    add-int/lit8 v3, v6, 0x2

    and-int/lit8 v0, v0, 0x3f

    or-int/2addr v0, v1

    int-to-byte v0, v0

    aput-byte v0, v5, v3

    add-int/2addr v6, v2

    iput v6, v4, Lvd/d0;->c:I

    iget-wide v0, p0, Lvd/e;->b:J

    const-wide/16 v2, 0x3

    add-long/2addr v0, v2

    iput-wide v0, p0, Lvd/e;->b:J

    goto/16 :goto_6e

    :cond_10b
    return-void

    :cond_10c
    const-string p1, "endIndex > string.length: "

    const-string v0, " > "

    invoke-static {p2, p1, v0}, Landroidx/appcompat/widget/p;->b(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p3}, Ljava/lang/String;->length()I

    move-result p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/IllegalArgumentException;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p2

    :cond_129
    const-string p3, "endIndex < beginIndex: "

    const-string v0, " < "

    invoke-static {p2, p3, p1, v0}, Landroidx/appcompat/widget/p;->a(ILjava/lang/String;ILjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/IllegalArgumentException;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p2

    :cond_13b
    const-string p2, "beginIndex < 0: "

    invoke-static {p1, p2}, Landroidx/appcompat/view/menu/r;->f(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/IllegalArgumentException;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p2
.end method

.method public final F(Ljava/lang/String;)V
    .registers 4

    const/4 v0, 0x0

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    invoke-virtual {p0, v0, v1, p1}, Lvd/e;->D(IILjava/lang/String;)V

    return-void
.end method

.method public final G(I)V
    .registers 10

    const/16 v0, 0x80

    if-ge p1, v0, :cond_8

    invoke-virtual {p0, p1}, Lvd/e;->r(I)V

    return-void

    :cond_8
    const/16 v1, 0x800

    const/16 v2, 0x3f

    if-ge p1, v1, :cond_30

    const/4 v1, 0x2

    invoke-virtual {p0, v1}, Lvd/e;->p(I)Lvd/d0;

    move-result-object v3

    iget-object v4, v3, Lvd/d0;->a:[B

    iget v5, v3, Lvd/d0;->c:I

    shr-int/lit8 v6, p1, 0x6

    or-int/lit16 v6, v6, 0xc0

    int-to-byte v6, v6

    aput-byte v6, v4, v5

    add-int/lit8 v6, v5, 0x1

    and-int/2addr p1, v2

    or-int/2addr p1, v0

    int-to-byte p1, p1

    aput-byte p1, v4, v6

    add-int/2addr v5, v1

    iput v5, v3, Lvd/d0;->c:I

    iget-wide v0, p0, Lvd/e;->b:J

    const-wide/16 v2, 0x2

    add-long/2addr v0, v2

    iput-wide v0, p0, Lvd/e;->b:J

    return-void

    :cond_30
    const v1, 0xd800

    if-gt v1, p1, :cond_3e

    const v1, 0xe000

    if-ge p1, v1, :cond_3e

    invoke-virtual {p0, v2}, Lvd/e;->r(I)V

    return-void

    :cond_3e
    const/high16 v1, 0x10000

    if-ge p1, v1, :cond_6d

    const/4 v1, 0x3

    invoke-virtual {p0, v1}, Lvd/e;->p(I)Lvd/d0;

    move-result-object v3

    iget-object v4, v3, Lvd/d0;->a:[B

    iget v5, v3, Lvd/d0;->c:I

    shr-int/lit8 v6, p1, 0xc

    or-int/lit16 v6, v6, 0xe0

    int-to-byte v6, v6

    aput-byte v6, v4, v5

    add-int/lit8 v6, v5, 0x1

    shr-int/lit8 v7, p1, 0x6

    and-int/2addr v7, v2

    or-int/2addr v7, v0

    int-to-byte v7, v7

    aput-byte v7, v4, v6

    add-int/lit8 v6, v5, 0x2

    and-int/2addr p1, v2

    or-int/2addr p1, v0

    int-to-byte p1, p1

    aput-byte p1, v4, v6

    add-int/2addr v5, v1

    iput v5, v3, Lvd/d0;->c:I

    iget-wide v0, p0, Lvd/e;->b:J

    const-wide/16 v2, 0x3

    add-long/2addr v0, v2

    iput-wide v0, p0, Lvd/e;->b:J

    return-void

    :cond_6d
    const v1, 0x10ffff

    if-gt p1, v1, :cond_a6

    const/4 v1, 0x4

    invoke-virtual {p0, v1}, Lvd/e;->p(I)Lvd/d0;

    move-result-object v3

    iget-object v4, v3, Lvd/d0;->a:[B

    iget v5, v3, Lvd/d0;->c:I

    shr-int/lit8 v6, p1, 0x12

    or-int/lit16 v6, v6, 0xf0

    int-to-byte v6, v6

    aput-byte v6, v4, v5

    add-int/lit8 v6, v5, 0x1

    shr-int/lit8 v7, p1, 0xc

    and-int/2addr v7, v2

    or-int/2addr v7, v0

    int-to-byte v7, v7

    aput-byte v7, v4, v6

    add-int/lit8 v6, v5, 0x2

    shr-int/lit8 v7, p1, 0x6

    and-int/2addr v7, v2

    or-int/2addr v7, v0

    int-to-byte v7, v7

    aput-byte v7, v4, v6

    add-int/lit8 v6, v5, 0x3

    and-int/2addr p1, v2

    or-int/2addr p1, v0

    int-to-byte p1, p1

    aput-byte p1, v4, v6

    add-int/2addr v5, v1

    iput v5, v3, Lvd/d0;->c:I

    iget-wide v0, p0, Lvd/e;->b:J

    const-wide/16 v2, 0x4

    add-long/2addr v0, v2

    iput-wide v0, p0, Lvd/e;->b:J

    return-void

    :cond_a6
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-static {p1}, Lvd/b;->d(I)Ljava/lang/String;

    move-result-object p1

    const-string v1, "Unexpected code point: 0x"

    invoke-virtual {v1, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final M(JLvd/h;)Z
    .registers 11

    invoke-virtual {p3}, Lvd/h;->p()I

    move-result v0

    const-wide/16 v1, 0x0

    const/4 v3, 0x0

    cmp-long v4, p1, v1

    if-ltz v4, :cond_31

    if-ltz v0, :cond_31

    iget-wide v1, p0, Lvd/e;->b:J

    sub-long/2addr v1, p1

    int-to-long v4, v0

    cmp-long v6, v1, v4

    if-ltz v6, :cond_31

    invoke-virtual {p3}, Lvd/h;->p()I

    move-result v1

    if-ge v1, v0, :cond_1c

    goto :goto_31

    :cond_1c
    const/4 v1, 0x0

    :goto_1d
    if-ge v1, v0, :cond_2f

    int-to-long v4, v1

    add-long/2addr v4, p1

    invoke-virtual {p0, v4, v5}, Lvd/e;->i(J)B

    move-result v2

    invoke-virtual {p3, v1}, Lvd/h;->v(I)B

    move-result v4

    if-eq v2, v4, :cond_2c

    goto :goto_31

    :cond_2c
    add-int/lit8 v1, v1, 0x1

    goto :goto_1d

    :cond_2f
    const/4 p1, 0x1

    return p1

    :cond_31
    :goto_31
    return v3
.end method

.method public final O(Lvd/i0;)J
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-wide/16 v0, 0x0

    :goto_2
    const-wide/16 v2, 0x2000

    invoke-interface {p1, p0, v2, v3}, Lvd/i0;->read(Lvd/e;J)J

    move-result-wide v2

    const-wide/16 v4, -0x1

    cmp-long v6, v2, v4

    if-eqz v6, :cond_10

    add-long/2addr v0, v2

    goto :goto_2

    :cond_10
    return-wide v0
.end method

.method public final a()V
    .registers 3

    iget-wide v0, p0, Lvd/e;->b:J

    invoke-virtual {p0, v0, v1}, Lvd/e;->skip(J)V

    return-void
.end method

.method public final b()Lvd/e;
    .registers 7

    new-instance v0, Lvd/e;

    invoke-direct {v0}, Lvd/e;-><init>()V

    iget-wide v1, p0, Lvd/e;->b:J

    const-wide/16 v3, 0x0

    cmp-long v5, v1, v3

    if-nez v5, :cond_e

    return-object v0

    :cond_e
    iget-object v1, p0, Lvd/e;->a:Lvd/d0;

    invoke-virtual {v1}, Lvd/d0;->c()Lvd/d0;

    move-result-object v2

    iput-object v2, v0, Lvd/e;->a:Lvd/d0;

    iput-object v2, v2, Lvd/d0;->g:Lvd/d0;

    iput-object v2, v2, Lvd/d0;->f:Lvd/d0;

    iget-object v3, v1, Lvd/d0;->f:Lvd/d0;

    :goto_1c
    if-eq v3, v1, :cond_2a

    iget-object v4, v2, Lvd/d0;->g:Lvd/d0;

    invoke-virtual {v3}, Lvd/d0;->c()Lvd/d0;

    move-result-object v5

    invoke-virtual {v4, v5}, Lvd/d0;->b(Lvd/d0;)V

    iget-object v3, v3, Lvd/d0;->f:Lvd/d0;

    goto :goto_1c

    :cond_2a
    iget-wide v1, p0, Lvd/e;->b:J

    iput-wide v1, v0, Lvd/e;->b:J

    return-object v0
.end method

.method public final bridge synthetic c(Lvd/h;)Lvd/f;
    .registers 2

    invoke-virtual {p0, p1}, Lvd/e;->q(Lvd/h;)V

    return-object p0
.end method

.method public final bridge synthetic clone()Ljava/lang/Object;
    .registers 2

    invoke-virtual {p0}, Lvd/e;->b()Lvd/e;

    move-result-object v0

    return-object v0
.end method

.method public final close()V
    .registers 1

    return-void
.end method

.method public final d()J
    .registers 6

    iget-wide v0, p0, Lvd/e;->b:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-nez v4, :cond_9

    return-wide v2

    :cond_9
    iget-object v2, p0, Lvd/e;->a:Lvd/d0;

    iget-object v2, v2, Lvd/d0;->g:Lvd/d0;

    iget v3, v2, Lvd/d0;->c:I

    const/16 v4, 0x2000

    if-ge v3, v4, :cond_1c

    iget-boolean v4, v2, Lvd/d0;->e:Z

    if-eqz v4, :cond_1c

    iget v2, v2, Lvd/d0;->b:I

    sub-int/2addr v3, v2

    int-to-long v2, v3

    sub-long/2addr v0, v2

    :cond_1c
    return-wide v0
.end method

.method public final emit()Lvd/f;
    .registers 1

    return-object p0
.end method

.method public final emitCompleteSegments()Lvd/f;
    .registers 1

    return-object p0
.end method

.method public final equals(Ljava/lang/Object;)Z
    .registers 20

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const/4 v2, 0x1

    if-ne v0, v1, :cond_8

    return v2

    :cond_8
    instance-of v3, v1, Lvd/e;

    const/4 v4, 0x0

    if-nez v3, :cond_e

    return v4

    :cond_e
    iget-wide v5, v0, Lvd/e;->b:J

    check-cast v1, Lvd/e;

    iget-wide v7, v1, Lvd/e;->b:J

    cmp-long v3, v5, v7

    if-eqz v3, :cond_19

    return v4

    :cond_19
    const-wide/16 v7, 0x0

    cmp-long v3, v5, v7

    if-nez v3, :cond_20

    return v2

    :cond_20
    iget-object v3, v0, Lvd/e;->a:Lvd/d0;

    iget-object v1, v1, Lvd/e;->a:Lvd/d0;

    iget v5, v3, Lvd/d0;->b:I

    iget v6, v1, Lvd/d0;->b:I

    move-wide v9, v7

    :goto_29
    iget-wide v11, v0, Lvd/e;->b:J

    cmp-long v13, v9, v11

    if-gez v13, :cond_68

    iget v11, v3, Lvd/d0;->c:I

    sub-int/2addr v11, v5

    iget v12, v1, Lvd/d0;->c:I

    sub-int/2addr v12, v6

    invoke-static {v11, v12}, Ljava/lang/Math;->min(II)I

    move-result v11

    int-to-long v11, v11

    move-wide v13, v7

    :goto_3b
    cmp-long v15, v13, v11

    if-gez v15, :cond_56

    iget-object v15, v3, Lvd/d0;->a:[B

    add-int/lit8 v16, v5, 0x1

    aget-byte v5, v15, v5

    iget-object v15, v1, Lvd/d0;->a:[B

    add-int/lit8 v17, v6, 0x1

    aget-byte v6, v15, v6

    if-eq v5, v6, :cond_4e

    return v4

    :cond_4e
    const-wide/16 v5, 0x1

    add-long/2addr v13, v5

    move/from16 v5, v16

    move/from16 v6, v17

    goto :goto_3b

    :cond_56
    iget v13, v3, Lvd/d0;->c:I

    if-ne v5, v13, :cond_5e

    iget-object v3, v3, Lvd/d0;->f:Lvd/d0;

    iget v5, v3, Lvd/d0;->b:I

    :cond_5e
    iget v13, v1, Lvd/d0;->c:I

    if-ne v6, v13, :cond_66

    iget-object v1, v1, Lvd/d0;->f:Lvd/d0;

    iget v6, v1, Lvd/d0;->b:I

    :cond_66
    add-long/2addr v9, v11

    goto :goto_29

    :cond_68
    return v2
.end method

.method public final exhausted()Z
    .registers 6

    iget-wide v0, p0, Lvd/e;->b:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-nez v4, :cond_a

    const/4 v0, 0x1

    return v0

    :cond_a
    const/4 v0, 0x0

    return v0
.end method

.method public final flush()V
    .registers 1

    return-void
.end method

.method public final getBuffer()Lvd/e;
    .registers 1

    return-object p0
.end method

.method public final h(JLvd/e;J)V
    .registers 12

    iget-wide v0, p0, Lvd/e;->b:J

    move-wide v2, p1

    move-wide v4, p4

    invoke-static/range {v0 .. v5}, Lvd/b;->b(JJJ)V

    const-wide/16 p1, 0x0

    cmp-long p4, v4, p1

    if-nez p4, :cond_e

    goto :goto_58

    :cond_e
    iget-wide p4, p3, Lvd/e;->b:J

    add-long/2addr p4, v4

    iput-wide p4, p3, Lvd/e;->b:J

    iget-object p4, p0, Lvd/e;->a:Lvd/d0;

    :goto_15
    iget p5, p4, Lvd/d0;->c:I

    iget v0, p4, Lvd/d0;->b:I

    sub-int/2addr p5, v0

    int-to-long v0, p5

    cmp-long p5, v2, v0

    if-ltz p5, :cond_23

    sub-long/2addr v2, v0

    iget-object p4, p4, Lvd/d0;->f:Lvd/d0;

    goto :goto_15

    :cond_23
    move-object v0, p4

    move-wide p4, v4

    :goto_25
    cmp-long v1, p4, p1

    if-lez v1, :cond_58

    invoke-virtual {v0}, Lvd/d0;->c()Lvd/d0;

    move-result-object v1

    iget v4, v1, Lvd/d0;->b:I

    long-to-int v3, v2

    add-int/2addr v4, v3

    iput v4, v1, Lvd/d0;->b:I

    long-to-int v2, p4

    add-int/2addr v4, v2

    iget v2, v1, Lvd/d0;->c:I

    invoke-static {v4, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    iput v2, v1, Lvd/d0;->c:I

    iget-object v2, p3, Lvd/e;->a:Lvd/d0;

    if-nez v2, :cond_48

    iput-object v1, v1, Lvd/d0;->g:Lvd/d0;

    iput-object v1, v1, Lvd/d0;->f:Lvd/d0;

    iput-object v1, p3, Lvd/e;->a:Lvd/d0;

    goto :goto_4d

    :cond_48
    iget-object v2, v2, Lvd/d0;->g:Lvd/d0;

    invoke-virtual {v2, v1}, Lvd/d0;->b(Lvd/d0;)V

    :goto_4d
    iget v2, v1, Lvd/d0;->c:I

    iget v1, v1, Lvd/d0;->b:I

    sub-int/2addr v2, v1

    int-to-long v1, v2

    sub-long/2addr p4, v1

    iget-object v0, v0, Lvd/d0;->f:Lvd/d0;

    move-wide v2, p1

    goto :goto_25

    :cond_58
    :goto_58
    return-void
.end method

.method public final hashCode()I
    .registers 6

    iget-object v0, p0, Lvd/e;->a:Lvd/d0;

    if-nez v0, :cond_6

    const/4 v0, 0x0

    return v0

    :cond_6
    const/4 v1, 0x1

    :cond_7
    iget v2, v0, Lvd/d0;->b:I

    iget v3, v0, Lvd/d0;->c:I

    :goto_b
    if-ge v2, v3, :cond_17

    mul-int/lit8 v1, v1, 0x1f

    iget-object v4, v0, Lvd/d0;->a:[B

    aget-byte v4, v4, v2

    add-int/2addr v1, v4

    add-int/lit8 v2, v2, 0x1

    goto :goto_b

    :cond_17
    iget-object v0, v0, Lvd/d0;->f:Lvd/d0;

    iget-object v2, p0, Lvd/e;->a:Lvd/d0;

    if-ne v0, v2, :cond_7

    return v1
.end method

.method public final i(J)B
    .registers 10

    iget-wide v0, p0, Lvd/e;->b:J

    const-wide/16 v4, 0x1

    move-wide v2, p1

    invoke-static/range {v0 .. v5}, Lvd/b;->b(JJJ)V

    iget-object p1, p0, Lvd/e;->a:Lvd/d0;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-wide v0, p0, Lvd/e;->b:J

    sub-long v4, v0, v2

    cmp-long p2, v4, v2

    if-gez p2, :cond_2e

    :goto_15
    cmp-long p2, v0, v2

    if-lez p2, :cond_23

    iget-object p1, p1, Lvd/d0;->g:Lvd/d0;

    iget p2, p1, Lvd/d0;->c:I

    iget v4, p1, Lvd/d0;->b:I

    sub-int/2addr p2, v4

    int-to-long v4, p2

    sub-long/2addr v0, v4

    goto :goto_15

    :cond_23
    iget-object p2, p1, Lvd/d0;->a:[B

    iget p1, p1, Lvd/d0;->b:I

    int-to-long v4, p1

    add-long/2addr v4, v2

    sub-long/2addr v4, v0

    long-to-int p1, v4

    aget-byte p1, p2, p1

    return p1

    :cond_2e
    const-wide/16 v0, 0x0

    :goto_30
    iget p2, p1, Lvd/d0;->c:I

    iget v4, p1, Lvd/d0;->b:I

    sub-int/2addr p2, v4

    int-to-long v5, p2

    add-long/2addr v5, v0

    cmp-long p2, v5, v2

    if-gtz p2, :cond_3f

    iget-object p1, p1, Lvd/d0;->f:Lvd/d0;

    move-wide v0, v5

    goto :goto_30

    :cond_3f
    iget-object p1, p1, Lvd/d0;->a:[B

    int-to-long v4, v4

    add-long/2addr v4, v2

    sub-long/2addr v4, v0

    long-to-int p2, v4

    aget-byte p1, p1, p2

    return p1
.end method

.method public final indexOf(BJJ)J
    .registers 22

    move-object/from16 v0, p0

    move/from16 v1, p1

    move-wide/from16 v2, p2

    move-wide/from16 v4, p4

    const-wide/16 v6, 0x0

    cmp-long v8, v6, v2

    if-gtz v8, :cond_b8

    cmp-long v8, v2, v4

    if-gtz v8, :cond_b8

    iget-wide v8, v0, Lvd/e;->b:J

    cmp-long v10, v4, v8

    if-lez v10, :cond_19

    move-wide v4, v8

    :cond_19
    const-wide/16 v10, -0x1

    cmp-long v12, v2, v4

    if-nez v12, :cond_20

    return-wide v10

    :cond_20
    iget-object v12, v0, Lvd/e;->a:Lvd/d0;

    if-nez v12, :cond_25

    return-wide v10

    :cond_25
    sub-long v13, v8, v2

    cmp-long v15, v13, v2

    if-gez v15, :cond_73

    :goto_2b
    cmp-long v6, v8, v2

    if-lez v6, :cond_39

    iget-object v12, v12, Lvd/d0;->g:Lvd/d0;

    iget v6, v12, Lvd/d0;->c:I

    iget v7, v12, Lvd/d0;->b:I

    sub-int/2addr v6, v7

    int-to-long v6, v6

    sub-long/2addr v8, v6

    goto :goto_2b

    :cond_39
    :goto_39
    cmp-long v6, v8, v4

    if-gez v6, :cond_70

    iget-object v6, v12, Lvd/d0;->a:[B

    iget v7, v12, Lvd/d0;->c:I

    int-to-long v13, v7

    iget v7, v12, Lvd/d0;->b:I

    move-wide/from16 p4, v10

    int-to-long v10, v7

    add-long/2addr v10, v4

    sub-long/2addr v10, v8

    invoke-static {v13, v14, v10, v11}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v10

    long-to-int v7, v10

    iget v10, v12, Lvd/d0;->b:I

    int-to-long v10, v10

    add-long/2addr v10, v2

    sub-long/2addr v10, v8

    long-to-int v2, v10

    :goto_54
    if-ge v2, v7, :cond_63

    aget-byte v3, v6, v2

    if-ne v3, v1, :cond_60

    iget v1, v12, Lvd/d0;->b:I

    sub-int/2addr v2, v1

    int-to-long v1, v2

    add-long/2addr v1, v8

    return-wide v1

    :cond_60
    add-int/lit8 v2, v2, 0x1

    goto :goto_54

    :cond_63
    iget v2, v12, Lvd/d0;->c:I

    iget v3, v12, Lvd/d0;->b:I

    sub-int/2addr v2, v3

    int-to-long v2, v2

    add-long/2addr v8, v2

    iget-object v12, v12, Lvd/d0;->f:Lvd/d0;

    move-wide/from16 v10, p4

    move-wide v2, v8

    goto :goto_39

    :cond_70
    move-wide/from16 p4, v10

    return-wide p4

    :cond_73
    move-wide/from16 p4, v10

    :goto_75
    iget v8, v12, Lvd/d0;->c:I

    iget v9, v12, Lvd/d0;->b:I

    sub-int/2addr v8, v9

    int-to-long v8, v8

    add-long/2addr v8, v6

    cmp-long v10, v8, v2

    if-gtz v10, :cond_84

    iget-object v12, v12, Lvd/d0;->f:Lvd/d0;

    move-wide v6, v8

    goto :goto_75

    :cond_84
    :goto_84
    cmp-long v8, v6, v4

    if-gez v8, :cond_b7

    iget-object v8, v12, Lvd/d0;->a:[B

    iget v9, v12, Lvd/d0;->c:I

    int-to-long v9, v9

    iget v11, v12, Lvd/d0;->b:I

    int-to-long v13, v11

    add-long/2addr v13, v4

    sub-long/2addr v13, v6

    invoke-static {v9, v10, v13, v14}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v9

    long-to-int v10, v9

    iget v9, v12, Lvd/d0;->b:I

    int-to-long v13, v9

    add-long/2addr v13, v2

    sub-long/2addr v13, v6

    long-to-int v2, v13

    :goto_9d
    if-ge v2, v10, :cond_ac

    aget-byte v3, v8, v2

    if-ne v3, v1, :cond_a9

    iget v1, v12, Lvd/d0;->b:I

    sub-int/2addr v2, v1

    int-to-long v1, v2

    add-long/2addr v1, v6

    return-wide v1

    :cond_a9
    add-int/lit8 v2, v2, 0x1

    goto :goto_9d

    :cond_ac
    iget v2, v12, Lvd/d0;->c:I

    iget v3, v12, Lvd/d0;->b:I

    sub-int/2addr v2, v3

    int-to-long v2, v2

    add-long/2addr v6, v2

    iget-object v12, v12, Lvd/d0;->f:Lvd/d0;

    move-wide v2, v6

    goto :goto_84

    :cond_b7
    return-wide p4

    :cond_b8
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v6, "size="

    invoke-direct {v1, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v6, v0, Lvd/e;->b:J

    invoke-virtual {v1, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v6, " fromIndex="

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, " toIndex="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/IllegalArgumentException;

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v2, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v2
.end method

.method public final inputStream()Ljava/io/InputStream;
    .registers 2

    new-instance v0, Lvd/e$b;

    invoke-direct {v0, p0}, Lvd/e$b;-><init>(Lvd/e;)V

    return-object v0
.end method

.method public final isOpen()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public final j(Lvd/e;J)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/EOFException;
        }
    .end annotation

    iget-wide v0, p0, Lvd/e;->b:J

    cmp-long v2, v0, p2

    if-ltz v2, :cond_a

    invoke-virtual {p1, p0, p2, p3}, Lvd/e;->write(Lvd/e;J)V

    return-void

    :cond_a
    invoke-virtual {p1, p0, v0, v1}, Lvd/e;->write(Lvd/e;J)V

    new-instance p1, Ljava/io/EOFException;

    invoke-direct {p1}, Ljava/io/EOFException;-><init>()V

    throw p1
.end method

.method public final k(Lvd/h;)J
    .registers 13

    iget-object v0, p0, Lvd/e;->a:Lvd/d0;

    if-nez v0, :cond_6

    goto/16 :goto_105

    :cond_6
    iget-wide v1, p0, Lvd/e;->b:J

    const-wide/16 v3, 0x0

    const/4 v5, 0x2

    const/4 v6, 0x0

    const/4 v7, 0x1

    cmp-long v8, v1, v3

    if-gez v8, :cond_8e

    :goto_11
    cmp-long v8, v1, v3

    if-lez v8, :cond_1f

    iget-object v0, v0, Lvd/d0;->g:Lvd/d0;

    iget v8, v0, Lvd/d0;->c:I

    iget v9, v0, Lvd/d0;->b:I

    sub-int/2addr v8, v9

    int-to-long v8, v8

    sub-long/2addr v1, v8

    goto :goto_11

    :cond_1f
    invoke-virtual {p1}, Lvd/h;->p()I

    move-result v8

    if-ne v8, v5, :cond_5a

    invoke-virtual {p1, v6}, Lvd/h;->v(I)B

    move-result v5

    invoke-virtual {p1, v7}, Lvd/h;->v(I)B

    move-result p1

    :goto_2d
    iget-wide v6, p0, Lvd/e;->b:J

    cmp-long v8, v1, v6

    if-gez v8, :cond_105

    iget-object v6, v0, Lvd/d0;->a:[B

    iget v7, v0, Lvd/d0;->b:I

    int-to-long v7, v7

    add-long/2addr v7, v3

    sub-long/2addr v7, v1

    long-to-int v3, v7

    iget v4, v0, Lvd/d0;->c:I

    :goto_3d
    if-ge v3, v4, :cond_4f

    aget-byte v7, v6, v3

    if-eq v7, v5, :cond_49

    if-ne v7, p1, :cond_46

    goto :goto_49

    :cond_46
    add-int/lit8 v3, v3, 0x1

    goto :goto_3d

    :cond_49
    :goto_49
    iget p1, v0, Lvd/d0;->b:I

    :goto_4b
    sub-int/2addr v3, p1

    int-to-long v3, v3

    add-long/2addr v3, v1

    return-wide v3

    :cond_4f
    iget v3, v0, Lvd/d0;->c:I

    iget v4, v0, Lvd/d0;->b:I

    sub-int/2addr v3, v4

    int-to-long v3, v3

    add-long/2addr v3, v1

    iget-object v0, v0, Lvd/d0;->f:Lvd/d0;

    move-wide v1, v3

    goto :goto_2d

    :cond_5a
    invoke-virtual {p1}, Lvd/h;->u()[B

    move-result-object p1

    :goto_5e
    iget-wide v7, p0, Lvd/e;->b:J

    cmp-long v5, v1, v7

    if-gez v5, :cond_105

    iget-object v5, v0, Lvd/d0;->a:[B

    iget v7, v0, Lvd/d0;->b:I

    int-to-long v7, v7

    add-long/2addr v7, v3

    sub-long/2addr v7, v1

    long-to-int v3, v7

    iget v4, v0, Lvd/d0;->c:I

    :goto_6e
    if-ge v3, v4, :cond_83

    aget-byte v7, v5, v3

    array-length v8, p1

    const/4 v9, 0x0

    :goto_74
    if-ge v9, v8, :cond_80

    aget-byte v10, p1, v9

    if-ne v7, v10, :cond_7d

    :goto_7a
    iget p1, v0, Lvd/d0;->b:I

    goto :goto_4b

    :cond_7d
    add-int/lit8 v9, v9, 0x1

    goto :goto_74

    :cond_80
    add-int/lit8 v3, v3, 0x1

    goto :goto_6e

    :cond_83
    iget v3, v0, Lvd/d0;->c:I

    iget v4, v0, Lvd/d0;->b:I

    sub-int/2addr v3, v4

    int-to-long v3, v3

    add-long/2addr v3, v1

    iget-object v0, v0, Lvd/d0;->f:Lvd/d0;

    move-wide v1, v3

    goto :goto_5e

    :cond_8e
    move-wide v1, v3

    :goto_8f
    iget v8, v0, Lvd/d0;->c:I

    iget v9, v0, Lvd/d0;->b:I

    sub-int/2addr v8, v9

    int-to-long v8, v8

    add-long/2addr v8, v1

    cmp-long v10, v8, v3

    if-gtz v10, :cond_9e

    iget-object v0, v0, Lvd/d0;->f:Lvd/d0;

    move-wide v1, v8

    goto :goto_8f

    :cond_9e
    invoke-virtual {p1}, Lvd/h;->p()I

    move-result v8

    if-ne v8, v5, :cond_d3

    invoke-virtual {p1, v6}, Lvd/h;->v(I)B

    move-result v5

    invoke-virtual {p1, v7}, Lvd/h;->v(I)B

    move-result p1

    :goto_ac
    iget-wide v6, p0, Lvd/e;->b:J

    cmp-long v8, v1, v6

    if-gez v8, :cond_105

    iget-object v6, v0, Lvd/d0;->a:[B

    iget v7, v0, Lvd/d0;->b:I

    int-to-long v7, v7

    add-long/2addr v7, v3

    sub-long/2addr v7, v1

    long-to-int v3, v7

    iget v4, v0, Lvd/d0;->c:I

    :goto_bc
    if-ge v3, v4, :cond_c8

    aget-byte v7, v6, v3

    if-eq v7, v5, :cond_49

    if-ne v7, p1, :cond_c5

    goto :goto_49

    :cond_c5
    add-int/lit8 v3, v3, 0x1

    goto :goto_bc

    :cond_c8
    iget v3, v0, Lvd/d0;->c:I

    iget v4, v0, Lvd/d0;->b:I

    sub-int/2addr v3, v4

    int-to-long v3, v3

    add-long/2addr v3, v1

    iget-object v0, v0, Lvd/d0;->f:Lvd/d0;

    move-wide v1, v3

    goto :goto_ac

    :cond_d3
    invoke-virtual {p1}, Lvd/h;->u()[B

    move-result-object p1

    :goto_d7
    iget-wide v7, p0, Lvd/e;->b:J

    cmp-long v5, v1, v7

    if-gez v5, :cond_105

    iget-object v5, v0, Lvd/d0;->a:[B

    iget v7, v0, Lvd/d0;->b:I

    int-to-long v7, v7

    add-long/2addr v7, v3

    sub-long/2addr v7, v1

    long-to-int v3, v7

    iget v4, v0, Lvd/d0;->c:I

    :goto_e7
    if-ge v3, v4, :cond_fa

    aget-byte v7, v5, v3

    array-length v8, p1

    const/4 v9, 0x0

    :goto_ed
    if-ge v9, v8, :cond_f7

    aget-byte v10, p1, v9

    if-ne v7, v10, :cond_f4

    goto :goto_7a

    :cond_f4
    add-int/lit8 v9, v9, 0x1

    goto :goto_ed

    :cond_f7
    add-int/lit8 v3, v3, 0x1

    goto :goto_e7

    :cond_fa
    iget v3, v0, Lvd/d0;->c:I

    iget v4, v0, Lvd/d0;->b:I

    sub-int/2addr v3, v4

    int-to-long v3, v3

    add-long/2addr v3, v1

    iget-object v0, v0, Lvd/d0;->f:Lvd/d0;

    move-wide v1, v3

    goto :goto_d7

    :cond_105
    :goto_105
    const-wide/16 v0, -0x1

    return-wide v0
.end method

.method public final l(Lvd/e$a;)Lvd/e$a;
    .registers 3

    sget-object v0, Lwd/a;->a:[B

    sget-object v0, Lvd/b;->a:Lvd/e$a;

    if-ne p1, v0, :cond_b

    new-instance p1, Lvd/e$a;

    invoke-direct {p1}, Lvd/e$a;-><init>()V

    :cond_b
    iget-object v0, p1, Lvd/e$a;->a:Lvd/e;

    if-nez v0, :cond_15

    iput-object p0, p1, Lvd/e$a;->a:Lvd/e;

    const/4 v0, 0x1

    iput-boolean v0, p1, Lvd/e$a;->b:Z

    return-object p1

    :cond_15
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "already attached to a buffer"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final m(I)Lvd/h;
    .registers 10

    if-nez p1, :cond_5

    sget-object p1, Lvd/h;->d:Lvd/h;

    return-object p1

    :cond_5
    iget-wide v0, p0, Lvd/e;->b:J

    const-wide/16 v2, 0x0

    int-to-long v4, p1

    invoke-static/range {v0 .. v5}, Lvd/b;->b(JJJ)V

    iget-object v0, p0, Lvd/e;->a:Lvd/d0;

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_12
    if-ge v2, p1, :cond_29

    iget v4, v0, Lvd/d0;->c:I

    iget v5, v0, Lvd/d0;->b:I

    if-eq v4, v5, :cond_21

    sub-int/2addr v4, v5

    add-int/2addr v2, v4

    add-int/lit8 v3, v3, 0x1

    iget-object v0, v0, Lvd/d0;->f:Lvd/d0;

    goto :goto_12

    :cond_21
    new-instance p1, Ljava/lang/AssertionError;

    const-string v0, "s.limit == s.pos"

    invoke-direct {p1, v0}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    throw p1

    :cond_29
    new-array v0, v3, [[B

    mul-int/lit8 v2, v3, 0x2

    new-array v2, v2, [I

    iget-object v4, p0, Lvd/e;->a:Lvd/d0;

    move-object v5, v4

    const/4 v4, 0x0

    :goto_33
    if-ge v1, p1, :cond_52

    iget-object v6, v5, Lvd/d0;->a:[B

    aput-object v6, v0, v4

    iget v6, v5, Lvd/d0;->c:I

    iget v7, v5, Lvd/d0;->b:I

    sub-int/2addr v6, v7

    add-int/2addr v1, v6

    invoke-static {v1, p1}, Ljava/lang/Math;->min(II)I

    move-result v6

    aput v6, v2, v4

    add-int v6, v4, v3

    iget v7, v5, Lvd/d0;->b:I

    aput v7, v2, v6

    const/4 v6, 0x1

    iput-boolean v6, v5, Lvd/d0;->d:Z

    add-int/2addr v4, v6

    iget-object v5, v5, Lvd/d0;->f:Lvd/d0;

    goto :goto_33

    :cond_52
    new-instance p1, Lvd/f0;

    invoke-direct {p1, v0, v2}, Lvd/f0;-><init>([[B[I)V

    return-object p1
.end method

.method public final bridge synthetic o(I[BI)Lvd/f;
    .registers 4

    invoke-virtual {p0, p2, p1, p3}, Lvd/e;->write([BII)V

    return-object p0
.end method

.method public final p(I)Lvd/d0;
    .registers 5

    const/4 v0, 0x1

    if-lt p1, v0, :cond_2b

    const/16 v0, 0x2000

    if-gt p1, v0, :cond_2b

    iget-object v1, p0, Lvd/e;->a:Lvd/d0;

    if-nez v1, :cond_16

    invoke-static {}, Lvd/e0;->b()Lvd/d0;

    move-result-object p1

    iput-object p1, p0, Lvd/e;->a:Lvd/d0;

    iput-object p1, p1, Lvd/d0;->g:Lvd/d0;

    iput-object p1, p1, Lvd/d0;->f:Lvd/d0;

    return-object p1

    :cond_16
    iget-object v1, v1, Lvd/d0;->g:Lvd/d0;

    iget v2, v1, Lvd/d0;->c:I

    add-int/2addr v2, p1

    if-gt v2, v0, :cond_23

    iget-boolean p1, v1, Lvd/d0;->e:Z

    if-nez p1, :cond_22

    goto :goto_23

    :cond_22
    return-object v1

    :cond_23
    :goto_23
    invoke-static {}, Lvd/e0;->b()Lvd/d0;

    move-result-object p1

    invoke-virtual {v1, p1}, Lvd/d0;->b(Lvd/d0;)V

    return-object p1

    :cond_2b
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "unexpected capacity"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final peek()Lvd/c0;
    .registers 3

    new-instance v0, Lvd/a0;

    invoke-direct {v0, p0}, Lvd/a0;-><init>(Lvd/g;)V

    new-instance v1, Lvd/c0;

    invoke-direct {v1, v0}, Lvd/c0;-><init>(Lvd/i0;)V

    return-object v1
.end method

.method public final q(Lvd/h;)V
    .registers 3

    invoke-virtual {p1}, Lvd/h;->p()I

    move-result v0

    invoke-virtual {p1, v0, p0}, Lvd/h;->F(ILvd/e;)V

    return-void
.end method

.method public final r(I)V
    .registers 6

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lvd/e;->p(I)Lvd/d0;

    move-result-object v0

    iget-object v1, v0, Lvd/d0;->a:[B

    iget v2, v0, Lvd/d0;->c:I

    add-int/lit8 v3, v2, 0x1

    iput v3, v0, Lvd/d0;->c:I

    int-to-byte p1, p1

    aput-byte p1, v1, v2

    iget-wide v0, p0, Lvd/e;->b:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    iput-wide v0, p0, Lvd/e;->b:J

    return-void
.end method

.method public final read(Ljava/nio/ByteBuffer;)I
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lvd/e;->a:Lvd/d0;

    if-nez v0, :cond_6

    const/4 p1, -0x1

    return p1

    :cond_6
    invoke-virtual {p1}, Ljava/nio/Buffer;->remaining()I

    move-result v1

    iget v2, v0, Lvd/d0;->c:I

    iget v3, v0, Lvd/d0;->b:I

    sub-int/2addr v2, v3

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    iget-object v2, v0, Lvd/d0;->a:[B

    iget v3, v0, Lvd/d0;->b:I

    invoke-virtual {p1, v2, v3, v1}, Ljava/nio/ByteBuffer;->put([BII)Ljava/nio/ByteBuffer;

    iget p1, v0, Lvd/d0;->b:I

    add-int/2addr p1, v1

    iput p1, v0, Lvd/d0;->b:I

    iget-wide v2, p0, Lvd/e;->b:J

    int-to-long v4, v1

    sub-long/2addr v2, v4

    iput-wide v2, p0, Lvd/e;->b:J

    iget v2, v0, Lvd/d0;->c:I

    if-ne p1, v2, :cond_32

    invoke-virtual {v0}, Lvd/d0;->a()Lvd/d0;

    move-result-object p1

    iput-object p1, p0, Lvd/e;->a:Lvd/d0;

    invoke-static {v0}, Lvd/e0;->a(Lvd/d0;)V

    :cond_32
    return v1
.end method

.method public final read([BII)I
    .registers 11

    array-length v0, p1

    int-to-long v1, v0

    int-to-long v3, p2

    int-to-long v5, p3

    invoke-static/range {v1 .. v6}, Lvd/b;->b(JJJ)V

    iget-object v0, p0, Lvd/e;->a:Lvd/d0;

    if-nez v0, :cond_d

    const/4 p1, -0x1

    return p1

    :cond_d
    iget v1, v0, Lvd/d0;->c:I

    iget v2, v0, Lvd/d0;->b:I

    sub-int/2addr v1, v2

    invoke-static {p3, v1}, Ljava/lang/Math;->min(II)I

    move-result p3

    iget-object v1, v0, Lvd/d0;->a:[B

    iget v2, v0, Lvd/d0;->b:I

    add-int v3, v2, p3

    invoke-static {v1, p2, v2, p1, v3}, La8/d;->c([BII[BI)V

    iget p1, v0, Lvd/d0;->b:I

    add-int/2addr p1, p3

    iput p1, v0, Lvd/d0;->b:I

    iget-wide v1, p0, Lvd/e;->b:J

    int-to-long v3, p3

    sub-long/2addr v1, v3

    iput-wide v1, p0, Lvd/e;->b:J

    iget p2, v0, Lvd/d0;->c:I

    if-ne p1, p2, :cond_37

    invoke-virtual {v0}, Lvd/d0;->a()Lvd/d0;

    move-result-object p1

    iput-object p1, p0, Lvd/e;->a:Lvd/d0;

    invoke-static {v0}, Lvd/e0;->a(Lvd/d0;)V

    :cond_37
    return p3
.end method

.method public final read(Lvd/e;J)J
    .registers 9

    const-wide/16 v0, 0x0

    cmp-long v2, p2, v0

    if-ltz v2, :cond_18

    iget-wide v2, p0, Lvd/e;->b:J

    cmp-long v4, v2, v0

    if-nez v4, :cond_f

    const-wide/16 p1, -0x1

    return-wide p1

    :cond_f
    cmp-long v0, p2, v2

    if-lez v0, :cond_14

    move-wide p2, v2

    :cond_14
    invoke-virtual {p1, p0, p2, p3}, Lvd/e;->write(Lvd/e;J)V

    return-wide p2

    :cond_18
    const-string p1, "byteCount < 0: "

    invoke-static {p2, p3, p1}, Landroidx/appcompat/view/menu/r;->g(JLjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/IllegalArgumentException;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p2
.end method

.method public final readByte()B
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/EOFException;
        }
    .end annotation

    iget-wide v0, p0, Lvd/e;->b:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-eqz v4, :cond_28

    iget-object v2, p0, Lvd/e;->a:Lvd/d0;

    iget v3, v2, Lvd/d0;->b:I

    iget v4, v2, Lvd/d0;->c:I

    iget-object v5, v2, Lvd/d0;->a:[B

    add-int/lit8 v6, v3, 0x1

    aget-byte v3, v5, v3

    const-wide/16 v7, 0x1

    sub-long/2addr v0, v7

    iput-wide v0, p0, Lvd/e;->b:J

    if-ne v6, v4, :cond_25

    invoke-virtual {v2}, Lvd/d0;->a()Lvd/d0;

    move-result-object v0

    iput-object v0, p0, Lvd/e;->a:Lvd/d0;

    invoke-static {v2}, Lvd/e0;->a(Lvd/d0;)V

    return v3

    :cond_25
    iput v6, v2, Lvd/d0;->b:I

    return v3

    :cond_28
    new-instance v0, Ljava/io/EOFException;

    invoke-direct {v0}, Ljava/io/EOFException;-><init>()V

    throw v0
.end method

.method public final readByteArray()[B
    .registers 3

    iget-wide v0, p0, Lvd/e;->b:J

    invoke-virtual {p0, v0, v1}, Lvd/e;->readByteArray(J)[B

    move-result-object v0

    return-object v0
.end method

.method public final readByteArray(J)[B
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/EOFException;
        }
    .end annotation

    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-ltz v2, :cond_20

    const-wide/32 v0, 0x7fffffff

    cmp-long v2, p1, v0

    if-gtz v2, :cond_20

    iget-wide v0, p0, Lvd/e;->b:J

    cmp-long v2, v0, p1

    if-ltz v2, :cond_1a

    long-to-int p2, p1

    new-array p1, p2, [B

    invoke-virtual {p0, p1}, Lvd/e;->readFully([B)V

    return-object p1

    :cond_1a
    new-instance p1, Ljava/io/EOFException;

    invoke-direct {p1}, Ljava/io/EOFException;-><init>()V

    throw p1

    :cond_20
    const-string v0, "byteCount: "

    invoke-static {p1, p2, v0}, Landroidx/appcompat/view/menu/r;->g(JLjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/IllegalArgumentException;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p2
.end method

.method public final readByteString()Lvd/h;
    .registers 3

    iget-wide v0, p0, Lvd/e;->b:J

    invoke-virtual {p0, v0, v1}, Lvd/e;->readByteString(J)Lvd/h;

    move-result-object v0

    return-object v0
.end method

.method public final readByteString(J)Lvd/h;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/EOFException;
        }
    .end annotation

    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-ltz v2, :cond_32

    const-wide/32 v0, 0x7fffffff

    cmp-long v2, p1, v0

    if-gtz v2, :cond_32

    iget-wide v0, p0, Lvd/e;->b:J

    cmp-long v2, v0, p1

    if-ltz v2, :cond_2c

    const-wide/16 v0, 0x1000

    cmp-long v2, p1, v0

    if-ltz v2, :cond_22

    long-to-int v0, p1

    invoke-virtual {p0, v0}, Lvd/e;->m(I)Lvd/h;

    move-result-object v0

    invoke-virtual {p0, p1, p2}, Lvd/e;->skip(J)V

    return-object v0

    :cond_22
    new-instance v0, Lvd/h;

    invoke-virtual {p0, p1, p2}, Lvd/e;->readByteArray(J)[B

    move-result-object p1

    invoke-direct {v0, p1}, Lvd/h;-><init>([B)V

    return-object v0

    :cond_2c
    new-instance p1, Ljava/io/EOFException;

    invoke-direct {p1}, Ljava/io/EOFException;-><init>()V

    throw p1

    :cond_32
    const-string v0, "byteCount: "

    invoke-static {p1, p2, v0}, Landroidx/appcompat/view/menu/r;->g(JLjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/IllegalArgumentException;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p2
.end method

.method public final readDecimalLong()J
    .registers 20
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/EOFException;
        }
    .end annotation

    move-object/from16 v0, p0

    iget-wide v1, v0, Lvd/e;->b:J

    const-wide/16 v3, 0x0

    cmp-long v5, v1, v3

    if-eqz v5, :cond_d3

    const/4 v1, 0x0

    const-wide/16 v5, -0x7

    move-wide v8, v3

    move-wide v6, v5

    const/4 v2, 0x0

    const/4 v5, 0x0

    :goto_11
    iget-object v10, v0, Lvd/e;->a:Lvd/d0;

    iget-object v11, v10, Lvd/d0;->a:[B

    iget v12, v10, Lvd/d0;->b:I

    iget v13, v10, Lvd/d0;->c:I

    :goto_19
    if-ge v12, v13, :cond_78

    aget-byte v15, v11, v12

    const/16 v14, 0x30

    if-lt v15, v14, :cond_63

    const/16 v14, 0x39

    if-gt v15, v14, :cond_63

    rsub-int/lit8 v14, v15, 0x30

    const-wide v16, -0xcccccccccccccccL

    cmp-long v18, v8, v16

    if-ltz v18, :cond_43

    if-nez v18, :cond_3a

    move-wide/from16 v17, v3

    int-to-long v3, v14

    cmp-long v16, v3, v6

    if-gez v16, :cond_3c

    goto :goto_43

    :cond_3a
    move-wide/from16 v17, v3

    :cond_3c
    const-wide/16 v3, 0xa

    mul-long v8, v8, v3

    int-to-long v3, v14

    add-long/2addr v8, v3

    goto :goto_6f

    :cond_43
    :goto_43
    new-instance v1, Lvd/e;

    invoke-direct {v1}, Lvd/e;-><init>()V

    invoke-virtual {v1, v8, v9}, Lvd/e;->s(J)V

    invoke-virtual {v1, v15}, Lvd/e;->r(I)V

    if-nez v2, :cond_53

    invoke-virtual {v1}, Lvd/e;->readByte()B

    :cond_53
    new-instance v2, Ljava/lang/NumberFormatException;

    invoke-virtual {v1}, Lvd/e;->readUtf8()Ljava/lang/String;

    move-result-object v1

    const-string v3, "Number too large: "

    invoke-virtual {v3, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v2, v1}, Ljava/lang/NumberFormatException;-><init>(Ljava/lang/String;)V

    throw v2

    :cond_63
    move-wide/from16 v17, v3

    const/16 v3, 0x2d

    if-ne v15, v3, :cond_76

    if-nez v1, :cond_76

    const-wide/16 v2, 0x1

    sub-long/2addr v6, v2

    const/4 v2, 0x1

    :goto_6f
    add-int/lit8 v12, v12, 0x1

    add-int/lit8 v1, v1, 0x1

    move-wide/from16 v3, v17

    goto :goto_19

    :cond_76
    const/4 v5, 0x1

    goto :goto_7a

    :cond_78
    move-wide/from16 v17, v3

    :goto_7a
    if-ne v12, v13, :cond_86

    invoke-virtual {v10}, Lvd/d0;->a()Lvd/d0;

    move-result-object v3

    iput-object v3, v0, Lvd/e;->a:Lvd/d0;

    invoke-static {v10}, Lvd/e0;->a(Lvd/d0;)V

    goto :goto_88

    :cond_86
    iput v12, v10, Lvd/d0;->b:I

    :goto_88
    if-nez v5, :cond_93

    iget-object v3, v0, Lvd/e;->a:Lvd/d0;

    if-nez v3, :cond_8f

    goto :goto_93

    :cond_8f
    move-wide/from16 v3, v17

    goto/16 :goto_11

    :cond_93
    :goto_93
    iget-wide v3, v0, Lvd/e;->b:J

    int-to-long v5, v1

    sub-long/2addr v3, v5

    iput-wide v3, v0, Lvd/e;->b:J

    if-eqz v2, :cond_9d

    const/4 v14, 0x2

    goto :goto_9e

    :cond_9d
    const/4 v14, 0x1

    :goto_9e
    if-ge v1, v14, :cond_ce

    cmp-long v1, v3, v17

    if-eqz v1, :cond_c8

    if-eqz v2, :cond_a9

    const-string v1, "Expected a digit"

    goto :goto_ab

    :cond_a9
    const-string v1, "Expected a digit or \'-\'"

    :goto_ab
    new-instance v2, Ljava/lang/NumberFormatException;

    const-string v3, " but was 0x"

    invoke-static {v1, v3}, Landroidx/appcompat/app/t;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move-wide/from16 v3, v17

    invoke-virtual {v0, v3, v4}, Lvd/e;->i(J)B

    move-result v3

    invoke-static {v3}, Lvd/b;->c(B)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v2, v1}, Ljava/lang/NumberFormatException;-><init>(Ljava/lang/String;)V

    throw v2

    :cond_c8
    new-instance v1, Ljava/io/EOFException;

    invoke-direct {v1}, Ljava/io/EOFException;-><init>()V

    throw v1

    :cond_ce
    if-eqz v2, :cond_d1

    return-wide v8

    :cond_d1
    neg-long v1, v8

    return-wide v1

    :cond_d3
    new-instance v1, Ljava/io/EOFException;

    invoke-direct {v1}, Ljava/io/EOFException;-><init>()V

    throw v1
.end method

.method public final readFully([B)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/EOFException;
        }
    .end annotation

    const/4 v0, 0x0

    :goto_1
    array-length v1, p1

    if-ge v0, v1, :cond_15

    array-length v1, p1

    sub-int/2addr v1, v0

    invoke-virtual {p0, p1, v0, v1}, Lvd/e;->read([BII)I

    move-result v1

    const/4 v2, -0x1

    if-eq v1, v2, :cond_f

    add-int/2addr v0, v1

    goto :goto_1

    :cond_f
    new-instance p1, Ljava/io/EOFException;

    invoke-direct {p1}, Ljava/io/EOFException;-><init>()V

    throw p1

    :cond_15
    return-void
.end method

.method public final readHexadecimalUnsignedLong()J
    .registers 16
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/EOFException;
        }
    .end annotation

    iget-wide v0, p0, Lvd/e;->b:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-eqz v4, :cond_91

    const/4 v0, 0x0

    move-wide v4, v2

    const/4 v1, 0x0

    :cond_b
    iget-object v6, p0, Lvd/e;->a:Lvd/d0;

    iget-object v7, v6, Lvd/d0;->a:[B

    iget v8, v6, Lvd/d0;->b:I

    iget v9, v6, Lvd/d0;->c:I

    :goto_13
    if-ge v8, v9, :cond_76

    aget-byte v10, v7, v8

    const/16 v11, 0x30

    if-lt v10, v11, :cond_22

    const/16 v11, 0x39

    if-gt v10, v11, :cond_22

    add-int/lit8 v11, v10, -0x30

    goto :goto_37

    :cond_22
    const/16 v11, 0x61

    if-lt v10, v11, :cond_2d

    const/16 v11, 0x66

    if-gt v10, v11, :cond_2d

    add-int/lit8 v11, v10, -0x57

    goto :goto_37

    :cond_2d
    const/16 v11, 0x41

    if-lt v10, v11, :cond_62

    const/16 v11, 0x46

    if-gt v10, v11, :cond_62

    add-int/lit8 v11, v10, -0x37

    :goto_37
    const-wide/high16 v12, -0x1000000000000000L    # -3.105036184601418E231

    and-long/2addr v12, v4

    cmp-long v14, v12, v2

    if-nez v14, :cond_47

    const/4 v10, 0x4

    shl-long/2addr v4, v10

    int-to-long v10, v11

    or-long/2addr v4, v10

    add-int/lit8 v8, v8, 0x1

    add-int/lit8 v0, v0, 0x1

    goto :goto_13

    :cond_47
    new-instance v0, Lvd/e;

    invoke-direct {v0}, Lvd/e;-><init>()V

    invoke-virtual {v0, v4, v5}, Lvd/e;->u(J)V

    invoke-virtual {v0, v10}, Lvd/e;->r(I)V

    new-instance v1, Ljava/lang/NumberFormatException;

    invoke-virtual {v0}, Lvd/e;->readUtf8()Ljava/lang/String;

    move-result-object v0

    const-string v2, "Number too large: "

    invoke-virtual {v2, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/NumberFormatException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_62
    if-eqz v0, :cond_66

    const/4 v1, 0x1

    goto :goto_76

    :cond_66
    new-instance v0, Ljava/lang/NumberFormatException;

    invoke-static {v10}, Lvd/b;->c(B)Ljava/lang/String;

    move-result-object v1

    const-string v2, "Expected leading [0-9a-fA-F] character but was 0x"

    invoke-virtual {v2, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/NumberFormatException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_76
    :goto_76
    if-ne v8, v9, :cond_82

    invoke-virtual {v6}, Lvd/d0;->a()Lvd/d0;

    move-result-object v7

    iput-object v7, p0, Lvd/e;->a:Lvd/d0;

    invoke-static {v6}, Lvd/e0;->a(Lvd/d0;)V

    goto :goto_84

    :cond_82
    iput v8, v6, Lvd/d0;->b:I

    :goto_84
    if-nez v1, :cond_8a

    iget-object v6, p0, Lvd/e;->a:Lvd/d0;

    if-nez v6, :cond_b

    :cond_8a
    iget-wide v1, p0, Lvd/e;->b:J

    int-to-long v6, v0

    sub-long/2addr v1, v6

    iput-wide v1, p0, Lvd/e;->b:J

    return-wide v4

    :cond_91
    new-instance v0, Ljava/io/EOFException;

    invoke-direct {v0}, Ljava/io/EOFException;-><init>()V

    throw v0
.end method

.method public final readInt()I
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/EOFException;
        }
    .end annotation

    iget-wide v0, p0, Lvd/e;->b:J

    const-wide/16 v2, 0x4

    cmp-long v4, v0, v2

    if-ltz v4, :cond_6c

    iget-object v4, p0, Lvd/e;->a:Lvd/d0;

    iget v5, v4, Lvd/d0;->b:I

    iget v6, v4, Lvd/d0;->c:I

    sub-int v7, v6, v5

    int-to-long v7, v7

    cmp-long v9, v7, v2

    if-gez v9, :cond_37

    invoke-virtual {p0}, Lvd/e;->readByte()B

    move-result v0

    and-int/lit16 v0, v0, 0xff

    shl-int/lit8 v0, v0, 0x18

    invoke-virtual {p0}, Lvd/e;->readByte()B

    move-result v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x10

    or-int/2addr v0, v1

    invoke-virtual {p0}, Lvd/e;->readByte()B

    move-result v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr v0, v1

    invoke-virtual {p0}, Lvd/e;->readByte()B

    move-result v1

    and-int/lit16 v1, v1, 0xff

    or-int/2addr v0, v1

    return v0

    :cond_37
    iget-object v7, v4, Lvd/d0;->a:[B

    add-int/lit8 v8, v5, 0x1

    aget-byte v9, v7, v5

    and-int/lit16 v9, v9, 0xff

    shl-int/lit8 v9, v9, 0x18

    add-int/lit8 v10, v5, 0x2

    aget-byte v8, v7, v8

    and-int/lit16 v8, v8, 0xff

    shl-int/lit8 v8, v8, 0x10

    or-int/2addr v8, v9

    add-int/lit8 v9, v5, 0x3

    aget-byte v10, v7, v10

    and-int/lit16 v10, v10, 0xff

    shl-int/lit8 v10, v10, 0x8

    or-int/2addr v8, v10

    add-int/lit8 v5, v5, 0x4

    aget-byte v7, v7, v9

    and-int/lit16 v7, v7, 0xff

    or-int/2addr v7, v8

    sub-long/2addr v0, v2

    iput-wide v0, p0, Lvd/e;->b:J

    if-ne v5, v6, :cond_69

    invoke-virtual {v4}, Lvd/d0;->a()Lvd/d0;

    move-result-object v0

    iput-object v0, p0, Lvd/e;->a:Lvd/d0;

    invoke-static {v4}, Lvd/e0;->a(Lvd/d0;)V

    return v7

    :cond_69
    iput v5, v4, Lvd/d0;->b:I

    return v7

    :cond_6c
    new-instance v0, Ljava/io/EOFException;

    invoke-direct {v0}, Ljava/io/EOFException;-><init>()V

    throw v0
.end method

.method public final readIntLe()I
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/EOFException;
        }
    .end annotation

    invoke-virtual {p0}, Lvd/e;->readInt()I

    move-result v0

    sget-object v1, Lvd/b;->a:Lvd/e$a;

    const/high16 v1, -0x1000000

    and-int/2addr v1, v0

    ushr-int/lit8 v1, v1, 0x18

    const/high16 v2, 0xff0000

    and-int/2addr v2, v0

    ushr-int/lit8 v2, v2, 0x8

    or-int/2addr v1, v2

    const v2, 0xff00

    and-int/2addr v2, v0

    shl-int/lit8 v2, v2, 0x8

    or-int/2addr v1, v2

    and-int/lit16 v0, v0, 0xff

    shl-int/lit8 v0, v0, 0x18

    or-int/2addr v0, v1

    return v0
.end method

.method public final readLong()J
    .registers 19
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/EOFException;
        }
    .end annotation

    move-object/from16 v0, p0

    iget-wide v1, v0, Lvd/e;->b:J

    const-wide/16 v3, 0x8

    cmp-long v5, v1, v3

    if-ltz v5, :cond_93

    iget-object v5, v0, Lvd/e;->a:Lvd/d0;

    iget v6, v5, Lvd/d0;->b:I

    iget v7, v5, Lvd/d0;->c:I

    sub-int v8, v7, v6

    int-to-long v8, v8

    const/16 v10, 0x20

    cmp-long v11, v8, v3

    if-gez v11, :cond_2d

    invoke-virtual {v0}, Lvd/e;->readInt()I

    move-result v1

    int-to-long v1, v1

    const-wide v3, 0xffffffffL

    and-long/2addr v1, v3

    shl-long/2addr v1, v10

    invoke-virtual {v0}, Lvd/e;->readInt()I

    move-result v5

    int-to-long v5, v5

    and-long/2addr v3, v5

    or-long/2addr v1, v3

    return-wide v1

    :cond_2d
    iget-object v8, v5, Lvd/d0;->a:[B

    add-int/lit8 v9, v6, 0x1

    aget-byte v11, v8, v6

    int-to-long v11, v11

    const-wide/16 v13, 0xff

    and-long/2addr v11, v13

    const/16 v15, 0x38

    shl-long/2addr v11, v15

    add-int/lit8 v15, v6, 0x2

    aget-byte v9, v8, v9

    move-wide/from16 v16, v3

    int-to-long v3, v9

    and-long/2addr v3, v13

    const/16 v9, 0x30

    shl-long/2addr v3, v9

    or-long/2addr v3, v11

    add-int/lit8 v9, v6, 0x3

    aget-byte v11, v8, v15

    int-to-long v11, v11

    and-long/2addr v11, v13

    const/16 v15, 0x28

    shl-long/2addr v11, v15

    or-long/2addr v3, v11

    add-int/lit8 v11, v6, 0x4

    aget-byte v9, v8, v9

    move v15, v11

    const/16 v12, 0x20

    int-to-long v10, v9

    and-long/2addr v10, v13

    shl-long v9, v10, v12

    or-long/2addr v3, v9

    add-int/lit8 v9, v6, 0x5

    aget-byte v10, v8, v15

    int-to-long v10, v10

    and-long/2addr v10, v13

    const/16 v12, 0x18

    shl-long/2addr v10, v12

    or-long/2addr v3, v10

    add-int/lit8 v10, v6, 0x6

    aget-byte v9, v8, v9

    int-to-long v11, v9

    and-long/2addr v11, v13

    const/16 v9, 0x10

    shl-long/2addr v11, v9

    or-long/2addr v3, v11

    add-int/lit8 v9, v6, 0x7

    aget-byte v10, v8, v10

    int-to-long v10, v10

    and-long/2addr v10, v13

    const/16 v12, 0x8

    shl-long/2addr v10, v12

    or-long/2addr v3, v10

    add-int/2addr v6, v12

    aget-byte v8, v8, v9

    int-to-long v8, v8

    and-long/2addr v8, v13

    or-long/2addr v3, v8

    sub-long v1, v1, v16

    iput-wide v1, v0, Lvd/e;->b:J

    if-ne v6, v7, :cond_90

    invoke-virtual {v5}, Lvd/d0;->a()Lvd/d0;

    move-result-object v1

    iput-object v1, v0, Lvd/e;->a:Lvd/d0;

    invoke-static {v5}, Lvd/e0;->a(Lvd/d0;)V

    return-wide v3

    :cond_90
    iput v6, v5, Lvd/d0;->b:I

    return-wide v3

    :cond_93
    new-instance v1, Ljava/io/EOFException;

    invoke-direct {v1}, Ljava/io/EOFException;-><init>()V

    throw v1
.end method

.method public final readShort()S
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/EOFException;
        }
    .end annotation

    iget-wide v0, p0, Lvd/e;->b:J

    const-wide/16 v2, 0x2

    cmp-long v4, v0, v2

    if-ltz v4, :cond_47

    iget-object v4, p0, Lvd/e;->a:Lvd/d0;

    iget v5, v4, Lvd/d0;->b:I

    iget v6, v4, Lvd/d0;->c:I

    sub-int v7, v6, v5

    const/4 v8, 0x2

    if-ge v7, v8, :cond_24

    invoke-virtual {p0}, Lvd/e;->readByte()B

    move-result v0

    and-int/lit16 v0, v0, 0xff

    shl-int/lit8 v0, v0, 0x8

    invoke-virtual {p0}, Lvd/e;->readByte()B

    move-result v1

    and-int/lit16 v1, v1, 0xff

    or-int/2addr v0, v1

    int-to-short v0, v0

    return v0

    :cond_24
    iget-object v7, v4, Lvd/d0;->a:[B

    add-int/lit8 v9, v5, 0x1

    aget-byte v10, v7, v5

    and-int/lit16 v10, v10, 0xff

    shl-int/lit8 v10, v10, 0x8

    add-int/2addr v5, v8

    aget-byte v7, v7, v9

    and-int/lit16 v7, v7, 0xff

    or-int/2addr v7, v10

    sub-long/2addr v0, v2

    iput-wide v0, p0, Lvd/e;->b:J

    if-ne v5, v6, :cond_43

    invoke-virtual {v4}, Lvd/d0;->a()Lvd/d0;

    move-result-object v0

    iput-object v0, p0, Lvd/e;->a:Lvd/d0;

    invoke-static {v4}, Lvd/e0;->a(Lvd/d0;)V

    goto :goto_45

    :cond_43
    iput v5, v4, Lvd/d0;->b:I

    :goto_45
    int-to-short v0, v7

    return v0

    :cond_47
    new-instance v0, Ljava/io/EOFException;

    invoke-direct {v0}, Ljava/io/EOFException;-><init>()V

    throw v0
.end method

.method public final readShortLe()S
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/EOFException;
        }
    .end annotation

    invoke-virtual {p0}, Lvd/e;->readShort()S

    move-result v0

    sget-object v1, Lvd/b;->a:Lvd/e$a;

    const v1, 0xff00

    and-int/2addr v1, v0

    ushr-int/lit8 v1, v1, 0x8

    and-int/lit16 v0, v0, 0xff

    shl-int/lit8 v0, v0, 0x8

    or-int/2addr v0, v1

    int-to-short v0, v0

    return v0
.end method

.method public final readString(JLjava/nio/charset/Charset;)Ljava/lang/String;
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/EOFException;
        }
    .end annotation

    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-ltz v2, :cond_55

    const-wide/32 v0, 0x7fffffff

    cmp-long v3, p1, v0

    if-gtz v3, :cond_55

    iget-wide v0, p0, Lvd/e;->b:J

    cmp-long v3, v0, p1

    if-ltz v3, :cond_4f

    if-nez v2, :cond_18

    const-string p1, ""

    return-object p1

    :cond_18
    iget-object v0, p0, Lvd/e;->a:Lvd/d0;

    iget v1, v0, Lvd/d0;->b:I

    int-to-long v2, v1

    add-long/2addr v2, p1

    iget v4, v0, Lvd/d0;->c:I

    int-to-long v4, v4

    cmp-long v6, v2, v4

    if-lez v6, :cond_2f

    new-instance v0, Ljava/lang/String;

    invoke-virtual {p0, p1, p2}, Lvd/e;->readByteArray(J)[B

    move-result-object p1

    invoke-direct {v0, p1, p3}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    return-object v0

    :cond_2f
    new-instance v2, Ljava/lang/String;

    iget-object v3, v0, Lvd/d0;->a:[B

    long-to-int v4, p1

    invoke-direct {v2, v3, v1, v4, p3}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    iget p3, v0, Lvd/d0;->b:I

    add-int/2addr p3, v4

    iput p3, v0, Lvd/d0;->b:I

    iget-wide v3, p0, Lvd/e;->b:J

    sub-long/2addr v3, p1

    iput-wide v3, p0, Lvd/e;->b:J

    iget p1, v0, Lvd/d0;->c:I

    if-ne p3, p1, :cond_4e

    invoke-virtual {v0}, Lvd/d0;->a()Lvd/d0;

    move-result-object p1

    iput-object p1, p0, Lvd/e;->a:Lvd/d0;

    invoke-static {v0}, Lvd/e0;->a(Lvd/d0;)V

    :cond_4e
    return-object v2

    :cond_4f
    new-instance p1, Ljava/io/EOFException;

    invoke-direct {p1}, Ljava/io/EOFException;-><init>()V

    throw p1

    :cond_55
    const-string p3, "byteCount: "

    invoke-static {p1, p2, p3}, Landroidx/appcompat/view/menu/r;->g(JLjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/IllegalArgumentException;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p2
.end method

.method public final readString(Ljava/nio/charset/Charset;)Ljava/lang/String;
    .registers 4

    iget-wide v0, p0, Lvd/e;->b:J

    invoke-virtual {p0, v0, v1, p1}, Lvd/e;->readString(JLjava/nio/charset/Charset;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public final readUtf8()Ljava/lang/String;
    .registers 4

    iget-wide v0, p0, Lvd/e;->b:J

    sget-object v2, Lxc/a;->b:Ljava/nio/charset/Charset;

    invoke-virtual {p0, v0, v1, v2}, Lvd/e;->readString(JLjava/nio/charset/Charset;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final readUtf8CodePoint()I
    .registers 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/EOFException;
        }
    .end annotation

    iget-wide v0, p0, Lvd/e;->b:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-eqz v4, :cond_a3

    invoke-virtual {p0, v2, v3}, Lvd/e;->i(J)B

    move-result v0

    and-int/lit16 v1, v0, 0x80

    const/4 v2, 0x1

    const/16 v3, 0x80

    const v4, 0xfffd

    if-nez v1, :cond_1c

    and-int/lit8 v1, v0, 0x7f

    const/4 v5, 0x0

    const/4 v5, 0x1

    const/4 v6, 0x0

    goto :goto_3f

    :cond_1c
    and-int/lit16 v1, v0, 0xe0

    const/16 v5, 0xc0

    if-ne v1, v5, :cond_28

    and-int/lit8 v1, v0, 0x1f

    const/4 v5, 0x2

    const/16 v6, 0x80

    goto :goto_3f

    :cond_28
    and-int/lit16 v1, v0, 0xf0

    const/16 v5, 0xe0

    if-ne v1, v5, :cond_34

    and-int/lit8 v1, v0, 0xf

    const/4 v5, 0x3

    const/16 v6, 0x800

    goto :goto_3f

    :cond_34
    and-int/lit16 v1, v0, 0xf8

    const/16 v5, 0xf0

    if-ne v1, v5, :cond_9d

    and-int/lit8 v1, v0, 0x7

    const/4 v5, 0x4

    const/high16 v6, 0x10000

    :goto_3f
    iget-wide v7, p0, Lvd/e;->b:J

    int-to-long v9, v5

    cmp-long v11, v7, v9

    if-ltz v11, :cond_75

    :goto_46
    if-ge v2, v5, :cond_5d

    int-to-long v7, v2

    invoke-virtual {p0, v7, v8}, Lvd/e;->i(J)B

    move-result v0

    and-int/lit16 v11, v0, 0xc0

    if-ne v11, v3, :cond_59

    shl-int/lit8 v1, v1, 0x6

    and-int/lit8 v0, v0, 0x3f

    or-int/2addr v1, v0

    add-int/lit8 v2, v2, 0x1

    goto :goto_46

    :cond_59
    invoke-virtual {p0, v7, v8}, Lvd/e;->skip(J)V

    return v4

    :cond_5d
    invoke-virtual {p0, v9, v10}, Lvd/e;->skip(J)V

    const v0, 0x10ffff

    if-le v1, v0, :cond_66

    return v4

    :cond_66
    const v0, 0xd800

    if-gt v0, v1, :cond_71

    const v0, 0xe000

    if-ge v1, v0, :cond_71

    return v4

    :cond_71
    if-ge v1, v6, :cond_74

    return v4

    :cond_74
    return v1

    :cond_75
    new-instance v1, Ljava/io/EOFException;

    const-string v2, "size < "

    const-string v3, ": "

    invoke-static {v5, v2, v3}, Landroidx/appcompat/widget/p;->b(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-wide v3, p0, Lvd/e;->b:J

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v3, " (to read code point prefixed 0x"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v0}, Lvd/b;->c(B)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v0, 0x29

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/io/EOFException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_9d
    const-wide/16 v0, 0x1

    invoke-virtual {p0, v0, v1}, Lvd/e;->skip(J)V

    return v4

    :cond_a3
    new-instance v0, Ljava/io/EOFException;

    invoke-direct {v0}, Ljava/io/EOFException;-><init>()V

    throw v0
.end method

.method public final readUtf8LineStrict()Ljava/lang/String;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/EOFException;
        }
    .end annotation

    const-wide v0, 0x7fffffffffffffffL

    invoke-virtual {p0, v0, v1}, Lvd/e;->readUtf8LineStrict(J)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final readUtf8LineStrict(J)Ljava/lang/String;
    .registers 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/EOFException;
        }
    .end annotation

    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-ltz v2, :cond_8c

    const-wide/16 v6, 0x1

    const-wide v0, 0x7fffffffffffffffL

    cmp-long v2, p1, v0

    if-nez v2, :cond_13

    :goto_11
    move-wide v4, v0

    goto :goto_16

    :cond_13
    add-long v0, p1, v6

    goto :goto_11

    :goto_16
    const/16 v1, 0xa

    const-wide/16 v2, 0x0

    move-object v0, p0

    invoke-virtual/range {v0 .. v5}, Lvd/e;->indexOf(BJJ)J

    move-result-wide v1

    const-wide/16 v8, -0x1

    cmp-long v3, v1, v8

    if-eqz v3, :cond_2a

    invoke-static {p0, v1, v2}, Lwd/a;->b(Lvd/e;J)Ljava/lang/String;

    move-result-object v1

    return-object v1

    :cond_2a
    iget-wide v1, p0, Lvd/e;->b:J

    cmp-long v3, v4, v1

    if-gez v3, :cond_47

    sub-long v1, v4, v6

    invoke-virtual {p0, v1, v2}, Lvd/e;->i(J)B

    move-result v1

    const/16 v2, 0xd

    if-ne v1, v2, :cond_47

    invoke-virtual {p0, v4, v5}, Lvd/e;->i(J)B

    move-result v1

    const/16 v2, 0xa

    if-ne v1, v2, :cond_47

    invoke-static {p0, v4, v5}, Lwd/a;->b(Lvd/e;J)Ljava/lang/String;

    move-result-object v1

    return-object v1

    :cond_47
    new-instance v3, Lvd/e;

    invoke-direct {v3}, Lvd/e;-><init>()V

    iget-wide v1, p0, Lvd/e;->b:J

    const/16 v4, 0x20

    int-to-long v4, v4

    invoke-static {v4, v5, v1, v2}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v4

    const-wide/16 v1, 0x0

    move-object v0, p0

    invoke-virtual/range {v0 .. v5}, Lvd/e;->h(JLvd/e;J)V

    new-instance v1, Ljava/io/EOFException;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "\\n not found: limit="

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v4, p0, Lvd/e;->b:J

    invoke-static {v4, v5, p1, p2}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v4

    invoke-virtual {v2, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v4, " content="

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v4, v3, Lvd/e;->b:J

    invoke-virtual {v3, v4, v5}, Lvd/e;->readByteString(J)Lvd/h;

    move-result-object v3

    invoke-virtual {v3}, Lvd/h;->q()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v3, 0x2026

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/EOFException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_8c
    const-string v1, "limit < 0: "

    invoke-static {p1, p2, v1}, Landroidx/appcompat/view/menu/r;->g(JLjava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/IllegalArgumentException;

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v2, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v2
.end method

.method public final request(J)Z
    .registers 6

    iget-wide v0, p0, Lvd/e;->b:J

    cmp-long v2, v0, p1

    if-ltz v2, :cond_8

    const/4 p1, 0x1

    return p1

    :cond_8
    const/4 p1, 0x0

    return p1
.end method

.method public final require(J)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/EOFException;
        }
    .end annotation

    iget-wide v0, p0, Lvd/e;->b:J

    cmp-long v2, v0, p1

    if-ltz v2, :cond_7

    return-void

    :cond_7
    new-instance p1, Ljava/io/EOFException;

    invoke-direct {p1}, Ljava/io/EOFException;-><init>()V

    throw p1
.end method

.method public final s(J)V
    .registers 15

    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-nez v2, :cond_c

    const/16 p1, 0x30

    invoke-virtual {p0, p1}, Lvd/e;->r(I)V

    return-void

    :cond_c
    const/4 v3, 0x0

    const/4 v4, 0x1

    if-gez v2, :cond_1e

    neg-long p1, p1

    cmp-long v2, p1, v0

    if-gez v2, :cond_1d

    const-string p1, "-9223372036854775808"

    const/16 p2, 0x14

    invoke-virtual {p0, v3, p2, p1}, Lvd/e;->D(IILjava/lang/String;)V

    return-void

    :cond_1d
    const/4 v3, 0x1

    :cond_1e
    const-wide/32 v5, 0x5f5e100

    const/16 v2, 0xa

    cmp-long v7, p1, v5

    if-gez v7, :cond_6c

    const-wide/16 v5, 0x2710

    cmp-long v7, p1, v5

    if-gez v7, :cond_4a

    const-wide/16 v5, 0x64

    cmp-long v7, p1, v5

    if-gez v7, :cond_3e

    const-wide/16 v5, 0xa

    cmp-long v7, p1, v5

    if-gez v7, :cond_3b

    goto/16 :goto_e4

    :cond_3b
    const/4 v4, 0x2

    goto/16 :goto_e4

    :cond_3e
    const-wide/16 v4, 0x3e8

    cmp-long v6, p1, v4

    if-gez v6, :cond_47

    const/4 v4, 0x3

    goto/16 :goto_e4

    :cond_47
    const/4 v4, 0x4

    goto/16 :goto_e4

    :cond_4a
    const-wide/32 v4, 0xf4240

    cmp-long v6, p1, v4

    if-gez v6, :cond_5e

    const-wide/32 v4, 0x186a0

    cmp-long v6, p1, v4

    if-gez v6, :cond_5b

    const/4 v4, 0x5

    goto/16 :goto_e4

    :cond_5b
    const/4 v4, 0x6

    goto/16 :goto_e4

    :cond_5e
    const-wide/32 v4, 0x989680

    cmp-long v6, p1, v4

    if-gez v6, :cond_68

    const/4 v4, 0x7

    goto/16 :goto_e4

    :cond_68
    const/16 v4, 0x8

    goto/16 :goto_e4

    :cond_6c
    const-wide v4, 0xe8d4a51000L

    cmp-long v6, p1, v4

    if-gez v6, :cond_9a

    const-wide v4, 0x2540be400L

    cmp-long v6, p1, v4

    if-gez v6, :cond_8b

    const-wide/32 v4, 0x3b9aca00

    cmp-long v6, p1, v4

    if-gez v6, :cond_88

    const/16 v4, 0x9

    goto :goto_e4

    :cond_88
    const/16 v4, 0xa

    goto :goto_e4

    :cond_8b
    const-wide v4, 0x174876e800L

    cmp-long v6, p1, v4

    if-gez v6, :cond_97

    const/16 v4, 0xb

    goto :goto_e4

    :cond_97
    const/16 v4, 0xc

    goto :goto_e4

    :cond_9a
    const-wide v4, 0x38d7ea4c68000L

    cmp-long v6, p1, v4

    if-gez v6, :cond_be

    const-wide v4, 0x9184e72a000L

    cmp-long v6, p1, v4

    if-gez v6, :cond_af

    const/16 v4, 0xd

    goto :goto_e4

    :cond_af
    const-wide v4, 0x5af3107a4000L

    cmp-long v6, p1, v4

    if-gez v6, :cond_bb

    const/16 v4, 0xe

    goto :goto_e4

    :cond_bb
    const/16 v4, 0xf

    goto :goto_e4

    :cond_be
    const-wide v4, 0x16345785d8a0000L

    cmp-long v6, p1, v4

    if-gez v6, :cond_d6

    const-wide v4, 0x2386f26fc10000L

    cmp-long v6, p1, v4

    if-gez v6, :cond_d3

    const/16 v4, 0x10

    goto :goto_e4

    :cond_d3
    const/16 v4, 0x11

    goto :goto_e4

    :cond_d6
    const-wide v4, 0xde0b6b3a7640000L

    cmp-long v6, p1, v4

    if-gez v6, :cond_e2

    const/16 v4, 0x12

    goto :goto_e4

    :cond_e2
    const/16 v4, 0x13

    :goto_e4
    if-eqz v3, :cond_e8

    add-int/lit8 v4, v4, 0x1

    :cond_e8
    invoke-virtual {p0, v4}, Lvd/e;->p(I)Lvd/d0;

    move-result-object v5

    iget-object v6, v5, Lvd/d0;->a:[B

    iget v7, v5, Lvd/d0;->c:I

    add-int/2addr v7, v4

    :goto_f1
    cmp-long v8, p1, v0

    if-eqz v8, :cond_103

    int-to-long v8, v2

    rem-long v10, p1, v8

    long-to-int v11, v10

    add-int/lit8 v7, v7, -0x1

    sget-object v10, Lwd/a;->a:[B

    aget-byte v10, v10, v11

    aput-byte v10, v6, v7

    div-long/2addr p1, v8

    goto :goto_f1

    :cond_103
    if-eqz v3, :cond_10b

    add-int/lit8 v7, v7, -0x1

    const/16 p1, 0x2d

    aput-byte p1, v6, v7

    :cond_10b
    iget p1, v5, Lvd/d0;->c:I

    add-int/2addr p1, v4

    iput p1, v5, Lvd/d0;->c:I

    iget-wide p1, p0, Lvd/e;->b:J

    int-to-long v0, v4

    add-long/2addr p1, v0

    iput-wide p1, p0, Lvd/e;->b:J

    return-void
.end method

.method public final skip(J)V
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/EOFException;
        }
    .end annotation

    :cond_0
    :goto_0
    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-lez v2, :cond_35

    iget-object v0, p0, Lvd/e;->a:Lvd/d0;

    if-eqz v0, :cond_2f

    iget v1, v0, Lvd/d0;->c:I

    iget v2, v0, Lvd/d0;->b:I

    sub-int/2addr v1, v2

    int-to-long v1, v1

    invoke-static {p1, p2, v1, v2}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v1

    long-to-int v2, v1

    iget-wide v3, p0, Lvd/e;->b:J

    int-to-long v5, v2

    sub-long/2addr v3, v5

    iput-wide v3, p0, Lvd/e;->b:J

    sub-long/2addr p1, v5

    iget v1, v0, Lvd/d0;->b:I

    add-int/2addr v1, v2

    iput v1, v0, Lvd/d0;->b:I

    iget v2, v0, Lvd/d0;->c:I

    if-ne v1, v2, :cond_0

    invoke-virtual {v0}, Lvd/d0;->a()Lvd/d0;

    move-result-object v1

    iput-object v1, p0, Lvd/e;->a:Lvd/d0;

    invoke-static {v0}, Lvd/e0;->a(Lvd/d0;)V

    goto :goto_0

    :cond_2f
    new-instance p1, Ljava/io/EOFException;

    invoke-direct {p1}, Ljava/io/EOFException;-><init>()V

    throw p1

    :cond_35
    return-void
.end method

.method public final timeout()Lvd/j0;
    .registers 2

    sget-object v0, Lvd/j0;->NONE:Lvd/j0;

    return-object v0
.end method

.method public final toString()Ljava/lang/String;
    .registers 6

    iget-wide v0, p0, Lvd/e;->b:J

    const-wide/32 v2, 0x7fffffff

    cmp-long v4, v0, v2

    if-gtz v4, :cond_13

    long-to-int v1, v0

    invoke-virtual {p0, v1}, Lvd/e;->m(I)Lvd/h;

    move-result-object v0

    invoke-virtual {v0}, Lvd/h;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_13
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "size > Int.MAX_VALUE: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v1, p0, Lvd/e;->b:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/IllegalStateException;

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public final u(J)V
    .registers 15

    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-nez v2, :cond_c

    const/16 p1, 0x30

    invoke-virtual {p0, p1}, Lvd/e;->r(I)V

    return-void

    :cond_c
    const/4 v0, 0x1

    ushr-long v1, p1, v0

    or-long/2addr v1, p1

    const/4 v3, 0x2

    ushr-long v4, v1, v3

    or-long/2addr v1, v4

    const/4 v4, 0x4

    ushr-long v5, v1, v4

    or-long/2addr v1, v5

    const/16 v5, 0x8

    ushr-long v6, v1, v5

    or-long/2addr v1, v6

    const/16 v6, 0x10

    ushr-long v7, v1, v6

    or-long/2addr v1, v7

    const/16 v7, 0x20

    ushr-long v8, v1, v7

    or-long/2addr v1, v8

    ushr-long v8, v1, v0

    const-wide v10, 0x5555555555555555L    # 1.1945305291614955E103

    and-long/2addr v8, v10

    sub-long/2addr v1, v8

    ushr-long v8, v1, v3

    const-wide v10, 0x3333333333333333L    # 4.667261458395856E-62

    and-long/2addr v8, v10

    and-long/2addr v1, v10

    add-long/2addr v8, v1

    ushr-long v1, v8, v4

    add-long/2addr v1, v8

    const-wide v8, 0xf0f0f0f0f0f0f0fL    # 3.815736827118017E-236

    and-long/2addr v1, v8

    ushr-long v8, v1, v5

    add-long/2addr v1, v8

    ushr-long v5, v1, v6

    add-long/2addr v1, v5

    const-wide/16 v5, 0x3f

    and-long v8, v1, v5

    ushr-long/2addr v1, v7

    and-long/2addr v1, v5

    add-long/2addr v8, v1

    const/4 v1, 0x3

    int-to-long v1, v1

    add-long/2addr v8, v1

    int-to-long v1, v4

    div-long/2addr v8, v1

    long-to-int v1, v8

    invoke-virtual {p0, v1}, Lvd/e;->p(I)Lvd/d0;

    move-result-object v2

    iget-object v3, v2, Lvd/d0;->a:[B

    iget v5, v2, Lvd/d0;->c:I

    add-int v6, v5, v1

    sub-int/2addr v6, v0

    :goto_61
    if-lt v6, v5, :cond_71

    sget-object v0, Lwd/a;->a:[B

    const-wide/16 v7, 0xf

    and-long/2addr v7, p1

    long-to-int v8, v7

    aget-byte v0, v0, v8

    aput-byte v0, v3, v6

    ushr-long/2addr p1, v4

    add-int/lit8 v6, v6, -0x1

    goto :goto_61

    :cond_71
    iget p1, v2, Lvd/d0;->c:I

    add-int/2addr p1, v1

    iput p1, v2, Lvd/d0;->c:I

    iget-wide p1, p0, Lvd/e;->b:J

    int-to-long v0, v1

    add-long/2addr p1, v0

    iput-wide p1, p0, Lvd/e;->b:J

    return-void
.end method

.method public final v(I)V
    .registers 9

    const/4 v0, 0x4

    invoke-virtual {p0, v0}, Lvd/e;->p(I)Lvd/d0;

    move-result-object v1

    iget-object v2, v1, Lvd/d0;->a:[B

    iget v3, v1, Lvd/d0;->c:I

    add-int/lit8 v4, v3, 0x1

    ushr-int/lit8 v5, p1, 0x18

    and-int/lit16 v5, v5, 0xff

    int-to-byte v5, v5

    aput-byte v5, v2, v3

    add-int/lit8 v5, v3, 0x2

    ushr-int/lit8 v6, p1, 0x10

    and-int/lit16 v6, v6, 0xff

    int-to-byte v6, v6

    aput-byte v6, v2, v4

    add-int/lit8 v4, v3, 0x3

    ushr-int/lit8 v6, p1, 0x8

    and-int/lit16 v6, v6, 0xff

    int-to-byte v6, v6

    aput-byte v6, v2, v5

    add-int/2addr v3, v0

    and-int/lit16 p1, p1, 0xff

    int-to-byte p1, p1

    aput-byte p1, v2, v4

    iput v3, v1, Lvd/d0;->c:I

    iget-wide v0, p0, Lvd/e;->b:J

    const-wide/16 v2, 0x4

    add-long/2addr v0, v2

    iput-wide v0, p0, Lvd/e;->b:J

    return-void
.end method

.method public final w(J)V
    .registers 14

    const/16 v0, 0x8

    invoke-virtual {p0, v0}, Lvd/e;->p(I)Lvd/d0;

    move-result-object v1

    iget-object v2, v1, Lvd/d0;->a:[B

    iget v3, v1, Lvd/d0;->c:I

    add-int/lit8 v4, v3, 0x1

    const/16 v5, 0x38

    ushr-long v5, p1, v5

    const-wide/16 v7, 0xff

    and-long/2addr v5, v7

    long-to-int v6, v5

    int-to-byte v5, v6

    aput-byte v5, v2, v3

    add-int/lit8 v5, v3, 0x2

    const/16 v6, 0x30

    ushr-long v9, p1, v6

    and-long/2addr v9, v7

    long-to-int v6, v9

    int-to-byte v6, v6

    aput-byte v6, v2, v4

    add-int/lit8 v4, v3, 0x3

    const/16 v6, 0x28

    ushr-long v9, p1, v6

    and-long/2addr v9, v7

    long-to-int v6, v9

    int-to-byte v6, v6

    aput-byte v6, v2, v5

    add-int/lit8 v5, v3, 0x4

    const/16 v6, 0x20

    ushr-long v9, p1, v6

    and-long/2addr v9, v7

    long-to-int v6, v9

    int-to-byte v6, v6

    aput-byte v6, v2, v4

    add-int/lit8 v4, v3, 0x5

    const/16 v6, 0x18

    ushr-long v9, p1, v6

    and-long/2addr v9, v7

    long-to-int v6, v9

    int-to-byte v6, v6

    aput-byte v6, v2, v5

    add-int/lit8 v5, v3, 0x6

    const/16 v6, 0x10

    ushr-long v9, p1, v6

    and-long/2addr v9, v7

    long-to-int v6, v9

    int-to-byte v6, v6

    aput-byte v6, v2, v4

    add-int/lit8 v4, v3, 0x7

    ushr-long v9, p1, v0

    and-long/2addr v9, v7

    long-to-int v6, v9

    int-to-byte v6, v6

    aput-byte v6, v2, v5

    add-int/2addr v3, v0

    and-long/2addr p1, v7

    long-to-int p2, p1

    int-to-byte p1, p2

    aput-byte p1, v2, v4

    iput v3, v1, Lvd/d0;->c:I

    iget-wide p1, p0, Lvd/e;->b:J

    const-wide/16 v0, 0x8

    add-long/2addr p1, v0

    iput-wide p1, p0, Lvd/e;->b:J

    return-void
.end method

.method public final write(Ljava/nio/ByteBuffer;)I
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p1}, Ljava/nio/Buffer;->remaining()I

    move-result v0

    move v1, v0

    :goto_5
    if-lez v1, :cond_22

    const/4 v2, 0x1

    invoke-virtual {p0, v2}, Lvd/e;->p(I)Lvd/d0;

    move-result-object v2

    iget v3, v2, Lvd/d0;->c:I

    rsub-int v3, v3, 0x2000

    invoke-static {v1, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    iget-object v4, v2, Lvd/d0;->a:[B

    iget v5, v2, Lvd/d0;->c:I

    invoke-virtual {p1, v4, v5, v3}, Ljava/nio/ByteBuffer;->get([BII)Ljava/nio/ByteBuffer;

    sub-int/2addr v1, v3

    iget v4, v2, Lvd/d0;->c:I

    add-int/2addr v4, v3

    iput v4, v2, Lvd/d0;->c:I

    goto :goto_5

    :cond_22
    iget-wide v1, p0, Lvd/e;->b:J

    int-to-long v3, v0

    add-long/2addr v1, v3

    iput-wide v1, p0, Lvd/e;->b:J

    return v0
.end method

.method public final write([B)Lvd/f;
    .registers 4

    const/4 v0, 0x0

    array-length v1, p1

    invoke-virtual {p0, p1, v0, v1}, Lvd/e;->write([BII)V

    return-object p0
.end method

.method public final write(Lvd/e;J)V
    .registers 13

    if-eq p1, p0, :cond_df

    iget-wide v0, p1, Lvd/e;->b:J

    const-wide/16 v2, 0x0

    move-wide v4, p2

    invoke-static/range {v0 .. v5}, Lvd/b;->b(JJJ)V

    :goto_a
    const-wide/16 v0, 0x0

    cmp-long v2, p2, v0

    if-lez v2, :cond_de

    iget-object v0, p1, Lvd/e;->a:Lvd/d0;

    iget v1, v0, Lvd/d0;->c:I

    iget v2, v0, Lvd/d0;->b:I

    sub-int/2addr v1, v2

    int-to-long v2, v1

    const/4 v4, 0x0

    cmp-long v5, p2, v2

    if-gez v5, :cond_85

    iget-object v2, p0, Lvd/e;->a:Lvd/d0;

    if-eqz v2, :cond_24

    iget-object v2, v2, Lvd/d0;->g:Lvd/d0;

    goto :goto_25

    :cond_24
    const/4 v2, 0x0

    :goto_25
    if-eqz v2, :cond_4e

    iget-boolean v3, v2, Lvd/d0;->e:Z

    if-eqz v3, :cond_4e

    iget v3, v2, Lvd/d0;->c:I

    int-to-long v5, v3

    add-long/2addr v5, p2

    iget-boolean v3, v2, Lvd/d0;->d:Z

    if-eqz v3, :cond_35

    const/4 v3, 0x0

    goto :goto_37

    :cond_35
    iget v3, v2, Lvd/d0;->b:I

    :goto_37
    int-to-long v7, v3

    sub-long/2addr v5, v7

    const-wide/16 v7, 0x2000

    cmp-long v3, v5, v7

    if-gtz v3, :cond_4e

    long-to-int v1, p2

    invoke-virtual {v0, v2, v1}, Lvd/d0;->d(Lvd/d0;I)V

    iget-wide v0, p1, Lvd/e;->b:J

    sub-long/2addr v0, p2

    iput-wide v0, p1, Lvd/e;->b:J

    iget-wide v0, p0, Lvd/e;->b:J

    add-long/2addr v0, p2

    iput-wide v0, p0, Lvd/e;->b:J

    return-void

    :cond_4e
    long-to-int v2, p2

    if-lez v2, :cond_7d

    if-gt v2, v1, :cond_7d

    const/16 v1, 0x400

    if-lt v2, v1, :cond_5c

    invoke-virtual {v0}, Lvd/d0;->c()Lvd/d0;

    move-result-object v1

    goto :goto_6b

    :cond_5c
    invoke-static {}, Lvd/e0;->b()Lvd/d0;

    move-result-object v1

    iget-object v3, v0, Lvd/d0;->a:[B

    iget-object v5, v1, Lvd/d0;->a:[B

    iget v6, v0, Lvd/d0;->b:I

    add-int v7, v6, v2

    invoke-static {v3, v6, v5, v7}, La8/d;->e([BI[BI)V

    :goto_6b
    iget v3, v1, Lvd/d0;->b:I

    add-int/2addr v3, v2

    iput v3, v1, Lvd/d0;->c:I

    iget v3, v0, Lvd/d0;->b:I

    add-int/2addr v3, v2

    iput v3, v0, Lvd/d0;->b:I

    iget-object v0, v0, Lvd/d0;->g:Lvd/d0;

    invoke-virtual {v0, v1}, Lvd/d0;->b(Lvd/d0;)V

    iput-object v1, p1, Lvd/e;->a:Lvd/d0;

    goto :goto_85

    :cond_7d
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "byteCount out of range"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_85
    :goto_85
    iget-object v0, p1, Lvd/e;->a:Lvd/d0;

    iget v1, v0, Lvd/d0;->c:I

    iget v2, v0, Lvd/d0;->b:I

    sub-int/2addr v1, v2

    int-to-long v1, v1

    invoke-virtual {v0}, Lvd/d0;->a()Lvd/d0;

    move-result-object v3

    iput-object v3, p1, Lvd/e;->a:Lvd/d0;

    iget-object v3, p0, Lvd/e;->a:Lvd/d0;

    if-nez v3, :cond_9e

    iput-object v0, p0, Lvd/e;->a:Lvd/d0;

    iput-object v0, v0, Lvd/d0;->g:Lvd/d0;

    iput-object v0, v0, Lvd/d0;->f:Lvd/d0;

    goto :goto_c9

    :cond_9e
    iget-object v3, v3, Lvd/d0;->g:Lvd/d0;

    invoke-virtual {v3, v0}, Lvd/d0;->b(Lvd/d0;)V

    iget-object v3, v0, Lvd/d0;->g:Lvd/d0;

    if-eq v3, v0, :cond_d6

    iget-boolean v5, v3, Lvd/d0;->e:Z

    if-nez v5, :cond_ac

    goto :goto_c9

    :cond_ac
    iget v5, v0, Lvd/d0;->c:I

    iget v6, v0, Lvd/d0;->b:I

    sub-int/2addr v5, v6

    iget v6, v3, Lvd/d0;->c:I

    rsub-int v6, v6, 0x2000

    iget-boolean v7, v3, Lvd/d0;->d:Z

    if-eqz v7, :cond_ba

    goto :goto_bc

    :cond_ba
    iget v4, v3, Lvd/d0;->b:I

    :goto_bc
    add-int/2addr v6, v4

    if-le v5, v6, :cond_c0

    goto :goto_c9

    :cond_c0
    invoke-virtual {v0, v3, v5}, Lvd/d0;->d(Lvd/d0;I)V

    invoke-virtual {v0}, Lvd/d0;->a()Lvd/d0;

    invoke-static {v0}, Lvd/e0;->a(Lvd/d0;)V

    :goto_c9
    iget-wide v3, p1, Lvd/e;->b:J

    sub-long/2addr v3, v1

    iput-wide v3, p1, Lvd/e;->b:J

    iget-wide v3, p0, Lvd/e;->b:J

    add-long/2addr v3, v1

    iput-wide v3, p0, Lvd/e;->b:J

    sub-long/2addr p2, v1

    goto/16 :goto_a

    :cond_d6
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "cannot compact"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_de
    return-void

    :cond_df
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "source == this"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final write([BII)V
    .registers 11

    array-length v0, p1

    int-to-long v1, v0

    int-to-long v3, p2

    int-to-long v5, p3

    invoke-static/range {v1 .. v6}, Lvd/b;->b(JJJ)V

    add-int/2addr p3, p2

    :goto_8
    if-ge p2, p3, :cond_29

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lvd/e;->p(I)Lvd/d0;

    move-result-object v0

    sub-int v1, p3, p2

    iget v2, v0, Lvd/d0;->c:I

    rsub-int v2, v2, 0x2000

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    iget-object v2, v0, Lvd/d0;->a:[B

    iget v3, v0, Lvd/d0;->c:I

    add-int v4, p2, v1

    invoke-static {p1, v3, p2, v2, v4}, La8/d;->c([BII[BI)V

    iget p2, v0, Lvd/d0;->c:I

    add-int/2addr p2, v1

    iput p2, v0, Lvd/d0;->c:I

    move p2, v4

    goto :goto_8

    :cond_29
    iget-wide p1, p0, Lvd/e;->b:J

    add-long/2addr p1, v5

    iput-wide p1, p0, Lvd/e;->b:J

    return-void
.end method

.method public final bridge synthetic writeByte(I)Lvd/f;
    .registers 2

    invoke-virtual {p0, p1}, Lvd/e;->r(I)V

    return-object p0
.end method

.method public final bridge synthetic writeDecimalLong(J)Lvd/f;
    .registers 3

    invoke-virtual {p0, p1, p2}, Lvd/e;->s(J)V

    return-object p0
.end method

.method public final bridge synthetic writeHexadecimalUnsignedLong(J)Lvd/f;
    .registers 3

    invoke-virtual {p0, p1, p2}, Lvd/e;->u(J)V

    return-object p0
.end method

.method public final bridge synthetic writeInt(I)Lvd/f;
    .registers 2

    invoke-virtual {p0, p1}, Lvd/e;->v(I)V

    return-object p0
.end method

.method public final bridge synthetic writeShort(I)Lvd/f;
    .registers 2

    invoke-virtual {p0, p1}, Lvd/e;->x(I)V

    return-object p0
.end method

.method public final bridge synthetic writeUtf8(Ljava/lang/String;)Lvd/f;
    .registers 2

    invoke-virtual {p0, p1}, Lvd/e;->F(Ljava/lang/String;)V

    return-object p0
.end method

.method public final x(I)V
    .registers 8

    const/4 v0, 0x2

    invoke-virtual {p0, v0}, Lvd/e;->p(I)Lvd/d0;

    move-result-object v1

    iget-object v2, v1, Lvd/d0;->a:[B

    iget v3, v1, Lvd/d0;->c:I

    add-int/lit8 v4, v3, 0x1

    ushr-int/lit8 v5, p1, 0x8

    and-int/lit16 v5, v5, 0xff

    int-to-byte v5, v5

    aput-byte v5, v2, v3

    add-int/2addr v3, v0

    and-int/lit16 p1, p1, 0xff

    int-to-byte p1, p1

    aput-byte p1, v2, v4

    iput v3, v1, Lvd/d0;->c:I

    iget-wide v0, p0, Lvd/e;->b:J

    const-wide/16 v2, 0x2

    add-long/2addr v0, v2

    iput-wide v0, p0, Lvd/e;->b:J

    return-void
.end method

.method public final z(Lvd/x;)I
    .registers 5

    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Lwd/a;->c(Lvd/e;Lvd/x;Z)I

    move-result v0

    const/4 v1, -0x1

    if-ne v0, v1, :cond_9

    return v1

    :cond_9
    iget-object p1, p1, Lvd/x;->a:[Lvd/h;

    aget-object p1, p1, v0

    invoke-virtual {p1}, Lvd/h;->p()I

    move-result p1

    int-to-long v1, p1

    invoke-virtual {p0, v1, v2}, Lvd/e;->skip(J)V

    return v0
.end method

###### Class vd.e.a (vd.e$a)
.class public final Lvd/e$a;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/io/Closeable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public a:Lvd/e;

.field public b:Z

.field public c:Lvd/d0;

.field public d:J

.field public e:[B

.field public f:I

.field public g:I


# direct methods
.method public constructor <init>()V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lvd/e$a;->d:J

    const/4 v0, -0x1

    iput v0, p0, Lvd/e$a;->f:I

    iput v0, p0, Lvd/e$a;->g:I

    return-void
.end method


# virtual methods
.method public final a(J)V
    .registers 17

    move-wide v0, p1

    iget-object v2, p0, Lvd/e$a;->a:Lvd/e;

    if-eqz v2, :cond_93

    iget-boolean v3, p0, Lvd/e$a;->b:Z

    if-eqz v3, :cond_8b

    iget-wide v3, v2, Lvd/e;->b:J

    const-wide/16 v5, 0x0

    cmp-long v7, v0, v3

    if-gtz v7, :cond_55

    cmp-long v7, v0, v5

    if-ltz v7, :cond_45

    sub-long/2addr v3, v0

    :goto_16
    cmp-long v7, v3, v5

    if-lez v7, :cond_38

    iget-object v7, v2, Lvd/e;->a:Lvd/d0;

    iget-object v7, v7, Lvd/d0;->g:Lvd/d0;

    iget v8, v7, Lvd/d0;->c:I

    iget v9, v7, Lvd/d0;->b:I

    sub-int v9, v8, v9

    int-to-long v9, v9

    cmp-long v11, v9, v3

    if-gtz v11, :cond_34

    invoke-virtual {v7}, Lvd/d0;->a()Lvd/d0;

    move-result-object v8

    iput-object v8, v2, Lvd/e;->a:Lvd/d0;

    invoke-static {v7}, Lvd/e0;->a(Lvd/d0;)V

    sub-long/2addr v3, v9

    goto :goto_16

    :cond_34
    long-to-int v4, v3

    sub-int/2addr v8, v4

    iput v8, v7, Lvd/d0;->c:I

    :cond_38
    const/4 v3, 0x0

    iput-object v3, p0, Lvd/e$a;->c:Lvd/d0;

    iput-wide v0, p0, Lvd/e$a;->d:J

    iput-object v3, p0, Lvd/e$a;->e:[B

    const/4 v3, -0x1

    iput v3, p0, Lvd/e$a;->f:I

    iput v3, p0, Lvd/e$a;->g:I

    goto :goto_88

    :cond_45
    const-string v2, "newSize < 0: "

    invoke-static {v0, v1, v2}, Landroidx/appcompat/view/menu/r;->g(JLjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/IllegalArgumentException;

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_55
    if-lez v7, :cond_88

    sub-long v7, v0, v3

    const/4 v9, 0x1

    const/4 v10, 0x1

    :goto_5b
    cmp-long v11, v7, v5

    if-lez v11, :cond_88

    invoke-virtual {v2, v9}, Lvd/e;->p(I)Lvd/d0;

    move-result-object v11

    iget v12, v11, Lvd/d0;->c:I

    rsub-int v12, v12, 0x2000

    int-to-long v12, v12

    invoke-static {v7, v8, v12, v13}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v12

    long-to-int v13, v12

    iget v12, v11, Lvd/d0;->c:I

    add-int/2addr v12, v13

    iput v12, v11, Lvd/d0;->c:I

    int-to-long v5, v13

    sub-long/2addr v7, v5

    if-eqz v10, :cond_85

    iput-object v11, p0, Lvd/e$a;->c:Lvd/d0;

    iput-wide v3, p0, Lvd/e$a;->d:J

    iget-object v5, v11, Lvd/d0;->a:[B

    iput-object v5, p0, Lvd/e$a;->e:[B

    sub-int v5, v12, v13

    iput v5, p0, Lvd/e$a;->f:I

    iput v12, p0, Lvd/e$a;->g:I

    const/4 v10, 0x0

    :cond_85
    const-wide/16 v5, 0x0

    goto :goto_5b

    :cond_88
    :goto_88
    iput-wide v0, v2, Lvd/e;->b:J

    return-void

    :cond_8b
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "resizeBuffer() only permitted for read/write buffers"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_93
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "not attached to a buffer"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final b(J)I
    .registers 16

    iget-object v0, p0, Lvd/e$a;->a:Lvd/e;

    if-eqz v0, :cond_bc

    const-wide/16 v1, -0x1

    cmp-long v3, p1, v1

    if-ltz v3, :cond_a5

    iget-wide v1, v0, Lvd/e;->b:J

    cmp-long v4, p1, v1

    if-gtz v4, :cond_a5

    if-eqz v3, :cond_98

    if-nez v4, :cond_16

    goto/16 :goto_98

    :cond_16
    iget-object v3, v0, Lvd/e;->a:Lvd/d0;

    iget-object v4, p0, Lvd/e$a;->c:Lvd/d0;

    const-wide/16 v5, 0x0

    if-eqz v4, :cond_32

    iget-wide v7, p0, Lvd/e$a;->d:J

    iget v9, p0, Lvd/e$a;->f:I

    iget v10, v4, Lvd/d0;->b:I

    sub-int/2addr v9, v10

    int-to-long v9, v9

    sub-long/2addr v7, v9

    cmp-long v9, v7, p1

    if-lez v9, :cond_30

    move-object v1, v4

    move-object v4, v3

    move-object v3, v1

    move-wide v1, v7

    goto :goto_33

    :cond_30
    move-wide v5, v7

    goto :goto_33

    :cond_32
    move-object v4, v3

    :goto_33
    sub-long v7, v1, p1

    sub-long v9, p1, v5

    cmp-long v11, v7, v9

    if-lez v11, :cond_4a

    :goto_3b
    iget v1, v4, Lvd/d0;->c:I

    iget v2, v4, Lvd/d0;->b:I

    sub-int/2addr v1, v2

    int-to-long v1, v1

    add-long/2addr v1, v5

    cmp-long v3, p1, v1

    if-ltz v3, :cond_5a

    iget-object v4, v4, Lvd/d0;->f:Lvd/d0;

    move-wide v5, v1

    goto :goto_3b

    :cond_4a
    :goto_4a
    cmp-long v4, v1, p1

    if-lez v4, :cond_58

    iget-object v3, v3, Lvd/d0;->g:Lvd/d0;

    iget v4, v3, Lvd/d0;->c:I

    iget v5, v3, Lvd/d0;->b:I

    sub-int/2addr v4, v5

    int-to-long v4, v4

    sub-long/2addr v1, v4

    goto :goto_4a

    :cond_58
    move-wide v5, v1

    move-object v4, v3

    :cond_5a
    iget-boolean v1, p0, Lvd/e$a;->b:Z

    if-eqz v1, :cond_83

    iget-boolean v1, v4, Lvd/d0;->d:Z

    if-eqz v1, :cond_83

    new-instance v7, Lvd/d0;

    iget-object v1, v4, Lvd/d0;->a:[B

    array-length v2, v1

    invoke-static {v1, v2}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object v8

    iget v9, v4, Lvd/d0;->b:I

    iget v10, v4, Lvd/d0;->c:I

    const/4 v11, 0x0

    const/4 v12, 0x1

    invoke-direct/range {v7 .. v12}, Lvd/d0;-><init>([BIIZZ)V

    iget-object v1, v0, Lvd/e;->a:Lvd/d0;

    if-ne v1, v4, :cond_7a

    iput-object v7, v0, Lvd/e;->a:Lvd/d0;

    :cond_7a
    invoke-virtual {v4, v7}, Lvd/d0;->b(Lvd/d0;)V

    iget-object v0, v7, Lvd/d0;->g:Lvd/d0;

    invoke-virtual {v0}, Lvd/d0;->a()Lvd/d0;

    move-object v4, v7

    :cond_83
    iput-object v4, p0, Lvd/e$a;->c:Lvd/d0;

    iput-wide p1, p0, Lvd/e$a;->d:J

    iget-object v0, v4, Lvd/d0;->a:[B

    iput-object v0, p0, Lvd/e$a;->e:[B

    iget v0, v4, Lvd/d0;->b:I

    sub-long/2addr p1, v5

    long-to-int p2, p1

    add-int/2addr v0, p2

    iput v0, p0, Lvd/e$a;->f:I

    iget p1, v4, Lvd/d0;->c:I

    iput p1, p0, Lvd/e$a;->g:I

    sub-int/2addr p1, v0

    return p1

    :cond_98
    :goto_98
    const/4 v0, 0x0

    iput-object v0, p0, Lvd/e$a;->c:Lvd/d0;

    iput-wide p1, p0, Lvd/e$a;->d:J

    iput-object v0, p0, Lvd/e$a;->e:[B

    const/4 p1, -0x1

    iput p1, p0, Lvd/e$a;->f:I

    iput p1, p0, Lvd/e$a;->g:I

    return p1

    :cond_a5
    new-instance v1, Ljava/lang/ArrayIndexOutOfBoundsException;

    const-string v2, "offset="

    const-string v3, " > size="

    invoke-static {v2, p1, p2, v3}, Lcom/applovin/impl/mediation/ads/d;->d(Ljava/lang/String;JLjava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-wide v2, v0, Lvd/e;->b:J

    invoke-virtual {p1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, p1}, Ljava/lang/ArrayIndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_bc
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "not attached to a buffer"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final close()V
    .registers 4

    iget-object v0, p0, Lvd/e$a;->a:Lvd/e;

    if-eqz v0, :cond_15

    const/4 v0, 0x0

    iput-object v0, p0, Lvd/e$a;->a:Lvd/e;

    iput-object v0, p0, Lvd/e$a;->c:Lvd/d0;

    const-wide/16 v1, -0x1

    iput-wide v1, p0, Lvd/e$a;->d:J

    iput-object v0, p0, Lvd/e$a;->e:[B

    const/4 v0, -0x1

    iput v0, p0, Lvd/e$a;->f:I

    iput v0, p0, Lvd/e$a;->g:I

    return-void

    :cond_15
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "not attached to a buffer"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

###### Class vd.e.b (vd.e$b)
.class public final Lvd/e$b;
.super Ljava/io/InputStream;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lvd/e;


# direct methods
.method public constructor <init>(Lvd/e;)V
    .registers 2

    iput-object p1, p0, Lvd/e$b;->a:Lvd/e;

    invoke-direct {p0}, Ljava/io/InputStream;-><init>()V

    return-void
.end method


# virtual methods
.method public final available()I
    .registers 5

    iget-object v0, p0, Lvd/e$b;->a:Lvd/e;

    iget-wide v0, v0, Lvd/e;->b:J

    const v2, 0x7fffffff

    int-to-long v2, v2

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0

    long-to-int v1, v0

    return v1
.end method

.method public final close()V
    .registers 1

    return-void
.end method

.method public final read()I
    .registers 7

    iget-object v0, p0, Lvd/e$b;->a:Lvd/e;

    iget-wide v1, v0, Lvd/e;->b:J

    const-wide/16 v3, 0x0

    cmp-long v5, v1, v3

    if-lez v5, :cond_11

    invoke-virtual {v0}, Lvd/e;->readByte()B

    move-result v0

    and-int/lit16 v0, v0, 0xff

    return v0

    :cond_11
    const/4 v0, -0x1

    return v0
.end method

.method public final read([BII)I
    .registers 5

    iget-object v0, p0, Lvd/e$b;->a:Lvd/e;

    invoke-virtual {v0, p1, p2, p3}, Lvd/e;->read([BII)I

    move-result p1

    return p1
.end method

.method public final toString()Ljava/lang/String;
    .registers 3

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lvd/e$b;->a:Lvd/e;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ".inputStream()"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
