###### Class e5.r (e5.r)
.class public final Le5/r;
.super Le5/q;


# instance fields
.field public i:[I

.field public j:[I


# virtual methods
.method public final b(Ljava/nio/ByteBuffer;)V
    .registers 9

    iget-object v0, p0, Le5/r;->j:[I

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p1}, Ljava/nio/Buffer;->position()I

    move-result v1

    invoke-virtual {p1}, Ljava/nio/Buffer;->limit()I

    move-result v2

    sub-int v3, v2, v1

    iget-object v4, p0, Le5/q;->b:Le5/g$a;

    iget v4, v4, Le5/g$a;->d:I

    div-int/2addr v3, v4

    iget-object v4, p0, Le5/q;->c:Le5/g$a;

    iget v4, v4, Le5/g$a;->d:I

    mul-int v3, v3, v4

    invoke-virtual {p0, v3}, Le5/q;->i(I)Ljava/nio/ByteBuffer;

    move-result-object v3

    :goto_1e
    if-ge v1, v2, :cond_39

    array-length v4, v0

    const/4 v5, 0x0

    :goto_22
    if-ge v5, v4, :cond_33

    aget v6, v0, v5

    mul-int/lit8 v6, v6, 0x2

    add-int/2addr v6, v1

    invoke-virtual {p1, v6}, Ljava/nio/ByteBuffer;->getShort(I)S

    move-result v6

    invoke-virtual {v3, v6}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    add-int/lit8 v5, v5, 0x1

    goto :goto_22

    :cond_33
    iget-object v4, p0, Le5/q;->b:Le5/g$a;

    iget v4, v4, Le5/g$a;->d:I

    add-int/2addr v1, v4

    goto :goto_1e

    :cond_39
    invoke-virtual {p1, v2}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    invoke-virtual {v3}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    return-void
.end method

.method public final e(Le5/g$a;)Le5/g$a;
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Le5/g$b;
        }
    .end annotation

    iget-object v0, p0, Le5/r;->i:[I

    if-nez v0, :cond_7

    sget-object p1, Le5/g$a;->e:Le5/g$a;

    return-object p1

    :cond_7
    iget v1, p1, Le5/g$a;->c:I

    iget v2, p1, Le5/g$a;->b:I

    const/4 v3, 0x2

    if-ne v1, v3, :cond_3b

    array-length v1, v0

    const/4 v4, 0x0

    const/4 v5, 0x1

    if-eq v2, v1, :cond_15

    const/4 v1, 0x1

    goto :goto_16

    :cond_15
    const/4 v1, 0x0

    :goto_16
    const/4 v6, 0x0

    :goto_17
    array-length v7, v0

    if-ge v6, v7, :cond_2d

    aget v7, v0, v6

    if-ge v7, v2, :cond_27

    if-eq v7, v6, :cond_22

    const/4 v7, 0x1

    goto :goto_23

    :cond_22
    const/4 v7, 0x0

    :goto_23
    or-int/2addr v1, v7

    add-int/lit8 v6, v6, 0x1

    goto :goto_17

    :cond_27
    new-instance v0, Le5/g$b;

    invoke-direct {v0, p1}, Le5/g$b;-><init>(Le5/g$a;)V

    throw v0

    :cond_2d
    if-eqz v1, :cond_38

    new-instance v1, Le5/g$a;

    iget p1, p1, Le5/g$a;->a:I

    array-length v0, v0

    invoke-direct {v1, p1, v0, v3}, Le5/g$a;-><init>(III)V

    return-object v1

    :cond_38
    sget-object p1, Le5/g$a;->e:Le5/g$a;

    return-object p1

    :cond_3b
    new-instance v0, Le5/g$b;

    invoke-direct {v0, p1}, Le5/g$b;-><init>(Le5/g$a;)V

    throw v0
.end method

.method public final f()V
    .registers 2

    iget-object v0, p0, Le5/r;->i:[I

    iput-object v0, p0, Le5/r;->j:[I

    return-void
.end method

.method public final h()V
    .registers 2

    const/4 v0, 0x0

    iput-object v0, p0, Le5/r;->j:[I

    iput-object v0, p0, Le5/r;->i:[I

    return-void
.end method
