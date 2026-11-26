###### Class wd.l (wd.l)
.class public final Lwd/l;
.super Ljava/lang/Object;


# direct methods
.method public static final a(Ljava/util/ArrayList;)Ljava/util/LinkedHashMap;
    .registers 23

    sget-object v0, Lvd/z;->b:Ljava/lang/String;

    const-string v0, "/"

    invoke-static {v0}, Lvd/z$a;->b(Ljava/lang/String;)Lvd/z;

    move-result-object v2

    new-instance v1, Lwd/h;

    const/16 v18, 0x0

    const v19, 0xfffc

    const/4 v3, 0x1

    const/4 v4, 0x0

    const-wide/16 v5, 0x0

    const-wide/16 v7, 0x0

    const-wide/16 v9, 0x0

    const/4 v11, 0x0

    const-wide/16 v12, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    invoke-direct/range {v1 .. v19}, Lwd/h;-><init>(Lvd/z;ZLjava/lang/String;JJJIJIILjava/lang/Long;Ljava/lang/Long;Ljava/lang/Long;I)V

    new-instance v0, Lcc/j;

    invoke-direct {v0, v2, v1}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 v1, 0x1

    new-array v1, v1, [Lcc/j;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    invoke-static {v1}, Ldc/b0;->h([Lcc/j;)Ljava/util/LinkedHashMap;

    move-result-object v0

    new-instance v1, Lah/l0;

    const/4 v2, 0x4

    invoke-direct {v1, v2}, Lah/l0;-><init>(I)V

    move-object/from16 v2, p0

    invoke-static {v2, v1}, Ldc/s;->r0(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_42
    :goto_42
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_96

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lwd/h;

    iget-object v3, v2, Lwd/h;->a:Lvd/z;

    invoke-interface {v0, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lwd/h;

    if-nez v3, :cond_42

    :goto_58
    iget-object v2, v2, Lwd/h;->a:Lvd/z;

    invoke-virtual {v2}, Lvd/z;->b()Lvd/z;

    move-result-object v4

    if-nez v4, :cond_61

    goto :goto_42

    :cond_61
    invoke-virtual {v0, v4}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lwd/h;

    if-eqz v3, :cond_6f

    iget-object v3, v3, Lwd/h;->q:Ljava/util/ArrayList;

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_42

    :cond_6f
    new-instance v3, Lwd/h;

    const/16 v20, 0x0

    const v21, 0xfffc

    const/4 v5, 0x1

    const/4 v6, 0x0

    const-wide/16 v7, 0x0

    const-wide/16 v9, 0x0

    const-wide/16 v11, 0x0

    const/4 v13, 0x0

    const-wide/16 v14, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    invoke-direct/range {v3 .. v21}, Lwd/h;-><init>(Lvd/z;ZLjava/lang/String;JJJIJIILjava/lang/Long;Ljava/lang/Long;Ljava/lang/Long;I)V

    invoke-interface {v0, v4, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v4, v3, Lwd/h;->q:Ljava/util/ArrayList;

    invoke-virtual {v4, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move-object v2, v3

    goto :goto_58

    :cond_96
    return-object v0
.end method

.method public static final b(I)Ljava/lang/String;
    .registers 2

    const/16 v0, 0x10

    invoke-static {v0}, La4/c;->e(I)V

    invoke-static {p0, v0}, Ljava/lang/Integer;->toString(II)Ljava/lang/String;

    move-result-object p0

    const-string v0, "0x"

    invoke-virtual {v0, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static final c(Lvd/c0;)Lwd/h;
    .registers 26
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v5, p0

    invoke-virtual {v5}, Lvd/c0;->readIntLe()I

    move-result v0

    const v1, 0x2014b50

    if-ne v0, v1, :cond_149

    const-wide/16 v0, 0x4

    invoke-virtual {v5, v0, v1}, Lvd/c0;->skip(J)V

    invoke-virtual {v5}, Lvd/c0;->readShortLe()S

    move-result v0

    const v1, 0xffff

    and-int v2, v0, v1

    and-int/lit8 v0, v0, 0x1

    if-nez v0, :cond_131

    invoke-virtual {v5}, Lvd/c0;->readShortLe()S

    move-result v0

    and-int v12, v0, v1

    invoke-virtual {v5}, Lvd/c0;->readShortLe()S

    move-result v0

    and-int v16, v0, v1

    invoke-virtual {v5}, Lvd/c0;->readShortLe()S

    move-result v0

    and-int v15, v0, v1

    invoke-virtual {v5}, Lvd/c0;->readIntLe()I

    move-result v0

    int-to-long v2, v0

    const-wide v6, 0xffffffffL

    and-long v13, v2, v6

    move-wide v2, v6

    new-instance v6, Lkotlin/jvm/internal/z;

    invoke-direct {v6}, Lkotlin/jvm/internal/z;-><init>()V

    invoke-virtual {v5}, Lvd/c0;->readIntLe()I

    move-result v0

    int-to-long v7, v0

    and-long/2addr v7, v2

    iput-wide v7, v6, Lkotlin/jvm/internal/z;->a:J

    new-instance v4, Lkotlin/jvm/internal/z;

    invoke-direct {v4}, Lkotlin/jvm/internal/z;-><init>()V

    invoke-virtual {v5}, Lvd/c0;->readIntLe()I

    move-result v0

    int-to-long v7, v0

    and-long/2addr v7, v2

    iput-wide v7, v4, Lkotlin/jvm/internal/z;->a:J

    invoke-virtual {v5}, Lvd/c0;->readShortLe()S

    move-result v0

    and-int/2addr v0, v1

    invoke-virtual {v5}, Lvd/c0;->readShortLe()S

    move-result v7

    and-int v11, v7, v1

    invoke-virtual {v5}, Lvd/c0;->readShortLe()S

    move-result v7

    and-int/2addr v1, v7

    const-wide/16 v7, 0x8

    invoke-virtual {v5, v7, v8}, Lvd/c0;->skip(J)V

    new-instance v7, Lkotlin/jvm/internal/z;

    invoke-direct {v7}, Lkotlin/jvm/internal/z;-><init>()V

    invoke-virtual {v5}, Lvd/c0;->readIntLe()I

    move-result v8

    int-to-long v8, v8

    and-long/2addr v8, v2

    iput-wide v8, v7, Lkotlin/jvm/internal/z;->a:J

    int-to-long v8, v0

    invoke-virtual {v5, v8, v9}, Lvd/c0;->readUtf8(J)Ljava/lang/String;

    move-result-object v0

    const/4 v8, 0x0

    invoke-static {v0, v8}, Lxc/n;->z(Ljava/lang/CharSequence;C)Z

    move-result v9

    if-nez v9, :cond_129

    iget-wide v9, v4, Lkotlin/jvm/internal/z;->a:J

    const-wide/16 v17, 0x0

    move-wide/from16 v19, v2

    const/16 v2, 0x8

    cmp-long v3, v9, v19

    if-nez v3, :cond_94

    int-to-long v9, v2

    move-wide/from16 v21, v9

    goto :goto_96

    :cond_94
    move-wide/from16 v21, v17

    :goto_96
    iget-wide v8, v6, Lkotlin/jvm/internal/z;->a:J

    cmp-long v10, v8, v19

    if-nez v10, :cond_a2

    int-to-long v8, v2

    add-long v8, v21, v8

    move-wide v9, v8

    :goto_a0
    move-object v8, v4

    goto :goto_a5

    :cond_a2
    move-wide/from16 v9, v21

    goto :goto_a0

    :goto_a5
    iget-wide v3, v7, Lkotlin/jvm/internal/z;->a:J

    cmp-long v22, v3, v19

    if-nez v22, :cond_ad

    int-to-long v2, v2

    add-long/2addr v9, v2

    :cond_ad
    move-object v4, v8

    move-wide v2, v9

    new-instance v8, Lkotlin/jvm/internal/a0;

    invoke-direct {v8}, Lkotlin/jvm/internal/a0;-><init>()V

    new-instance v9, Lkotlin/jvm/internal/a0;

    invoke-direct {v9}, Lkotlin/jvm/internal/a0;-><init>()V

    new-instance v10, Lkotlin/jvm/internal/a0;

    invoke-direct {v10}, Lkotlin/jvm/internal/a0;-><init>()V

    move/from16 v19, v1

    new-instance v1, Lkotlin/jvm/internal/w;

    invoke-direct {v1}, Lkotlin/jvm/internal/w;-><init>()V

    move-object/from16 v20, v0

    new-instance v0, Lwd/j;

    move/from16 v22, v12

    move/from16 v12, v19

    move-wide/from16 v23, v13

    move-object/from16 v13, v20

    move-wide/from16 v19, v23

    const/4 v14, 0x0

    invoke-direct/range {v0 .. v10}, Lwd/j;-><init>(Lkotlin/jvm/internal/w;JLkotlin/jvm/internal/z;Lvd/c0;Lkotlin/jvm/internal/z;Lkotlin/jvm/internal/z;Lkotlin/jvm/internal/a0;Lkotlin/jvm/internal/a0;Lkotlin/jvm/internal/a0;)V

    invoke-static {v5, v11, v0}, Lwd/l;->d(Lvd/g;ILpc/p;)V

    cmp-long v0, v2, v17

    if-lez v0, :cond_eb

    iget-boolean v0, v1, Lkotlin/jvm/internal/w;->a:Z

    if-eqz v0, :cond_e3

    goto :goto_eb

    :cond_e3
    new-instance v0, Ljava/io/IOException;

    const-string v1, "bad zip: zip64 extra required but absent"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_eb
    :goto_eb
    int-to-long v0, v12

    invoke-virtual {v5, v0, v1}, Lvd/c0;->readUtf8(J)Ljava/lang/String;

    move-result-object v5

    sget-object v0, Lvd/z;->b:Ljava/lang/String;

    const-string v0, "/"

    invoke-static {v0}, Lvd/z$a;->b(Ljava/lang/String;)Lvd/z;

    move-result-object v1

    invoke-virtual {v1, v13}, Lvd/z;->d(Ljava/lang/String;)Lvd/z;

    move-result-object v3

    invoke-static {v13, v0, v14}, Lxc/l;->q(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    new-instance v2, Lwd/h;

    iget-wide v11, v6, Lkotlin/jvm/internal/z;->a:J

    iget-wide v13, v4, Lkotlin/jvm/internal/z;->a:J

    iget-wide v6, v7, Lkotlin/jvm/internal/z;->a:J

    iget-object v1, v8, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    move-object/from16 v17, v1

    check-cast v17, Ljava/lang/Long;

    iget-object v1, v9, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    move-object/from16 v18, v1

    check-cast v18, Ljava/lang/Long;

    iget-object v1, v10, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Long;

    move-wide v8, v11

    move-wide v10, v13

    move-wide v13, v6

    move-wide/from16 v6, v19

    const v20, 0xe000

    move v4, v0

    move-object/from16 v19, v1

    move/from16 v12, v22

    invoke-direct/range {v2 .. v20}, Lwd/h;-><init>(Lvd/z;ZLjava/lang/String;JJJIJIILjava/lang/Long;Ljava/lang/Long;Ljava/lang/Long;I)V

    return-object v2

    :cond_129
    new-instance v0, Ljava/io/IOException;

    const-string v1, "bad zip: filename contains 0x00"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_131
    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "unsupported zip: general purpose bit flag="

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v2}, Lwd/l;->b(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_149
    new-instance v2, Ljava/io/IOException;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "bad zip: expected "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v1}, Lwd/l;->b(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " but was "

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v0}, Lwd/l;->b(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v2, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v2
.end method

.method public static final d(Lvd/g;ILpc/p;)V
    .registers 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lvd/g;",
            "I",
            "Lpc/p<",
            "-",
            "Ljava/lang/Integer;",
            "-",
            "Ljava/lang/Long;",
            "Lcc/r;",
            ">;)V"
        }
    .end annotation

    int-to-long v0, p1

    :goto_1
    const-wide/16 v2, 0x0

    cmp-long p1, v0, v2

    if-eqz p1, :cond_6c

    const-wide/16 v4, 0x4

    cmp-long p1, v0, v4

    if-ltz p1, :cond_64

    invoke-interface {p0}, Lvd/g;->readShortLe()S

    move-result p1

    const v4, 0xffff

    and-int/2addr p1, v4

    invoke-interface {p0}, Lvd/g;->readShortLe()S

    move-result v4

    int-to-long v4, v4

    const-wide/32 v6, 0xffff

    and-long/2addr v4, v6

    const/4 v6, 0x4

    int-to-long v6, v6

    sub-long/2addr v0, v6

    cmp-long v6, v0, v4

    if-ltz v6, :cond_5c

    invoke-interface {p0, v4, v5}, Lvd/g;->require(J)V

    invoke-interface {p0}, Lvd/g;->getBuffer()Lvd/e;

    move-result-object v6

    iget-wide v6, v6, Lvd/e;->b:J

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    invoke-interface {p2, v8, v9}, Lpc/p;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-interface {p0}, Lvd/g;->getBuffer()Lvd/e;

    move-result-object v8

    iget-wide v8, v8, Lvd/e;->b:J

    add-long/2addr v8, v4

    sub-long/2addr v8, v6

    cmp-long v6, v8, v2

    if-ltz v6, :cond_50

    if-lez v6, :cond_4e

    invoke-interface {p0}, Lvd/g;->getBuffer()Lvd/e;

    move-result-object p1

    invoke-virtual {p1, v8, v9}, Lvd/e;->skip(J)V

    :cond_4e
    sub-long/2addr v0, v4

    goto :goto_1

    :cond_50
    new-instance p0, Ljava/io/IOException;

    const-string p2, "unsupported zip: too many bytes processed for "

    invoke-static {p1, p2}, Landroidx/appcompat/view/menu/r;->f(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_5c
    new-instance p0, Ljava/io/IOException;

    const-string p1, "bad zip: truncated value in extra field"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_64
    new-instance p0, Ljava/io/IOException;

    const-string p1, "bad zip: truncated header in extra field"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_6c
    return-void
.end method

.method public static final e(Lvd/c0;Lwd/h;)Lwd/h;
    .registers 29

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-virtual {v0}, Lvd/c0;->readIntLe()I

    move-result v2

    const v3, 0x4034b50

    if-ne v2, v3, :cond_ac

    const-wide/16 v2, 0x2

    invoke-virtual {v0, v2, v3}, Lvd/c0;->skip(J)V

    invoke-virtual {v0}, Lvd/c0;->readShortLe()S

    move-result v2

    const v3, 0xffff

    and-int v4, v2, v3

    and-int/lit8 v2, v2, 0x1

    if-nez v2, :cond_94

    const-wide/16 v4, 0x12

    invoke-virtual {v0, v4, v5}, Lvd/c0;->skip(J)V

    invoke-virtual {v0}, Lvd/c0;->readShortLe()S

    move-result v2

    int-to-long v4, v2

    const-wide/32 v6, 0xffff

    and-long/2addr v4, v6

    invoke-virtual {v0}, Lvd/c0;->readShortLe()S

    move-result v2

    and-int/2addr v2, v3

    invoke-virtual {v0, v4, v5}, Lvd/c0;->skip(J)V

    if-nez v1, :cond_3d

    int-to-long v1, v2

    invoke-virtual {v0, v1, v2}, Lvd/c0;->skip(J)V

    const/4 v0, 0x0

    return-object v0

    :cond_3d
    new-instance v3, Lkotlin/jvm/internal/a0;

    invoke-direct {v3}, Lkotlin/jvm/internal/a0;-><init>()V

    new-instance v4, Lkotlin/jvm/internal/a0;

    invoke-direct {v4}, Lkotlin/jvm/internal/a0;-><init>()V

    new-instance v5, Lkotlin/jvm/internal/a0;

    invoke-direct {v5}, Lkotlin/jvm/internal/a0;-><init>()V

    new-instance v6, Lwd/k;

    invoke-direct {v6, v0, v3, v4, v5}, Lwd/k;-><init>(Lvd/g;Lkotlin/jvm/internal/a0;Lkotlin/jvm/internal/a0;Lkotlin/jvm/internal/a0;)V

    invoke-static {v0, v2, v6}, Lwd/l;->d(Lvd/g;ILpc/p;)V

    iget-object v0, v3, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    move-object/from16 v24, v0

    check-cast v24, Ljava/lang/Integer;

    iget-object v0, v4, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    move-object/from16 v25, v0

    check-cast v25, Ljava/lang/Integer;

    iget-object v0, v5, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    move-object/from16 v26, v0

    check-cast v26, Ljava/lang/Integer;

    new-instance v6, Lwd/h;

    iget-object v7, v1, Lwd/h;->a:Lvd/z;

    iget-boolean v8, v1, Lwd/h;->b:Z

    iget-object v9, v1, Lwd/h;->c:Ljava/lang/String;

    iget-wide v10, v1, Lwd/h;->d:J

    iget-wide v12, v1, Lwd/h;->e:J

    iget-wide v14, v1, Lwd/h;->f:J

    iget v0, v1, Lwd/h;->g:I

    iget-wide v2, v1, Lwd/h;->h:J

    iget v4, v1, Lwd/h;->i:I

    iget v5, v1, Lwd/h;->j:I

    move/from16 v16, v0

    iget-object v0, v1, Lwd/h;->k:Ljava/lang/Long;

    move-object/from16 v21, v0

    iget-object v0, v1, Lwd/h;->l:Ljava/lang/Long;

    iget-object v1, v1, Lwd/h;->m:Ljava/lang/Long;

    move-object/from16 v22, v0

    move-object/from16 v23, v1

    move-wide/from16 v17, v2

    move/from16 v19, v4

    move/from16 v20, v5

    invoke-direct/range {v6 .. v26}, Lwd/h;-><init>(Lvd/z;ZLjava/lang/String;JJJIJIILjava/lang/Long;Ljava/lang/Long;Ljava/lang/Long;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;)V

    return-object v6

    :cond_94
    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "unsupported zip: general purpose bit flag="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v4}, Lwd/l;->b(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_ac
    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v4, "bad zip: expected "

    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v3}, Lwd/l;->b(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " but was "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v2}, Lwd/l;->b(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
