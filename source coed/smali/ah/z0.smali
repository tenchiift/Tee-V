###### Class ah.z0 (ah.z0)
.class public final synthetic Lah/z0;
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

    iput p1, p0, Lah/z0;->a:I

    iput-object p2, p0, Lah/z0;->b:Ljava/lang/Object;

    iput-object p3, p0, Lah/z0;->c:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lah/d1$a;Lng/e;Lng/h;)V
    .registers 4

    const/4 p2, 0x0

    iput p2, p0, Lah/z0;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lah/z0;->b:Ljava/lang/Object;

    iput-object p3, p0, Lah/z0;->c:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 32

    move-object/from16 v0, p0

    iget v1, v0, Lah/z0;->a:I

    const/4 v2, 0x2

    const/4 v3, 0x4

    const/4 v4, 0x6

    const-wide/16 v5, 0x0

    const/4 v7, -0x1

    const/4 v9, 0x1

    const/4 v10, 0x0

    iget-object v11, v0, Lah/z0;->c:Ljava/lang/Object;

    iget-object v12, v0, Lah/z0;->b:Ljava/lang/Object;

    packed-switch v1, :pswitch_data_410

    check-cast v12, Landroid/util/JsonReader;

    check-cast v11, Ljava/lang/String;

    new-instance v1, Lkotlin/jvm/internal/a0;

    invoke-direct {v1}, Lkotlin/jvm/internal/a0;-><init>()V

    const-wide v2, 0x10200000000L

    sget-object v4, Lxa/j;->a:[Ljava/lang/String;

    invoke-static {v2, v3, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v1, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    new-instance v2, Lkotlin/jvm/internal/a0;

    invoke-direct {v2}, Lkotlin/jvm/internal/a0;-><init>()V

    const-wide v5, 0x10300000000L

    invoke-static {v5, v6, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v2, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    sget-object v3, Lag/k;->a:Lcc/n;

    new-instance v3, Lcg/j;

    invoke-direct {v3, v1, v12, v2, v11}, Lcg/j;-><init>(Lkotlin/jvm/internal/a0;Landroid/util/JsonReader;Lkotlin/jvm/internal/a0;Ljava/lang/String;)V

    invoke-static {v12, v3}, Lag/k;->d(Landroid/util/JsonReader;Lpc/l;)V

    new-instance v3, Lwh/t0$b;

    iget-object v1, v1, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    iget-object v2, v2, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    check-cast v2, Ljava/lang/String;

    invoke-direct {v3, v1, v2}, Lwh/t0$b;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    return-object v3

    :pswitch_51
    check-cast v12, Lnh/u;

    check-cast v11, Lfg/c;

    iget-object v1, v12, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    invoke-virtual {v1}, Landroid/app/Activity;->isFinishing()Z

    move-result v1

    if-eqz v1, :cond_61

    sget-object v1, Lcc/r;->a:Lcc/r;

    goto/16 :goto_ef

    :cond_61
    invoke-virtual {v12, v10}, Lnh/u;->m(Z)Lfg/c;

    move-result-object v1

    invoke-static {v1, v11}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_6f

    sget-object v1, Lcc/r;->a:Lcc/r;

    goto/16 :goto_ef

    :cond_6f
    new-instance v1, Ljava/util/ArrayList;

    sget-object v2, Lvh/e1;->a:Ljava/util/concurrent/atomic/AtomicInteger;

    iget-object v2, v11, Lfg/c;->a:Ljava/lang/String;

    invoke-static {v2, v10}, Lvh/e1;->d(Ljava/lang/String;Z)Ljava/util/Collection;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_ed

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v3

    const/4 v4, 0x0

    :cond_8c
    :goto_8c
    if-ge v4, v3, :cond_c8

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    add-int/lit8 v4, v4, 0x1

    move-object v6, v5

    check-cast v6, Lng/h;

    sget-object v7, Lah/e2;->a:Lah/e2;

    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v7, Lah/e2;->e:Lah/i0;

    iget-object v9, v6, Lng/h;->a:Ljava/lang/String;

    invoke-static {v7, v9}, Lah/i0;->h(Lah/i0;Ljava/lang/String;)Lng/e;

    move-result-object v7

    if-eqz v7, :cond_8c

    invoke-virtual {v6}, Lng/h;->A()Lfg/c;

    move-result-object v6

    iget-wide v13, v11, Lfg/c;->g:J

    iget-wide v8, v6, Lfg/c;->g:J

    cmp-long v7, v13, v8

    if-nez v7, :cond_c4

    iget-wide v7, v11, Lfg/c;->h:J

    iget-wide v13, v6, Lfg/c;->h:J

    cmp-long v9, v7, v13

    if-nez v9, :cond_c4

    iget-object v7, v11, Lfg/c;->i:Ljava/lang/String;

    iget-object v6, v6, Lfg/c;->i:Ljava/lang/String;

    invoke-static {v7, v6}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_8c

    :cond_c4
    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_8c

    :cond_c8
    const/4 v15, 0x0

    invoke-static {v2, v15}, Lvh/c0;->f(Ljava/util/Collection;Ljava/lang/Object;)Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_ed

    invoke-virtual {v12, v10}, Lnh/u;->m(Z)Lfg/c;

    move-result-object v2

    if-eqz v2, :cond_dc

    iget-object v8, v2, Lfg/c;->a:Ljava/lang/String;

    goto :goto_dd

    :cond_dc
    const/4 v8, 0x0

    :goto_dd
    iget-object v2, v11, Lfg/c;->a:Ljava/lang/String;

    invoke-static {v8, v2}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_ed

    check-cast v1, Ljava/lang/Iterable;

    invoke-static {v1}, Ldc/s;->x0(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v1

    iput-object v1, v12, Lnh/u;->t:Ljava/util/List;

    :cond_ed
    sget-object v1, Lcc/r;->a:Lcc/r;

    :goto_ef
    return-object v1

    :pswitch_f0
    check-cast v12, Ljava/lang/ref/WeakReference;

    check-cast v11, Ljava/lang/Integer;

    invoke-virtual {v12}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lsh/d;

    if-nez v1, :cond_ff

    sget-object v1, Lcc/r;->a:Lcc/r;

    goto :goto_142

    :cond_ff
    invoke-virtual {v1}, Lsh/d;->c()Z

    move-result v2

    if-eqz v2, :cond_13d

    iget-object v2, v1, Lsh/d;->b:Lsh/w4;

    if-eqz v2, :cond_10b

    move-object v8, v2

    goto :goto_10c

    :cond_10b
    const/4 v8, 0x0

    :goto_10c
    invoke-virtual {v8}, Landroid/app/Dialog;->isShowing()Z

    move-result v2

    if-eqz v2, :cond_140

    sget-object v2, Lag/g0;->c:Lcc/n;

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Number;->longValue()J

    move-result-wide v2

    new-instance v4, Lsh/t4;

    invoke-direct {v4, v1}, Lsh/t4;-><init>(Lsh/d;)V

    cmp-long v1, v2, v5

    if-gtz v1, :cond_131

    sget-object v1, Lag/g0;->c:Lcc/n;

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/Handler;

    invoke-virtual {v1, v4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_140

    :cond_131
    sget-object v1, Lag/g0;->c:Lcc/n;

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/Handler;

    invoke-virtual {v1, v4, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_140

    :cond_13d
    invoke-virtual {v1, v11}, Lsh/d;->l(Ljava/lang/Integer;)V

    :cond_140
    :goto_140
    sget-object v1, Lcc/r;->a:Lcc/r;

    :goto_142
    return-object v1

    :pswitch_143
    check-cast v12, Lpc/a;

    check-cast v11, Landroid/app/Activity;

    if-eqz v12, :cond_14c

    invoke-interface {v12}, Lpc/a;->invoke()Ljava/lang/Object;

    :cond_14c
    new-instance v13, Lsh/c4;

    new-instance v1, Lah/f1;

    invoke-direct {v1, v11, v9}, Lah/f1;-><init>(Ljava/lang/Object;I)V

    new-instance v2, Lsh/d2;

    invoke-direct {v2, v11}, Lsh/d2;-><init>(Landroid/app/Activity;)V

    const/16 v20, 0x0

    const/16 v21, 0xcf

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v19, 0x0

    move-object/from16 v17, v1

    move-object/from16 v18, v2

    invoke-direct/range {v13 .. v21}, Lsh/c4;-><init>(Lng/c;Lng/e;Ljava/lang/Object;Lpc/p;Lpc/q;Lsh/n0;ZI)V

    invoke-virtual {v13, v11}, Lsh/c4;->m(Landroid/app/Activity;)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_16f
    check-cast v12, Landroid/app/Activity;

    check-cast v11, Lsh/q1;

    new-instance v13, Lsh/h;

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    const v2, 0x7f1300be

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    const v2, 0x7f1302e8

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v5

    invoke-virtual {v5, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    const-string v5, " ("

    const-string v6, ")"

    invoke-static {v1, v5, v2, v6}, Lcom/applovin/impl/v8;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljg/y0;

    invoke-direct {v2, v4, v11, v12}, Ljg/y0;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-direct {v13, v1, v2, v3}, Lsh/h;-><init>(Ljava/lang/String;Lpc/a;I)V

    const v1, 0x7f130074

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_1ce

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v10}, Ljava/lang/String;->charAt(I)C

    move-result v3

    invoke-static {v3}, Ljava/lang/Character;->isLowerCase(C)Z

    move-result v4

    if-eqz v4, :cond_1c6

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v4

    invoke-static {v3, v4}, La4/c;->q(CLjava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    goto :goto_1ca

    :cond_1c6
    invoke-static {v3}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v3

    :goto_1ca
    invoke-static {v2, v3, v1, v9}, La0/g;->e(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v1

    :cond_1ce
    move-object v14, v1

    new-instance v1, Lah/b5;

    const/16 v2, 0xa

    invoke-direct {v1, v2, v11, v12}, Lah/b5;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    const v30, 0xfffe

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x0

    move-object/from16 v29, v1

    invoke-static/range {v13 .. v30}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    new-instance v1, Luc/f;

    invoke-direct {v1, v9, v2, v9}, Luc/d;-><init>(III)V

    invoke-virtual {v1}, Luc/d;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_202
    move-object v2, v1

    check-cast v2, Luc/e;

    iget-boolean v2, v2, Luc/e;->c:Z

    if-eqz v2, :cond_242

    move-object v2, v1

    check-cast v2, Luc/e;

    invoke-virtual {v2}, Luc/e;->nextInt()I

    move-result v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v14

    if-le v2, v9, :cond_219

    const/16 v18, 0x1

    goto :goto_21b

    :cond_219
    const/16 v18, 0x0

    :goto_21b
    new-instance v3, Ljg/z0;

    invoke-direct {v3, v2, v11, v12}, Ljg/z0;-><init>(ILsh/q1;Landroid/app/Activity;)V

    const v30, 0xffee

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x0

    move-object/from16 v29, v3

    invoke-static/range {v13 .. v30}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    goto :goto_202

    :cond_242
    invoke-virtual {v13, v12}, Lsh/h;->g(Landroid/app/Activity;)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_248
    check-cast v12, Lsh/q1;

    check-cast v11, Lpc/a;

    new-instance v1, Lag/h;

    invoke-direct {v1, v4, v12, v11}, Lag/h;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v12, v1}, Lsh/q1;->u(Lpc/a;)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_257
    check-cast v12, Lsh/q1;

    check-cast v11, Lpg/m;

    iget-object v1, v12, Lsh/q1;->e:Lnh/u;

    iget-object v3, v1, Lnh/u;->b:Lng/e;

    invoke-virtual {v3}, Lng/e;->q()Lah/m1;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-boolean v4, v11, Lpg/m;->v:Z

    if-eqz v4, :cond_26c

    const/4 v8, 0x0

    goto :goto_26e

    :cond_26c
    sget-object v8, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    :goto_26e
    iput-object v8, v3, Lah/m1;->k:Ljava/lang/Boolean;

    sget-object v3, Lcc/r;->a:Lcc/r;

    sget-object v3, Lah/e2;->a:Lah/e2;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v3, Lah/e2;->i:Lah/v1;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v4, Lag/g0;->c:Lcc/n;

    iget-object v3, v3, Lah/v1;->f:Lah/v1$a;

    invoke-virtual {v3}, Lah/v1$a;->a()V

    new-instance v3, Lhh/a0;

    invoke-direct {v3, v12, v2}, Lhh/a0;-><init>(Ljava/lang/Object;I)V

    invoke-static {v9, v1, v3}, Log/i0$a;->c(ILnh/u;Lpc/l;)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_28e
    check-cast v12, Ljava/lang/String;

    check-cast v11, Lqh/a;

    new-instance v1, Lch/o;

    invoke-direct {v1}, Lch/o;-><init>()V

    new-instance v1, Ljg/w;

    const/4 v2, 0x3

    invoke-direct {v1, v11, v2}, Ljg/w;-><init>(Ljava/lang/Object;I)V

    const-wide v4, 0x83c800000000L    # 7.15876500040044E-310

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v4, v5, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v4, 0x83cd00000000L

    invoke-static {v4, v5, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    new-instance v4, Lzf/a;

    const-wide v5, 0x83d000000000L

    invoke-static {v5, v6, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-wide v6, 0x83d900000000L

    invoke-static {v6, v7, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-wide v7, 0x83de00000000L

    invoke-static {v7, v8, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, v12}, Ljava/util/Collections;->singletonMap(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map;

    move-result-object v2

    invoke-direct {v4, v5, v6, v3, v2}, Lzf/a;-><init>(Ljava/lang/String;Ljava/lang/String;ILjava/util/Map;)V

    new-instance v2, Lch/i;

    invoke-direct {v2, v1, v10}, Lch/i;-><init>(Ljava/lang/Object;I)V

    new-instance v3, Lch/j;

    invoke-direct {v3, v1, v10}, Lch/j;-><init>(Ljava/lang/Object;I)V

    invoke-static {v4, v2, v3}, Lch/o;->a(Lzf/a;Lpc/p;Lpc/l;)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_2e3
    check-cast v12, Loh/p1;

    check-cast v11, Loh/p1$c;

    iget-object v1, v12, Loh/p1;->V:Loh/p1$c;

    if-nez v1, :cond_2ec

    const/4 v1, 0x0

    :cond_2ec
    iget-object v1, v1, Loh/p1$c;->n:Lstudio/scillarium/ottnavigator/ui/views/IconWithText;

    invoke-virtual {v1}, Landroid/view/View;->getVisibility()I

    move-result v1

    if-nez v1, :cond_301

    iget-object v1, v12, Loh/p1;->V:Loh/p1$c;

    if-nez v1, :cond_2fa

    const/4 v8, 0x0

    goto :goto_2fb

    :cond_2fa
    move-object v8, v1

    :goto_2fb
    iget-object v1, v8, Loh/p1$c;->n:Lstudio/scillarium/ottnavigator/ui/views/IconWithText;

    invoke-virtual {v1}, Landroid/view/View;->requestFocus()Z

    goto :goto_306

    :cond_301
    iget-object v1, v11, Loh/p1$c;->i:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v1}, Landroid/view/View;->requestFocus()Z

    :goto_306
    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_309
    check-cast v12, Loh/b0;

    check-cast v11, Landroid/app/Activity;

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    const v2, 0x7f1300af

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lah/e2;->a:Lah/e2;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v2, Lah/e2;->e:Lah/i0;

    const/16 v3, 0x33

    const/4 v15, 0x0

    invoke-static {v2, v15, v10, v3}, Lah/i0;->l(Lah/i0;Lng/c;ZI)Ljava/util/List;

    move-result-object v2

    check-cast v2, Ljava/lang/Iterable;

    new-instance v3, Loh/f0;

    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    invoke-static {v2, v3}, Ldc/s;->r0(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object v2

    invoke-virtual {v12, v11, v1, v2}, Loh/b0;->p(Landroid/app/Activity;Ljava/lang/String;Ljava/util/List;)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_339
    check-cast v12, Lng/c;

    check-cast v11, Lpc/a;

    sget-object v1, Lah/e2;->a:Lah/e2;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v1, Lah/e2;->e:Lah/i0;

    const/4 v15, 0x0

    invoke-static {v1, v12, v15, v10, v2}, Lah/i0;->w(Lah/i0;Lng/c;Lng/e;ZI)V

    if-eqz v11, :cond_34d

    invoke-interface {v11}, Lpc/a;->invoke()Ljava/lang/Object;

    :cond_34d
    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_350
    check-cast v12, Landroid/app/Activity;

    check-cast v11, Landroid/widget/FrameLayout;

    sget-boolean v1, Llh/q;->a:Z

    if-eqz v1, :cond_363

    sput-boolean v10, Llh/q;->a:Z

    invoke-static {v11, v12}, Llh/q;->a(Landroid/widget/FrameLayout;Landroid/app/Activity;)V

    const/16 v1, 0xff

    invoke-static {v12, v11, v1}, Llh/q;->c(Landroid/app/Activity;Landroid/widget/FrameLayout;I)V

    goto :goto_36d

    :cond_363
    sput-boolean v9, Llh/q;->a:Z

    invoke-static {v11, v12}, Llh/q;->a(Landroid/widget/FrameLayout;Landroid/app/Activity;)V

    const/16 v1, 0x5a

    invoke-static {v12, v11, v1}, Llh/q;->c(Landroid/app/Activity;Landroid/widget/FrameLayout;I)V

    :goto_36d
    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_370
    check-cast v12, Lkg/z0;

    check-cast v11, Lkg/k;

    sget-object v1, Lkg/g3;->i:Lkg/g3$a;

    iget-object v2, v12, Lkg/z0;->h:Lkg/g3;

    invoke-virtual {v2, v9}, Lkg/g3;->l(Z)Z

    move-result v3

    xor-int/2addr v3, v9

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    invoke-static {v1, v2, v3}, Lkg/g3$a;->c(Lkg/g3$a;Lkg/g3;Ljava/lang/Object;)V

    iget-object v1, v2, Lkg/g3;->a:Ljava/lang/String;

    invoke-static {v1}, Log/b0;->h(Ljava/lang/String;)V

    iget-object v1, v12, Lkg/z0;->o:Lpc/l;

    if-eqz v1, :cond_390

    invoke-interface {v1, v11}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_390
    iget-object v1, v11, Lkg/k;->a:Landroid/app/Activity;

    instance-of v1, v1, Lstudio/scillarium/ottnavigator/MainActivity;

    if-eqz v1, :cond_3c0

    sget-object v1, Lag/g0;->c:Lcc/n;

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Number;->longValue()J

    move-result-wide v1

    new-instance v3, Lkg/v0$c;

    invoke-direct {v3, v11}, Lkg/v0$c;-><init>(Lkg/k;)V

    cmp-long v4, v1, v5

    if-gtz v4, :cond_3b5

    sget-object v1, Lag/g0;->c:Lcc/n;

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/Handler;

    invoke-virtual {v1, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_3c0

    :cond_3b5
    sget-object v4, Lag/g0;->c:Lcc/n;

    invoke-virtual {v4}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/os/Handler;

    invoke-virtual {v4, v3, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_3c0
    :goto_3c0
    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_3c3
    check-cast v12, Lhh/v$a;

    check-cast v11, Lhh/v;

    iget-object v1, v11, Lhh/v;->a:Lng/e;

    iget-object v2, v12, Lhh/v$a;->b:Ljava/lang/Object;

    check-cast v2, Ljava/lang/Iterable;

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3ff

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    iget-object v4, v1, Lng/e;->c:Ljava/lang/String;

    invoke-static {v3, v4}, Ljd/a;->g(Ljava/lang/String;Ljava/lang/String;)D

    move-result-wide v3

    :goto_3e3
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_3fa

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    iget-object v6, v1, Lng/e;->c:Ljava/lang/String;

    invoke-static {v5, v6}, Ljd/a;->g(Ljava/lang/String;Ljava/lang/String;)D

    move-result-wide v5

    invoke-static {v3, v4, v5, v6}, Ljava/lang/Math;->max(DD)D

    move-result-wide v3

    goto :goto_3e3

    :cond_3fa
    invoke-static {v3, v4}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v1

    return-object v1

    :cond_3ff
    new-instance v1, Ljava/util/NoSuchElementException;

    invoke-direct {v1}, Ljava/util/NoSuchElementException;-><init>()V

    throw v1

    :pswitch_405
    check-cast v12, Lah/d1$a;

    check-cast v11, Lng/h;

    invoke-interface {v12, v11}, Lah/d1$a;->k(Lng/h;)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    nop

    :pswitch_data_410
    .packed-switch 0x0
        :pswitch_405
        :pswitch_3c3
        :pswitch_370
        :pswitch_350
        :pswitch_339
        :pswitch_309
        :pswitch_2e3
        :pswitch_28e
        :pswitch_257
        :pswitch_248
        :pswitch_16f
        :pswitch_143
        :pswitch_f0
        :pswitch_51
    .end packed-switch
.end method

###### Class sh.d2 (sh.d2)
.class public final synthetic Lsh/d2;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/q;


# instance fields
.field public final synthetic a:Landroid/app/Activity;


# direct methods
.method public synthetic constructor <init>(Landroid/app/Activity;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lsh/d2;->a:Landroid/app/Activity;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 5

    check-cast p1, Lng/c;

    check-cast p2, Lng/e;

    check-cast p3, Lng/h;

    sget-object v0, Lvh/h0;->a:Ljava/util/concurrent/Semaphore;

    iget-object v0, p0, Lsh/d2;->a:Landroid/app/Activity;

    invoke-static {v0, p2, p3, p1}, Lvh/h0;->g(Landroid/app/Activity;Lng/e;Lng/h;Lng/c;)V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1
.end method
