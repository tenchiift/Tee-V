###### Class vg.g (vg.g)
.class public final Lvg/g;
.super Lvg/x;


# instance fields
.field public final u:Z


# direct methods
.method public constructor <init>()V
    .registers 5

    const/16 v0, 0x9

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    new-instance v1, Lbg/c;

    const/16 v2, 0xe

    invoke-direct {v1, v2}, Lbg/c;-><init>(I)V

    const/4 v2, 0x3

    const/4 v3, 0x0

    invoke-direct {p0, v3, v0, v1, v2}, Lvg/x;-><init>(Ljava/lang/Integer;Ljava/lang/Integer;Lpc/a;I)V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lvg/g;->u:Z

    return-void
.end method


# virtual methods
.method public final H(Ljava/util/List;Lhh/o;Lhh/n;)V
    .registers 31

    move-object/from16 v0, p3

    const/4 v1, 0x5

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/16 v2, 0xa

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x2

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const/16 v5, 0x28

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    const-wide v6, 0x322600000000L

    sget-object v8, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v6, v7, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v6, 0x322f00000000L

    invoke-static {v6, v7, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v6, 0x323500000000L

    invoke-static {v6, v7, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-interface/range {p1 .. p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_36
    :goto_36
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_230

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lng/e;

    sget-object v9, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v9

    sget-wide v11, Lag/g0;->a:J

    add-long/2addr v9, v11

    iget-object v11, v7, Lng/e;->c:Ljava/lang/String;

    invoke-virtual {v11}, Ljava/lang/String;->hashCode()I

    move-result v12

    const-wide/16 v15, 0x1

    sparse-switch v12, :sswitch_data_232

    goto :goto_36

    :sswitch_57
    const/16 p1, 0x1

    const/16 p2, 0x0

    const-wide v13, 0x326200000000L

    invoke-static {v13, v14, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_36

    new-instance v17, Lfg/c;

    invoke-static {v2}, Lag/h0;->t(Ljava/lang/Integer;)J

    move-result-wide v11

    sub-long v19, v9, v11

    invoke-static {v4}, Lag/h0;->s(Ljava/lang/Number;)J

    move-result-wide v11

    add-long/2addr v11, v9

    invoke-static {v5}, Lag/h0;->t(Ljava/lang/Integer;)J

    move-result-wide v13

    add-long/2addr v13, v11

    sub-long v21, v13, v15

    iget-object v11, v7, Lng/e;->a:Ljava/lang/String;

    const-wide v12, 0x326a00000000L

    invoke-static {v12, v13, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v24

    const-wide v12, 0x328700000000L

    invoke-static {v12, v13, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v25

    const/16 v18, 0x0

    move-object/from16 v23, v11

    invoke-direct/range {v17 .. v25}, Lfg/c;-><init>(IJJLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    new-instance v18, Lfg/c;

    invoke-static {v4}, Lag/h0;->s(Ljava/lang/Number;)J

    move-result-wide v11

    add-long/2addr v11, v9

    invoke-static {v5}, Lag/h0;->t(Ljava/lang/Integer;)J

    move-result-wide v13

    add-long v20, v13, v11

    invoke-static {v1}, Lag/h0;->s(Ljava/lang/Number;)J

    move-result-wide v11

    add-long/2addr v11, v9

    invoke-static {v5}, Lag/h0;->t(Ljava/lang/Integer;)J

    move-result-wide v9

    add-long v22, v9, v11

    iget-object v9, v7, Lng/e;->a:Ljava/lang/String;

    const-wide v10, 0x32ac00000000L

    invoke-static {v10, v11, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v25

    const-wide v10, 0x32c900000000L

    invoke-static {v10, v11, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v26

    const/16 v19, 0x0

    move-object/from16 v24, v9

    invoke-direct/range {v18 .. v26}, Lfg/c;-><init>(IJJLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    new-array v9, v3, [Lfg/c;

    aput-object v17, v9, p2

    aput-object v18, v9, p1

    invoke-static {v9}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v9

    invoke-virtual {v0, v9, v7}, Lhh/n;->a(Ljava/util/List;Lng/e;)V

    goto/16 :goto_36

    :sswitch_db
    const/16 p1, 0x1

    const/16 p2, 0x0

    const-wide v12, 0x324500000000L

    invoke-static {v12, v13, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_f0

    goto/16 :goto_36

    :cond_f0
    new-instance v17, Lfg/c;

    invoke-static {v2}, Lag/h0;->t(Ljava/lang/Integer;)J

    move-result-wide v11

    sub-long v19, v9, v11

    invoke-static {v4}, Lag/h0;->s(Ljava/lang/Number;)J

    move-result-wide v11

    add-long/2addr v11, v9

    invoke-static {v5}, Lag/h0;->t(Ljava/lang/Integer;)J

    move-result-wide v13

    add-long/2addr v13, v11

    sub-long v21, v13, v15

    iget-object v11, v7, Lng/e;->a:Ljava/lang/String;

    const-wide v12, 0x33fd00000000L

    invoke-static {v12, v13, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v24

    const-wide v12, 0x340d00000000L

    invoke-static {v12, v13, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v25

    const/16 v18, 0x7d6

    move-object/from16 v23, v11

    invoke-direct/range {v17 .. v25}, Lfg/c;-><init>(IJJLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    new-instance v18, Lfg/c;

    invoke-static {v4}, Lag/h0;->s(Ljava/lang/Number;)J

    move-result-wide v11

    add-long/2addr v11, v9

    invoke-static {v5}, Lag/h0;->t(Ljava/lang/Integer;)J

    move-result-wide v13

    add-long v20, v13, v11

    invoke-static {v1}, Lag/h0;->s(Ljava/lang/Number;)J

    move-result-wide v11

    add-long/2addr v11, v9

    invoke-static {v5}, Lag/h0;->t(Ljava/lang/Integer;)J

    move-result-wide v9

    add-long v22, v9, v11

    iget-object v9, v7, Lng/e;->a:Ljava/lang/String;

    const-wide v10, 0x344c00000000L

    invoke-static {v10, v11, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v25

    const-wide v10, 0x345c00000000L

    invoke-static {v10, v11, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v26

    const/16 v19, 0x7d6

    move-object/from16 v24, v9

    invoke-direct/range {v18 .. v26}, Lfg/c;-><init>(IJJLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    new-array v9, v3, [Lfg/c;

    aput-object v17, v9, p2

    aput-object v18, v9, p1

    invoke-static {v9}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v9

    invoke-virtual {v0, v9, v7}, Lhh/n;->a(Ljava/util/List;Lng/e;)V

    goto/16 :goto_36

    :sswitch_161
    const-wide v12, 0x325500000000L

    invoke-static {v12, v13, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_172

    goto/16 :goto_36

    :cond_172
    new-instance v17, Lfg/c;

    invoke-static {v5}, Lag/h0;->t(Ljava/lang/Integer;)J

    move-result-wide v11

    sub-long v19, v9, v11

    invoke-static {v4}, Lag/h0;->s(Ljava/lang/Number;)J

    move-result-wide v11

    add-long/2addr v11, v9

    invoke-static {v5}, Lag/h0;->t(Ljava/lang/Integer;)J

    move-result-wide v9

    add-long/2addr v9, v11

    sub-long v21, v9, v15

    iget-object v9, v7, Lng/e;->a:Ljava/lang/String;

    const-wide v10, 0x33ba00000000L

    invoke-static {v10, v11, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v24

    const-wide v10, 0x33d000000000L

    invoke-static {v10, v11, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v25

    const/16 v18, 0x0

    move-object/from16 v23, v9

    invoke-direct/range {v17 .. v25}, Lfg/c;-><init>(IJJLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-static/range {v17 .. v17}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v9

    invoke-virtual {v0, v9, v7}, Lhh/n;->a(Ljava/util/List;Lng/e;)V

    goto/16 :goto_36

    :sswitch_1aa
    const/16 p1, 0x1

    const/16 p2, 0x0

    const-wide v12, 0x323e00000000L

    invoke-static {v12, v13, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_1bf

    goto/16 :goto_36

    :cond_1bf
    new-instance v17, Lfg/c;

    invoke-static {v2}, Lag/h0;->t(Ljava/lang/Integer;)J

    move-result-wide v11

    sub-long v19, v9, v11

    invoke-static {v4}, Lag/h0;->s(Ljava/lang/Number;)J

    move-result-wide v11

    add-long/2addr v11, v9

    invoke-static {v5}, Lag/h0;->t(Ljava/lang/Integer;)J

    move-result-wide v13

    add-long/2addr v13, v11

    sub-long v21, v13, v15

    iget-object v11, v7, Lng/e;->a:Ljava/lang/String;

    const-wide v12, 0x32ee00000000L

    invoke-static {v12, v13, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v24

    const-wide v12, 0x331600000000L

    invoke-static {v12, v13, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v25

    const/16 v18, 0x7de

    move-object/from16 v23, v11

    invoke-direct/range {v17 .. v25}, Lfg/c;-><init>(IJJLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    new-instance v18, Lfg/c;

    invoke-static {v4}, Lag/h0;->s(Ljava/lang/Number;)J

    move-result-wide v11

    add-long/2addr v11, v9

    invoke-static {v5}, Lag/h0;->t(Ljava/lang/Integer;)J

    move-result-wide v13

    add-long v20, v13, v11

    invoke-static {v1}, Lag/h0;->s(Ljava/lang/Number;)J

    move-result-wide v11

    add-long/2addr v11, v9

    invoke-static {v5}, Lag/h0;->t(Ljava/lang/Integer;)J

    move-result-wide v9

    add-long v22, v9, v11

    iget-object v9, v7, Lng/e;->a:Ljava/lang/String;

    const-wide v10, 0x335400000000L

    invoke-static {v10, v11, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v25

    const-wide v10, 0x337c00000000L

    invoke-static {v10, v11, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v26

    const/16 v19, 0x7de

    move-object/from16 v24, v9

    invoke-direct/range {v18 .. v26}, Lfg/c;-><init>(IJJLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    new-array v9, v3, [Lfg/c;

    aput-object v17, v9, p2

    aput-object v18, v9, p1

    invoke-static {v9}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v9

    invoke-virtual {v0, v9, v7}, Lhh/n;->a(Ljava/util/List;Lng/e;)V

    goto/16 :goto_36

    :cond_230
    return-void

    nop

    :sswitch_data_232
    .sparse-switch
        -0x7efd84da -> :sswitch_1aa
        0x2aaabdbd -> :sswitch_161
        0x5c4ebbbb -> :sswitch_db
        0x5cc7e2bf -> :sswitch_57
    .end sparse-switch
.end method

.method public final P(Ljava/lang/String;)Ljava/io/BufferedReader;
    .registers 6

    const-wide v0, 0x2fd300000000L

    sget-object p1, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, p1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    new-instance v0, Ljava/io/BufferedReader;

    new-instance v1, Ljava/io/StringReader;

    const-wide v2, 0x2fdc00000000L

    invoke-static {v2, v3, p1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, p1}, Ljava/io/StringReader;-><init>(Ljava/lang/String;)V

    invoke-direct {v0, v1}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    return-object v0
.end method

.method public final Q(Ljava/lang/String;)Ljava/io/BufferedReader;
    .registers 6

    const-wide v0, 0x2b2300000000L

    sget-object p1, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, p1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    new-instance v0, Ljava/io/BufferedReader;

    new-instance v1, Ljava/io/StringReader;

    const-wide v2, 0x2b2d00000000L

    invoke-static {v2, v3, p1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, p1}, Ljava/io/StringReader;-><init>(Ljava/lang/String;)V

    invoke-direct {v0, v1}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    return-object v0
.end method

.method public final S(Lng/e;Ljava/util/Map;)Z
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lng/e;",
            "Ljava/util/Map<",
            "Lfh/g$b;",
            "Ljava/lang/String;",
            ">;)Z"
        }
    .end annotation

    const-wide p1, 0x2fcb00000000L

    sget-object v0, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {p1, p2, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide p1, 0x2fce00000000L

    invoke-static {p1, p2, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const/4 p1, 0x1

    return p1
.end method

.method public final n()Z
    .registers 2

    iget-boolean v0, p0, Lvg/g;->u:Z

    return v0
.end method
