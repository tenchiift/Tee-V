###### Class qe.w (qe.w)
.class public final Lqe/w;
.super Ljava/io/InputStream;


# instance fields
.field public a:Ljava/io/InputStream;

.field public final b:Lqe/a;

.field public final c:I

.field public final d:Lse/c;

.field public final e:Lre/c;

.field public final f:Z

.field public g:Lqe/d;

.field public final h:Lue/c;

.field public i:Z

.field public j:Ljava/io/IOException;

.field public final k:[B


# direct methods
.method public constructor <init>(Ljava/io/InputStream;IZ[BLqe/a;)V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-direct {p0}, Ljava/io/InputStream;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lqe/w;->g:Lqe/d;

    new-instance v1, Lue/c;

    invoke-direct {v1}, Lue/c;-><init>()V

    iput-object v1, p0, Lqe/w;->h:Lue/c;

    const/4 v1, 0x0

    iput-boolean v1, p0, Lqe/w;->i:Z

    iput-object v0, p0, Lqe/w;->j:Ljava/io/IOException;

    const/4 v0, 0x1

    new-array v0, v0, [B

    iput-object v0, p0, Lqe/w;->k:[B

    iput-object p5, p0, Lqe/w;->b:Lqe/a;

    iput-object p1, p0, Lqe/w;->a:Ljava/io/InputStream;

    iput p2, p0, Lqe/w;->c:I

    iput-boolean p3, p0, Lqe/w;->f:Z

    :goto_1f
    const/4 p1, 0x6

    if-ge v1, p1, :cond_35

    aget-byte p1, p4, v1

    sget-object p2, Lqe/z;->a:[B

    aget-byte p2, p2, v1

    if-ne p1, p2, :cond_2d

    add-int/lit8 v1, v1, 0x1

    goto :goto_1f

    :cond_2d
    new-instance p1, Lqe/a0;

    const-string p2, "Input is not in the XZ format"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_35
    const/4 p2, 0x2

    const/16 p3, 0x8

    invoke-static {p1, p2, p4, p3}, Lse/a;->u(II[BI)Z

    move-result p2

    if-eqz p2, :cond_55

    :try_start_3e
    invoke-static {p1, p4}, Lse/a;->s(I[B)Lse/c;

    move-result-object p1
    :try_end_42
    .catch Lqe/y; {:try_start_3e .. :try_end_42} :catch_4d

    iput-object p1, p0, Lqe/w;->d:Lse/c;

    iget p1, p1, Lse/c;->a:I

    invoke-static {p1}, Lre/c;->b(I)Lre/c;

    move-result-object p1

    iput-object p1, p0, Lqe/w;->e:Lre/c;

    return-void

    :catch_4d
    new-instance p1, Lqe/y;

    const-string p2, "Unsupported options in XZ Stream Header"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_55
    new-instance p1, Lqe/f;

    const-string p2, "XZ Stream Header is corrupt"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method


# virtual methods
.method public final a(Z)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lqe/w;->a:Ljava/io/InputStream;

    if-eqz v0, :cond_1c

    iget-object v0, p0, Lqe/w;->g:Lqe/d;

    const/4 v1, 0x0

    if-eqz v0, :cond_e

    invoke-virtual {v0}, Lqe/d;->close()V

    iput-object v1, p0, Lqe/w;->g:Lqe/d;

    :cond_e
    if-eqz p1, :cond_1a

    :try_start_10
    iget-object p1, p0, Lqe/w;->a:Ljava/io/InputStream;

    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_15
    .catchall {:try_start_10 .. :try_end_15} :catchall_16

    goto :goto_1a

    :catchall_16
    move-exception p1

    iput-object v1, p0, Lqe/w;->a:Ljava/io/InputStream;

    throw p1

    :cond_1a
    :goto_1a
    iput-object v1, p0, Lqe/w;->a:Ljava/io/InputStream;

    :cond_1c
    return-void
.end method

.method public final available()I
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lqe/w;->a:Ljava/io/InputStream;

    if-eqz v0, :cond_16

    iget-object v0, p0, Lqe/w;->j:Ljava/io/IOException;

    if-nez v0, :cond_15

    iget-object v0, p0, Lqe/w;->g:Lqe/d;

    if-nez v0, :cond_e

    const/4 v0, 0x0

    return v0

    :cond_e
    iget-object v0, v0, Lqe/d;->c:Ljava/io/InputStream;

    invoke-virtual {v0}, Ljava/io/InputStream;->available()I

    move-result v0

    return v0

    :cond_15
    throw v0

    :cond_16
    new-instance v0, Lqe/b0;

    const-string v1, "Stream closed"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final b()V
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/16 v0, 0xc

    new-array v0, v0, [B

    new-instance v1, Ljava/io/DataInputStream;

    iget-object v2, p0, Lqe/w;->a:Ljava/io/InputStream;

    invoke-direct {v1, v2}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V

    invoke-virtual {v1, v0}, Ljava/io/DataInputStream;->readFully([B)V

    const/16 v1, 0xa

    aget-byte v1, v0, v1

    sget-object v2, Lqe/z;->b:[B

    const/4 v3, 0x0

    aget-byte v4, v2, v3

    const-string v5, "XZ Stream Footer is corrupt"

    if-ne v1, v4, :cond_8d

    const/16 v1, 0xb

    aget-byte v1, v0, v1

    const/4 v4, 0x1

    aget-byte v2, v2, v4

    if-ne v1, v2, :cond_8d

    const/4 v1, 0x6

    const/4 v2, 0x4

    invoke-static {v2, v1, v0, v3}, Lse/a;->u(II[BI)Z

    move-result v1

    if-eqz v1, :cond_87

    const/16 v1, 0x8

    :try_start_2e
    invoke-static {v1, v0}, Lse/a;->s(I[B)Lse/c;

    move-result-object v1
    :try_end_32
    .catch Lqe/y; {:try_start_2e .. :try_end_32} :catch_7f

    const-wide/16 v5, 0x0

    iput-wide v5, v1, Lse/c;->b:J

    :goto_36
    if-ge v3, v2, :cond_4a

    iget-wide v5, v1, Lse/c;->b:J

    add-int/lit8 v7, v3, 0x4

    aget-byte v7, v0, v7

    and-int/lit16 v7, v7, 0xff

    mul-int/lit8 v8, v3, 0x8

    shl-int/2addr v7, v8

    int-to-long v7, v7

    or-long/2addr v5, v7

    iput-wide v5, v1, Lse/c;->b:J

    add-int/lit8 v3, v3, 0x1

    goto :goto_36

    :cond_4a
    iget-wide v2, v1, Lse/c;->b:J

    const-wide/16 v5, 0x1

    add-long/2addr v2, v5

    const-wide/16 v5, 0x4

    mul-long v2, v2, v5

    iput-wide v2, v1, Lse/c;->b:J

    iget-object v0, p0, Lqe/w;->d:Lse/c;

    iget v0, v0, Lse/c;->a:I

    iget v2, v1, Lse/c;->a:I

    if-ne v0, v2, :cond_77

    iget-object v0, p0, Lqe/w;->h:Lue/c;

    iget-wide v2, v0, Lue/a;->e:J

    invoke-static {v2, v3}, La8/d;->n(J)I

    move-result v2

    add-int/2addr v2, v4

    int-to-long v2, v2

    iget-wide v4, v0, Lue/a;->d:J

    add-long/2addr v2, v4

    const-wide/16 v4, 0x7

    add-long/2addr v2, v4

    const-wide/16 v4, -0x4

    and-long/2addr v2, v4

    iget-wide v0, v1, Lse/c;->b:J

    cmp-long v4, v2, v0

    if-nez v4, :cond_77

    return-void

    :cond_77
    new-instance v0, Lqe/f;

    const-string v1, "XZ Stream Footer does not match Stream Header"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :catch_7f
    new-instance v0, Lqe/y;

    const-string v1, "Unsupported options in XZ Stream Footer"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_87
    new-instance v0, Lqe/f;

    invoke-direct {v0, v5}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_8d
    new-instance v0, Lqe/f;

    invoke-direct {v0, v5}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final close()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lqe/w;->a(Z)V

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

    iget-object v1, p0, Lqe/w;->k:[B

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2, v0}, Lqe/w;->read([BII)I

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

    if-ltz p2, :cond_81

    if-ltz p3, :cond_81

    add-int v0, p2, p3

    if-ltz v0, :cond_81

    array-length v1, p1

    if-gt v0, v1, :cond_81

    const/4 v0, 0x0

    if-nez p3, :cond_f

    return v0

    :cond_f
    iget-object v1, p0, Lqe/w;->a:Ljava/io/InputStream;

    if-eqz v1, :cond_79

    iget-object v1, p0, Lqe/w;->j:Ljava/io/IOException;

    if-nez v1, :cond_78

    iget-boolean v1, p0, Lqe/w;->i:Z

    const/4 v2, -0x1

    if-eqz v1, :cond_1d

    return v2

    :cond_1d
    const/4 v1, 0x0

    :cond_1e
    :goto_1e
    if-lez p3, :cond_77

    :try_start_20
    iget-object v0, p0, Lqe/w;->g:Lqe/d;
    :try_end_22
    .catch Ljava/io/IOException; {:try_start_20 .. :try_end_22} :catch_38

    iget-object v3, p0, Lqe/w;->h:Lue/c;

    if-nez v0, :cond_4a

    :try_start_26
    new-instance v4, Lqe/d;

    iget-object v5, p0, Lqe/w;->a:Ljava/io/InputStream;

    iget-object v6, p0, Lqe/w;->e:Lre/c;

    iget-boolean v7, p0, Lqe/w;->f:Z

    iget v8, p0, Lqe/w;->c:I

    iget-object v9, p0, Lqe/w;->b:Lqe/a;

    invoke-direct/range {v4 .. v9}, Lqe/d;-><init>(Ljava/io/InputStream;Lre/c;ZILqe/a;)V

    iput-object v4, p0, Lqe/w;->g:Lqe/d;
    :try_end_37
    .catch Lqe/n; {:try_start_26 .. :try_end_37} :catch_3b
    .catch Ljava/io/IOException; {:try_start_26 .. :try_end_37} :catch_38

    goto :goto_4a

    :catch_38
    move-exception v0

    move-object p1, v0

    goto :goto_71

    :catch_3b
    :try_start_3b
    iget-object p1, p0, Lqe/w;->a:Ljava/io/InputStream;

    invoke-virtual {v3, p1}, Lue/c;->b(Ljava/io/InputStream;)V

    invoke-virtual {p0}, Lqe/w;->b()V

    const/4 p1, 0x1

    iput-boolean p1, p0, Lqe/w;->i:Z

    if-lez v1, :cond_49

    move v2, v1

    :cond_49
    return v2

    :cond_4a
    :goto_4a
    iget-object v0, p0, Lqe/w;->g:Lqe/d;

    invoke-virtual {v0, p1, p2, p3}, Lqe/d;->read([BII)I

    move-result v0

    if-lez v0, :cond_56

    add-int/2addr v1, v0

    add-int/2addr p2, v0

    sub-int/2addr p3, v0

    goto :goto_1e

    :cond_56
    if-ne v0, v2, :cond_1e

    iget-object v0, p0, Lqe/w;->g:Lqe/d;

    iget v4, v0, Lqe/d;->i:I

    int-to-long v4, v4

    iget-object v6, v0, Lqe/d;->b:Lqe/g;

    iget-wide v6, v6, Lqe/g;->a:J

    add-long/2addr v4, v6

    iget-object v6, v0, Lqe/d;->d:Lre/c;

    iget v6, v6, Lre/c;->a:I

    int-to-long v6, v6

    add-long/2addr v4, v6

    iget-wide v6, v0, Lqe/d;->j:J

    invoke-virtual {v3, v4, v5, v6, v7}, Lue/c;->a(JJ)V

    const/4 v0, 0x0

    iput-object v0, p0, Lqe/w;->g:Lqe/d;
    :try_end_70
    .catch Ljava/io/IOException; {:try_start_3b .. :try_end_70} :catch_38

    goto :goto_1e

    :goto_71
    iput-object p1, p0, Lqe/w;->j:Ljava/io/IOException;

    if-eqz v1, :cond_76

    goto :goto_77

    :cond_76
    throw p1

    :cond_77
    :goto_77
    return v1

    :cond_78
    throw v1

    :cond_79
    new-instance p1, Lqe/b0;

    const-string p2, "Stream closed"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_81
    new-instance p1, Ljava/lang/IndexOutOfBoundsException;

    invoke-direct {p1}, Ljava/lang/IndexOutOfBoundsException;-><init>()V

    throw p1
.end method
