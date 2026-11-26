###### Class vd.p (vd.p)
.class public final Lvd/p;
.super Ljava/lang/Object;

# interfaces
.implements Lvd/i0;


# instance fields
.field public a:B

.field public final b:Lvd/c0;

.field public final c:Ljava/util/zip/Inflater;

.field public final d:Lvd/q;

.field public final e:Ljava/util/zip/CRC32;


# direct methods
.method public constructor <init>(Lvd/i0;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lvd/c0;

    invoke-direct {v0, p1}, Lvd/c0;-><init>(Lvd/i0;)V

    iput-object v0, p0, Lvd/p;->b:Lvd/c0;

    new-instance p1, Ljava/util/zip/Inflater;

    const/4 v1, 0x1

    invoke-direct {p1, v1}, Ljava/util/zip/Inflater;-><init>(Z)V

    iput-object p1, p0, Lvd/p;->c:Ljava/util/zip/Inflater;

    new-instance v1, Lvd/q;

    invoke-direct {v1, v0, p1}, Lvd/q;-><init>(Lvd/c0;Ljava/util/zip/Inflater;)V

    iput-object v1, p0, Lvd/p;->d:Lvd/q;

    new-instance p1, Ljava/util/zip/CRC32;

    invoke-direct {p1}, Ljava/util/zip/CRC32;-><init>()V

    iput-object p1, p0, Lvd/p;->e:Ljava/util/zip/CRC32;

    return-void
.end method

.method public static a(Ljava/lang/String;II)V
    .registers 5

    if-ne p2, p1, :cond_3

    return-void

    :cond_3
    new-instance v0, Ljava/io/IOException;

    const-string v1, ": actual 0x"

    invoke-static {p0, v1}, Landroidx/appcompat/app/t;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-static {p2}, Lvd/b;->d(I)Ljava/lang/String;

    move-result-object p2

    const/16 v1, 0x8

    invoke-static {v1, p2}, Lxc/n;->O(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " != expected 0x"

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Lvd/b;->d(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Lxc/n;->O(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public final b(JLvd/e;J)V
    .registers 11

    iget-object p3, p3, Lvd/e;->a:Lvd/d0;

    :goto_2
    iget v0, p3, Lvd/d0;->c:I

    iget v1, p3, Lvd/d0;->b:I

    sub-int v2, v0, v1

    int-to-long v2, v2

    cmp-long v4, p1, v2

    if-ltz v4, :cond_13

    sub-int/2addr v0, v1

    int-to-long v0, v0

    sub-long/2addr p1, v0

    iget-object p3, p3, Lvd/d0;->f:Lvd/d0;

    goto :goto_2

    :cond_13
    :goto_13
    const-wide/16 v0, 0x0

    cmp-long v2, p4, v0

    if-lez v2, :cond_34

    iget v2, p3, Lvd/d0;->b:I

    int-to-long v2, v2

    add-long/2addr v2, p1

    long-to-int p1, v2

    iget p2, p3, Lvd/d0;->c:I

    sub-int/2addr p2, p1

    int-to-long v2, p2

    invoke-static {v2, v3, p4, p5}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v2

    long-to-int p2, v2

    iget-object v2, p0, Lvd/p;->e:Ljava/util/zip/CRC32;

    iget-object v3, p3, Lvd/d0;->a:[B

    invoke-virtual {v2, v3, p1, p2}, Ljava/util/zip/CRC32;->update([BII)V

    int-to-long p1, p2

    sub-long/2addr p4, p1

    iget-object p3, p3, Lvd/d0;->f:Lvd/d0;

    move-wide p1, v0

    goto :goto_13

    :cond_34
    return-void
.end method

.method public final close()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lvd/p;->d:Lvd/q;

    invoke-virtual {v0}, Lvd/q;->close()V

    return-void
.end method

.method public final read(Lvd/e;J)J
    .registers 27
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v6, p1

    move-wide/from16 v7, p2

    const-wide/16 v1, 0x0

    cmp-long v3, v7, v1

    if-ltz v3, :cond_146

    if-nez v3, :cond_f

    return-wide v1

    :cond_f
    iget-byte v1, v0, Lvd/p;->a:B

    iget-object v9, v0, Lvd/p;->e:Ljava/util/zip/CRC32;

    const/4 v10, 0x1

    iget-object v11, v0, Lvd/p;->b:Lvd/c0;

    const-wide/16 v17, -0x1

    if-nez v1, :cond_f9

    const-wide/16 v1, 0xa

    invoke-virtual {v11, v1, v2}, Lvd/c0;->require(J)V

    iget-object v12, v11, Lvd/c0;->b:Lvd/e;

    const-wide/16 v1, 0x3

    invoke-virtual {v12, v1, v2}, Lvd/e;->i(J)B

    move-result v19

    shr-int/lit8 v1, v19, 0x1

    and-int/2addr v1, v10

    if-ne v1, v10, :cond_2f

    const/16 v20, 0x1

    goto :goto_32

    :cond_2f
    const/4 v1, 0x0

    const/16 v20, 0x0

    :goto_32
    if-eqz v20, :cond_3d

    iget-object v3, v11, Lvd/c0;->b:Lvd/e;

    const-wide/16 v1, 0x0

    const-wide/16 v4, 0xa

    invoke-virtual/range {v0 .. v5}, Lvd/p;->b(JLvd/e;J)V

    :cond_3d
    invoke-virtual {v11}, Lvd/c0;->readShort()S

    move-result v0

    const-string v1, "ID1ID2"

    const/16 v2, 0x1f8b

    invoke-static {v1, v2, v0}, Lvd/p;->a(Ljava/lang/String;II)V

    const-wide/16 v0, 0x8

    invoke-virtual {v11, v0, v1}, Lvd/c0;->skip(J)V

    shr-int/lit8 v0, v19, 0x2

    and-int/2addr v0, v10

    if-ne v0, v10, :cond_7e

    const-wide/16 v0, 0x2

    invoke-virtual {v11, v0, v1}, Lvd/c0;->require(J)V

    if-eqz v20, :cond_64

    iget-object v3, v11, Lvd/c0;->b:Lvd/e;

    const-wide/16 v1, 0x0

    const-wide/16 v4, 0x2

    move-object/from16 v0, p0

    invoke-virtual/range {v0 .. v5}, Lvd/p;->b(JLvd/e;J)V

    :cond_64
    invoke-virtual {v12}, Lvd/e;->readShortLe()S

    move-result v0

    const v1, 0xffff

    and-int/2addr v0, v1

    int-to-long v4, v0

    invoke-virtual {v11, v4, v5}, Lvd/c0;->require(J)V

    if-eqz v20, :cond_7b

    iget-object v3, v11, Lvd/c0;->b:Lvd/e;

    const-wide/16 v1, 0x0

    move-object/from16 v0, p0

    invoke-virtual/range {v0 .. v5}, Lvd/p;->b(JLvd/e;J)V

    :cond_7b
    invoke-virtual {v11, v4, v5}, Lvd/c0;->skip(J)V

    :cond_7e
    shr-int/lit8 v0, v19, 0x3

    and-int/2addr v0, v10

    const-wide/16 v21, 0x1

    if-ne v0, v10, :cond_ae

    const-wide/16 v13, 0x0

    const-wide v15, 0x7fffffffffffffffL

    const/4 v12, 0x0

    invoke-virtual/range {v11 .. v16}, Lvd/c0;->indexOf(BJJ)J

    move-result-wide v12

    cmp-long v0, v12, v17

    if-eqz v0, :cond_a8

    if-eqz v20, :cond_a2

    iget-object v3, v11, Lvd/c0;->b:Lvd/e;

    const-wide/16 v1, 0x0

    add-long v4, v12, v21

    move-object/from16 v0, p0

    invoke-virtual/range {v0 .. v5}, Lvd/p;->b(JLvd/e;J)V

    :cond_a2
    add-long v12, v12, v21

    invoke-virtual {v11, v12, v13}, Lvd/c0;->skip(J)V

    goto :goto_ae

    :cond_a8
    new-instance v0, Ljava/io/EOFException;

    invoke-direct {v0}, Ljava/io/EOFException;-><init>()V

    throw v0

    :cond_ae
    :goto_ae
    shr-int/lit8 v0, v19, 0x4

    and-int/2addr v0, v10

    if-ne v0, v10, :cond_e1

    const-wide/16 v13, 0x0

    const-wide v15, 0x7fffffffffffffffL

    const/4 v12, 0x0

    invoke-virtual/range {v11 .. v16}, Lvd/c0;->indexOf(BJJ)J

    move-result-wide v12

    cmp-long v0, v12, v17

    if-eqz v0, :cond_d9

    if-eqz v20, :cond_d1

    iget-object v3, v11, Lvd/c0;->b:Lvd/e;

    const-wide/16 v1, 0x0

    add-long v4, v12, v21

    move-object/from16 v0, p0

    invoke-virtual/range {v0 .. v5}, Lvd/p;->b(JLvd/e;J)V

    goto :goto_d3

    :cond_d1
    move-object/from16 v0, p0

    :goto_d3
    add-long v12, v12, v21

    invoke-virtual {v11, v12, v13}, Lvd/c0;->skip(J)V

    goto :goto_e3

    :cond_d9
    move-object/from16 v0, p0

    new-instance v1, Ljava/io/EOFException;

    invoke-direct {v1}, Ljava/io/EOFException;-><init>()V

    throw v1

    :cond_e1
    move-object/from16 v0, p0

    :goto_e3
    if-eqz v20, :cond_f7

    invoke-virtual {v11}, Lvd/c0;->readShortLe()S

    move-result v1

    invoke-virtual {v9}, Ljava/util/zip/CRC32;->getValue()J

    move-result-wide v2

    long-to-int v3, v2

    int-to-short v2, v3

    const-string v3, "FHCRC"

    invoke-static {v3, v1, v2}, Lvd/p;->a(Ljava/lang/String;II)V

    invoke-virtual {v9}, Ljava/util/zip/CRC32;->reset()V

    :cond_f7
    iput-byte v10, v0, Lvd/p;->a:B

    :cond_f9
    iget-byte v1, v0, Lvd/p;->a:B

    const/4 v12, 0x2

    if-ne v1, v10, :cond_111

    iget-wide v1, v6, Lvd/e;->b:J

    iget-object v3, v0, Lvd/p;->d:Lvd/q;

    invoke-virtual {v3, v6, v7, v8}, Lvd/q;->read(Lvd/e;J)J

    move-result-wide v4

    cmp-long v3, v4, v17

    if-eqz v3, :cond_10f

    move-object v3, v6

    invoke-virtual/range {v0 .. v5}, Lvd/p;->b(JLvd/e;J)V

    return-wide v4

    :cond_10f
    iput-byte v12, v0, Lvd/p;->a:B

    :cond_111
    iget-byte v1, v0, Lvd/p;->a:B

    if-ne v1, v12, :cond_145

    invoke-virtual {v11}, Lvd/c0;->readIntLe()I

    move-result v1

    invoke-virtual {v9}, Ljava/util/zip/CRC32;->getValue()J

    move-result-wide v2

    long-to-int v3, v2

    const-string v2, "CRC"

    invoke-static {v2, v1, v3}, Lvd/p;->a(Ljava/lang/String;II)V

    invoke-virtual {v11}, Lvd/c0;->readIntLe()I

    move-result v1

    iget-object v2, v0, Lvd/p;->c:Ljava/util/zip/Inflater;

    invoke-virtual {v2}, Ljava/util/zip/Inflater;->getBytesWritten()J

    move-result-wide v2

    long-to-int v3, v2

    const-string v2, "ISIZE"

    invoke-static {v2, v1, v3}, Lvd/p;->a(Ljava/lang/String;II)V

    const/4 v1, 0x3

    iput-byte v1, v0, Lvd/p;->a:B

    invoke-virtual {v11}, Lvd/c0;->exhausted()Z

    move-result v1

    if-eqz v1, :cond_13d

    goto :goto_145

    :cond_13d
    new-instance v1, Ljava/io/IOException;

    const-string v2, "gzip finished without exhausting source"

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_145
    :goto_145
    return-wide v17

    :cond_146
    const-string v1, "byteCount < 0: "

    invoke-static {v7, v8, v1}, Landroidx/appcompat/view/menu/r;->g(JLjava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/IllegalArgumentException;

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v2, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v2
.end method

.method public final timeout()Lvd/j0;
    .registers 2

    iget-object v0, p0, Lvd/p;->b:Lvd/c0;

    iget-object v0, v0, Lvd/c0;->a:Lvd/i0;

    invoke-interface {v0}, Lvd/i0;->timeout()Lvd/j0;

    move-result-object v0

    return-object v0
.end method
