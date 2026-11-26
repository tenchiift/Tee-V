###### Class ag.j (ag.j)
.class public final synthetic Lag/j;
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

    iput p1, p0, Lag/j;->a:I

    iput-object p2, p0, Lag/j;->b:Ljava/lang/Object;

    iput-object p3, p0, Lag/j;->c:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lfg/c;Landroid/util/JsonReader;)V
    .registers 4

    const/4 v0, 0x4

    iput v0, p0, Lag/j;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lag/j;->c:Ljava/lang/Object;

    iput-object p2, p0, Lag/j;->b:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 47

    move-object/from16 v0, p0

    iget v1, v0, Lag/j;->a:I

    const-wide/16 v2, 0x0

    const/4 v5, 0x0

    const-wide/16 v6, 0x3e8

    const/4 v8, -0x1

    const/4 v9, 0x1

    iget-object v10, v0, Lag/j;->c:Ljava/lang/Object;

    iget-object v11, v0, Lag/j;->b:Ljava/lang/Object;

    packed-switch v1, :pswitch_data_3b2

    check-cast v11, Landroid/util/JsonReader;

    check-cast v10, Ljava/util/ArrayList;

    move-object/from16 v1, p1

    check-cast v1, Ljava/lang/String;

    const-string v2, "keys"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2e

    sget-object v1, Lag/k;->a:Lcc/n;

    new-instance v1, Lah/v;

    const/4 v2, 0x7

    invoke-direct {v1, v2, v11, v10}, Lah/v;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-static {v11, v1}, Lag/k;->g(Landroid/util/JsonReader;Lpc/a;)V

    goto :goto_31

    :cond_2e
    invoke-virtual {v11}, Landroid/util/JsonReader;->skipValue()V

    :goto_31
    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_34
    check-cast v11, Landroid/util/JsonReader;

    check-cast v10, Lkotlin/jvm/internal/a0;

    move-object/from16 v1, p1

    check-cast v1, Ljava/lang/String;

    const-string v2, "user_info"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4f

    sget-object v2, Lag/k;->a:Lcc/n;

    new-instance v2, Lch/e;

    invoke-direct {v2, v10, v11, v1}, Lch/e;-><init>(Lkotlin/jvm/internal/a0;Landroid/util/JsonReader;Ljava/lang/String;)V

    invoke-static {v11, v2}, Lag/k;->d(Landroid/util/JsonReader;Lpc/l;)V

    goto :goto_67

    :cond_4f
    const-string v2, "server_info"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_62

    sget-object v2, Lag/k;->a:Lcc/n;

    new-instance v2, Lvg/s0;

    invoke-direct {v2, v10, v11, v1, v9}, Lvg/s0;-><init>(Lkotlin/jvm/internal/a0;Landroid/util/JsonReader;Ljava/lang/String;I)V

    invoke-static {v11, v2}, Lag/k;->d(Landroid/util/JsonReader;Lpc/l;)V

    goto :goto_67

    :cond_62
    sget-object v1, Lag/g0;->c:Lcc/n;

    invoke-virtual {v11}, Landroid/util/JsonReader;->skipValue()V

    :goto_67
    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_6a
    check-cast v10, Lfg/c;

    check-cast v11, Landroid/util/JsonReader;

    move-object/from16 v1, p1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v2

    const-string v3, ""

    sparse-switch v2, :sswitch_data_3c2

    goto/16 :goto_104

    :sswitch_7d
    const-string v2, "title"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_87

    goto/16 :goto_104

    :cond_87
    invoke-virtual {v11}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v5}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object v1

    new-instance v2, Ljava/lang/String;

    sget-object v4, Lxc/a;->b:Ljava/nio/charset/Charset;

    invoke-direct {v2, v1, v4}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    invoke-static {v2}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_9d

    goto :goto_9e

    :cond_9d
    move-object v3, v1

    :goto_9e
    iput-object v3, v10, Lfg/c;->a:Ljava/lang/String;

    goto/16 :goto_121

    :sswitch_a2
    const-string v2, "start"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_ab

    goto :goto_104

    :cond_ab
    invoke-virtual {v11}, Landroid/util/JsonReader;->nextInt()I

    move-result v1

    int-to-long v1, v1

    mul-long v1, v1, v6

    iput-wide v1, v10, Lfg/c;->g:J

    goto/16 :goto_121

    :sswitch_b6
    const-string v2, "end"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_bf

    goto :goto_104

    :cond_bf
    invoke-virtual {v11}, Landroid/util/JsonReader;->nextInt()I

    move-result v1

    int-to-long v1, v1

    mul-long v1, v1, v6

    iput-wide v1, v10, Lfg/c;->h:J

    goto :goto_121

    :sswitch_c9
    const-string v2, "sub_title"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_d2

    goto :goto_104

    :cond_d2
    invoke-virtual {v11}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v5}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object v1

    new-instance v2, Ljava/lang/String;

    sget-object v4, Lxc/a;->b:Ljava/nio/charset/Charset;

    invoke-direct {v2, v1, v4}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    invoke-static {v2}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_e8

    goto :goto_e9

    :cond_e8
    move-object v3, v1

    :goto_e9
    iput-object v3, v10, Lfg/c;->l:Ljava/lang/String;

    goto :goto_121

    :sswitch_ec
    const-string v2, "stream_id"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_f5

    goto :goto_104

    :cond_f5
    invoke-virtual {v11}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v10, Lfg/c;->i:Ljava/lang/String;

    goto :goto_121

    :sswitch_fc
    const-string v2, "description"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_108

    :goto_104
    invoke-virtual {v11}, Landroid/util/JsonReader;->skipValue()V

    goto :goto_121

    :cond_108
    invoke-virtual {v11}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v5}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object v1

    new-instance v2, Ljava/lang/String;

    sget-object v4, Lxc/a;->b:Ljava/nio/charset/Charset;

    invoke-direct {v2, v1, v4}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    invoke-static {v2}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_11e

    goto :goto_11f

    :cond_11e
    move-object v3, v1

    :goto_11f
    iput-object v3, v10, Lfg/c;->b:Ljava/lang/String;

    :goto_121
    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_124
    check-cast v11, Lsh/p3;

    move-object/from16 v1, p1

    check-cast v1, Lng/c;

    sget-object v1, Lag/g0;->c:Lcc/n;

    iget-object v1, v11, Lsh/p3;->b:Lstudio/scillarium/ottnavigator/ui/views/ListWDesc;

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Number;->longValue()J

    move-result-wide v5

    if-eqz v1, :cond_13e

    new-instance v4, Ljava/lang/ref/WeakReference;

    invoke-direct {v4, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    goto :goto_13f

    :cond_13e
    const/4 v4, 0x0

    :goto_13f
    new-instance v1, Lsh/p3$o;

    invoke-direct {v1, v4, v11, v10}, Lsh/p3$o;-><init>(Ljava/lang/ref/WeakReference;Lsh/p3;Ljava/lang/Object;)V

    cmp-long v4, v5, v2

    if-gtz v4, :cond_154

    sget-object v2, Lag/g0;->c:Lcc/n;

    invoke-virtual {v2}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/Handler;

    invoke-virtual {v2, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_15f

    :cond_154
    sget-object v2, Lag/g0;->c:Lcc/n;

    invoke-virtual {v2}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/Handler;

    invoke-virtual {v2, v1, v5, v6}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :goto_15f
    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_162
    check-cast v11, Lsh/r2$c;

    check-cast v10, Lsh/r2;

    move-object/from16 v1, p1

    check-cast v1, Ljava/lang/String;

    iget-object v2, v11, Lsh/r2$c;->x:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    iput-object v1, v11, Lsh/r2$c;->d:Ljava/lang/String;

    iget-object v2, v11, Lsh/r2$c;->e:Landroid/widget/TextView;

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const-string v2, ";"

    filled-new-array {v2}, [Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x6

    invoke-static {v1, v2, v5, v3}, Lxc/n;->X(Ljava/lang/CharSequence;[Ljava/lang/String;II)Ljava/util/List;

    move-result-object v1

    invoke-virtual {v10, v1, v5}, Lsh/r2;->d(Ljava/util/List;Z)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_187
    check-cast v11, Lkg/z0;

    check-cast v10, Lkg/k;

    move-object/from16 v1, p1

    check-cast v1, Ljava/lang/String;

    invoke-static {v1}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_1c2

    sget-object v1, Lag/g0;->c:Lcc/n;

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Number;->longValue()J

    move-result-wide v4

    new-instance v1, Lkg/w0;

    invoke-direct {v1, v10, v11}, Lkg/w0;-><init>(Lkg/k;Lkg/z0;)V

    cmp-long v6, v4, v2

    if-gtz v6, :cond_1b5

    sget-object v2, Lag/g0;->c:Lcc/n;

    invoke-virtual {v2}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/Handler;

    invoke-virtual {v2, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto/16 :goto_377

    :cond_1b5
    sget-object v2, Lag/g0;->c:Lcc/n;

    invoke-virtual {v2}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/Handler;

    invoke-virtual {v2, v1, v4, v5}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto/16 :goto_377

    :cond_1c2
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    new-instance v8, Ljava/util/HashSet;

    invoke-direct {v8}, Ljava/util/HashSet;-><init>()V

    new-instance v12, Ljava/util/LinkedList;

    invoke-direct {v12}, Ljava/util/LinkedList;-><init>()V

    iget-object v13, v11, Lkg/z0;->n:Ljava/util/List;

    if-eqz v13, :cond_1f8

    check-cast v13, Ljava/lang/Iterable;

    invoke-interface {v13}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v13

    :goto_1db
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-eqz v14, :cond_1f8

    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lkg/z0;

    invoke-static {v11}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v15

    move-wide/from16 v16, v2

    new-instance v2, Lcc/j;

    invoke-direct {v2, v14, v15}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v12, v2}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    move-wide/from16 v2, v16

    goto :goto_1db

    :cond_1f8
    move-wide/from16 v16, v2

    :goto_1fa
    invoke-virtual {v12}, Ljava/util/AbstractCollection;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_208

    invoke-virtual {v12}, Ljava/util/LinkedList;->poll()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcc/j;

    if-nez v2, :cond_20c

    :cond_208
    const/16 v44, 0x1

    goto/16 :goto_2f1

    :cond_20c
    iget-object v3, v2, Lcc/j;->a:Ljava/lang/Object;

    check-cast v3, Lkg/z0;

    iget-object v2, v2, Lcc/j;->b:Ljava/lang/Object;

    check-cast v2, Ljava/util/List;

    iget-boolean v13, v3, Lkg/z0;->v:Z

    iget-object v14, v3, Lkg/z0;->n:Ljava/util/List;

    if-eqz v13, :cond_2ed

    invoke-virtual {v8, v3}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_2ed

    instance-of v13, v3, Lkg/t2;

    if-nez v13, :cond_2ed

    iget-object v13, v3, Lkg/z0;->m:Lpc/l;

    invoke-interface {v13, v10}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/lang/Boolean;

    invoke-virtual {v13}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v13

    if-eqz v13, :cond_2ed

    move-object v13, v14

    check-cast v13, Ljava/util/Collection;

    if-eqz v13, :cond_262

    invoke-interface {v13}, Ljava/util/Collection;->isEmpty()Z

    move-result v13

    if-eqz v13, :cond_23e

    goto :goto_262

    :cond_23e
    check-cast v14, Ljava/lang/Iterable;

    invoke-interface {v14}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v13

    :goto_244
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-eqz v14, :cond_262

    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lkg/z0;

    move-object v15, v2

    check-cast v15, Ljava/util/Collection;

    invoke-static {v15, v3}, Ldc/s;->m0(Ljava/util/Collection;Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object v15

    new-instance v6, Lcc/j;

    invoke-direct {v6, v14, v15}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v12, v6}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    const-wide/16 v6, 0x3e8

    goto :goto_244

    :cond_262
    :goto_262
    iget-object v6, v3, Lkg/z0;->b:Lpc/l;

    if-eqz v6, :cond_2ea

    invoke-interface {v6, v10}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    if-eqz v6, :cond_2ea

    invoke-static {v6}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    if-eqz v6, :cond_2ea

    invoke-static {v6, v1, v9}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v6

    if-ne v6, v9, :cond_2ea

    new-instance v20, Lkg/z0;

    iget-boolean v6, v3, Lkg/z0;->a:Z

    iget-object v7, v3, Lkg/z0;->b:Lpc/l;

    iget-object v13, v3, Lkg/z0;->c:Lpc/l;

    new-instance v14, Ljh/f;

    invoke-direct {v14, v3, v10, v2, v9}, Ljh/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    iget-object v2, v3, Lkg/z0;->e:Lpc/l;

    iget-object v15, v3, Lkg/z0;->f:Lpc/l;

    const/16 v44, 0x1

    iget-object v9, v3, Lkg/z0;->g:Lpc/l;

    iget-object v4, v3, Lkg/z0;->h:Lkg/g3;

    iget-object v0, v3, Lkg/z0;->i:Lcg/z;

    move-object/from16 v29, v0

    iget-object v0, v3, Lkg/z0;->j:Lpc/l;

    move-object/from16 v30, v0

    iget-object v0, v3, Lkg/z0;->k:Lpc/l;

    move-object/from16 v31, v0

    iget-object v0, v3, Lkg/z0;->l:Lpc/l;

    move-object/from16 v32, v0

    iget-object v0, v3, Lkg/z0;->m:Lpc/l;

    move-object/from16 v33, v0

    iget-object v0, v3, Lkg/z0;->n:Ljava/util/List;

    move-object/from16 v34, v0

    iget-object v0, v3, Lkg/z0;->o:Lpc/l;

    move-object/from16 v35, v0

    iget-object v0, v3, Lkg/z0;->p:Lpc/l;

    move-object/from16 v36, v0

    iget-boolean v0, v3, Lkg/z0;->q:Z

    move/from16 v37, v0

    iget-object v0, v3, Lkg/z0;->r:Lpc/l;

    move-object/from16 v38, v0

    iget-boolean v0, v3, Lkg/z0;->s:Z

    move/from16 v39, v0

    iget-boolean v0, v3, Lkg/z0;->t:Z

    move/from16 v40, v0

    iget-boolean v0, v3, Lkg/z0;->u:Z

    iget-boolean v3, v3, Lkg/z0;->v:Z

    const/high16 v43, 0x400000

    move/from16 v41, v0

    move-object/from16 v25, v2

    move/from16 v42, v3

    move-object/from16 v28, v4

    move/from16 v21, v6

    move-object/from16 v22, v7

    move-object/from16 v27, v9

    move-object/from16 v23, v13

    move-object/from16 v24, v14

    move-object/from16 v26, v15

    invoke-direct/range {v20 .. v43}, Lkg/z0;-><init>(ZLpc/l;Lpc/l;Lpc/l;Lpc/l;Lpc/l;Lpc/l;Lkg/g3;Lcg/z;Lpc/l;Lpc/l;Lpc/l;Lpc/l;Ljava/util/List;Lpc/l;Lpc/l;ZLpc/l;ZZZZI)V

    move-object/from16 v0, v20

    invoke-virtual {v5, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :goto_2e3
    move-object/from16 v0, p0

    const-wide/16 v6, 0x3e8

    const/4 v9, 0x1

    goto/16 :goto_1fa

    :cond_2ea
    const/16 v44, 0x1

    goto :goto_2e3

    :cond_2ed
    move-object/from16 v0, p0

    goto/16 :goto_1fa

    :goto_2f1
    invoke-virtual {v5}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_335

    sget-boolean v0, Lvh/m1;->a:Z

    iget-object v0, v10, Lkg/k;->a:Landroid/app/Activity;

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    const v1, 0x7f130197

    const/4 v2, 0x0

    invoke-static {v1, v0, v2}, La3/c;->e(ILandroid/app/Activity;Ljava/lang/Number;)V

    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-static/range {v44 .. v44}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v0

    const-wide/16 v2, 0x3e8

    long-to-double v2, v2

    mul-double v0, v0, v2

    double-to-long v0, v0

    new-instance v2, Lkg/x0;

    invoke-direct {v2, v10, v11}, Lkg/x0;-><init>(Lkg/k;Lkg/z0;)V

    cmp-long v3, v0, v16

    if-gtz v3, :cond_329

    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Handler;

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_377

    :cond_329
    sget-object v3, Lag/g0;->c:Lcc/n;

    invoke-virtual {v3}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/os/Handler;

    invoke-virtual {v3, v2, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_377

    :cond_335
    new-instance v12, Lkg/z0;

    new-instance v14, Lcg/g;

    const/16 v0, 0xd

    invoke-direct {v14, v0}, Lcg/g;-><init>(I)V

    new-instance v0, Ljg/b;

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Ljg/b;-><init>(Ljava/lang/String;I)V

    const/16 v34, 0x0

    const v35, 0x7fdff5

    const/4 v13, 0x0

    const/4 v15, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x0

    const/16 v29, 0x0

    const/16 v30, 0x0

    const/16 v31, 0x0

    const/16 v32, 0x0

    const/16 v33, 0x0

    move-object/from16 v16, v0

    move-object/from16 v26, v5

    invoke-direct/range {v12 .. v35}, Lkg/z0;-><init>(ZLpc/l;Lpc/l;Lpc/l;Lpc/l;Lpc/l;Lpc/l;Lkg/g3;Lcg/z;Lpc/l;Lpc/l;Lpc/l;Lpc/l;Ljava/util/List;Lpc/l;Lpc/l;ZLpc/l;ZZZZI)V

    iget-object v0, v10, Lkg/k;->a:Landroid/app/Activity;

    invoke-virtual {v12, v0, v11}, Lkg/z0;->a(Landroid/app/Activity;Lkg/z0;)V

    :goto_377
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_37a
    check-cast v11, Landroid/util/JsonReader;

    check-cast v10, Lorg/json/JSONObject;

    move-object/from16 v0, p1

    check-cast v0, Ljava/lang/String;

    invoke-virtual {v11}, Landroid/util/JsonReader;->peek()Landroid/util/JsonToken;

    move-result-object v1

    if-nez v1, :cond_38a

    :goto_388
    const/4 v2, 0x1

    goto :goto_393

    :cond_38a
    sget-object v2, Lag/k$a;->a:[I

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    aget v8, v2, v1

    goto :goto_388

    :goto_393
    if-eq v8, v2, :cond_3a8

    const/4 v1, 0x2

    if-eq v8, v1, :cond_3a0

    invoke-virtual {v11}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v10, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_3af

    :cond_3a0
    invoke-virtual {v11}, Landroid/util/JsonReader;->nextDouble()D

    move-result-wide v1

    invoke-virtual {v10, v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    goto :goto_3af

    :cond_3a8
    invoke-virtual {v11}, Landroid/util/JsonReader;->nextBoolean()Z

    move-result v1

    invoke-virtual {v10, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    :goto_3af
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_data_3b2
    .packed-switch 0x0
        :pswitch_37a
        :pswitch_187
        :pswitch_162
        :pswitch_124
        :pswitch_6a
        :pswitch_34
    .end packed-switch

    :sswitch_data_3c2
    .sparse-switch
        -0x66ca7c04 -> :sswitch_fc
        -0x12d00dc6 -> :sswitch_ec
        -0x2856c67 -> :sswitch_c9
        0x188db -> :sswitch_b6
        0x68ac462 -> :sswitch_a2
        0x6942258 -> :sswitch_7d
    .end sparse-switch
.end method
