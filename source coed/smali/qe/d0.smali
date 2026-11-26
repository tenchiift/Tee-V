###### Class qe.d0 (qe.d0)
.class public final Lqe/d0;
.super Lqe/m;


# instance fields
.field public final a:Lqe/a;

.field public b:Ljava/io/OutputStream;

.field public final c:Lse/c;

.field public final d:Lre/c;

.field public final e:Lue/b;

.field public f:Lqe/e;

.field public final g:[Lqe/p;

.field public final h:Z

.field public i:Ljava/io/IOException;

.field public j:Z

.field public final k:[B


# direct methods
.method public constructor <init>(Ljava/io/OutputStream;Lqe/r;)V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x1

    new-array v1, v0, [Lqe/r;

    const/4 v2, 0x0

    aput-object p2, v1, v2

    sget-object p2, Lqe/a;->a:Lqe/a;

    invoke-direct {p0}, Ljava/io/OutputStream;-><init>()V

    new-instance v3, Lse/c;

    invoke-direct {v3}, Lse/c;-><init>()V

    iput-object v3, p0, Lqe/d0;->c:Lse/c;

    new-instance v4, Lue/b;

    invoke-direct {v4}, Lue/b;-><init>()V

    iput-object v4, p0, Lqe/d0;->e:Lue/b;

    const/4 v4, 0x0

    iput-object v4, p0, Lqe/d0;->f:Lqe/e;

    iput-object v4, p0, Lqe/d0;->i:Ljava/io/IOException;

    iput-boolean v2, p0, Lqe/d0;->j:Z

    new-array v4, v0, [B

    iput-object v4, p0, Lqe/d0;->k:[B

    iput-object p2, p0, Lqe/d0;->a:Lqe/a;

    iput-object p1, p0, Lqe/d0;->b:Ljava/io/OutputStream;

    iput-boolean v0, p0, Lqe/d0;->h:Z

    aget-object p1, v1, v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance p2, Lqe/p;

    invoke-direct {p2, p1}, Lqe/p;-><init>(Lqe/r;)V

    new-array p1, v0, [Lqe/p;

    aput-object p2, p1, v2

    iget-boolean p2, p0, Lqe/d0;->h:Z

    iput-boolean p2, p0, Lqe/d0;->h:Z

    invoke-static {p1}, Lqe/u;->a([Lqe/k;)V

    iput-object p1, p0, Lqe/d0;->g:[Lqe/p;

    const/4 p1, 0x4

    iput p1, v3, Lse/c;->a:I

    invoke-static {p1}, Lre/c;->b(I)Lre/c;

    move-result-object p1

    iput-object p1, p0, Lqe/d0;->d:Lre/c;

    iget-object p1, p0, Lqe/d0;->b:Ljava/io/OutputStream;

    sget-object p2, Lqe/z;->a:[B

    invoke-virtual {p1, p2}, Ljava/io/OutputStream;->write([B)V

    const/4 p1, 0x2

    new-array p1, p1, [B

    aput-byte v2, p1, v2

    iget p2, v3, Lse/c;->a:I

    int-to-byte p2, p2

    aput-byte p2, p1, v0

    iget-object p2, p0, Lqe/d0;->b:Ljava/io/OutputStream;

    invoke-virtual {p2, p1}, Ljava/io/OutputStream;->write([B)V

    iget-object p2, p0, Lqe/d0;->b:Ljava/io/OutputStream;

    invoke-static {p2, p1}, Lse/b;->t(Ljava/io/OutputStream;[B)V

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

    iget-object v0, p0, Lqe/d0;->e:Lue/b;

    iget-boolean v1, p0, Lqe/d0;->j:Z

    if-nez v1, :cond_5b

    invoke-virtual {p0}, Lqe/d0;->b()V

    :try_start_9
    iget-object v1, p0, Lqe/d0;->b:Ljava/io/OutputStream;

    invoke-virtual {v0, v1}, Lue/b;->b(Ljava/io/OutputStream;)V

    const/4 v1, 0x6

    new-array v1, v1, [B

    iget-wide v2, v0, Lue/a;->e:J

    invoke-static {v2, v3}, La8/d;->n(J)I

    move-result v2

    const/4 v3, 0x1

    add-int/2addr v2, v3

    int-to-long v4, v2

    iget-wide v6, v0, Lue/a;->d:J

    add-long/2addr v4, v6

    const-wide/16 v6, 0x7

    add-long/2addr v4, v6

    const-wide/16 v6, -0x4

    and-long/2addr v4, v6

    const-wide/16 v6, 0x4

    div-long/2addr v4, v6

    const-wide/16 v6, 0x1

    sub-long/2addr v4, v6

    const/4 v0, 0x0

    const/4 v2, 0x0

    :goto_2b
    const/4 v6, 0x4

    if-ge v2, v6, :cond_39

    mul-int/lit8 v6, v2, 0x8

    ushr-long v6, v4, v6

    long-to-int v7, v6

    int-to-byte v6, v7

    aput-byte v6, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_2b

    :cond_39
    aput-byte v0, v1, v6

    iget-object v0, p0, Lqe/d0;->c:Lse/c;

    iget v0, v0, Lse/c;->a:I

    int-to-byte v0, v0

    const/4 v2, 0x5

    aput-byte v0, v1, v2

    iget-object v0, p0, Lqe/d0;->b:Ljava/io/OutputStream;

    invoke-static {v0, v1}, Lse/b;->t(Ljava/io/OutputStream;[B)V

    iget-object v0, p0, Lqe/d0;->b:Ljava/io/OutputStream;

    invoke-virtual {v0, v1}, Ljava/io/OutputStream;->write([B)V

    iget-object v0, p0, Lqe/d0;->b:Ljava/io/OutputStream;

    sget-object v1, Lqe/z;->b:[B

    invoke-virtual {v0, v1}, Ljava/io/OutputStream;->write([B)V
    :try_end_54
    .catch Ljava/io/IOException; {:try_start_9 .. :try_end_54} :catch_57

    iput-boolean v3, p0, Lqe/d0;->j:Z

    return-void

    :catch_57
    move-exception v0

    iput-object v0, p0, Lqe/d0;->i:Ljava/io/IOException;

    throw v0

    :cond_5b
    return-void
.end method

.method public final b()V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lqe/d0;->i:Ljava/io/IOException;

    if-nez v0, :cond_37

    iget-boolean v0, p0, Lqe/d0;->j:Z

    if-nez v0, :cond_2f

    iget-object v0, p0, Lqe/d0;->f:Lqe/e;

    if-eqz v0, :cond_2e

    :try_start_c
    invoke-virtual {v0}, Lqe/e;->a()V

    iget-object v0, p0, Lqe/d0;->e:Lue/b;

    iget-object v1, p0, Lqe/d0;->f:Lqe/e;

    iget v2, v1, Lqe/e;->e:I

    int-to-long v2, v2

    iget-object v4, v1, Lqe/e;->b:Lqe/h;

    iget-wide v4, v4, Lqe/h;->b:J

    add-long/2addr v2, v4

    iget-object v4, v1, Lqe/e;->d:Lre/c;

    iget v4, v4, Lre/c;->a:I

    int-to-long v4, v4

    add-long/2addr v2, v4

    iget-wide v4, v1, Lqe/e;->g:J

    invoke-virtual {v0, v2, v3, v4, v5}, Lue/b;->a(JJ)V

    const/4 v0, 0x0

    iput-object v0, p0, Lqe/d0;->f:Lqe/e;
    :try_end_29
    .catch Ljava/io/IOException; {:try_start_c .. :try_end_29} :catch_2a

    return-void

    :catch_2a
    move-exception v0

    iput-object v0, p0, Lqe/d0;->i:Ljava/io/IOException;

    throw v0

    :cond_2e
    return-void

    :cond_2f
    new-instance v0, Lqe/b0;

    const-string v1, "Stream finished or closed"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_37
    throw v0
.end method

.method public final close()V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lqe/d0;->b:Ljava/io/OutputStream;

    if-eqz v0, :cond_17

    :try_start_4
    invoke-virtual {p0}, Lqe/d0;->a()V
    :try_end_7
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_7} :catch_7

    :catch_7
    :try_start_7
    iget-object v0, p0, Lqe/d0;->b:Ljava/io/OutputStream;

    invoke-virtual {v0}, Ljava/io/OutputStream;->close()V
    :try_end_c
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_c} :catch_d

    goto :goto_14

    :catch_d
    move-exception v0

    iget-object v1, p0, Lqe/d0;->i:Ljava/io/IOException;

    if-nez v1, :cond_14

    iput-object v0, p0, Lqe/d0;->i:Ljava/io/IOException;

    :cond_14
    :goto_14
    const/4 v0, 0x0

    iput-object v0, p0, Lqe/d0;->b:Ljava/io/OutputStream;

    :cond_17
    iget-object v0, p0, Lqe/d0;->i:Ljava/io/IOException;

    if-nez v0, :cond_1c

    return-void

    :cond_1c
    throw v0
.end method

.method public final flush()V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lqe/d0;->i:Ljava/io/IOException;

    if-nez v0, :cond_30

    iget-boolean v0, p0, Lqe/d0;->j:Z

    if-nez v0, :cond_28

    :try_start_8
    iget-object v0, p0, Lqe/d0;->f:Lqe/e;

    if-eqz v0, :cond_1f

    iget-boolean v1, p0, Lqe/d0;->h:Z

    if-eqz v1, :cond_16

    invoke-virtual {v0}, Lqe/e;->flush()V

    return-void

    :catch_14
    move-exception v0

    goto :goto_25

    :cond_16
    invoke-virtual {p0}, Lqe/d0;->b()V

    iget-object v0, p0, Lqe/d0;->b:Ljava/io/OutputStream;

    invoke-virtual {v0}, Ljava/io/OutputStream;->flush()V

    return-void

    :cond_1f
    iget-object v0, p0, Lqe/d0;->b:Ljava/io/OutputStream;

    invoke-virtual {v0}, Ljava/io/OutputStream;->flush()V
    :try_end_24
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_24} :catch_14

    return-void

    :goto_25
    iput-object v0, p0, Lqe/d0;->i:Ljava/io/IOException;

    throw v0

    :cond_28
    new-instance v0, Lqe/b0;

    const-string v1, "Stream finished or closed"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_30
    throw v0
.end method

.method public final write(I)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    int-to-byte p1, p1

    iget-object v0, p0, Lqe/d0;->k:[B

    const/4 v1, 0x0

    aput-byte p1, v0, v1

    const/4 p1, 0x1

    invoke-virtual {p0, v0, v1, p1}, Lqe/d0;->write([BII)V

    return-void
.end method

.method public final write([BII)V
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-ltz p2, :cond_3b

    if-ltz p3, :cond_3b

    add-int v0, p2, p3

    if-ltz v0, :cond_3b

    array-length v1, p1

    if-gt v0, v1, :cond_3b

    iget-object v0, p0, Lqe/d0;->i:Ljava/io/IOException;

    if-nez v0, :cond_3a

    iget-boolean v0, p0, Lqe/d0;->j:Z

    if-nez v0, :cond_32

    :try_start_13
    iget-object v0, p0, Lqe/d0;->f:Lqe/e;

    if-nez v0, :cond_29

    new-instance v0, Lqe/e;

    iget-object v1, p0, Lqe/d0;->b:Ljava/io/OutputStream;

    iget-object v2, p0, Lqe/d0;->g:[Lqe/p;

    iget-object v3, p0, Lqe/d0;->d:Lre/c;

    iget-object v4, p0, Lqe/d0;->a:Lqe/a;

    invoke-direct {v0, v1, v2, v3, v4}, Lqe/e;-><init>(Ljava/io/OutputStream;[Lqe/p;Lre/c;Lqe/a;)V

    iput-object v0, p0, Lqe/d0;->f:Lqe/e;

    goto :goto_29

    :catch_27
    move-exception p1

    goto :goto_2f

    :cond_29
    :goto_29
    iget-object v0, p0, Lqe/d0;->f:Lqe/e;

    invoke-virtual {v0, p1, p2, p3}, Lqe/e;->write([BII)V
    :try_end_2e
    .catch Ljava/io/IOException; {:try_start_13 .. :try_end_2e} :catch_27

    return-void

    :goto_2f
    iput-object p1, p0, Lqe/d0;->i:Ljava/io/IOException;

    throw p1

    :cond_32
    new-instance p1, Lqe/b0;

    const-string p2, "Stream finished or closed"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_3a
    throw v0

    :cond_3b
    new-instance p1, Ljava/lang/IndexOutOfBoundsException;

    invoke-direct {p1}, Ljava/lang/IndexOutOfBoundsException;-><init>()V

    throw p1
.end method
