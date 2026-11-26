###### Class ah.b1 (ah.b1)
.class public final synthetic Lah/b1;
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

    iput p1, p0, Lah/b1;->a:I

    iput-object p2, p0, Lah/b1;->b:Ljava/lang/Object;

    iput-object p3, p0, Lah/b1;->c:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 26

    move-object/from16 v0, p0

    iget v1, v0, Lah/b1;->a:I

    const/4 v2, 0x0

    sget-object v3, Lxa/k;->a:[Ljava/lang/String;

    const/4 v4, 0x0

    iget-object v5, v0, Lah/b1;->c:Ljava/lang/Object;

    iget-object v6, v0, Lah/b1;->b:Ljava/lang/Object;

    packed-switch v1, :pswitch_data_200

    check-cast v6, Lsh/h2;

    check-cast v5, Lng/e;

    iget-object v1, v6, Lsh/h2;->g:Lsh/h2$a;

    if-nez v1, :cond_20

    const-wide v1, 0x7f4f00000000L

    invoke-static {v1, v2, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-object v1, v4

    :cond_20
    iget-object v1, v1, Lsh/h2$a;->g:Landroid/widget/TextView;

    invoke-virtual {v5}, Lng/e;->displayName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v1, v6, Lsh/h2;->g:Lsh/h2$a;

    if-nez v1, :cond_36

    const-wide v1, 0x7f5100000000L

    invoke-static {v1, v2, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    goto :goto_37

    :cond_36
    move-object v4, v1

    :goto_37
    iget-object v1, v4, Lsh/h2$a;->h:Landroid/widget/TextView;

    const-wide v7, 0x7f5300000000L

    invoke-static {v7, v8, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    new-instance v1, Ljg/y0;

    const/16 v2, 0x8

    invoke-direct {v1, v2, v5, v6}, Ljg/y0;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-static {v1}, Lag/g0;->d(Lpc/a;)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_52
    check-cast v6, Log/a0$a;

    check-cast v5, Lpc/a;

    sget-object v1, Lkg/f3;->e:Lcg/z;

    iget v2, v6, Log/a0$a;->a:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcg/z;->e(Ljava/lang/Object;)V

    sget-object v1, Lah/r0;->a:Lah/r0$b;

    invoke-static {}, Lah/r0;->d()V

    sget-object v1, Lah/k;->a:Lah/k;

    invoke-static {}, Lah/k;->a()V

    if-eqz v5, :cond_70

    invoke-interface {v5}, Lpc/a;->invoke()Ljava/lang/Object;

    :cond_70
    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_73
    check-cast v6, Lsh/q1;

    check-cast v5, Lsh/q1$c;

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lsh/q1;->s()Ljava/util/List;

    move-result-object v1

    check-cast v1, Ljava/util/Collection;

    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iget-object v1, v5, Lsh/q1$c;->a:Ljava/lang/String;

    invoke-virtual {v6, v1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_91

    invoke-virtual {v6, v1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    goto :goto_94

    :cond_91
    invoke-virtual {v6, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :goto_94
    sget-object v1, Lkg/f3;->z:Lcg/z;

    const/4 v10, 0x0

    const/16 v11, 0x3e

    const-string v7, ","

    const/4 v8, 0x0

    const/4 v9, 0x0

    invoke-static/range {v6 .. v11}, Ldc/s;->h0(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/String;Lpc/l;I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcg/z;->e(Ljava/lang/Object;)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_a7
    check-cast v6, Loh/p3;

    check-cast v5, Lsh/x;

    sget-object v1, Lah/e2;->a:Lah/e2;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v1, Lah/e2;->e:Lah/i0;

    iget-object v3, v6, Loh/p3;->j:Lng/c;

    if-nez v3, :cond_b7

    goto :goto_b8

    :cond_b7
    move-object v4, v3

    :goto_b8
    const/16 v3, 0x3e

    invoke-static {v1, v4, v2, v3}, Lah/i0;->l(Lah/i0;Lng/c;ZI)Ljava/util/List;

    move-result-object v1

    sget-object v2, Lag/g0;->c:Lcc/n;

    const/4 v2, -0x1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Number;->longValue()J

    move-result-wide v2

    new-instance v4, Loh/p3$e;

    invoke-direct {v4, v5, v6, v1}, Loh/p3$e;-><init>(Lsh/x;Loh/p3;Ljava/util/List;)V

    const-wide/16 v5, 0x0

    cmp-long v1, v2, v5

    if-gtz v1, :cond_e0

    sget-object v1, Lag/g0;->c:Lcc/n;

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/Handler;

    invoke-virtual {v1, v4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_eb

    :cond_e0
    sget-object v1, Lag/g0;->c:Lcc/n;

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/Handler;

    invoke-virtual {v1, v4, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :goto_eb
    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_ee
    check-cast v6, Landroid/app/Activity;

    check-cast v5, Loh/b0;

    new-instance v7, Lsh/h;

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    const v2, 0x7f1300ca

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Loh/v;

    invoke-direct {v2, v5, v6}, Loh/v;-><init>(Loh/b0;Landroid/app/Activity;)V

    const/4 v3, 0x4

    invoke-direct {v7, v1, v2, v3}, Lsh/h;-><init>(Ljava/lang/String;Lpc/a;I)V

    sget-object v1, Lah/e2;->a:Lah/e2;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v1, Lah/e2;->e:Lah/i0;

    const/4 v2, 0x5

    invoke-static {v1, v2}, Lah/i0;->j(Lah/i0;I)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_11a
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_156

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lng/c;

    iget-object v8, v2, Lng/c;->b:Ljava/lang/String;

    iget-object v3, v2, Lng/c;->a:Log/i;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget v3, v3, Log/i;->b:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    new-instance v3, Lkg/q0;

    const/4 v4, 0x2

    invoke-direct {v3, v6, v2, v5, v4}, Lkg/q0;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    const v24, 0xff9e

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    move-object/from16 v23, v3

    invoke-static/range {v7 .. v24}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    goto :goto_11a

    :cond_156
    invoke-virtual {v7, v6}, Lsh/h;->g(Landroid/app/Activity;)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_15c
    check-cast v6, Lpc/a;

    check-cast v5, Lcc/n;

    invoke-virtual {v5}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    check-cast v1, Ljava/lang/Iterable;

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_16c
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1bb

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lng/e;

    sget-object v5, Lah/r0;->a:Lah/r0$b;

    invoke-static {v2}, Lah/r0;->c(Lng/e;)Ljava/util/List;

    move-result-object v5

    if-nez v5, :cond_184

    invoke-static {v2}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v5

    :cond_184
    check-cast v5, Ljava/lang/Iterable;

    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_18a
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_16c

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lng/e;

    invoke-virtual {v5}, Lng/e;->q()Lah/m1;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-wide v7, 0x740e00000000L

    invoke-static {v7, v8, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    iput-object v4, v5, Lah/m1;->h:Ljava/lang/Integer;

    sget-object v5, Lcc/r;->a:Lcc/r;

    sget-object v5, Lah/e2;->a:Lah/e2;

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v5, Lah/e2;->i:Lah/v1;

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v7, Lag/g0;->c:Lcc/n;

    iget-object v5, v5, Lah/v1;->f:Lah/v1$a;

    invoke-virtual {v5}, Lah/v1$a;->a()V

    goto :goto_18a

    :cond_1bb
    if-eqz v6, :cond_1c0

    invoke-interface {v6}, Lpc/a;->invoke()Ljava/lang/Object;

    :cond_1c0
    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_1c3
    check-cast v6, Lpc/p;

    check-cast v5, Llh/t;

    iget-object v1, v5, Llh/t;->e:Ljava/util/LinkedHashSet;

    iget-object v3, v5, Llh/t;->b:Ljava/util/List;

    check-cast v3, Ljava/lang/Iterable;

    new-instance v4, Ldc/r;

    invoke-direct {v4, v3}, Ldc/r;-><init>(Ljava/lang/Iterable;)V

    new-instance v3, Llh/s;

    invoke-direct {v3, v5, v2}, Llh/s;-><init>(Ljava/lang/Object;I)V

    invoke-static {v4, v3}, Lwc/q;->B(Lwc/h;Lpc/l;)Lwc/f;

    move-result-object v2

    invoke-static {v2}, Lwc/q;->F(Lwc/h;)Ljava/util/List;

    move-result-object v2

    invoke-interface {v6, v1, v2}, Lpc/p;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_1e5
    check-cast v6, Landroid/media/AudioManager;

    check-cast v5, Lstudio/scillarium/ottnavigator/f$d;

    const/4 v1, 0x3

    invoke-virtual {v6, v1}, Landroid/media/AudioManager;->getStreamVolume(I)I

    move-result v1

    iget-object v2, v5, Lstudio/scillarium/ottnavigator/f$d;->l:Lstudio/scillarium/ottnavigator/ui/widget/VerticalSeekBar;

    invoke-virtual {v2, v1}, Landroid/widget/ProgressBar;->setProgress(I)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_1f6
    check-cast v6, Lpc/l;

    check-cast v5, Lah/d1$a;

    invoke-interface {v6, v5}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_data_200
    .packed-switch 0x0
        :pswitch_1f6
        :pswitch_1e5
        :pswitch_1c3
        :pswitch_15c
        :pswitch_ee
        :pswitch_a7
        :pswitch_73
        :pswitch_52
    .end packed-switch
.end method
