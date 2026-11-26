###### Class org.iq80.snappy.BufferRecycler (org.iq80.snappy.BufferRecycler)
.class Lorg/iq80/snappy/BufferRecycler;
.super Ljava/lang/Object;


# static fields
.field private static final MIN_ENCODING_BUFFER:I = 0xfa0

.field private static final MIN_OUTPUT_BUFFER:I = 0x1f40

.field protected static final recyclerRef:Ljava/lang/ThreadLocal;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ThreadLocal<",
            "Ljava/lang/ref/SoftReference<",
            "Lorg/iq80/snappy/BufferRecycler;",
            ">;>;"
        }
    .end annotation
.end field


# instance fields
.field private decodingBuffer:[B

.field private encodingBuffer:[B

.field private encodingHash:[S

.field private inputBuffer:[B

.field private outputBuffer:[B


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Ljava/lang/ThreadLocal;

    invoke-direct {v0}, Ljava/lang/ThreadLocal;-><init>()V

    sput-object v0, Lorg/iq80/snappy/BufferRecycler;->recyclerRef:Ljava/lang/ThreadLocal;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static instance()Lorg/iq80/snappy/BufferRecycler;
    .registers 3

    sget-object v0, Lorg/iq80/snappy/BufferRecycler;->recyclerRef:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/ref/SoftReference;

    if-nez v1, :cond_c

    const/4 v1, 0x0

    goto :goto_12

    :cond_c
    invoke-virtual {v1}, Ljava/lang/ref/SoftReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/iq80/snappy/BufferRecycler;

    :goto_12
    if-nez v1, :cond_21

    new-instance v1, Lorg/iq80/snappy/BufferRecycler;

    invoke-direct {v1}, Lorg/iq80/snappy/BufferRecycler;-><init>()V

    new-instance v2, Ljava/lang/ref/SoftReference;

    invoke-direct {v2, v1}, Ljava/lang/ref/SoftReference;-><init>(Ljava/lang/Object;)V

    invoke-virtual {v0, v2}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    :cond_21
    return-object v1
.end method


# virtual methods
.method public allocDecodeBuffer(I)[B
    .registers 4

    iget-object v0, p0, Lorg/iq80/snappy/BufferRecycler;->decodingBuffer:[B

    if-eqz v0, :cond_c

    array-length v1, v0

    if-ge v1, p1, :cond_8

    goto :goto_c

    :cond_8
    const/4 p1, 0x0

    iput-object p1, p0, Lorg/iq80/snappy/BufferRecycler;->decodingBuffer:[B

    return-object v0

    :cond_c
    :goto_c
    new-array p1, p1, [B

    return-object p1
.end method

.method public allocEncodingBuffer(I)[B
    .registers 4

    iget-object v0, p0, Lorg/iq80/snappy/BufferRecycler;->encodingBuffer:[B

    if-eqz v0, :cond_c

    array-length v1, v0

    if-ge v1, p1, :cond_8

    goto :goto_c

    :cond_8
    const/4 p1, 0x0

    iput-object p1, p0, Lorg/iq80/snappy/BufferRecycler;->encodingBuffer:[B

    return-object v0

    :cond_c
    :goto_c
    const/16 v0, 0xfa0

    invoke-static {p1, v0}, Ljava/lang/Math;->max(II)I

    move-result p1

    new-array p1, p1, [B

    return-object p1
.end method

.method public allocEncodingHash(I)[S
    .registers 4

    iget-object v0, p0, Lorg/iq80/snappy/BufferRecycler;->encodingHash:[S

    if-eqz v0, :cond_c

    array-length v1, v0

    if-ge v1, p1, :cond_8

    goto :goto_c

    :cond_8
    const/4 p1, 0x0

    iput-object p1, p0, Lorg/iq80/snappy/BufferRecycler;->encodingHash:[S

    return-object v0

    :cond_c
    :goto_c
    new-array p1, p1, [S

    return-object p1
.end method

.method public allocInputBuffer(I)[B
    .registers 4

    iget-object v0, p0, Lorg/iq80/snappy/BufferRecycler;->inputBuffer:[B

    if-eqz v0, :cond_c

    array-length v1, v0

    if-ge v1, p1, :cond_8

    goto :goto_c

    :cond_8
    const/4 p1, 0x0

    iput-object p1, p0, Lorg/iq80/snappy/BufferRecycler;->inputBuffer:[B

    return-object v0

    :cond_c
    :goto_c
    const/16 v0, 0x1f40

    invoke-static {p1, v0}, Ljava/lang/Math;->max(II)I

    move-result p1

    new-array p1, p1, [B

    return-object p1
.end method

.method public allocOutputBuffer(I)[B
    .registers 4

    iget-object v0, p0, Lorg/iq80/snappy/BufferRecycler;->outputBuffer:[B

    if-eqz v0, :cond_c

    array-length v1, v0

    if-ge v1, p1, :cond_8

    goto :goto_c

    :cond_8
    const/4 p1, 0x0

    iput-object p1, p0, Lorg/iq80/snappy/BufferRecycler;->outputBuffer:[B

    return-object v0

    :cond_c
    :goto_c
    const/16 v0, 0x1f40

    invoke-static {p1, v0}, Ljava/lang/Math;->max(II)I

    move-result p1

    new-array p1, p1, [B

    return-object p1
.end method

.method public clear()V
    .registers 2

    const/4 v0, 0x0

    iput-object v0, p0, Lorg/iq80/snappy/BufferRecycler;->inputBuffer:[B

    iput-object v0, p0, Lorg/iq80/snappy/BufferRecycler;->outputBuffer:[B

    iput-object v0, p0, Lorg/iq80/snappy/BufferRecycler;->decodingBuffer:[B

    iput-object v0, p0, Lorg/iq80/snappy/BufferRecycler;->encodingBuffer:[B

    iput-object v0, p0, Lorg/iq80/snappy/BufferRecycler;->encodingHash:[S

    return-void
.end method

.method public releaseDecodeBuffer([B)V
    .registers 4

    iget-object v0, p0, Lorg/iq80/snappy/BufferRecycler;->decodingBuffer:[B

    if-eqz v0, :cond_c

    if-eqz p1, :cond_b

    array-length v1, p1

    array-length v0, v0

    if-le v1, v0, :cond_b

    goto :goto_c

    :cond_b
    return-void

    :cond_c
    :goto_c
    iput-object p1, p0, Lorg/iq80/snappy/BufferRecycler;->decodingBuffer:[B

    return-void
.end method

.method public releaseEncodeBuffer([B)V
    .registers 4

    iget-object v0, p0, Lorg/iq80/snappy/BufferRecycler;->encodingBuffer:[B

    if-eqz v0, :cond_a

    array-length v1, p1

    array-length v0, v0

    if-le v1, v0, :cond_9

    goto :goto_a

    :cond_9
    return-void

    :cond_a
    :goto_a
    iput-object p1, p0, Lorg/iq80/snappy/BufferRecycler;->encodingBuffer:[B

    return-void
.end method

.method public releaseEncodingHash([S)V
    .registers 4

    iget-object v0, p0, Lorg/iq80/snappy/BufferRecycler;->encodingHash:[S

    if-eqz v0, :cond_c

    if-eqz p1, :cond_b

    array-length v1, p1

    array-length v0, v0

    if-le v1, v0, :cond_b

    goto :goto_c

    :cond_b
    return-void

    :cond_c
    :goto_c
    iput-object p1, p0, Lorg/iq80/snappy/BufferRecycler;->encodingHash:[S

    return-void
.end method

.method public releaseInputBuffer([B)V
    .registers 4

    iget-object v0, p0, Lorg/iq80/snappy/BufferRecycler;->inputBuffer:[B

    if-eqz v0, :cond_c

    if-eqz p1, :cond_b

    array-length v1, p1

    array-length v0, v0

    if-le v1, v0, :cond_b

    goto :goto_c

    :cond_b
    return-void

    :cond_c
    :goto_c
    iput-object p1, p0, Lorg/iq80/snappy/BufferRecycler;->inputBuffer:[B

    return-void
.end method

.method public releaseOutputBuffer([B)V
    .registers 4

    iget-object v0, p0, Lorg/iq80/snappy/BufferRecycler;->outputBuffer:[B

    if-eqz v0, :cond_c

    if-eqz p1, :cond_b

    array-length v1, p1

    array-length v0, v0

    if-le v1, v0, :cond_b

    goto :goto_c

    :cond_b
    return-void

    :cond_c
    :goto_c
    iput-object p1, p0, Lorg/iq80/snappy/BufferRecycler;->outputBuffer:[B

    return-void
.end method
