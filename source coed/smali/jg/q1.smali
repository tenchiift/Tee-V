###### Class jg.q1 (jg.q1)
.class public final synthetic Ljg/q1;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;

.field public final synthetic c:Ljava/lang/Object;

.field public final synthetic d:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V
    .registers 5

    iput p4, p0, Ljg/q1;->a:I

    iput-object p1, p0, Ljg/q1;->b:Ljava/lang/Object;

    iput-object p2, p0, Ljg/q1;->c:Ljava/lang/Object;

    iput-object p3, p0, Ljg/q1;->d:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 19

    move-object/from16 v0, p0

    iget v1, v0, Ljg/q1;->a:I

    const-wide/16 v2, 0x0

    const/4 v4, -0x1

    sget-object v5, Lxa/k;->a:[Ljava/lang/String;

    const/4 v6, 0x0

    iget-object v7, v0, Ljg/q1;->d:Ljava/lang/Object;

    iget-object v8, v0, Ljg/q1;->c:Ljava/lang/Object;

    iget-object v9, v0, Ljg/q1;->b:Ljava/lang/Object;

    packed-switch v1, :pswitch_data_234

    check-cast v9, Ljava/lang/String;

    check-cast v8, Ljava/lang/String;

    check-cast v7, Lvh/r0;

    iget-object v1, v7, Lvh/r0;->b:Log/a0$a;

    invoke-static {v9, v8}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_50

    const-wide v2, 0x95e00000000L

    invoke-static {v2, v3, v5}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v9, v2}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3f

    iget-object v1, v1, Log/a0$a;->m:Lag/z;

    const-wide v2, 0x96300000000L

    invoke-static {v2, v3, v5}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2, v6}, Lag/z;->i(Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_4d

    :cond_3f
    iget-object v1, v1, Log/a0$a;->m:Lag/z;

    const-wide v2, 0x96700000000L

    invoke-static {v2, v3, v5}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2, v9}, Lag/z;->i(Ljava/lang/Object;Ljava/lang/Object;)V

    :goto_4d
    invoke-static {v6}, Lvh/r0;->d(Lpc/a;)V

    :cond_50
    invoke-virtual {v7}, Lvh/r0;->e()V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_56
    check-cast v9, Lsh/h2;

    check-cast v8, Landroid/app/Activity;

    check-cast v7, Ljava/util/List;

    invoke-virtual {v9, v8, v7}, Lsh/h2;->q(Landroid/app/Activity;Ljava/util/List;)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_62
    check-cast v9, Ljava/lang/String;

    check-cast v8, Lsh/q1;

    check-cast v7, Landroid/app/Activity;

    sget-object v1, Lkg/g3;->i:Lkg/g3$a;

    sget-object v5, Lkg/g3;->b1:Lkg/g3;

    invoke-static {v1, v5, v9}, Lkg/g3$a;->c(Lkg/g3$a;Lkg/g3;Ljava/lang/Object;)V

    invoke-virtual {v8}, Lsh/d;->d()V

    new-instance v1, Lsh/q1;

    iget-object v5, v8, Lsh/q1;->e:Lnh/u;

    invoke-direct {v1, v5}, Lsh/q1;-><init>(Lnh/u;)V

    sget-object v5, Lag/g0;->c:Lcc/n;

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Number;->longValue()J

    move-result-wide v4

    new-instance v6, Lsh/q1$g;

    invoke-direct {v6, v1, v7}, Lsh/q1$g;-><init>(Lsh/q1;Landroid/app/Activity;)V

    cmp-long v1, v4, v2

    if-gtz v1, :cond_98

    sget-object v1, Lag/g0;->c:Lcc/n;

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/Handler;

    invoke-virtual {v1, v6}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_a3

    :cond_98
    sget-object v1, Lag/g0;->c:Lcc/n;

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/Handler;

    invoke-virtual {v1, v6, v4, v5}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :goto_a3
    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_a6
    check-cast v9, Lng/c;

    check-cast v8, Log/i;

    check-cast v7, Lpc/a;

    invoke-virtual {v9}, Lng/c;->p()Lah/r;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-wide v2, 0x720f00000000L

    invoke-static {v2, v3, v5}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-virtual {v8}, Ljava/lang/Enum;->name()Ljava/lang/String;

    move-result-object v2

    iput-object v2, v1, Lah/r;->b:Ljava/lang/String;

    sget-object v1, Lcc/r;->a:Lcc/r;

    sget-object v1, Lah/e2;->a:Lah/e2;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v1, Lah/e2;->i:Lah/v1;

    invoke-virtual {v1}, Lah/v1;->m()V

    iput-object v8, v9, Lng/c;->a:Log/i;

    if-eqz v7, :cond_d4

    invoke-interface {v7}, Lpc/a;->invoke()Ljava/lang/Object;

    :cond_d4
    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_d7
    check-cast v9, Lng/c;

    check-cast v8, Landroid/app/Activity;

    check-cast v7, Lpc/a;

    invoke-static {v9, v8, v7}, Loh/u;->a(Lng/c;Landroid/app/Activity;Lpc/a;)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_e3
    check-cast v9, Ljh/j;

    check-cast v8, Lsh/x;

    check-cast v7, Lstudio/scillarium/ottnavigator/f;

    sget-object v1, Lah/e2;->a:Lah/e2;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v1, Lah/e2;->h:Lah/d5;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    if-eqz v9, :cond_fd

    iget-object v5, v9, Ljh/j;->c:Lfg/c;

    invoke-virtual {v5}, Lfg/c;->n()Z

    move-result v5

    if-eqz v5, :cond_101

    :cond_fd
    move-wide/from16 v16, v2

    goto/16 :goto_1ff

    :cond_101
    iget-object v5, v9, Ljh/j;->a:Ljh/j;

    const/4 v10, 0x1

    if-eqz v5, :cond_1dd

    iget-object v5, v5, Ljh/j;->d:Lag/y;

    if-eqz v5, :cond_1dd

    invoke-virtual {v5}, Lag/y;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :goto_10e
    move-object v12, v11

    check-cast v12, Lag/y$a;

    invoke-virtual {v12}, Lag/y$a;->hasNext()Z

    move-result v13

    if-eqz v13, :cond_14b

    invoke-virtual {v12}, Lag/y$a;->next()Ljava/lang/Object;

    move-result-object v12

    move-object v13, v12

    check-cast v13, Ljh/j;

    iget-object v14, v13, Ljh/j;->c:Lfg/c;

    iget-object v14, v14, Lfg/c;->a:Ljava/lang/String;

    iget-object v15, v9, Ljh/j;->c:Lfg/c;

    iget-object v15, v15, Lfg/c;->a:Ljava/lang/String;

    invoke-static {v14, v15}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_146

    iget-object v13, v13, Ljh/j;->c:Lfg/c;

    iget v14, v13, Lfg/c;->j:I

    iget-object v15, v9, Ljh/j;->c:Lfg/c;

    move-wide/from16 v16, v2

    iget v2, v15, Lfg/c;->j:I

    if-ne v14, v2, :cond_148

    iget v2, v13, Lfg/c;->k:I

    iget v3, v15, Lfg/c;->k:I

    if-ne v2, v3, :cond_148

    iget v2, v13, Lfg/c;->m:I

    iget v3, v15, Lfg/c;->m:I

    add-int/2addr v3, v10

    if-ne v2, v3, :cond_148

    goto :goto_14e

    :cond_146
    move-wide/from16 v16, v2

    :cond_148
    move-wide/from16 v2, v16

    goto :goto_10e

    :cond_14b
    move-wide/from16 v16, v2

    move-object v12, v6

    :goto_14e
    check-cast v12, Ljh/j;

    if-eqz v12, :cond_158

    invoke-static {v12}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    goto/16 :goto_201

    :cond_158
    invoke-virtual {v5}, Lag/y;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_15c
    move-object v3, v2

    check-cast v3, Lag/y$a;

    invoke-virtual {v3}, Lag/y$a;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_192

    invoke-virtual {v3}, Lag/y$a;->next()Ljava/lang/Object;

    move-result-object v3

    move-object v11, v3

    check-cast v11, Ljh/j;

    iget-object v12, v11, Ljh/j;->c:Lfg/c;

    iget-object v12, v12, Lfg/c;->a:Ljava/lang/String;

    iget-object v13, v9, Ljh/j;->c:Lfg/c;

    iget-object v13, v13, Lfg/c;->a:Ljava/lang/String;

    invoke-static {v12, v13}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_15c

    iget-object v11, v11, Ljh/j;->c:Lfg/c;

    iget v12, v11, Lfg/c;->j:I

    iget-object v13, v9, Ljh/j;->c:Lfg/c;

    iget v14, v13, Lfg/c;->j:I

    if-ne v12, v14, :cond_15c

    iget v12, v11, Lfg/c;->k:I

    iget v13, v13, Lfg/c;->k:I

    add-int/2addr v13, v10

    if-ne v12, v13, :cond_15c

    iget v11, v11, Lfg/c;->m:I

    if-eqz v11, :cond_193

    if-ne v11, v10, :cond_15c

    goto :goto_193

    :cond_192
    move-object v3, v6

    :cond_193
    :goto_193
    check-cast v3, Ljh/j;

    if-eqz v3, :cond_19c

    invoke-static {v3}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    goto :goto_201

    :cond_19c
    invoke-virtual {v5}, Lag/y;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_1a0
    move-object v3, v2

    check-cast v3, Lag/y$a;

    invoke-virtual {v3}, Lag/y$a;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_1d4

    invoke-virtual {v3}, Lag/y$a;->next()Ljava/lang/Object;

    move-result-object v3

    move-object v5, v3

    check-cast v5, Ljh/j;

    iget-object v11, v5, Ljh/j;->c:Lfg/c;

    iget-object v11, v11, Lfg/c;->a:Ljava/lang/String;

    iget-object v12, v9, Ljh/j;->c:Lfg/c;

    iget-object v12, v12, Lfg/c;->a:Ljava/lang/String;

    invoke-static {v11, v12}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_1a0

    iget-object v5, v5, Ljh/j;->c:Lfg/c;

    iget v11, v5, Lfg/c;->j:I

    iget-object v12, v9, Ljh/j;->c:Lfg/c;

    iget v12, v12, Lfg/c;->j:I

    add-int/2addr v12, v10

    if-ne v11, v12, :cond_1a0

    iget v11, v5, Lfg/c;->k:I

    if-ne v11, v10, :cond_1a0

    iget v5, v5, Lfg/c;->m:I

    if-eqz v5, :cond_1d3

    if-ne v5, v10, :cond_1a0

    :cond_1d3
    move-object v6, v3

    :cond_1d4
    check-cast v6, Ljh/j;

    if-eqz v6, :cond_1df

    invoke-static {v6}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    goto :goto_201

    :cond_1dd
    move-wide/from16 v16, v2

    :cond_1df
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    new-instance v3, Lah/h4;

    const/4 v5, 0x0

    invoke-direct {v3, v5, v9, v2}, Lah/h4;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-static {v1, v10, v3}, Lah/d5;->q(Lah/d5;ZLpc/l;)V

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-le v1, v10, :cond_1fb

    new-instance v1, Lah/j0;

    invoke-direct {v1, v10}, Lah/j0;-><init>(I)V

    invoke-static {v2, v1}, Ldc/p;->S(Ljava/util/List;Ljava/util/Comparator;)V

    :cond_1fb
    sget-object v1, Lag/g0;->c:Lcc/n;

    move-object v1, v2

    goto :goto_201

    :goto_1ff
    sget-object v1, Ldc/u;->a:Ldc/u;

    :goto_201
    invoke-static {v1}, Ldc/s;->c0(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljh/j;

    sget-object v2, Lag/g0;->c:Lcc/n;

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Number;->longValue()J

    move-result-wide v2

    new-instance v4, Lstudio/scillarium/ottnavigator/g$h;

    invoke-direct {v4, v8, v1, v7}, Lstudio/scillarium/ottnavigator/g$h;-><init>(Lsh/x;Ljh/j;Lstudio/scillarium/ottnavigator/f;)V

    cmp-long v1, v2, v16

    if-gtz v1, :cond_226

    sget-object v1, Lag/g0;->c:Lcc/n;

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/Handler;

    invoke-virtual {v1, v4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_231

    :cond_226
    sget-object v1, Lag/g0;->c:Lcc/n;

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/Handler;

    invoke-virtual {v1, v4, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :goto_231
    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_data_234
    .packed-switch 0x0
        :pswitch_e3
        :pswitch_d7
        :pswitch_a6
        :pswitch_62
        :pswitch_56
    .end packed-switch
.end method
