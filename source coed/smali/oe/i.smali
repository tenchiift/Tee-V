###### Class oe.i (oe.i)
.class public Loe/i;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/io/Closeable;
.implements Ljava/io/Flushable;


# static fields
.field public static final h:Z


# instance fields
.field public final a:I

.field public final b:I

.field public final c:Z

.field public final d:Lorg/msgpack/core/buffer/MessageBufferOutput;

.field public e:Lorg/msgpack/core/buffer/MessageBuffer;

.field public f:I

.field public g:Ljava/nio/charset/CharsetEncoder;


# direct methods
.method static constructor <clinit>()V
    .registers 4

    const/4 v0, 0x0

    :try_start_1
    const-string v1, "android.os.Build$VERSION"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    const-string v3, "SDK_INT"

    invoke-virtual {v1, v3}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v1
    :try_end_1a
    .catch Ljava/lang/ClassNotFoundException; {:try_start_1 .. :try_end_1a} :catch_41
    .catch Ljava/lang/NoSuchMethodException; {:try_start_1 .. :try_end_1a} :catch_2c
    .catch Ljava/lang/IllegalAccessException; {:try_start_1 .. :try_end_1a} :catch_2a
    .catch Ljava/lang/InstantiationException; {:try_start_1 .. :try_end_1a} :catch_28
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_1 .. :try_end_1a} :catch_26
    .catch Ljava/lang/NoSuchFieldException; {:try_start_1 .. :try_end_1a} :catch_24

    const/16 v2, 0xe

    if-lt v1, v2, :cond_41

    const/16 v2, 0x15

    if-ge v1, v2, :cond_41

    const/4 v0, 0x1

    goto :goto_41

    :catch_24
    move-exception v1

    goto :goto_2e

    :catch_26
    move-exception v1

    goto :goto_32

    :catch_28
    move-exception v1

    goto :goto_36

    :catch_2a
    move-exception v1

    goto :goto_3a

    :catch_2c
    move-exception v1

    goto :goto_3e

    :goto_2e
    invoke-virtual {v1}, Ljava/lang/Throwable;->printStackTrace()V

    goto :goto_41

    :goto_32
    invoke-virtual {v1}, Ljava/lang/Throwable;->printStackTrace()V

    goto :goto_41

    :goto_36
    invoke-virtual {v1}, Ljava/lang/Throwable;->printStackTrace()V

    goto :goto_41

    :goto_3a
    invoke-virtual {v1}, Ljava/lang/Throwable;->printStackTrace()V

    goto :goto_41

    :goto_3e
    invoke-virtual {v1}, Ljava/lang/Throwable;->printStackTrace()V

    :catch_41
    :cond_41
    :goto_41
    sput-boolean v0, Loe/i;->h:Z

    return-void
.end method

