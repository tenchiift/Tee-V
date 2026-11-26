###### Class hh.i (hh.i)
.class public final synthetic Lhh/i;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/l;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;

.field public final synthetic c:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;Ljava/lang/Object;)V
    .registers 4

    iput p1, p0, Lhh/i;->a:I

    iput-object p2, p0, Lhh/i;->b:Ljava/lang/Object;

    iput-object p3, p0, Lhh/i;->c:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/Object;Landroid/util/JsonReader;Ljava/lang/Object;I)V
    .registers 5

    iput p4, p0, Lhh/i;->a:I

    iput-object p1, p0, Lhh/i;->b:Ljava/lang/Object;

    iput-object p2, p0, Lhh/i;->c:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 25

    move-object/from16 v1, p0

    iget v0, v1, Lhh/i;->a:I

    const/4 v2, 0x1

    const-wide/16 v3, 0x3e8

    const/4 v5, 0x0

    sget-object v6, Lxa/k;->a:[Ljava/lang/String;

    iget-object v7, v1, Lhh/i;->c:Ljava/lang/Object;

    iget-object v8, v1, Lhh/i;->b:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_420

    check-cast v8, Lwh/e;

    check-cast v7, Ljava/lang/String;

    move-object/from16 v0, p1

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    sget-object v2, Lag/g0;->c:Lcc/n;

    const/4 v2, -0x1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Number;->longValue()J

    move-result-wide v2

    new-instance v4, Lwh/e$b;

    invoke-direct {v4, v0, v8, v7}, Lwh/e$b;-><init>(ZLwh/e;Ljava/lang/String;)V

    const-wide/16 v5, 0x0

    cmp-long v0, v2, v5

    if-gtz v0, :cond_3f

    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Handler;

    invoke-virtual {v0, v4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_4a

    :cond_3f
    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Handler;

    invoke-virtual {v0, v4, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :goto_4a
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_4d
    check-cast v8, Lfg/c;

    check-cast v7, Landroid/util/JsonReader;

    move-object/from16 v0, p1

    check-cast v0, Ljava/lang/String;

    const-wide v9, 0x3ea200000000L

    invoke-static {v9, v10, v6}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v2

    sparse-switch v2, :sswitch_data_430

    goto/16 :goto_e2

    :sswitch_66
    const-wide v2, 0x3ed100000000L

    invoke-static {v2, v3, v6}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_76

    goto :goto_e2

    :cond_76
    invoke-virtual {v7}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v5}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object v0

    const-wide v2, 0x3ed700000000L

    invoke-static {v2, v3, v6}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    new-instance v2, Ljava/lang/String;

    sget-object v3, Lxc/a;->b:Ljava/nio/charset/Charset;

    invoke-direct {v2, v0, v3}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    invoke-static {v2}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_9c

    const-wide v2, 0x3ee300000000L

    invoke-static {v2, v3, v6}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :cond_9c
    iput-object v0, v8, Lfg/c;->a:Ljava/lang/String;

    goto :goto_103

    :sswitch_9f
    const-wide v9, 0x3eb600000000L

    invoke-static {v9, v10, v6}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_af

    goto :goto_e2

    :cond_af
    invoke-virtual {v7}, Landroid/util/JsonReader;->nextInt()I

    move-result v0

    int-to-long v5, v0

    mul-long v5, v5, v3

    iput-wide v5, v8, Lfg/c;->h:J

    goto :goto_103

    :sswitch_b9
    const-wide v9, 0x3ea600000000L

    invoke-static {v9, v10, v6}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_c9

    goto :goto_e2

    :cond_c9
    invoke-virtual {v7}, Landroid/util/JsonReader;->nextInt()I

    move-result v0

    int-to-long v5, v0

    mul-long v5, v5, v3

    iput-wide v5, v8, Lfg/c;->g:J

    goto :goto_103

    :sswitch_d3
    const-wide v2, 0x3ec500000000L

    invoke-static {v2, v3, v6}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_e6

    :goto_e2
    invoke-virtual {v7}, Landroid/util/JsonReader;->skipValue()V

    goto :goto_103

    :cond_e6
    invoke-virtual {v7}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v5}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object v0

    const-wide v2, 0x3ee400000000L

    invoke-static {v2, v3, v6}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    new-instance v2, Ljava/lang/String;

    sget-object v3, Lxc/a;->b:Ljava/nio/charset/Charset;

    invoke-direct {v2, v0, v3}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    invoke-static {v2}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v8, Lfg/c;->b:Ljava/lang/String;

    :goto_103
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_106
    check-cast v8, Lvg/a1$c;

    check-cast v7, Landroid/util/JsonReader;

    move-object/from16 v0, p1

    check-cast v0, Ljava/lang/String;

    const-string v2, "category_id"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_11d

    invoke-virtual {v7}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v8, Lvg/a1$c;->a:Ljava/lang/String;

    goto :goto_12f

    :cond_11d
    const-string v2, "category_name"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_12c

    invoke-virtual {v7}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v8, Lvg/a1$c;->b:Ljava/lang/String;

    goto :goto_12f

    :cond_12c
    invoke-virtual {v7}, Landroid/util/JsonReader;->skipValue()V

    :goto_12f
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_132
    check-cast v8, Landroid/util/JsonReader;

    check-cast v7, Lkotlin/jvm/internal/a0;

    move-object/from16 v0, p1

    check-cast v0, Ljava/lang/String;

    const-wide v2, 0x491900000000L

    invoke-static {v2, v3, v6}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v2, 0x491e00000000L

    invoke-static {v2, v3, v6}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_165

    const-wide v2, 0x492300000000L

    invoke-static {v2, v3, v6}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_161

    goto :goto_165

    :cond_161
    invoke-virtual {v8}, Landroid/util/JsonReader;->skipValue()V

    goto :goto_16f

    :cond_165
    :goto_165
    sget-object v2, Lag/k;->a:Lcc/n;

    new-instance v2, Lvg/s0;

    invoke-direct {v2, v7, v8, v0, v5}, Lvg/s0;-><init>(Lkotlin/jvm/internal/a0;Landroid/util/JsonReader;Ljava/lang/String;I)V

    invoke-static {v8, v2}, Lag/k;->d(Landroid/util/JsonReader;Lpc/l;)V

    :goto_16f
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_172
    check-cast v8, Landroid/util/JsonReader;

    check-cast v7, Ljava/util/HashMap;

    move-object/from16 v0, p1

    check-cast v0, Ljava/lang/String;

    const-wide v2, 0x3d7800000000L

    invoke-static {v2, v3, v6}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-virtual {v8}, Landroid/util/JsonReader;->peek()Landroid/util/JsonToken;

    move-result-object v2

    sget-object v3, Landroid/util/JsonToken;->BEGIN_ARRAY:Landroid/util/JsonToken;

    if-ne v2, v3, :cond_18e

    invoke-virtual {v8}, Landroid/util/JsonReader;->skipValue()V

    goto :goto_195

    :cond_18e
    invoke-virtual {v8}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v7, v0, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :goto_195
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_198
    check-cast v8, Ljh/g$a;

    check-cast v7, Landroid/util/JsonReader;

    move-object/from16 v0, p1

    check-cast v0, Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v3

    const v4, -0x3da724b7

    if-eq v3, v4, :cond_204

    const v4, 0x337a8b

    if-eq v3, v4, :cond_1ec

    const v4, 0x5ceba77

    if-eq v3, v4, :cond_1b4

    goto :goto_20c

    :cond_1b4
    const-string v3, "files"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1bd

    goto :goto_20c

    :cond_1bd
    :try_start_1bd
    invoke-virtual {v7}, Landroid/util/JsonReader;->peek()Landroid/util/JsonToken;
    :try_end_1c0
    .catch Ljava/io/EOFException; {:try_start_1bd .. :try_end_1c0} :catch_1e5

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v7}, Landroid/util/JsonReader;->beginArray()V

    :goto_1c8
    invoke-virtual {v7}, Landroid/util/JsonReader;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1e1

    new-instance v3, Ljh/g$b;

    invoke-direct {v3}, Ljh/g$b;-><init>()V

    sget-object v4, Lag/k;->a:Lcc/n;

    new-instance v4, Lah/h4;

    invoke-direct {v4, v2, v3, v7}, Lah/h4;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-static {v7, v4}, Lag/k;->d(Landroid/util/JsonReader;Lpc/l;)V

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1c8

    :cond_1e1
    invoke-virtual {v7}, Landroid/util/JsonReader;->endArray()V

    goto :goto_1e9

    :catch_1e5
    sget-object v0, Lag/g0;->c:Lcc/n;

    sget-object v0, Ldc/u;->a:Ldc/u;

    :goto_1e9
    iput-object v0, v8, Ljh/g$a;->c:Ljava/lang/Object;

    goto :goto_216

    :cond_1ec
    const-string v2, "name"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1f5

    goto :goto_20c

    :cond_1f5
    invoke-virtual {v7}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lxc/n;->l0(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v8, Ljh/g$a;->b:Ljava/lang/String;

    goto :goto_216

    :cond_204
    const-string v2, "number"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_210

    :goto_20c
    invoke-virtual {v7}, Landroid/util/JsonReader;->skipValue()V

    goto :goto_216

    :cond_210
    invoke-virtual {v7}, Landroid/util/JsonReader;->nextInt()I

    move-result v0

    iput v0, v8, Ljh/g$a;->a:I

    :goto_216
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_219
    check-cast v8, Lhh/o;

    iget-object v0, v8, Lhh/o;->e:Landroid/util/SparseArray;

    move-object v10, v7

    check-cast v10, Lhh/m;

    move-object/from16 v11, p1

    check-cast v11, Lhh/z;

    const-string v14, "s)"

    const-string v15, ": end ("

    invoke-virtual {v11}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v7, v11, Lhh/z;->b:Ljava/lang/String;

    const-wide v12, 0x1d5a00000000L

    invoke-static {v12, v13, v6}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    iget-object v9, v11, Lhh/z;->c:Ljava/util/List;

    if-nez v9, :cond_240

    iget-object v0, v8, Lhh/o;->f:Lhh/o$a;

    :goto_23b
    move-object v9, v0

    move-wide/from16 v17, v3

    goto/16 :goto_2b8

    :cond_240
    invoke-interface {v9}, Ljava/util/List;->size()I

    move-result v12

    if-ne v12, v2, :cond_257

    invoke-static {v9}, Ldc/s;->b0(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lhh/o$a;

    goto :goto_23b

    :cond_257
    check-cast v9, Ljava/lang/Iterable;

    new-instance v12, Ljava/util/ArrayList;

    invoke-direct {v12}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v9}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :cond_262
    :goto_262
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    if-eqz v13, :cond_27e

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/lang/Number;

    invoke-virtual {v13}, Ljava/lang/Number;->intValue()I

    move-result v13

    invoke-virtual {v0, v13}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lhh/o$a;

    if-eqz v13, :cond_262

    invoke-virtual {v12, v13}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_262

    :cond_27e
    invoke-virtual {v12}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v9, 0x2

    if-ge v0, v9, :cond_28c

    invoke-static {v12}, Ldc/s;->c0(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lhh/o$a;

    goto :goto_23b

    :cond_28c
    new-instance v0, Ljava/util/ArrayList;

    const/16 v9, 0x3e8

    invoke-direct {v0, v9}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {v12}, Ljava/util/ArrayList;->size()I

    move-result v9

    const/4 v13, 0x0

    :goto_298
    if-ge v13, v9, :cond_2b0

    invoke-virtual {v12, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v16

    add-int/lit8 v13, v13, 0x1

    move-wide/from16 v17, v3

    move-object/from16 v3, v16

    check-cast v3, Lhh/o$a;

    iget-object v3, v3, Lhh/o$a;->a:Ljava/util/List;

    check-cast v3, Ljava/util/Collection;

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    move-wide/from16 v3, v17

    goto :goto_298

    :cond_2b0
    move-wide/from16 v17, v3

    new-instance v3, Lhh/o$a;

    invoke-direct {v3, v0, v2}, Lhh/o$a;-><init>(Ljava/util/List;Z)V

    move-object v9, v3

    :goto_2b8
    if-eqz v9, :cond_41c

    iget-object v0, v9, Lhh/o$a;->a:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_2c4

    goto/16 :goto_41c

    :cond_2c4
    move-object v12, v11

    move-object v11, v9

    invoke-virtual {v12}, Lhh/z;->a()Ljava/lang/String;

    move-result-object v9

    move-object v0, v7

    new-instance v7, Lhh/j;

    const/4 v13, 0x0

    invoke-direct/range {v7 .. v13}, Lhh/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    move-object v3, v7

    move-object v2, v9

    if-nez v0, :cond_2dc

    invoke-virtual {v3}, Lhh/j;->invoke()Ljava/lang/Object;

    sget-object v0, Lcc/r;->a:Lcc/r;

    goto/16 :goto_41e

    :cond_2dc
    invoke-static {v0}, Lxc/n;->J(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_2e6

    sget-object v0, Lcc/r;->a:Lcc/r;

    goto/16 :goto_41e

    :cond_2e6
    const/16 v4, 0x2e

    invoke-static {v0, v4}, Lxc/n;->z(Ljava/lang/CharSequence;C)Z

    move-result v4

    if-nez v4, :cond_2f2

    sget-object v0, Lcc/r;->a:Lcc/r;

    goto/16 :goto_41e

    :cond_2f2
    iget-object v4, v8, Lhh/o;->i:Ljava/util/concurrent/CopyOnWriteArrayList;

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v9, "loading epg source "

    invoke-direct {v7, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v9, "\u2026"

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v4, v7}, Ljava/util/concurrent/CopyOnWriteArrayList;->add(Ljava/lang/Object;)Z

    new-instance v10, Lhh/n;

    invoke-direct {v10, v8, v12}, Lhh/n;-><init>(Lhh/o;Lhh/z;)V

    sget-object v7, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v19

    sget-wide v21, Lag/g0;->a:J

    add-long v19, v19, v21

    :try_start_319
    new-instance v7, Lhh/k;

    move-object v9, v11

    move-object v11, v12

    const/4 v12, 0x0

    invoke-direct/range {v7 .. v12}, Lhh/k;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V
    :try_end_321
    .catch Ljava/lang/Exception; {:try_start_319 .. :try_end_321} :catch_38f
    .catchall {:try_start_319 .. :try_end_321} :catchall_38b

    move-object v12, v11

    move-object/from16 p1, v10

    const-wide v9, 0xad300000000L

    :try_start_329
    invoke-static {v9, v10, v6}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v9, 0xad700000000L

    invoke-static {v9, v10, v6}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v0, v6, v5}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v5

    if-eqz v5, :cond_33c

    goto :goto_34a

    :cond_33c
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "http://"

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_34a
    new-instance v5, Lhh/f;

    invoke-direct {v5, v0}, Lhh/f;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7}, Lhh/k;->invoke()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lhh/g0;

    invoke-virtual {v5, v0, v8, v12, v3}, Lhh/f;->b(Lhh/g0;Lhh/o;Lhh/z;Lhh/j;)I

    move-result v0

    if-eqz v0, :cond_364

    invoke-static {v12, v8, v7, v0}, Lhh/m;->c(Lhh/z;Lhh/o;Lhh/k;I)V
    :try_end_35e
    .catch Ljava/lang/Exception; {:try_start_329 .. :try_end_35e} :catch_362
    .catchall {:try_start_329 .. :try_end_35e} :catchall_35f

    goto :goto_364

    :catchall_35f
    move-exception v0

    goto/16 :goto_3f3

    :catch_362
    move-exception v0

    goto :goto_392

    :cond_364
    :goto_364
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    sget-wide v7, Lag/g0;->a:J

    add-long/2addr v5, v7

    sub-long v5, v5, v19

    div-long v5, v5, v17

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    :goto_374
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual/range {p1 .. p1}, Lhh/n;->b()V

    goto :goto_3f0

    :catchall_38b
    move-exception v0

    move-object/from16 p1, v10

    goto :goto_3f3

    :catch_38f
    move-exception v0

    move-object/from16 p1, v10

    :goto_392
    :try_start_392
    instance-of v3, v0, Ljava/net/SocketTimeoutException;

    if-eqz v3, :cond_3a4

    sget-object v3, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v3

    const v5, 0x7f130190

    invoke-virtual {v3, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    goto :goto_3c4

    :cond_3a4
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ":"

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    :goto_3c4
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, ": ERR:"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/util/concurrent/CopyOnWriteArrayList;->add(Ljava/lang/Object;)Z

    const/4 v3, 0x0

    invoke-static {v0, v3}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V
    :try_end_3df
    .catchall {:try_start_392 .. :try_end_3df} :catchall_35f

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    sget-wide v7, Lag/g0;->a:J

    add-long/2addr v5, v7

    sub-long v5, v5, v19

    div-long v5, v5, v17

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    goto :goto_374

    :goto_3f0
    sget-object v0, Lcc/r;->a:Lcc/r;

    goto :goto_41e

    :goto_3f3
    sget-object v3, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    sget-wide v7, Lag/g0;->a:J

    add-long/2addr v5, v7

    sub-long v5, v5, v19

    div-long v5, v5, v17

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v2}, Ljava/util/concurrent/CopyOnWriteArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual/range {p1 .. p1}, Lhh/n;->b()V

    throw v0

    :cond_41c
    :goto_41c
    sget-object v0, Lcc/r;->a:Lcc/r;

    :goto_41e
    return-object v0

    nop

    :pswitch_data_420
    .packed-switch 0x0
        :pswitch_219
        :pswitch_198
        :pswitch_172
        :pswitch_132
        :pswitch_106
        :pswitch_4d
    .end packed-switch

    :sswitch_data_430
    .sparse-switch
        -0x66ca7c04 -> :sswitch_d3
        -0x5b03aa87 -> :sswitch_b9
        -0x51606ee7 -> :sswitch_9f
        0x6942258 -> :sswitch_66
    .end sparse-switch
.end method
