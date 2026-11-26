###### Class qe.q (qe.q)
.class public final Lqe/q;
.super Ljava/io/InputStream;


# instance fields
.field public final a:Lqe/a;

.field public b:Ljava/io/DataInputStream;

.field public c:Lve/d;

.field public d:Lxe/a;

.field public e:Lwe/b;

.field public f:I

.field public g:Z

.field public h:Z

.field public i:Z

.field public j:Z

.field public k:Ljava/io/IOException;

.field public final l:[B


# direct methods
.method public constructor <init>(Ljava/io/InputStream;ILqe/a;)V
    .registers 6

    invoke-direct {p0}, Ljava/io/InputStream;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Lqe/q;->f:I

    iput-boolean v0, p0, Lqe/q;->g:Z

    const/4 v1, 0x1

    iput-boolean v1, p0, Lqe/q;->h:Z

    iput-boolean v1, p0, Lqe/q;->i:Z

    iput-boolean v0, p0, Lqe/q;->j:Z

    const/4 v0, 0x0

    iput-object v0, p0, Lqe/q;->k:Ljava/io/IOException;

    new-array v0, v1, [B

    iput-object v0, p0, Lqe/q;->l:[B

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iput-object p3, p0, Lqe/q;->a:Lqe/a;

    new-instance v0, Ljava/io/DataInputStream;

    invoke-direct {v0, p1}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V

    iput-object v0, p0, Lqe/q;->b:Ljava/io/DataInputStream;

    new-instance p1, Lxe/a;

    invoke-direct {p1, p3}, Lxe/a;-><init>(Lqe/a;)V

    iput-object p1, p0, Lqe/q;->d:Lxe/a;

    new-instance p1, Lve/d;

    invoke-static {p2}, Lqe/q;->b(I)I

    move-result p2

    invoke-direct {p1, p2, p3}, Lve/d;-><init>(ILqe/a;)V

    iput-object p1, p0, Lqe/q;->c:Lve/d;

    return-void
.end method

.method public static b(I)I
    .registers 3

    const/16 v0, 0x1000

    if-lt p0, v0, :cond_e

    const v0, 0x7ffffff0

    if-gt p0, v0, :cond_e

    add-int/lit8 p0, p0, 0xf

    and-int/lit8 p0, p0, -0x10

    return p0

    :cond_e
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Unsupported dictionary size "

    invoke-static {p0, v1}, Landroidx/appcompat/view/menu/r;->f(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public final a()V
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lqe/q;->b:Ljava/io/DataInputStream;

    invoke-virtual {v0}, Ljava/io/DataInputStream;->readUnsignedByte()I

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_23

    iput-boolean v1, p0, Lqe/q;->j:Z

    iget-object v0, p0, Lqe/q;->c:Lve/d;

    if-eqz v0, :cond_22

    iget-object v0, v0, Lve/d;->a:[B

    iget-object v1, p0, Lqe/q;->a:Lqe/a;

    invoke-virtual {v1, v0}, Lqe/a;->c([B)V

    const/4 v0, 0x0

    iput-object v0, p0, Lqe/q;->c:Lve/d;

    iget-object v2, p0, Lqe/q;->d:Lxe/a;

    iget-object v2, v2, Lxe/a;->c:[B

    invoke-virtual {v1, v2}, Lqe/a;->c([B)V

    iput-object v0, p0, Lqe/q;->d:Lxe/a;

    :cond_22
    return-void

    :cond_23
    const/16 v2, 0xe0

    const/4 v3, 0x0

    if-ge v0, v2, :cond_36

    if-ne v0, v1, :cond_2b

    goto :goto_36

    :cond_2b
    iget-boolean v4, p0, Lqe/q;->h:Z

    if-nez v4, :cond_30

    goto :goto_4b

    :cond_30
    new-instance v0, Lqe/f;

    invoke-direct {v0}, Lqe/f;-><init>()V

    throw v0

    :cond_36
    :goto_36
    iput-boolean v1, p0, Lqe/q;->i:Z

    iput-boolean v3, p0, Lqe/q;->h:Z

    iget-object v4, p0, Lqe/q;->c:Lve/d;

    iput v3, v4, Lve/d;->c:I

    iput v3, v4, Lve/d;->d:I

    iput v3, v4, Lve/d;->e:I

    iput v3, v4, Lve/d;->f:I

    iget-object v5, v4, Lve/d;->a:[B

    iget v4, v4, Lve/d;->b:I

    sub-int/2addr v4, v1

    aput-byte v3, v5, v4

    :goto_4b
    const/16 v4, 0x80

    if-lt v0, v4, :cond_e3

    iput-boolean v1, p0, Lqe/q;->g:Z

    and-int/lit8 v4, v0, 0x1f

    shl-int/lit8 v4, v4, 0x10

    iput v4, p0, Lqe/q;->f:I

    iget-object v5, p0, Lqe/q;->b:Ljava/io/DataInputStream;

    invoke-virtual {v5}, Ljava/io/DataInputStream;->readUnsignedShort()I

    move-result v5

    add-int/2addr v5, v1

    add-int/2addr v5, v4

    iput v5, p0, Lqe/q;->f:I

    iget-object v1, p0, Lqe/q;->b:Ljava/io/DataInputStream;

    invoke-virtual {v1}, Ljava/io/DataInputStream;->readUnsignedShort()I

    move-result v1

    add-int/lit8 v4, v1, 0x1

    const/16 v5, 0xc0

    if-lt v0, v5, :cond_9f

    iput-boolean v3, p0, Lqe/q;->i:Z

    iget-object v0, p0, Lqe/q;->b:Ljava/io/DataInputStream;

    invoke-virtual {v0}, Ljava/io/DataInputStream;->readUnsignedByte()I

    move-result v0

    if-gt v0, v2, :cond_99

    div-int/lit8 v10, v0, 0x2d

    mul-int/lit8 v2, v10, 0x2d

    sub-int/2addr v0, v2

    div-int/lit8 v9, v0, 0x9

    mul-int/lit8 v2, v9, 0x9

    sub-int v8, v0, v2

    add-int v0, v8, v9

    const/4 v2, 0x4

    if-gt v0, v2, :cond_93

    new-instance v5, Lwe/b;

    iget-object v6, p0, Lqe/q;->c:Lve/d;

    iget-object v7, p0, Lqe/q;->d:Lxe/a;

    invoke-direct/range {v5 .. v10}, Lwe/b;-><init>(Lve/d;Lxe/a;III)V

    iput-object v5, p0, Lqe/q;->e:Lwe/b;

    goto :goto_ac

    :cond_93
    new-instance v0, Lqe/f;

    invoke-direct {v0}, Lqe/f;-><init>()V

    throw v0

    :cond_99
    new-instance v0, Lqe/f;

    invoke-direct {v0}, Lqe/f;-><init>()V

    throw v0

    :cond_9f
    iget-boolean v2, p0, Lqe/q;->i:Z

    if-nez v2, :cond_dd

    const/16 v2, 0xa0

    if-lt v0, v2, :cond_ac

    iget-object v0, p0, Lqe/q;->e:Lwe/b;

    invoke-virtual {v0}, Lwe/b;->a()V

    :cond_ac
    :goto_ac
    iget-object v0, p0, Lqe/q;->d:Lxe/a;

    iget-object v2, p0, Lqe/q;->b:Ljava/io/DataInputStream;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v3, 0x5

    if-lt v4, v3, :cond_d7

    invoke-virtual {v2}, Ljava/io/DataInputStream;->readUnsignedByte()I

    move-result v3

    if-nez v3, :cond_d1

    invoke-virtual {v2}, Ljava/io/DataInputStream;->readInt()I

    move-result v3

    iput v3, v0, Lxe/a;->b:I

    const/4 v3, -0x1

    iput v3, v0, Lxe/a;->a:I

    add-int/lit8 v1, v1, -0x4

    iget-object v3, v0, Lxe/a;->c:[B

    array-length v4, v3

    sub-int/2addr v4, v1

    iput v4, v0, Lxe/a;->d:I

    invoke-virtual {v2, v3, v4, v1}, Ljava/io/DataInputStream;->readFully([BII)V

    return-void

    :cond_d1
    new-instance v0, Lqe/f;

    invoke-direct {v0}, Lqe/f;-><init>()V

    throw v0

    :cond_d7
    new-instance v0, Lqe/f;

    invoke-direct {v0}, Lqe/f;-><init>()V

    throw v0

    :cond_dd
    new-instance v0, Lqe/f;

    invoke-direct {v0}, Lqe/f;-><init>()V

    throw v0

    :cond_e3
    const/4 v2, 0x2

    if-gt v0, v2, :cond_f2

    iput-boolean v3, p0, Lqe/q;->g:Z

    iget-object v0, p0, Lqe/q;->b:Ljava/io/DataInputStream;

    invoke-virtual {v0}, Ljava/io/DataInputStream;->readUnsignedShort()I

    move-result v0

    add-int/2addr v0, v1

    iput v0, p0, Lqe/q;->f:I

    return-void

    :cond_f2
    new-instance v0, Lqe/f;

    invoke-direct {v0}, Lqe/f;-><init>()V

    throw v0
.end method

.method public final available()I
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lqe/q;->b:Ljava/io/DataInputStream;

    if-eqz v0, :cond_1b

    iget-object v1, p0, Lqe/q;->k:Ljava/io/IOException;

    if-nez v1, :cond_1a

    iget-boolean v1, p0, Lqe/q;->g:Z

    if-eqz v1, :cond_f

    iget v0, p0, Lqe/q;->f:I

    return v0

    :cond_f
    iget v1, p0, Lqe/q;->f:I

    invoke-virtual {v0}, Ljava/io/InputStream;->available()I

    move-result v0

    invoke-static {v1, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    return v0

    :cond_1a
    throw v1

    :cond_1b
    new-instance v0, Lqe/b0;

    const-string v1, "Stream closed"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final close()V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lqe/q;->b:Ljava/io/DataInputStream;

    if-eqz v0, :cond_27

    iget-object v0, p0, Lqe/q;->c:Lve/d;

    const/4 v1, 0x0

    if-eqz v0, :cond_1b

    iget-object v0, v0, Lve/d;->a:[B

    iget-object v2, p0, Lqe/q;->a:Lqe/a;

    invoke-virtual {v2, v0}, Lqe/a;->c([B)V

    iput-object v1, p0, Lqe/q;->c:Lve/d;

    iget-object v0, p0, Lqe/q;->d:Lxe/a;

    iget-object v0, v0, Lxe/a;->c:[B

    invoke-virtual {v2, v0}, Lqe/a;->c([B)V

    iput-object v1, p0, Lqe/q;->d:Lxe/a;

    :cond_1b
    :try_start_1b
    iget-object v0, p0, Lqe/q;->b:Ljava/io/DataInputStream;

    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_20
    .catchall {:try_start_1b .. :try_end_20} :catchall_23

    iput-object v1, p0, Lqe/q;->b:Ljava/io/DataInputStream;

    return-void

    :catchall_23
    move-exception v0

    iput-object v1, p0, Lqe/q;->b:Ljava/io/DataInputStream;

    throw v0

    :cond_27
    return-void
.end method

.method public final read()I
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x1

    iget-object v1, p0, Lqe/q;->l:[B

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2, v0}, Lqe/q;->read([BII)I

    move-result v0

    const/4 v3, -0x1

    if-ne v0, v3, :cond_c

    return v3

    :cond_c
    aget-byte v0, v1, v2

    and-int/lit16 v0, v0, 0xff

    return v0
.end method

.method public final read([BII)I
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-ltz p2, :cond_b9

    if-ltz p3, :cond_b9

    add-int v0, p2, p3

    if-ltz v0, :cond_b9

    array-length v1, p1

    if-gt v0, v1, :cond_b9

    const/4 v0, 0x0

    if-nez p3, :cond_f

    return v0

    :cond_f
    iget-object v1, p0, Lqe/q;->b:Ljava/io/DataInputStream;

    if-eqz v1, :cond_b1

    iget-object v1, p0, Lqe/q;->k:Ljava/io/IOException;

    if-nez v1, :cond_b0

    iget-boolean v1, p0, Lqe/q;->j:Z

    if-eqz v1, :cond_1c

    goto :goto_2c

    :cond_1c
    const/4 v1, 0x0

    :cond_1d
    :goto_1d
    if-lez p3, :cond_af

    :try_start_1f
    iget v2, p0, Lqe/q;->f:I

    if-nez v2, :cond_31

    invoke-virtual {p0}, Lqe/q;->a()V

    iget-boolean v2, p0, Lqe/q;->j:Z

    if-eqz v2, :cond_31

    if-nez v1, :cond_af

    :goto_2c
    const/4 p1, -0x1

    return p1

    :catch_2e
    move-exception p1

    goto/16 :goto_ac

    :cond_31
    iget v2, p0, Lqe/q;->f:I

    invoke-static {v2, p3}, Ljava/lang/Math;->min(II)I

    move-result v2

    iget-boolean v3, p0, Lqe/q;->g:Z

    if-nez v3, :cond_5b

    iget-object v3, p0, Lqe/q;->c:Lve/d;

    iget-object v4, p0, Lqe/q;->b:Ljava/io/DataInputStream;

    iget v5, v3, Lve/d;->b:I

    iget v6, v3, Lve/d;->d:I

    sub-int/2addr v5, v6

    invoke-static {v5, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    iget-object v5, v3, Lve/d;->a:[B

    iget v6, v3, Lve/d;->d:I

    invoke-virtual {v4, v5, v6, v2}, Ljava/io/DataInputStream;->readFully([BII)V

    iget v4, v3, Lve/d;->d:I

    add-int/2addr v4, v2

    iput v4, v3, Lve/d;->d:I

    iget v2, v3, Lve/d;->e:I

    if-ge v2, v4, :cond_70

    iput v4, v3, Lve/d;->e:I

    goto :goto_70

    :cond_5b
    iget-object v3, p0, Lqe/q;->c:Lve/d;

    iget v4, v3, Lve/d;->b:I

    iget v5, v3, Lve/d;->d:I

    sub-int v6, v4, v5

    if-gt v6, v2, :cond_68

    iput v4, v3, Lve/d;->f:I

    goto :goto_6b

    :cond_68
    add-int/2addr v5, v2

    iput v5, v3, Lve/d;->f:I

    :goto_6b
    iget-object v2, p0, Lqe/q;->e:Lwe/b;

    invoke-virtual {v2}, Lwe/b;->b()V

    :cond_70
    :goto_70
    iget-object v2, p0, Lqe/q;->c:Lve/d;

    iget v3, v2, Lve/d;->d:I

    iget v4, v2, Lve/d;->c:I

    sub-int v5, v3, v4

    iget v6, v2, Lve/d;->b:I

    if-ne v3, v6, :cond_7e

    iput v0, v2, Lve/d;->d:I

    :cond_7e
    iget-object v3, v2, Lve/d;->a:[B

    invoke-static {v3, v4, p1, p2, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget v3, v2, Lve/d;->d:I

    iput v3, v2, Lve/d;->c:I

    add-int/2addr p2, v5

    sub-int/2addr p3, v5

    add-int/2addr v1, v5

    iget v2, p0, Lqe/q;->f:I

    sub-int/2addr v2, v5

    iput v2, p0, Lqe/q;->f:I

    if-nez v2, :cond_1d

    iget-object v2, p0, Lqe/q;->d:Lxe/a;

    iget v3, v2, Lxe/a;->d:I

    iget-object v4, v2, Lxe/a;->c:[B

    array-length v4, v4

    if-ne v3, v4, :cond_a6

    iget v2, v2, Lxe/a;->b:I

    if-nez v2, :cond_a6

    iget-object v2, p0, Lqe/q;->c:Lve/d;

    iget v2, v2, Lve/d;->g:I

    if-gtz v2, :cond_a6

    goto/16 :goto_1d

    :cond_a6
    new-instance p1, Lqe/f;

    invoke-direct {p1}, Lqe/f;-><init>()V

    throw p1
    :try_end_ac
    .catch Ljava/io/IOException; {:try_start_1f .. :try_end_ac} :catch_2e

    :goto_ac
    iput-object p1, p0, Lqe/q;->k:Ljava/io/IOException;

    throw p1

    :cond_af
    return v1

    :cond_b0
    throw v1

    :cond_b1
    new-instance p1, Lqe/b0;

    const-string p2, "Stream closed"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_b9
    new-instance p1, Ljava/lang/IndexOutOfBoundsException;

    invoke-direct {p1}, Ljava/lang/IndexOutOfBoundsException;-><init>()V

    throw p1
.end method
