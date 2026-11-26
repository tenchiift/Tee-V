###### Class vd.c0 (vd.c0)
.class public final Lvd/c0;
.super Ljava/lang/Object;

# interfaces
.implements Lvd/g;


# instance fields
.field public final a:Lvd/i0;

.field public final b:Lvd/e;

.field public c:Z


# direct methods
.method public constructor <init>(Lvd/i0;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lvd/c0;->a:Lvd/i0;

    new-instance p1, Lvd/e;

    invoke-direct {p1}, Lvd/e;-><init>()V

    iput-object p1, p0, Lvd/c0;->b:Lvd/e;

    return-void
.end method


# virtual methods
.method public final C(Lvd/b0;)J
    .registers 12

    const-wide/16 v0, 0x0

    move-wide v2, v0

    :cond_3
    :goto_3
    iget-object v4, p0, Lvd/c0;->a:Lvd/i0;

    const-wide/16 v5, 0x2000

    iget-object v7, p0, Lvd/c0;->b:Lvd/e;

    invoke-interface {v4, v7, v5, v6}, Lvd/i0;->read(Lvd/e;J)J

    move-result-wide v4

    const-wide/16 v8, -0x1

    cmp-long v6, v4, v8

    if-eqz v6, :cond_20

    invoke-virtual {v7}, Lvd/e;->d()J

    move-result-wide v4

    cmp-long v6, v4, v0

    if-lez v6, :cond_3

    add-long/2addr v2, v4

    invoke-virtual {p1, v7, v4, v5}, Lvd/b0;->write(Lvd/e;J)V

    goto :goto_3

    :cond_20
    iget-wide v4, v7, Lvd/e;->b:J

    cmp-long v6, v4, v0

    if-lez v6, :cond_2a

    add-long/2addr v2, v4

    invoke-virtual {p1, v7, v4, v5}, Lvd/b0;->write(Lvd/e;J)V

    :cond_2a
    return-wide v2
.end method

.method public final M(JLvd/h;)Z
    .registers 12

    invoke-virtual {p3}, Lvd/h;->p()I

    move-result v0

    iget-boolean v1, p0, Lvd/c0;->c:Z

    if-nez v1, :cond_3a

    const-wide/16 v1, 0x0

    const/4 v3, 0x0

    cmp-long v4, p1, v1

    if-ltz v4, :cond_39

    if-ltz v0, :cond_39

    invoke-virtual {p3}, Lvd/h;->p()I

    move-result v1

    if-ge v1, v0, :cond_18

    goto :goto_39

    :cond_18
    const/4 v1, 0x0

    :goto_19
    if-ge v1, v0, :cond_37

    int-to-long v4, v1

    add-long/2addr v4, p1

    const-wide/16 v6, 0x1

    add-long/2addr v6, v4

    invoke-virtual {p0, v6, v7}, Lvd/c0;->request(J)Z

    move-result v2

    if-nez v2, :cond_27

    goto :goto_39

    :cond_27
    iget-object v2, p0, Lvd/c0;->b:Lvd/e;

    invoke-virtual {v2, v4, v5}, Lvd/e;->i(J)B

    move-result v2

    invoke-virtual {p3, v1}, Lvd/h;->v(I)B

    move-result v4

    if-eq v2, v4, :cond_34

    goto :goto_39

    :cond_34
    add-int/lit8 v1, v1, 0x1

    goto :goto_19

    :cond_37
    const/4 p1, 0x1

    return p1

    :cond_39
    :goto_39
    return v3

    :cond_3a
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "closed"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final close()V
    .registers 2

    iget-boolean v0, p0, Lvd/c0;->c:Z

    if-nez v0, :cond_11

    const/4 v0, 0x1

    iput-boolean v0, p0, Lvd/c0;->c:Z

    iget-object v0, p0, Lvd/c0;->a:Lvd/i0;

    invoke-interface {v0}, Ljava/io/Closeable;->close()V

    iget-object v0, p0, Lvd/c0;->b:Lvd/e;

    invoke-virtual {v0}, Lvd/e;->a()V

    :cond_11
    return-void
.end method

.method public final exhausted()Z
    .registers 6

    iget-boolean v0, p0, Lvd/c0;->c:Z

    if-nez v0, :cond_1e

    iget-object v0, p0, Lvd/c0;->b:Lvd/e;

    invoke-virtual {v0}, Lvd/e;->exhausted()Z

    move-result v1

    if-eqz v1, :cond_1c

    iget-object v1, p0, Lvd/c0;->a:Lvd/i0;

    const-wide/16 v2, 0x2000

    invoke-interface {v1, v0, v2, v3}, Lvd/i0;->read(Lvd/e;J)J

    move-result-wide v0

    const-wide/16 v2, -0x1

    cmp-long v4, v0, v2

    if-nez v4, :cond_1c

    const/4 v0, 0x1

    return v0

    :cond_1c
    const/4 v0, 0x0

    return v0

    :cond_1e
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "closed"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final getBuffer()Lvd/e;
    .registers 2

    iget-object v0, p0, Lvd/c0;->b:Lvd/e;

    return-object v0
.end method

.method public final indexOf(BJJ)J
    .registers 15

    iget-boolean v0, p0, Lvd/c0;->c:Z

    if-nez v0, :cond_59

    const-wide/16 v0, 0x0

    cmp-long v2, v0, p2

    if-gtz v2, :cond_3f

    cmp-long v0, p2, p4

    if-gtz v0, :cond_3f

    move-wide v3, p2

    :goto_f
    const-wide/16 p2, -0x1

    cmp-long v0, v3, p4

    if-gez v0, :cond_3e

    iget-object v1, p0, Lvd/c0;->b:Lvd/e;

    move v2, p1

    move-wide v5, p4

    invoke-virtual/range {v1 .. v6}, Lvd/e;->indexOf(BJJ)J

    move-result-wide p4

    cmp-long p1, p4, p2

    if-eqz p1, :cond_22

    return-wide p4

    :cond_22
    iget-object p1, p0, Lvd/c0;->b:Lvd/e;

    iget-wide p4, p1, Lvd/e;->b:J

    cmp-long v0, p4, v5

    if-gez v0, :cond_3e

    iget-object v0, p0, Lvd/c0;->a:Lvd/i0;

    const-wide/16 v7, 0x2000

    invoke-interface {v0, p1, v7, v8}, Lvd/i0;->read(Lvd/e;J)J

    move-result-wide v0

    cmp-long p1, v0, p2

    if-nez p1, :cond_37

    goto :goto_3e

    :cond_37
    invoke-static {v3, v4, p4, p5}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v3

    move p1, v2

    move-wide p4, v5

    goto :goto_f

    :cond_3e
    :goto_3e
    return-wide p2

    :cond_3f
    move-wide v5, p4

    const-string p1, "fromIndex="

    const-string p4, " toIndex="

    invoke-static {p1, p2, p3, p4}, Lcom/applovin/impl/mediation/ads/d;->d(Ljava/lang/String;JLjava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/IllegalArgumentException;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p2

    :cond_59
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "closed"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final inputStream()Ljava/io/InputStream;
    .registers 2

    new-instance v0, Lvd/c0$a;

    invoke-direct {v0, p0}, Lvd/c0$a;-><init>(Lvd/c0;)V

    return-object v0
.end method

.method public final isOpen()Z
    .registers 2

    iget-boolean v0, p0, Lvd/c0;->c:Z

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method public final j(Lvd/e;J)V
    .registers 5

    iget-object v0, p0, Lvd/c0;->b:Lvd/e;

    :try_start_2
    invoke-virtual {p0, p2, p3}, Lvd/c0;->require(J)V
    :try_end_5
    .catch Ljava/io/EOFException; {:try_start_2 .. :try_end_5} :catch_9

    invoke-virtual {v0, p1, p2, p3}, Lvd/e;->j(Lvd/e;J)V

    return-void

    :catch_9
    move-exception p2

    invoke-virtual {p1, v0}, Lvd/e;->O(Lvd/i0;)J

    throw p2
.end method

.method public final peek()Lvd/c0;
    .registers 3

    new-instance v0, Lvd/a0;

    invoke-direct {v0, p0}, Lvd/a0;-><init>(Lvd/g;)V

    new-instance v1, Lvd/c0;

    invoke-direct {v1, v0}, Lvd/c0;-><init>(Lvd/i0;)V

    return-object v1
.end method

.method public final read(Ljava/nio/ByteBuffer;)I
    .registers 8

    iget-object v0, p0, Lvd/c0;->b:Lvd/e;

    iget-wide v1, v0, Lvd/e;->b:J

    const-wide/16 v3, 0x0

    cmp-long v5, v1, v3

    if-nez v5, :cond_1a

    iget-object v1, p0, Lvd/c0;->a:Lvd/i0;

    const-wide/16 v2, 0x2000

    invoke-interface {v1, v0, v2, v3}, Lvd/i0;->read(Lvd/e;J)J

    move-result-wide v1

    const-wide/16 v3, -0x1

    cmp-long v5, v1, v3

    if-nez v5, :cond_1a

    const/4 p1, -0x1

    return p1

    :cond_1a
    invoke-virtual {v0, p1}, Lvd/e;->read(Ljava/nio/ByteBuffer;)I

    move-result p1

    return p1
.end method

.method public final read(Lvd/e;J)J
    .registers 10

    const-wide/16 v0, 0x0

    cmp-long v2, p2, v0

    if-ltz v2, :cond_34

    iget-boolean v2, p0, Lvd/c0;->c:Z

    if-nez v2, :cond_2c

    iget-object v2, p0, Lvd/c0;->b:Lvd/e;

    iget-wide v3, v2, Lvd/e;->b:J

    cmp-long v5, v3, v0

    if-nez v5, :cond_21

    iget-object v0, p0, Lvd/c0;->a:Lvd/i0;

    const-wide/16 v3, 0x2000

    invoke-interface {v0, v2, v3, v4}, Lvd/i0;->read(Lvd/e;J)J

    move-result-wide v0

    const-wide/16 v3, -0x1

    cmp-long v5, v0, v3

    if-nez v5, :cond_21

    return-wide v3

    :cond_21
    iget-wide v0, v2, Lvd/e;->b:J

    invoke-static {p2, p3, v0, v1}, Ljava/lang/Math;->min(JJ)J

    move-result-wide p2

    invoke-virtual {v2, p1, p2, p3}, Lvd/e;->read(Lvd/e;J)J

    move-result-wide p1

    return-wide p1

    :cond_2c
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "closed"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_34
    const-string p1, "byteCount < 0: "

    invoke-static {p2, p3, p1}, Landroidx/appcompat/view/menu/r;->g(JLjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/IllegalArgumentException;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p2
.end method

.method public final readByte()B
    .registers 3

    const-wide/16 v0, 0x1

    invoke-virtual {p0, v0, v1}, Lvd/c0;->require(J)V

    iget-object v0, p0, Lvd/c0;->b:Lvd/e;

    invoke-virtual {v0}, Lvd/e;->readByte()B

    move-result v0

    return v0
.end method

.method public final readByteArray()[B
    .registers 5

    iget-object v0, p0, Lvd/c0;->a:Lvd/i0;

    iget-object v1, p0, Lvd/c0;->b:Lvd/e;

    invoke-virtual {v1, v0}, Lvd/e;->O(Lvd/i0;)J

    iget-wide v2, v1, Lvd/e;->b:J

    invoke-virtual {v1, v2, v3}, Lvd/e;->readByteArray(J)[B

    move-result-object v0

    return-object v0
.end method

.method public final readByteString()Lvd/h;
    .registers 5

    iget-object v0, p0, Lvd/c0;->a:Lvd/i0;

    iget-object v1, p0, Lvd/c0;->b:Lvd/e;

    invoke-virtual {v1, v0}, Lvd/e;->O(Lvd/i0;)J

    iget-wide v2, v1, Lvd/e;->b:J

    invoke-virtual {v1, v2, v3}, Lvd/e;->readByteString(J)Lvd/h;

    move-result-object v0

    return-object v0
.end method

.method public final readByteString(J)Lvd/h;
    .registers 4

    invoke-virtual {p0, p1, p2}, Lvd/c0;->require(J)V

    iget-object v0, p0, Lvd/c0;->b:Lvd/e;

    invoke-virtual {v0, p1, p2}, Lvd/e;->readByteString(J)Lvd/h;

    move-result-object p1

    return-object p1
.end method

.method public final readDecimalLong()J
    .registers 12

    const-wide/16 v0, 0x1

    invoke-virtual {p0, v0, v1}, Lvd/c0;->require(J)V

    const-wide/16 v2, 0x0

    move-wide v4, v2

    :goto_8
    add-long v6, v4, v0

    invoke-virtual {p0, v6, v7}, Lvd/c0;->request(J)Z

    move-result v8

    iget-object v9, p0, Lvd/c0;->b:Lvd/e;

    if-eqz v8, :cond_41

    invoke-virtual {v9, v4, v5}, Lvd/e;->i(J)B

    move-result v8

    const/16 v10, 0x30

    if-lt v8, v10, :cond_1e

    const/16 v10, 0x39

    if-le v8, v10, :cond_27

    :cond_1e
    cmp-long v10, v4, v2

    if-nez v10, :cond_29

    const/16 v4, 0x2d

    if-eq v8, v4, :cond_27

    goto :goto_29

    :cond_27
    move-wide v4, v6

    goto :goto_8

    :cond_29
    :goto_29
    if-eqz v10, :cond_2c

    goto :goto_41

    :cond_2c
    new-instance v0, Ljava/lang/NumberFormatException;

    const/16 v1, 0x10

    invoke-static {v1}, La4/c;->e(I)V

    invoke-static {v8, v1}, Ljava/lang/Integer;->toString(II)Ljava/lang/String;

    move-result-object v1

    const-string v2, "Expected a digit or \'-\' but was 0x"

    invoke-virtual {v2, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/NumberFormatException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_41
    :goto_41
    invoke-virtual {v9}, Lvd/e;->readDecimalLong()J

    move-result-wide v0

    return-wide v0
.end method

.method public final readFully([B)V
    .registers 10

    iget-object v0, p0, Lvd/c0;->b:Lvd/e;

    :try_start_2
    array-length v1, p1

    int-to-long v1, v1

    invoke-virtual {p0, v1, v2}, Lvd/c0;->require(J)V
    :try_end_7
    .catch Ljava/io/EOFException; {:try_start_2 .. :try_end_7} :catch_b

    invoke-virtual {v0, p1}, Lvd/e;->readFully([B)V

    return-void

    :catch_b
    move-exception v1

    const/4 v2, 0x0

    :goto_d
    iget-wide v3, v0, Lvd/e;->b:J

    const-wide/16 v5, 0x0

    cmp-long v7, v3, v5

    if-lez v7, :cond_25

    long-to-int v4, v3

    invoke-virtual {v0, p1, v2, v4}, Lvd/e;->read([BII)I

    move-result v3

    const/4 v4, -0x1

    if-eq v3, v4, :cond_1f

    add-int/2addr v2, v3

    goto :goto_d

    :cond_1f
    new-instance p1, Ljava/lang/AssertionError;

    invoke-direct {p1}, Ljava/lang/AssertionError;-><init>()V

    throw p1

    :cond_25
    throw v1
.end method

.method public final readHexadecimalUnsignedLong()J
    .registers 7

    const-wide/16 v0, 0x1

    invoke-virtual {p0, v0, v1}, Lvd/c0;->require(J)V

    const/4 v0, 0x0

    :goto_6
    add-int/lit8 v1, v0, 0x1

    int-to-long v2, v1

    invoke-virtual {p0, v2, v3}, Lvd/c0;->request(J)Z

    move-result v2

    iget-object v3, p0, Lvd/c0;->b:Lvd/e;

    if-eqz v2, :cond_49

    int-to-long v4, v0

    invoke-virtual {v3, v4, v5}, Lvd/e;->i(J)B

    move-result v2

    const/16 v4, 0x30

    if-lt v2, v4, :cond_1e

    const/16 v4, 0x39

    if-le v2, v4, :cond_2f

    :cond_1e
    const/16 v4, 0x61

    if-lt v2, v4, :cond_26

    const/16 v4, 0x66

    if-le v2, v4, :cond_2f

    :cond_26
    const/16 v4, 0x41

    if-lt v2, v4, :cond_31

    const/16 v4, 0x46

    if-le v2, v4, :cond_2f

    goto :goto_31

    :cond_2f
    move v0, v1

    goto :goto_6

    :cond_31
    :goto_31
    if-eqz v0, :cond_34

    goto :goto_49

    :cond_34
    new-instance v0, Ljava/lang/NumberFormatException;

    const/16 v1, 0x10

    invoke-static {v1}, La4/c;->e(I)V

    invoke-static {v2, v1}, Ljava/lang/Integer;->toString(II)Ljava/lang/String;

    move-result-object v1

    const-string v2, "Expected leading [0-9a-fA-F] character but was 0x"

    invoke-virtual {v2, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/NumberFormatException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_49
    :goto_49
    invoke-virtual {v3}, Lvd/e;->readHexadecimalUnsignedLong()J

    move-result-wide v0

    return-wide v0
.end method

.method public final readInt()I
    .registers 3

    const-wide/16 v0, 0x4

    invoke-virtual {p0, v0, v1}, Lvd/c0;->require(J)V

    iget-object v0, p0, Lvd/c0;->b:Lvd/e;

    invoke-virtual {v0}, Lvd/e;->readInt()I

    move-result v0

    return v0
.end method

.method public final readIntLe()I
    .registers 3

    const-wide/16 v0, 0x4

    invoke-virtual {p0, v0, v1}, Lvd/c0;->require(J)V

    iget-object v0, p0, Lvd/c0;->b:Lvd/e;

    invoke-virtual {v0}, Lvd/e;->readIntLe()I

    move-result v0

    return v0
.end method

.method public final readLong()J
    .registers 3

    const-wide/16 v0, 0x8

    invoke-virtual {p0, v0, v1}, Lvd/c0;->require(J)V

    iget-object v0, p0, Lvd/c0;->b:Lvd/e;

    invoke-virtual {v0}, Lvd/e;->readLong()J

    move-result-wide v0

    return-wide v0
.end method

.method public final readLongLe()J
    .registers 11

    const-wide/16 v0, 0x8

    invoke-virtual {p0, v0, v1}, Lvd/c0;->require(J)V

    iget-object v0, p0, Lvd/c0;->b:Lvd/e;

    invoke-virtual {v0}, Lvd/e;->readLong()J

    move-result-wide v0

    sget-object v2, Lvd/b;->a:Lvd/e$a;

    const-wide/high16 v2, -0x100000000000000L

    and-long/2addr v2, v0

    const/16 v4, 0x38

    ushr-long/2addr v2, v4

    const-wide/high16 v5, 0xff000000000000L

    and-long/2addr v5, v0

    const/16 v7, 0x28

    ushr-long/2addr v5, v7

    or-long/2addr v2, v5

    const-wide v5, 0xff0000000000L

    and-long/2addr v5, v0

    const/16 v8, 0x18

    ushr-long/2addr v5, v8

    or-long/2addr v2, v5

    const-wide v5, 0xff00000000L

    and-long/2addr v5, v0

    const/16 v9, 0x8

    ushr-long/2addr v5, v9

    or-long/2addr v2, v5

    const-wide v5, 0xff000000L

    and-long/2addr v5, v0

    shl-long/2addr v5, v9

    or-long/2addr v2, v5

    const-wide/32 v5, 0xff0000

    and-long/2addr v5, v0

    shl-long/2addr v5, v8

    or-long/2addr v2, v5

    const-wide/32 v5, 0xff00

    and-long/2addr v5, v0

    shl-long/2addr v5, v7

    or-long/2addr v2, v5

    const-wide/16 v5, 0xff

    and-long/2addr v0, v5

    shl-long/2addr v0, v4

    or-long/2addr v0, v2

    return-wide v0
.end method

.method public final readShort()S
    .registers 3

    const-wide/16 v0, 0x2

    invoke-virtual {p0, v0, v1}, Lvd/c0;->require(J)V

    iget-object v0, p0, Lvd/c0;->b:Lvd/e;

    invoke-virtual {v0}, Lvd/e;->readShort()S

    move-result v0

    return v0
.end method

.method public final readShortLe()S
    .registers 3

    const-wide/16 v0, 0x2

    invoke-virtual {p0, v0, v1}, Lvd/c0;->require(J)V

    iget-object v0, p0, Lvd/c0;->b:Lvd/e;

    invoke-virtual {v0}, Lvd/e;->readShortLe()S

    move-result v0

    return v0
.end method

.method public final readString(Ljava/nio/charset/Charset;)Ljava/lang/String;
    .registers 6

    iget-object v0, p0, Lvd/c0;->a:Lvd/i0;

    iget-object v1, p0, Lvd/c0;->b:Lvd/e;

    invoke-virtual {v1, v0}, Lvd/e;->O(Lvd/i0;)J

    iget-wide v2, v1, Lvd/e;->b:J

    invoke-virtual {v1, v2, v3, p1}, Lvd/e;->readString(JLjava/nio/charset/Charset;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public final readUtf8(J)Ljava/lang/String;
    .registers 5

    invoke-virtual {p0, p1, p2}, Lvd/c0;->require(J)V

    iget-object v0, p0, Lvd/c0;->b:Lvd/e;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v1, Lxc/a;->b:Ljava/nio/charset/Charset;

    invoke-virtual {v0, p1, p2, v1}, Lvd/e;->readString(JLjava/nio/charset/Charset;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public final readUtf8LineStrict()Ljava/lang/String;
    .registers 3

    const-wide v0, 0x7fffffffffffffffL

    invoke-virtual {p0, v0, v1}, Lvd/c0;->readUtf8LineStrict(J)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final readUtf8LineStrict(J)Ljava/lang/String;
    .registers 23

    move-wide/from16 v6, p1

    const-wide/16 v0, 0x0

    cmp-long v2, v6, v0

    if-ltz v2, :cond_9e

    const-wide/16 v8, 0x1

    const-wide v10, 0x7fffffffffffffffL

    cmp-long v0, v6, v10

    if-nez v0, :cond_15

    move-wide v4, v10

    goto :goto_18

    :cond_15
    add-long v0, v6, v8

    move-wide v4, v0

    :goto_18
    const/16 v1, 0xa

    const-wide/16 v2, 0x0

    move-object/from16 v0, p0

    invoke-virtual/range {v0 .. v5}, Lvd/c0;->indexOf(BJJ)J

    move-result-wide v1

    const-wide/16 v12, -0x1

    iget-object v14, v0, Lvd/c0;->b:Lvd/e;

    cmp-long v3, v1, v12

    if-eqz v3, :cond_2f

    invoke-static {v14, v1, v2}, Lwd/a;->b(Lvd/e;J)Ljava/lang/String;

    move-result-object v1

    return-object v1

    :cond_2f
    cmp-long v1, v4, v10

    if-gez v1, :cond_58

    invoke-virtual {v0, v4, v5}, Lvd/c0;->request(J)Z

    move-result v1

    if-eqz v1, :cond_58

    sub-long v1, v4, v8

    invoke-virtual {v14, v1, v2}, Lvd/e;->i(J)B

    move-result v1

    const/16 v2, 0xd

    if-ne v1, v2, :cond_58

    add-long v1, v4, v8

    invoke-virtual {v0, v1, v2}, Lvd/c0;->request(J)Z

    move-result v1

    if-eqz v1, :cond_58

    invoke-virtual {v14, v4, v5}, Lvd/e;->i(J)B

    move-result v1

    const/16 v2, 0xa

    if-ne v1, v2, :cond_58

    invoke-static {v14, v4, v5}, Lwd/a;->b(Lvd/e;J)Ljava/lang/String;

    move-result-object v1

    return-object v1

    :cond_58
    new-instance v17, Lvd/e;

    invoke-direct/range {v17 .. v17}, Lvd/e;-><init>()V

    iget-wide v1, v14, Lvd/e;->b:J

    const/16 v3, 0x20

    int-to-long v3, v3

    invoke-static {v3, v4, v1, v2}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v18

    const-wide/16 v15, 0x0

    invoke-virtual/range {v14 .. v19}, Lvd/e;->h(JLvd/e;J)V

    move-object/from16 v1, v17

    new-instance v2, Ljava/io/EOFException;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "\\n not found: limit="

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v4, v14, Lvd/e;->b:J

    invoke-static {v4, v5, v6, v7}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v4

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v4, " content="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v4, v1, Lvd/e;->b:J

    invoke-virtual {v1, v4, v5}, Lvd/e;->readByteString(J)Lvd/h;

    move-result-object v1

    invoke-virtual {v1}, Lvd/h;->q()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0x2026

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v2, v1}, Ljava/io/EOFException;-><init>(Ljava/lang/String;)V

    throw v2

    :cond_9e
    move-object/from16 v0, p0

    const-string v1, "limit < 0: "

    invoke-static {v6, v7, v1}, Landroidx/appcompat/view/menu/r;->g(JLjava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/IllegalArgumentException;

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v2, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v2
.end method

.method public final request(J)Z
    .registers 8

    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-ltz v2, :cond_2c

    iget-boolean v0, p0, Lvd/c0;->c:Z

    if-nez v0, :cond_24

    :cond_a
    iget-object v0, p0, Lvd/c0;->b:Lvd/e;

    iget-wide v1, v0, Lvd/e;->b:J

    cmp-long v3, v1, p1

    if-gez v3, :cond_22

    iget-object v1, p0, Lvd/c0;->a:Lvd/i0;

    const-wide/16 v2, 0x2000

    invoke-interface {v1, v0, v2, v3}, Lvd/i0;->read(Lvd/e;J)J

    move-result-wide v0

    const-wide/16 v2, -0x1

    cmp-long v4, v0, v2

    if-nez v4, :cond_a

    const/4 p1, 0x0

    return p1

    :cond_22
    const/4 p1, 0x1

    return p1

    :cond_24
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "closed"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_2c
    const-string v0, "byteCount < 0: "

    invoke-static {p1, p2, v0}, Landroidx/appcompat/view/menu/r;->g(JLjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/IllegalArgumentException;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p2
.end method

.method public final require(J)V
    .registers 3

    invoke-virtual {p0, p1, p2}, Lvd/c0;->request(J)Z

    move-result p1

    if-eqz p1, :cond_7

    return-void

    :cond_7
    new-instance p1, Ljava/io/EOFException;

    invoke-direct {p1}, Ljava/io/EOFException;-><init>()V

    throw p1
.end method

.method public final skip(J)V
    .registers 9

    iget-boolean v0, p0, Lvd/c0;->c:Z

    if-nez v0, :cond_33

    :goto_4
    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-lez v2, :cond_32

    iget-object v2, p0, Lvd/c0;->b:Lvd/e;

    iget-wide v3, v2, Lvd/e;->b:J

    cmp-long v5, v3, v0

    if-nez v5, :cond_27

    iget-object v0, p0, Lvd/c0;->a:Lvd/i0;

    const-wide/16 v3, 0x2000

    invoke-interface {v0, v2, v3, v4}, Lvd/i0;->read(Lvd/e;J)J

    move-result-wide v0

    const-wide/16 v3, -0x1

    cmp-long v5, v0, v3

    if-eqz v5, :cond_21

    goto :goto_27

    :cond_21
    new-instance p1, Ljava/io/EOFException;

    invoke-direct {p1}, Ljava/io/EOFException;-><init>()V

    throw p1

    :cond_27
    :goto_27
    iget-wide v0, v2, Lvd/e;->b:J

    invoke-static {p1, p2, v0, v1}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0

    invoke-virtual {v2, v0, v1}, Lvd/e;->skip(J)V

    sub-long/2addr p1, v0

    goto :goto_4

    :cond_32
    return-void

    :cond_33
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "closed"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final timeout()Lvd/j0;
    .registers 2

    iget-object v0, p0, Lvd/c0;->a:Lvd/i0;

    invoke-interface {v0}, Lvd/i0;->timeout()Lvd/j0;

    move-result-object v0

    return-object v0
.end method

.method public final toString()Ljava/lang/String;
    .registers 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "buffer("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lvd/c0;->a:Lvd/i0;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const/16 v1, 0x29

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final z(Lvd/x;)I
    .registers 8

    iget-boolean v0, p0, Lvd/c0;->c:Z

    if-nez v0, :cond_2d

    :cond_4
    const/4 v0, 0x1

    iget-object v1, p0, Lvd/c0;->b:Lvd/e;

    invoke-static {v1, p1, v0}, Lwd/a;->c(Lvd/e;Lvd/x;Z)I

    move-result v0

    const/4 v2, -0x2

    const/4 v3, -0x1

    if-eq v0, v2, :cond_1e

    if-eq v0, v3, :cond_2c

    iget-object p1, p1, Lvd/x;->a:[Lvd/h;

    aget-object p1, p1, v0

    invoke-virtual {p1}, Lvd/h;->p()I

    move-result p1

    int-to-long v2, p1

    invoke-virtual {v1, v2, v3}, Lvd/e;->skip(J)V

    return v0

    :cond_1e
    iget-object v0, p0, Lvd/c0;->a:Lvd/i0;

    const-wide/16 v4, 0x2000

    invoke-interface {v0, v1, v4, v5}, Lvd/i0;->read(Lvd/e;J)J

    move-result-wide v0

    const-wide/16 v4, -0x1

    cmp-long v2, v0, v4

    if-nez v2, :cond_4

    :cond_2c
    return v3

    :cond_2d
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "closed"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

###### Class vd.c0.a (vd.c0$a)
.class public final Lvd/c0$a;
.super Ljava/io/InputStream;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lvd/c0;


# direct methods
.method public constructor <init>(Lvd/c0;)V
    .registers 2

    iput-object p1, p0, Lvd/c0$a;->a:Lvd/c0;

    invoke-direct {p0}, Ljava/io/InputStream;-><init>()V

    return-void
.end method


# virtual methods
.method public final available()I
    .registers 5

    iget-object v0, p0, Lvd/c0$a;->a:Lvd/c0;

    iget-boolean v1, v0, Lvd/c0;->c:Z

    if-nez v1, :cond_14

    iget-object v0, v0, Lvd/c0;->b:Lvd/e;

    iget-wide v0, v0, Lvd/e;->b:J

    const v2, 0x7fffffff

    int-to-long v2, v2

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0

    long-to-int v1, v0

    return v1

    :cond_14
    new-instance v0, Ljava/io/IOException;

    const-string v1, "closed"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final close()V
    .registers 2

    iget-object v0, p0, Lvd/c0$a;->a:Lvd/c0;

    invoke-virtual {v0}, Lvd/c0;->close()V

    return-void
.end method

.method public final read()I
    .registers 8

    iget-object v0, p0, Lvd/c0$a;->a:Lvd/c0;

    iget-object v1, v0, Lvd/c0;->b:Lvd/e;

    iget-boolean v2, v0, Lvd/c0;->c:Z

    if-nez v2, :cond_27

    iget-wide v2, v1, Lvd/e;->b:J

    const-wide/16 v4, 0x0

    cmp-long v6, v2, v4

    if-nez v6, :cond_20

    iget-object v0, v0, Lvd/c0;->a:Lvd/i0;

    const-wide/16 v2, 0x2000

    invoke-interface {v0, v1, v2, v3}, Lvd/i0;->read(Lvd/e;J)J

    move-result-wide v2

    const-wide/16 v4, -0x1

    cmp-long v0, v2, v4

    if-nez v0, :cond_20

    const/4 v0, -0x1

    return v0

    :cond_20
    invoke-virtual {v1}, Lvd/e;->readByte()B

    move-result v0

    and-int/lit16 v0, v0, 0xff

    return v0

    :cond_27
    new-instance v0, Ljava/io/IOException;

    const-string v1, "closed"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final read([BII)I
    .registers 13

    iget-object v0, p0, Lvd/c0$a;->a:Lvd/c0;

    iget-object v1, v0, Lvd/c0;->b:Lvd/e;

    iget-boolean v2, v0, Lvd/c0;->c:Z

    if-nez v2, :cond_2c

    array-length v2, p1

    int-to-long v3, v2

    int-to-long v5, p2

    int-to-long v7, p3

    invoke-static/range {v3 .. v8}, Lvd/b;->b(JJJ)V

    iget-wide v2, v1, Lvd/e;->b:J

    const-wide/16 v4, 0x0

    cmp-long v6, v2, v4

    if-nez v6, :cond_27

    iget-object v0, v0, Lvd/c0;->a:Lvd/i0;

    const-wide/16 v2, 0x2000

    invoke-interface {v0, v1, v2, v3}, Lvd/i0;->read(Lvd/e;J)J

    move-result-wide v2

    const-wide/16 v4, -0x1

    cmp-long v0, v2, v4

    if-nez v0, :cond_27

    const/4 p1, -0x1

    return p1

    :cond_27
    invoke-virtual {v1, p1, p2, p3}, Lvd/e;->read([BII)I

    move-result p1

    return p1

    :cond_2c
    new-instance p1, Ljava/io/IOException;

    const-string p2, "closed"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final toString()Ljava/lang/String;
    .registers 3

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lvd/c0$a;->a:Lvd/c0;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ".inputStream()"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
