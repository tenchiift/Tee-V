###### Class ah.v (ah.v)
.class public final synthetic Lah/v;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;

.field public final synthetic c:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;Ljava/lang/Object;)V
    .registers 4

    iput p1, p0, Lah/v;->a:I

    iput-object p2, p0, Lah/v;->b:Ljava/lang/Object;

    iput-object p3, p0, Lah/v;->c:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 28

    move-object/from16 v0, p0

    iget v1, v0, Lah/v;->a:I

    const-wide/16 v2, 0x0

    const/4 v4, -0x1

    const/4 v5, 0x2

    const/4 v6, 0x0

    const/4 v7, 0x1

    const/4 v8, 0x0

    packed-switch v1, :pswitch_data_540

    iget-object v1, v0, Lah/v;->b:Ljava/lang/Object;

    check-cast v1, Lwh/e;

    iget-object v2, v0, Lah/v;->c:Ljava/lang/Object;

    check-cast v2, Lwh/t0$b;

    iget-object v3, v1, Lwh/e;->a:Landroid/app/Activity;

    iget-object v4, v2, Lwh/t0$b;->a:Ljava/lang/String;

    new-instance v9, Lsh/h;

    const/4 v5, 0x6

    invoke-direct {v9, v4, v8, v5}, Lsh/h;-><init>(Ljava/lang/String;Lpc/a;I)V

    iput-boolean v7, v9, Lsh/h;->b:Z

    new-instance v4, Lwh/u;

    invoke-direct {v4, v1}, Lwh/u;-><init>(Lwh/e;)V

    iput-object v4, v9, Lsh/h;->m:Lpc/a;

    sget-object v4, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v4

    const v5, 0x7f130066

    invoke-virtual {v4, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v10

    sget-object v4, Lxa/j;->a:[Ljava/lang/String;

    const-wide v6, 0x83400000000L

    invoke-static {v6, v7, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const/16 v6, 0x1d9

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v16

    new-instance v6, Lwh/v;

    invoke-direct {v6, v1, v2}, Lwh/v;-><init>(Lwh/e;Lwh/t0$b;)V

    const v26, 0xffbe

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    move-object/from16 v25, v6

    invoke-static/range {v9 .. v26}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    sget-object v6, Log/a0;->c:Ljava/util/List;

    check-cast v6, Ljava/util/Collection;

    invoke-interface {v6}, Ljava/util/Collection;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_c5

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v6

    invoke-virtual {v6, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v5

    const-wide v6, 0x84400000000L

    invoke-static {v6, v7, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const v6, 0x7f13017a

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v7

    invoke-virtual {v7, v6}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v6

    const-wide v7, 0x85400000000L

    invoke-static {v7, v8, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-string v7, " ("

    const-string v8, ")"

    invoke-static {v5, v7, v6, v8}, Lcom/applovin/impl/v8;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    const/16 v5, 0x4e0

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v16

    new-instance v5, Lwh/w;

    invoke-direct {v5, v1, v2}, Lwh/w;-><init>(Lwh/e;Lwh/t0$b;)V

    const v26, 0xffbe

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    move-object/from16 v25, v5

    invoke-static/range {v9 .. v26}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    :cond_c5
    const v5, 0x7f130145

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v6

    invoke-virtual {v6, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v10

    const-wide v5, 0x86400000000L

    invoke-static {v5, v6, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const/16 v4, 0x9e5

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v16

    new-instance v4, Lwh/z;

    invoke-direct {v4, v1, v2}, Lwh/z;-><init>(Lwh/e;Lwh/t0$b;)V

    const v26, 0xffbe

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    move-object/from16 v25, v4

    invoke-static/range {v9 .. v26}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    invoke-virtual {v9, v3}, Lsh/h;->g(Landroid/app/Activity;)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_106
    iget-object v1, v0, Lah/v;->b:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    iget-object v2, v0, Lah/v;->c:Ljava/lang/Object;

    check-cast v2, Lwh/k;

    sget-object v3, Lwh/a;->a:Lwh/t0;

    if-eqz v3, :cond_163

    iget-object v3, v3, Lwh/t0;->a:Ljava/lang/String;

    if-nez v3, :cond_117

    goto :goto_163

    :cond_117
    sget-object v4, Lxa/j;->a:[Ljava/lang/String;

    const-wide v8, 0x39900000000L

    invoke-static {v8, v9, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    new-instance v9, Lcc/j;

    invoke-direct {v9, v8, v3}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const-wide v10, 0x3a100000000L

    invoke-static {v10, v11, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v8, Lcc/j;

    invoke-direct {v8, v3, v1}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    new-array v1, v5, [Lcc/j;

    aput-object v9, v1, v6

    aput-object v8, v1, v7

    invoke-static {v1}, Ldc/b0;->g([Lcc/j;)Ljava/util/Map;

    move-result-object v1

    new-instance v3, Lzf/a;

    const-wide v7, 0x3a800000000L

    invoke-static {v7, v8, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-wide v7, 0x3b000000000L

    invoke-static {v7, v8, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v5, v4, v1, v6}, Lzf/a;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Z)V

    new-instance v1, Lah/c0;

    const/16 v4, 0x9

    invoke-direct {v1, v2, v4}, Lah/c0;-><init>(Ljava/lang/Object;I)V

    invoke-static {v1, v3}, Lwh/a;->a(Lpc/l;Lzf/a;)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    goto :goto_165

    :cond_163
    :goto_163
    sget-object v1, Lcc/r;->a:Lcc/r;

    :goto_165
    return-object v1

    :pswitch_166
    iget-object v1, v0, Lah/v;->b:Ljava/lang/Object;

    check-cast v1, Landroid/util/JsonReader;

    iget-object v2, v0, Lah/v;->c:Ljava/lang/Object;

    check-cast v2, Ljava/util/ArrayList;

    sget-object v3, Lag/k;->a:Lcc/n;

    new-instance v3, Lmg/s;

    invoke-direct {v3, v2, v1}, Lmg/s;-><init>(Ljava/util/ArrayList;Landroid/util/JsonReader;)V

    invoke-static {v1, v3}, Lag/k;->d(Landroid/util/JsonReader;Lpc/l;)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_17b
    iget-object v1, v0, Lah/v;->b:Ljava/lang/Object;

    check-cast v1, Lsh/p3;

    iget-object v5, v0, Lah/v;->c:Ljava/lang/Object;

    sget-object v6, Lag/g0;->c:Lcc/n;

    iget-object v6, v1, Lsh/p3;->b:Lstudio/scillarium/ottnavigator/ui/views/ListWDesc;

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Number;->longValue()J

    move-result-wide v9

    if-eqz v6, :cond_194

    new-instance v8, Ljava/lang/ref/WeakReference;

    invoke-direct {v8, v6}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    :cond_194
    new-instance v4, Lsh/p3$p;

    invoke-direct {v4, v8, v1, v5}, Lsh/p3$p;-><init>(Ljava/lang/ref/WeakReference;Lsh/p3;Ljava/lang/Object;)V

    cmp-long v1, v9, v2

    if-gtz v1, :cond_1a9

    sget-object v1, Lag/g0;->c:Lcc/n;

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/Handler;

    invoke-virtual {v1, v4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_1b4

    :cond_1a9
    sget-object v1, Lag/g0;->c:Lcc/n;

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/Handler;

    invoke-virtual {v1, v4, v9, v10}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :goto_1b4
    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_1b7
    iget-object v1, v0, Lah/v;->b:Ljava/lang/Object;

    check-cast v1, Lpc/l;

    iget-object v2, v0, Lah/v;->c:Ljava/lang/Object;

    check-cast v2, Lng/c;

    invoke-interface {v1, v2}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_1c5
    iget-object v1, v0, Lah/v;->b:Ljava/lang/Object;

    check-cast v1, Landroid/util/JsonReader;

    iget-object v2, v0, Lah/v;->c:Ljava/lang/Object;

    check-cast v2, Ljh/a0;

    new-instance v3, Ljh/a0$c;

    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    const-string v4, ""

    iput-object v4, v3, Ljh/a0$c;->a:Ljava/lang/String;

    sget-object v4, Lag/k;->a:Lcc/n;

    new-instance v4, Lfh/f;

    invoke-direct {v4, v2, v1, v3, v5}, Lfh/f;-><init>(Ljava/lang/Object;Landroid/util/JsonReader;Ljava/lang/Object;I)V

    invoke-static {v1, v4}, Lag/k;->d(Landroid/util/JsonReader;Lpc/l;)V

    iget-object v1, v3, Ljh/a0$c;->a:Ljava/lang/String;

    invoke-static {v1}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_3a4

    iget-object v1, v2, Ljh/a0;->a:Log/a0$a;

    iget-object v4, v2, Ljh/a0;->e:Ljh/j;

    iget-object v5, v2, Ljh/a0;->d:Ljh/j;

    iget-object v9, v3, Ljh/a0$c;->f:Ljava/lang/String;

    if-eqz v9, :cond_1f4

    move-object v9, v5

    goto :goto_1fc

    :cond_1f4
    iget-boolean v9, v3, Ljh/a0$c;->j:Z

    if-eqz v9, :cond_1fb

    iget-object v9, v2, Ljh/a0;->f:Ljh/j;

    goto :goto_1fc

    :cond_1fb
    move-object v9, v4

    :goto_1fc
    iget-object v10, v3, Ljh/a0$c;->b:Ljava/lang/String;

    if-nez v10, :cond_20d

    sget-object v10, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v10

    const v11, 0x7f130074

    invoke-virtual {v10, v11}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v10

    :cond_20d
    invoke-static {v9, v5}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_216

    iget-object v4, v2, Ljh/a0;->h:Ljava/util/HashMap;

    goto :goto_221

    :cond_216
    invoke-static {v9, v4}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_21f

    iget-object v4, v2, Ljh/a0;->i:Ljava/util/HashMap;

    goto :goto_221

    :cond_21f
    iget-object v4, v2, Ljh/a0;->j:Ljava/util/HashMap;

    :goto_221
    invoke-virtual {v4, v10}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljh/j;

    if-nez v5, :cond_245

    new-instance v5, Ljh/j;

    sget-object v11, Lng/j;->f:Lng/j;

    invoke-direct {v5, v9, v11}, Ljh/j;-><init>(Ljh/j;Lng/j;)V

    invoke-virtual {v5, v10}, Ljh/j;->k(Ljava/lang/String;)V

    iget-object v11, v5, Ljh/j;->c:Lfg/c;

    iget-object v12, v3, Ljh/a0$c;->c:Ljava/lang/String;

    iput-object v12, v11, Lfg/c;->p:Ljava/lang/String;

    iget-object v11, v3, Ljh/a0$c;->d:Ljava/lang/String;

    iput-object v11, v5, Ljh/j;->i:Ljava/lang/String;

    iget-object v9, v9, Ljh/j;->d:Lag/y;

    invoke-virtual {v9, v5}, Lag/y;->add(Ljava/lang/Object;)Z

    invoke-interface {v4, v10, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_245
    iget-object v4, v5, Ljh/j;->d:Lag/y;

    iget-object v9, v3, Ljh/a0$c;->e:Ljh/a0$b;

    if-eqz v9, :cond_254

    iget-object v9, v9, Ljh/a0$b;->l:Ljava/lang/Boolean;

    sget-object v10, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {v9, v10}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v9

    goto :goto_255

    :cond_254
    const/4 v9, 0x0

    :goto_255
    iget-object v10, v3, Ljh/a0$c;->f:Ljava/lang/String;

    const-string v11, "sfl"

    const-string v12, "lz-at-ur"

    if-eqz v10, :cond_29a

    new-instance v6, Ljh/j;

    sget-object v7, Lng/j;->g:Lng/j;

    invoke-direct {v6, v5, v7}, Ljh/j;-><init>(Ljh/j;Lng/j;)V

    invoke-static {v9}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v5

    iput-object v5, v6, Ljh/j;->o:Ljava/lang/Boolean;

    iget-object v5, v3, Ljh/a0$c;->a:Ljava/lang/String;

    invoke-virtual {v6, v5}, Ljh/j;->k(Ljava/lang/String;)V

    iget-object v5, v3, Ljh/a0$c;->f:Ljava/lang/String;

    invoke-static {v5, v1}, Ljh/a0;->e(Ljava/lang/String;Log/a0$a;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v6, Ljh/j;->j:Ljava/lang/String;

    iget-object v1, v3, Ljh/a0$c;->e:Ljh/a0$b;

    invoke-virtual {v2, v6, v1, v8, v8}, Ljh/a0;->b(Ljh/j;Ljh/a0$b;Ljh/a0$b;Ljh/a0$b;)V

    iget-object v1, v3, Ljh/a0$c;->k:Ljava/lang/String;

    iget-object v2, v3, Ljh/a0$c;->l:Ljava/lang/String;

    iget-object v5, v3, Ljh/a0$c;->m:Ljava/lang/String;

    iget-object v7, v3, Ljh/a0$c;->n:Ljava/util/HashMap;

    invoke-static {v6, v1, v2, v5, v7}, Ljh/a0;->c(Ljh/j;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)V

    iget-object v1, v3, Ljh/a0$c;->g:Ljava/lang/String;

    if-eqz v1, :cond_28e

    invoke-virtual {v6, v12, v1}, Ljh/j;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_28e
    iget-object v1, v3, Ljh/a0$c;->h:Ljava/lang/String;

    if-eqz v1, :cond_295

    invoke-virtual {v6, v11, v1}, Ljh/j;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_295
    invoke-virtual {v4, v6}, Lag/y;->add(Ljava/lang/Object;)Z

    goto/16 :goto_3a4

    :cond_29a
    iget-object v10, v3, Ljh/a0$c;->i:Ljava/lang/Object;

    if-eqz v10, :cond_3a4

    new-instance v10, Ljh/j;

    sget-object v13, Lng/j;->f:Lng/j;

    invoke-direct {v10, v5, v13}, Ljh/j;-><init>(Ljh/j;Lng/j;)V

    invoke-static {v9}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v5

    iput-object v5, v10, Ljh/j;->o:Ljava/lang/Boolean;

    iget-object v5, v3, Ljh/a0$c;->a:Ljava/lang/String;

    invoke-virtual {v10, v5}, Ljh/j;->k(Ljava/lang/String;)V

    iget-object v5, v3, Ljh/a0$c;->e:Ljh/a0$b;

    invoke-virtual {v2, v10, v5, v8, v8}, Ljh/a0;->b(Ljh/j;Ljh/a0$b;Ljh/a0$b;Ljh/a0$b;)V

    invoke-virtual {v4, v10}, Lag/y;->add(Ljava/lang/Object;)Z

    iget-object v4, v3, Ljh/a0$c;->i:Ljava/lang/Object;

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_2be
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_3a4

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljh/a0$d;

    if-nez v9, :cond_2dd

    iget-object v13, v5, Ljh/a0$d;->b:Ljh/a0$b;

    if-eqz v13, :cond_2d9

    iget-object v13, v13, Ljh/a0$b;->l:Ljava/lang/Boolean;

    sget-object v14, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {v13, v14}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v13

    goto :goto_2da

    :cond_2d9
    const/4 v13, 0x0

    :goto_2da
    if-eqz v13, :cond_2dd

    const/4 v9, 0x1

    :cond_2dd
    new-instance v13, Ljh/j;

    sget-object v14, Lng/j;->f:Lng/j;

    invoke-direct {v13, v10, v14}, Ljh/j;-><init>(Ljh/j;Lng/j;)V

    invoke-static {v9}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v14

    iput-object v14, v13, Ljh/j;->o:Ljava/lang/Boolean;

    sget-object v14, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v14

    const v15, 0x7f1303fc

    invoke-virtual {v14, v15}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v14

    iget v15, v5, Ljh/a0$d;->a:I

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v14, " "

    invoke-virtual {v7, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v13, v7}, Ljh/j;->k(Ljava/lang/String;)V

    iget-object v7, v5, Ljh/a0$d;->b:Ljh/a0$b;

    iget-object v14, v3, Ljh/a0$c;->e:Ljh/a0$b;

    invoke-virtual {v2, v13, v7, v14, v8}, Ljh/a0;->b(Ljh/j;Ljh/a0$b;Ljh/a0$b;Ljh/a0$b;)V

    iget-object v7, v10, Ljh/j;->d:Lag/y;

    invoke-virtual {v7, v13}, Lag/y;->add(Ljava/lang/Object;)Z

    iget-object v7, v5, Ljh/a0$d;->c:Ljava/lang/Object;

    invoke-interface {v7}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_322
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-eqz v14, :cond_3a1

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljh/a0$a;

    if-nez v9, :cond_341

    iget-object v15, v14, Ljh/a0$a;->d:Ljh/a0$b;

    if-eqz v15, :cond_33d

    iget-object v15, v15, Ljh/a0$b;->l:Ljava/lang/Boolean;

    sget-object v8, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {v15, v8}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v8

    goto :goto_33e

    :cond_33d
    const/4 v8, 0x0

    :goto_33e
    if-eqz v8, :cond_341

    const/4 v9, 0x1

    :cond_341
    new-instance v8, Ljh/j;

    sget-object v15, Lng/j;->g:Lng/j;

    invoke-direct {v8, v13, v15}, Ljh/j;-><init>(Ljh/j;Lng/j;)V

    invoke-static {v9}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v15

    iput-object v15, v8, Ljh/j;->o:Ljava/lang/Boolean;

    iget-object v15, v10, Ljh/j;->c:Lfg/c;

    iget-object v15, v15, Lfg/c;->a:Ljava/lang/String;

    invoke-virtual {v8, v15}, Ljh/j;->k(Ljava/lang/String;)V

    iget-object v15, v8, Ljh/j;->c:Lfg/c;

    iget v6, v5, Ljh/a0$d;->a:I

    iput v6, v15, Lfg/c;->j:I

    iget v6, v14, Ljh/a0$a;->a:I

    iput v6, v15, Lfg/c;->k:I

    iget v6, v14, Ljh/a0$a;->b:I

    iput v6, v15, Lfg/c;->m:I

    iget-object v6, v14, Ljh/a0$a;->c:Ljava/lang/String;

    iput-object v6, v15, Lfg/c;->l:Ljava/lang/String;

    iget-object v6, v14, Ljh/a0$a;->g:Ljava/lang/String;

    invoke-static {v6, v1}, Ljh/a0;->e(Ljava/lang/String;Log/a0$a;)Ljava/lang/String;

    move-result-object v6

    iput-object v6, v8, Ljh/j;->j:Ljava/lang/String;

    iget-object v6, v14, Ljh/a0$a;->d:Ljh/a0$b;

    iget-object v15, v5, Ljh/a0$d;->b:Ljh/a0$b;

    move-object/from16 v19, v1

    iget-object v1, v3, Ljh/a0$c;->e:Ljh/a0$b;

    invoke-virtual {v2, v8, v6, v15, v1}, Ljh/a0;->b(Ljh/j;Ljh/a0$b;Ljh/a0$b;Ljh/a0$b;)V

    iget-object v1, v14, Ljh/a0$a;->h:Ljava/lang/String;

    iget-object v6, v14, Ljh/a0$a;->i:Ljava/lang/String;

    iget-object v15, v14, Ljh/a0$a;->j:Ljava/lang/String;

    move-object/from16 v20, v2

    iget-object v2, v14, Ljh/a0$a;->k:Ljava/util/HashMap;

    invoke-static {v8, v1, v6, v15, v2}, Ljh/a0;->c(Ljh/j;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)V

    iget-object v1, v14, Ljh/a0$a;->e:Ljava/lang/String;

    if-eqz v1, :cond_38e

    invoke-virtual {v8, v12, v1}, Ljh/j;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_38e
    iget-object v1, v14, Ljh/a0$a;->f:Ljava/lang/String;

    if-eqz v1, :cond_395

    invoke-virtual {v8, v11, v1}, Ljh/j;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_395
    iget-object v1, v13, Ljh/j;->d:Lag/y;

    invoke-virtual {v1, v8}, Lag/y;->add(Ljava/lang/Object;)Z

    move-object/from16 v1, v19

    move-object/from16 v2, v20

    const/4 v6, 0x0

    const/4 v8, 0x0

    goto :goto_322

    :cond_3a1
    const/4 v7, 0x1

    goto/16 :goto_2be

    :cond_3a4
    :goto_3a4
    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_3a7
    iget-object v1, v0, Lah/v;->b:Ljava/lang/Object;

    check-cast v1, Lstudio/scillarium/ottnavigator/f;

    iget-object v2, v0, Lah/v;->c:Ljava/lang/Object;

    check-cast v2, Lstudio/scillarium/ottnavigator/f$d;

    const/4 v3, 0x0

    iput-boolean v3, v1, Lstudio/scillarium/ottnavigator/f;->h:Z

    iget-object v2, v2, Lstudio/scillarium/ottnavigator/f$d;->f:Lcom/ramotion/fluidslider/FluidSlider;

    invoke-virtual {v2}, Lcom/ramotion/fluidslider/FluidSlider;->getPosition()F

    move-result v2

    iget-object v3, v1, Lstudio/scillarium/ottnavigator/f;->c:Lstudio/scillarium/ottnavigator/f$a;

    if-eqz v3, :cond_3be

    move-object v8, v3

    goto :goto_3bf

    :cond_3be
    const/4 v8, 0x0

    :goto_3bf
    iget-wide v3, v8, Lstudio/scillarium/ottnavigator/f$a;->e:J

    long-to-float v3, v3

    mul-float v2, v2, v3

    float-to-long v2, v2

    iget-object v1, v1, Lstudio/scillarium/ottnavigator/f;->e:Lc5/n1;

    if-eqz v1, :cond_3cc

    invoke-virtual {v1, v2, v3}, Lc5/e;->s(J)V

    :cond_3cc
    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_3cf
    iget-object v1, v0, Lah/v;->b:Ljava/lang/Object;

    check-cast v1, Landroid/util/SparseIntArray;

    iget-object v5, v0, Lah/v;->c:Ljava/lang/Object;

    check-cast v5, Lpc/l;

    new-instance v6, Landroid/util/SparseIntArray;

    invoke-direct {v6}, Landroid/util/SparseIntArray;-><init>()V

    sget-object v7, Lah/e2;->a:Lah/e2;

    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v7, Lah/e2;->e:Lah/i0;

    new-instance v8, Lah/b0;

    const/4 v9, 0x1

    invoke-direct {v8, v6, v9}, Lah/b0;-><init>(Ljava/lang/Object;I)V

    const/4 v9, 0x0

    invoke-virtual {v7, v9, v8}, Lah/i0;->i(Ljava/lang/Integer;Lpc/l;)V

    sget-object v7, Log/a0;->c:Ljava/util/List;

    check-cast v7, Ljava/lang/Iterable;

    invoke-interface {v7}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :cond_3f5
    :goto_3f5
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_43d

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Log/a0$a;

    iget v9, v8, Log/a0$a;->a:I

    const/4 v10, 0x0

    invoke-virtual {v1, v9, v10}, Landroid/util/SparseIntArray;->get(II)I

    move-result v9

    iget v11, v8, Log/a0$a;->a:I

    invoke-virtual {v6, v11, v10}, Landroid/util/SparseIntArray;->get(II)I

    move-result v11

    sub-int v12, v11, v9

    if-eq v9, v11, :cond_3f5

    sget-object v11, Lag/g0;->c:Lcc/n;

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/Number;->longValue()J

    move-result-wide v13

    new-instance v11, Lgh/o;

    invoke-direct {v11, v5, v9, v12, v8}, Lgh/o;-><init>(Lpc/l;IILog/a0$a;)V

    cmp-long v8, v13, v2

    if-gtz v8, :cond_431

    sget-object v8, Lag/g0;->c:Lcc/n;

    invoke-virtual {v8}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroid/os/Handler;

    invoke-virtual {v8, v11}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_3f5

    :cond_431
    sget-object v8, Lag/g0;->c:Lcc/n;

    invoke-virtual {v8}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroid/os/Handler;

    invoke-virtual {v8, v11, v13, v14}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_3f5

    :cond_43d
    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_440
    iget-object v1, v0, Lah/v;->b:Ljava/lang/Object;

    check-cast v1, Ljava/util/HashMap;

    iget-object v6, v0, Lah/v;->c:Ljava/lang/Object;

    check-cast v6, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_450
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_4ef

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/util/Map$Entry;

    invoke-interface {v7}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lng/e;

    invoke-interface {v7}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Number;

    invoke-virtual {v7}, Ljava/lang/Number;->intValue()I

    move-result v7

    sget-object v9, Lah/s0;->a:Lfg/b;

    if-eqz v9, :cond_472

    move-object v10, v9

    goto :goto_473

    :cond_472
    const/4 v10, 0x0

    :goto_473
    iget-object v15, v8, Lng/e;->a:Ljava/lang/String;

    invoke-virtual {v8}, Lng/e;->p()J

    move-result-wide v11

    const/16 v16, 0x1

    invoke-static/range {v16 .. v16}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-static {v9}, Lag/h0;->r(Ljava/lang/Number;)J

    move-result-wide v13

    sub-long/2addr v11, v13

    sget-object v9, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v13

    sget-wide v18, Lag/g0;->a:J

    add-long v13, v13, v18

    invoke-static {v5, v13, v14}, Landroidx/appcompat/app/q;->b(IJ)J

    move-result-wide v13

    invoke-virtual/range {v10 .. v15}, Lfg/b;->c(JJLjava/lang/String;)Ljava/util/List;

    move-result-object v9

    check-cast v9, Ljava/lang/Iterable;

    new-instance v10, Ljava/util/ArrayList;

    invoke-static {v9}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v11

    invoke-direct {v10, v11}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v9}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :goto_4a5
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_4da

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lfg/c;

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-static {v12}, Lhh/f0;->c(Ljava/lang/Integer;)Lag/a0;

    move-result-object v12

    if-eqz v12, :cond_4be

    iget-wide v12, v12, Lag/a0;->a:J

    goto :goto_4bf

    :cond_4be
    move-wide v12, v2

    :goto_4bf
    neg-long v12, v12

    invoke-static {v6}, Lhh/f0;->c(Ljava/lang/Integer;)Lag/a0;

    move-result-object v14

    if-eqz v14, :cond_4c9

    iget-wide v14, v14, Lag/a0;->a:J

    goto :goto_4ca

    :cond_4c9
    move-wide v14, v2

    :goto_4ca
    add-long/2addr v12, v14

    new-instance v14, Lag/a0;

    invoke-direct {v14, v12, v13}, Lag/a0;-><init>(J)V

    const/4 v12, 0x0

    const/4 v13, 0x1

    invoke-static {v11, v12, v14, v13}, Lfg/c;->b(Lfg/c;Ljava/lang/String;Lag/a0;I)Lfg/c;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_4a5

    :cond_4da
    const/4 v12, 0x0

    const/4 v13, 0x1

    invoke-static {v10}, Ldc/s;->x0(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v7

    sget-object v9, Lah/s0;->a:Lfg/b;

    if-eqz v9, :cond_4e5

    goto :goto_4e6

    :cond_4e5
    move-object v9, v12

    :goto_4e6
    iget-object v8, v8, Lng/e;->a:Ljava/lang/String;

    const/16 v10, 0x10

    invoke-static {v9, v8, v7, v13, v10}, Lfg/b;->d(Lfg/b;Ljava/lang/String;Ljava/util/List;ZI)V

    goto/16 :goto_450

    :cond_4ef
    sget-object v1, Lag/g0;->c:Lcc/n;

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Number;->longValue()J

    move-result-wide v4

    new-instance v1, Lah/v0$b;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    cmp-long v6, v4, v2

    if-gtz v6, :cond_50e

    sget-object v2, Lag/g0;->c:Lcc/n;

    invoke-virtual {v2}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/Handler;

    invoke-virtual {v2, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_519

    :cond_50e
    sget-object v2, Lag/g0;->c:Lcc/n;

    invoke-virtual {v2}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/Handler;

    invoke-virtual {v2, v1, v4, v5}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :goto_519
    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_51c
    iget-object v1, v0, Lah/v;->b:Ljava/lang/Object;

    check-cast v1, Lah/i0;

    iget-object v2, v0, Lah/v;->c:Ljava/lang/Object;

    check-cast v2, Lng/c;

    iget-object v1, v1, Lah/i0;->b:Lah/i0$a;

    iget-object v1, v1, Lah/i0$a;->c:Lj$/util/concurrent/ConcurrentHashMap;

    iget-object v2, v2, Lng/c;->b:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    if-nez v3, :cond_531

    goto :goto_539

    :cond_531
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    :goto_539
    invoke-virtual {v1, v2}, Lj$/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Set;

    return-object v1

    :pswitch_data_540
    .packed-switch 0x0
        :pswitch_51c
        :pswitch_440
        :pswitch_3cf
        :pswitch_3a7
        :pswitch_1c5
        :pswitch_1b7
        :pswitch_17b
        :pswitch_166
        :pswitch_106
    .end packed-switch
.end method
