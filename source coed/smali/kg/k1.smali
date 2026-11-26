###### Class kg.k1 (kg.k1)
.class public final synthetic Lkg/k1;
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

    iput p1, p0, Lkg/k1;->a:I

    iput-object p2, p0, Lkg/k1;->b:Ljava/lang/Object;

    iput-object p3, p0, Lkg/k1;->c:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 18

    move-object/from16 v0, p0

    iget v1, v0, Lkg/k1;->a:I

    const/16 v2, 0xc

    const/4 v3, 0x2

    const/4 v4, 0x1

    const/4 v5, 0x0

    const/4 v6, 0x0

    packed-switch v1, :pswitch_data_218

    iget-object v1, v0, Lkg/k1;->b:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    iget-object v5, v0, Lkg/k1;->c:Ljava/lang/Object;

    check-cast v5, Lwh/h;

    sget-object v7, Lwh/a;->a:Lwh/t0;

    if-eqz v7, :cond_68

    iget-object v7, v7, Lwh/t0;->a:Ljava/lang/String;

    if-nez v7, :cond_1e

    goto :goto_68

    :cond_1e
    sget-object v8, Lxa/j;->a:[Ljava/lang/String;

    const-wide v9, 0x37b00000000L

    invoke-static {v9, v10, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    new-instance v10, Lcc/j;

    invoke-direct {v10, v9, v7}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const-wide v11, 0x38300000000L

    invoke-static {v11, v12, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    new-instance v9, Lcc/j;

    invoke-direct {v9, v7, v1}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    new-array v1, v3, [Lcc/j;

    aput-object v10, v1, v6

    aput-object v9, v1, v4

    invoke-static {v1}, Ldc/b0;->g([Lcc/j;)Ljava/util/Map;

    move-result-object v1

    new-instance v3, Lzf/a;

    const-wide v9, 0x38a00000000L

    invoke-static {v9, v10, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-wide v9, 0x39200000000L

    invoke-static {v9, v10, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-direct {v3, v4, v7, v1, v6}, Lzf/a;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Z)V

    new-instance v1, Lgh/h;

    invoke-direct {v1, v5, v2}, Lgh/h;-><init>(Ljava/lang/Object;I)V

    invoke-static {v1, v3}, Lwh/a;->a(Lpc/l;Lzf/a;)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    goto :goto_6a

    :cond_68
    :goto_68
    sget-object v1, Lcc/r;->a:Lcc/r;

    :goto_6a
    return-object v1

    :pswitch_6b
    iget-object v1, v0, Lkg/k1;->b:Ljava/lang/Object;

    check-cast v1, Lnh/u;

    iget-object v2, v0, Lkg/k1;->c:Ljava/lang/Object;

    move-object v7, v2

    check-cast v7, Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object v2, v1, Lnh/u;->d:Lng/h;

    if-eqz v2, :cond_7d

    invoke-virtual {v2}, Lng/h;->A()Lfg/c;

    move-result-object v2

    goto :goto_99

    :cond_7d
    sget-object v2, Lah/e2;->a:Lah/e2;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v2, Lah/e2;->f:Lah/v0;

    iget-object v8, v1, Lnh/u;->b:Lng/e;

    sget-object v9, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v9

    sget-wide v11, Lag/g0;->a:J

    add-long/2addr v9, v11

    invoke-virtual {v2, v8, v4, v9, v10}, Lah/v0;->h(Lng/e;IJ)Ljava/util/List;

    move-result-object v2

    invoke-static {v2}, Ldc/s;->c0(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lfg/c;

    :goto_99
    if-eqz v2, :cond_b1

    sget-object v5, Lah/e2;->a:Lah/e2;

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v5, Lah/e2;->f:Lah/v0;

    iget-object v8, v1, Lnh/u;->b:Lng/e;

    iget-wide v9, v2, Lfg/c;->g:J

    const/16 v11, 0x3e8

    int-to-long v11, v11

    sub-long/2addr v9, v11

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v8, v9, v10, v6}, Lah/v0;->g(Lng/e;JZ)Lfg/c;

    move-result-object v5

    :cond_b1
    if-nez v5, :cond_e5

    sget-object v5, Lah/e2;->a:Lah/e2;

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v5, Lah/e2;->f:Lah/v0;

    if-eqz v2, :cond_bf

    iget-wide v8, v2, Lfg/c;->g:J

    goto :goto_d1

    :cond_bf
    iget-object v2, v1, Lnh/u;->d:Lng/h;

    if-eqz v2, :cond_c8

    invoke-virtual {v2}, Lng/h;->u()J

    move-result-wide v8

    goto :goto_d1

    :cond_c8
    sget-object v2, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    sget-wide v10, Lag/g0;->a:J

    add-long/2addr v8, v10

    :goto_d1
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v2}, Lag/h0;->t(Ljava/lang/Integer;)J

    move-result-wide v2

    sub-long/2addr v8, v2

    iget-object v2, v1, Lnh/u;->b:Lng/e;

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v8, v9, v2}, Lah/v0;->o(JLng/e;)Lng/h;

    move-result-object v2

    :goto_e3
    move-object v9, v2

    goto :goto_eb

    :cond_e5
    new-instance v2, Lng/h;

    invoke-direct {v2, v5}, Lng/h;-><init>(Lfg/c;)V

    goto :goto_e3

    :goto_eb
    iget-object v10, v1, Lnh/u;->b:Lng/e;

    iget-object v11, v1, Lnh/u;->e:Lstudio/scillarium/ottnavigator/ui/Bread;

    const/4 v15, 0x0

    const/16 v16, 0x60

    const/4 v8, 0x1

    const/4 v12, 0x1

    const-wide/16 v13, 0x0

    invoke-static/range {v7 .. v16}, Lstudio/scillarium/ottnavigator/PlayerActivity;->B(Lstudio/scillarium/ottnavigator/PlayerActivity;ILng/h;Lng/e;Lstudio/scillarium/ottnavigator/ui/Bread;IJZI)V

    invoke-virtual {v7, v4}, Lstudio/scillarium/ottnavigator/PlayerActivity;->w(Z)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_ff
    iget-object v1, v0, Lkg/k1;->b:Ljava/lang/Object;

    check-cast v1, Lsh/a3;

    iget-object v2, v0, Lkg/k1;->c:Ljava/lang/Object;

    check-cast v2, Ljava/lang/String;

    iget-object v3, v1, Lsh/a3;->l:Landroid/widget/EditText;

    if-nez v3, :cond_10c

    move-object v3, v5

    :cond_10c
    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v1, v1, Lsh/a3;->m:Landroid/view/View;

    if-nez v1, :cond_114

    goto :goto_115

    :cond_114
    move-object v5, v1

    :goto_115
    invoke-virtual {v5}, Landroid/view/View;->requestFocus()Z

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_11b
    iget-object v1, v0, Lkg/k1;->b:Ljava/lang/Object;

    check-cast v1, Landroid/app/Activity;

    iget-object v3, v0, Lkg/k1;->c:Ljava/lang/Object;

    check-cast v3, Lpc/a;

    invoke-static {v2, v1, v3}, Lsh/f2;->b(ILandroid/app/Activity;Lpc/a;)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_129
    iget-object v1, v0, Lkg/k1;->b:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Throwable;

    iget-object v2, v0, Lkg/k1;->c:Ljava/lang/Object;

    check-cast v2, Ljava/lang/Exception;

    if-nez v1, :cond_134

    move-object v1, v2

    :cond_134
    :goto_134
    invoke-virtual {v1}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object v2

    if-eqz v2, :cond_13f

    invoke-virtual {v1}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object v1

    goto :goto_134

    :cond_13f
    return-object v1

    :pswitch_140
    iget-object v1, v0, Lkg/k1;->b:Ljava/lang/Object;

    check-cast v1, Lnh/d0;

    iget-object v2, v0, Lkg/k1;->c:Ljava/lang/Object;

    check-cast v2, Lng/e;

    sget-object v3, Lkg/g3;->U0:Lkg/g3;

    invoke-virtual {v3, v4}, Lkg/g3;->l(Z)Z

    move-result v3

    if-nez v3, :cond_1be

    sget-object v3, Lah/r0;->a:Lah/r0$b;

    iget-object v3, v1, Lnh/d0;->a:Lnh/u;

    iget-object v7, v3, Lnh/u;->b:Lng/e;

    invoke-static {v7}, Lah/r0;->c(Lng/e;)Ljava/util/List;

    move-result-object v7

    if-eqz v7, :cond_1be

    iget-object v8, v3, Lnh/u;->d:Lng/h;

    if-eqz v8, :cond_167

    invoke-virtual {v3}, Lnh/u;->e()Z

    move-result v9

    if-eqz v9, :cond_167

    goto :goto_168

    :cond_167
    move-object v8, v5

    :goto_168
    if-nez v8, :cond_175

    invoke-static {v7, v4}, Ldc/s;->W(Ljava/lang/Iterable;I)Ljava/util/List;

    move-result-object v4

    invoke-static {v4}, Ldc/s;->b0(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lng/e;

    goto :goto_1a5

    :cond_175
    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v9

    sub-int/2addr v9, v4

    invoke-static {v9, v7}, Ldc/s;->t0(ILjava/util/List;)Ljava/util/List;

    move-result-object v4

    check-cast v4, Ljava/lang/Iterable;

    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_184
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_1a2

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    move-object v9, v7

    check-cast v9, Lng/e;

    iget-boolean v10, v9, Lng/e;->k:Z

    if-eqz v10, :cond_184

    invoke-virtual {v9}, Lng/e;->p()J

    move-result-wide v9

    invoke-virtual {v8}, Lng/h;->u()J

    move-result-wide v11

    cmp-long v13, v9, v11

    if-gez v13, :cond_184

    move-object v5, v7

    :cond_1a2
    move-object v4, v5

    check-cast v4, Lng/e;

    :goto_1a5
    if-eqz v4, :cond_1be

    sget-object v5, Lah/e2;->a:Lah/e2;

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v5, Lah/e2;->e:Lah/i0;

    iget-object v3, v3, Lnh/u;->b:Lng/e;

    invoke-virtual {v5, v3}, Lah/i0;->s(Lng/e;)V

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v1, v3}, Lnh/d0;->b(Ljava/lang/Integer;)V

    const/4 v3, 0x4

    invoke-static {v3, v4}, Lah/r0;->e(ILng/e;)V

    :cond_1be
    sget-object v3, Lag/g0;->c:Lcc/n;

    const/4 v3, -0x1

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Number;->longValue()J

    move-result-wide v3

    new-instance v5, Lnh/b0;

    invoke-direct {v5, v2, v1}, Lnh/b0;-><init>(Lng/e;Lnh/d0;)V

    const-wide/16 v1, 0x0

    cmp-long v6, v3, v1

    if-gtz v6, :cond_1e0

    sget-object v1, Lag/g0;->c:Lcc/n;

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/Handler;

    invoke-virtual {v1, v5}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_1eb

    :cond_1e0
    sget-object v1, Lag/g0;->c:Lcc/n;

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/Handler;

    invoke-virtual {v1, v5, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :goto_1eb
    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_1ee
    iget-object v1, v0, Lkg/k1;->b:Ljava/lang/Object;

    check-cast v1, Lkg/k;

    iget-object v2, v0, Lkg/k1;->c:Ljava/lang/Object;

    check-cast v2, Ljava/util/ArrayList;

    new-instance v3, Lsh/a3;

    sget-object v4, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v4

    const v7, 0x7f130033

    invoke-virtual {v4, v7}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    const/16 v7, 0xe

    invoke-direct {v3, v4, v6, v5, v7}, Lsh/a3;-><init>(Ljava/lang/String;ZLhh/p;I)V

    iget-object v4, v1, Lkg/k;->a:Landroid/app/Activity;

    new-instance v6, Lah/m3;

    const/4 v7, 0x3

    invoke-direct {v6, v7, v1, v2}, Lah/m3;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v3, v4, v5, v6}, Lsh/a3;->q(Landroid/app/Activity;Lpc/a;Lpc/l;)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_data_218
    .packed-switch 0x0
        :pswitch_1ee
        :pswitch_140
        :pswitch_129
        :pswitch_11b
        :pswitch_ff
        :pswitch_6b
    .end packed-switch
.end method
