###### Class qe.x (qe.x)
.class public final Lqe/x;
.super Lqe/m;


# instance fields
.field public final a:Lqe/a;

.field public b:Lqe/m;

.field public final c:Ljava/io/DataOutputStream;

.field public final d:[B

.field public e:I

.field public f:Z

.field public g:Z

.field public h:Ljava/io/IOException;

.field public final i:[B


# direct methods
.method public constructor <init>(Lqe/m;Lqe/a;)V
    .registers 5

    invoke-direct {p0}, Ljava/io/OutputStream;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Lqe/x;->e:I

    const/4 v1, 0x1

    iput-boolean v1, p0, Lqe/x;->f:Z

    iput-boolean v0, p0, Lqe/x;->g:Z

    const/4 v0, 0x0

    iput-object v0, p0, Lqe/x;->h:Ljava/io/IOException;

    new-array v0, v1, [B

    iput-object v0, p0, Lqe/x;->i:[B

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iput-object p1, p0, Lqe/x;->b:Lqe/m;

    new-instance v0, Ljava/io/DataOutputStream;

    invoke-direct {v0, p1}, Ljava/io/DataOutputStream;-><init>(Ljava/io/OutputStream;)V

    iput-object v0, p0, Lqe/x;->c:Ljava/io/DataOutputStream;

    iput-object p2, p0, Lqe/x;->a:Lqe/a;

    const/high16 p1, 0x10000

    invoke-virtual {p2, p1}, Lqe/a;->a(I)[B

    move-result-object p1

    iput-object p1, p0, Lqe/x;->d:[B

    return-void
.end method


# virtual methods
.method public final a()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-boolean v0, p0, Lqe/x;->g:Z

    if-nez v0, :cond_11

    invoke-virtual {p0}, Lqe/x;->d()V

    :try_start_7
    iget-object v0, p0, Lqe/x;->b:Lqe/m;

    invoke-virtual {v0}, Lqe/m;->a()V
    :try_end_c
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_c} :catch_d

    return-void

    :catch_d
    move-exception v0

    iput-object v0, p0, Lqe/x;->h:Ljava/io/IOException;

    throw v0

    :cond_11
    return-void
.end method

.method public final b()V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-boolean v0, p0, Lqe/x;->f:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_7

    const/4 v0, 0x1

    goto :goto_8

    :cond_7
    const/4 v0, 0x2

    :goto_8
    iget-object v2, p0, Lqe/x;->c:Ljava/io/DataOutputStream;

    invoke-virtual {v2, v0}, Ljava/io/DataOutputStream;->writeByte(I)V

    iget v0, p0, Lqe/x;->e:I

    sub-int/2addr v0, v1

    invoke-virtual {v2, v0}, Ljava/io/DataOutputStream;->writeShort(I)V

    iget-object v0, p0, Lqe/x;->d:[B

    iget v1, p0, Lqe/x;->e:I

    const/4 v3, 0x0

    invoke-virtual {v2, v0, v3, v1}, Ljava/io/DataOutputStream;->write([BII)V

    iput v3, p0, Lqe/x;->e:I

    iput-boolean v3, p0, Lqe/x;->f:Z

    return-void
.end method

.method public final close()V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lqe/x;->b:Lqe/m;

    if-eqz v0, :cond_1b

    iget-boolean v0, p0, Lqe/x;->g:Z

    if-nez v0, :cond_b

    :try_start_8
    invoke-virtual {p0}, Lqe/x;->d()V
    :try_end_b
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_b} :catch_b

    :catch_b
    :cond_b
    :try_start_b
    iget-object v0, p0, Lqe/x;->b:Lqe/m;

    invoke-virtual {v0}, Ljava/io/OutputStream;->close()V
    :try_end_10
    .catch Ljava/io/IOException; {:try_start_b .. :try_end_10} :catch_11

    goto :goto_18

    :catch_11
    move-exception v0

    iget-object v1, p0, Lqe/x;->h:Ljava/io/IOException;

    if-nez v1, :cond_18

    iput-object v0, p0, Lqe/x;->h:Ljava/io/IOException;

    :cond_18
    :goto_18
    const/4 v0, 0x0

    iput-object v0, p0, Lqe/x;->b:Lqe/m;

    :cond_1b
    iget-object v0, p0, Lqe/x;->h:Ljava/io/IOException;

    if-nez v0, :cond_20

    return-void

    :cond_20
    throw v0
.end method

.method public final d()V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lqe/x;->h:Ljava/io/IOException;

    if-nez v0, :cond_2e

    iget-boolean v0, p0, Lqe/x;->g:Z

    if-nez v0, :cond_26

    :try_start_8
    iget v0, p0, Lqe/x;->e:I

    if-lez v0, :cond_12

    invoke-virtual {p0}, Lqe/x;->b()V

    goto :goto_12

    :catch_10
    move-exception v0

    goto :goto_23

    :cond_12
    :goto_12
    iget-object v0, p0, Lqe/x;->b:Lqe/m;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/io/OutputStream;->write(I)V
    :try_end_18
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_18} :catch_10

    const/4 v0, 0x1

    iput-boolean v0, p0, Lqe/x;->g:Z

    iget-object v0, p0, Lqe/x;->a:Lqe/a;

    iget-object v1, p0, Lqe/x;->d:[B

    invoke-virtual {v0, v1}, Lqe/a;->c([B)V

    return-void

    :goto_23
    iput-object v0, p0, Lqe/x;->h:Ljava/io/IOException;

    throw v0

    :cond_26
    new-instance v0, Lqe/b0;

    const-string v1, "Stream finished or closed"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2e
    throw v0
.end method

.method public final flush()V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lqe/x;->h:Ljava/io/IOException;

    if-nez v0, :cond_23

    iget-boolean v0, p0, Lqe/x;->g:Z

    if-nez v0, :cond_1b

    :try_start_8
    iget v0, p0, Lqe/x;->e:I

    if-lez v0, :cond_12

    invoke-virtual {p0}, Lqe/x;->b()V

    goto :goto_12

    :catch_10
    move-exception v0

    goto :goto_18

    :cond_12
    :goto_12
    iget-object v0, p0, Lqe/x;->b:Lqe/m;

    invoke-virtual {v0}, Ljava/io/OutputStream;->flush()V
    :try_end_17
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_17} :catch_10

    return-void

    :goto_18
    iput-object v0, p0, Lqe/x;->h:Ljava/io/IOException;

    throw v0

    :cond_1b
    new-instance v0, Lqe/b0;

    const-string v1, "Stream finished or closed"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_23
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

    iget-object v0, p0, Lqe/x;->i:[B

    const/4 v1, 0x0

    aput-byte p1, v0, v1

    const/4 p1, 0x1

    invoke-virtual {p0, v0, v1, p1}, Lqe/x;->write([BII)V

    return-void
.end method

.method public final write([BII)V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-ltz p2, :cond_40

    if-ltz p3, :cond_40

    add-int v0, p2, p3

    if-ltz v0, :cond_40

    array-length v1, p1

    if-gt v0, v1, :cond_40

    iget-object v0, p0, Lqe/x;->h:Ljava/io/IOException;

    if-nez v0, :cond_3f

    iget-boolean v0, p0, Lqe/x;->g:Z

    if-nez v0, :cond_37

    :cond_13
    :goto_13
    if-lez p3, :cond_36

    :try_start_15
    iget v0, p0, Lqe/x;->e:I

    const/high16 v1, 0x10000

    sub-int v0, v1, v0

    invoke-static {v0, p3}, Ljava/lang/Math;->min(II)I

    move-result v0

    iget-object v2, p0, Lqe/x;->d:[B

    iget v3, p0, Lqe/x;->e:I

    invoke-static {p1, p2, v2, v3, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    sub-int/2addr p3, v0

    iget v2, p0, Lqe/x;->e:I

    add-int/2addr v2, v0

    iput v2, p0, Lqe/x;->e:I

    if-ne v2, v1, :cond_13

    invoke-virtual {p0}, Lqe/x;->b()V
    :try_end_31
    .catch Ljava/io/IOException; {:try_start_15 .. :try_end_31} :catch_32

    goto :goto_13

    :catch_32
    move-exception p1

    iput-object p1, p0, Lqe/x;->h:Ljava/io/IOException;

    throw p1

    :cond_36
    return-void

    :cond_37
    new-instance p1, Lqe/b0;

    const-string p2, "Stream finished or closed"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_3f
    throw v0

    :cond_40
    new-instance p1, Ljava/lang/IndexOutOfBoundsException;

    invoke-direct {p1}, Ljava/lang/IndexOutOfBoundsException;-><init>()V

    throw p1
.end method
