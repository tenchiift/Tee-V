###### Class vd.b0 (vd.b0)
.class public final Lvd/b0;
.super Ljava/lang/Object;

# interfaces
.implements Lvd/f;


# instance fields
.field public final a:Lvd/g0;

.field public final b:Lvd/e;

.field public c:Z


# direct methods
.method public constructor <init>(Lvd/g0;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lvd/b0;->a:Lvd/g0;

    new-instance p1, Lvd/e;

    invoke-direct {p1}, Lvd/e;-><init>()V

    iput-object p1, p0, Lvd/b0;->b:Lvd/e;

    return-void
.end method


# virtual methods
.method public final O(Lvd/i0;)J
    .registers 9

    const-wide/16 v0, 0x0

    :goto_2
    iget-object v2, p0, Lvd/b0;->b:Lvd/e;

    const-wide/16 v3, 0x2000

    invoke-interface {p1, v2, v3, v4}, Lvd/i0;->read(Lvd/e;J)J

    move-result-wide v2

    const-wide/16 v4, -0x1

    cmp-long v6, v2, v4

    if-eqz v6, :cond_15

    add-long/2addr v0, v2

    invoke-virtual {p0}, Lvd/b0;->emitCompleteSegments()Lvd/f;

    goto :goto_2

    :cond_15
    return-wide v0
.end method

.method public final c(Lvd/h;)Lvd/f;
    .registers 3

    iget-boolean v0, p0, Lvd/b0;->c:Z

    if-nez v0, :cond_d

    iget-object v0, p0, Lvd/b0;->b:Lvd/e;

    invoke-virtual {v0, p1}, Lvd/e;->q(Lvd/h;)V

    invoke-virtual {p0}, Lvd/b0;->emitCompleteSegments()Lvd/f;

    return-object p0

    :cond_d
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "closed"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final close()V
    .registers 8

    iget-object v0, p0, Lvd/b0;->a:Lvd/g0;

    iget-boolean v1, p0, Lvd/b0;->c:Z

    if-nez v1, :cond_26

    :try_start_6
    iget-object v1, p0, Lvd/b0;->b:Lvd/e;

    iget-wide v2, v1, Lvd/e;->b:J

    const-wide/16 v4, 0x0

    cmp-long v6, v2, v4

    if-lez v6, :cond_16

    invoke-interface {v0, v1, v2, v3}, Lvd/g0;->write(Lvd/e;J)V
    :try_end_13
    .catchall {:try_start_6 .. :try_end_13} :catchall_14

    goto :goto_16

    :catchall_14
    move-exception v1

    goto :goto_17

    :cond_16
    :goto_16
    const/4 v1, 0x0

    :goto_17
    :try_start_17
    invoke-interface {v0}, Lvd/g0;->close()V
    :try_end_1a
    .catchall {:try_start_17 .. :try_end_1a} :catchall_1b

    goto :goto_1f

    :catchall_1b
    move-exception v0

    if-nez v1, :cond_1f

    move-object v1, v0

    :cond_1f
    :goto_1f
    const/4 v0, 0x1

    iput-boolean v0, p0, Lvd/b0;->c:Z

    if-nez v1, :cond_25

    goto :goto_26

    :cond_25
    throw v1

    :cond_26
    :goto_26
    return-void
.end method

.method public final emit()Lvd/f;
    .registers 7

    iget-boolean v0, p0, Lvd/b0;->c:Z

    if-nez v0, :cond_14

    iget-object v0, p0, Lvd/b0;->b:Lvd/e;

    iget-wide v1, v0, Lvd/e;->b:J

    const-wide/16 v3, 0x0

    cmp-long v5, v1, v3

    if-lez v5, :cond_13

    iget-object v3, p0, Lvd/b0;->a:Lvd/g0;

    invoke-interface {v3, v0, v1, v2}, Lvd/g0;->write(Lvd/e;J)V

    :cond_13
    return-object p0

    :cond_14
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "closed"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final emitCompleteSegments()Lvd/f;
    .registers 7

    iget-boolean v0, p0, Lvd/b0;->c:Z

    if-nez v0, :cond_16

    iget-object v0, p0, Lvd/b0;->b:Lvd/e;

    invoke-virtual {v0}, Lvd/e;->d()J

    move-result-wide v1

    const-wide/16 v3, 0x0

    cmp-long v5, v1, v3

    if-lez v5, :cond_15

    iget-object v3, p0, Lvd/b0;->a:Lvd/g0;

    invoke-interface {v3, v0, v1, v2}, Lvd/g0;->write(Lvd/e;J)V

    :cond_15
    return-object p0

    :cond_16
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "closed"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final flush()V
    .registers 8

    iget-boolean v0, p0, Lvd/b0;->c:Z

    if-nez v0, :cond_17

    iget-object v0, p0, Lvd/b0;->b:Lvd/e;

    iget-wide v1, v0, Lvd/e;->b:J

    const-wide/16 v3, 0x0

    iget-object v5, p0, Lvd/b0;->a:Lvd/g0;

    cmp-long v6, v1, v3

    if-lez v6, :cond_13

    invoke-interface {v5, v0, v1, v2}, Lvd/g0;->write(Lvd/e;J)V

    :cond_13
    invoke-interface {v5}, Lvd/g0;->flush()V

    return-void

    :cond_17
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "closed"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final getBuffer()Lvd/e;
    .registers 2

    iget-object v0, p0, Lvd/b0;->b:Lvd/e;

    return-object v0
.end method

.method public final isOpen()Z
    .registers 2

    iget-boolean v0, p0, Lvd/b0;->c:Z

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method public final o(I[BI)Lvd/f;
    .registers 5

    iget-boolean v0, p0, Lvd/b0;->c:Z

    if-nez v0, :cond_d

    iget-object v0, p0, Lvd/b0;->b:Lvd/e;

    invoke-virtual {v0, p2, p1, p3}, Lvd/e;->write([BII)V

    invoke-virtual {p0}, Lvd/b0;->emitCompleteSegments()Lvd/f;

    return-object p0

    :cond_d
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "closed"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final timeout()Lvd/j0;
    .registers 2

    iget-object v0, p0, Lvd/b0;->a:Lvd/g0;

    invoke-interface {v0}, Lvd/g0;->timeout()Lvd/j0;

    move-result-object v0

    return-object v0
.end method

.method public final toString()Ljava/lang/String;
    .registers 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "buffer("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lvd/b0;->a:Lvd/g0;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const/16 v1, 0x29

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final write(Ljava/nio/ByteBuffer;)I
    .registers 3

    iget-boolean v0, p0, Lvd/b0;->c:Z

    if-nez v0, :cond_e

    iget-object v0, p0, Lvd/b0;->b:Lvd/e;

    invoke-virtual {v0, p1}, Lvd/e;->write(Ljava/nio/ByteBuffer;)I

    move-result p1

    invoke-virtual {p0}, Lvd/b0;->emitCompleteSegments()Lvd/f;

    return p1

    :cond_e
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "closed"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final write([B)Lvd/f;
    .registers 5

    iget-boolean v0, p0, Lvd/b0;->c:Z

    if-nez v0, :cond_12

    iget-object v0, p0, Lvd/b0;->b:Lvd/e;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v1, 0x0

    array-length v2, p1

    invoke-virtual {v0, p1, v1, v2}, Lvd/e;->write([BII)V

    invoke-virtual {p0}, Lvd/b0;->emitCompleteSegments()Lvd/f;

    return-object p0

    :cond_12
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "closed"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final write(Lvd/e;J)V
    .registers 5

    iget-boolean v0, p0, Lvd/b0;->c:Z

    if-nez v0, :cond_d

    iget-object v0, p0, Lvd/b0;->b:Lvd/e;

    invoke-virtual {v0, p1, p2, p3}, Lvd/e;->write(Lvd/e;J)V

    invoke-virtual {p0}, Lvd/b0;->emitCompleteSegments()Lvd/f;

    return-void

    :cond_d
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "closed"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final writeByte(I)Lvd/f;
    .registers 3

    iget-boolean v0, p0, Lvd/b0;->c:Z

    if-nez v0, :cond_d

    iget-object v0, p0, Lvd/b0;->b:Lvd/e;

    invoke-virtual {v0, p1}, Lvd/e;->r(I)V

    invoke-virtual {p0}, Lvd/b0;->emitCompleteSegments()Lvd/f;

    return-object p0

    :cond_d
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "closed"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final writeDecimalLong(J)Lvd/f;
    .registers 4

    iget-boolean v0, p0, Lvd/b0;->c:Z

    if-nez v0, :cond_d

    iget-object v0, p0, Lvd/b0;->b:Lvd/e;

    invoke-virtual {v0, p1, p2}, Lvd/e;->s(J)V

    invoke-virtual {p0}, Lvd/b0;->emitCompleteSegments()Lvd/f;

    return-object p0

    :cond_d
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "closed"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final writeHexadecimalUnsignedLong(J)Lvd/f;
    .registers 4

    iget-boolean v0, p0, Lvd/b0;->c:Z

    if-nez v0, :cond_d

    iget-object v0, p0, Lvd/b0;->b:Lvd/e;

    invoke-virtual {v0, p1, p2}, Lvd/e;->u(J)V

    invoke-virtual {p0}, Lvd/b0;->emitCompleteSegments()Lvd/f;

    return-object p0

    :cond_d
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "closed"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final writeInt(I)Lvd/f;
    .registers 3

    iget-boolean v0, p0, Lvd/b0;->c:Z

    if-nez v0, :cond_d

    iget-object v0, p0, Lvd/b0;->b:Lvd/e;

    invoke-virtual {v0, p1}, Lvd/e;->v(I)V

    invoke-virtual {p0}, Lvd/b0;->emitCompleteSegments()Lvd/f;

    return-object p0

    :cond_d
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "closed"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final writeShort(I)Lvd/f;
    .registers 3

    iget-boolean v0, p0, Lvd/b0;->c:Z

    if-nez v0, :cond_d

    iget-object v0, p0, Lvd/b0;->b:Lvd/e;

    invoke-virtual {v0, p1}, Lvd/e;->x(I)V

    invoke-virtual {p0}, Lvd/b0;->emitCompleteSegments()Lvd/f;

    return-object p0

    :cond_d
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "closed"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final writeUtf8(Ljava/lang/String;)Lvd/f;
    .registers 3

    iget-boolean v0, p0, Lvd/b0;->c:Z

    if-nez v0, :cond_d

    iget-object v0, p0, Lvd/b0;->b:Lvd/e;

    invoke-virtual {v0, p1}, Lvd/e;->F(Ljava/lang/String;)V

    invoke-virtual {p0}, Lvd/b0;->emitCompleteSegments()Lvd/f;

    return-object p0

    :cond_d
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "closed"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
