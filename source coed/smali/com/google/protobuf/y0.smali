###### Class com.google.protobuf.y0 (com.google.protobuf.y0)
.class public final Lcom/google/protobuf/y0;
.super Ljava/lang/Object;


# static fields
.field public static final a:Lcom/google/protobuf/y0$b;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    sget-boolean v0, Lcom/google/protobuf/x0;->e:Z

    if-eqz v0, :cond_14

    sget-boolean v0, Lcom/google/protobuf/x0;->d:Z

    if-eqz v0, :cond_14

    invoke-static {}, Lcom/google/protobuf/b;->a()Z

    move-result v0

    if-nez v0, :cond_14

    new-instance v0, Lcom/google/protobuf/y0$e;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    goto :goto_19

    :cond_14
    new-instance v0, Lcom/google/protobuf/y0$c;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    :goto_19
    sput-object v0, Lcom/google/protobuf/y0;->a:Lcom/google/protobuf/y0$b;

    return-void
.end method

.method public static a(I[BI)I
    .registers 6

    add-int/lit8 v0, p0, -0x1

    aget-byte v0, p1, v0

    sub-int/2addr p2, p0

    if-eqz p2, :cond_24

    const/4 v1, 0x1

    if-eq p2, v1, :cond_1d

    const/4 v2, 0x2

    if-ne p2, v2, :cond_17

    aget-byte p2, p1, p0

    add-int/2addr p0, v1

    aget-byte p0, p1, p0

    invoke-static {v0, p2, p0}, Lcom/google/protobuf/y0;->g(III)I

    move-result p0

    return p0

    :cond_17
    new-instance p0, Ljava/lang/AssertionError;

    invoke-direct {p0}, Ljava/lang/AssertionError;-><init>()V

    throw p0

    :cond_1d
    aget-byte p0, p1, p0

    invoke-static {v0, p0}, Lcom/google/protobuf/y0;->f(II)I

    move-result p0

    return p0

    :cond_24
    const/16 p0, -0xc

    if-le v0, p0, :cond_2a

    const/4 p0, -0x1

    return p0

    :cond_2a
    return v0
.end method

.method public static b(Ljava/nio/ByteBuffer;III)I
    .registers 6

    if-eqz p3, :cond_25

    const/4 v0, 0x1

    if-eq p3, v0, :cond_1c

    const/4 v1, 0x2

    if-ne p3, v1, :cond_16

    invoke-virtual {p0, p2}, Ljava/nio/ByteBuffer;->get(I)B

    move-result p3

    add-int/2addr p2, v0

    invoke-virtual {p0, p2}, Ljava/nio/ByteBuffer;->get(I)B

    move-result p0

    invoke-static {p1, p3, p0}, Lcom/google/protobuf/y0;->g(III)I

    move-result p0

    return p0

    :cond_16
    new-instance p0, Ljava/lang/AssertionError;

    invoke-direct {p0}, Ljava/lang/AssertionError;-><init>()V

    throw p0

    :cond_1c
    invoke-virtual {p0, p2}, Ljava/nio/ByteBuffer;->get(I)B

    move-result p0

    invoke-static {p1, p0}, Lcom/google/protobuf/y0;->f(II)I

    move-result p0

    return p0

    :cond_25
    const/16 p0, -0xc

    if-le p1, p0, :cond_2b

    const/4 p0, -0x1

    return p0

    :cond_2b
    return p1
.end method

.method public static c(Ljava/nio/ByteBuffer;II)Ljava/lang/String;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    sget-object v0, Lcom/google/protobuf/y0;->a:Lcom/google/protobuf/y0$b;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->hasArray()Z

    move-result v1

    if-eqz v1, :cond_19

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->arrayOffset()I

    move-result v1

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object p0

    add-int/2addr v1, p1

    invoke-virtual {v0, v1, p0, p2}, Lcom/google/protobuf/y0$b;->a(I[BI)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_19
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->isDirect()Z

    move-result v1

    if-eqz v1, :cond_24

    invoke-virtual {v0, p0, p1, p2}, Lcom/google/protobuf/y0$b;->c(Ljava/nio/ByteBuffer;II)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_24
    invoke-static {p0, p1, p2}, Lcom/google/protobuf/y0$b;->b(Ljava/nio/ByteBuffer;II)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static d(Ljava/lang/String;Ljava/nio/ByteBuffer;)V
    .registers 7

    sget-object v0, Lcom/google/protobuf/y0;->a:Lcom/google/protobuf/y0$b;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->hasArray()Z

    move-result v1

    if-eqz v1, :cond_25

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->arrayOffset()I

    move-result v1

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v2

    invoke-virtual {p1}, Ljava/nio/Buffer;->position()I

    move-result v3

    add-int/2addr v3, v1

    invoke-virtual {p1}, Ljava/nio/Buffer;->remaining()I

    move-result v4

    invoke-virtual {v0, p0, v2, v3, v4}, Lcom/google/protobuf/y0$b;->d(Ljava/lang/CharSequence;[BII)I

    move-result p0

    sub-int/2addr p0, v1

    invoke-virtual {p1, p0}, Ljava/nio/Buffer;->position(I)Ljava/nio/Buffer;

    return-void

    :cond_25
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->isDirect()Z

    move-result v1

    if-eqz v1, :cond_2f

    invoke-virtual {v0, p0, p1}, Lcom/google/protobuf/y0$b;->f(Ljava/lang/CharSequence;Ljava/nio/ByteBuffer;)V

    return-void

    :cond_2f
    invoke-static {p0, p1}, Lcom/google/protobuf/y0$b;->e(Ljava/lang/CharSequence;Ljava/nio/ByteBuffer;)V

    return-void
.end method

.method public static e(Ljava/lang/String;)I
    .registers 9

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_6
    if-ge v2, v0, :cond_13

    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    const/16 v4, 0x80

    if-ge v3, v4, :cond_13

    add-int/lit8 v2, v2, 0x1

    goto :goto_6

    :cond_13
    move v3, v0

    :goto_14
    if-ge v2, v0, :cond_59

    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v4

    const/16 v5, 0x800

    if-ge v4, v5, :cond_26

    rsub-int/lit8 v4, v4, 0x7f

    ushr-int/lit8 v4, v4, 0x1f

    add-int/2addr v3, v4

    add-int/lit8 v2, v2, 0x1

    goto :goto_14

    :cond_26
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v4

    :goto_2a
    if-ge v2, v4, :cond_58

    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v6

    if-ge v6, v5, :cond_38

    rsub-int/lit8 v6, v6, 0x7f

    ushr-int/lit8 v6, v6, 0x1f

    add-int/2addr v1, v6

    goto :goto_55

    :cond_38
    add-int/lit8 v1, v1, 0x2

    const v7, 0xd800

    if-gt v7, v6, :cond_55

    const v7, 0xdfff

    if-gt v6, v7, :cond_55

    invoke-static {p0, v2}, Ljava/lang/Character;->codePointAt(Ljava/lang/CharSequence;I)I

    move-result v6

    const/high16 v7, 0x10000

    if-lt v6, v7, :cond_4f

    add-int/lit8 v2, v2, 0x1

    goto :goto_55

    :cond_4f
    new-instance p0, Lcom/google/protobuf/y0$d;

    invoke-direct {p0, v2, v4}, Lcom/google/protobuf/y0$d;-><init>(II)V

    throw p0

    :cond_55
    :goto_55
    add-int/lit8 v2, v2, 0x1

    goto :goto_2a

    :cond_58
    add-int/2addr v3, v1

    :cond_59
    if-lt v3, v0, :cond_5c

    return v3

    :cond_5c
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "UTF-8 length does not fit in int: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    int-to-long v1, v3

    const-wide v3, 0x100000000L

    add-long/2addr v1, v3

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static f(II)I
    .registers 3

    const/16 v0, -0xc

    if-gt p0, v0, :cond_d

    const/16 v0, -0x41

    if-le p1, v0, :cond_9

    goto :goto_d

    :cond_9
    shl-int/lit8 p1, p1, 0x8

    xor-int/2addr p0, p1

    return p0

    :cond_d
    :goto_d
    const/4 p0, -0x1

    return p0
.end method

.method public static g(III)I
    .registers 4

    const/16 v0, -0xc

    if-gt p0, v0, :cond_12

    const/16 v0, -0x41

    if-gt p1, v0, :cond_12

    if-le p2, v0, :cond_b

    goto :goto_12

    :cond_b
    shl-int/lit8 p1, p1, 0x8

    xor-int/2addr p0, p1

    shl-int/lit8 p1, p2, 0x10

    xor-int/2addr p0, p1

    return p0

    :cond_12
    :goto_12
    const/4 p0, -0x1

    return p0
.end method

###### Class com.google.protobuf.y0.a (com.google.protobuf.y0$a)
.class public final Lcom/google/protobuf/y0$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# direct methods
.method public static a(BBBB[CI)V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    invoke-static {p1}, Lcom/google/protobuf/y0$a;->d(B)Z

    move-result v0

    if-nez v0, :cond_41

    shl-int/lit8 v0, p0, 0x1c

    add-int/lit8 v1, p1, 0x70

    add-int/2addr v1, v0

    shr-int/lit8 v0, v1, 0x1e

    if-nez v0, :cond_41

    invoke-static {p2}, Lcom/google/protobuf/y0$a;->d(B)Z

    move-result v0

    if-nez v0, :cond_41

    invoke-static {p3}, Lcom/google/protobuf/y0$a;->d(B)Z

    move-result v0

    if-nez v0, :cond_41

    and-int/lit8 p0, p0, 0x7

    shl-int/lit8 p0, p0, 0x12

    and-int/lit8 p1, p1, 0x3f

    shl-int/lit8 p1, p1, 0xc

    or-int/2addr p0, p1

    and-int/lit8 p1, p2, 0x3f

    shl-int/lit8 p1, p1, 0x6

    or-int/2addr p0, p1

    and-int/lit8 p1, p3, 0x3f

    or-int/2addr p0, p1

    ushr-int/lit8 p1, p0, 0xa

    const p2, 0xd7c0

    add-int/2addr p1, p2

    int-to-char p1, p1

    aput-char p1, p4, p5

    add-int/lit8 p5, p5, 0x1

    and-int/lit16 p0, p0, 0x3ff

    const p1, 0xdc00

    add-int/2addr p0, p1

    int-to-char p0, p0

    aput-char p0, p4, p5

    return-void

    :cond_41
    invoke-static {}, Lcom/google/protobuf/InvalidProtocolBufferException;->invalidUtf8()Lcom/google/protobuf/InvalidProtocolBufferException;

    move-result-object p0

    throw p0
.end method

.method public static b(BB[CI)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    const/16 v0, -0x3e

    if-lt p0, v0, :cond_15

    invoke-static {p1}, Lcom/google/protobuf/y0$a;->d(B)Z

    move-result v0

    if-nez v0, :cond_15

    and-int/lit8 p0, p0, 0x1f

    shl-int/lit8 p0, p0, 0x6

    and-int/lit8 p1, p1, 0x3f

    or-int/2addr p0, p1

    int-to-char p0, p0

    aput-char p0, p2, p3

    return-void

    :cond_15
    invoke-static {}, Lcom/google/protobuf/InvalidProtocolBufferException;->invalidUtf8()Lcom/google/protobuf/InvalidProtocolBufferException;

    move-result-object p0

    throw p0
.end method

.method public static c(BBB[CI)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    invoke-static {p1}, Lcom/google/protobuf/y0$a;->d(B)Z

    move-result v0

    if-nez v0, :cond_2a

    const/16 v0, -0x20

    const/16 v1, -0x60

    if-ne p0, v0, :cond_e

    if-lt p1, v1, :cond_2a

    :cond_e
    const/16 v0, -0x13

    if-ne p0, v0, :cond_14

    if-ge p1, v1, :cond_2a

    :cond_14
    invoke-static {p2}, Lcom/google/protobuf/y0$a;->d(B)Z

    move-result v0

    if-nez v0, :cond_2a

    and-int/lit8 p0, p0, 0xf

    shl-int/lit8 p0, p0, 0xc

    and-int/lit8 p1, p1, 0x3f

    shl-int/lit8 p1, p1, 0x6

    or-int/2addr p0, p1

    and-int/lit8 p1, p2, 0x3f

    or-int/2addr p0, p1

    int-to-char p0, p0

    aput-char p0, p3, p4

    return-void

    :cond_2a
    invoke-static {}, Lcom/google/protobuf/InvalidProtocolBufferException;->invalidUtf8()Lcom/google/protobuf/InvalidProtocolBufferException;

    move-result-object p0

    throw p0
.end method

.method public static d(B)Z
    .registers 2

    const/16 v0, -0x41

    if-le p0, v0, :cond_6

    const/4 p0, 0x1

    return p0

    :cond_6
    const/4 p0, 0x0

    return p0
.end method

###### Class com.google.protobuf.y0.b (com.google.protobuf.y0$b)
.class public abstract Lcom/google/protobuf/y0$b;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "b"
.end annotation


# direct methods
.method public static b(Ljava/nio/ByteBuffer;II)Ljava/lang/String;
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    or-int v0, p1, p2

    invoke-virtual {p0}, Ljava/nio/Buffer;->limit()I

    move-result v1

    sub-int/2addr v1, p1

    sub-int/2addr v1, p2

    or-int/2addr v0, v1

    const/4 v1, 0x0

    if-ltz v0, :cond_a7

    add-int v0, p1, p2

    new-array v6, p2, [C

    const/4 p2, 0x0

    :goto_11
    if-ge p1, v0, :cond_22

    invoke-virtual {p0, p1}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v2

    if-ltz v2, :cond_22

    add-int/lit8 p1, p1, 0x1

    add-int/lit8 v3, p2, 0x1

    int-to-char v2, v2

    aput-char v2, v6, p2

    move p2, v3

    goto :goto_11

    :cond_22
    move v7, p2

    :goto_23
    if-ge p1, v0, :cond_a1

    add-int/lit8 p2, p1, 0x1

    invoke-virtual {p0, p1}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v2

    if-ltz v2, :cond_46

    add-int/lit8 p1, v7, 0x1

    int-to-char v2, v2

    aput-char v2, v6, v7

    :goto_32
    if-ge p2, v0, :cond_43

    invoke-virtual {p0, p2}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v2

    if-ltz v2, :cond_43

    add-int/lit8 p2, p2, 0x1

    add-int/lit8 v3, p1, 0x1

    int-to-char v2, v2

    aput-char v2, v6, p1

    move p1, v3

    goto :goto_32

    :cond_43
    move v7, p1

    move p1, p2

    goto :goto_23

    :cond_46
    const/16 v3, -0x20

    if-ge v2, v3, :cond_5e

    if-ge p2, v0, :cond_59

    add-int/lit8 p1, p1, 0x2

    invoke-virtual {p0, p2}, Ljava/nio/ByteBuffer;->get(I)B

    move-result p2

    add-int/lit8 v3, v7, 0x1

    invoke-static {v2, p2, v6, v7}, Lcom/google/protobuf/y0$a;->b(BB[CI)V

    move v7, v3

    goto :goto_23

    :cond_59
    invoke-static {}, Lcom/google/protobuf/InvalidProtocolBufferException;->invalidUtf8()Lcom/google/protobuf/InvalidProtocolBufferException;

    move-result-object p0

    throw p0

    :cond_5e
    const/16 v3, -0x10

    if-ge v2, v3, :cond_7e

    add-int/lit8 v3, v0, -0x1

    if-ge p2, v3, :cond_79

    add-int/lit8 v3, p1, 0x2

    invoke-virtual {p0, p2}, Ljava/nio/ByteBuffer;->get(I)B

    move-result p2

    add-int/lit8 p1, p1, 0x3

    invoke-virtual {p0, v3}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v3

    add-int/lit8 v4, v7, 0x1

    invoke-static {v2, p2, v3, v6, v7}, Lcom/google/protobuf/y0$a;->c(BBB[CI)V

    move v7, v4

    goto :goto_23

    :cond_79
    invoke-static {}, Lcom/google/protobuf/InvalidProtocolBufferException;->invalidUtf8()Lcom/google/protobuf/InvalidProtocolBufferException;

    move-result-object p0

    throw p0

    :cond_7e
    add-int/lit8 v3, v0, -0x2

    if-ge p2, v3, :cond_9c

    add-int/lit8 v3, p1, 0x2

    invoke-virtual {p0, p2}, Ljava/nio/ByteBuffer;->get(I)B

    move-result p2

    add-int/lit8 v4, p1, 0x3

    invoke-virtual {p0, v3}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v3

    add-int/lit8 p1, p1, 0x4

    invoke-virtual {p0, v4}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v5

    move v4, v3

    move v3, p2

    invoke-static/range {v2 .. v7}, Lcom/google/protobuf/y0$a;->a(BBBB[CI)V

    add-int/lit8 v7, v7, 0x2

    goto :goto_23

    :cond_9c
    invoke-static {}, Lcom/google/protobuf/InvalidProtocolBufferException;->invalidUtf8()Lcom/google/protobuf/InvalidProtocolBufferException;

    move-result-object p0

    throw p0

    :cond_a1
    new-instance p0, Ljava/lang/String;

    invoke-direct {p0, v6, v1, v7}, Ljava/lang/String;-><init>([CII)V

    return-object p0

    :cond_a7
    new-instance v0, Ljava/lang/ArrayIndexOutOfBoundsException;

    invoke-virtual {p0}, Ljava/nio/Buffer;->limit()I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    const/4 v2, 0x3

    new-array v2, v2, [Ljava/lang/Object;

    aput-object p0, v2, v1

    const/4 p0, 0x1

    aput-object p1, v2, p0

    const/4 p0, 0x2

    aput-object p2, v2, p0

    const-string p0, "buffer limit=%d, index=%d, limit=%d"

    invoke-static {p0, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/ArrayIndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static e(Ljava/lang/CharSequence;Ljava/nio/ByteBuffer;)V
    .registers 10

    invoke-interface {p0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    invoke-virtual {p1}, Ljava/nio/Buffer;->position()I

    move-result v1

    const/4 v2, 0x0

    :goto_9
    const/16 v3, 0x80

    if-ge v2, v0, :cond_1c

    :try_start_d
    invoke-interface {p0, v2}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v4

    if-ge v4, v3, :cond_1c

    add-int v3, v1, v2

    int-to-byte v4, v4

    invoke-virtual {p1, v3, v4}, Ljava/nio/ByteBuffer;->put(IB)Ljava/nio/ByteBuffer;

    add-int/lit8 v2, v2, 0x1

    goto :goto_9

    :cond_1c
    if-ne v2, v0, :cond_24

    add-int v0, v1, v2

    invoke-virtual {p1, v0}, Ljava/nio/Buffer;->position(I)Ljava/nio/Buffer;

    return-void

    :cond_24
    add-int/2addr v1, v2

    :goto_25
    if-ge v2, v0, :cond_c4

    invoke-interface {p0, v2}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v4

    if-ge v4, v3, :cond_33

    int-to-byte v4, v4

    invoke-virtual {p1, v1, v4}, Ljava/nio/ByteBuffer;->put(IB)Ljava/nio/ByteBuffer;
    :try_end_31
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_d .. :try_end_31} :catch_c8

    goto/16 :goto_be

    :cond_33
    const/16 v5, 0x800

    if-ge v4, v5, :cond_4e

    add-int/lit8 v5, v1, 0x1

    ushr-int/lit8 v6, v4, 0x6

    or-int/lit16 v6, v6, 0xc0

    int-to-byte v6, v6

    :try_start_3e
    invoke-virtual {p1, v1, v6}, Ljava/nio/ByteBuffer;->put(IB)Ljava/nio/ByteBuffer;

    and-int/lit8 v1, v4, 0x3f

    or-int/2addr v1, v3

    int-to-byte v1, v1

    invoke-virtual {p1, v5, v1}, Ljava/nio/ByteBuffer;->put(IB)Ljava/nio/ByteBuffer;
    :try_end_48
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_3e .. :try_end_48} :catch_4b

    move v1, v5

    goto/16 :goto_be

    :catch_4b
    move v1, v5

    goto/16 :goto_c8

    :cond_4e
    const v5, 0xd800

    if-lt v4, v5, :cond_a2

    const v5, 0xdfff

    if-ge v5, v4, :cond_59

    goto :goto_a2

    :cond_59
    add-int/lit8 v5, v2, 0x1

    if-eq v5, v0, :cond_9c

    :try_start_5d
    invoke-interface {p0, v5}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v2

    invoke-static {v4, v2}, Ljava/lang/Character;->isSurrogatePair(CC)Z

    move-result v6

    if-eqz v6, :cond_9b

    invoke-static {v4, v2}, Ljava/lang/Character;->toCodePoint(CC)I

    move-result v2
    :try_end_6b
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_5d .. :try_end_6b} :catch_94

    add-int/lit8 v4, v1, 0x1

    ushr-int/lit8 v6, v2, 0x12

    or-int/lit16 v6, v6, 0xf0

    int-to-byte v6, v6

    :try_start_72
    invoke-virtual {p1, v1, v6}, Ljava/nio/ByteBuffer;->put(IB)Ljava/nio/ByteBuffer;
    :try_end_75
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_72 .. :try_end_75} :catch_99

    add-int/lit8 v6, v1, 0x2

    ushr-int/lit8 v7, v2, 0xc

    and-int/lit8 v7, v7, 0x3f

    or-int/2addr v7, v3

    int-to-byte v7, v7

    :try_start_7d
    invoke-virtual {p1, v4, v7}, Ljava/nio/ByteBuffer;->put(IB)Ljava/nio/ByteBuffer;
    :try_end_80
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_7d .. :try_end_80} :catch_96

    add-int/lit8 v1, v1, 0x3

    ushr-int/lit8 v4, v2, 0x6

    and-int/lit8 v4, v4, 0x3f

    or-int/2addr v4, v3

    int-to-byte v4, v4

    :try_start_88
    invoke-virtual {p1, v6, v4}, Ljava/nio/ByteBuffer;->put(IB)Ljava/nio/ByteBuffer;

    and-int/lit8 v2, v2, 0x3f

    or-int/2addr v2, v3

    int-to-byte v2, v2

    invoke-virtual {p1, v1, v2}, Ljava/nio/ByteBuffer;->put(IB)Ljava/nio/ByteBuffer;
    :try_end_92
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_88 .. :try_end_92} :catch_94

    move v2, v5

    goto :goto_be

    :catch_94
    :goto_94
    move v2, v5

    goto :goto_c8

    :catch_96
    move v2, v5

    move v1, v6

    goto :goto_c8

    :catch_99
    move v1, v4

    goto :goto_94

    :cond_9b
    move v2, v5

    :cond_9c
    :try_start_9c
    new-instance v3, Lcom/google/protobuf/y0$d;

    invoke-direct {v3, v2, v0}, Lcom/google/protobuf/y0$d;-><init>(II)V

    throw v3
    :try_end_a2
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_9c .. :try_end_a2} :catch_c8

    :cond_a2
    :goto_a2
    add-int/lit8 v5, v1, 0x1

    ushr-int/lit8 v6, v4, 0xc

    or-int/lit16 v6, v6, 0xe0

    int-to-byte v6, v6

    :try_start_a9
    invoke-virtual {p1, v1, v6}, Ljava/nio/ByteBuffer;->put(IB)Ljava/nio/ByteBuffer;
    :try_end_ac
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_a9 .. :try_end_ac} :catch_4b

    add-int/lit8 v1, v1, 0x2

    ushr-int/lit8 v6, v4, 0x6

    and-int/lit8 v6, v6, 0x3f

    or-int/2addr v6, v3

    int-to-byte v6, v6

    :try_start_b4
    invoke-virtual {p1, v5, v6}, Ljava/nio/ByteBuffer;->put(IB)Ljava/nio/ByteBuffer;

    and-int/lit8 v4, v4, 0x3f

    or-int/2addr v4, v3

    int-to-byte v4, v4

    invoke-virtual {p1, v1, v4}, Ljava/nio/ByteBuffer;->put(IB)Ljava/nio/ByteBuffer;

    :goto_be
    add-int/lit8 v2, v2, 0x1

    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_25

    :cond_c4
    invoke-virtual {p1, v1}, Ljava/nio/Buffer;->position(I)Ljava/nio/Buffer;
    :try_end_c7
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_b4 .. :try_end_c7} :catch_c8

    return-void

    :catch_c8
    :goto_c8
    invoke-virtual {p1}, Ljava/nio/Buffer;->position()I

    move-result v0

    invoke-virtual {p1}, Ljava/nio/Buffer;->position()I

    move-result p1

    sub-int/2addr v1, p1

    add-int/lit8 v1, v1, 0x1

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result p1

    add-int/2addr p1, v0

    new-instance v0, Ljava/lang/ArrayIndexOutOfBoundsException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "Failed writing "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {p0, v2}, Ljava/lang/CharSequence;->charAt(I)C

    move-result p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string p0, " at index "

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/ArrayIndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static j(Ljava/nio/ByteBuffer;III)I
    .registers 22

    move-object/from16 v0, p0

    move/from16 v1, p1

    move/from16 v2, p2

    move/from16 v3, p3

    const/4 v4, 0x0

    const/16 v5, -0x13

    const/16 v6, -0x10

    const/16 v7, -0x3e

    const/16 v8, -0x60

    const/16 v9, -0x20

    const/16 v10, -0x41

    if-eqz v1, :cond_a2

    if-lt v2, v3, :cond_1a

    return v1

    :cond_1a
    int-to-byte v11, v1

    if-ge v11, v9, :cond_2c

    if-lt v11, v7, :cond_12b

    add-int/lit8 v1, v2, 0x1

    invoke-virtual {v0, v2}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v2

    if-le v2, v10, :cond_29

    goto/16 :goto_12b

    :cond_29
    move v2, v1

    goto/16 :goto_a2

    :cond_2c
    if-ge v11, v6, :cond_5a

    shr-int/lit8 v1, v1, 0x8

    not-int v1, v1

    int-to-byte v1, v1

    if-nez v1, :cond_41

    add-int/lit8 v1, v2, 0x1

    invoke-virtual {v0, v2}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v2

    if-lt v1, v3, :cond_46

    invoke-static {v11, v2}, Lcom/google/protobuf/y0;->f(II)I

    move-result v0

    return v0

    :cond_41
    move/from16 v17, v2

    move v2, v1

    move/from16 v1, v17

    :cond_46
    if-gt v2, v10, :cond_12b

    if-ne v11, v9, :cond_4c

    if-lt v2, v8, :cond_12b

    :cond_4c
    if-ne v11, v5, :cond_50

    if-ge v2, v8, :cond_12b

    :cond_50
    add-int/lit8 v2, v1, 0x1

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v1

    if-le v1, v10, :cond_a2

    goto/16 :goto_12b

    :cond_5a
    shr-int/lit8 v12, v1, 0x8

    not-int v12, v12

    int-to-byte v12, v12

    if-nez v12, :cond_6f

    add-int/lit8 v1, v2, 0x1

    invoke-virtual {v0, v2}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v12

    if-lt v1, v3, :cond_6d

    invoke-static {v11, v12}, Lcom/google/protobuf/y0;->f(II)I

    move-result v0

    return v0

    :cond_6d
    const/4 v2, 0x0

    goto :goto_77

    :cond_6f
    shr-int/lit8 v1, v1, 0x10

    int-to-byte v1, v1

    move/from16 v17, v2

    move v2, v1

    move/from16 v1, v17

    :goto_77
    if-nez v2, :cond_8b

    add-int/lit8 v2, v1, 0x1

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v1

    if-lt v2, v3, :cond_86

    invoke-static {v11, v12, v1}, Lcom/google/protobuf/y0;->g(III)I

    move-result v0

    return v0

    :cond_86
    move/from16 v17, v2

    move v2, v1

    move/from16 v1, v17

    :cond_8b
    if-gt v12, v10, :cond_12b

    shl-int/lit8 v11, v11, 0x1c

    add-int/lit8 v12, v12, 0x70

    add-int/2addr v12, v11

    shr-int/lit8 v11, v12, 0x1e

    if-nez v11, :cond_12b

    if-gt v2, v10, :cond_12b

    add-int/lit8 v2, v1, 0x1

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v1

    if-le v1, v10, :cond_a2

    goto/16 :goto_12b

    :cond_a2
    :goto_a2
    sget-object v1, Lcom/google/protobuf/y0;->a:Lcom/google/protobuf/y0$b;

    add-int/lit8 v1, v3, -0x7

    move v11, v2

    :goto_a7
    if-ge v11, v1, :cond_bc

    invoke-virtual {v0, v11}, Ljava/nio/ByteBuffer;->getLong(I)J

    move-result-wide v12

    const-wide v14, -0x7f7f7f7f7f7f7f80L    # -2.937446524422997E-306

    and-long/2addr v12, v14

    const-wide/16 v14, 0x0

    cmp-long v16, v12, v14

    if-nez v16, :cond_bc

    add-int/lit8 v11, v11, 0x8

    goto :goto_a7

    :cond_bc
    sub-int/2addr v11, v2

    add-int/2addr v11, v2

    :cond_be
    :goto_be
    if-lt v11, v3, :cond_c1

    return v4

    :cond_c1
    add-int/lit8 v1, v11, 0x1

    invoke-virtual {v0, v11}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v2

    if-gez v2, :cond_12d

    if-ge v2, v9, :cond_da

    if-lt v1, v3, :cond_ce

    return v2

    :cond_ce
    if-lt v2, v7, :cond_12b

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v1

    if-le v1, v10, :cond_d7

    goto :goto_12b

    :cond_d7
    add-int/lit8 v11, v11, 0x2

    goto :goto_be

    :cond_da
    if-ge v2, v6, :cond_100

    add-int/lit8 v12, v3, -0x1

    if-lt v1, v12, :cond_e6

    sub-int/2addr v3, v1

    invoke-static {v0, v2, v1, v3}, Lcom/google/protobuf/y0;->b(Ljava/nio/ByteBuffer;III)I

    move-result v0

    return v0

    :cond_e6
    add-int/lit8 v12, v11, 0x2

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v1

    if-gt v1, v10, :cond_12b

    if-ne v2, v9, :cond_f2

    if-lt v1, v8, :cond_12b

    :cond_f2
    if-ne v2, v5, :cond_f6

    if-ge v1, v8, :cond_12b

    :cond_f6
    invoke-virtual {v0, v12}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v1

    if-le v1, v10, :cond_fd

    goto :goto_12b

    :cond_fd
    add-int/lit8 v11, v11, 0x3

    goto :goto_be

    :cond_100
    add-int/lit8 v12, v3, -0x2

    if-lt v1, v12, :cond_10a

    sub-int/2addr v3, v1

    invoke-static {v0, v2, v1, v3}, Lcom/google/protobuf/y0;->b(Ljava/nio/ByteBuffer;III)I

    move-result v0

    return v0

    :cond_10a
    add-int/lit8 v12, v11, 0x2

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v1

    if-gt v1, v10, :cond_12b

    shl-int/lit8 v2, v2, 0x1c

    add-int/lit8 v1, v1, 0x70

    add-int/2addr v1, v2

    shr-int/lit8 v1, v1, 0x1e

    if-nez v1, :cond_12b

    add-int/lit8 v1, v11, 0x3

    invoke-virtual {v0, v12}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v2

    if-gt v2, v10, :cond_12b

    add-int/lit8 v11, v11, 0x4

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v1

    if-le v1, v10, :cond_be

    :cond_12b
    :goto_12b
    const/4 v0, -0x1

    return v0

    :cond_12d
    move v11, v1

    goto :goto_be
.end method


# virtual methods
.method public abstract a(I[BI)Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation
.end method

.method public abstract c(Ljava/nio/ByteBuffer;II)Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation
.end method

.method public abstract d(Ljava/lang/CharSequence;[BII)I
.end method

.method public abstract f(Ljava/lang/CharSequence;Ljava/nio/ByteBuffer;)V
.end method

.method public final g(I[BI)Z
    .registers 5

    const/4 v0, 0x0

    invoke-virtual {p0, v0, p1, p2, p3}, Lcom/google/protobuf/y0$b;->h(II[BI)I

    move-result p1

    if-nez p1, :cond_9

    const/4 p1, 0x1

    return p1

    :cond_9
    return v0
.end method

.method public abstract h(II[BI)I
.end method

.method public final i(Ljava/nio/ByteBuffer;III)I
    .registers 6

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->hasArray()Z

    move-result v0

    if-eqz v0, :cond_15

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->arrayOffset()I

    move-result v0

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object p1

    add-int/2addr p3, v0

    add-int/2addr v0, p4

    invoke-virtual {p0, p2, p3, p1, v0}, Lcom/google/protobuf/y0$b;->h(II[BI)I

    move-result p1

    return p1

    :cond_15
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->isDirect()Z

    move-result v0

    if-eqz v0, :cond_20

    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/google/protobuf/y0$b;->k(Ljava/nio/ByteBuffer;III)I

    move-result p1

    return p1

    :cond_20
    invoke-static {p1, p2, p3, p4}, Lcom/google/protobuf/y0$b;->j(Ljava/nio/ByteBuffer;III)I

    move-result p1

    return p1
.end method

.method public abstract k(Ljava/nio/ByteBuffer;III)I
.end method

###### Class com.google.protobuf.y0.c (com.google.protobuf.y0$c)
.class public final Lcom/google/protobuf/y0$c;
.super Lcom/google/protobuf/y0$b;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "c"
.end annotation


# virtual methods
.method public final a(I[BI)Ljava/lang/String;
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    or-int v0, p1, p3

    array-length v1, p2

    sub-int/2addr v1, p1

    sub-int/2addr v1, p3

    or-int/2addr v0, v1

    const/4 v1, 0x0

    if-ltz v0, :cond_92

    add-int v0, p1, p3

    new-array v6, p3, [C

    const/4 p3, 0x0

    :goto_e
    if-ge p1, v0, :cond_1d

    aget-byte v2, p2, p1

    if-ltz v2, :cond_1d

    add-int/lit8 p1, p1, 0x1

    add-int/lit8 v3, p3, 0x1

    int-to-char v2, v2

    aput-char v2, v6, p3

    move p3, v3

    goto :goto_e

    :cond_1d
    move v7, p3

    :goto_1e
    if-ge p1, v0, :cond_8c

    add-int/lit8 p3, p1, 0x1

    aget-byte v2, p2, p1

    if-ltz v2, :cond_3d

    add-int/lit8 p1, v7, 0x1

    int-to-char v2, v2

    aput-char v2, v6, v7

    :goto_2b
    if-ge p3, v0, :cond_3a

    aget-byte v2, p2, p3

    if-ltz v2, :cond_3a

    add-int/lit8 p3, p3, 0x1

    add-int/lit8 v3, p1, 0x1

    int-to-char v2, v2

    aput-char v2, v6, p1

    move p1, v3

    goto :goto_2b

    :cond_3a
    move v7, p1

    move p1, p3

    goto :goto_1e

    :cond_3d
    const/16 v3, -0x20

    if-ge v2, v3, :cond_53

    if-ge p3, v0, :cond_4e

    add-int/lit8 p1, p1, 0x2

    aget-byte p3, p2, p3

    add-int/lit8 v3, v7, 0x1

    invoke-static {v2, p3, v6, v7}, Lcom/google/protobuf/y0$a;->b(BB[CI)V

    move v7, v3

    goto :goto_1e

    :cond_4e
    invoke-static {}, Lcom/google/protobuf/InvalidProtocolBufferException;->invalidUtf8()Lcom/google/protobuf/InvalidProtocolBufferException;

    move-result-object p1

    throw p1

    :cond_53
    const/16 v3, -0x10

    if-ge v2, v3, :cond_6f

    add-int/lit8 v3, v0, -0x1

    if-ge p3, v3, :cond_6a

    add-int/lit8 v3, p1, 0x2

    aget-byte p3, p2, p3

    add-int/lit8 p1, p1, 0x3

    aget-byte v3, p2, v3

    add-int/lit8 v4, v7, 0x1

    invoke-static {v2, p3, v3, v6, v7}, Lcom/google/protobuf/y0$a;->c(BBB[CI)V

    move v7, v4

    goto :goto_1e

    :cond_6a
    invoke-static {}, Lcom/google/protobuf/InvalidProtocolBufferException;->invalidUtf8()Lcom/google/protobuf/InvalidProtocolBufferException;

    move-result-object p1

    throw p1

    :cond_6f
    add-int/lit8 v3, v0, -0x2

    if-ge p3, v3, :cond_87

    add-int/lit8 v3, p1, 0x2

    aget-byte p3, p2, p3

    add-int/lit8 v4, p1, 0x3

    aget-byte v3, p2, v3

    add-int/lit8 p1, p1, 0x4

    aget-byte v5, p2, v4

    move v4, v3

    move v3, p3

    invoke-static/range {v2 .. v7}, Lcom/google/protobuf/y0$a;->a(BBBB[CI)V

    add-int/lit8 v7, v7, 0x2

    goto :goto_1e

    :cond_87
    invoke-static {}, Lcom/google/protobuf/InvalidProtocolBufferException;->invalidUtf8()Lcom/google/protobuf/InvalidProtocolBufferException;

    move-result-object p1

    throw p1

    :cond_8c
    new-instance p1, Ljava/lang/String;

    invoke-direct {p1, v6, v1, v7}, Ljava/lang/String;-><init>([CII)V

    return-object p1

    :cond_92
    new-instance v0, Ljava/lang/ArrayIndexOutOfBoundsException;

    array-length p2, p2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    const/4 v2, 0x3

    new-array v2, v2, [Ljava/lang/Object;

    aput-object p2, v2, v1

    const/4 p2, 0x1

    aput-object p1, v2, p2

    const/4 p1, 0x2

    aput-object p3, v2, p1

    const-string p1, "buffer length=%d, index=%d, size=%d"

    invoke-static {p1, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/ArrayIndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final c(Ljava/nio/ByteBuffer;II)Ljava/lang/String;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    invoke-static {p1, p2, p3}, Lcom/google/protobuf/y0$b;->b(Ljava/nio/ByteBuffer;II)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public final d(Ljava/lang/CharSequence;[BII)I
    .registers 12

    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v0

    add-int/2addr p4, p3

    const/4 v1, 0x0

    :goto_6
    const/16 v2, 0x80

    if-ge v1, v0, :cond_1a

    add-int v3, v1, p3

    if-ge v3, p4, :cond_1a

    invoke-interface {p1, v1}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v4

    if-ge v4, v2, :cond_1a

    int-to-byte v2, v4

    aput-byte v2, p2, v3

    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    :cond_1a
    if-ne v1, v0, :cond_1e

    add-int/2addr p3, v0

    return p3

    :cond_1e
    add-int/2addr p3, v1

    :goto_1f
    if-ge v1, v0, :cond_fa

    invoke-interface {p1, v1}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v3

    if-ge v3, v2, :cond_31

    if-ge p3, p4, :cond_31

    add-int/lit8 v4, p3, 0x1

    int-to-byte v3, v3

    aput-byte v3, p2, p3

    move p3, v4

    goto/16 :goto_b5

    :cond_31
    const/16 v4, 0x800

    if-ge v3, v4, :cond_4b

    add-int/lit8 v4, p4, -0x2

    if-gt p3, v4, :cond_4b

    add-int/lit8 v4, p3, 0x1

    ushr-int/lit8 v5, v3, 0x6

    or-int/lit16 v5, v5, 0x3c0

    int-to-byte v5, v5

    aput-byte v5, p2, p3

    add-int/lit8 p3, p3, 0x2

    and-int/lit8 v3, v3, 0x3f

    or-int/2addr v3, v2

    int-to-byte v3, v3

    aput-byte v3, p2, v4

    goto :goto_b5

    :cond_4b
    const v4, 0xdfff

    const v5, 0xd800

    if-lt v3, v5, :cond_55

    if-ge v4, v3, :cond_75

    :cond_55
    add-int/lit8 v6, p4, -0x3

    if-gt p3, v6, :cond_75

    add-int/lit8 v4, p3, 0x1

    ushr-int/lit8 v5, v3, 0xc

    or-int/lit16 v5, v5, 0x1e0

    int-to-byte v5, v5

    aput-byte v5, p2, p3

    add-int/lit8 v5, p3, 0x2

    ushr-int/lit8 v6, v3, 0x6

    and-int/lit8 v6, v6, 0x3f

    or-int/2addr v6, v2

    int-to-byte v6, v6

    aput-byte v6, p2, v4

    add-int/lit8 p3, p3, 0x3

    and-int/lit8 v3, v3, 0x3f

    or-int/2addr v3, v2

    int-to-byte v3, v3

    aput-byte v3, p2, v5

    goto :goto_b5

    :cond_75
    add-int/lit8 v6, p4, -0x4

    if-gt p3, v6, :cond_c2

    add-int/lit8 v4, v1, 0x1

    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v5

    if-eq v4, v5, :cond_ba

    invoke-interface {p1, v4}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v1

    invoke-static {v3, v1}, Ljava/lang/Character;->isSurrogatePair(CC)Z

    move-result v5

    if-eqz v5, :cond_b9

    invoke-static {v3, v1}, Ljava/lang/Character;->toCodePoint(CC)I

    move-result v1

    add-int/lit8 v3, p3, 0x1

    ushr-int/lit8 v5, v1, 0x12

    or-int/lit16 v5, v5, 0xf0

    int-to-byte v5, v5

    aput-byte v5, p2, p3

    add-int/lit8 v5, p3, 0x2

    ushr-int/lit8 v6, v1, 0xc

    and-int/lit8 v6, v6, 0x3f

    or-int/2addr v6, v2

    int-to-byte v6, v6

    aput-byte v6, p2, v3

    add-int/lit8 v3, p3, 0x3

    ushr-int/lit8 v6, v1, 0x6

    and-int/lit8 v6, v6, 0x3f

    or-int/2addr v6, v2

    int-to-byte v6, v6

    aput-byte v6, p2, v5

    add-int/lit8 p3, p3, 0x4

    and-int/lit8 v1, v1, 0x3f

    or-int/2addr v1, v2

    int-to-byte v1, v1

    aput-byte v1, p2, v3

    move v1, v4

    :goto_b5
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_1f

    :cond_b9
    move v1, v4

    :cond_ba
    new-instance p1, Lcom/google/protobuf/y0$d;

    add-int/lit8 v1, v1, -0x1

    invoke-direct {p1, v1, v0}, Lcom/google/protobuf/y0$d;-><init>(II)V

    throw p1

    :cond_c2
    if-gt v5, v3, :cond_de

    if-gt v3, v4, :cond_de

    add-int/lit8 p2, v1, 0x1

    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result p4

    if-eq p2, p4, :cond_d8

    invoke-interface {p1, p2}, Ljava/lang/CharSequence;->charAt(I)C

    move-result p1

    invoke-static {v3, p1}, Ljava/lang/Character;->isSurrogatePair(CC)Z

    move-result p1

    if-nez p1, :cond_de

    :cond_d8
    new-instance p1, Lcom/google/protobuf/y0$d;

    invoke-direct {p1, v1, v0}, Lcom/google/protobuf/y0$d;-><init>(II)V

    throw p1

    :cond_de
    new-instance p1, Ljava/lang/ArrayIndexOutOfBoundsException;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p4, "Failed writing "

    invoke-direct {p2, p4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string p4, " at index "

    invoke-virtual {p2, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/ArrayIndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_fa
    return p3
.end method

.method public final f(Ljava/lang/CharSequence;Ljava/nio/ByteBuffer;)V
    .registers 3

    invoke-static {p1, p2}, Lcom/google/protobuf/y0$b;->e(Ljava/lang/CharSequence;Ljava/nio/ByteBuffer;)V

    return-void
.end method

.method public final h(II[BI)I
    .registers 16

    const/4 v0, 0x0

    const/16 v1, -0x13

    const/16 v2, -0x10

    const/16 v3, -0x3e

    const/16 v4, -0x60

    const/16 v5, -0x20

    const/4 v6, -0x1

    const/16 v7, -0x41

    if-eqz p1, :cond_85

    if-lt p2, p4, :cond_13

    return p1

    :cond_13
    int-to-byte v8, p1

    if-ge v8, v5, :cond_23

    if-lt v8, v3, :cond_22

    add-int/lit8 p1, p2, 0x1

    aget-byte p2, p3, p2

    if-le p2, v7, :cond_1f

    goto :goto_22

    :cond_1f
    move p2, p1

    goto/16 :goto_85

    :cond_22
    :goto_22
    return v6

    :cond_23
    if-ge v8, v2, :cond_4a

    shr-int/lit8 p1, p1, 0x8

    not-int p1, p1

    int-to-byte p1, p1

    if-nez p1, :cond_39

    add-int/lit8 p1, p2, 0x1

    aget-byte p2, p3, p2

    if-lt p1, p4, :cond_36

    invoke-static {v8, p2}, Lcom/google/protobuf/y0;->f(II)I

    move-result p1

    return p1

    :cond_36
    move v10, p2

    move p2, p1

    move p1, v10

    :cond_39
    if-gt p1, v7, :cond_49

    if-ne v8, v5, :cond_3f

    if-lt p1, v4, :cond_49

    :cond_3f
    if-ne v8, v1, :cond_43

    if-ge p1, v4, :cond_49

    :cond_43
    add-int/lit8 p1, p2, 0x1

    aget-byte p2, p3, p2

    if-le p2, v7, :cond_1f

    :cond_49
    return v6

    :cond_4a
    shr-int/lit8 v9, p1, 0x8

    not-int v9, v9

    int-to-byte v9, v9

    if-nez v9, :cond_5e

    add-int/lit8 p1, p2, 0x1

    aget-byte v9, p3, p2

    if-lt p1, p4, :cond_5b

    invoke-static {v8, v9}, Lcom/google/protobuf/y0;->f(II)I

    move-result p1

    return p1

    :cond_5b
    move p2, p1

    const/4 p1, 0x0

    goto :goto_61

    :cond_5e
    shr-int/lit8 p1, p1, 0x10

    int-to-byte p1, p1

    :goto_61
    if-nez p1, :cond_71

    add-int/lit8 p1, p2, 0x1

    aget-byte p2, p3, p2

    if-lt p1, p4, :cond_6e

    invoke-static {v8, v9, p2}, Lcom/google/protobuf/y0;->g(III)I

    move-result p1

    return p1

    :cond_6e
    move v10, p2

    move p2, p1

    move p1, v10

    :cond_71
    if-gt v9, v7, :cond_84

    shl-int/lit8 v8, v8, 0x1c

    add-int/lit8 v9, v9, 0x70

    add-int/2addr v9, v8

    shr-int/lit8 v8, v9, 0x1e

    if-nez v8, :cond_84

    if-gt p1, v7, :cond_84

    add-int/lit8 p1, p2, 0x1

    aget-byte p2, p3, p2

    if-le p2, v7, :cond_1f

    :cond_84
    return v6

    :cond_85
    :goto_85
    if-ge p2, p4, :cond_8e

    aget-byte p1, p3, p2

    if-ltz p1, :cond_8e

    add-int/lit8 p2, p2, 0x1

    goto :goto_85

    :cond_8e
    if-lt p2, p4, :cond_91

    goto :goto_93

    :cond_91
    :goto_91
    if-lt p2, p4, :cond_94

    :goto_93
    return v0

    :cond_94
    add-int/lit8 p1, p2, 0x1

    aget-byte v8, p3, p2

    if-gez v8, :cond_ed

    if-ge v8, v5, :cond_a8

    if-lt p1, p4, :cond_9f

    return v8

    :cond_9f
    if-lt v8, v3, :cond_ec

    add-int/lit8 p2, p2, 0x2

    aget-byte p1, p3, p1

    if-le p1, v7, :cond_91

    goto :goto_ec

    :cond_a8
    if-ge v8, v2, :cond_c8

    add-int/lit8 v9, p4, -0x1

    if-lt p1, v9, :cond_b3

    invoke-static {p1, p3, p4}, Lcom/google/protobuf/y0;->a(I[BI)I

    move-result p1

    return p1

    :cond_b3
    add-int/lit8 v9, p2, 0x2

    aget-byte p1, p3, p1

    if-gt p1, v7, :cond_ec

    if-ne v8, v5, :cond_bd

    if-lt p1, v4, :cond_ec

    :cond_bd
    if-ne v8, v1, :cond_c1

    if-ge p1, v4, :cond_ec

    :cond_c1
    add-int/lit8 p2, p2, 0x3

    aget-byte p1, p3, v9

    if-le p1, v7, :cond_91

    goto :goto_ec

    :cond_c8
    add-int/lit8 v9, p4, -0x2

    if-lt p1, v9, :cond_d1

    invoke-static {p1, p3, p4}, Lcom/google/protobuf/y0;->a(I[BI)I

    move-result p1

    return p1

    :cond_d1
    add-int/lit8 v9, p2, 0x2

    aget-byte p1, p3, p1

    if-gt p1, v7, :cond_ec

    shl-int/lit8 v8, v8, 0x1c

    add-int/lit8 p1, p1, 0x70

    add-int/2addr p1, v8

    shr-int/lit8 p1, p1, 0x1e

    if-nez p1, :cond_ec

    add-int/lit8 p1, p2, 0x3

    aget-byte v8, p3, v9

    if-gt v8, v7, :cond_ec

    add-int/lit8 p2, p2, 0x4

    aget-byte p1, p3, p1

    if-le p1, v7, :cond_91

    :cond_ec
    :goto_ec
    return v6

    :cond_ed
    move p2, p1

    goto :goto_91
.end method

.method public final k(Ljava/nio/ByteBuffer;III)I
    .registers 5

    invoke-static {p1, p2, p3, p4}, Lcom/google/protobuf/y0$b;->j(Ljava/nio/ByteBuffer;III)I

    move-result p1

    return p1
.end method

###### Class com.google.protobuf.y0.d (com.google.protobuf.y0$d)
.class public final Lcom/google/protobuf/y0$d;
.super Ljava/lang/IllegalArgumentException;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "d"
.end annotation


# direct methods
.method public constructor <init>(II)V
    .registers 5

    const-string v0, "Unpaired surrogate at index "

    const-string v1, " of "

    invoke-static {p1, v0, p2, v1}, Landroidx/appcompat/widget/p;->a(ILjava/lang/String;ILjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    return-void
.end method

###### Class com.google.protobuf.y0.e (com.google.protobuf.y0$e)
.class public final Lcom/google/protobuf/y0$e;
.super Lcom/google/protobuf/y0$b;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "e"
.end annotation


# direct methods
.method public static l(IJI)I
    .registers 7

    if-eqz p3, :cond_2b

    const/4 v0, 0x1

    if-eq p3, v0, :cond_20

    const/4 v0, 0x2

    if-ne p3, v0, :cond_1a

    sget-object p3, Lcom/google/protobuf/x0;->c:Lcom/google/protobuf/x0$e;

    invoke-virtual {p3, p1, p2}, Lcom/google/protobuf/x0$e;->f(J)B

    move-result v0

    const-wide/16 v1, 0x1

    add-long/2addr p1, v1

    invoke-virtual {p3, p1, p2}, Lcom/google/protobuf/x0$e;->f(J)B

    move-result p1

    invoke-static {p0, v0, p1}, Lcom/google/protobuf/y0;->g(III)I

    move-result p0

    return p0

    :cond_1a
    new-instance p0, Ljava/lang/AssertionError;

    invoke-direct {p0}, Ljava/lang/AssertionError;-><init>()V

    throw p0

    :cond_20
    sget-object p3, Lcom/google/protobuf/x0;->c:Lcom/google/protobuf/x0$e;

    invoke-virtual {p3, p1, p2}, Lcom/google/protobuf/x0$e;->f(J)B

    move-result p1

    invoke-static {p0, p1}, Lcom/google/protobuf/y0;->f(II)I

    move-result p0

    return p0

    :cond_2b
    sget-object p1, Lcom/google/protobuf/y0;->a:Lcom/google/protobuf/y0$b;

    const/16 p1, -0xc

    if-le p0, p1, :cond_32

    const/4 p0, -0x1

    :cond_32
    return p0
.end method

.method public static m(J[BII)I
    .registers 7

    if-eqz p4, :cond_27

    const/4 v0, 0x1

    if-eq p4, v0, :cond_1e

    const/4 v0, 0x2

    if-ne p4, v0, :cond_18

    invoke-static {p0, p1, p2}, Lcom/google/protobuf/x0;->i(J[B)B

    move-result p4

    const-wide/16 v0, 0x1

    add-long/2addr p0, v0

    invoke-static {p0, p1, p2}, Lcom/google/protobuf/x0;->i(J[B)B

    move-result p0

    invoke-static {p3, p4, p0}, Lcom/google/protobuf/y0;->g(III)I

    move-result p0

    return p0

    :cond_18
    new-instance p0, Ljava/lang/AssertionError;

    invoke-direct {p0}, Ljava/lang/AssertionError;-><init>()V

    throw p0

    :cond_1e
    invoke-static {p0, p1, p2}, Lcom/google/protobuf/x0;->i(J[B)B

    move-result p0

    invoke-static {p3, p0}, Lcom/google/protobuf/y0;->f(II)I

    move-result p0

    return p0

    :cond_27
    sget-object p0, Lcom/google/protobuf/y0;->a:Lcom/google/protobuf/y0$b;

    const/16 p0, -0xc

    if-le p3, p0, :cond_2f

    const/4 p0, -0x1

    return p0

    :cond_2f
    return p3
.end method


# virtual methods
.method public final a(I[BI)Ljava/lang/String;
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    new-instance v0, Ljava/lang/String;

    sget-object v1, Lcom/google/protobuf/Internal;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v0, p2, p1, p3, v1}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    const-string v2, "\ufffd"

    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_10

    goto :goto_1f

    :cond_10
    invoke-virtual {v0, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v1

    add-int/2addr p3, p1

    invoke-static {p2, p1, p3}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object p1

    invoke-static {v1, p1}, Ljava/util/Arrays;->equals([B[B)Z

    move-result p1

    if-eqz p1, :cond_20

    :goto_1f
    return-object v0

    :cond_20
    invoke-static {}, Lcom/google/protobuf/InvalidProtocolBufferException;->invalidUtf8()Lcom/google/protobuf/InvalidProtocolBufferException;

    move-result-object p1

    throw p1
.end method

.method public final c(Ljava/nio/ByteBuffer;II)Ljava/lang/String;
    .registers 25
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    move/from16 v0, p2

    move/from16 v1, p3

    or-int v2, v0, v1

    invoke-virtual/range {p1 .. p1}, Ljava/nio/Buffer;->limit()I

    move-result v3

    sub-int/2addr v3, v0

    sub-int/2addr v3, v1

    or-int/2addr v2, v3

    const/4 v3, 0x0

    if-ltz v2, :cond_cb

    invoke-static/range {p1 .. p1}, Lcom/google/protobuf/x0;->b(Ljava/nio/ByteBuffer;)J

    move-result-wide v4

    int-to-long v6, v0

    add-long/2addr v4, v6

    int-to-long v6, v1

    add-long/2addr v6, v4

    new-array v12, v1, [C

    const/4 v0, 0x0

    :goto_1b
    const-wide/16 v1, 0x1

    cmp-long v8, v4, v6

    if-gez v8, :cond_31

    sget-object v8, Lcom/google/protobuf/x0;->c:Lcom/google/protobuf/x0$e;

    invoke-virtual {v8, v4, v5}, Lcom/google/protobuf/x0$e;->f(J)B

    move-result v8

    if-ltz v8, :cond_31

    add-long/2addr v4, v1

    add-int/lit8 v1, v0, 0x1

    int-to-char v2, v8

    aput-char v2, v12, v0

    move v0, v1

    goto :goto_1b

    :cond_31
    move v13, v0

    :goto_32
    cmp-long v0, v4, v6

    if-gez v0, :cond_c5

    add-long v8, v4, v1

    sget-object v0, Lcom/google/protobuf/x0;->c:Lcom/google/protobuf/x0$e;

    invoke-virtual {v0, v4, v5}, Lcom/google/protobuf/x0$e;->f(J)B

    move-result v10

    if-ltz v10, :cond_5c

    add-int/lit8 v0, v13, 0x1

    int-to-char v4, v10

    aput-char v4, v12, v13

    :goto_45
    cmp-long v4, v8, v6

    if-gez v4, :cond_59

    sget-object v4, Lcom/google/protobuf/x0;->c:Lcom/google/protobuf/x0$e;

    invoke-virtual {v4, v8, v9}, Lcom/google/protobuf/x0$e;->f(J)B

    move-result v4

    if-ltz v4, :cond_59

    add-long/2addr v8, v1

    add-int/lit8 v5, v0, 0x1

    int-to-char v4, v4

    aput-char v4, v12, v0

    move v0, v5

    goto :goto_45

    :cond_59
    move v13, v0

    move-wide v4, v8

    goto :goto_bc

    :cond_5c
    const/16 v11, -0x20

    const-wide/16 v14, 0x2

    if-ge v10, v11, :cond_77

    cmp-long v11, v8, v6

    if-gez v11, :cond_72

    add-long/2addr v4, v14

    invoke-virtual {v0, v8, v9}, Lcom/google/protobuf/x0$e;->f(J)B

    move-result v0

    add-int/lit8 v8, v13, 0x1

    invoke-static {v10, v0, v12, v13}, Lcom/google/protobuf/y0$a;->b(BB[CI)V

    move v13, v8

    goto :goto_bc

    :cond_72
    invoke-static {}, Lcom/google/protobuf/InvalidProtocolBufferException;->invalidUtf8()Lcom/google/protobuf/InvalidProtocolBufferException;

    move-result-object v0

    throw v0

    :cond_77
    const/16 v11, -0x10

    const-wide/16 v16, 0x3

    if-ge v10, v11, :cond_9a

    sub-long v18, v6, v1

    cmp-long v11, v8, v18

    if-gez v11, :cond_95

    add-long/2addr v14, v4

    invoke-virtual {v0, v8, v9}, Lcom/google/protobuf/x0$e;->f(J)B

    move-result v8

    add-long v4, v4, v16

    invoke-virtual {v0, v14, v15}, Lcom/google/protobuf/x0$e;->f(J)B

    move-result v0

    add-int/lit8 v9, v13, 0x1

    invoke-static {v10, v8, v0, v12, v13}, Lcom/google/protobuf/y0$a;->c(BBB[CI)V

    move v13, v9

    goto :goto_bc

    :cond_95
    invoke-static {}, Lcom/google/protobuf/InvalidProtocolBufferException;->invalidUtf8()Lcom/google/protobuf/InvalidProtocolBufferException;

    move-result-object v0

    throw v0

    :cond_9a
    sub-long v18, v6, v14

    cmp-long v11, v8, v18

    if-gez v11, :cond_c0

    add-long/2addr v14, v4

    invoke-virtual {v0, v8, v9}, Lcom/google/protobuf/x0$e;->f(J)B

    move-result v9

    add-long v1, v4, v16

    invoke-virtual {v0, v14, v15}, Lcom/google/protobuf/x0$e;->f(J)B

    move-result v8

    const-wide/16 v14, 0x4

    add-long/2addr v4, v14

    invoke-virtual {v0, v1, v2}, Lcom/google/protobuf/x0$e;->f(J)B

    move-result v11

    move/from16 v20, v10

    move v10, v8

    move/from16 v8, v20

    invoke-static/range {v8 .. v13}, Lcom/google/protobuf/y0$a;->a(BBBB[CI)V

    add-int/lit8 v13, v13, 0x2

    :goto_bc
    const-wide/16 v1, 0x1

    goto/16 :goto_32

    :cond_c0
    invoke-static {}, Lcom/google/protobuf/InvalidProtocolBufferException;->invalidUtf8()Lcom/google/protobuf/InvalidProtocolBufferException;

    move-result-object v0

    throw v0

    :cond_c5
    new-instance v0, Ljava/lang/String;

    invoke-direct {v0, v12, v3, v13}, Ljava/lang/String;-><init>([CII)V

    return-object v0

    :cond_cb
    new-instance v2, Ljava/lang/ArrayIndexOutOfBoundsException;

    invoke-virtual/range {p1 .. p1}, Ljava/nio/Buffer;->limit()I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v5, 0x3

    new-array v5, v5, [Ljava/lang/Object;

    aput-object v4, v5, v3

    const/4 v3, 0x1

    aput-object v0, v5, v3

    const/4 v0, 0x2

    aput-object v1, v5, v0

    const-string v0, "buffer limit=%d, index=%d, limit=%d"

    invoke-static {v0, v5}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v2, v0}, Ljava/lang/ArrayIndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw v2
.end method

.method public final d(Ljava/lang/CharSequence;[BII)I
    .registers 28

    move-object/from16 v0, p1

    move-object/from16 v1, p2

    move/from16 v2, p3

    move/from16 v3, p4

    int-to-long v4, v2

    int-to-long v6, v3

    add-long/2addr v6, v4

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v8

    const-string v9, " at index "

    const-string v10, "Failed writing "

    if-gt v8, v3, :cond_132

    array-length v11, v1

    sub-int/2addr v11, v3

    if-lt v11, v2, :cond_132

    const/4 v2, 0x0

    :goto_1a
    const-wide/16 v11, 0x1

    const/16 v3, 0x80

    if-ge v2, v8, :cond_2f

    invoke-interface {v0, v2}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v13

    if-ge v13, v3, :cond_2f

    add-long/2addr v11, v4

    int-to-byte v3, v13

    invoke-static {v1, v4, v5, v3}, Lcom/google/protobuf/x0;->n([BJB)V

    add-int/lit8 v2, v2, 0x1

    move-wide v4, v11

    goto :goto_1a

    :cond_2f
    if-ne v2, v8, :cond_33

    long-to-int v0, v4

    return v0

    :cond_33
    :goto_33
    if-ge v2, v8, :cond_130

    invoke-interface {v0, v2}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v13

    if-ge v13, v3, :cond_4c

    cmp-long v14, v4, v6

    if-gez v14, :cond_4c

    add-long v14, v4, v11

    int-to-byte v13, v13

    invoke-static {v1, v4, v5, v13}, Lcom/google/protobuf/x0;->n([BJB)V

    move-wide/from16 v19, v6

    move-wide/from16 p3, v11

    move-wide v4, v14

    goto/16 :goto_ef

    :cond_4c
    const/16 v14, 0x800

    const-wide/16 v15, 0x2

    if-ge v13, v14, :cond_70

    sub-long v17, v6, v15

    cmp-long v14, v4, v17

    if-gtz v14, :cond_70

    move-wide/from16 p3, v11

    add-long v11, v4, p3

    ushr-int/lit8 v14, v13, 0x6

    or-int/lit16 v14, v14, 0x3c0

    int-to-byte v14, v14

    invoke-static {v1, v4, v5, v14}, Lcom/google/protobuf/x0;->n([BJB)V

    add-long/2addr v4, v15

    and-int/lit8 v13, v13, 0x3f

    or-int/2addr v13, v3

    int-to-byte v13, v13

    invoke-static {v1, v11, v12, v13}, Lcom/google/protobuf/x0;->n([BJB)V

    move-wide/from16 v19, v6

    goto/16 :goto_ef

    :cond_70
    move-wide/from16 p3, v11

    const v11, 0xdfff

    const v12, 0xd800

    const-wide/16 v17, 0x3

    if-lt v13, v12, :cond_82

    if-ge v11, v13, :cond_7f

    goto :goto_82

    :cond_7f
    move-wide/from16 v19, v6

    goto :goto_a9

    :cond_82
    :goto_82
    sub-long v19, v6, v17

    cmp-long v14, v4, v19

    if-gtz v14, :cond_7f

    add-long v11, v4, p3

    ushr-int/lit8 v14, v13, 0xc

    or-int/lit16 v14, v14, 0x1e0

    int-to-byte v14, v14

    invoke-static {v1, v4, v5, v14}, Lcom/google/protobuf/x0;->n([BJB)V

    move-wide/from16 v19, v6

    add-long v6, v4, v15

    ushr-int/lit8 v14, v13, 0x6

    and-int/lit8 v14, v14, 0x3f

    or-int/2addr v14, v3

    int-to-byte v14, v14

    invoke-static {v1, v11, v12, v14}, Lcom/google/protobuf/x0;->n([BJB)V

    add-long v4, v4, v17

    and-int/lit8 v11, v13, 0x3f

    or-int/2addr v11, v3

    int-to-byte v11, v11

    invoke-static {v1, v6, v7, v11}, Lcom/google/protobuf/x0;->n([BJB)V

    goto :goto_ef

    :goto_a9
    const-wide/16 v6, 0x4

    sub-long v21, v19, v6

    cmp-long v14, v4, v21

    if-gtz v14, :cond_100

    add-int/lit8 v11, v2, 0x1

    if-eq v11, v8, :cond_f8

    invoke-interface {v0, v11}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v2

    invoke-static {v13, v2}, Ljava/lang/Character;->isSurrogatePair(CC)Z

    move-result v12

    if-eqz v12, :cond_f7

    invoke-static {v13, v2}, Ljava/lang/Character;->toCodePoint(CC)I

    move-result v2

    add-long v12, v4, p3

    ushr-int/lit8 v14, v2, 0x12

    or-int/lit16 v14, v14, 0xf0

    int-to-byte v14, v14

    invoke-static {v1, v4, v5, v14}, Lcom/google/protobuf/x0;->n([BJB)V

    move-wide/from16 v21, v6

    add-long v6, v4, v15

    ushr-int/lit8 v14, v2, 0xc

    and-int/lit8 v14, v14, 0x3f

    or-int/2addr v14, v3

    int-to-byte v14, v14

    invoke-static {v1, v12, v13, v14}, Lcom/google/protobuf/x0;->n([BJB)V

    add-long v12, v4, v17

    ushr-int/lit8 v14, v2, 0x6

    and-int/lit8 v14, v14, 0x3f

    or-int/2addr v14, v3

    int-to-byte v14, v14

    invoke-static {v1, v6, v7, v14}, Lcom/google/protobuf/x0;->n([BJB)V

    add-long v4, v4, v21

    and-int/lit8 v2, v2, 0x3f

    or-int/2addr v2, v3

    int-to-byte v2, v2

    invoke-static {v1, v12, v13, v2}, Lcom/google/protobuf/x0;->n([BJB)V

    move v2, v11

    :goto_ef
    add-int/lit8 v2, v2, 0x1

    move-wide/from16 v11, p3

    move-wide/from16 v6, v19

    goto/16 :goto_33

    :cond_f7
    move v2, v11

    :cond_f8
    new-instance v0, Lcom/google/protobuf/y0$d;

    add-int/lit8 v2, v2, -0x1

    invoke-direct {v0, v2, v8}, Lcom/google/protobuf/y0$d;-><init>(II)V

    throw v0

    :cond_100
    if-gt v12, v13, :cond_118

    if-gt v13, v11, :cond_118

    add-int/lit8 v1, v2, 0x1

    if-eq v1, v8, :cond_112

    invoke-interface {v0, v1}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v0

    invoke-static {v13, v0}, Ljava/lang/Character;->isSurrogatePair(CC)Z

    move-result v0

    if-nez v0, :cond_118

    :cond_112
    new-instance v0, Lcom/google/protobuf/y0$d;

    invoke-direct {v0, v2, v8}, Lcom/google/protobuf/y0$d;-><init>(II)V

    throw v0

    :cond_118
    new-instance v0, Ljava/lang/ArrayIndexOutOfBoundsException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v13}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/ArrayIndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_130
    long-to-int v0, v4

    return v0

    :cond_132
    new-instance v1, Ljava/lang/ArrayIndexOutOfBoundsException;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    add-int/lit8 v8, v8, -0x1

    invoke-interface {v0, v8}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int v0, v2, v3

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/ArrayIndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public final f(Ljava/lang/CharSequence;Ljava/nio/ByteBuffer;)V
    .registers 32

    move-object/from16 v0, p1

    move-object/from16 v1, p2

    invoke-static {v1}, Lcom/google/protobuf/x0;->b(Ljava/nio/ByteBuffer;)J

    move-result-wide v2

    invoke-virtual {v1}, Ljava/nio/Buffer;->position()I

    move-result v4

    int-to-long v4, v4

    add-long/2addr v4, v2

    invoke-virtual {v1}, Ljava/nio/Buffer;->limit()I

    move-result v6

    int-to-long v6, v6

    add-long/2addr v6, v2

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v8

    int-to-long v9, v8

    sub-long v11, v6, v4

    const-string v13, " at index "

    const-string v14, "Failed writing "

    cmp-long v15, v9, v11

    if-gtz v15, :cond_15e

    const/4 v9, 0x0

    :goto_24
    const-wide/16 v10, 0x1

    const/16 v12, 0x80

    if-ge v9, v8, :cond_39

    invoke-interface {v0, v9}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v15

    if-ge v15, v12, :cond_39

    add-long/2addr v10, v4

    int-to-byte v12, v15

    invoke-static {v12, v4, v5}, Lcom/google/protobuf/x0;->m(BJ)V

    add-int/lit8 v9, v9, 0x1

    move-wide v4, v10

    goto :goto_24

    :cond_39
    if-ne v9, v8, :cond_41

    sub-long/2addr v4, v2

    long-to-int v0, v4

    invoke-virtual {v1, v0}, Ljava/nio/Buffer;->position(I)Ljava/nio/Buffer;

    return-void

    :cond_41
    :goto_41
    if-ge v9, v8, :cond_155

    invoke-interface {v0, v9}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v15

    if-ge v15, v12, :cond_5f

    cmp-long v16, v4, v6

    if-gez v16, :cond_5f

    add-long v16, v4, v10

    int-to-byte v15, v15

    invoke-static {v15, v4, v5}, Lcom/google/protobuf/x0;->m(BJ)V

    move-wide/from16 v23, v2

    move-wide/from16 v25, v6

    move-wide/from16 v4, v16

    const/16 v15, 0x80

    move-wide/from16 v16, v10

    goto/16 :goto_110

    :cond_5f
    move-wide/from16 v16, v10

    const/16 v10, 0x800

    const-wide/16 v18, 0x2

    if-ge v15, v10, :cond_8a

    sub-long v10, v6, v18

    cmp-long v20, v4, v10

    if-gtz v20, :cond_8a

    add-long v10, v4, v16

    ushr-int/lit8 v12, v15, 0x6

    or-int/lit16 v12, v12, 0x3c0

    int-to-byte v12, v12

    invoke-static {v12, v4, v5}, Lcom/google/protobuf/x0;->m(BJ)V

    add-long v4, v4, v18

    and-int/lit8 v12, v15, 0x3f

    const/16 v15, 0x80

    or-int/2addr v12, v15

    int-to-byte v12, v12

    invoke-static {v12, v10, v11}, Lcom/google/protobuf/x0;->m(BJ)V

    move-wide/from16 v23, v2

    move-wide/from16 v25, v6

    :goto_86
    const/16 v15, 0x80

    goto/16 :goto_110

    :cond_8a
    const v10, 0xdfff

    const v11, 0xd800

    const-wide/16 v21, 0x3

    if-lt v15, v11, :cond_9c

    if-ge v10, v15, :cond_97

    goto :goto_9c

    :cond_97
    move-wide/from16 v23, v2

    move-wide/from16 v25, v6

    goto :goto_c8

    :cond_9c
    :goto_9c
    sub-long v23, v6, v21

    cmp-long v12, v4, v23

    if-gtz v12, :cond_97

    add-long v10, v4, v16

    ushr-int/lit8 v12, v15, 0xc

    or-int/lit16 v12, v12, 0x1e0

    int-to-byte v12, v12

    invoke-static {v12, v4, v5}, Lcom/google/protobuf/x0;->m(BJ)V

    move-wide/from16 v23, v2

    add-long v2, v4, v18

    ushr-int/lit8 v12, v15, 0x6

    and-int/lit8 v12, v12, 0x3f

    move-wide/from16 v25, v6

    const/16 v6, 0x80

    or-int/lit16 v7, v12, 0x80

    int-to-byte v7, v7

    invoke-static {v7, v10, v11}, Lcom/google/protobuf/x0;->m(BJ)V

    add-long v4, v4, v21

    and-int/lit8 v7, v15, 0x3f

    or-int/2addr v7, v6

    int-to-byte v6, v7

    invoke-static {v6, v2, v3}, Lcom/google/protobuf/x0;->m(BJ)V

    goto :goto_86

    :goto_c8
    const-wide/16 v2, 0x4

    sub-long v6, v25, v2

    cmp-long v12, v4, v6

    if-gtz v12, :cond_125

    add-int/lit8 v6, v9, 0x1

    if-eq v6, v8, :cond_11d

    invoke-interface {v0, v6}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v7

    invoke-static {v15, v7}, Ljava/lang/Character;->isSurrogatePair(CC)Z

    move-result v9

    if-eqz v9, :cond_11c

    invoke-static {v15, v7}, Ljava/lang/Character;->toCodePoint(CC)I

    move-result v7

    add-long v10, v4, v16

    ushr-int/lit8 v9, v7, 0x12

    or-int/lit16 v9, v9, 0xf0

    int-to-byte v9, v9

    invoke-static {v9, v4, v5}, Lcom/google/protobuf/x0;->m(BJ)V

    move-wide/from16 v27, v2

    add-long v2, v4, v18

    ushr-int/lit8 v9, v7, 0xc

    and-int/lit8 v9, v9, 0x3f

    const/16 v15, 0x80

    or-int/2addr v9, v15

    int-to-byte v9, v9

    invoke-static {v9, v10, v11}, Lcom/google/protobuf/x0;->m(BJ)V

    add-long v9, v4, v21

    ushr-int/lit8 v11, v7, 0x6

    and-int/lit8 v11, v11, 0x3f

    or-int/2addr v11, v15

    int-to-byte v11, v11

    invoke-static {v11, v2, v3}, Lcom/google/protobuf/x0;->m(BJ)V

    add-long v4, v4, v27

    and-int/lit8 v2, v7, 0x3f

    or-int/2addr v2, v15

    int-to-byte v2, v2

    invoke-static {v2, v9, v10}, Lcom/google/protobuf/x0;->m(BJ)V

    move v9, v6

    :goto_110
    add-int/lit8 v9, v9, 0x1

    move-wide/from16 v10, v16

    move-wide/from16 v2, v23

    move-wide/from16 v6, v25

    const/16 v12, 0x80

    goto/16 :goto_41

    :cond_11c
    move v9, v6

    :cond_11d
    new-instance v0, Lcom/google/protobuf/y0$d;

    add-int/lit8 v9, v9, -0x1

    invoke-direct {v0, v9, v8}, Lcom/google/protobuf/y0$d;-><init>(II)V

    throw v0

    :cond_125
    if-gt v11, v15, :cond_13d

    if-gt v15, v10, :cond_13d

    add-int/lit8 v1, v9, 0x1

    if-eq v1, v8, :cond_137

    invoke-interface {v0, v1}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v0

    invoke-static {v15, v0}, Ljava/lang/Character;->isSurrogatePair(CC)Z

    move-result v0

    if-nez v0, :cond_13d

    :cond_137
    new-instance v0, Lcom/google/protobuf/y0$d;

    invoke-direct {v0, v9, v8}, Lcom/google/protobuf/y0$d;-><init>(II)V

    throw v0

    :cond_13d
    new-instance v0, Ljava/lang/ArrayIndexOutOfBoundsException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v15}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/ArrayIndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_155
    move-wide/from16 v23, v2

    sub-long v4, v4, v23

    long-to-int v0, v4

    invoke-virtual {v1, v0}, Ljava/nio/Buffer;->position(I)Ljava/nio/Buffer;

    return-void

    :cond_15e
    new-instance v2, Ljava/lang/ArrayIndexOutOfBoundsException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    add-int/lit8 v8, v8, -0x1

    invoke-interface {v0, v8}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/nio/Buffer;->limit()I

    move-result v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v2, v0}, Ljava/lang/ArrayIndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw v2
.end method

.method public final h(II[BI)I
    .registers 27

    move/from16 v0, p1

    move/from16 v1, p2

    move-object/from16 v2, p3

    move/from16 v3, p4

    or-int v4, v1, v3

    array-length v5, v2

    sub-int/2addr v5, v3

    or-int/2addr v4, v5

    const/4 v6, 0x2

    if-ltz v4, :cond_191

    int-to-long v8, v1

    int-to-long v3, v3

    const/16 v1, 0x10

    const/16 v10, -0x13

    const/16 v11, -0x10

    const/16 v12, -0x3e

    const/16 v13, -0x60

    const/16 v14, -0x20

    const/16 v16, 0x0

    const/16 v7, -0x41

    const-wide/16 v17, 0x1

    if-eqz v0, :cond_b4

    cmp-long v19, v8, v3

    if-ltz v19, :cond_2b

    return v0

    :cond_2b
    const/16 p2, -0x1

    int-to-byte v15, v0

    if-ge v15, v14, :cond_40

    if-lt v15, v12, :cond_3f

    add-long v19, v8, v17

    invoke-static {v8, v9, v2}, Lcom/google/protobuf/x0;->i(J[B)B

    move-result v0

    if-le v0, v7, :cond_3b

    goto :goto_3f

    :cond_3b
    move-wide/from16 v8, v19

    goto/16 :goto_b6

    :cond_3f
    :goto_3f
    return p2

    :cond_40
    if-ge v15, v11, :cond_6c

    shr-int/lit8 v0, v0, 0x8

    not-int v0, v0

    int-to-byte v0, v0

    if-nez v0, :cond_59

    add-long v19, v8, v17

    invoke-static {v8, v9, v2}, Lcom/google/protobuf/x0;->i(J[B)B

    move-result v0

    cmp-long v8, v19, v3

    if-ltz v8, :cond_57

    invoke-static {v15, v0}, Lcom/google/protobuf/y0;->f(II)I

    move-result v0

    return v0

    :cond_57
    move-wide/from16 v8, v19

    :cond_59
    if-gt v0, v7, :cond_6b

    if-ne v15, v14, :cond_5f

    if-lt v0, v13, :cond_6b

    :cond_5f
    if-ne v15, v10, :cond_63

    if-ge v0, v13, :cond_6b

    :cond_63
    add-long v19, v8, v17

    invoke-static {v8, v9, v2}, Lcom/google/protobuf/x0;->i(J[B)B

    move-result v0

    if-le v0, v7, :cond_3b

    :cond_6b
    return p2

    :cond_6c
    shr-int/lit8 v5, v0, 0x8

    not-int v5, v5

    int-to-byte v5, v5

    if-nez v5, :cond_85

    add-long v20, v8, v17

    invoke-static {v8, v9, v2}, Lcom/google/protobuf/x0;->i(J[B)B

    move-result v5

    cmp-long v0, v20, v3

    if-ltz v0, :cond_81

    invoke-static {v15, v5}, Lcom/google/protobuf/y0;->f(II)I

    move-result v0

    return v0

    :cond_81
    move-wide/from16 v8, v20

    const/4 v0, 0x0

    goto :goto_87

    :cond_85
    shr-int/2addr v0, v1

    int-to-byte v0, v0

    :goto_87
    if-nez v0, :cond_9a

    add-long v20, v8, v17

    invoke-static {v8, v9, v2}, Lcom/google/protobuf/x0;->i(J[B)B

    move-result v0

    cmp-long v8, v20, v3

    if-ltz v8, :cond_98

    invoke-static {v15, v5, v0}, Lcom/google/protobuf/y0;->g(III)I

    move-result v0

    return v0

    :cond_98
    move-wide/from16 v8, v20

    :cond_9a
    if-gt v5, v7, :cond_b3

    shl-int/lit8 v15, v15, 0x1c

    add-int/lit8 v5, v5, 0x70

    add-int/2addr v5, v15

    shr-int/lit8 v5, v5, 0x1e

    if-nez v5, :cond_b3

    if-gt v0, v7, :cond_b3

    add-long v20, v8, v17

    invoke-static {v8, v9, v2}, Lcom/google/protobuf/x0;->i(J[B)B

    move-result v0

    if-le v0, v7, :cond_b0

    goto :goto_b3

    :cond_b0
    move-wide/from16 v8, v20

    goto :goto_b6

    :cond_b3
    :goto_b3
    return p2

    :cond_b4
    const/16 p2, -0x1

    :goto_b6
    sub-long/2addr v3, v8

    long-to-int v0, v3

    if-ge v0, v1, :cond_bc

    const/4 v3, 0x0

    goto :goto_108

    :cond_bc
    long-to-int v1, v8

    and-int/lit8 v1, v1, 0x7

    rsub-int/lit8 v1, v1, 0x8

    move-wide v4, v8

    const/4 v3, 0x0

    :goto_c3
    if-ge v3, v1, :cond_d3

    add-long v20, v4, v17

    invoke-static {v4, v5, v2}, Lcom/google/protobuf/x0;->i(J[B)B

    move-result v4

    if-gez v4, :cond_ce

    goto :goto_108

    :cond_ce
    add-int/lit8 v3, v3, 0x1

    move-wide/from16 v4, v20

    goto :goto_c3

    :cond_d3
    :goto_d3
    add-int/lit8 v1, v3, 0x8

    if-gt v1, v0, :cond_f8

    sget-wide v20, Lcom/google/protobuf/x0;->f:J

    add-long v10, v20, v4

    sget-object v15, Lcom/google/protobuf/x0;->c:Lcom/google/protobuf/x0$e;

    invoke-virtual {v15, v2, v10, v11}, Lcom/google/protobuf/x0$e;->l(Ljava/lang/Object;J)J

    move-result-wide v10

    const-wide v20, -0x7f7f7f7f7f7f7f80L    # -2.937446524422997E-306

    and-long v10, v10, v20

    const-wide/16 v20, 0x0

    cmp-long v15, v10, v20

    if-eqz v15, :cond_ef

    goto :goto_f8

    :cond_ef
    const-wide/16 v10, 0x8

    add-long/2addr v4, v10

    move v3, v1

    const/16 v10, -0x13

    const/16 v11, -0x10

    goto :goto_d3

    :cond_f8
    :goto_f8
    if-ge v3, v0, :cond_107

    add-long v10, v4, v17

    invoke-static {v4, v5, v2}, Lcom/google/protobuf/x0;->i(J[B)B

    move-result v1

    if-gez v1, :cond_103

    goto :goto_108

    :cond_103
    add-int/lit8 v3, v3, 0x1

    move-wide v4, v10

    goto :goto_f8

    :cond_107
    move v3, v0

    :goto_108
    sub-int/2addr v0, v3

    int-to-long v3, v3

    add-long/2addr v8, v3

    :cond_10b
    :goto_10b
    const/4 v1, 0x0

    :goto_10c
    if-lez v0, :cond_11b

    add-long v3, v8, v17

    invoke-static {v8, v9, v2}, Lcom/google/protobuf/x0;->i(J[B)B

    move-result v1

    if-ltz v1, :cond_11a

    add-int/lit8 v0, v0, -0x1

    move-wide v8, v3

    goto :goto_10c

    :cond_11a
    move-wide v8, v3

    :cond_11b
    if-nez v0, :cond_11e

    return v16

    :cond_11e
    add-int/lit8 v3, v0, -0x1

    if-ge v1, v14, :cond_136

    if-nez v3, :cond_125

    return v1

    :cond_125
    add-int/lit8 v0, v0, -0x2

    if-lt v1, v12, :cond_190

    add-long v3, v8, v17

    invoke-static {v8, v9, v2}, Lcom/google/protobuf/x0;->i(J[B)B

    move-result v1

    if-le v1, v7, :cond_132

    goto :goto_190

    :cond_132
    move-wide v8, v3

    const/16 v15, -0x10

    goto :goto_10b

    :cond_136
    const/16 v15, -0x10

    if-ge v1, v15, :cond_160

    if-ge v3, v6, :cond_141

    invoke-static {v8, v9, v2, v1, v3}, Lcom/google/protobuf/y0$e;->m(J[BII)I

    move-result v0

    return v0

    :cond_141
    add-int/lit8 v0, v0, -0x3

    add-long v10, v8, v17

    invoke-static {v8, v9, v2}, Lcom/google/protobuf/x0;->i(J[B)B

    move-result v3

    if-gt v3, v7, :cond_190

    if-ne v1, v14, :cond_14f

    if-lt v3, v13, :cond_190

    :cond_14f
    const/16 v4, -0x13

    const-wide/16 v20, 0x2

    if-ne v1, v4, :cond_157

    if-ge v3, v13, :cond_190

    :cond_157
    add-long v8, v8, v20

    invoke-static {v10, v11, v2}, Lcom/google/protobuf/x0;->i(J[B)B

    move-result v1

    if-le v1, v7, :cond_10b

    goto :goto_190

    :cond_160
    const/16 v4, -0x13

    const/4 v5, 0x3

    const-wide/16 v20, 0x2

    if-ge v3, v5, :cond_16c

    invoke-static {v8, v9, v2, v1, v3}, Lcom/google/protobuf/y0$e;->m(J[BII)I

    move-result v0

    return v0

    :cond_16c
    add-int/lit8 v0, v0, -0x4

    add-long v10, v8, v17

    invoke-static {v8, v9, v2}, Lcom/google/protobuf/x0;->i(J[B)B

    move-result v3

    if-gt v3, v7, :cond_190

    shl-int/lit8 v1, v1, 0x1c

    add-int/lit8 v3, v3, 0x70

    add-int/2addr v3, v1

    shr-int/lit8 v1, v3, 0x1e

    if-nez v1, :cond_190

    add-long v4, v8, v20

    invoke-static {v10, v11, v2}, Lcom/google/protobuf/x0;->i(J[B)B

    move-result v1

    if-gt v1, v7, :cond_190

    const-wide/16 v10, 0x3

    add-long/2addr v8, v10

    invoke-static {v4, v5, v2}, Lcom/google/protobuf/x0;->i(J[B)B

    move-result v1

    if-le v1, v7, :cond_10b

    :cond_190
    :goto_190
    return p2

    :cond_191
    const/16 v16, 0x0

    new-instance v0, Ljava/lang/ArrayIndexOutOfBoundsException;

    array-length v2, v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v5, 0x3

    new-array v4, v5, [Ljava/lang/Object;

    aput-object v2, v4, v16

    const/4 v2, 0x1

    aput-object v1, v4, v2

    aput-object v3, v4, v6

    const-string v1, "Array length=%d, index=%d, limit=%d"

    invoke-static {v1, v4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/ArrayIndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final k(Ljava/nio/ByteBuffer;III)I
    .registers 29

    move/from16 v0, p2

    move/from16 v1, p3

    or-int v2, v1, p4

    invoke-virtual/range {p1 .. p1}, Ljava/nio/Buffer;->limit()I

    move-result v3

    sub-int v3, v3, p4

    or-int/2addr v2, v3

    if-ltz v2, :cond_19e

    invoke-static/range {p1 .. p1}, Lcom/google/protobuf/x0;->b(Ljava/nio/ByteBuffer;)J

    move-result-wide v6

    int-to-long v8, v1

    add-long/2addr v6, v8

    sub-int v1, p4, v1

    int-to-long v1, v1

    add-long/2addr v1, v6

    const/16 v8, 0x10

    const/16 v9, -0x13

    const/16 v10, -0x10

    const/16 v11, -0x3e

    const/16 v12, -0x60

    const/16 v13, 0x8

    const/16 v14, -0x20

    const/16 v15, -0x41

    const-wide/16 v16, 0x1

    if-eqz v0, :cond_c7

    cmp-long v18, v6, v1

    if-ltz v18, :cond_32

    return v0

    :cond_32
    const/16 v18, 0x0

    int-to-byte v5, v0

    if-ge v5, v14, :cond_49

    if-lt v5, v11, :cond_19c

    add-long v19, v6, v16

    sget-object v0, Lcom/google/protobuf/x0;->c:Lcom/google/protobuf/x0$e;

    invoke-virtual {v0, v6, v7}, Lcom/google/protobuf/x0$e;->f(J)B

    move-result v0

    if-le v0, v15, :cond_45

    goto/16 :goto_19c

    :cond_45
    move-wide/from16 v6, v19

    goto/16 :goto_c9

    :cond_49
    if-ge v5, v10, :cond_79

    shr-int/2addr v0, v13

    not-int v0, v0

    int-to-byte v0, v0

    if-nez v0, :cond_63

    add-long v19, v6, v16

    sget-object v0, Lcom/google/protobuf/x0;->c:Lcom/google/protobuf/x0$e;

    invoke-virtual {v0, v6, v7}, Lcom/google/protobuf/x0$e;->f(J)B

    move-result v0

    cmp-long v6, v19, v1

    if-ltz v6, :cond_61

    invoke-static {v5, v0}, Lcom/google/protobuf/y0;->f(II)I

    move-result v0

    return v0

    :cond_61
    move-wide/from16 v6, v19

    :cond_63
    if-gt v0, v15, :cond_19c

    if-ne v5, v14, :cond_69

    if-lt v0, v12, :cond_19c

    :cond_69
    if-ne v5, v9, :cond_6d

    if-ge v0, v12, :cond_19c

    :cond_6d
    add-long v19, v6, v16

    sget-object v0, Lcom/google/protobuf/x0;->c:Lcom/google/protobuf/x0$e;

    invoke-virtual {v0, v6, v7}, Lcom/google/protobuf/x0$e;->f(J)B

    move-result v0

    if-le v0, v15, :cond_45

    goto/16 :goto_19c

    :cond_79
    shr-int/lit8 v3, v0, 0x8

    not-int v3, v3

    int-to-byte v3, v3

    if-nez v3, :cond_94

    add-long v20, v6, v16

    sget-object v0, Lcom/google/protobuf/x0;->c:Lcom/google/protobuf/x0$e;

    invoke-virtual {v0, v6, v7}, Lcom/google/protobuf/x0$e;->f(J)B

    move-result v3

    cmp-long v0, v20, v1

    if-ltz v0, :cond_90

    invoke-static {v5, v3}, Lcom/google/protobuf/y0;->f(II)I

    move-result v0

    return v0

    :cond_90
    move-wide/from16 v6, v20

    const/4 v0, 0x0

    goto :goto_96

    :cond_94
    shr-int/2addr v0, v8

    int-to-byte v0, v0

    :goto_96
    if-nez v0, :cond_ab

    add-long v20, v6, v16

    sget-object v0, Lcom/google/protobuf/x0;->c:Lcom/google/protobuf/x0$e;

    invoke-virtual {v0, v6, v7}, Lcom/google/protobuf/x0$e;->f(J)B

    move-result v0

    cmp-long v6, v20, v1

    if-ltz v6, :cond_a9

    invoke-static {v5, v3, v0}, Lcom/google/protobuf/y0;->g(III)I

    move-result v0

    return v0

    :cond_a9
    move-wide/from16 v6, v20

    :cond_ab
    if-gt v3, v15, :cond_19c

    shl-int/lit8 v5, v5, 0x1c

    add-int/lit8 v3, v3, 0x70

    add-int/2addr v3, v5

    shr-int/lit8 v3, v3, 0x1e

    if-nez v3, :cond_19c

    if-gt v0, v15, :cond_19c

    add-long v20, v6, v16

    sget-object v0, Lcom/google/protobuf/x0;->c:Lcom/google/protobuf/x0$e;

    invoke-virtual {v0, v6, v7}, Lcom/google/protobuf/x0$e;->f(J)B

    move-result v0

    if-le v0, v15, :cond_c4

    goto/16 :goto_19c

    :cond_c4
    move-wide/from16 v6, v20

    goto :goto_c9

    :cond_c7
    const/16 v18, 0x0

    :goto_c9
    sub-long/2addr v1, v6

    long-to-int v0, v1

    if-ge v0, v8, :cond_cf

    const/4 v2, 0x0

    goto :goto_10a

    :cond_cf
    neg-long v1, v6

    const-wide/16 v20, 0x7

    and-long v1, v1, v20

    long-to-int v2, v1

    move v1, v2

    move-wide v4, v6

    :goto_d7
    if-lez v1, :cond_ea

    add-long v20, v4, v16

    sget-object v8, Lcom/google/protobuf/x0;->c:Lcom/google/protobuf/x0$e;

    invoke-virtual {v8, v4, v5}, Lcom/google/protobuf/x0$e;->f(J)B

    move-result v4

    if-gez v4, :cond_e5

    sub-int/2addr v2, v1

    goto :goto_10a

    :cond_e5
    add-int/lit8 v1, v1, -0x1

    move-wide/from16 v4, v20

    goto :goto_d7

    :cond_ea
    sub-int v1, v0, v2

    :goto_ec
    if-lt v1, v13, :cond_108

    sget-object v2, Lcom/google/protobuf/x0;->c:Lcom/google/protobuf/x0$e;

    invoke-virtual {v2, v4, v5}, Lcom/google/protobuf/x0$e;->k(J)J

    move-result-wide v20

    const-wide v22, -0x7f7f7f7f7f7f7f80L    # -2.937446524422997E-306

    and-long v20, v20, v22

    const-wide/16 v22, 0x0

    cmp-long v2, v20, v22

    if-nez v2, :cond_108

    const-wide/16 v20, 0x8

    add-long v4, v4, v20

    add-int/lit8 v1, v1, -0x8

    goto :goto_ec

    :cond_108
    sub-int v2, v0, v1

    :goto_10a
    int-to-long v4, v2

    add-long/2addr v6, v4

    sub-int/2addr v0, v2

    :goto_10d
    const/4 v1, 0x0

    :goto_10e
    if-lez v0, :cond_121

    add-long v1, v6, v16

    sget-object v4, Lcom/google/protobuf/x0;->c:Lcom/google/protobuf/x0$e;

    invoke-virtual {v4, v6, v7}, Lcom/google/protobuf/x0$e;->f(J)B

    move-result v4

    if-ltz v4, :cond_11f

    add-int/lit8 v0, v0, -0x1

    move-wide v6, v1

    move v1, v4

    goto :goto_10e

    :cond_11f
    move-wide v6, v1

    move v1, v4

    :cond_121
    if-nez v0, :cond_124

    return v18

    :cond_124
    add-int/lit8 v2, v0, -0x1

    if-ge v1, v14, :cond_13c

    if-nez v2, :cond_12b

    return v1

    :cond_12b
    add-int/lit8 v0, v0, -0x2

    if-lt v1, v11, :cond_19c

    add-long v1, v6, v16

    sget-object v4, Lcom/google/protobuf/x0;->c:Lcom/google/protobuf/x0$e;

    invoke-virtual {v4, v6, v7}, Lcom/google/protobuf/x0$e;->f(J)B

    move-result v4

    if-le v4, v15, :cond_13a

    goto :goto_19c

    :cond_13a
    move-wide v6, v1

    goto :goto_196

    :cond_13c
    if-ge v1, v10, :cond_165

    const/4 v3, 0x2

    if-ge v2, v3, :cond_146

    invoke-static {v1, v6, v7, v2}, Lcom/google/protobuf/y0$e;->l(IJI)I

    move-result v0

    return v0

    :cond_146
    add-int/lit8 v0, v0, -0x3

    const-wide/16 p3, 0x2

    add-long v3, v6, v16

    sget-object v2, Lcom/google/protobuf/x0;->c:Lcom/google/protobuf/x0$e;

    invoke-virtual {v2, v6, v7}, Lcom/google/protobuf/x0$e;->f(J)B

    move-result v5

    if-gt v5, v15, :cond_19c

    if-ne v1, v14, :cond_158

    if-lt v5, v12, :cond_19c

    :cond_158
    if-ne v1, v9, :cond_15c

    if-ge v5, v12, :cond_19c

    :cond_15c
    add-long v6, v6, p3

    invoke-virtual {v2, v3, v4}, Lcom/google/protobuf/x0$e;->f(J)B

    move-result v1

    if-le v1, v15, :cond_196

    goto :goto_19c

    :cond_165
    const-wide/16 p3, 0x2

    const/4 v3, 0x3

    if-ge v2, v3, :cond_16f

    invoke-static {v1, v6, v7, v2}, Lcom/google/protobuf/y0$e;->l(IJI)I

    move-result v0

    return v0

    :cond_16f
    add-int/lit8 v0, v0, -0x4

    add-long v2, v6, v16

    sget-object v4, Lcom/google/protobuf/x0;->c:Lcom/google/protobuf/x0$e;

    invoke-virtual {v4, v6, v7}, Lcom/google/protobuf/x0$e;->f(J)B

    move-result v5

    if-gt v5, v15, :cond_19c

    shl-int/lit8 v1, v1, 0x1c

    add-int/lit8 v5, v5, 0x70

    add-int/2addr v5, v1

    shr-int/lit8 v1, v5, 0x1e

    if-nez v1, :cond_19c

    add-long v9, v6, p3

    invoke-virtual {v4, v2, v3}, Lcom/google/protobuf/x0$e;->f(J)B

    move-result v2

    if-gt v2, v15, :cond_19c

    const-wide/16 v2, 0x3

    add-long/2addr v6, v2

    invoke-virtual {v4, v9, v10}, Lcom/google/protobuf/x0$e;->f(J)B

    move-result v2

    if-le v2, v15, :cond_196

    goto :goto_19c

    :cond_196
    :goto_196
    const/16 v9, -0x13

    const/16 v10, -0x10

    goto/16 :goto_10d

    :cond_19c
    :goto_19c
    const/4 v0, -0x1

    return v0

    :cond_19e
    const/16 v18, 0x0

    new-instance v0, Ljava/lang/ArrayIndexOutOfBoundsException;

    invoke-virtual/range {p1 .. p1}, Ljava/nio/Buffer;->limit()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static/range {p4 .. p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v4, 0x3

    new-array v4, v4, [Ljava/lang/Object;

    aput-object v2, v4, v18

    const/4 v2, 0x1

    aput-object v1, v4, v2

    const/4 v1, 0x2

    aput-object v3, v4, v1

    const-string v1, "buffer limit=%d, index=%d, limit=%d"

    invoke-static {v1, v4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/ArrayIndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
