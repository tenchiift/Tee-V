###### Class qe.d (qe.d)
.class public final Lqe/d;
.super Ljava/io/InputStream;


# instance fields
.field public final a:Ljava/io/DataInputStream;

.field public final b:Lqe/g;

.field public c:Ljava/io/InputStream;

.field public final d:Lre/c;

.field public final e:Z

.field public final f:J

.field public final g:J

.field public final h:J

.field public final i:I

.field public j:J

.field public k:Z

.field public final l:[B


# direct methods
.method public constructor <init>(Ljava/io/InputStream;Lre/c;ZILqe/a;)V
    .registers 27
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lqe/n;
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move/from16 v3, p4

    invoke-direct {v0}, Ljava/io/InputStream;-><init>()V

    const-wide/16 v4, -0x1

    iput-wide v4, v0, Lqe/d;->f:J

    iput-wide v4, v0, Lqe/d;->g:J

    const-wide/16 v4, 0x0

    iput-wide v4, v0, Lqe/d;->j:J

    const/4 v6, 0x0

    iput-boolean v6, v0, Lqe/d;->k:Z

    const/4 v7, 0x1

    new-array v8, v7, [B

    iput-object v8, v0, Lqe/d;->l:[B

    iput-object v2, v0, Lqe/d;->d:Lre/c;

    move/from16 v8, p3

    iput-boolean v8, v0, Lqe/d;->e:Z

    new-instance v8, Ljava/io/DataInputStream;

    invoke-direct {v8, v1}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V

    iput-object v8, v0, Lqe/d;->a:Ljava/io/DataInputStream;

    invoke-virtual {v8}, Ljava/io/DataInputStream;->readUnsignedByte()I

    move-result v9

    if-eqz v9, :cond_1a8

    add-int/lit8 v10, v9, 0x1

    mul-int/lit8 v10, v10, 0x4

    iput v10, v0, Lqe/d;->i:I

    new-array v11, v10, [B

    int-to-byte v9, v9

    aput-byte v9, v11, v6

    add-int/lit8 v9, v10, -0x1

    invoke-virtual {v8, v11, v7, v9}, Ljava/io/DataInputStream;->readFully([BII)V

    add-int/lit8 v8, v10, -0x4

    invoke-static {v6, v8, v11, v8}, Lse/a;->u(II[BI)Z

    move-result v8

    const-string v9, "XZ Block Header is corrupt"

    if-eqz v8, :cond_1a2

    aget-byte v8, v11, v7

    and-int/lit8 v12, v8, 0x3c

    const-string v13, "Unsupported options in XZ Block Header"

    if-nez v12, :cond_19c

    and-int/lit8 v8, v8, 0x3

    add-int/lit8 v12, v8, 0x1

    new-array v14, v12, [J

    new-array v15, v12, [[B

    move-wide/from16 v16, v4

    new-instance v4, Ljava/io/ByteArrayInputStream;

    add-int/lit8 v5, v10, -0x6

    const/16 v18, 0x0

    const/4 v6, 0x2

    invoke-direct {v4, v11, v6, v5}, Ljava/io/ByteArrayInputStream;-><init>([BII)V

    const/16 p3, 0x2

    const/4 v5, 0x1

    int-to-long v6, v10

    const-wide v19, 0x7ffffffffffffffcL

    sub-long v19, v19, v6

    :try_start_71
    iget v2, v2, Lre/c;->a:I

    int-to-long v6, v2

    sub-long v6, v19, v6

    iput-wide v6, v0, Lqe/d;->h:J

    aget-byte v2, v11, v5

    and-int/lit8 v2, v2, 0x40

    if-eqz v2, :cond_98

    move-wide/from16 v19, v6

    const/4 v2, 0x1

    invoke-static {v4}, Lse/a;->t(Ljava/io/InputStream;)J

    move-result-wide v5

    iput-wide v5, v0, Lqe/d;->g:J

    cmp-long v7, v5, v16

    if-eqz v7, :cond_92

    cmp-long v7, v5, v19

    if-gtz v7, :cond_92

    iput-wide v5, v0, Lqe/d;->h:J

    goto :goto_99

    :cond_92
    new-instance v1, Lqe/f;

    invoke-direct {v1}, Lqe/f;-><init>()V

    throw v1

    :cond_98
    const/4 v2, 0x1

    :goto_99
    aget-byte v5, v11, v2

    and-int/lit16 v5, v5, 0x80

    if-eqz v5, :cond_a5

    invoke-static {v4}, Lse/a;->t(Ljava/io/InputStream;)J

    move-result-wide v5

    iput-wide v5, v0, Lqe/d;->f:J

    :cond_a5
    const/4 v5, 0x0

    :goto_a6
    if-ge v5, v12, :cond_cc

    invoke-static {v4}, Lse/a;->t(Ljava/io/InputStream;)J

    move-result-wide v6

    aput-wide v6, v14, v5

    invoke-static {v4}, Lse/a;->t(Ljava/io/InputStream;)J

    move-result-wide v6

    invoke-virtual {v4}, Ljava/io/ByteArrayInputStream;->available()I

    move-result v10

    int-to-long v10, v10

    cmp-long v16, v6, v10

    if-gtz v16, :cond_c6

    long-to-int v7, v6

    new-array v6, v7, [B

    aput-object v6, v15, v5

    invoke-virtual {v4, v6}, Ljava/io/InputStream;->read([B)I

    add-int/lit8 v5, v5, 0x1

    goto :goto_a6

    :cond_c6
    new-instance v1, Lqe/f;

    invoke-direct {v1}, Lqe/f;-><init>()V

    throw v1
    :try_end_cc
    .catch Ljava/io/IOException; {:try_start_71 .. :try_end_cc} :catch_196

    :cond_cc
    invoke-virtual {v4}, Ljava/io/ByteArrayInputStream;->available()I

    move-result v5

    :goto_d0
    if-lez v5, :cond_e1

    invoke-virtual {v4}, Ljava/io/ByteArrayInputStream;->read()I

    move-result v6

    if-nez v6, :cond_db

    add-int/lit8 v5, v5, -0x1

    goto :goto_d0

    :cond_db
    new-instance v1, Lqe/y;

    invoke-direct {v1, v13}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_e1
    new-array v4, v12, [Lqe/l;

    const/4 v5, 0x0

    :goto_e4
    if-ge v5, v12, :cond_155

    aget-wide v6, v14, v5

    const-wide/16 v9, 0x21

    cmp-long v11, v6, v9

    if-nez v11, :cond_117

    new-instance v6, Lqe/o;

    aget-object v7, v15, v5

    invoke-direct {v6}, Ljava/lang/Object;-><init>()V

    array-length v9, v7

    if-ne v9, v2, :cond_10f

    aget-byte v7, v7, v18

    and-int/lit16 v9, v7, 0xff

    const/16 v10, 0x25

    if-gt v9, v10, :cond_10f

    and-int/lit8 v9, v7, 0x1

    or-int/lit8 v9, v9, 0x2

    ushr-int/lit8 v7, v7, 0x1

    add-int/lit8 v7, v7, 0xb

    shl-int v7, v9, v7

    iput v7, v6, Lqe/o;->a:I

    aput-object v6, v4, v5

    goto :goto_13c

    :cond_10f
    new-instance v1, Lqe/y;

    const-string v2, "Unsupported LZMA2 properties"

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_117
    const-wide/16 v9, 0x3

    cmp-long v11, v6, v9

    if-nez v11, :cond_127

    new-instance v6, Lqe/i;

    aget-object v7, v15, v5

    invoke-direct {v6, v7}, Lqe/i;-><init>([B)V

    aput-object v6, v4, v5

    goto :goto_13c

    :cond_127
    const-wide/16 v9, 0x4

    cmp-long v11, v6, v9

    if-ltz v11, :cond_13f

    const-wide/16 v9, 0xb

    cmp-long v11, v6, v9

    if-gtz v11, :cond_13f

    new-instance v9, Lqe/b;

    aget-object v10, v15, v5

    invoke-direct {v9, v6, v7, v10}, Lqe/b;-><init>(J[B)V

    aput-object v9, v4, v5

    :goto_13c
    add-int/lit8 v5, v5, 0x1

    goto :goto_e4

    :cond_13f
    new-instance v1, Lqe/y;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Unknown Filter ID "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    aget-wide v3, v14, v5

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_155
    invoke-static {v4}, Lqe/u;->a([Lqe/k;)V

    if-ltz v3, :cond_17b

    const/4 v2, 0x0

    const/4 v6, 0x0

    :goto_15c
    if-ge v6, v12, :cond_168

    aget-object v5, v4, v6

    invoke-interface {v5}, Lqe/l;->b()I

    move-result v5

    add-int/2addr v2, v5

    add-int/lit8 v6, v6, 0x1

    goto :goto_15c

    :cond_168
    if-gt v2, v3, :cond_16b

    goto :goto_17b

    :cond_16b
    new-instance v1, Lqe/t;

    const-string v4, " KiB of memory would be needed; limit was "

    const-string v5, " KiB"

    const-string v6, ""

    invoke-static {v6, v2, v4, v3, v5}, Landroidx/mediarouter/media/x;->c(Ljava/lang/String;ILjava/lang/String;ILjava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_17b
    :goto_17b
    new-instance v2, Lqe/g;

    invoke-direct {v2, v1}, Lqe/g;-><init>(Ljava/io/InputStream;)V

    iput-object v2, v0, Lqe/d;->b:Lqe/g;

    iput-object v2, v0, Lqe/d;->c:Ljava/io/InputStream;

    :goto_184
    if-ltz v8, :cond_195

    aget-object v1, v4, v8

    iget-object v2, v0, Lqe/d;->c:Ljava/io/InputStream;

    move-object/from16 v3, p5

    invoke-interface {v1, v2, v3}, Lqe/l;->d(Ljava/io/InputStream;Lqe/a;)Ljava/io/InputStream;

    move-result-object v1

    iput-object v1, v0, Lqe/d;->c:Ljava/io/InputStream;

    add-int/lit8 v8, v8, -0x1

    goto :goto_184

    :cond_195
    return-void

    :catch_196
    new-instance v1, Lqe/f;

    invoke-direct {v1, v9}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_19c
    new-instance v1, Lqe/y;

    invoke-direct {v1, v13}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_1a2
    new-instance v1, Lqe/f;

    invoke-direct {v1, v9}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_1a8
    new-instance v1, Lqe/n;

    invoke-direct {v1}, Ljava/lang/Exception;-><init>()V

    throw v1
.end method


# virtual methods
.method public final a()V
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lqe/d;->b:Lqe/g;

    iget-wide v0, v0, Lqe/g;->a:J

    iget-wide v2, p0, Lqe/d;->g:J

    const-wide/16 v4, -0x1

    cmp-long v6, v2, v4

    if-eqz v6, :cond_10

    cmp-long v6, v2, v0

    if-nez v6, :cond_1d

    :cond_10
    iget-wide v2, p0, Lqe/d;->f:J

    cmp-long v6, v2, v4

    if-eqz v6, :cond_23

    iget-wide v4, p0, Lqe/d;->j:J

    cmp-long v6, v2, v4

    if-nez v6, :cond_1d

    goto :goto_23

    :cond_1d
    new-instance v0, Lqe/f;

    invoke-direct {v0}, Lqe/f;-><init>()V

    throw v0

    :cond_23
    :goto_23
    const-wide/16 v2, 0x1

    add-long/2addr v2, v0

    const-wide/16 v4, 0x3

    and-long/2addr v0, v4

    const-wide/16 v4, 0x0

    iget-object v6, p0, Lqe/d;->a:Ljava/io/DataInputStream;

    cmp-long v7, v0, v4

    if-eqz v7, :cond_3f

    invoke-virtual {v6}, Ljava/io/DataInputStream;->readUnsignedByte()I

    move-result v0

    if-nez v0, :cond_39

    move-wide v0, v2

    goto :goto_23

    :cond_39
    new-instance v0, Lqe/f;

    invoke-direct {v0}, Lqe/f;-><init>()V

    throw v0

    :cond_3f
    iget-object v0, p0, Lqe/d;->d:Lre/c;

    iget v1, v0, Lre/c;->a:I

    new-array v1, v1, [B

    invoke-virtual {v6, v1}, Ljava/io/DataInputStream;->readFully([B)V

    iget-boolean v2, p0, Lqe/d;->e:Z

    if-eqz v2, :cond_6c

    invoke-virtual {v0}, Lre/c;->a()[B

    move-result-object v2

    invoke-static {v2, v1}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v1

    if-eqz v1, :cond_57

    goto :goto_6c

    :cond_57
    new-instance v1, Lqe/f;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Integrity check ("

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, v0, Lre/c;->b:Ljava/lang/String;

    const-string v3, ") does not match"

    invoke-static {v2, v0, v3}, La0/a;->c(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_6c
    :goto_6c
    return-void
.end method

.method public final available()I
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lqe/d;->c:Ljava/io/InputStream;

    invoke-virtual {v0}, Ljava/io/InputStream;->available()I

    move-result v0

    return v0
.end method

.method public final close()V
    .registers 2

    :try_start_0
    iget-object v0, p0, Lqe/d;->c:Ljava/io/InputStream;

    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_5} :catch_5

    :catch_5
    const/4 v0, 0x0

    iput-object v0, p0, Lqe/d;->c:Ljava/io/InputStream;

    return-void
.end method

.method public final read()I
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x1

    iget-object v1, p0, Lqe/d;->l:[B

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2, v0}, Lqe/d;->read([BII)I

    move-result v0

    const/4 v3, -0x1

    if-ne v0, v3, :cond_c

    return v3

    :cond_c
    aget-byte v0, v1, v2

    and-int/lit16 v0, v0, 0xff

    return v0
.end method

.method public final read([BII)I
    .registers 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-boolean v0, p0, Lqe/d;->k:Z

    const/4 v1, -0x1

    if-eqz v0, :cond_6

    return v1

    :cond_6
    iget-object v0, p0, Lqe/d;->c:Ljava/io/InputStream;

    invoke-virtual {v0, p1, p2, p3}, Ljava/io/InputStream;->read([BII)I

    move-result v0

    const/4 v2, 0x1

    if-lez v0, :cond_5e

    iget-boolean v3, p0, Lqe/d;->e:Z

    if-eqz v3, :cond_18

    iget-object v3, p0, Lqe/d;->d:Lre/c;

    invoke-virtual {v3, p1, p2, v0}, Lre/c;->c([BII)V

    :cond_18
    iget-wide p1, p0, Lqe/d;->j:J

    int-to-long v3, v0

    add-long/2addr p1, v3

    iput-wide p1, p0, Lqe/d;->j:J

    iget-object v3, p0, Lqe/d;->b:Lqe/g;

    iget-wide v3, v3, Lqe/g;->a:J

    const-wide/16 v5, 0x0

    cmp-long v7, v3, v5

    if-ltz v7, :cond_58

    iget-wide v7, p0, Lqe/d;->h:J

    cmp-long v9, v3, v7

    if-gtz v9, :cond_58

    cmp-long v3, p1, v5

    if-ltz v3, :cond_58

    const-wide/16 v3, -0x1

    iget-wide v5, p0, Lqe/d;->f:J

    cmp-long v7, v5, v3

    if-eqz v7, :cond_3e

    cmp-long v3, p1, v5

    if-gtz v3, :cond_58

    :cond_3e
    if-lt v0, p3, :cond_44

    cmp-long p3, p1, v5

    if-nez p3, :cond_65

    :cond_44
    iget-object p1, p0, Lqe/d;->c:Ljava/io/InputStream;

    invoke-virtual {p1}, Ljava/io/InputStream;->read()I

    move-result p1

    if-ne p1, v1, :cond_52

    invoke-virtual {p0}, Lqe/d;->a()V

    iput-boolean v2, p0, Lqe/d;->k:Z

    return v0

    :cond_52
    new-instance p1, Lqe/f;

    invoke-direct {p1}, Lqe/f;-><init>()V

    throw p1

    :cond_58
    new-instance p1, Lqe/f;

    invoke-direct {p1}, Lqe/f;-><init>()V

    throw p1

    :cond_5e
    if-ne v0, v1, :cond_65

    invoke-virtual {p0}, Lqe/d;->a()V

    iput-boolean v2, p0, Lqe/d;->k:Z

    :cond_65
    return v0
.end method