.method public constructor <init>(Lorg/msgpack/core/buffer/MessageBufferOutput;Loe/g$b;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Loe/i;->d:Lorg/msgpack/core/buffer/MessageBufferOutput;

    iget p1, p2, Loe/g$b;->a:I

    iput p1, p0, Loe/i;->a:I

    iget p1, p2, Loe/g$b;->b:I

    iput p1, p0, Loe/i;->b:I

    iget-boolean p1, p2, Loe/g$b;->d:Z

    iput-boolean p1, p0, Loe/i;->c:Z

    const/4 p1, 0x0

    iput p1, p0, Loe/i;->f:I

    return-void
.end method


# virtual methods
.method public final A(BJ)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/16 v0, 0x9

    invoke-virtual {p0, v0}, Loe/i;->d(I)V

    iget-object v0, p0, Loe/i;->e:Lorg/msgpack/core/buffer/MessageBuffer;

    iget v1, p0, Loe/i;->f:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Loe/i;->f:I

    invoke-virtual {v0, v1, p1}, Lorg/msgpack/core/buffer/MessageBuffer;->putByte(IB)V

    iget-object p1, p0, Loe/i;->e:Lorg/msgpack/core/buffer/MessageBuffer;

    iget v0, p0, Loe/i;->f:I

    invoke-virtual {p1, v0, p2, p3}, Lorg/msgpack/core/buffer/MessageBuffer;->putLong(IJ)V

    iget p1, p0, Loe/i;->f:I

    add-int/lit8 p1, p1, 0x8

    iput p1, p0, Loe/i;->f:I

    return-void
.end method

.method public final D(BS)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x3

    invoke-virtual {p0, v0}, Loe/i;->d(I)V

    iget-object v0, p0, Loe/i;->e:Lorg/msgpack/core/buffer/MessageBuffer;

    iget v1, p0, Loe/i;->f:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Loe/i;->f:I

    invoke-virtual {v0, v1, p1}, Lorg/msgpack/core/buffer/MessageBuffer;->putByte(IB)V

    iget-object p1, p0, Loe/i;->e:Lorg/msgpack/core/buffer/MessageBuffer;

    iget v0, p0, Loe/i;->f:I

    invoke-virtual {p1, v0, p2}, Lorg/msgpack/core/buffer/MessageBuffer;->putShort(IS)V

    iget p1, p0, Loe/i;->f:I

    add-int/lit8 p1, p1, 0x2

    iput p1, p0, Loe/i;->f:I

    return-void
.end method

.method public final a([B)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    array-length v0, p1

    iget-object v1, p0, Loe/i;->e:Lorg/msgpack/core/buffer/MessageBuffer;

    const/4 v2, 0x0

    if-eqz v1, :cond_1f

    invoke-virtual {v1}, Lorg/msgpack/core/buffer/MessageBuffer;->size()I

    move-result v1

    iget v3, p0, Loe/i;->f:I

    sub-int/2addr v1, v3

    if-lt v1, v0, :cond_1f

    iget v1, p0, Loe/i;->b:I

    if-le v0, v1, :cond_14

    goto :goto_1f

    :cond_14
    iget-object v1, p0, Loe/i;->e:Lorg/msgpack/core/buffer/MessageBuffer;

    invoke-virtual {v1, v3, p1, v2, v0}, Lorg/msgpack/core/buffer/MessageBuffer;->putBytes(I[BII)V

    iget p1, p0, Loe/i;->f:I

    add-int/2addr p1, v0

    iput p1, p0, Loe/i;->f:I

    return-void

    :cond_1f
    :goto_1f
    invoke-virtual {p0}, Loe/i;->flush()V

    iget-object v1, p0, Loe/i;->d:Lorg/msgpack/core/buffer/MessageBufferOutput;

    invoke-interface {v1, p1, v2, v0}, Lorg/msgpack/core/buffer/MessageBufferOutput;->add([BII)V

    return-void
.end method

.method public final b(ILjava/lang/String;)I
    .registers 6

    iget-object v0, p0, Loe/i;->g:Ljava/nio/charset/CharsetEncoder;

    if-nez v0, :cond_16

    sget-object v0, Loe/g;->a:Ljava/nio/charset/Charset;

    invoke-virtual {v0}, Ljava/nio/charset/Charset;->newEncoder()Ljava/nio/charset/CharsetEncoder;

    move-result-object v0

    sget-object v1, Ljava/nio/charset/CodingErrorAction;->REPLACE:Ljava/nio/charset/CodingErrorAction;

    invoke-virtual {v0, v1}, Ljava/nio/charset/CharsetEncoder;->onMalformedInput(Ljava/nio/charset/CodingErrorAction;)Ljava/nio/charset/CharsetEncoder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/nio/charset/CharsetEncoder;->onUnmappableCharacter(Ljava/nio/charset/CodingErrorAction;)Ljava/nio/charset/CharsetEncoder;

    move-result-object v0

    iput-object v0, p0, Loe/i;->g:Ljava/nio/charset/CharsetEncoder;

    :cond_16
    iget-object v0, p0, Loe/i;->g:Ljava/nio/charset/CharsetEncoder;

    invoke-virtual {v0}, Ljava/nio/charset/CharsetEncoder;->reset()Ljava/nio/charset/CharsetEncoder;

    iget-object v0, p0, Loe/i;->e:Lorg/msgpack/core/buffer/MessageBuffer;

    invoke-virtual {v0}, Lorg/msgpack/core/buffer/MessageBuffer;->size()I

    move-result v1

    sub-int/2addr v1, p1

    invoke-virtual {v0, p1, v1}, Lorg/msgpack/core/buffer/MessageBuffer;->sliceAsByteBuffer(II)Ljava/nio/ByteBuffer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/nio/Buffer;->position()I

    move-result v0

    invoke-static {p2}, Ljava/nio/CharBuffer;->wrap(Ljava/lang/CharSequence;)Ljava/nio/CharBuffer;

    move-result-object p2

    iget-object v1, p0, Loe/i;->g:Ljava/nio/charset/CharsetEncoder;

    const/4 v2, 0x1

    invoke-virtual {v1, p2, p1, v2}, Ljava/nio/charset/CharsetEncoder;->encode(Ljava/nio/CharBuffer;Ljava/nio/ByteBuffer;Z)Ljava/nio/charset/CoderResult;

    move-result-object p2

    invoke-virtual {p2}, Ljava/nio/charset/CoderResult;->isError()Z

    move-result v1

    if-eqz v1, :cond_46

    :try_start_3b
    invoke-virtual {p2}, Ljava/nio/charset/CoderResult;->throwException()V
    :try_end_3e
    .catch Ljava/nio/charset/CharacterCodingException; {:try_start_3b .. :try_end_3e} :catch_3f

    goto :goto_46

    :catch_3f
    move-exception p1

    new-instance p2, Loe/k;

    invoke-direct {p2, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw p2

    :cond_46
    :goto_46
    invoke-virtual {p2}, Ljava/nio/charset/CoderResult;->isUnderflow()Z

    move-result v1

    const/4 v2, -0x1

    if-eqz v1, :cond_67

    invoke-virtual {p2}, Ljava/nio/charset/CoderResult;->isOverflow()Z

    move-result p2

    if-eqz p2, :cond_54

    goto :goto_67

    :cond_54
    iget-object p2, p0, Loe/i;->g:Ljava/nio/charset/CharsetEncoder;

    invoke-virtual {p2, p1}, Ljava/nio/charset/CharsetEncoder;->flush(Ljava/nio/ByteBuffer;)Ljava/nio/charset/CoderResult;

    move-result-object p2

    invoke-virtual {p2}, Ljava/nio/charset/CoderResult;->isUnderflow()Z

    move-result p2

    if-nez p2, :cond_61

    return v2

    :cond_61
    invoke-virtual {p1}, Ljava/nio/Buffer;->position()I

    move-result p1

    sub-int/2addr p1, v0

    return p1

    :cond_67
    :goto_67
    return v2
.end method

.method public final close()V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Loe/i;->d:Lorg/msgpack/core/buffer/MessageBufferOutput;

    :try_start_2
    invoke-virtual {p0}, Loe/i;->flush()V
    :try_end_5
    .catchall {:try_start_2 .. :try_end_5} :catchall_9

    invoke-interface {v0}, Ljava/io/Closeable;->close()V

    return-void

    :catchall_9
    move-exception v1

    invoke-interface {v0}, Ljava/io/Closeable;->close()V

    throw v1
.end method

.method public final d(I)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Loe/i;->e:Lorg/msgpack/core/buffer/MessageBuffer;

    iget-object v1, p0, Loe/i;->d:Lorg/msgpack/core/buffer/MessageBufferOutput;

    if-nez v0, :cond_d

    invoke-interface {v1, p1}, Lorg/msgpack/core/buffer/MessageBufferOutput;->next(I)Lorg/msgpack/core/buffer/MessageBuffer;

    move-result-object p1

    iput-object p1, p0, Loe/i;->e:Lorg/msgpack/core/buffer/MessageBuffer;

    return-void

    :cond_d
    iget v2, p0, Loe/i;->f:I

    add-int/2addr v2, p1

    invoke-virtual {v0}, Lorg/msgpack/core/buffer/MessageBuffer;->size()I

    move-result v0

    if-lt v2, v0, :cond_27

    iget v0, p0, Loe/i;->f:I

    invoke-interface {v1, v0}, Lorg/msgpack/core/buffer/MessageBufferOutput;->writeBuffer(I)V

    const/4 v0, 0x0

    iput-object v0, p0, Loe/i;->e:Lorg/msgpack/core/buffer/MessageBuffer;

    const/4 v0, 0x0

    iput v0, p0, Loe/i;->f:I

    invoke-interface {v1, p1}, Lorg/msgpack/core/buffer/MessageBufferOutput;->next(I)Lorg/msgpack/core/buffer/MessageBuffer;

    move-result-object p1

    iput-object p1, p0, Loe/i;->e:Lorg/msgpack/core/buffer/MessageBuffer;

    :cond_27
    return-void
.end method

.method public final flush()V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget v0, p0, Loe/i;->f:I

    iget-object v1, p0, Loe/i;->d:Lorg/msgpack/core/buffer/MessageBufferOutput;

    if-lez v0, :cond_f

    invoke-interface {v1, v0}, Lorg/msgpack/core/buffer/MessageBufferOutput;->writeBuffer(I)V

    const/4 v0, 0x0

    iput-object v0, p0, Loe/i;->e:Lorg/msgpack/core/buffer/MessageBuffer;

    const/4 v0, 0x0

    iput v0, p0, Loe/i;->f:I

    :cond_f
    invoke-interface {v1}, Ljava/io/Flushable;->flush()V

    return-void
.end method

.method public final h(I)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-ltz p1, :cond_1e

    const/16 v0, 0x10

    if-ge p1, v0, :cond_d

    or-int/lit8 p1, p1, -0x70

    int-to-byte p1, p1

    invoke-virtual {p0, p1}, Loe/i;->v(B)V

    return-void

    :cond_d
    const/high16 v0, 0x10000

    if-ge p1, v0, :cond_18

    const/16 v0, -0x24

    int-to-short p1, p1

    invoke-virtual {p0, v0, p1}, Loe/i;->D(BS)V

    return-void

    :cond_18
    const/16 v0, -0x23

    invoke-virtual {p0, v0, p1}, Loe/i;->x(BI)V

    return-void

    :cond_1e
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "array size must be >= 0"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final i(I)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/16 v0, 0x100

    if-ge p1, v0, :cond_b

    const/16 v0, -0x3c

    int-to-byte p1, p1

    invoke-virtual {p0, v0, p1}, Loe/i;->w(BB)V

    return-void

    :cond_b
    const/high16 v0, 0x10000

    if-ge p1, v0, :cond_16

    const/16 v0, -0x3b

    int-to-short p1, p1

    invoke-virtual {p0, v0, p1}, Loe/i;->D(BS)V

    return-void

    :cond_16
    const/16 v0, -0x3a

    invoke-virtual {p0, v0, p1}, Loe/i;->x(BI)V

    return-void
.end method

.method public final k(B)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/16 v0, -0x20

    if-ge p1, v0, :cond_a

    const/16 v0, -0x30

    invoke-virtual {p0, v0, p1}, Loe/i;->w(BB)V

    return-void

    :cond_a
    invoke-virtual {p0, p1}, Loe/i;->v(B)V

    return-void
.end method

.method public final l(D)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/16 v0, 0x9

    invoke-virtual {p0, v0}, Loe/i;->d(I)V

    iget-object v0, p0, Loe/i;->e:Lorg/msgpack/core/buffer/MessageBuffer;

    iget v1, p0, Loe/i;->f:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Loe/i;->f:I

    const/16 v2, -0x35

    invoke-virtual {v0, v1, v2}, Lorg/msgpack/core/buffer/MessageBuffer;->putByte(IB)V

    iget-object v0, p0, Loe/i;->e:Lorg/msgpack/core/buffer/MessageBuffer;

    iget v1, p0, Loe/i;->f:I

    invoke-virtual {v0, v1, p1, p2}, Lorg/msgpack/core/buffer/MessageBuffer;->putDouble(ID)V

    iget p1, p0, Loe/i;->f:I

    add-int/lit8 p1, p1, 0x8

    iput p1, p0, Loe/i;->f:I

    return-void
.end method

.method public final m(I)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/16 v0, -0x20

    if-ge p1, v0, :cond_20

    const/16 v0, -0x8000

    if-ge p1, v0, :cond_e

    const/16 v0, -0x2e

    invoke-virtual {p0, v0, p1}, Loe/i;->x(BI)V

    return-void

    :cond_e
    const/16 v0, -0x80

    if-ge p1, v0, :cond_19

    const/16 v0, -0x2f

    int-to-short p1, p1

    invoke-virtual {p0, v0, p1}, Loe/i;->D(BS)V

    return-void

    :cond_19
    const/16 v0, -0x30

    int-to-byte p1, p1

    invoke-virtual {p0, v0, p1}, Loe/i;->w(BB)V

    return-void

    :cond_20
    const/16 v0, 0x80

    if-ge p1, v0, :cond_29

    int-to-byte p1, p1

    invoke-virtual {p0, p1}, Loe/i;->v(B)V

    return-void

    :cond_29
    const/16 v0, 0x100

    if-ge p1, v0, :cond_34

    const/16 v0, -0x34

    int-to-byte p1, p1

    invoke-virtual {p0, v0, p1}, Loe/i;->w(BB)V

    return-void

    :cond_34
    const/high16 v0, 0x10000

    if-ge p1, v0, :cond_3f

    const/16 v0, -0x33

    int-to-short p1, p1

    invoke-virtual {p0, v0, p1}, Loe/i;->D(BS)V

    return-void

    :cond_3f
    const/16 v0, -0x32

    invoke-virtual {p0, v0, p1}, Loe/i;->x(BI)V

    return-void
.end method

.method public final p(I)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-ltz p1, :cond_1e

    const/16 v0, 0x10

    if-ge p1, v0, :cond_d

    or-int/lit8 p1, p1, -0x80

    int-to-byte p1, p1

    invoke-virtual {p0, p1}, Loe/i;->v(B)V

    return-void

    :cond_d
    const/high16 v0, 0x10000

    if-ge p1, v0, :cond_18

    const/16 v0, -0x22

    int-to-short p1, p1

    invoke-virtual {p0, v0, p1}, Loe/i;->D(BS)V

    return-void

    :cond_18
    const/16 v0, -0x21

    invoke-virtual {p0, v0, p1}, Loe/i;->x(BI)V

    return-void

    :cond_1e
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "map size must be >= 0"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final q()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/16 v0, -0x40

    invoke-virtual {p0, v0}, Loe/i;->v(B)V

    return-void
.end method

.method public final r(I)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/16 v0, 0x20

    if-ge p1, v0, :cond_b

    or-int/lit8 p1, p1, -0x60

    int-to-byte p1, p1

    invoke-virtual {p0, p1}, Loe/i;->v(B)V

    return-void

    :cond_b
    iget-boolean v0, p0, Loe/i;->c:Z

    if-eqz v0, :cond_1a

    const/16 v0, 0x100

    if-ge p1, v0, :cond_1a

    const/16 v0, -0x27

    int-to-byte p1, p1

    invoke-virtual {p0, v0, p1}, Loe/i;->w(BB)V

    return-void

    :cond_1a
    const/high16 v0, 0x10000

    if-ge p1, v0, :cond_25

    const/16 v0, -0x26

    int-to-short p1, p1

    invoke-virtual {p0, v0, p1}, Loe/i;->D(BS)V

    return-void

    :cond_25
    const/16 v0, -0x25

    invoke-virtual {p0, v0, p1}, Loe/i;->x(BI)V

    return-void
.end method

.method public final s(S)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/16 v0, -0x20

    if-ge p1, v0, :cond_15

    const/16 v0, -0x80

    if-ge p1, v0, :cond_e

    const/16 v0, -0x2f

    invoke-virtual {p0, v0, p1}, Loe/i;->D(BS)V

    return-void

    :cond_e
    const/16 v0, -0x30

    int-to-byte p1, p1

    invoke-virtual {p0, v0, p1}, Loe/i;->w(BB)V

    return-void

    :cond_15
    const/16 v0, 0x80

    if-ge p1, v0, :cond_1e

    int-to-byte p1, p1

    invoke-virtual {p0, p1}, Loe/i;->v(B)V

    return-void

    :cond_1e
    const/16 v0, 0x100

    if-ge p1, v0, :cond_29

    const/16 v0, -0x34

    int-to-byte p1, p1

    invoke-virtual {p0, v0, p1}, Loe/i;->w(BB)V

    return-void

    :cond_29
    const/16 v0, -0x33

    invoke-virtual {p0, v0, p1}, Loe/i;->D(BS)V

    return-void
.end method

.method public final u(Ljava/lang/String;)V
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-gtz v0, :cond_b

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Loe/i;->r(I)V

    return-void

    :cond_b
    sget-boolean v0, Loe/i;->h:Z

    if-nez v0, :cond_10c

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    iget v1, p0, Loe/i;->a:I

    if-ge v0, v1, :cond_19

    goto/16 :goto_10c

    :cond_19
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, -0x26

    const-string v2, "Unexpected UTF-8 encoder state"

    const/16 v3, 0x100

    const/high16 v4, 0x10000

    if-ge v0, v3, :cond_8f

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    mul-int/lit8 v0, v0, 0x6

    add-int/lit8 v0, v0, 0x3

    invoke-virtual {p0, v0}, Loe/i;->d(I)V

    iget v0, p0, Loe/i;->f:I

    add-int/lit8 v0, v0, 0x2

    invoke-virtual {p0, v0, p1}, Loe/i;->b(ILjava/lang/String;)I

    move-result v0

    if-ltz v0, :cond_fe

    iget-boolean p1, p0, Loe/i;->c:Z

    if-eqz p1, :cond_61

    if-ge v0, v3, :cond_61

    iget-object p1, p0, Loe/i;->e:Lorg/msgpack/core/buffer/MessageBuffer;

    iget v1, p0, Loe/i;->f:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Loe/i;->f:I

    const/16 v2, -0x27

    invoke-virtual {p1, v1, v2}, Lorg/msgpack/core/buffer/MessageBuffer;->putByte(IB)V

    iget-object p1, p0, Loe/i;->e:Lorg/msgpack/core/buffer/MessageBuffer;

    iget v1, p0, Loe/i;->f:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Loe/i;->f:I

    int-to-byte v2, v0

    invoke-virtual {p1, v1, v2}, Lorg/msgpack/core/buffer/MessageBuffer;->putByte(IB)V

    iget p1, p0, Loe/i;->f:I

    add-int/2addr p1, v0

    iput p1, p0, Loe/i;->f:I

    return-void

    :cond_61
    if-ge v0, v4, :cond_89

    iget-object p1, p0, Loe/i;->e:Lorg/msgpack/core/buffer/MessageBuffer;

    iget v2, p0, Loe/i;->f:I

    add-int/lit8 v3, v2, 0x3

    add-int/lit8 v2, v2, 0x2

    invoke-virtual {p1, v3, p1, v2, v0}, Lorg/msgpack/core/buffer/MessageBuffer;->putMessageBuffer(ILorg/msgpack/core/buffer/MessageBuffer;II)V

    iget-object p1, p0, Loe/i;->e:Lorg/msgpack/core/buffer/MessageBuffer;

    iget v2, p0, Loe/i;->f:I

    add-int/lit8 v3, v2, 0x1

    iput v3, p0, Loe/i;->f:I

    invoke-virtual {p1, v2, v1}, Lorg/msgpack/core/buffer/MessageBuffer;->putByte(IB)V

    iget-object p1, p0, Loe/i;->e:Lorg/msgpack/core/buffer/MessageBuffer;

    iget v1, p0, Loe/i;->f:I

    int-to-short v2, v0

    invoke-virtual {p1, v1, v2}, Lorg/msgpack/core/buffer/MessageBuffer;->putShort(IS)V

    iget p1, p0, Loe/i;->f:I

    add-int/lit8 p1, p1, 0x2

    add-int/2addr p1, v0

    iput p1, p0, Loe/i;->f:I

    return-void

    :cond_89
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_8f
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-ge v0, v4, :cond_fe

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    mul-int/lit8 v0, v0, 0x6

    add-int/lit8 v0, v0, 0x5

    invoke-virtual {p0, v0}, Loe/i;->d(I)V

    iget v0, p0, Loe/i;->f:I

    add-int/lit8 v0, v0, 0x3

    invoke-virtual {p0, v0, p1}, Loe/i;->b(ILjava/lang/String;)I

    move-result v0

    if-ltz v0, :cond_fe

    if-ge v0, v4, :cond_c7

    iget-object p1, p0, Loe/i;->e:Lorg/msgpack/core/buffer/MessageBuffer;

    iget v2, p0, Loe/i;->f:I

    add-int/lit8 v3, v2, 0x1

    iput v3, p0, Loe/i;->f:I

    invoke-virtual {p1, v2, v1}, Lorg/msgpack/core/buffer/MessageBuffer;->putByte(IB)V

    iget-object p1, p0, Loe/i;->e:Lorg/msgpack/core/buffer/MessageBuffer;

    iget v1, p0, Loe/i;->f:I

    int-to-short v2, v0

    invoke-virtual {p1, v1, v2}, Lorg/msgpack/core/buffer/MessageBuffer;->putShort(IS)V

    iget p1, p0, Loe/i;->f:I

    add-int/lit8 p1, p1, 0x2

    add-int/2addr p1, v0

    iput p1, p0, Loe/i;->f:I

    return-void

    :cond_c7
    int-to-long v3, v0

    const-wide v5, 0x100000000L

    cmp-long p1, v3, v5

    if-gez p1, :cond_f8

    iget-object p1, p0, Loe/i;->e:Lorg/msgpack/core/buffer/MessageBuffer;

    iget v1, p0, Loe/i;->f:I

    add-int/lit8 v2, v1, 0x5

    add-int/lit8 v1, v1, 0x3

    invoke-virtual {p1, v2, p1, v1, v0}, Lorg/msgpack/core/buffer/MessageBuffer;->putMessageBuffer(ILorg/msgpack/core/buffer/MessageBuffer;II)V

    iget-object p1, p0, Loe/i;->e:Lorg/msgpack/core/buffer/MessageBuffer;

    iget v1, p0, Loe/i;->f:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Loe/i;->f:I

    const/16 v2, -0x25

    invoke-virtual {p1, v1, v2}, Lorg/msgpack/core/buffer/MessageBuffer;->putByte(IB)V

    iget-object p1, p0, Loe/i;->e:Lorg/msgpack/core/buffer/MessageBuffer;

    iget v1, p0, Loe/i;->f:I

    invoke-virtual {p1, v1, v0}, Lorg/msgpack/core/buffer/MessageBuffer;->putInt(II)V

    iget p1, p0, Loe/i;->f:I

    add-int/lit8 p1, p1, 0x4

    add-int/2addr p1, v0

    iput p1, p0, Loe/i;->f:I

    return-void

    :cond_f8
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_fe
    sget-object v0, Loe/g;->a:Ljava/nio/charset/Charset;

    invoke-virtual {p1, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    array-length v0, p1

    invoke-virtual {p0, v0}, Loe/i;->r(I)V

    invoke-virtual {p0, p1}, Loe/i;->a([B)V

    return-void

    :cond_10c
    :goto_10c
    sget-object v0, Loe/g;->a:Ljava/nio/charset/Charset;

    invoke-virtual {p1, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    array-length v0, p1

    invoke-virtual {p0, v0}, Loe/i;->r(I)V

    invoke-virtual {p0, p1}, Loe/i;->a([B)V

    return-void
.end method

.method public final v(B)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Loe/i;->d(I)V

    iget-object v0, p0, Loe/i;->e:Lorg/msgpack/core/buffer/MessageBuffer;

    iget v1, p0, Loe/i;->f:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Loe/i;->f:I

    invoke-virtual {v0, v1, p1}, Lorg/msgpack/core/buffer/MessageBuffer;->putByte(IB)V

    return-void
.end method

.method public final w(BB)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x2

    invoke-virtual {p0, v0}, Loe/i;->d(I)V

    iget-object v0, p0, Loe/i;->e:Lorg/msgpack/core/buffer/MessageBuffer;

    iget v1, p0, Loe/i;->f:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Loe/i;->f:I

    invoke-virtual {v0, v1, p1}, Lorg/msgpack/core/buffer/MessageBuffer;->putByte(IB)V

    iget-object p1, p0, Loe/i;->e:Lorg/msgpack/core/buffer/MessageBuffer;

    iget v0, p0, Loe/i;->f:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Loe/i;->f:I

    invoke-virtual {p1, v0, p2}, Lorg/msgpack/core/buffer/MessageBuffer;->putByte(IB)V

    return-void
.end method

.method public final x(BI)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x5

    invoke-virtual {p0, v0}, Loe/i;->d(I)V

    iget-object v0, p0, Loe/i;->e:Lorg/msgpack/core/buffer/MessageBuffer;

    iget v1, p0, Loe/i;->f:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Loe/i;->f:I

    invoke-virtual {v0, v1, p1}, Lorg/msgpack/core/buffer/MessageBuffer;->putByte(IB)V

    iget-object p1, p0, Loe/i;->e:Lorg/msgpack/core/buffer/MessageBuffer;

    iget v0, p0, Loe/i;->f:I

    invoke-virtual {p1, v0, p2}, Lorg/msgpack/core/buffer/MessageBuffer;->putInt(II)V

    iget p1, p0, Loe/i;->f:I

    add-int/lit8 p1, p1, 0x4

    iput p1, p0, Loe/i;->f:I

    return-void
.end method
