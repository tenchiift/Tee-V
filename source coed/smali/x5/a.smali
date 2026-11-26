###### Class x5.a (x5.a)
.class public final Lx5/a;
.super Lf5/g;


# instance fields
.field public i:J

.field public j:I

.field public k:I


# virtual methods
.method public final f()V
    .registers 2

    invoke-super {p0}, Lf5/g;->f()V

    const/4 v0, 0x0

    iput v0, p0, Lx5/a;->j:I

    return-void
.end method

.method public final k(Lf5/g;)Z
    .registers 7

    const/high16 v0, 0x40000000    # 2.0f

    invoke-virtual {p1, v0}, Lf5/a;->g(I)Z

    move-result v0

    const/4 v1, 0x1

    xor-int/2addr v0, v1

    invoke-static {v0}, Ld7/a;->b(Z)V

    const/high16 v0, 0x10000000

    invoke-virtual {p1, v0}, Lf5/a;->g(I)Z

    move-result v0

    xor-int/2addr v0, v1

    invoke-static {v0}, Ld7/a;->b(Z)V

    const/4 v0, 0x4

    invoke-virtual {p1, v0}, Lf5/a;->g(I)Z

    move-result v0

    xor-int/2addr v0, v1

    invoke-static {v0}, Ld7/a;->b(Z)V

    iget v0, p0, Lx5/a;->j:I

    const/high16 v2, -0x80000000

    if-lez v0, :cond_4c

    iget v3, p0, Lx5/a;->k:I

    if-lt v0, v3, :cond_29

    goto :goto_4a

    :cond_29
    invoke-virtual {p1, v2}, Lf5/a;->g(I)Z

    move-result v0

    invoke-virtual {p0, v2}, Lf5/a;->g(I)Z

    move-result v3

    if-eq v0, v3, :cond_34

    goto :goto_4a

    :cond_34
    iget-object v0, p1, Lf5/g;->c:Ljava/nio/ByteBuffer;

    if-eqz v0, :cond_4c

    iget-object v3, p0, Lf5/g;->c:Ljava/nio/ByteBuffer;

    if-eqz v3, :cond_4c

    invoke-virtual {v3}, Ljava/nio/Buffer;->position()I

    move-result v3

    invoke-virtual {v0}, Ljava/nio/Buffer;->remaining()I

    move-result v0

    add-int/2addr v0, v3

    const v3, 0x2ee000

    if-le v0, v3, :cond_4c

    :goto_4a
    const/4 p1, 0x0

    return p1

    :cond_4c
    iget v0, p0, Lx5/a;->j:I

    add-int/lit8 v3, v0, 0x1

    iput v3, p0, Lx5/a;->j:I

    if-nez v0, :cond_60

    iget-wide v3, p1, Lf5/g;->e:J

    iput-wide v3, p0, Lf5/g;->e:J

    invoke-virtual {p1, v1}, Lf5/a;->g(I)Z

    move-result v0

    if-eqz v0, :cond_60

    iput v1, p0, Lf5/a;->a:I

    :cond_60
    invoke-virtual {p1, v2}, Lf5/a;->g(I)Z

    move-result v0

    if-eqz v0, :cond_68

    iput v2, p0, Lf5/a;->a:I

    :cond_68
    iget-object v0, p1, Lf5/g;->c:Ljava/nio/ByteBuffer;

    if-eqz v0, :cond_78

    invoke-virtual {v0}, Ljava/nio/Buffer;->remaining()I

    move-result v2

    invoke-virtual {p0, v2}, Lf5/g;->i(I)V

    iget-object v2, p0, Lf5/g;->c:Ljava/nio/ByteBuffer;

    invoke-virtual {v2, v0}, Ljava/nio/ByteBuffer;->put(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    :cond_78
    iget-wide v2, p1, Lf5/g;->e:J

    iput-wide v2, p0, Lx5/a;->i:J

    return v1
.end method
