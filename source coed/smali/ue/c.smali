###### Class ue.c (ue.c)
.class public final Lue/c;
.super Lue/a;


# instance fields
.field public final f:Lre/c;


# direct methods
.method public constructor <init>()V
    .registers 2

    new-instance v0, Lqe/f;

    invoke-direct {v0}, Lqe/f;-><init>()V

    invoke-direct {p0, v0}, Lue/a;-><init>(Lqe/b0;)V

    :try_start_8
    new-instance v0, Lre/e;

    invoke-direct {v0}, Lre/e;-><init>()V

    iput-object v0, p0, Lue/c;->f:Lre/c;
    :try_end_f
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_8 .. :try_end_f} :catch_10

    return-void

    :catch_10
    new-instance v0, Lre/a;

    invoke-direct {v0}, Lre/a;-><init>()V

    iput-object v0, p0, Lue/c;->f:Lre/c;

    return-void
.end method


# virtual methods
.method public final a(JJ)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lqe/b0;
        }
    .end annotation

    invoke-super {p0, p1, p2, p3, p4}, Lue/a;->a(JJ)V

    const/16 v0, 0x10

    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Ljava/nio/ByteBuffer;->putLong(J)Ljava/nio/ByteBuffer;

    invoke-virtual {v0, p3, p4}, Ljava/nio/ByteBuffer;->putLong(J)Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object p1

    iget-object p2, p0, Lue/c;->f:Lre/c;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 p3, 0x0

    array-length p4, p1

    invoke-virtual {p2, p1, p3, p4}, Lre/c;->c([BII)V

    return-void
.end method

.method public final b(Ljava/io/InputStream;)V
    .registers 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    new-instance v0, Ljava/util/zip/CRC32;

    invoke-direct {v0}, Ljava/util/zip/CRC32;-><init>()V

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/zip/CRC32;->update(I)V

    new-instance v2, Ljava/util/zip/CheckedInputStream;

    invoke-direct {v2, p1, v0}, Ljava/util/zip/CheckedInputStream;-><init>(Ljava/io/InputStream;Ljava/util/zip/Checksum;)V

    invoke-static {v2}, Lse/a;->t(Ljava/io/InputStream;)J

    move-result-wide v3

    iget-wide v5, p0, Lue/a;->e:J

    cmp-long p1, v3, v5

    if-nez p1, :cond_d5

    new-instance p1, Lue/c;

    invoke-direct {p1}, Lue/c;-><init>()V

    const-wide/16 v3, 0x0

    :goto_1f
    iget-wide v5, p0, Lue/a;->e:J

    const-string v7, "XZ Index is corrupt"

    cmp-long v8, v3, v5

    if-gez v8, :cond_5a

    invoke-static {v2}, Lse/a;->t(Ljava/io/InputStream;)J

    move-result-wide v5

    invoke-static {v2}, Lse/a;->t(Ljava/io/InputStream;)J

    move-result-wide v8

    :try_start_2f
    invoke-virtual {p1, v5, v6, v8, v9}, Lue/c;->a(JJ)V
    :try_end_32
    .catch Lqe/b0; {:try_start_2f .. :try_end_32} :catch_54

    iget-wide v5, p1, Lue/a;->b:J

    iget-wide v8, p0, Lue/a;->b:J

    cmp-long v10, v5, v8

    if-gtz v10, :cond_4e

    iget-wide v5, p1, Lue/a;->c:J

    iget-wide v8, p0, Lue/a;->c:J

    cmp-long v10, v5, v8

    if-gtz v10, :cond_4e

    iget-wide v5, p1, Lue/a;->d:J

    iget-wide v8, p0, Lue/a;->d:J

    cmp-long v10, v5, v8

    if-gtz v10, :cond_4e

    const-wide/16 v5, 0x1

    add-long/2addr v3, v5

    goto :goto_1f

    :cond_4e
    new-instance p1, Lqe/f;

    invoke-direct {p1, v7}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :catch_54
    new-instance p1, Lqe/f;

    invoke-direct {p1, v7}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_5a
    iget-wide v3, p1, Lue/a;->b:J

    iget-wide v5, p0, Lue/a;->b:J

    cmp-long v8, v3, v5

    if-nez v8, :cond_cf

    iget-wide v3, p1, Lue/a;->c:J

    iget-wide v5, p0, Lue/a;->c:J

    cmp-long v8, v3, v5

    if-nez v8, :cond_cf

    iget-wide v3, p1, Lue/a;->d:J

    iget-wide v5, p0, Lue/a;->d:J

    cmp-long v8, v3, v5

    if-nez v8, :cond_cf

    iget-object p1, p1, Lue/c;->f:Lre/c;

    invoke-virtual {p1}, Lre/c;->a()[B

    move-result-object p1

    iget-object v3, p0, Lue/c;->f:Lre/c;

    invoke-virtual {v3}, Lre/c;->a()[B

    move-result-object v3

    invoke-static {p1, v3}, Ljava/util/Arrays;->equals([B[B)Z

    move-result p1

    if-eqz p1, :cond_cf

    new-instance p1, Ljava/io/DataInputStream;

    invoke-direct {p1, v2}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V

    iget-wide v2, p0, Lue/a;->e:J

    invoke-static {v2, v3}, La8/d;->n(J)I

    move-result v2

    add-int/lit8 v2, v2, 0x1

    int-to-long v2, v2

    iget-wide v4, p0, Lue/a;->d:J

    add-long/2addr v2, v4

    const-wide/16 v4, 0x4

    add-long/2addr v2, v4

    sub-long/2addr v4, v2

    const-wide/16 v2, 0x3

    and-long/2addr v2, v4

    long-to-int v3, v2

    :goto_9d
    if-lez v3, :cond_ae

    invoke-virtual {p1}, Ljava/io/DataInputStream;->readUnsignedByte()I

    move-result v2

    if-nez v2, :cond_a8

    add-int/lit8 v3, v3, -0x1

    goto :goto_9d

    :cond_a8
    new-instance p1, Lqe/f;

    invoke-direct {p1, v7}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_ae
    invoke-virtual {v0}, Ljava/util/zip/CRC32;->getValue()J

    move-result-wide v2

    :goto_b2
    const/4 v0, 0x4

    if-ge v1, v0, :cond_ce

    mul-int/lit8 v0, v1, 0x8

    ushr-long v4, v2, v0

    const-wide/16 v8, 0xff

    and-long/2addr v4, v8

    invoke-virtual {p1}, Ljava/io/DataInputStream;->readUnsignedByte()I

    move-result v0

    int-to-long v8, v0

    cmp-long v0, v4, v8

    if-nez v0, :cond_c8

    add-int/lit8 v1, v1, 0x1

    goto :goto_b2

    :cond_c8
    new-instance p1, Lqe/f;

    invoke-direct {p1, v7}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_ce
    return-void

    :cond_cf
    new-instance p1, Lqe/f;

    invoke-direct {p1, v7}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_d5
    new-instance p1, Lqe/f;

    const-string v0, "XZ Block Header or the start of XZ Index is corrupt"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
