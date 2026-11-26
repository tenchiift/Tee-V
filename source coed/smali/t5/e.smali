###### Class t5.e (t5.e)
.class public final Lt5/e;
.super Ljava/lang/Object;


# instance fields
.field public a:I

.field public b:J

.field public c:I

.field public d:I

.field public e:I

.field public final f:[I

.field public final g:Ld7/x;


# direct methods
.method public constructor <init>()V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0xff

    new-array v1, v0, [I

    iput-object v1, p0, Lt5/e;->f:[I

    new-instance v1, Ld7/x;

    invoke-direct {v1, v0}, Ld7/x;-><init>(I)V

    iput-object v1, p0, Lt5/e;->g:Ld7/x;

    return-void
.end method


# virtual methods
.method public final a(Ll5/i;Z)Z
    .registers 16
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    iput v0, p0, Lt5/e;->a:I

    const-wide/16 v1, 0x0

    iput-wide v1, p0, Lt5/e;->b:J

    iput v0, p0, Lt5/e;->c:I

    iput v0, p0, Lt5/e;->d:I

    iput v0, p0, Lt5/e;->e:I

    iget-object v1, p0, Lt5/e;->g:Ld7/x;

    const/16 v2, 0x1b

    invoke-virtual {v1, v2}, Ld7/x;->x(I)V

    iget-object v3, v1, Ld7/x;->a:[B

    :try_start_16
    invoke-interface {p1, v3, v0, v2, p2}, Ll5/i;->b([BIIZ)Z

    move-result v2
    :try_end_1a
    .catch Ljava/io/EOFException; {:try_start_16 .. :try_end_1a} :catch_1b

    goto :goto_1f

    :catch_1b
    move-exception v2

    if-eqz p2, :cond_e6

    const/4 v2, 0x0

    :goto_1f
    if-eqz v2, :cond_e5

    invoke-virtual {v1}, Ld7/x;->r()J

    move-result-wide v2

    const-wide/32 v4, 0x4f676753

    cmp-long v6, v2, v4

    if-eqz v6, :cond_2e

    goto/16 :goto_e5

    :cond_2e
    invoke-virtual {v1}, Ld7/x;->q()I

    move-result v2

    if-eqz v2, :cond_3f

    if-eqz p2, :cond_38

    goto/16 :goto_e5

    :cond_38
    const-string p1, "unsupported bit stream revision"

    invoke-static {p1}, Lc5/c1;->c(Ljava/lang/String;)Lc5/c1;

    move-result-object p1

    throw p1

    :cond_3f
    invoke-virtual {v1}, Ld7/x;->q()I

    move-result v2

    iput v2, p0, Lt5/e;->a:I

    iget-object v2, v1, Ld7/x;->a:[B

    iget v3, v1, Ld7/x;->b:I

    add-int/lit8 v4, v3, 0x1

    iput v4, v1, Ld7/x;->b:I

    aget-byte v5, v2, v3

    int-to-long v5, v5

    const-wide/16 v7, 0xff

    and-long/2addr v5, v7

    add-int/lit8 v9, v3, 0x2

    iput v9, v1, Ld7/x;->b:I

    aget-byte v4, v2, v4

    int-to-long v10, v4

    and-long/2addr v10, v7

    const/16 v4, 0x8

    shl-long/2addr v10, v4

    or-long/2addr v5, v10

    add-int/lit8 v10, v3, 0x3

    iput v10, v1, Ld7/x;->b:I

    aget-byte v9, v2, v9

    int-to-long v11, v9

    and-long/2addr v11, v7

    const/16 v9, 0x10

    shl-long/2addr v11, v9

    or-long/2addr v5, v11

    add-int/lit8 v9, v3, 0x4

    iput v9, v1, Ld7/x;->b:I

    aget-byte v10, v2, v10

    int-to-long v10, v10

    and-long/2addr v10, v7

    const/16 v12, 0x18

    shl-long/2addr v10, v12

    or-long/2addr v5, v10

    add-int/lit8 v10, v3, 0x5

    iput v10, v1, Ld7/x;->b:I

    aget-byte v9, v2, v9

    int-to-long v11, v9

    and-long/2addr v11, v7

    const/16 v9, 0x20

    shl-long/2addr v11, v9

    or-long/2addr v5, v11

    add-int/lit8 v9, v3, 0x6

    iput v9, v1, Ld7/x;->b:I

    aget-byte v10, v2, v10

    int-to-long v10, v10

    and-long/2addr v10, v7

    const/16 v12, 0x28

    shl-long/2addr v10, v12

    or-long/2addr v5, v10

    add-int/lit8 v10, v3, 0x7

    iput v10, v1, Ld7/x;->b:I

    aget-byte v9, v2, v9

    int-to-long v11, v9

    and-long/2addr v11, v7

    const/16 v9, 0x30

    shl-long/2addr v11, v9

    or-long/2addr v5, v11

    add-int/2addr v3, v4

    iput v3, v1, Ld7/x;->b:I

    aget-byte v2, v2, v10

    int-to-long v2, v2

    and-long/2addr v2, v7

    const/16 v4, 0x38

    shl-long/2addr v2, v4

    or-long/2addr v2, v5

    iput-wide v2, p0, Lt5/e;->b:J

    invoke-virtual {v1}, Ld7/x;->h()J

    invoke-virtual {v1}, Ld7/x;->h()J

    invoke-virtual {v1}, Ld7/x;->h()J

    invoke-virtual {v1}, Ld7/x;->q()I

    move-result v2

    iput v2, p0, Lt5/e;->c:I

    add-int/lit8 v3, v2, 0x1b

    iput v3, p0, Lt5/e;->d:I

    invoke-virtual {v1, v2}, Ld7/x;->x(I)V

    iget-object v2, v1, Ld7/x;->a:[B

    iget v3, p0, Lt5/e;->c:I

    :try_start_c2
    invoke-interface {p1, v2, v0, v3, p2}, Ll5/i;->b([BIIZ)Z

    move-result p1
    :try_end_c6
    .catch Ljava/io/EOFException; {:try_start_c2 .. :try_end_c6} :catch_c7

    goto :goto_cb

    :catch_c7
    move-exception p1

    if-eqz p2, :cond_e4

    const/4 p1, 0x0

    :goto_cb
    if-nez p1, :cond_ce

    goto :goto_e5

    :cond_ce
    :goto_ce
    iget p1, p0, Lt5/e;->c:I

    if-ge v0, p1, :cond_e2

    invoke-virtual {v1}, Ld7/x;->q()I

    move-result p1

    iget-object p2, p0, Lt5/e;->f:[I

    aput p1, p2, v0

    iget p2, p0, Lt5/e;->e:I

    add-int/2addr p2, p1

    iput p2, p0, Lt5/e;->e:I

    add-int/lit8 v0, v0, 0x1

    goto :goto_ce

    :cond_e2
    const/4 p1, 0x1

    return p1

    :cond_e4
    throw p1

    :cond_e5
    :goto_e5
    return v0

    :cond_e6
    throw v2
.end method

.method public final b(Ll5/i;J)Z
    .registers 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-interface {p1}, Ll5/i;->getPosition()J

    move-result-wide v0

    invoke-interface {p1}, Ll5/i;->i()J

    move-result-wide v2

    const/4 v4, 0x0

    const/4 v5, 0x1

    cmp-long v6, v0, v2

    if-nez v6, :cond_10

    const/4 v0, 0x1

    goto :goto_11

    :cond_10
    const/4 v0, 0x0

    :goto_11
    invoke-static {v0}, Ld7/a;->b(Z)V

    iget-object v0, p0, Lt5/e;->g:Ld7/x;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Ld7/x;->x(I)V

    :goto_1a
    const-wide/16 v2, -0x1

    cmp-long v6, p2, v2

    if-eqz v6, :cond_2b

    invoke-interface {p1}, Ll5/i;->getPosition()J

    move-result-wide v2

    const-wide/16 v7, 0x4

    add-long/2addr v2, v7

    cmp-long v7, v2, p2

    if-gez v7, :cond_4c

    :cond_2b
    iget-object v2, v0, Ld7/x;->a:[B

    :try_start_2d
    invoke-interface {p1, v2, v4, v1, v5}, Ll5/i;->b([BIIZ)Z

    move-result v2
    :try_end_31
    .catch Ljava/io/EOFException; {:try_start_2d .. :try_end_31} :catch_32

    goto :goto_34

    :catch_32
    nop

    const/4 v2, 0x0

    :goto_34
    if-eqz v2, :cond_4c

    invoke-virtual {v0, v4}, Ld7/x;->A(I)V

    invoke-virtual {v0}, Ld7/x;->r()J

    move-result-wide v2

    const-wide/32 v6, 0x4f676753

    cmp-long v8, v2, v6

    if-nez v8, :cond_48

    invoke-interface {p1}, Ll5/i;->d()V

    return v5

    :cond_48
    invoke-interface {p1, v5}, Ll5/i;->n(I)V

    goto :goto_1a

    :cond_4c
    :goto_4c
    if-eqz v6, :cond_56

    invoke-interface {p1}, Ll5/i;->getPosition()J

    move-result-wide v0

    cmp-long v2, v0, p2

    if-gez v2, :cond_5e

    :cond_56
    invoke-interface {p1}, Ll5/i;->p()I

    move-result v0

    const/4 v1, -0x1

    if-eq v0, v1, :cond_5e

    goto :goto_4c

    :cond_5e
    return v4
.end method
