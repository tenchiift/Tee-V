###### Class ah.b5 (ah.b5)
.class public final synthetic Lah/b5;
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

    iput p1, p0, Lah/b5;->a:I

    iput-object p2, p0, Lah/b5;->b:Ljava/lang/Object;

    iput-object p3, p0, Lah/b5;->c:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 28

    move-object/from16 v0, p0

    iget v1, v0, Lah/b5;->a:I

    const/4 v2, 0x1

    const/4 v3, 0x4

    const/4 v4, 0x2

    const-wide/16 v5, 0x0

    const/4 v7, -0x1

    const/4 v8, 0x0

    const/4 v9, 0x0

    packed-switch v1, :pswitch_data_420

    iget-object v1, v0, Lah/b5;->b:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    iget-object v2, v0, Lah/b5;->c:Ljava/lang/Object;

    check-cast v2, Lwh/e;

    new-instance v4, Lmg/r;

    invoke-direct {v4}, Ljava/lang/Object;-><init>()V

    new-instance v8, Lmg/n;

    const/4 v13, 0x0

    const/16 v14, 0x30

    const/4 v9, 0x1

    const/4 v10, 0x1

    const/4 v11, 0x1

    const/4 v12, 0x1

    invoke-direct/range {v8 .. v14}, Lmg/n;-><init>(ZZZZZI)V

    invoke-virtual {v4, v8}, Lmg/r;->c(Lmg/n;)Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_66

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v8

    const v9, 0x7d000

    if-le v8, v9, :cond_38

    goto :goto_66

    :cond_38
    sget-object v5, Lwh/a;->a:Lwh/t0;

    new-instance v5, Lmg/c;

    invoke-direct {v5, v2, v3}, Lmg/c;-><init>(Ljava/lang/Object;I)V

    sget-object v2, Lxa/j;->a:[Ljava/lang/String;

    const-wide v6, 0x1ff00000000L

    invoke-static {v6, v7, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v6, 0x20800000000L

    invoke-static {v6, v7, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v6, 0x20d00000000L

    invoke-static {v6, v7, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    new-instance v2, Llh/u;

    const/16 v3, 0x8

    invoke-direct {v2, v1, v4, v5, v3}, Llh/u;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-static {v2}, Lag/g0;->d(Lpc/a;)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    goto :goto_92

    :cond_66
    :goto_66
    sget-object v1, Lag/g0;->c:Lcc/n;

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Number;->longValue()J

    move-result-wide v7

    new-instance v1, Lwh/m;

    invoke-direct {v1, v2, v4}, Lwh/m;-><init>(Lwh/e;Ljava/lang/String;)V

    cmp-long v2, v7, v5

    if-gtz v2, :cond_85

    sget-object v2, Lag/g0;->c:Lcc/n;

    invoke-virtual {v2}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/Handler;

    invoke-virtual {v2, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_90

    :cond_85
    sget-object v2, Lag/g0;->c:Lcc/n;

    invoke-virtual {v2}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/Handler;

    invoke-virtual {v2, v1, v7, v8}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :goto_90
    sget-object v1, Lcc/r;->a:Lcc/r;

    :goto_92
    return-object v1

    :pswitch_93
    iget-object v1, v0, Lah/b5;->b:Ljava/lang/Object;

    check-cast v1, Lkg/k;

    iget-object v2, v0, Lah/b5;->c:Ljava/lang/Object;

    check-cast v2, Lsh/x;

    invoke-static {v1, v2}, Lvh/x;->a(Lkg/k;Lsh/x;)Lcc/r;

    move-result-object v1

    return-object v1

    :pswitch_a0
    iget-object v1, v0, Lah/b5;->b:Ljava/lang/Object;

    check-cast v1, Luh/g;

    iget-object v2, v0, Lah/b5;->c:Ljava/lang/Object;

    check-cast v2, Lng/c;

    sget-object v3, Lng/b;->a:Lcc/n;

    iget-object v3, v1, Luh/g;->a:Landroid/app/Activity;

    new-instance v4, Lah/k4;

    const/16 v5, 0xa

    invoke-direct {v4, v1, v5}, Lah/k4;-><init>(Ljava/lang/Object;I)V

    const/16 v5, 0x14

    invoke-static {v5, v3, v2, v9, v4}, Lng/b;->a(ILandroid/app/Activity;Lng/c;Lpc/a;Lpc/l;)Z

    move-result v3

    if-nez v3, :cond_be

    invoke-virtual {v1, v2, v9}, Luh/g;->h(Lng/c;Lng/e;)V

    :cond_be
    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_c1
    iget-object v1, v0, Lah/b5;->b:Ljava/lang/Object;

    check-cast v1, Lsh/q1;

    iget-object v2, v0, Lah/b5;->c:Ljava/lang/Object;

    check-cast v2, Landroid/app/Activity;

    sget-object v3, Lkg/f3;->M:Lcg/z;

    invoke-virtual {v3, v9}, Lcg/z;->e(Ljava/lang/Object;)V

    invoke-virtual {v1, v2}, Lsh/q1;->p(Landroid/app/Activity;)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_d4
    iget-object v1, v0, Lah/b5;->b:Ljava/lang/Object;

    check-cast v1, Lsh/q1;

    iget-object v2, v0, Lah/b5;->c:Ljava/lang/Object;

    check-cast v2, Lfg/c;

    sget-object v3, Lsh/q1;->j:Lsh/q1$c;

    iget-object v1, v1, Lsh/q1;->e:Lnh/u;

    iget-object v1, v1, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    invoke-static {v1, v2}, Lsh/q1$a;->b(Landroid/app/Activity;Lfg/c;)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_e8
    iget-object v1, v0, Lah/b5;->b:Ljava/lang/Object;

    check-cast v1, Landroid/app/Activity;

    iget-object v3, v0, Lah/b5;->c:Ljava/lang/Object;

    check-cast v3, Lng/e;

    new-instance v5, Loh/p0;

    invoke-direct {v5, v8, v3}, Loh/p0;-><init>(ILng/e;)V

    sget-object v3, Lkg/g3;->Y:Lkg/g3;

    invoke-virtual {v3, v2}, Lkg/g3;->l(Z)Z

    move-result v3

    if-eqz v3, :cond_12a

    sget-object v3, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v3

    invoke-virtual {v3}, Lstudio/scillarium/ottnavigator/b;->l()Z

    move-result v3

    if-eqz v3, :cond_12a

    sget-object v3, Lah/x3;->a:Lcc/n;

    invoke-static {v4}, Lah/x3;->c(I)Z

    move-result v3

    if-eqz v3, :cond_12a

    sget-boolean v3, Lvh/m1;->a:Z

    const v3, 0x7f130185

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v6

    invoke-virtual {v6, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3, v9}, Lvh/m1;->B(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Number;)V

    new-instance v3, Lng/a;

    invoke-direct {v3, v5, v2}, Lng/a;-><init>(Lpc/a;I)V

    invoke-static {v1, v4, v2, v3}, Lah/x3;->d(Landroid/app/Activity;IZLpc/a;)V

    goto :goto_12d

    :cond_12a
    invoke-virtual {v5}, Loh/p0;->invoke()Ljava/lang/Object;

    :goto_12d
    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_130
    iget-object v1, v0, Lah/b5;->b:Ljava/lang/Object;

    check-cast v1, Loh/b0;

    iget-object v5, v0, Lah/b5;->c:Ljava/lang/Object;

    check-cast v5, Landroid/app/Activity;

    new-instance v9, Lsh/h;

    sget-object v6, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v6

    const v7, 0x7f1300cb

    invoke-virtual {v6, v7}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v6

    new-instance v7, Loh/y;

    invoke-direct {v7, v1, v5}, Loh/y;-><init>(Loh/b0;Landroid/app/Activity;)V

    invoke-direct {v9, v6, v7, v3}, Lsh/h;-><init>(Ljava/lang/String;Lpc/a;I)V

    const v6, 0x7f1300af

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v7

    invoke-virtual {v7, v6}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v10

    const/16 v6, 0x6bc

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v16

    new-instance v6, Lah/z0;

    const/4 v7, 0x5

    invoke-direct {v6, v7, v1, v5}, Lah/z0;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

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

    const v6, 0x7f1300b1

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v7

    invoke-virtual {v7, v6}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v10

    const/16 v6, 0x8dc

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v16

    new-instance v6, Loh/v;

    invoke-direct {v6, v5, v1}, Loh/v;-><init>(Landroid/app/Activity;Loh/b0;)V

    move-object/from16 v25, v6

    invoke-static/range {v9 .. v26}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    const v6, 0x7f130309

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v7

    invoke-virtual {v7, v6}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v6

    const v7, 0x7f130145

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v10

    invoke-virtual {v10, v7}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v7

    const-string v10, ", "

    invoke-static {v6, v10, v7}, La9/b;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    const/16 v6, 0x86a

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v16

    new-instance v6, Lah/b1;

    invoke-direct {v6, v3, v5, v1}, Lah/b1;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    move-object/from16 v25, v6

    invoke-static/range {v9 .. v26}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v3

    const v6, 0x7f1300cc

    invoke-virtual {v3, v6}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    const v6, 0x7f13013a

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v7

    invoke-virtual {v7, v6}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v6

    const-string v7, ": "

    invoke-static {v3, v7, v6}, La9/b;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    const/16 v3, 0x6ce

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v16

    new-instance v3, Llh/r;

    const/4 v6, 0x3

    invoke-direct {v3, v6, v1, v5}, Llh/r;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    move-object/from16 v25, v3

    invoke-static/range {v9 .. v26}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v3

    const v6, 0x7f1300cc

    invoke-virtual {v3, v6}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    const v6, 0x7f13001f

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v10

    invoke-virtual {v10, v6}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v6

    invoke-static {v3, v7, v6}, La9/b;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    const/16 v3, 0x309

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v16

    new-instance v3, Loh/w;

    invoke-direct {v3, v1, v5, v8}, Loh/w;-><init>(Loh/b0;Landroid/app/Activity;I)V

    move-object/from16 v25, v3

    invoke-static/range {v9 .. v26}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    sget-object v3, Lkg/g3;->P0:Lkg/g3;

    invoke-virtual {v3, v2}, Lkg/g3;->t(Z)J

    move-result-wide v2

    long-to-int v3, v2

    if-ltz v3, :cond_25d

    const v2, 0x7f1300b3

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v10

    const/16 v2, 0x4cd

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v16

    new-instance v2, Loh/x;

    invoke-direct {v2, v1, v5, v8}, Loh/x;-><init>(Loh/b0;Landroid/app/Activity;I)V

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

    move-object/from16 v25, v2

    invoke-static/range {v9 .. v26}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    :cond_25d
    sget-object v2, Log/a0;->a:Log/a0;

    invoke-static {}, Log/a0;->h()Z

    move-result v2

    if-eqz v2, :cond_2a4

    sget-object v2, Log/a0;->c:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_26b
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2a4

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Log/a0$a;

    iget-object v10, v3, Log/a0$a;->d:Ljava/lang/String;

    new-instance v15, Lgg/a;

    const/16 v6, 0x19

    invoke-direct {v15, v6}, Lgg/a;-><init>(I)V

    new-instance v6, Lkg/s0;

    invoke-direct {v6, v3, v1, v5, v4}, Lkg/s0;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    const v26, 0xffde

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/16 v16, 0x0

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

    goto :goto_26b

    :cond_2a4
    invoke-virtual {v9, v5}, Lsh/h;->g(Landroid/app/Activity;)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_2aa
    iget-object v1, v0, Lah/b5;->b:Ljava/lang/Object;

    check-cast v1, Lnh/u;

    iget-object v2, v0, Lah/b5;->c:Ljava/lang/Object;

    check-cast v2, Li5/h;

    iget-wide v3, v1, Lnh/u;->f:J

    invoke-virtual {v1, v3, v4}, Lnh/u;->d(J)Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_2bd

    sget-object v1, Lcc/r;->a:Lcc/r;

    goto :goto_2f0

    :cond_2bd
    sget-object v4, Lag/g0;->c:Lcc/n;

    iget-object v4, v1, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/Number;->longValue()J

    move-result-wide v7

    new-instance v9, Ljava/lang/ref/WeakReference;

    invoke-direct {v9, v4}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    new-instance v4, Log/j$c;

    invoke-direct {v4, v9, v2, v1, v3}, Log/j$c;-><init>(Ljava/lang/ref/WeakReference;Li5/h;Lnh/u;Ljava/lang/String;)V

    cmp-long v1, v7, v5

    if-gtz v1, :cond_2e3

    sget-object v1, Lag/g0;->c:Lcc/n;

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/Handler;

    invoke-virtual {v1, v4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_2ee

    :cond_2e3
    sget-object v1, Lag/g0;->c:Lcc/n;

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/Handler;

    invoke-virtual {v1, v4, v7, v8}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :goto_2ee
    sget-object v1, Lcc/r;->a:Lcc/r;

    :goto_2f0
    return-object v1

    :pswitch_2f1
    iget-object v1, v0, Lah/b5;->b:Ljava/lang/Object;

    check-cast v1, Lnh/f0;

    iget-object v2, v0, Lah/b5;->c:Ljava/lang/Object;

    move-object v5, v2

    check-cast v5, Lng/h;

    iget-object v3, v1, Lnh/f0;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object v1, v1, Lnh/f0;->b:Lnh/u;

    iget-object v6, v1, Lnh/u;->b:Lng/e;

    iget-object v7, v1, Lnh/u;->e:Lstudio/scillarium/ottnavigator/ui/Bread;

    const/4 v11, 0x0

    const/16 v12, 0x60

    const/4 v4, 0x1

    const/4 v8, 0x1

    const-wide/16 v9, 0x0

    invoke-static/range {v3 .. v12}, Lstudio/scillarium/ottnavigator/PlayerActivity;->B(Lstudio/scillarium/ottnavigator/PlayerActivity;ILng/h;Lng/e;Lstudio/scillarium/ottnavigator/ui/Bread;IJZI)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_30f
    iget-object v1, v0, Lah/b5;->b:Ljava/lang/Object;

    check-cast v1, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$t;

    iget-object v2, v0, Lah/b5;->c:Ljava/lang/Object;

    check-cast v2, Lkg/i3;

    iput-object v9, v1, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$t;->b:Ljava/lang/Boolean;

    iput-object v9, v1, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$t;->c:Ljava/lang/Integer;

    invoke-virtual {v2, v1}, Lkg/i3;->b(Lstudio/scillarium/ottnavigator/ui/LauncherButtons$t;)V

    invoke-virtual {v2}, Lkg/i3;->a()V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_324
    iget-object v1, v0, Lah/b5;->b:Ljava/lang/Object;

    check-cast v1, Lkg/k;

    iget-object v2, v0, Lah/b5;->c:Ljava/lang/Object;

    check-cast v2, Ljava/util/ArrayList;

    new-instance v3, Lsh/a3;

    sget-object v5, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v5

    const v6, 0x7f130033

    invoke-virtual {v5, v6}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v5

    const/16 v6, 0xe

    invoke-direct {v3, v5, v8, v9, v6}, Lsh/a3;-><init>(Ljava/lang/String;ZLhh/p;I)V

    iget-object v5, v1, Lkg/k;->a:Landroid/app/Activity;

    new-instance v6, Lkg/c0;

    invoke-direct {v6, v1, v8}, Lkg/c0;-><init>(Lkg/k;I)V

    new-instance v7, Lhh/d;

    invoke-direct {v7, v4, v2, v1}, Lhh/d;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v3, v5, v6, v7}, Lsh/a3;->q(Landroid/app/Activity;Lpc/a;Lpc/l;)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_352
    iget-object v1, v0, Lah/b5;->b:Ljava/lang/Object;

    check-cast v1, Ljh/j;

    iget-object v2, v0, Lah/b5;->c:Ljava/lang/Object;

    check-cast v2, Lstudio/scillarium/ottnavigator/f;

    invoke-static {v1, v9, v4}, Lah/k5;->e(Ljh/j;Lfg/c;I)Ljava/lang/Integer;

    move-result-object v1

    if-eqz v1, :cond_39e

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    const/16 v3, 0x1e

    if-le v1, v3, :cond_39b

    sget-object v3, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    sget-wide v8, Lag/g0;->a:J

    add-long/2addr v3, v8

    iput-wide v3, v2, Lstudio/scillarium/ottnavigator/f;->t:J

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Number;->longValue()J

    move-result-wide v3

    new-instance v7, Lstudio/scillarium/ottnavigator/f$e;

    invoke-direct {v7, v2, v1}, Lstudio/scillarium/ottnavigator/f$e;-><init>(Lstudio/scillarium/ottnavigator/f;I)V

    cmp-long v1, v3, v5

    if-gtz v1, :cond_390

    sget-object v1, Lag/g0;->c:Lcc/n;

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/Handler;

    invoke-virtual {v1, v7}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_39b

    :cond_390
    sget-object v1, Lag/g0;->c:Lcc/n;

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/Handler;

    invoke-virtual {v1, v7, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_39b
    :goto_39b
    sget-object v1, Lcc/r;->a:Lcc/r;

    goto :goto_3a0

    :cond_39e
    sget-object v1, Lcc/r;->a:Lcc/r;

    :goto_3a0
    return-object v1

    :pswitch_3a1
    iget-object v1, v0, Lah/b5;->b:Ljava/lang/Object;

    check-cast v1, Lstudio/scillarium/ottnavigator/StudioActivity;

    iget-object v2, v0, Lah/b5;->c:Ljava/lang/Object;

    check-cast v2, Lstudio/scillarium/ottnavigator/ui/views/StudioVideoView;

    iget-object v3, v1, Lstudio/scillarium/ottnavigator/StudioActivity;->n:Lstudio/scillarium/ottnavigator/ui/views/StudioVideoView;

    if-eqz v3, :cond_3bd

    invoke-virtual {v3, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3b4

    goto :goto_3bd

    :cond_3b4
    invoke-virtual {v2}, Lstudio/scillarium/ottnavigator/ui/views/StudioVideoView;->getPlayer()Ltg/h;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Ltg/h;->m(F)V

    goto :goto_3c8

    :cond_3bd
    :goto_3bd
    iput-object v2, v1, Lstudio/scillarium/ottnavigator/StudioActivity;->n:Lstudio/scillarium/ottnavigator/ui/views/StudioVideoView;

    invoke-virtual {v2}, Lstudio/scillarium/ottnavigator/ui/views/StudioVideoView;->getPlayer()Ltg/h;

    move-result-object v2

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-virtual {v2, v3}, Ltg/h;->m(F)V

    :goto_3c8
    sget-object v2, Lag/g0;->c:Lcc/n;

    iget-object v2, v1, Lstudio/scillarium/ottnavigator/StudioActivity;->s:Landroid/widget/FrameLayout;

    if-nez v2, :cond_3d9

    const-wide v2, 0x43000000000L

    sget-object v4, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v2, v3, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    goto :goto_3da

    :cond_3d9
    move-object v9, v2

    :goto_3da
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Number;->longValue()J

    move-result-wide v2

    new-instance v4, Ljava/lang/ref/WeakReference;

    invoke-direct {v4, v9}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    new-instance v7, Ljg/b1;

    invoke-direct {v7, v4, v1}, Ljg/b1;-><init>(Ljava/lang/ref/WeakReference;Lstudio/scillarium/ottnavigator/StudioActivity;)V

    cmp-long v1, v2, v5

    if-gtz v1, :cond_3fc

    sget-object v1, Lag/g0;->c:Lcc/n;

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/Handler;

    invoke-virtual {v1, v7}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_407

    :cond_3fc
    sget-object v1, Lag/g0;->c:Lcc/n;

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/Handler;

    invoke-virtual {v1, v7, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :goto_407
    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_40a
    iget-object v1, v0, Lah/b5;->b:Ljava/lang/Object;

    check-cast v1, Lah/d5;

    iget-object v2, v0, Lah/b5;->c:Ljava/lang/Object;

    check-cast v2, Ljh/c;

    new-instance v3, Lah/d5$a;

    const/16 v4, 0xf

    invoke-direct {v3, v9, v4}, Lah/d5$a;-><init>(Ljava/lang/String;I)V

    invoke-virtual {v1, v2, v3}, Lah/d5;->y(Ljh/a;Lah/d5$a;)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    nop

    :pswitch_data_420
    .packed-switch 0x0
        :pswitch_40a
        :pswitch_3a1
        :pswitch_352
        :pswitch_324
        :pswitch_30f
        :pswitch_2f1
        :pswitch_2aa
        :pswitch_130
        :pswitch_e8
        :pswitch_d4
        :pswitch_c1
        :pswitch_a0
        :pswitch_93
    .end packed-switch
.end method
