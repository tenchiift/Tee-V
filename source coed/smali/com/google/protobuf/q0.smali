###### Class com.google.protobuf.q0 (com.google.protobuf.q0)
.class public final Lcom/google/protobuf/q0;
.super Lcom/google/protobuf/ByteString;


# static fields
.field public static final f:[I


# instance fields
.field public final a:I

.field public final b:Lcom/google/protobuf/ByteString;

.field public final c:Lcom/google/protobuf/ByteString;

.field public final d:I

.field public final e:I


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/16 v0, 0x2f

    new-array v0, v0, [I

    fill-array-data v0, :array_a

    sput-object v0, Lcom/google/protobuf/q0;->f:[I

    return-void

    :array_a
    .array-data 4
        0x1
        0x1
        0x2
        0x3
        0x5
        0x8
        0xd
        0x15
        0x22
        0x37
        0x59
        0x90
        0xe9
        0x179
        0x262
        0x3db
        0x63d
        0xa18
        0x1055
        0x1a6d
        0x2ac2
        0x452f
        0x6ff1
        0xb520
        0x12511
        0x1da31
        0x2ff42
        0x4d973
        0x7d8b5
        0xcb228
        0x148add
        0x213d05
        0x35c7e2
        0x5704e7
        0x8cccc9
        0xe3d1b0
        0x1709e79
        0x2547029
        0x3c50ea2
        0x6197ecb
        0x9de8d6d
        0xff80c38
        0x19d699a5
        0x29cea5dd
        0x43a53f82
        0x6d73e55f
        0x7fffffff
    .end array-data
.end method

.method public constructor <init>(Lcom/google/protobuf/ByteString;Lcom/google/protobuf/ByteString;)V
    .registers 5

    invoke-direct {p0}, Lcom/google/protobuf/ByteString;-><init>()V

    iput-object p1, p0, Lcom/google/protobuf/q0;->b:Lcom/google/protobuf/ByteString;

    iput-object p2, p0, Lcom/google/protobuf/q0;->c:Lcom/google/protobuf/ByteString;

    invoke-virtual {p1}, Lcom/google/protobuf/ByteString;->size()I

    move-result v0

    iput v0, p0, Lcom/google/protobuf/q0;->d:I

    invoke-virtual {p2}, Lcom/google/protobuf/ByteString;->size()I

    move-result v1

    add-int/2addr v1, v0

    iput v1, p0, Lcom/google/protobuf/q0;->a:I

    invoke-virtual {p1}, Lcom/google/protobuf/ByteString;->getTreeDepth()I

    move-result p1

    invoke-virtual {p2}, Lcom/google/protobuf/ByteString;->getTreeDepth()I

    move-result p2

    invoke-static {p1, p2}, Ljava/lang/Math;->max(II)I

    move-result p1

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lcom/google/protobuf/q0;->e:I

    return-void
.end method

.method public static a(I)I
    .registers 2

    const/16 v0, 0x2f

    if-lt p0, v0, :cond_8

    const p0, 0x7fffffff

    return p0

    :cond_8
    sget-object v0, Lcom/google/protobuf/q0;->f:[I

    aget p0, v0, p0

    return p0
.end method


# virtual methods
.method public final asReadOnlyByteBuffer()Ljava/nio/ByteBuffer;
    .registers 2

    invoke-virtual {p0}, Lcom/google/protobuf/ByteString;->toByteArray()[B

    move-result-object v0

    invoke-static {v0}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->asReadOnlyBuffer()Ljava/nio/ByteBuffer;

    move-result-object v0

    return-object v0
.end method

.method public final asReadOnlyByteBufferList()Ljava/util/List;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/nio/ByteBuffer;",
            ">;"
        }
    .end annotation

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    new-instance v1, Ljava/util/ArrayDeque;

    iget v2, p0, Lcom/google/protobuf/q0;->e:I

    invoke-direct {v1, v2}, Ljava/util/ArrayDeque;-><init>(I)V

    invoke-virtual {v1, p0}, Ljava/util/ArrayDeque;->push(Ljava/lang/Object;)V

    iget-object v2, p0, Lcom/google/protobuf/q0;->b:Lcom/google/protobuf/ByteString;

    :goto_11
    instance-of v3, v2, Lcom/google/protobuf/q0;

    if-eqz v3, :cond_1d

    check-cast v2, Lcom/google/protobuf/q0;

    invoke-virtual {v1, v2}, Ljava/util/ArrayDeque;->push(Ljava/lang/Object;)V

    iget-object v2, v2, Lcom/google/protobuf/q0;->b:Lcom/google/protobuf/ByteString;

    goto :goto_11

    :cond_1d
    check-cast v2, Lcom/google/protobuf/ByteString$h;

    :goto_1f
    if-eqz v2, :cond_23

    const/4 v3, 0x1

    goto :goto_24

    :cond_23
    const/4 v3, 0x0

    :goto_24
    if-eqz v3, :cond_5b

    if-eqz v2, :cond_55

    :cond_28
    invoke-virtual {v1}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_30

    const/4 v3, 0x0

    goto :goto_4c

    :cond_30
    invoke-virtual {v1}, Ljava/util/ArrayDeque;->pop()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/google/protobuf/q0;

    iget-object v3, v3, Lcom/google/protobuf/q0;->c:Lcom/google/protobuf/ByteString;

    :goto_38
    instance-of v4, v3, Lcom/google/protobuf/q0;

    if-eqz v4, :cond_44

    check-cast v3, Lcom/google/protobuf/q0;

    invoke-virtual {v1, v3}, Ljava/util/ArrayDeque;->push(Ljava/lang/Object;)V

    iget-object v3, v3, Lcom/google/protobuf/q0;->b:Lcom/google/protobuf/ByteString;

    goto :goto_38

    :cond_44
    check-cast v3, Lcom/google/protobuf/ByteString$h;

    invoke-virtual {v3}, Lcom/google/protobuf/ByteString;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_28

    :goto_4c
    invoke-virtual {v2}, Lcom/google/protobuf/ByteString;->asReadOnlyByteBuffer()Ljava/nio/ByteBuffer;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move-object v2, v3

    goto :goto_1f

    :cond_55
    new-instance v0, Ljava/util/NoSuchElementException;

    invoke-direct {v0}, Ljava/util/NoSuchElementException;-><init>()V

    throw v0

    :cond_5b
    return-object v0
.end method

.method public final byteAt(I)B
    .registers 3

    iget v0, p0, Lcom/google/protobuf/q0;->a:I

    invoke-static {p1, v0}, Lcom/google/protobuf/ByteString;->checkIndex(II)V

    invoke-virtual {p0, p1}, Lcom/google/protobuf/q0;->internalByteAt(I)B

    move-result p1

    return p1
.end method

.method public final copyTo(Ljava/nio/ByteBuffer;)V
    .registers 3

    iget-object v0, p0, Lcom/google/protobuf/q0;->b:Lcom/google/protobuf/ByteString;

    invoke-virtual {v0, p1}, Lcom/google/protobuf/ByteString;->copyTo(Ljava/nio/ByteBuffer;)V

    iget-object v0, p0, Lcom/google/protobuf/q0;->c:Lcom/google/protobuf/ByteString;

    invoke-virtual {v0, p1}, Lcom/google/protobuf/ByteString;->copyTo(Ljava/nio/ByteBuffer;)V

    return-void
.end method

.method public final copyToInternal([BIII)V
    .registers 8

    add-int v0, p2, p4

    iget-object v1, p0, Lcom/google/protobuf/q0;->b:Lcom/google/protobuf/ByteString;

    iget v2, p0, Lcom/google/protobuf/q0;->d:I

    if-gt v0, v2, :cond_c

    invoke-virtual {v1, p1, p2, p3, p4}, Lcom/google/protobuf/ByteString;->copyToInternal([BIII)V

    return-void

    :cond_c
    iget-object v0, p0, Lcom/google/protobuf/q0;->c:Lcom/google/protobuf/ByteString;

    if-lt p2, v2, :cond_15

    sub-int/2addr p2, v2

    invoke-virtual {v0, p1, p2, p3, p4}, Lcom/google/protobuf/ByteString;->copyToInternal([BIII)V

    return-void

    :cond_15
    sub-int/2addr v2, p2

    invoke-virtual {v1, p1, p2, p3, v2}, Lcom/google/protobuf/ByteString;->copyToInternal([BIII)V

    add-int/2addr p3, v2

    sub-int/2addr p4, v2

    const/4 p2, 0x0

    invoke-virtual {v0, p1, p2, p3, p4}, Lcom/google/protobuf/ByteString;->copyToInternal([BIII)V

    return-void
.end method

.method public final equals(Ljava/lang/Object;)Z
    .registers 14

    if-ne p1, p0, :cond_3

    goto :goto_5c

    :cond_3
    instance-of v0, p1, Lcom/google/protobuf/ByteString;

    const/4 v1, 0x0

    if-nez v0, :cond_9

    goto :goto_56

    :cond_9
    check-cast p1, Lcom/google/protobuf/ByteString;

    invoke-virtual {p1}, Lcom/google/protobuf/ByteString;->size()I

    move-result v0

    iget v2, p0, Lcom/google/protobuf/q0;->a:I

    if-eq v2, v0, :cond_14

    goto :goto_56

    :cond_14
    if-nez v2, :cond_17

    goto :goto_5c

    :cond_17
    invoke-virtual {p0}, Lcom/google/protobuf/ByteString;->peekCachedHashCode()I

    move-result v0

    invoke-virtual {p1}, Lcom/google/protobuf/ByteString;->peekCachedHashCode()I

    move-result v3

    if-eqz v0, :cond_26

    if-eqz v3, :cond_26

    if-eq v0, v3, :cond_26

    goto :goto_56

    :cond_26
    new-instance v0, Lcom/google/protobuf/q0$c;

    invoke-direct {v0, p0}, Lcom/google/protobuf/q0$c;-><init>(Lcom/google/protobuf/ByteString;)V

    invoke-virtual {v0}, Lcom/google/protobuf/q0$c;->a()Lcom/google/protobuf/ByteString$h;

    move-result-object v3

    new-instance v4, Lcom/google/protobuf/q0$c;

    invoke-direct {v4, p1}, Lcom/google/protobuf/q0$c;-><init>(Lcom/google/protobuf/ByteString;)V

    invoke-virtual {v4}, Lcom/google/protobuf/q0$c;->a()Lcom/google/protobuf/ByteString$h;

    move-result-object p1

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    :goto_3b
    invoke-virtual {v3}, Lcom/google/protobuf/ByteString;->size()I

    move-result v8

    sub-int/2addr v8, v5

    invoke-virtual {p1}, Lcom/google/protobuf/ByteString;->size()I

    move-result v9

    sub-int/2addr v9, v6

    invoke-static {v8, v9}, Ljava/lang/Math;->min(II)I

    move-result v10

    if-nez v5, :cond_50

    invoke-virtual {v3, p1, v6, v10}, Lcom/google/protobuf/ByteString$h;->a(Lcom/google/protobuf/ByteString$h;II)Z

    move-result v11

    goto :goto_54

    :cond_50
    invoke-virtual {p1, v3, v5, v10}, Lcom/google/protobuf/ByteString$h;->a(Lcom/google/protobuf/ByteString$h;II)Z

    move-result v11

    :goto_54
    if-nez v11, :cond_57

    :goto_56
    return v1

    :cond_57
    add-int/2addr v7, v10

    if-lt v7, v2, :cond_64

    if-ne v7, v2, :cond_5e

    :goto_5c
    const/4 p1, 0x1

    return p1

    :cond_5e
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1}, Ljava/lang/IllegalStateException;-><init>()V

    throw p1

    :cond_64
    if-ne v10, v8, :cond_6c

    invoke-virtual {v0}, Lcom/google/protobuf/q0$c;->a()Lcom/google/protobuf/ByteString$h;

    move-result-object v3

    const/4 v5, 0x0

    goto :goto_6d

    :cond_6c
    add-int/2addr v5, v10

    :goto_6d
    if-ne v10, v9, :cond_75

    invoke-virtual {v4}, Lcom/google/protobuf/q0$c;->a()Lcom/google/protobuf/ByteString$h;

    move-result-object p1

    const/4 v6, 0x0

    goto :goto_3b

    :cond_75
    add-int/2addr v6, v10

    goto :goto_3b
.end method

.method public final getTreeDepth()I
    .registers 2

    iget v0, p0, Lcom/google/protobuf/q0;->e:I

    return v0
.end method

.method public final internalByteAt(I)B
    .registers 4

    iget v0, p0, Lcom/google/protobuf/q0;->d:I

    if-ge p1, v0, :cond_b

    iget-object v0, p0, Lcom/google/protobuf/q0;->b:Lcom/google/protobuf/ByteString;

    invoke-virtual {v0, p1}, Lcom/google/protobuf/ByteString;->internalByteAt(I)B

    move-result p1

    return p1

    :cond_b
    iget-object v1, p0, Lcom/google/protobuf/q0;->c:Lcom/google/protobuf/ByteString;

    sub-int/2addr p1, v0

    invoke-virtual {v1, p1}, Lcom/google/protobuf/ByteString;->internalByteAt(I)B

    move-result p1

    return p1
.end method

.method public final isBalanced()Z
    .registers 3

    iget v0, p0, Lcom/google/protobuf/q0;->e:I

    invoke-static {v0}, Lcom/google/protobuf/q0;->a(I)I

    move-result v0

    iget v1, p0, Lcom/google/protobuf/q0;->a:I

    if-lt v1, v0, :cond_c

    const/4 v0, 0x1

    return v0

    :cond_c
    const/4 v0, 0x0

    return v0
.end method

.method public final isValidUtf8()Z
    .registers 5

    iget v0, p0, Lcom/google/protobuf/q0;->d:I

    iget-object v1, p0, Lcom/google/protobuf/q0;->b:Lcom/google/protobuf/ByteString;

    const/4 v2, 0x0

    invoke-virtual {v1, v2, v2, v0}, Lcom/google/protobuf/ByteString;->partialIsValidUtf8(III)I

    move-result v0

    iget-object v1, p0, Lcom/google/protobuf/q0;->c:Lcom/google/protobuf/ByteString;

    invoke-virtual {v1}, Lcom/google/protobuf/ByteString;->size()I

    move-result v3

    invoke-virtual {v1, v0, v2, v3}, Lcom/google/protobuf/ByteString;->partialIsValidUtf8(III)I

    move-result v0

    if-nez v0, :cond_17

    const/4 v0, 0x1

    return v0

    :cond_17
    return v2
.end method

.method public final iterator()Lcom/google/protobuf/ByteString$ByteIterator;
    .registers 2

    new-instance v0, Lcom/google/protobuf/q0$a;

    invoke-direct {v0, p0}, Lcom/google/protobuf/q0$a;-><init>(Lcom/google/protobuf/q0;)V

    return-object v0
.end method

.method public final iterator()Ljava/util/Iterator;
    .registers 2

    new-instance v0, Lcom/google/protobuf/q0$a;

    invoke-direct {v0, p0}, Lcom/google/protobuf/q0$a;-><init>(Lcom/google/protobuf/q0;)V

    return-object v0
.end method

.method public final newCodedInput()Lcom/google/protobuf/CodedInputStream;
    .registers 3

    invoke-virtual {p0}, Lcom/google/protobuf/q0;->asReadOnlyByteBufferList()Ljava/util/List;

    move-result-object v0

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/google/protobuf/CodedInputStream;->newInstance(Ljava/lang/Iterable;Z)Lcom/google/protobuf/CodedInputStream;

    move-result-object v0

    return-object v0
.end method

.method public final newInput()Ljava/io/InputStream;
    .registers 2

    new-instance v0, Lcom/google/protobuf/q0$d;

    invoke-direct {v0, p0}, Lcom/google/protobuf/q0$d;-><init>(Lcom/google/protobuf/q0;)V

    return-object v0
.end method

.method public final partialHash(III)I
    .registers 7

    add-int v0, p2, p3

    iget-object v1, p0, Lcom/google/protobuf/q0;->b:Lcom/google/protobuf/ByteString;

    iget v2, p0, Lcom/google/protobuf/q0;->d:I

    if-gt v0, v2, :cond_d

    invoke-virtual {v1, p1, p2, p3}, Lcom/google/protobuf/ByteString;->partialHash(III)I

    move-result p1

    return p1

    :cond_d
    iget-object v0, p0, Lcom/google/protobuf/q0;->c:Lcom/google/protobuf/ByteString;

    if-lt p2, v2, :cond_17

    sub-int/2addr p2, v2

    invoke-virtual {v0, p1, p2, p3}, Lcom/google/protobuf/ByteString;->partialHash(III)I

    move-result p1

    return p1

    :cond_17
    sub-int/2addr v2, p2

    invoke-virtual {v1, p1, p2, v2}, Lcom/google/protobuf/ByteString;->partialHash(III)I

    move-result p1

    const/4 p2, 0x0

    sub-int/2addr p3, v2

    invoke-virtual {v0, p1, p2, p3}, Lcom/google/protobuf/ByteString;->partialHash(III)I

    move-result p1

    return p1
.end method

.method public final partialIsValidUtf8(III)I
    .registers 7

    add-int v0, p2, p3

    iget-object v1, p0, Lcom/google/protobuf/q0;->b:Lcom/google/protobuf/ByteString;

    iget v2, p0, Lcom/google/protobuf/q0;->d:I

    if-gt v0, v2, :cond_d

    invoke-virtual {v1, p1, p2, p3}, Lcom/google/protobuf/ByteString;->partialIsValidUtf8(III)I

    move-result p1

    return p1

    :cond_d
    iget-object v0, p0, Lcom/google/protobuf/q0;->c:Lcom/google/protobuf/ByteString;

    if-lt p2, v2, :cond_17

    sub-int/2addr p2, v2

    invoke-virtual {v0, p1, p2, p3}, Lcom/google/protobuf/ByteString;->partialIsValidUtf8(III)I

    move-result p1

    return p1

    :cond_17
    sub-int/2addr v2, p2

    invoke-virtual {v1, p1, p2, v2}, Lcom/google/protobuf/ByteString;->partialIsValidUtf8(III)I

    move-result p1

    const/4 p2, 0x0

    sub-int/2addr p3, v2

    invoke-virtual {v0, p1, p2, p3}, Lcom/google/protobuf/ByteString;->partialIsValidUtf8(III)I

    move-result p1

    return p1
.end method

.method public final size()I
    .registers 2

    iget v0, p0, Lcom/google/protobuf/q0;->a:I

    return v0
.end method

.method public final substring(II)Lcom/google/protobuf/ByteString;
    .registers 6

    iget v0, p0, Lcom/google/protobuf/q0;->a:I

    invoke-static {p1, p2, v0}, Lcom/google/protobuf/ByteString;->checkRange(III)I

    move-result v1

    if-nez v1, :cond_b

    sget-object p1, Lcom/google/protobuf/ByteString;->EMPTY:Lcom/google/protobuf/ByteString;

    return-object p1

    :cond_b
    if-ne v1, v0, :cond_e

    return-object p0

    :cond_e
    iget-object v0, p0, Lcom/google/protobuf/q0;->b:Lcom/google/protobuf/ByteString;

    iget v1, p0, Lcom/google/protobuf/q0;->d:I

    if-gt p2, v1, :cond_19

    invoke-virtual {v0, p1, p2}, Lcom/google/protobuf/ByteString;->substring(II)Lcom/google/protobuf/ByteString;

    move-result-object p1

    return-object p1

    :cond_19
    iget-object v2, p0, Lcom/google/protobuf/q0;->c:Lcom/google/protobuf/ByteString;

    if-lt p1, v1, :cond_24

    sub-int/2addr p1, v1

    sub-int/2addr p2, v1

    invoke-virtual {v2, p1, p2}, Lcom/google/protobuf/ByteString;->substring(II)Lcom/google/protobuf/ByteString;

    move-result-object p1

    return-object p1

    :cond_24
    invoke-virtual {v0, p1}, Lcom/google/protobuf/ByteString;->substring(I)Lcom/google/protobuf/ByteString;

    move-result-object p1

    const/4 v0, 0x0

    sub-int/2addr p2, v1

    invoke-virtual {v2, v0, p2}, Lcom/google/protobuf/ByteString;->substring(II)Lcom/google/protobuf/ByteString;

    move-result-object p2

    new-instance v0, Lcom/google/protobuf/q0;

    invoke-direct {v0, p1, p2}, Lcom/google/protobuf/q0;-><init>(Lcom/google/protobuf/ByteString;Lcom/google/protobuf/ByteString;)V

    return-object v0
.end method

.method public final toStringInternal(Ljava/nio/charset/Charset;)Ljava/lang/String;
    .registers 4

    new-instance v0, Ljava/lang/String;

    invoke-virtual {p0}, Lcom/google/protobuf/ByteString;->toByteArray()[B

    move-result-object v1

    invoke-direct {v0, v1, p1}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    return-object v0
.end method

.method public final writeTo(Lcom/google/protobuf/ByteOutput;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcom/google/protobuf/q0;->b:Lcom/google/protobuf/ByteString;

    invoke-virtual {v0, p1}, Lcom/google/protobuf/ByteString;->writeTo(Lcom/google/protobuf/ByteOutput;)V

    iget-object v0, p0, Lcom/google/protobuf/q0;->c:Lcom/google/protobuf/ByteString;

    invoke-virtual {v0, p1}, Lcom/google/protobuf/ByteString;->writeTo(Lcom/google/protobuf/ByteOutput;)V

    return-void
.end method

.method public final writeTo(Ljava/io/OutputStream;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcom/google/protobuf/q0;->b:Lcom/google/protobuf/ByteString;

    invoke-virtual {v0, p1}, Lcom/google/protobuf/ByteString;->writeTo(Ljava/io/OutputStream;)V

    iget-object v0, p0, Lcom/google/protobuf/q0;->c:Lcom/google/protobuf/ByteString;

    invoke-virtual {v0, p1}, Lcom/google/protobuf/ByteString;->writeTo(Ljava/io/OutputStream;)V

    return-void
.end method

.method public final writeToInternal(Ljava/io/OutputStream;II)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    add-int v0, p2, p3

    iget-object v1, p0, Lcom/google/protobuf/q0;->b:Lcom/google/protobuf/ByteString;

    iget v2, p0, Lcom/google/protobuf/q0;->d:I

    if-gt v0, v2, :cond_c

    invoke-virtual {v1, p1, p2, p3}, Lcom/google/protobuf/ByteString;->writeToInternal(Ljava/io/OutputStream;II)V

    return-void

    :cond_c
    iget-object v0, p0, Lcom/google/protobuf/q0;->c:Lcom/google/protobuf/ByteString;

    if-lt p2, v2, :cond_15

    sub-int/2addr p2, v2

    invoke-virtual {v0, p1, p2, p3}, Lcom/google/protobuf/ByteString;->writeToInternal(Ljava/io/OutputStream;II)V

    return-void

    :cond_15
    sub-int/2addr v2, p2

    invoke-virtual {v1, p1, p2, v2}, Lcom/google/protobuf/ByteString;->writeToInternal(Ljava/io/OutputStream;II)V

    const/4 p2, 0x0

    sub-int/2addr p3, v2

    invoke-virtual {v0, p1, p2, p3}, Lcom/google/protobuf/ByteString;->writeToInternal(Ljava/io/OutputStream;II)V

    return-void
.end method

.method public final writeToReverse(Lcom/google/protobuf/ByteOutput;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcom/google/protobuf/q0;->c:Lcom/google/protobuf/ByteString;

    invoke-virtual {v0, p1}, Lcom/google/protobuf/ByteString;->writeToReverse(Lcom/google/protobuf/ByteOutput;)V

    iget-object v0, p0, Lcom/google/protobuf/q0;->b:Lcom/google/protobuf/ByteString;

    invoke-virtual {v0, p1}, Lcom/google/protobuf/ByteString;->writeToReverse(Lcom/google/protobuf/ByteOutput;)V

    return-void
.end method

###### Class com.google.protobuf.q0.a (com.google.protobuf.q0$a)
.class public final Lcom/google/protobuf/q0$a;
.super Lcom/google/protobuf/ByteString$c;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final a:Lcom/google/protobuf/q0$c;

.field public b:Lcom/google/protobuf/ByteString$ByteIterator;


# direct methods
.method public constructor <init>(Lcom/google/protobuf/q0;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lcom/google/protobuf/q0$c;

    invoke-direct {v0, p1}, Lcom/google/protobuf/q0$c;-><init>(Lcom/google/protobuf/ByteString;)V

    iput-object v0, p0, Lcom/google/protobuf/q0$a;->a:Lcom/google/protobuf/q0$c;

    invoke-virtual {p0}, Lcom/google/protobuf/q0$a;->a()Lcom/google/protobuf/ByteString$ByteIterator;

    move-result-object p1

    iput-object p1, p0, Lcom/google/protobuf/q0$a;->b:Lcom/google/protobuf/ByteString$ByteIterator;

    return-void
.end method


# virtual methods
.method public final a()Lcom/google/protobuf/ByteString$ByteIterator;
    .registers 3

    iget-object v0, p0, Lcom/google/protobuf/q0$a;->a:Lcom/google/protobuf/q0$c;

    invoke-virtual {v0}, Lcom/google/protobuf/q0$c;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_11

    invoke-virtual {v0}, Lcom/google/protobuf/q0$c;->a()Lcom/google/protobuf/ByteString$h;

    move-result-object v0

    invoke-virtual {v0}, Lcom/google/protobuf/ByteString;->iterator()Lcom/google/protobuf/ByteString$ByteIterator;

    move-result-object v0

    return-object v0

    :cond_11
    const/4 v0, 0x0

    return-object v0
.end method

.method public final hasNext()Z
    .registers 2

    iget-object v0, p0, Lcom/google/protobuf/q0$a;->b:Lcom/google/protobuf/ByteString$ByteIterator;

    if-eqz v0, :cond_6

    const/4 v0, 0x1

    return v0

    :cond_6
    const/4 v0, 0x0

    return v0
.end method

.method public final nextByte()B
    .registers 3

    iget-object v0, p0, Lcom/google/protobuf/q0$a;->b:Lcom/google/protobuf/ByteString$ByteIterator;

    if-eqz v0, :cond_17

    invoke-interface {v0}, Lcom/google/protobuf/ByteString$ByteIterator;->nextByte()B

    move-result v0

    iget-object v1, p0, Lcom/google/protobuf/q0$a;->b:Lcom/google/protobuf/ByteString$ByteIterator;

    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_16

    invoke-virtual {p0}, Lcom/google/protobuf/q0$a;->a()Lcom/google/protobuf/ByteString$ByteIterator;

    move-result-object v1

    iput-object v1, p0, Lcom/google/protobuf/q0$a;->b:Lcom/google/protobuf/ByteString$ByteIterator;

    :cond_16
    return v0

    :cond_17
    new-instance v0, Ljava/util/NoSuchElementException;

    invoke-direct {v0}, Ljava/util/NoSuchElementException;-><init>()V

    throw v0
.end method

###### Class com.google.protobuf.q0.b (com.google.protobuf.q0$b)
.class public final Lcom/google/protobuf/q0$b;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "b"
.end annotation


# instance fields
.field public final a:Ljava/util/ArrayDeque;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayDeque<",
            "Lcom/google/protobuf/ByteString;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/ArrayDeque;

    invoke-direct {v0}, Ljava/util/ArrayDeque;-><init>()V

    iput-object v0, p0, Lcom/google/protobuf/q0$b;->a:Ljava/util/ArrayDeque;

    return-void
.end method


# virtual methods
.method public final a(Lcom/google/protobuf/ByteString;)V
    .registers 7

    invoke-virtual {p1}, Lcom/google/protobuf/ByteString;->isBalanced()Z

    move-result v0

    if-eqz v0, :cond_9c

    invoke-virtual {p1}, Lcom/google/protobuf/ByteString;->size()I

    move-result v0

    sget-object v1, Lcom/google/protobuf/q0;->f:[I

    invoke-static {v1, v0}, Ljava/util/Arrays;->binarySearch([II)I

    move-result v0

    if-gez v0, :cond_17

    add-int/lit8 v0, v0, 0x1

    neg-int v0, v0

    add-int/lit8 v0, v0, -0x1

    :cond_17
    add-int/lit8 v1, v0, 0x1

    invoke-static {v1}, Lcom/google/protobuf/q0;->a(I)I

    move-result v1

    iget-object v2, p0, Lcom/google/protobuf/q0$b;->a:Ljava/util/ArrayDeque;

    invoke-virtual {v2}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_98

    invoke-virtual {v2}, Ljava/util/ArrayDeque;->peek()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/google/protobuf/ByteString;

    invoke-virtual {v3}, Lcom/google/protobuf/ByteString;->size()I

    move-result v3

    if-lt v3, v1, :cond_32

    goto :goto_98

    :cond_32
    invoke-static {v0}, Lcom/google/protobuf/q0;->a(I)I

    move-result v0

    invoke-virtual {v2}, Ljava/util/ArrayDeque;->pop()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/google/protobuf/ByteString;

    :goto_3c
    invoke-virtual {v2}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_5b

    invoke-virtual {v2}, Ljava/util/ArrayDeque;->peek()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/google/protobuf/ByteString;

    invoke-virtual {v3}, Lcom/google/protobuf/ByteString;->size()I

    move-result v3

    if-ge v3, v0, :cond_5b

    invoke-virtual {v2}, Ljava/util/ArrayDeque;->pop()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/google/protobuf/ByteString;

    new-instance v4, Lcom/google/protobuf/q0;

    invoke-direct {v4, v3, v1}, Lcom/google/protobuf/q0;-><init>(Lcom/google/protobuf/ByteString;Lcom/google/protobuf/ByteString;)V

    move-object v1, v4

    goto :goto_3c

    :cond_5b
    new-instance v0, Lcom/google/protobuf/q0;

    invoke-direct {v0, v1, p1}, Lcom/google/protobuf/q0;-><init>(Lcom/google/protobuf/ByteString;Lcom/google/protobuf/ByteString;)V

    :goto_60
    invoke-virtual {v2}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_94

    iget p1, v0, Lcom/google/protobuf/q0;->a:I

    sget-object v1, Lcom/google/protobuf/q0;->f:[I

    invoke-static {v1, p1}, Ljava/util/Arrays;->binarySearch([II)I

    move-result p1

    if-gez p1, :cond_75

    add-int/lit8 p1, p1, 0x1

    neg-int p1, p1

    add-int/lit8 p1, p1, -0x1

    :cond_75
    add-int/lit8 p1, p1, 0x1

    invoke-static {p1}, Lcom/google/protobuf/q0;->a(I)I

    move-result p1

    invoke-virtual {v2}, Ljava/util/ArrayDeque;->peek()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/google/protobuf/ByteString;

    invoke-virtual {v1}, Lcom/google/protobuf/ByteString;->size()I

    move-result v1

    if-ge v1, p1, :cond_94

    invoke-virtual {v2}, Ljava/util/ArrayDeque;->pop()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/google/protobuf/ByteString;

    new-instance v1, Lcom/google/protobuf/q0;

    invoke-direct {v1, p1, v0}, Lcom/google/protobuf/q0;-><init>(Lcom/google/protobuf/ByteString;Lcom/google/protobuf/ByteString;)V

    move-object v0, v1

    goto :goto_60

    :cond_94
    invoke-virtual {v2, v0}, Ljava/util/ArrayDeque;->push(Ljava/lang/Object;)V

    return-void

    :cond_98
    :goto_98
    invoke-virtual {v2, p1}, Ljava/util/ArrayDeque;->push(Ljava/lang/Object;)V

    return-void

    :cond_9c
    instance-of v0, p1, Lcom/google/protobuf/q0;

    if-eqz v0, :cond_ad

    check-cast p1, Lcom/google/protobuf/q0;

    iget-object v0, p1, Lcom/google/protobuf/q0;->b:Lcom/google/protobuf/ByteString;

    invoke-virtual {p0, v0}, Lcom/google/protobuf/q0$b;->a(Lcom/google/protobuf/ByteString;)V

    iget-object p1, p1, Lcom/google/protobuf/q0;->c:Lcom/google/protobuf/ByteString;

    invoke-virtual {p0, p1}, Lcom/google/protobuf/q0$b;->a(Lcom/google/protobuf/ByteString;)V

    return-void

    :cond_ad
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Has a new type of ByteString been created? Found "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

###### Class com.google.protobuf.q0.c (com.google.protobuf.q0$c)
.class public final Lcom/google/protobuf/q0$c;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/util/Iterator;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "c"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Iterator<",
        "Lcom/google/protobuf/ByteString$h;",
        ">;"
    }
.end annotation


# instance fields
.field public final a:Ljava/util/ArrayDeque;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayDeque<",
            "Lcom/google/protobuf/q0;",
            ">;"
        }
    .end annotation
.end field

.field public b:Lcom/google/protobuf/ByteString$h;


# direct methods
.method public constructor <init>(Lcom/google/protobuf/ByteString;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    instance-of v0, p1, Lcom/google/protobuf/q0;

    if-eqz v0, :cond_2a

    check-cast p1, Lcom/google/protobuf/q0;

    new-instance v0, Ljava/util/ArrayDeque;

    iget v1, p1, Lcom/google/protobuf/q0;->e:I

    invoke-direct {v0, v1}, Ljava/util/ArrayDeque;-><init>(I)V

    iput-object v0, p0, Lcom/google/protobuf/q0$c;->a:Ljava/util/ArrayDeque;

    invoke-virtual {v0, p1}, Ljava/util/ArrayDeque;->push(Ljava/lang/Object;)V

    iget-object p1, p1, Lcom/google/protobuf/q0;->b:Lcom/google/protobuf/ByteString;

    :goto_17
    instance-of v0, p1, Lcom/google/protobuf/q0;

    if-eqz v0, :cond_25

    check-cast p1, Lcom/google/protobuf/q0;

    iget-object v0, p0, Lcom/google/protobuf/q0$c;->a:Ljava/util/ArrayDeque;

    invoke-virtual {v0, p1}, Ljava/util/ArrayDeque;->push(Ljava/lang/Object;)V

    iget-object p1, p1, Lcom/google/protobuf/q0;->b:Lcom/google/protobuf/ByteString;

    goto :goto_17

    :cond_25
    check-cast p1, Lcom/google/protobuf/ByteString$h;

    iput-object p1, p0, Lcom/google/protobuf/q0$c;->b:Lcom/google/protobuf/ByteString$h;

    return-void

    :cond_2a
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/google/protobuf/q0$c;->a:Ljava/util/ArrayDeque;

    check-cast p1, Lcom/google/protobuf/ByteString$h;

    iput-object p1, p0, Lcom/google/protobuf/q0$c;->b:Lcom/google/protobuf/ByteString$h;

    return-void
.end method


# virtual methods
.method public final a()Lcom/google/protobuf/ByteString$h;
    .registers 5

    iget-object v0, p0, Lcom/google/protobuf/q0$c;->b:Lcom/google/protobuf/ByteString$h;

    if-eqz v0, :cond_30

    :cond_4
    iget-object v1, p0, Lcom/google/protobuf/q0$c;->a:Ljava/util/ArrayDeque;

    if-eqz v1, :cond_2c

    invoke-virtual {v1}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_f

    goto :goto_2c

    :cond_f
    invoke-virtual {v1}, Ljava/util/ArrayDeque;->pop()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/google/protobuf/q0;

    iget-object v2, v2, Lcom/google/protobuf/q0;->c:Lcom/google/protobuf/ByteString;

    :goto_17
    instance-of v3, v2, Lcom/google/protobuf/q0;

    if-eqz v3, :cond_23

    check-cast v2, Lcom/google/protobuf/q0;

    invoke-virtual {v1, v2}, Ljava/util/ArrayDeque;->push(Ljava/lang/Object;)V

    iget-object v2, v2, Lcom/google/protobuf/q0;->b:Lcom/google/protobuf/ByteString;

    goto :goto_17

    :cond_23
    check-cast v2, Lcom/google/protobuf/ByteString$h;

    invoke-virtual {v2}, Lcom/google/protobuf/ByteString;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_4

    goto :goto_2d

    :cond_2c
    :goto_2c
    const/4 v2, 0x0

    :goto_2d
    iput-object v2, p0, Lcom/google/protobuf/q0$c;->b:Lcom/google/protobuf/ByteString$h;

    return-object v0

    :cond_30
    new-instance v0, Ljava/util/NoSuchElementException;

    invoke-direct {v0}, Ljava/util/NoSuchElementException;-><init>()V

    throw v0
.end method

.method public final hasNext()Z
    .registers 2

    iget-object v0, p0, Lcom/google/protobuf/q0$c;->b:Lcom/google/protobuf/ByteString$h;

    if-eqz v0, :cond_6

    const/4 v0, 0x1

    return v0

    :cond_6
    const/4 v0, 0x0

    return v0
.end method

.method public final bridge synthetic next()Ljava/lang/Object;
    .registers 2

    invoke-virtual {p0}, Lcom/google/protobuf/q0$c;->a()Lcom/google/protobuf/ByteString$h;

    move-result-object v0

    return-object v0
.end method

.method public final remove()V
    .registers 2

    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

###### Class com.google.protobuf.q0.d (com.google.protobuf.q0$d)
.class public final Lcom/google/protobuf/q0$d;
.super Ljava/io/InputStream;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "d"
.end annotation


# instance fields
.field public a:Lcom/google/protobuf/q0$c;

.field public b:Lcom/google/protobuf/ByteString$h;

.field public c:I

.field public d:I

.field public e:I

.field public f:I

.field public final synthetic g:Lcom/google/protobuf/q0;


# direct methods
.method public constructor <init>(Lcom/google/protobuf/q0;)V
    .registers 3

    iput-object p1, p0, Lcom/google/protobuf/q0$d;->g:Lcom/google/protobuf/q0;

    invoke-direct {p0}, Ljava/io/InputStream;-><init>()V

    new-instance v0, Lcom/google/protobuf/q0$c;

    invoke-direct {v0, p1}, Lcom/google/protobuf/q0$c;-><init>(Lcom/google/protobuf/ByteString;)V

    iput-object v0, p0, Lcom/google/protobuf/q0$d;->a:Lcom/google/protobuf/q0$c;

    invoke-virtual {v0}, Lcom/google/protobuf/q0$c;->a()Lcom/google/protobuf/ByteString$h;

    move-result-object p1

    iput-object p1, p0, Lcom/google/protobuf/q0$d;->b:Lcom/google/protobuf/ByteString$h;

    invoke-virtual {p1}, Lcom/google/protobuf/ByteString;->size()I

    move-result p1

    iput p1, p0, Lcom/google/protobuf/q0$d;->c:I

    const/4 p1, 0x0

    iput p1, p0, Lcom/google/protobuf/q0$d;->d:I

    iput p1, p0, Lcom/google/protobuf/q0$d;->e:I

    return-void
.end method


# virtual methods
.method public final a()V
    .registers 3

    iget-object v0, p0, Lcom/google/protobuf/q0$d;->b:Lcom/google/protobuf/ByteString$h;

    if-eqz v0, :cond_2e

    iget v0, p0, Lcom/google/protobuf/q0$d;->d:I

    iget v1, p0, Lcom/google/protobuf/q0$d;->c:I

    if-ne v0, v1, :cond_2e

    iget v0, p0, Lcom/google/protobuf/q0$d;->e:I

    add-int/2addr v0, v1

    iput v0, p0, Lcom/google/protobuf/q0$d;->e:I

    const/4 v0, 0x0

    iput v0, p0, Lcom/google/protobuf/q0$d;->d:I

    iget-object v1, p0, Lcom/google/protobuf/q0$d;->a:Lcom/google/protobuf/q0$c;

    invoke-virtual {v1}, Lcom/google/protobuf/q0$c;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_29

    iget-object v0, p0, Lcom/google/protobuf/q0$d;->a:Lcom/google/protobuf/q0$c;

    invoke-virtual {v0}, Lcom/google/protobuf/q0$c;->a()Lcom/google/protobuf/ByteString$h;

    move-result-object v0

    iput-object v0, p0, Lcom/google/protobuf/q0$d;->b:Lcom/google/protobuf/ByteString$h;

    invoke-virtual {v0}, Lcom/google/protobuf/ByteString;->size()I

    move-result v0

    iput v0, p0, Lcom/google/protobuf/q0$d;->c:I

    return-void

    :cond_29
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/google/protobuf/q0$d;->b:Lcom/google/protobuf/ByteString$h;

    iput v0, p0, Lcom/google/protobuf/q0$d;->c:I

    :cond_2e
    return-void
.end method

.method public final available()I
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget v0, p0, Lcom/google/protobuf/q0$d;->e:I

    iget v1, p0, Lcom/google/protobuf/q0$d;->d:I

    add-int/2addr v0, v1

    iget-object v1, p0, Lcom/google/protobuf/q0$d;->g:Lcom/google/protobuf/q0;

    iget v1, v1, Lcom/google/protobuf/q0;->a:I

    sub-int/2addr v1, v0

    return v1
.end method

.method public final b(I[BI)I
    .registers 8

    move v0, p3

    :goto_1
    if-lez v0, :cond_25

    invoke-virtual {p0}, Lcom/google/protobuf/q0$d;->a()V

    iget-object v1, p0, Lcom/google/protobuf/q0$d;->b:Lcom/google/protobuf/ByteString$h;

    if-nez v1, :cond_b

    goto :goto_25

    :cond_b
    iget v1, p0, Lcom/google/protobuf/q0$d;->c:I

    iget v2, p0, Lcom/google/protobuf/q0$d;->d:I

    sub-int/2addr v1, v2

    invoke-static {v1, v0}, Ljava/lang/Math;->min(II)I

    move-result v1

    if-eqz p2, :cond_1e

    iget-object v2, p0, Lcom/google/protobuf/q0$d;->b:Lcom/google/protobuf/ByteString$h;

    iget v3, p0, Lcom/google/protobuf/q0$d;->d:I

    invoke-virtual {v2, p2, v3, p1, v1}, Lcom/google/protobuf/ByteString;->copyTo([BIII)V

    add-int/2addr p1, v1

    :cond_1e
    iget v2, p0, Lcom/google/protobuf/q0$d;->d:I

    add-int/2addr v2, v1

    iput v2, p0, Lcom/google/protobuf/q0$d;->d:I

    sub-int/2addr v0, v1

    goto :goto_1

    :cond_25
    :goto_25
    sub-int/2addr p3, v0

    return p3
.end method

.method public final mark(I)V
    .registers 3

    iget p1, p0, Lcom/google/protobuf/q0$d;->e:I

    iget v0, p0, Lcom/google/protobuf/q0$d;->d:I

    add-int/2addr p1, v0

    iput p1, p0, Lcom/google/protobuf/q0$d;->f:I

    return-void
.end method

.method public final markSupported()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public final read()I
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/google/protobuf/q0$d;->a()V

    iget-object v0, p0, Lcom/google/protobuf/q0$d;->b:Lcom/google/protobuf/ByteString$h;

    if-nez v0, :cond_9

    const/4 v0, -0x1

    return v0

    :cond_9
    iget v1, p0, Lcom/google/protobuf/q0$d;->d:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lcom/google/protobuf/q0$d;->d:I

    invoke-virtual {v0, v1}, Lcom/google/protobuf/ByteString;->byteAt(I)B

    move-result v0

    and-int/lit16 v0, v0, 0xff

    return v0
.end method

.method public final read([BII)I
    .registers 5

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    if-ltz p2, :cond_21

    if-ltz p3, :cond_21

    array-length v0, p1

    sub-int/2addr v0, p2

    if-gt p3, v0, :cond_21

    invoke-virtual {p0, p2, p1, p3}, Lcom/google/protobuf/q0$d;->b(I[BI)I

    move-result p1

    if-nez p1, :cond_20

    if-gtz p3, :cond_1f

    iget p2, p0, Lcom/google/protobuf/q0$d;->e:I

    iget p3, p0, Lcom/google/protobuf/q0$d;->d:I

    add-int/2addr p2, p3

    iget-object p3, p0, Lcom/google/protobuf/q0$d;->g:Lcom/google/protobuf/q0;

    iget p3, p3, Lcom/google/protobuf/q0;->a:I

    sub-int/2addr p3, p2

    if-nez p3, :cond_20

    :cond_1f
    const/4 p1, -0x1

    :cond_20
    return p1

    :cond_21
    new-instance p1, Ljava/lang/IndexOutOfBoundsException;

    invoke-direct {p1}, Ljava/lang/IndexOutOfBoundsException;-><init>()V

    throw p1
.end method

.method public final declared-synchronized reset()V
    .registers 4

    monitor-enter p0

    :try_start_1
    new-instance v0, Lcom/google/protobuf/q0$c;

    iget-object v1, p0, Lcom/google/protobuf/q0$d;->g:Lcom/google/protobuf/q0;

    invoke-direct {v0, v1}, Lcom/google/protobuf/q0$c;-><init>(Lcom/google/protobuf/ByteString;)V

    iput-object v0, p0, Lcom/google/protobuf/q0$d;->a:Lcom/google/protobuf/q0$c;

    invoke-virtual {v0}, Lcom/google/protobuf/q0$c;->a()Lcom/google/protobuf/ByteString$h;

    move-result-object v0

    iput-object v0, p0, Lcom/google/protobuf/q0$d;->b:Lcom/google/protobuf/ByteString$h;

    invoke-virtual {v0}, Lcom/google/protobuf/ByteString;->size()I

    move-result v0

    iput v0, p0, Lcom/google/protobuf/q0$d;->c:I

    const/4 v0, 0x0

    iput v0, p0, Lcom/google/protobuf/q0$d;->d:I

    iput v0, p0, Lcom/google/protobuf/q0$d;->e:I

    iget v1, p0, Lcom/google/protobuf/q0$d;->f:I

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v2, v1}, Lcom/google/protobuf/q0$d;->b(I[BI)I
    :try_end_21
    .catchall {:try_start_1 .. :try_end_21} :catchall_23

    monitor-exit p0

    return-void

    :catchall_23
    move-exception v0

    :try_start_24
    monitor-exit p0
    :try_end_25
    .catchall {:try_start_24 .. :try_end_25} :catchall_23

    throw v0
.end method

.method public final skip(J)J
    .registers 6

    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-ltz v2, :cond_17

    const-wide/32 v0, 0x7fffffff

    cmp-long v2, p1, v0

    if-lez v2, :cond_e

    move-wide p1, v0

    :cond_e
    const/4 v0, 0x0

    long-to-int p2, p1

    const/4 p1, 0x0

    invoke-virtual {p0, v0, p1, p2}, Lcom/google/protobuf/q0$d;->b(I[BI)I

    move-result p1

    int-to-long p1, p1

    return-wide p1

    :cond_17
    new-instance p1, Ljava/lang/IndexOutOfBoundsException;

    invoke-direct {p1}, Ljava/lang/IndexOutOfBoundsException;-><init>()V

    throw p1
.end method
