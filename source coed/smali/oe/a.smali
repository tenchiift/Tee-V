###### Class oe.a (oe.a)
.class public final Loe/a;
.super Loe/i;


# virtual methods
.method public final F()[B
    .registers 3

    :try_start_0
    invoke-virtual {p0}, Loe/i;->flush()V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_3} :catch_c

    iget-object v0, p0, Loe/i;->d:Lorg/msgpack/core/buffer/MessageBufferOutput;

    check-cast v0, Lorg/msgpack/core/buffer/ArrayBufferOutput;

    invoke-virtual {v0}, Lorg/msgpack/core/buffer/ArrayBufferOutput;->toByteArray()[B

    move-result-object v0

    return-object v0

    :catch_c
    move-exception v0

    new-instance v1, Ljava/lang/RuntimeException;

    invoke-direct {v1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method
