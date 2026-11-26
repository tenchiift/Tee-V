###### Class vd.i (vd.i)
.class public final Lvd/i;
.super Ljava/lang/Object;

# interfaces
.implements Lvd/g0;


# instance fields
.field public final a:Lvd/b0;

.field public final b:Ljava/util/zip/Deflater;

.field public c:Z


# direct methods
.method public constructor <init>(Lvd/e;Ljava/util/zip/Deflater;)V
    .registers 4

    new-instance v0, Lvd/b0;

    invoke-direct {v0, p1}, Lvd/b0;-><init>(Lvd/g0;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lvd/i;->a:Lvd/b0;

    iput-object p2, p0, Lvd/i;->b:Ljava/util/zip/Deflater;

    return-void
.end method


# virtual methods
.method public final a(Z)V
    .registers 10

    iget-object v0, p0, Lvd/i;->a:Lvd/b0;

    iget-object v1, v0, Lvd/b0;->b:Lvd/e;

    :cond_4
    :goto_4
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Lvd/e;->p(I)Lvd/d0;

    move-result-object v2

    iget-object v3, v2, Lvd/d0;->a:[B

    iget-object v4, p0, Lvd/i;->b:Ljava/util/zip/Deflater;

    if-eqz p1, :cond_1b

    :try_start_f
    iget v5, v2, Lvd/d0;->c:I

    rsub-int v6, v5, 0x2000

    const/4 v7, 0x2

    invoke-virtual {v4, v3, v5, v6, v7}, Ljava/util/zip/Deflater;->deflate([BIII)I

    move-result v3

    goto :goto_23

    :catch_19
    move-exception p1

    goto :goto_4a

    :cond_1b
    iget v5, v2, Lvd/d0;->c:I

    rsub-int v6, v5, 0x2000

    invoke-virtual {v4, v3, v5, v6}, Ljava/util/zip/Deflater;->deflate([BII)I

    move-result v3
    :try_end_23
    .catch Ljava/lang/NullPointerException; {:try_start_f .. :try_end_23} :catch_19

    :goto_23
    if-lez v3, :cond_34

    iget v4, v2, Lvd/d0;->c:I

    add-int/2addr v4, v3

    iput v4, v2, Lvd/d0;->c:I

    iget-wide v4, v1, Lvd/e;->b:J

    int-to-long v2, v3

    add-long/2addr v4, v2

    iput-wide v4, v1, Lvd/e;->b:J

    invoke-virtual {v0}, Lvd/b0;->emitCompleteSegments()Lvd/f;

    goto :goto_4

    :cond_34
    invoke-virtual {v4}, Ljava/util/zip/Deflater;->needsInput()Z

    move-result v3

    if-eqz v3, :cond_4

    iget p1, v2, Lvd/d0;->b:I

    iget v0, v2, Lvd/d0;->c:I

    if-ne p1, v0, :cond_49

    invoke-virtual {v2}, Lvd/d0;->a()Lvd/d0;

    move-result-object p1

    iput-object p1, v1, Lvd/e;->a:Lvd/d0;

    invoke-static {v2}, Lvd/e0;->a(Lvd/d0;)V

    :cond_49
    return-void

    :goto_4a
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Deflater already closed"

    invoke-direct {v0, v1, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0
.end method

.method public final close()V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lvd/i;->b:Ljava/util/zip/Deflater;

    iget-boolean v1, p0, Lvd/i;->c:Z

    if-eqz v1, :cond_7

    goto :goto_28

    :cond_7
    :try_start_7
    invoke-virtual {v0}, Ljava/util/zip/Deflater;->finish()V

    const/4 v1, 0x0

    invoke-virtual {p0, v1}, Lvd/i;->a(Z)V
    :try_end_e
    .catchall {:try_start_7 .. :try_end_e} :catchall_10

    const/4 v1, 0x0

    goto :goto_11

    :catchall_10
    move-exception v1

    :goto_11
    :try_start_11
    invoke-virtual {v0}, Ljava/util/zip/Deflater;->end()V
    :try_end_14
    .catchall {:try_start_11 .. :try_end_14} :catchall_15

    goto :goto_19

    :catchall_15
    move-exception v0

    if-nez v1, :cond_19

    move-object v1, v0

    :cond_19
    :goto_19
    :try_start_19
    iget-object v0, p0, Lvd/i;->a:Lvd/b0;

    invoke-virtual {v0}, Lvd/b0;->close()V
    :try_end_1e
    .catchall {:try_start_19 .. :try_end_1e} :catchall_1f

    goto :goto_23

    :catchall_1f
    move-exception v0

    if-nez v1, :cond_23

    move-object v1, v0

    :cond_23
    :goto_23
    const/4 v0, 0x1

    iput-boolean v0, p0, Lvd/i;->c:Z

    if-nez v1, :cond_29

    :goto_28
    return-void

    :cond_29
    throw v1
.end method

.method public final flush()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lvd/i;->a(Z)V

    iget-object v0, p0, Lvd/i;->a:Lvd/b0;

    invoke-virtual {v0}, Lvd/b0;->flush()V

    return-void
.end method

.method public final timeout()Lvd/j0;
    .registers 2

    iget-object v0, p0, Lvd/i;->a:Lvd/b0;

    iget-object v0, v0, Lvd/b0;->a:Lvd/g0;

    invoke-interface {v0}, Lvd/g0;->timeout()Lvd/j0;

    move-result-object v0

    return-object v0
.end method

.method public final toString()Ljava/lang/String;
    .registers 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "DeflaterSink("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lvd/i;->a:Lvd/b0;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const/16 v1, 0x29

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final write(Lvd/e;J)V
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-wide v0, p1, Lvd/e;->b:J

    const-wide/16 v2, 0x0

    move-wide v4, p2

    invoke-static/range {v0 .. v5}, Lvd/b;->b(JJJ)V

    :goto_8
    const-wide/16 v0, 0x0

    cmp-long v2, p2, v0

    if-lez v2, :cond_42

    iget-object v0, p1, Lvd/e;->a:Lvd/d0;

    iget v1, v0, Lvd/d0;->c:I

    iget v2, v0, Lvd/d0;->b:I

    sub-int/2addr v1, v2

    int-to-long v1, v1

    invoke-static {p2, p3, v1, v2}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v1

    long-to-int v2, v1

    iget-object v1, v0, Lvd/d0;->a:[B

    iget v3, v0, Lvd/d0;->b:I

    iget-object v4, p0, Lvd/i;->b:Ljava/util/zip/Deflater;

    invoke-virtual {v4, v1, v3, v2}, Ljava/util/zip/Deflater;->setInput([BII)V

    const/4 v1, 0x0

    invoke-virtual {p0, v1}, Lvd/i;->a(Z)V

    iget-wide v3, p1, Lvd/e;->b:J

    int-to-long v5, v2

    sub-long/2addr v3, v5

    iput-wide v3, p1, Lvd/e;->b:J

    iget v1, v0, Lvd/d0;->b:I

    add-int/2addr v1, v2

    iput v1, v0, Lvd/d0;->b:I

    iget v2, v0, Lvd/d0;->c:I

    if-ne v1, v2, :cond_40

    invoke-virtual {v0}, Lvd/d0;->a()Lvd/d0;

    move-result-object v1

    iput-object v1, p1, Lvd/e;->a:Lvd/d0;

    invoke-static {v0}, Lvd/e0;->a(Lvd/d0;)V

    :cond_40
    sub-long/2addr p2, v5

    goto :goto_8

    :cond_42
    return-void
.end method
