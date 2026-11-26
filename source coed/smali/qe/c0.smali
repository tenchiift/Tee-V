###### Class qe.c0 (qe.c0)
.class public final Lqe/c0;
.super Ljava/io/InputStream;


# instance fields
.field public final a:Lqe/a;

.field public final b:I

.field public c:Ljava/io/InputStream;

.field public d:Lqe/w;

.field public final e:Z

.field public f:Z

.field public g:Ljava/io/IOException;

.field public final h:[B


# direct methods
.method public constructor <init>(Ljava/io/InputStream;)V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    sget-object v5, Lqe/a;->a:Lqe/a;

    invoke-direct {p0}, Ljava/io/InputStream;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lqe/c0;->f:Z

    const/4 v0, 0x0

    iput-object v0, p0, Lqe/c0;->g:Ljava/io/IOException;

    const/4 v0, 0x1

    new-array v0, v0, [B

    iput-object v0, p0, Lqe/c0;->h:[B

    iput-object v5, p0, Lqe/c0;->a:Lqe/a;

    iput-object p1, p0, Lqe/c0;->c:Ljava/io/InputStream;

    const/4 v2, -0x1

    iput v2, p0, Lqe/c0;->b:I

    const/4 v3, 0x1

    iput-boolean v3, p0, Lqe/c0;->e:Z

    new-instance v0, Lqe/w;

    const/16 v1, 0xc

    new-array v4, v1, [B

    new-instance v1, Ljava/io/DataInputStream;

    invoke-direct {v1, p1}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V

    invoke-virtual {v1, v4}, Ljava/io/DataInputStream;->readFully([B)V

    move-object v1, p1

    invoke-direct/range {v0 .. v5}, Lqe/w;-><init>(Ljava/io/InputStream;IZ[BLqe/a;)V

    iput-object v0, p0, Lqe/c0;->d:Lqe/w;

    return-void
.end method


# virtual methods
.method public final a()V
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    new-instance v0, Ljava/io/DataInputStream;

    iget-object v1, p0, Lqe/c0;->c:Ljava/io/InputStream;

    invoke-direct {v0, v1}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V

    const/16 v1, 0xc

    new-array v6, v1, [B

    :cond_b
    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-virtual {v0, v6, v1, v2}, Ljava/io/DataInputStream;->read([BII)I

    move-result v3

    const/4 v4, -0x1

    if-ne v3, v4, :cond_17

    iput-boolean v2, p0, Lqe/c0;->f:Z

    return-void

    :cond_17
    const/4 v3, 0x3

    invoke-virtual {v0, v6, v2, v3}, Ljava/io/DataInputStream;->readFully([BII)V

    aget-byte v1, v6, v1

    if-nez v1, :cond_2c

    aget-byte v1, v6, v2

    if-nez v1, :cond_2c

    const/4 v1, 0x2

    aget-byte v1, v6, v1

    if-nez v1, :cond_2c

    aget-byte v1, v6, v3

    if-eqz v1, :cond_b

    :cond_2c
    const/4 v1, 0x4

    const/16 v2, 0x8

    invoke-virtual {v0, v6, v1, v2}, Ljava/io/DataInputStream;->readFully([BII)V

    :try_start_32
    new-instance v2, Lqe/w;

    iget-object v3, p0, Lqe/c0;->c:Ljava/io/InputStream;

    iget v4, p0, Lqe/c0;->b:I

    iget-boolean v5, p0, Lqe/c0;->e:Z

    iget-object v7, p0, Lqe/c0;->a:Lqe/a;

    invoke-direct/range {v2 .. v7}, Lqe/w;-><init>(Ljava/io/InputStream;IZ[BLqe/a;)V

    iput-object v2, p0, Lqe/c0;->d:Lqe/w;
    :try_end_41
    .catch Lqe/a0; {:try_start_32 .. :try_end_41} :catch_42

    return-void

    :catch_42
    new-instance v0, Lqe/f;

    const-string v1, "Garbage after a valid XZ Stream"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final available()I
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lqe/c0;->c:Ljava/io/InputStream;

    if-eqz v0, :cond_14

    iget-object v0, p0, Lqe/c0;->g:Ljava/io/IOException;

    if-nez v0, :cond_13

    iget-object v0, p0, Lqe/c0;->d:Lqe/w;

    if-nez v0, :cond_e

    const/4 v0, 0x0

    return v0

    :cond_e
    invoke-virtual {v0}, Lqe/w;->available()I

    move-result v0

    return v0

    :cond_13
    throw v0

    :cond_14
    new-instance v0, Lqe/b0;

    const-string v1, "Stream closed"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final close()V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lqe/c0;->c:Ljava/io/InputStream;

    if-eqz v0, :cond_1b

    iget-object v0, p0, Lqe/c0;->d:Lqe/w;

    const/4 v1, 0x0

    if-eqz v0, :cond_f

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Lqe/w;->a(Z)V

    iput-object v1, p0, Lqe/c0;->d:Lqe/w;

    :cond_f
    :try_start_f
    iget-object v0, p0, Lqe/c0;->c:Ljava/io/InputStream;

    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_14
    .catchall {:try_start_f .. :try_end_14} :catchall_17

    iput-object v1, p0, Lqe/c0;->c:Ljava/io/InputStream;

    return-void

    :catchall_17
    move-exception v0

    iput-object v1, p0, Lqe/c0;->c:Ljava/io/InputStream;

    throw v0

    :cond_1b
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

    iget-object v1, p0, Lqe/c0;->h:[B

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2, v0}, Lqe/c0;->read([BII)I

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
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-ltz p2, :cond_51

    if-ltz p3, :cond_51

    add-int v0, p2, p3

    if-ltz v0, :cond_51

    array-length v1, p1

    if-gt v0, v1, :cond_51

    const/4 v0, 0x0

    if-nez p3, :cond_f

    return v0

    :cond_f
    iget-object v1, p0, Lqe/c0;->c:Ljava/io/InputStream;

    if-eqz v1, :cond_49

    iget-object v1, p0, Lqe/c0;->g:Ljava/io/IOException;

    if-nez v1, :cond_48

    iget-boolean v1, p0, Lqe/c0;->f:Z

    const/4 v2, -0x1

    if-eqz v1, :cond_1d

    goto :goto_2c

    :cond_1d
    :goto_1d
    if-lez p3, :cond_47

    :try_start_1f
    iget-object v1, p0, Lqe/c0;->d:Lqe/w;

    if-nez v1, :cond_2f

    invoke-virtual {p0}, Lqe/c0;->a()V

    iget-boolean v1, p0, Lqe/c0;->f:Z

    if-eqz v1, :cond_2f

    if-nez v0, :cond_47

    :goto_2c
    return v2

    :catch_2d
    move-exception p1

    goto :goto_41

    :cond_2f
    iget-object v1, p0, Lqe/c0;->d:Lqe/w;

    invoke-virtual {v1, p1, p2, p3}, Lqe/w;->read([BII)I

    move-result v1

    if-lez v1, :cond_3b

    add-int/2addr v0, v1

    add-int/2addr p2, v1

    sub-int/2addr p3, v1

    goto :goto_1d

    :cond_3b
    if-ne v1, v2, :cond_1d

    const/4 v1, 0x0

    iput-object v1, p0, Lqe/c0;->d:Lqe/w;
    :try_end_40
    .catch Ljava/io/IOException; {:try_start_1f .. :try_end_40} :catch_2d

    goto :goto_1d

    :goto_41
    iput-object p1, p0, Lqe/c0;->g:Ljava/io/IOException;

    if-eqz v0, :cond_46

    goto :goto_47

    :cond_46
    throw p1

    :cond_47
    :goto_47
    return v0

    :cond_48
    throw v1

    :cond_49
    new-instance p1, Lqe/b0;

    const-string p2, "Stream closed"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_51
    new-instance p1, Ljava/lang/IndexOutOfBoundsException;

    invoke-direct {p1}, Ljava/lang/IndexOutOfBoundsException;-><init>()V

    throw p1
.end method
