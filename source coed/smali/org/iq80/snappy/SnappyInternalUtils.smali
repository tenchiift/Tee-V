###### Class org.iq80.snappy.SnappyInternalUtils (org.iq80.snappy.SnappyInternalUtils)
.class final Lorg/iq80/snappy/SnappyInternalUtils;
.super Ljava/lang/Object;


# static fields
.field static final HAS_UNSAFE:Z

.field private static final memory:Lorg/iq80/snappy/Memory;


# direct methods
.method static constructor <clinit>()V
    .registers 7

    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object v0

    sget-object v1, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    const/4 v2, 0x0

    const/4 v3, 0x4

    const-class v4, Lorg/iq80/snappy/Memory;

    const-class v5, Lorg/iq80/snappy/SnappyInternalUtils;

    const/4 v6, 0x0

    if-ne v0, v1, :cond_2e

    :try_start_f
    invoke-virtual {v5}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    const-string v1, "org.iq80.snappy.UnsafeMemory"

    invoke-virtual {v0, v1}, Ljava/lang/ClassLoader;->loadClass(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/Class;->asSubclass(Ljava/lang/Class;)Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->newInstance()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/iq80/snappy/Memory;

    new-array v1, v3, [B

    invoke-interface {v0, v1, v2}, Lorg/iq80/snappy/Memory;->loadInt([BI)I

    move-result v1
    :try_end_29
    .catchall {:try_start_f .. :try_end_29} :catchall_2d

    if-nez v1, :cond_2e

    move-object v6, v0

    goto :goto_2e

    :catchall_2d
    nop

    :cond_2e
    :goto_2e
    if-nez v6, :cond_5e

    :try_start_30
    invoke-virtual {v5}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    const-string v1, "org.iq80.snappy.SlowMemory"

    invoke-virtual {v0, v1}, Ljava/lang/ClassLoader;->loadClass(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/Class;->asSubclass(Ljava/lang/Class;)Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->newInstance()Ljava/lang/Object;

    move-result-object v0

    move-object v6, v0

    check-cast v6, Lorg/iq80/snappy/Memory;

    new-array v0, v3, [B

    invoke-interface {v6, v0, v2}, Lorg/iq80/snappy/Memory;->loadInt([BI)I

    move-result v0

    if-nez v0, :cond_4e

    goto :goto_5e

    :cond_4e
    new-instance v0, Ljava/lang/AssertionError;

    const-string v1, "SlowMemory class is broken!"

    invoke-direct {v0, v1}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    throw v0
    :try_end_56
    .catchall {:try_start_30 .. :try_end_56} :catchall_56

    :catchall_56
    new-instance v0, Ljava/lang/AssertionError;

    const-string v1, "Could not find SlowMemory class"

    invoke-direct {v0, v1}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    throw v0

    :cond_5e
    :goto_5e
    sput-object v6, Lorg/iq80/snappy/SnappyInternalUtils;->memory:Lorg/iq80/snappy/Memory;

    invoke-interface {v6}, Lorg/iq80/snappy/Memory;->fastAccessSupported()Z

    move-result v0

    sput-boolean v0, Lorg/iq80/snappy/SnappyInternalUtils;->HAS_UNSAFE:Z

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static badPositionIndex(IILjava/lang/String;)Ljava/lang/String;
    .registers 5

    const-string v0, " ("

    if-gez p0, :cond_1c

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, ") must not be negative"

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1c
    if-ltz p1, :cond_3e

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, ") must not be greater than size ("

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, ")"

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_3e
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p2, "negative size: "

    invoke-static {p1, p2}, Landroidx/appcompat/view/menu/r;->f(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static badPositionIndexes(III)Ljava/lang/String;
    .registers 5

    if-ltz p0, :cond_1c

    if-le p0, p2, :cond_5

    goto :goto_1c

    :cond_5
    if-ltz p1, :cond_15

    if-le p1, p2, :cond_a

    goto :goto_15

    :cond_a
    const-string p2, ") must not be less than start index ("

    const-string v0, ")"

    const-string v1, "end index ("

    invoke-static {v1, p1, p2, p0, v0}, Landroidx/mediarouter/media/x;->c(Ljava/lang/String;ILjava/lang/String;ILjava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_15
    :goto_15
    const-string p0, "end index"

    invoke-static {p1, p2, p0}, Lorg/iq80/snappy/SnappyInternalUtils;->badPositionIndex(IILjava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1c
    :goto_1c
    const-string p1, "start index"

    invoke-static {p0, p2, p1}, Lorg/iq80/snappy/SnappyInternalUtils;->badPositionIndex(IILjava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static varargs checkArgument(ZLjava/lang/String;[Ljava/lang/Object;)V
    .registers 3

    if-eqz p0, :cond_3

    return-void

    :cond_3
    new-instance p0, Ljava/lang/IllegalArgumentException;

    invoke-static {p1, p2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static varargs checkNotNull(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(TT;",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/Object;",
            ")TT;"
        }
    .end annotation

    if-eqz p0, :cond_3

    return-object p0

    :cond_3
    new-instance p0, Ljava/lang/NullPointerException;

    invoke-static {p1, p2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static checkPositionIndexes(III)V
    .registers 4

    if-ltz p0, :cond_7

    if-lt p1, p0, :cond_7

    if-gt p1, p2, :cond_7

    return-void

    :cond_7
    new-instance v0, Ljava/lang/IndexOutOfBoundsException;

    invoke-static {p0, p1, p2}, Lorg/iq80/snappy/SnappyInternalUtils;->badPositionIndexes(III)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static copyLong([BI[BI)V
    .registers 5

    sget-object v0, Lorg/iq80/snappy/SnappyInternalUtils;->memory:Lorg/iq80/snappy/Memory;

    invoke-interface {v0, p0, p1, p2, p3}, Lorg/iq80/snappy/Memory;->copyLong([BI[BI)V

    return-void
.end method

.method public static copyMemory([BI[BII)V
    .registers 11

    sget-object v0, Lorg/iq80/snappy/SnappyInternalUtils;->memory:Lorg/iq80/snappy/Memory;

    move-object v1, p0

    move v2, p1

    move-object v3, p2

    move v4, p3

    move v5, p4

    invoke-interface/range {v0 .. v5}, Lorg/iq80/snappy/Memory;->copyMemory([BI[BII)V

    return-void
.end method

.method public static equals([BI[BII)Z
    .registers 9

    add-int v0, p1, p4

    array-length v1, p0

    invoke-static {p1, v0, v1}, Lorg/iq80/snappy/SnappyInternalUtils;->checkPositionIndexes(III)V

    add-int v0, p3, p4

    array-length v1, p2

    invoke-static {p3, v0, v1}, Lorg/iq80/snappy/SnappyInternalUtils;->checkPositionIndexes(III)V

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_e
    if-ge v1, p4, :cond_1e

    add-int v2, p1, v1

    aget-byte v2, p0, v2

    add-int v3, p3, v1

    aget-byte v3, p2, v3

    if-eq v2, v3, :cond_1b

    return v0

    :cond_1b
    add-int/lit8 v1, v1, 0x1

    goto :goto_e

    :cond_1e
    const/4 p0, 0x1

    return p0
.end method

.method public static loadByte([BI)I
    .registers 3

    sget-object v0, Lorg/iq80/snappy/SnappyInternalUtils;->memory:Lorg/iq80/snappy/Memory;

    invoke-interface {v0, p0, p1}, Lorg/iq80/snappy/Memory;->loadByte([BI)I

    move-result p0

    return p0
.end method

.method public static loadInt([BI)I
    .registers 3

    sget-object v0, Lorg/iq80/snappy/SnappyInternalUtils;->memory:Lorg/iq80/snappy/Memory;

    invoke-interface {v0, p0, p1}, Lorg/iq80/snappy/Memory;->loadInt([BI)I

    move-result p0

    return p0
.end method

.method public static loadLong([BI)J
    .registers 3

    sget-object v0, Lorg/iq80/snappy/SnappyInternalUtils;->memory:Lorg/iq80/snappy/Memory;

    invoke-interface {v0, p0, p1}, Lorg/iq80/snappy/Memory;->loadLong([BI)J

    move-result-wide p0

    return-wide p0
.end method

.method public static lookupShort([SI)I
    .registers 3

    sget-object v0, Lorg/iq80/snappy/SnappyInternalUtils;->memory:Lorg/iq80/snappy/Memory;

    invoke-interface {v0, p0, p1}, Lorg/iq80/snappy/Memory;->lookupShort([SI)I

    move-result p0

    return p0
.end method

.method public static readBytes(Ljava/io/InputStream;[BII)I
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    const-string v2, "source is null"

    invoke-static {p0, v2, v1}, Lorg/iq80/snappy/SnappyInternalUtils;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "dest is null"

    new-array v0, v0, [Ljava/lang/Object;

    invoke-static {p1, v1, v0}, Lorg/iq80/snappy/SnappyInternalUtils;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {p0, p1, p2, p3}, Ljava/io/InputStream;->read([BII)I

    move-result v0

    if-ge v0, p3, :cond_27

    move v1, v0

    :cond_16
    :goto_16
    if-ge v0, p3, :cond_27

    const/4 v2, -0x1

    if-eq v1, v2, :cond_27

    add-int v1, p2, v0

    sub-int v3, p3, v0

    invoke-virtual {p0, p1, v1, v3}, Ljava/io/InputStream;->read([BII)I

    move-result v1

    if-eq v1, v2, :cond_16

    add-int/2addr v0, v1

    goto :goto_16

    :cond_27
    return v0
.end method

.method public static skip(Ljava/io/InputStream;I)I
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    if-gtz p1, :cond_4

    return v0

    :cond_4
    int-to-long v1, p1

    invoke-virtual {p0, v1, v2}, Ljava/io/InputStream;->skip(J)J

    move-result-wide v1

    long-to-int v2, v1

    sub-int v1, p1, v2

    const/4 v2, 0x1

    :goto_d
    if-lez v1, :cond_24

    if-eqz v2, :cond_24

    invoke-virtual {p0}, Ljava/io/InputStream;->read()I

    move-result v3

    const/4 v4, -0x1

    if-ne v3, v4, :cond_1a

    const/4 v2, 0x0

    goto :goto_d

    :cond_1a
    add-int/lit8 v1, v1, -0x1

    int-to-long v3, v1

    invoke-virtual {p0, v3, v4}, Ljava/io/InputStream;->skip(J)J

    move-result-wide v5

    sub-long/2addr v3, v5

    long-to-int v1, v3

    goto :goto_d

    :cond_24
    sub-int/2addr p1, v1

    return p1
.end method
