###### Class com.google.protobuf.u (com.google.protobuf.u)
.class public final Lcom/google/protobuf/u;
.super Ljava/io/InputStream;


# instance fields
.field public final a:Ljava/util/Iterator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Iterator<",
            "Ljava/nio/ByteBuffer;",
            ">;"
        }
    .end annotation
.end field

.field public b:Ljava/nio/ByteBuffer;

.field public final c:I

.field public d:I

.field public e:I

.field public f:Z

.field public g:[B

.field public h:I

.field public i:J


# direct methods
.method public constructor <init>(Ljava/lang/Iterable;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Iterable<",
            "Ljava/nio/ByteBuffer;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/io/InputStream;-><init>()V

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    iput-object v0, p0, Lcom/google/protobuf/u;->a:Ljava/util/Iterator;

    const/4 v0, 0x0

    iput v0, p0, Lcom/google/protobuf/u;->c:I

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_10
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_23

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/nio/ByteBuffer;

    iget v1, p0, Lcom/google/protobuf/u;->c:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/google/protobuf/u;->c:I

    goto :goto_10

    :cond_23
    const/4 p1, -0x1

    iput p1, p0, Lcom/google/protobuf/u;->d:I

    invoke-virtual {p0}, Lcom/google/protobuf/u;->a()Z

    move-result p1

    if-nez p1, :cond_38

    sget-object p1, Lcom/google/protobuf/Internal;->EMPTY_BYTE_BUFFER:Ljava/nio/ByteBuffer;

    iput-object p1, p0, Lcom/google/protobuf/u;->b:Ljava/nio/ByteBuffer;

    iput v0, p0, Lcom/google/protobuf/u;->d:I

    iput v0, p0, Lcom/google/protobuf/u;->e:I

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/google/protobuf/u;->i:J

    :cond_38
    return-void
.end method


# virtual methods
.method public final a()Z
    .registers 5

    iget v0, p0, Lcom/google/protobuf/u;->d:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    iput v0, p0, Lcom/google/protobuf/u;->d:I

    iget-object v0, p0, Lcom/google/protobuf/u;->a:Ljava/util/Iterator;

    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const/4 v3, 0x0

    if-nez v2, :cond_10

    return v3

    :cond_10
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/nio/ByteBuffer;

    iput-object v0, p0, Lcom/google/protobuf/u;->b:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/Buffer;->position()I

    move-result v0

    iput v0, p0, Lcom/google/protobuf/u;->e:I

    iget-object v0, p0, Lcom/google/protobuf/u;->b:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->hasArray()Z

    move-result v0

    if-eqz v0, :cond_39

    iput-boolean v1, p0, Lcom/google/protobuf/u;->f:Z

    iget-object v0, p0, Lcom/google/protobuf/u;->b:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v0

    iput-object v0, p0, Lcom/google/protobuf/u;->g:[B

    iget-object v0, p0, Lcom/google/protobuf/u;->b:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->arrayOffset()I

    move-result v0

    iput v0, p0, Lcom/google/protobuf/u;->h:I

    goto :goto_46

    :cond_39
    iput-boolean v3, p0, Lcom/google/protobuf/u;->f:Z

    iget-object v0, p0, Lcom/google/protobuf/u;->b:Ljava/nio/ByteBuffer;

    invoke-static {v0}, Lcom/google/protobuf/x0;->b(Ljava/nio/ByteBuffer;)J

    move-result-wide v2

    iput-wide v2, p0, Lcom/google/protobuf/u;->i:J

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/google/protobuf/u;->g:[B

    :goto_46
    return v1
.end method

.method public final b(I)V
    .registers 3

    iget v0, p0, Lcom/google/protobuf/u;->e:I

    add-int/2addr v0, p1

    iput v0, p0, Lcom/google/protobuf/u;->e:I

    iget-object p1, p0, Lcom/google/protobuf/u;->b:Ljava/nio/ByteBuffer;

    invoke-virtual {p1}, Ljava/nio/Buffer;->limit()I

    move-result p1

    if-ne v0, p1, :cond_10

    invoke-virtual {p0}, Lcom/google/protobuf/u;->a()Z

    :cond_10
    return-void
.end method

.method public final read()I
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget v0, p0, Lcom/google/protobuf/u;->d:I

    iget v1, p0, Lcom/google/protobuf/u;->c:I

    if-ne v0, v1, :cond_8

    const/4 v0, -0x1

    return v0

    :cond_8
    iget-boolean v0, p0, Lcom/google/protobuf/u;->f:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_1c

    iget-object v0, p0, Lcom/google/protobuf/u;->g:[B

    iget v2, p0, Lcom/google/protobuf/u;->e:I

    iget v3, p0, Lcom/google/protobuf/u;->h:I

    add-int/2addr v2, v3

    aget-byte v0, v0, v2

    and-int/lit16 v0, v0, 0xff

    invoke-virtual {p0, v1}, Lcom/google/protobuf/u;->b(I)V

    return v0

    :cond_1c
    iget v0, p0, Lcom/google/protobuf/u;->e:I

    int-to-long v2, v0

    iget-wide v4, p0, Lcom/google/protobuf/u;->i:J

    add-long/2addr v2, v4

    sget-object v0, Lcom/google/protobuf/x0;->c:Lcom/google/protobuf/x0$e;

    invoke-virtual {v0, v2, v3}, Lcom/google/protobuf/x0$e;->f(J)B

    move-result v0

    and-int/lit16 v0, v0, 0xff

    invoke-virtual {p0, v1}, Lcom/google/protobuf/u;->b(I)V

    return v0
.end method

.method public final read([BII)I
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget v0, p0, Lcom/google/protobuf/u;->d:I

    iget v1, p0, Lcom/google/protobuf/u;->c:I

    if-ne v0, v1, :cond_8

    const/4 p1, -0x1

    return p1

    :cond_8
    iget-object v0, p0, Lcom/google/protobuf/u;->b:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/Buffer;->limit()I

    move-result v0

    iget v1, p0, Lcom/google/protobuf/u;->e:I

    sub-int/2addr v0, v1

    if-le p3, v0, :cond_14

    move p3, v0

    :cond_14
    iget-boolean v0, p0, Lcom/google/protobuf/u;->f:Z

    if-eqz v0, :cond_24

    iget-object v0, p0, Lcom/google/protobuf/u;->g:[B

    iget v2, p0, Lcom/google/protobuf/u;->h:I

    add-int/2addr v1, v2

    invoke-static {v0, v1, p1, p2, p3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    invoke-virtual {p0, p3}, Lcom/google/protobuf/u;->b(I)V

    return p3

    :cond_24
    iget-object v0, p0, Lcom/google/protobuf/u;->b:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/Buffer;->position()I

    move-result v0

    iget-object v1, p0, Lcom/google/protobuf/u;->b:Ljava/nio/ByteBuffer;

    iget v2, p0, Lcom/google/protobuf/u;->e:I

    invoke-virtual {v1, v2}, Ljava/nio/Buffer;->position(I)Ljava/nio/Buffer;

    iget-object v1, p0, Lcom/google/protobuf/u;->b:Ljava/nio/ByteBuffer;

    invoke-virtual {v1, p1, p2, p3}, Ljava/nio/ByteBuffer;->get([BII)Ljava/nio/ByteBuffer;

    iget-object p1, p0, Lcom/google/protobuf/u;->b:Ljava/nio/ByteBuffer;

    invoke-virtual {p1, v0}, Ljava/nio/Buffer;->position(I)Ljava/nio/Buffer;

    invoke-virtual {p0, p3}, Lcom/google/protobuf/u;->b(I)V

    return p3
.end method
