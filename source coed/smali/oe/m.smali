###### Class oe.m (oe.m)
.class public final Loe/m;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/io/Closeable;


# static fields
.field public static final o:Lorg/msgpack/core/buffer/MessageBuffer;


# instance fields
.field public final a:Z

.field public final b:Z

.field public final c:Ljava/nio/charset/CodingErrorAction;

.field public final d:Ljava/nio/charset/CodingErrorAction;

.field public final e:I

.field public final f:I

.field public final g:Lorg/msgpack/core/buffer/MessageBufferInput;

.field public h:Lorg/msgpack/core/buffer/MessageBuffer;

.field public i:I

.field public final j:Lorg/msgpack/core/buffer/MessageBuffer;

.field public k:I

.field public l:Ljava/lang/StringBuilder;

.field public m:Ljava/nio/charset/CharsetDecoder;

.field public n:Ljava/nio/CharBuffer;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/4 v0, 0x0

    new-array v0, v0, [B

    invoke-static {v0}, Lorg/msgpack/core/buffer/MessageBuffer;->wrap([B)Lorg/msgpack/core/buffer/MessageBuffer;

    move-result-object v0

    sput-object v0, Loe/m;->o:Lorg/msgpack/core/buffer/MessageBuffer;

    return-void
.end method

.method public constructor <init>(Lorg/msgpack/core/buffer/MessageBufferInput;Loe/g$c;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    sget-object v0, Loe/m;->o:Lorg/msgpack/core/buffer/MessageBuffer;

    iput-object v0, p0, Loe/m;->h:Lorg/msgpack/core/buffer/MessageBuffer;

    const/16 v0, 0x8

    invoke-static {v0}, Lorg/msgpack/core/buffer/MessageBuffer;->allocate(I)Lorg/msgpack/core/buffer/MessageBuffer;

    move-result-object v0

    iput-object v0, p0, Loe/m;->j:Lorg/msgpack/core/buffer/MessageBuffer;

    iput-object p1, p0, Loe/m;->g:Lorg/msgpack/core/buffer/MessageBufferInput;

    iget-boolean p1, p2, Loe/g$c;->a:Z

    iput-boolean p1, p0, Loe/m;->a:Z

    iget-boolean p1, p2, Loe/g$c;->b:Z

    iput-boolean p1, p0, Loe/m;->b:Z

    iget-object p1, p2, Loe/g$c;->c:Ljava/nio/charset/CodingErrorAction;

    iput-object p1, p0, Loe/m;->c:Ljava/nio/charset/CodingErrorAction;

    iget-object p1, p2, Loe/g$c;->d:Ljava/nio/charset/CodingErrorAction;

    iput-object p1, p0, Loe/m;->d:Ljava/nio/charset/CodingErrorAction;

    iget p1, p2, Loe/g$c;->e:I

    iput p1, p0, Loe/m;->e:I

    iget p1, p2, Loe/g$c;->g:I

    iput p1, p0, Loe/m;->f:I

    return-void
.end method

.method public static k(I)Loe/e;
    .registers 5

    const v0, 0x7fffffff

    and-int/2addr p0, v0

    int-to-long v0, p0

    const-wide v2, 0x80000000L

    add-long/2addr v0, v2

    invoke-static {v0, v1}, Ljava/math/BigInteger;->valueOf(J)Ljava/math/BigInteger;

    move-result-object p0

    new-instance v0, Loe/e;

    invoke-direct {v0, p0}, Loe/e;-><init>(Ljava/math/BigInteger;)V

    return-object v0
.end method

.method public static l(J)Loe/e;
    .registers 4

    const-wide/high16 v0, -0x8000000000000000L

    add-long/2addr p0, v0

    invoke-static {p0, p1}, Ljava/math/BigInteger;->valueOf(J)Ljava/math/BigInteger;

    move-result-object p0

    const/16 p1, 0x3f

    invoke-virtual {p0, p1}, Ljava/math/BigInteger;->setBit(I)Ljava/math/BigInteger;

    move-result-object p0

    new-instance p1, Loe/e;

    invoke-direct {p1, p0}, Loe/e;-><init>(Ljava/math/BigInteger;)V

    return-object p1
.end method

.method public static q(Ljava/lang/String;B)Loe/h;
    .registers 7

    sget-object v0, Loe/b;->L:[Loe/b;

    and-int/lit16 v1, p1, 0xff

    aget-object v0, v0, v1

    sget-object v1, Loe/b;->g:Loe/b;

    if-ne v0, v1, :cond_18

    new-instance p1, Loe/f;

    const-string v0, "Expected "

    const-string v1, ", but encountered 0xC1 \"NEVER_USED\" byte"

    invoke-static {v0, p0, v1}, La0/a;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    return-object p1

    :cond_18
    if-eq v0, v1, :cond_57

    iget-object v0, v0, Loe/b;->a:Lpe/a;

    invoke-virtual {v0}, Ljava/lang/Enum;->name()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v2, 0x0

    const/4 v3, 0x1

    invoke-virtual {v0, v2, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Loe/l;

    invoke-static {p1}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p1

    const/4 v4, 0x3

    new-array v4, v4, [Ljava/lang/Object;

    aput-object p0, v4, v2

    aput-object v0, v4, v3

    const/4 p0, 0x2

    aput-object p1, v4, p0

    const-string p0, "Expected %s, but got %s (%02x)"

    invoke-static {p0, v4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v1, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    return-object v1

    :cond_57
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance p0, Loe/c;

    const-string p1, "Cannot convert NEVER_USED to ValueType"

    invoke-direct {p0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0
.end method


# virtual methods
.method public final A()I
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Loe/m;->readByte()B

    move-result v0

    and-int/lit8 v1, v0, -0x10

    const/16 v2, -0x80

    if-ne v1, v2, :cond_d

    and-int/lit8 v0, v0, 0xf

    return v0

    :cond_d
    const/16 v1, -0x22

    if-eq v0, v1, :cond_29

    const/16 v1, -0x21

    if-ne v0, v1, :cond_22

    invoke-virtual {p0}, Loe/m;->readInt()I

    move-result v0

    if-ltz v0, :cond_1c

    return v0

    :cond_1c
    new-instance v0, Loe/j;

    invoke-direct {v0}, Ljava/lang/RuntimeException;-><init>()V

    throw v0

    :cond_22
    const-string v1, "Map"

    invoke-static {v1, v0}, Loe/m;->q(Ljava/lang/String;B)Loe/h;

    move-result-object v0

    throw v0

    :cond_29
    invoke-virtual {p0}, Loe/m;->readShort()S

    move-result v0

    const v1, 0xffff

    and-int/2addr v0, v1

    return v0
.end method

.method public final D()V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Loe/m;->readByte()B

    move-result v0

    const/16 v1, -0x40

    if-ne v0, v1, :cond_9

    return-void

    :cond_9
    const-string v1, "Nil"

    invoke-static {v1, v0}, Loe/m;->q(Ljava/lang/String;B)Loe/h;

    move-result-object v0

    throw v0
.end method

.method public final F()S
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Loe/m;->readByte()B

    move-result v0

    invoke-static {v0}, Loe/g$a;->a(B)Z

    move-result v1

    if-eqz v1, :cond_c

    int-to-short v0, v0

    return v0

    :cond_c
    const/16 v1, 0x7fff

    const-wide/16 v2, 0x7fff

    packed-switch v0, :pswitch_data_9a

    const-string v1, "Integer"

    invoke-static {v1, v0}, Loe/m;->q(Ljava/lang/String;B)Loe/h;

    move-result-object v0

    throw v0

    :pswitch_1a
    invoke-virtual {p0}, Loe/m;->readLong()J

    move-result-wide v0

    const-wide/16 v4, -0x8000

    cmp-long v6, v0, v4

    if-ltz v6, :cond_2b

    cmp-long v4, v0, v2

    if-gtz v4, :cond_2b

    long-to-int v1, v0

    int-to-short v0, v1

    return v0

    :cond_2b
    invoke-static {v0, v1}, Ljava/math/BigInteger;->valueOf(J)Ljava/math/BigInteger;

    move-result-object v0

    new-instance v1, Loe/e;

    invoke-direct {v1, v0}, Loe/e;-><init>(Ljava/math/BigInteger;)V

    throw v1

    :pswitch_35
    invoke-virtual {p0}, Loe/m;->readInt()I

    move-result v0

    const/16 v2, -0x8000

    if-lt v0, v2, :cond_41

    if-gt v0, v1, :cond_41

    int-to-short v0, v0

    return v0

    :cond_41
    int-to-long v0, v0

    invoke-static {v0, v1}, Ljava/math/BigInteger;->valueOf(J)Ljava/math/BigInteger;

    move-result-object v0

    new-instance v1, Loe/e;

    invoke-direct {v1, v0}, Loe/e;-><init>(Ljava/math/BigInteger;)V

    throw v1

    :pswitch_4c
    invoke-virtual {p0}, Loe/m;->readShort()S

    move-result v0

    return v0

    :pswitch_51
    invoke-virtual {p0}, Loe/m;->readByte()B

    move-result v0

    int-to-short v0, v0

    return v0

    :pswitch_57
    invoke-virtual {p0}, Loe/m;->readLong()J

    move-result-wide v0

    const-wide/16 v4, 0x0

    cmp-long v6, v0, v4

    if-ltz v6, :cond_68

    cmp-long v4, v0, v2

    if-gtz v4, :cond_68

    long-to-int v1, v0

    int-to-short v0, v1

    return v0

    :cond_68
    invoke-static {v0, v1}, Loe/m;->l(J)Loe/e;

    move-result-object v0

    throw v0

    :pswitch_6d
    invoke-virtual {p0}, Loe/m;->readInt()I

    move-result v0

    if-ltz v0, :cond_77

    if-gt v0, v1, :cond_77

    int-to-short v0, v0

    return v0

    :cond_77
    invoke-static {v0}, Loe/m;->k(I)Loe/e;

    move-result-object v0

    throw v0

    :pswitch_7c
    invoke-virtual {p0}, Loe/m;->readShort()S

    move-result v0

    if-ltz v0, :cond_83

    return v0

    :cond_83
    const v1, 0xffff

    and-int/2addr v0, v1

    int-to-long v0, v0

    invoke-static {v0, v1}, Ljava/math/BigInteger;->valueOf(J)Ljava/math/BigInteger;

    move-result-object v0

    new-instance v1, Loe/e;

    invoke-direct {v1, v0}, Loe/e;-><init>(Ljava/math/BigInteger;)V

    throw v1

    :pswitch_92
    invoke-virtual {p0}, Loe/m;->readByte()B

    move-result v0

    and-int/lit16 v0, v0, 0xff

    int-to-short v0, v0

    return v0

    :pswitch_data_9a
    .packed-switch -0x34
        :pswitch_92
        :pswitch_7c
        :pswitch_6d
        :pswitch_57
        :pswitch_51
        :pswitch_4c
        :pswitch_35
        :pswitch_1a
    .end packed-switch
.end method

.method public final G()Ljava/lang/String;
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-string v0, "Unexpected UTF-8 multibyte sequence"

    invoke-virtual {p0}, Loe/m;->readByte()B

    move-result v1

    and-int/lit8 v2, v1, -0x20

    const/16 v3, -0x60

    if-ne v2, v3, :cond_f

    and-int/lit8 v1, v1, 0x1f

    goto :goto_5a

    :cond_f
    const v2, 0xffff

    const/4 v3, -0x1

    packed-switch v1, :pswitch_data_1d2

    const/4 v4, -0x1

    goto :goto_31

    :pswitch_18
    invoke-virtual {p0}, Loe/m;->readInt()I

    move-result v4

    if-ltz v4, :cond_1f

    goto :goto_31

    :cond_1f
    new-instance v0, Loe/j;

    invoke-direct {v0}, Ljava/lang/RuntimeException;-><init>()V

    throw v0

    :pswitch_25
    invoke-virtual {p0}, Loe/m;->readShort()S

    move-result v4

    and-int/2addr v4, v2

    goto :goto_31

    :pswitch_2b
    invoke-virtual {p0}, Loe/m;->readByte()B

    move-result v4

    and-int/lit16 v4, v4, 0xff

    :goto_31
    if-ltz v4, :cond_35

    move v1, v4

    goto :goto_5a

    :cond_35
    iget-boolean v4, p0, Loe/m;->b:Z

    if-eqz v4, :cond_1cb

    packed-switch v1, :pswitch_data_1dc

    const/4 v2, -0x1

    goto :goto_57

    :pswitch_3e
    invoke-virtual {p0}, Loe/m;->readInt()I

    move-result v2

    if-ltz v2, :cond_45

    goto :goto_57

    :cond_45
    new-instance v0, Loe/j;

    invoke-direct {v0}, Ljava/lang/RuntimeException;-><init>()V

    throw v0

    :pswitch_4b
    invoke-virtual {p0}, Loe/m;->readShort()S

    move-result v3

    and-int/2addr v2, v3

    goto :goto_57

    :pswitch_51
    invoke-virtual {p0}, Loe/m;->readByte()B

    move-result v2

    and-int/lit16 v2, v2, 0xff

    :goto_57
    if-ltz v2, :cond_1cb

    move v1, v2

    :goto_5a
    if-nez v1, :cond_5f

    const-string v0, ""

    return-object v0

    :cond_5f
    iget v2, p0, Loe/m;->e:I

    const/4 v3, 0x0

    if-gt v1, v2, :cond_1af

    iget-object v2, p0, Loe/m;->m:Ljava/nio/charset/CharsetDecoder;

    if-nez v2, :cond_85

    iget v2, p0, Loe/m;->f:I

    invoke-static {v2}, Ljava/nio/CharBuffer;->allocate(I)Ljava/nio/CharBuffer;

    move-result-object v2

    iput-object v2, p0, Loe/m;->n:Ljava/nio/CharBuffer;

    sget-object v2, Loe/g;->a:Ljava/nio/charset/Charset;

    invoke-virtual {v2}, Ljava/nio/charset/Charset;->newDecoder()Ljava/nio/charset/CharsetDecoder;

    move-result-object v2

    iget-object v4, p0, Loe/m;->c:Ljava/nio/charset/CodingErrorAction;

    invoke-virtual {v2, v4}, Ljava/nio/charset/CharsetDecoder;->onMalformedInput(Ljava/nio/charset/CodingErrorAction;)Ljava/nio/charset/CharsetDecoder;

    move-result-object v2

    iget-object v4, p0, Loe/m;->d:Ljava/nio/charset/CodingErrorAction;

    invoke-virtual {v2, v4}, Ljava/nio/charset/CharsetDecoder;->onUnmappableCharacter(Ljava/nio/charset/CodingErrorAction;)Ljava/nio/charset/CharsetDecoder;

    move-result-object v2

    iput-object v2, p0, Loe/m;->m:Ljava/nio/charset/CharsetDecoder;

    goto :goto_88

    :cond_85
    invoke-virtual {v2}, Ljava/nio/charset/CharsetDecoder;->reset()Ljava/nio/charset/CharsetDecoder;

    :goto_88
    iget-object v2, p0, Loe/m;->l:Ljava/lang/StringBuilder;

    if-nez v2, :cond_94

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iput-object v2, p0, Loe/m;->l:Ljava/lang/StringBuilder;

    goto :goto_97

    :cond_94
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->setLength(I)V

    :goto_97
    iget-object v2, p0, Loe/m;->h:Lorg/msgpack/core/buffer/MessageBuffer;

    invoke-virtual {v2}, Lorg/msgpack/core/buffer/MessageBuffer;->size()I

    move-result v2

    iget v4, p0, Loe/m;->i:I

    sub-int/2addr v2, v4

    if-lt v2, v1, :cond_a7

    invoke-virtual {p0, v1}, Loe/m;->a(I)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_a7
    :goto_a7
    if-lez v1, :cond_1a2

    :try_start_a9
    iget-object v2, p0, Loe/m;->h:Lorg/msgpack/core/buffer/MessageBuffer;

    invoke-virtual {v2}, Lorg/msgpack/core/buffer/MessageBuffer;->size()I

    move-result v2

    iget v4, p0, Loe/m;->i:I

    sub-int/2addr v2, v4

    if-lt v2, v1, :cond_c2

    iget-object v0, p0, Loe/m;->l:Ljava/lang/StringBuilder;

    invoke-virtual {p0, v1}, Loe/m;->a(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto/16 :goto_1a2

    :catch_bf
    move-exception v0

    goto/16 :goto_1a9

    :cond_c2
    if-nez v2, :cond_c8

    invoke-virtual {p0}, Loe/m;->i()V

    goto :goto_a7

    :cond_c8
    iget-object v5, p0, Loe/m;->h:Lorg/msgpack/core/buffer/MessageBuffer;

    invoke-virtual {v5, v4, v2}, Lorg/msgpack/core/buffer/MessageBuffer;->sliceAsByteBuffer(II)Ljava/nio/ByteBuffer;

    move-result-object v4

    invoke-virtual {v4}, Ljava/nio/Buffer;->position()I

    move-result v5

    iget-object v6, p0, Loe/m;->n:Ljava/nio/CharBuffer;

    invoke-virtual {v6}, Ljava/nio/CharBuffer;->clear()Ljava/nio/Buffer;

    iget-object v6, p0, Loe/m;->m:Ljava/nio/charset/CharsetDecoder;

    iget-object v7, p0, Loe/m;->n:Ljava/nio/CharBuffer;

    invoke-virtual {v6, v4, v7, v3}, Ljava/nio/charset/CharsetDecoder;->decode(Ljava/nio/ByteBuffer;Ljava/nio/CharBuffer;Z)Ljava/nio/charset/CoderResult;

    move-result-object v6

    invoke-virtual {v4}, Ljava/nio/Buffer;->position()I

    move-result v4

    sub-int/2addr v4, v5

    iget v5, p0, Loe/m;->i:I

    add-int/2addr v5, v4

    iput v5, p0, Loe/m;->i:I

    sub-int/2addr v1, v4

    iget-object v5, p0, Loe/m;->l:Ljava/lang/StringBuilder;

    iget-object v7, p0, Loe/m;->n:Ljava/nio/CharBuffer;

    invoke-virtual {v7}, Ljava/nio/CharBuffer;->flip()Ljava/nio/Buffer;

    move-result-object v7

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/nio/charset/CoderResult;->isError()Z

    move-result v5

    if-eqz v5, :cond_fe

    invoke-virtual {p0, v6}, Loe/m;->h(Ljava/nio/charset/CoderResult;)V

    :cond_fe
    invoke-virtual {v6}, Ljava/nio/charset/CoderResult;->isUnderflow()Z

    move-result v5

    if-eqz v5, :cond_a7

    if-ge v4, v2, :cond_a7

    iget-object v2, p0, Loe/m;->h:Lorg/msgpack/core/buffer/MessageBuffer;

    iget v4, p0, Loe/m;->i:I

    invoke-virtual {v2, v4}, Lorg/msgpack/core/buffer/MessageBuffer;->getByte(I)B

    move-result v2

    and-int/lit16 v2, v2, 0xff

    not-int v2, v2

    shl-int/lit8 v2, v2, 0x18

    invoke-static {v2}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v2

    invoke-static {v2}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v2

    iget-object v4, p0, Loe/m;->h:Lorg/msgpack/core/buffer/MessageBuffer;

    iget v5, p0, Loe/m;->i:I

    invoke-virtual {v4}, Lorg/msgpack/core/buffer/MessageBuffer;->size()I

    move-result v6

    iget v7, p0, Loe/m;->i:I

    sub-int/2addr v6, v7

    invoke-virtual {v4, v5, v6, v2}, Lorg/msgpack/core/buffer/MessageBuffer;->getBytes(IILjava/nio/ByteBuffer;)V

    :goto_129
    invoke-virtual {p0}, Loe/m;->i()V

    invoke-virtual {v2}, Ljava/nio/Buffer;->remaining()I

    move-result v4

    iget-object v5, p0, Loe/m;->h:Lorg/msgpack/core/buffer/MessageBuffer;

    invoke-virtual {v5}, Lorg/msgpack/core/buffer/MessageBuffer;->size()I

    move-result v5

    if-lt v5, v4, :cond_190

    iget-object v5, p0, Loe/m;->h:Lorg/msgpack/core/buffer/MessageBuffer;

    invoke-virtual {v5, v3, v4, v2}, Lorg/msgpack/core/buffer/MessageBuffer;->getBytes(IILjava/nio/ByteBuffer;)V

    iput v4, p0, Loe/m;->i:I

    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    iget-object v4, p0, Loe/m;->n:Ljava/nio/CharBuffer;

    invoke-virtual {v4}, Ljava/nio/CharBuffer;->clear()Ljava/nio/Buffer;

    iget-object v4, p0, Loe/m;->m:Ljava/nio/charset/CharsetDecoder;

    iget-object v5, p0, Loe/m;->n:Ljava/nio/CharBuffer;

    invoke-virtual {v4, v2, v5, v3}, Ljava/nio/charset/CharsetDecoder;->decode(Ljava/nio/ByteBuffer;Ljava/nio/CharBuffer;Z)Ljava/nio/charset/CoderResult;

    move-result-object v4

    invoke-virtual {v4}, Ljava/nio/charset/CoderResult;->isError()Z

    move-result v5

    if-eqz v5, :cond_158

    invoke-virtual {p0, v4}, Loe/m;->h(Ljava/nio/charset/CoderResult;)V

    :cond_158
    invoke-virtual {v4}, Ljava/nio/charset/CoderResult;->isOverflow()Z

    move-result v5

    if-nez v5, :cond_180

    invoke-virtual {v4}, Ljava/nio/charset/CoderResult;->isUnderflow()Z

    move-result v5

    if-eqz v5, :cond_16e

    invoke-virtual {v2}, Ljava/nio/Buffer;->position()I

    move-result v5

    invoke-virtual {v2}, Ljava/nio/Buffer;->limit()I

    move-result v6

    if-lt v5, v6, :cond_180

    :cond_16e
    invoke-virtual {v2}, Ljava/nio/Buffer;->limit()I

    move-result v2

    sub-int/2addr v1, v2

    iget-object v2, p0, Loe/m;->l:Ljava/lang/StringBuilder;

    iget-object v4, p0, Loe/m;->n:Ljava/nio/CharBuffer;

    invoke-virtual {v4}, Ljava/nio/CharBuffer;->flip()Ljava/nio/Buffer;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    :try_end_17e
    .catch Ljava/nio/charset/CharacterCodingException; {:try_start_a9 .. :try_end_17e} :catch_bf

    goto/16 :goto_a7

    :cond_180
    :try_start_180
    invoke-virtual {v4}, Ljava/nio/charset/CoderResult;->throwException()V

    new-instance v1, Loe/c;

    invoke-direct {v1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v1
    :try_end_189
    .catch Ljava/lang/Exception; {:try_start_180 .. :try_end_189} :catch_189

    :catch_189
    move-exception v1

    :try_start_18a
    new-instance v2, Loe/c;

    invoke-direct {v2, v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v2

    :cond_190
    iget-object v4, p0, Loe/m;->h:Lorg/msgpack/core/buffer/MessageBuffer;

    invoke-virtual {v4}, Lorg/msgpack/core/buffer/MessageBuffer;->size()I

    move-result v5

    invoke-virtual {v4, v3, v5, v2}, Lorg/msgpack/core/buffer/MessageBuffer;->getBytes(IILjava/nio/ByteBuffer;)V

    iget-object v4, p0, Loe/m;->h:Lorg/msgpack/core/buffer/MessageBuffer;

    invoke-virtual {v4}, Lorg/msgpack/core/buffer/MessageBuffer;->size()I

    move-result v4

    iput v4, p0, Loe/m;->i:I

    goto :goto_129

    :cond_1a2
    :goto_1a2
    iget-object v0, p0, Loe/m;->l:Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_1a8
    .catch Ljava/nio/charset/CharacterCodingException; {:try_start_18a .. :try_end_1a8} :catch_bf

    return-object v0

    :goto_1a9
    new-instance v1, Loe/k;

    invoke-direct {v1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v1

    :cond_1af
    new-instance v0, Loe/j;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v4, 0x2

    new-array v4, v4, [Ljava/lang/Object;

    aput-object v2, v4, v3

    const/4 v2, 0x1

    aput-object v1, v4, v2

    const-string v1, "cannot unpack a String of size larger than %,d: %,d"

    invoke-static {v1, v4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1cb
    const-string v0, "String"

    invoke-static {v0, v1}, Loe/m;->q(Ljava/lang/String;B)Loe/h;

    move-result-object v0

    throw v0

    :pswitch_data_1d2
    .packed-switch -0x27
        :pswitch_2b
        :pswitch_25
        :pswitch_18
    .end packed-switch

    :pswitch_data_1dc
    .packed-switch -0x3c
        :pswitch_51
        :pswitch_4b
        :pswitch_3e
    .end packed-switch
.end method

.method public final a(I)Ljava/lang/String;
    .registers 6

    sget-object v0, Ljava/nio/charset/CodingErrorAction;->REPLACE:Ljava/nio/charset/CodingErrorAction;

    iget-object v1, p0, Loe/m;->c:Ljava/nio/charset/CodingErrorAction;

    if-ne v1, v0, :cond_2e

    iget-object v1, p0, Loe/m;->d:Ljava/nio/charset/CodingErrorAction;

    if-ne v1, v0, :cond_2e

    iget-object v0, p0, Loe/m;->h:Lorg/msgpack/core/buffer/MessageBuffer;

    invoke-virtual {v0}, Lorg/msgpack/core/buffer/MessageBuffer;->hasArray()Z

    move-result v0

    if-eqz v0, :cond_2e

    new-instance v0, Ljava/lang/String;

    iget-object v1, p0, Loe/m;->h:Lorg/msgpack/core/buffer/MessageBuffer;

    invoke-virtual {v1}, Lorg/msgpack/core/buffer/MessageBuffer;->array()[B

    move-result-object v1

    iget-object v2, p0, Loe/m;->h:Lorg/msgpack/core/buffer/MessageBuffer;

    invoke-virtual {v2}, Lorg/msgpack/core/buffer/MessageBuffer;->arrayOffset()I

    move-result v2

    iget v3, p0, Loe/m;->i:I

    add-int/2addr v2, v3

    sget-object v3, Loe/g;->a:Ljava/nio/charset/Charset;

    invoke-direct {v0, v1, v2, p1, v3}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    iget v1, p0, Loe/m;->i:I

    add-int/2addr v1, p1

    iput v1, p0, Loe/m;->i:I

    return-object v0

    :cond_2e
    iget-object v0, p0, Loe/m;->h:Lorg/msgpack/core/buffer/MessageBuffer;

    iget v1, p0, Loe/m;->i:I

    invoke-virtual {v0, v1, p1}, Lorg/msgpack/core/buffer/MessageBuffer;->sliceAsByteBuffer(II)Ljava/nio/ByteBuffer;

    move-result-object v0

    :try_start_36
    iget-object v1, p0, Loe/m;->m:Ljava/nio/charset/CharsetDecoder;

    invoke-virtual {v1, v0}, Ljava/nio/charset/CharsetDecoder;->decode(Ljava/nio/ByteBuffer;)Ljava/nio/CharBuffer;

    move-result-object v0
    :try_end_3c
    .catch Ljava/nio/charset/CharacterCodingException; {:try_start_36 .. :try_end_3c} :catch_46

    iget v1, p0, Loe/m;->i:I

    add-int/2addr v1, p1

    iput v1, p0, Loe/m;->i:I

    invoke-virtual {v0}, Ljava/nio/CharBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :catch_46
    move-exception p1

    new-instance v0, Loe/k;

    invoke-direct {v0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v0
.end method

.method public final b()Z
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    :goto_0
    iget-object v0, p0, Loe/m;->h:Lorg/msgpack/core/buffer/MessageBuffer;

    invoke-virtual {v0}, Lorg/msgpack/core/buffer/MessageBuffer;->size()I

    move-result v0

    iget v1, p0, Loe/m;->i:I

    if-gt v0, v1, :cond_1e

    iget-object v0, p0, Loe/m;->g:Lorg/msgpack/core/buffer/MessageBufferInput;

    invoke-interface {v0}, Lorg/msgpack/core/buffer/MessageBufferInput;->next()Lorg/msgpack/core/buffer/MessageBuffer;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_14

    return v1

    :cond_14
    iget-object v2, p0, Loe/m;->h:Lorg/msgpack/core/buffer/MessageBuffer;

    invoke-virtual {v2}, Lorg/msgpack/core/buffer/MessageBuffer;->size()I

    iput-object v0, p0, Loe/m;->h:Lorg/msgpack/core/buffer/MessageBuffer;

    iput v1, p0, Loe/m;->i:I

    goto :goto_0

    :cond_1e
    const/4 v0, 0x1

    return v0
.end method

.method public final close()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    sget-object v0, Loe/m;->o:Lorg/msgpack/core/buffer/MessageBuffer;

    iput-object v0, p0, Loe/m;->h:Lorg/msgpack/core/buffer/MessageBuffer;

    const/4 v0, 0x0

    iput v0, p0, Loe/m;->i:I

    iget-object v0, p0, Loe/m;->g:Lorg/msgpack/core/buffer/MessageBufferInput;

    invoke-interface {v0}, Lorg/msgpack/core/buffer/MessageBufferInput;->close()V

    return-void
.end method

.method public final d()Loe/b;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Loe/m;->b()Z

    move-result v0

    if-eqz v0, :cond_15

    iget-object v0, p0, Loe/m;->h:Lorg/msgpack/core/buffer/MessageBuffer;

    iget v1, p0, Loe/m;->i:I

    invoke-virtual {v0, v1}, Lorg/msgpack/core/buffer/MessageBuffer;->getByte(I)B

    move-result v0

    sget-object v1, Loe/b;->L:[Loe/b;

    and-int/lit16 v0, v0, 0xff

    aget-object v0, v1, v0

    return-object v0

    :cond_15
    new-instance v0, Loe/d;

    invoke-direct {v0}, Ljava/lang/RuntimeException;-><init>()V

    throw v0
.end method

.method public final h(Ljava/nio/charset/CoderResult;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/nio/charset/CharacterCodingException;
        }
    .end annotation

    invoke-virtual {p1}, Ljava/nio/charset/CoderResult;->isMalformed()Z

    move-result v0

    if-eqz v0, :cond_c

    iget-object v0, p0, Loe/m;->c:Ljava/nio/charset/CodingErrorAction;

    sget-object v1, Ljava/nio/charset/CodingErrorAction;->REPORT:Ljava/nio/charset/CodingErrorAction;

    if-eq v0, v1, :cond_18

    :cond_c
    invoke-virtual {p1}, Ljava/nio/charset/CoderResult;->isUnmappable()Z

    move-result v0

    if-eqz v0, :cond_1b

    iget-object v0, p0, Loe/m;->d:Ljava/nio/charset/CodingErrorAction;

    sget-object v1, Ljava/nio/charset/CodingErrorAction;->REPORT:Ljava/nio/charset/CodingErrorAction;

    if-ne v0, v1, :cond_1b

    :cond_18
    invoke-virtual {p1}, Ljava/nio/charset/CoderResult;->throwException()V

    :cond_1b
    return-void
.end method

.method public final i()V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Loe/m;->g:Lorg/msgpack/core/buffer/MessageBufferInput;

    invoke-interface {v0}, Lorg/msgpack/core/buffer/MessageBufferInput;->next()Lorg/msgpack/core/buffer/MessageBuffer;

    move-result-object v0

    if-eqz v0, :cond_13

    iget-object v1, p0, Loe/m;->h:Lorg/msgpack/core/buffer/MessageBuffer;

    invoke-virtual {v1}, Lorg/msgpack/core/buffer/MessageBuffer;->size()I

    iput-object v0, p0, Loe/m;->h:Lorg/msgpack/core/buffer/MessageBuffer;

    const/4 v0, 0x0

    iput v0, p0, Loe/m;->i:I

    return-void

    :cond_13
    new-instance v0, Loe/d;

    invoke-direct {v0}, Ljava/lang/RuntimeException;-><init>()V

    throw v0
.end method

.method public final m(I)Lorg/msgpack/core/buffer/MessageBuffer;
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Loe/m;->h:Lorg/msgpack/core/buffer/MessageBuffer;

    invoke-virtual {v0}, Lorg/msgpack/core/buffer/MessageBuffer;->size()I

    move-result v0

    iget v1, p0, Loe/m;->i:I

    sub-int/2addr v0, v1

    if-lt v0, p1, :cond_13

    iput v1, p0, Loe/m;->k:I

    add-int/2addr v1, p1

    iput v1, p0, Loe/m;->i:I

    iget-object p1, p0, Loe/m;->h:Lorg/msgpack/core/buffer/MessageBuffer;

    return-object p1

    :cond_13
    iget-object v2, p0, Loe/m;->j:Lorg/msgpack/core/buffer/MessageBuffer;

    const/4 v3, 0x0

    if-lez v0, :cond_1f

    iget-object v4, p0, Loe/m;->h:Lorg/msgpack/core/buffer/MessageBuffer;

    invoke-virtual {v2, v3, v4, v1, v0}, Lorg/msgpack/core/buffer/MessageBuffer;->putMessageBuffer(ILorg/msgpack/core/buffer/MessageBuffer;II)V

    sub-int/2addr p1, v0

    goto :goto_20

    :cond_1f
    const/4 v0, 0x0

    :goto_20
    invoke-virtual {p0}, Loe/m;->i()V

    iget-object v1, p0, Loe/m;->h:Lorg/msgpack/core/buffer/MessageBuffer;

    invoke-virtual {v1}, Lorg/msgpack/core/buffer/MessageBuffer;->size()I

    move-result v1

    if-lt v1, p1, :cond_35

    iget-object v1, p0, Loe/m;->h:Lorg/msgpack/core/buffer/MessageBuffer;

    invoke-virtual {v2, v0, v1, v3, p1}, Lorg/msgpack/core/buffer/MessageBuffer;->putMessageBuffer(ILorg/msgpack/core/buffer/MessageBuffer;II)V

    iput p1, p0, Loe/m;->i:I

    iput v3, p0, Loe/m;->k:I

    return-object v2

    :cond_35
    iget-object v4, p0, Loe/m;->h:Lorg/msgpack/core/buffer/MessageBuffer;

    invoke-virtual {v2, v0, v4, v3, v1}, Lorg/msgpack/core/buffer/MessageBuffer;->putMessageBuffer(ILorg/msgpack/core/buffer/MessageBuffer;II)V

    sub-int/2addr p1, v1

    add-int/2addr v0, v1

    goto :goto_20
.end method

.method public final p([B)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    array-length v0, p1

    const/4 v1, 0x0

    :goto_2
    iget-object v2, p0, Loe/m;->h:Lorg/msgpack/core/buffer/MessageBuffer;

    invoke-virtual {v2}, Lorg/msgpack/core/buffer/MessageBuffer;->size()I

    move-result v2

    iget v3, p0, Loe/m;->i:I

    sub-int/2addr v2, v3

    if-lt v2, v0, :cond_18

    iget-object v2, p0, Loe/m;->h:Lorg/msgpack/core/buffer/MessageBuffer;

    invoke-virtual {v2, v3, p1, v1, v0}, Lorg/msgpack/core/buffer/MessageBuffer;->getBytes(I[BII)V

    iget p1, p0, Loe/m;->i:I

    add-int/2addr p1, v0

    iput p1, p0, Loe/m;->i:I

    return-void

    :cond_18
    iget-object v4, p0, Loe/m;->h:Lorg/msgpack/core/buffer/MessageBuffer;

    invoke-virtual {v4, v3, p1, v1, v2}, Lorg/msgpack/core/buffer/MessageBuffer;->getBytes(I[BII)V

    add-int/2addr v1, v2

    sub-int/2addr v0, v2

    iget v3, p0, Loe/m;->i:I

    add-int/2addr v3, v2

    iput v3, p0, Loe/m;->i:I

    invoke-virtual {p0}, Loe/m;->i()V

    goto :goto_2
.end method

.method public final r()I
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Loe/m;->readByte()B

    move-result v0

    and-int/lit8 v1, v0, -0x10

    const/16 v2, -0x70

    if-ne v1, v2, :cond_d

    and-int/lit8 v0, v0, 0xf

    return v0

    :cond_d
    const/16 v1, -0x24

    if-eq v0, v1, :cond_29

    const/16 v1, -0x23

    if-ne v0, v1, :cond_22

    invoke-virtual {p0}, Loe/m;->readInt()I

    move-result v0

    if-ltz v0, :cond_1c

    return v0

    :cond_1c
    new-instance v0, Loe/j;

    invoke-direct {v0}, Ljava/lang/RuntimeException;-><init>()V

    throw v0

    :cond_22
    const-string v1, "Array"

    invoke-static {v1, v0}, Loe/m;->q(Ljava/lang/String;B)Loe/h;

    move-result-object v0

    throw v0

    :cond_29
    invoke-virtual {p0}, Loe/m;->readShort()S

    move-result v0

    const v1, 0xffff

    and-int/2addr v0, v1

    return v0
.end method

.method public final readByte()B
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Loe/m;->h:Lorg/msgpack/core/buffer/MessageBuffer;

    invoke-virtual {v0}, Lorg/msgpack/core/buffer/MessageBuffer;->size()I

    move-result v0

    iget v1, p0, Loe/m;->i:I

    const/4 v2, 0x1

    if-le v0, v1, :cond_17

    iget-object v0, p0, Loe/m;->h:Lorg/msgpack/core/buffer/MessageBuffer;

    invoke-virtual {v0, v1}, Lorg/msgpack/core/buffer/MessageBuffer;->getByte(I)B

    move-result v0

    iget v1, p0, Loe/m;->i:I

    add-int/2addr v1, v2

    iput v1, p0, Loe/m;->i:I

    return v0

    :cond_17
    invoke-virtual {p0}, Loe/m;->i()V

    iget-object v0, p0, Loe/m;->h:Lorg/msgpack/core/buffer/MessageBuffer;

    invoke-virtual {v0}, Lorg/msgpack/core/buffer/MessageBuffer;->size()I

    move-result v0

    if-lez v0, :cond_2c

    iget-object v0, p0, Loe/m;->h:Lorg/msgpack/core/buffer/MessageBuffer;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lorg/msgpack/core/buffer/MessageBuffer;->getByte(I)B

    move-result v0

    iput v2, p0, Loe/m;->i:I

    return v0

    :cond_2c
    invoke-virtual {p0}, Loe/m;->readByte()B

    move-result v0

    return v0
.end method

.method public final readInt()I
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x4

    invoke-virtual {p0, v0}, Loe/m;->m(I)Lorg/msgpack/core/buffer/MessageBuffer;

    move-result-object v0

    iget v1, p0, Loe/m;->k:I

    invoke-virtual {v0, v1}, Lorg/msgpack/core/buffer/MessageBuffer;->getInt(I)I

    move-result v0

    return v0
.end method

.method public final readLong()J
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/16 v0, 0x8

    invoke-virtual {p0, v0}, Loe/m;->m(I)Lorg/msgpack/core/buffer/MessageBuffer;

    move-result-object v0

    iget v1, p0, Loe/m;->k:I

    invoke-virtual {v0, v1}, Lorg/msgpack/core/buffer/MessageBuffer;->getLong(I)J

    move-result-wide v0

    return-wide v0
.end method

.method public final readShort()S
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x2

    invoke-virtual {p0, v0}, Loe/m;->m(I)Lorg/msgpack/core/buffer/MessageBuffer;

    move-result-object v0

    iget v1, p0, Loe/m;->k:I

    invoke-virtual {v0, v1}, Lorg/msgpack/core/buffer/MessageBuffer;->getShort(I)S

    move-result v0

    return v0
.end method

.method public final s()I
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Loe/m;->readByte()B

    move-result v0

    and-int/lit8 v1, v0, -0x20

    const/16 v2, -0x60

    if-ne v1, v2, :cond_d

    and-int/lit8 v0, v0, 0x1f

    return v0

    :cond_d
    const v1, 0xffff

    const/4 v2, -0x1

    packed-switch v0, :pswitch_data_5e

    const/4 v3, -0x1

    goto :goto_2f

    :pswitch_16
    invoke-virtual {p0}, Loe/m;->readInt()I

    move-result v3

    if-ltz v3, :cond_1d

    goto :goto_2f

    :cond_1d
    new-instance v0, Loe/j;

    invoke-direct {v0}, Ljava/lang/RuntimeException;-><init>()V

    throw v0

    :pswitch_23
    invoke-virtual {p0}, Loe/m;->readShort()S

    move-result v3

    and-int/2addr v3, v1

    goto :goto_2f

    :pswitch_29
    invoke-virtual {p0}, Loe/m;->readByte()B

    move-result v3

    and-int/lit16 v3, v3, 0xff

    :goto_2f
    if-ltz v3, :cond_32

    return v3

    :cond_32
    iget-boolean v3, p0, Loe/m;->a:Z

    if-eqz v3, :cond_56

    packed-switch v0, :pswitch_data_68

    goto :goto_53

    :pswitch_3a
    invoke-virtual {p0}, Loe/m;->readInt()I

    move-result v2

    if-ltz v2, :cond_41

    goto :goto_53

    :cond_41
    new-instance v0, Loe/j;

    invoke-direct {v0}, Ljava/lang/RuntimeException;-><init>()V

    throw v0

    :pswitch_47
    invoke-virtual {p0}, Loe/m;->readShort()S

    move-result v2

    and-int/2addr v2, v1

    goto :goto_53

    :pswitch_4d
    invoke-virtual {p0}, Loe/m;->readByte()B

    move-result v1

    and-int/lit16 v2, v1, 0xff

    :goto_53
    if-ltz v2, :cond_56

    return v2

    :cond_56
    const-string v1, "Binary"

    invoke-static {v1, v0}, Loe/m;->q(Ljava/lang/String;B)Loe/h;

    move-result-object v0

    throw v0

    nop

    :pswitch_data_5e
    .packed-switch -0x3c
        :pswitch_29
        :pswitch_23
        :pswitch_16
    .end packed-switch

    :pswitch_data_68
    .packed-switch -0x27
        :pswitch_4d
        :pswitch_47
        :pswitch_3a
    .end packed-switch
.end method

.method public final u()Z
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Loe/m;->readByte()B

    move-result v0

    const/16 v1, -0x3e

    if-ne v0, v1, :cond_a

    const/4 v0, 0x0

    return v0

    :cond_a
    const/16 v1, -0x3d

    if-ne v0, v1, :cond_10

    const/4 v0, 0x1

    return v0

    :cond_10
    const-string v1, "boolean"

    invoke-static {v1, v0}, Loe/m;->q(Ljava/lang/String;B)Loe/h;

    move-result-object v0

    throw v0
.end method

.method public final v()B
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Loe/m;->readByte()B

    move-result v0

    invoke-static {v0}, Loe/g$a;->a(B)Z

    move-result v1

    if-eqz v1, :cond_b

    return v0

    :cond_b
    const/16 v1, -0x80

    const-wide/16 v2, 0x7f

    const/16 v4, 0x7f

    packed-switch v0, :pswitch_data_b6

    const-string v1, "Integer"

    invoke-static {v1, v0}, Loe/m;->q(Ljava/lang/String;B)Loe/h;

    move-result-object v0

    throw v0

    :pswitch_1b
    invoke-virtual {p0}, Loe/m;->readLong()J

    move-result-wide v0

    const-wide/16 v4, -0x80

    cmp-long v6, v0, v4

    if-ltz v6, :cond_2c

    cmp-long v4, v0, v2

    if-gtz v4, :cond_2c

    :goto_29
    long-to-int v1, v0

    int-to-byte v0, v1

    return v0

    :cond_2c
    invoke-static {v0, v1}, Ljava/math/BigInteger;->valueOf(J)Ljava/math/BigInteger;

    move-result-object v0

    new-instance v1, Loe/e;

    invoke-direct {v1, v0}, Loe/e;-><init>(Ljava/math/BigInteger;)V

    throw v1

    :pswitch_36
    invoke-virtual {p0}, Loe/m;->readInt()I

    move-result v0

    if-lt v0, v1, :cond_40

    if-gt v0, v4, :cond_40

    int-to-byte v0, v0

    return v0

    :cond_40
    int-to-long v0, v0

    invoke-static {v0, v1}, Ljava/math/BigInteger;->valueOf(J)Ljava/math/BigInteger;

    move-result-object v0

    new-instance v1, Loe/e;

    invoke-direct {v1, v0}, Loe/e;-><init>(Ljava/math/BigInteger;)V

    throw v1

    :pswitch_4b
    invoke-virtual {p0}, Loe/m;->readShort()S

    move-result v0

    if-lt v0, v1, :cond_55

    if-gt v0, v4, :cond_55

    int-to-byte v0, v0

    return v0

    :cond_55
    int-to-long v0, v0

    invoke-static {v0, v1}, Ljava/math/BigInteger;->valueOf(J)Ljava/math/BigInteger;

    move-result-object v0

    new-instance v1, Loe/e;

    invoke-direct {v1, v0}, Loe/e;-><init>(Ljava/math/BigInteger;)V

    throw v1

    :pswitch_60
    invoke-virtual {p0}, Loe/m;->readByte()B

    move-result v0

    return v0

    :pswitch_65
    invoke-virtual {p0}, Loe/m;->readLong()J

    move-result-wide v0

    const-wide/16 v4, 0x0

    cmp-long v6, v0, v4

    if-ltz v6, :cond_74

    cmp-long v4, v0, v2

    if-gtz v4, :cond_74

    goto :goto_29

    :cond_74
    invoke-static {v0, v1}, Loe/m;->l(J)Loe/e;

    move-result-object v0

    throw v0

    :pswitch_79
    invoke-virtual {p0}, Loe/m;->readInt()I

    move-result v0

    if-ltz v0, :cond_83

    if-gt v0, v4, :cond_83

    int-to-byte v0, v0

    return v0

    :cond_83
    invoke-static {v0}, Loe/m;->k(I)Loe/e;

    move-result-object v0

    throw v0

    :pswitch_88
    invoke-virtual {p0}, Loe/m;->readShort()S

    move-result v0

    if-ltz v0, :cond_92

    if-gt v0, v4, :cond_92

    int-to-byte v0, v0

    return v0

    :cond_92
    const v1, 0xffff

    and-int/2addr v0, v1

    int-to-long v0, v0

    invoke-static {v0, v1}, Ljava/math/BigInteger;->valueOf(J)Ljava/math/BigInteger;

    move-result-object v0

    new-instance v1, Loe/e;

    invoke-direct {v1, v0}, Loe/e;-><init>(Ljava/math/BigInteger;)V

    throw v1

    :pswitch_a1
    invoke-virtual {p0}, Loe/m;->readByte()B

    move-result v0

    if-ltz v0, :cond_a8

    return v0

    :cond_a8
    and-int/lit16 v0, v0, 0xff

    int-to-long v0, v0

    invoke-static {v0, v1}, Ljava/math/BigInteger;->valueOf(J)Ljava/math/BigInteger;

    move-result-object v0

    new-instance v1, Loe/e;

    invoke-direct {v1, v0}, Loe/e;-><init>(Ljava/math/BigInteger;)V

    throw v1

    nop

    :pswitch_data_b6
    .packed-switch -0x34
        :pswitch_a1
        :pswitch_88
        :pswitch_79
        :pswitch_65
        :pswitch_60
        :pswitch_4b
        :pswitch_36
        :pswitch_1b
    .end packed-switch
.end method

.method public final w()D
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Loe/m;->readByte()B

    move-result v0

    const/16 v1, -0x36

    if-eq v0, v1, :cond_20

    const/16 v1, -0x35

    if-ne v0, v1, :cond_19

    const/16 v0, 0x8

    invoke-virtual {p0, v0}, Loe/m;->m(I)Lorg/msgpack/core/buffer/MessageBuffer;

    move-result-object v0

    iget v1, p0, Loe/m;->k:I

    invoke-virtual {v0, v1}, Lorg/msgpack/core/buffer/MessageBuffer;->getDouble(I)D

    move-result-wide v0

    return-wide v0

    :cond_19
    const-string v1, "Float"

    invoke-static {v1, v0}, Loe/m;->q(Ljava/lang/String;B)Loe/h;

    move-result-object v0

    throw v0

    :cond_20
    const/4 v0, 0x4

    invoke-virtual {p0, v0}, Loe/m;->m(I)Lorg/msgpack/core/buffer/MessageBuffer;

    move-result-object v0

    iget v1, p0, Loe/m;->k:I

    invoke-virtual {v0, v1}, Lorg/msgpack/core/buffer/MessageBuffer;->getFloat(I)F

    move-result v0

    float-to-double v0, v0

    return-wide v0
.end method

.method public final x()I
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Loe/m;->readByte()B

    move-result v0

    invoke-static {v0}, Loe/g$a;->a(B)Z

    move-result v1

    if-eqz v1, :cond_b

    return v0

    :cond_b
    const-wide/32 v1, 0x7fffffff

    packed-switch v0, :pswitch_data_74

    const-string v1, "Integer"

    invoke-static {v1, v0}, Loe/m;->q(Ljava/lang/String;B)Loe/h;

    move-result-object v0

    throw v0

    :pswitch_18
    invoke-virtual {p0}, Loe/m;->readLong()J

    move-result-wide v3

    const-wide/32 v5, -0x80000000

    cmp-long v0, v3, v5

    if-ltz v0, :cond_29

    cmp-long v0, v3, v1

    if-gtz v0, :cond_29

    long-to-int v0, v3

    return v0

    :cond_29
    invoke-static {v3, v4}, Ljava/math/BigInteger;->valueOf(J)Ljava/math/BigInteger;

    move-result-object v0

    new-instance v1, Loe/e;

    invoke-direct {v1, v0}, Loe/e;-><init>(Ljava/math/BigInteger;)V

    throw v1

    :pswitch_33
    invoke-virtual {p0}, Loe/m;->readInt()I

    move-result v0

    return v0

    :pswitch_38
    invoke-virtual {p0}, Loe/m;->readShort()S

    move-result v0

    return v0

    :pswitch_3d
    invoke-virtual {p0}, Loe/m;->readByte()B

    move-result v0

    return v0

    :pswitch_42
    invoke-virtual {p0}, Loe/m;->readLong()J

    move-result-wide v3

    const-wide/16 v5, 0x0

    cmp-long v0, v3, v5

    if-ltz v0, :cond_52

    cmp-long v0, v3, v1

    if-gtz v0, :cond_52

    long-to-int v0, v3

    return v0

    :cond_52
    invoke-static {v3, v4}, Loe/m;->l(J)Loe/e;

    move-result-object v0

    throw v0

    :pswitch_57
    invoke-virtual {p0}, Loe/m;->readInt()I

    move-result v0

    if-ltz v0, :cond_5e

    return v0

    :cond_5e
    invoke-static {v0}, Loe/m;->k(I)Loe/e;

    move-result-object v0

    throw v0

    :pswitch_63
    invoke-virtual {p0}, Loe/m;->readShort()S

    move-result v0

    const v1, 0xffff

    and-int/2addr v0, v1

    return v0

    :pswitch_6c
    invoke-virtual {p0}, Loe/m;->readByte()B

    move-result v0

    and-int/lit16 v0, v0, 0xff

    return v0

    nop

    :pswitch_data_74
    .packed-switch -0x34
        :pswitch_6c
        :pswitch_63
        :pswitch_57
        :pswitch_42
        :pswitch_3d
        :pswitch_38
        :pswitch_33
        :pswitch_18
    .end packed-switch
.end method
