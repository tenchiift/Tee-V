###### Class ah.v2 (ah.v2)
.class public final synthetic Lah/v2;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;I)V
    .registers 3

    iput p2, p0, Lah/v2;->a:I

    iput-object p1, p0, Lah/v2;->b:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 26

    move-object/from16 v0, p0

    iget v1, v0, Lah/v2;->a:I

    const/4 v2, -0x1

    const/4 v3, 0x0

    const/4 v4, 0x1

    const/4 v5, 0x0

    iget-object v6, v0, Lah/v2;->b:Ljava/lang/Object;

    packed-switch v1, :pswitch_data_216

    check-cast v6, Landroid/content/Context;

    sget-object v1, Lm3/j;->a:[Landroid/graphics/Bitmap$Config;

    invoke-virtual {v6}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v1

    if-eqz v1, :cond_1b

    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    return-object v1

    :cond_1b
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "cacheDir == null"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :pswitch_23
    check-cast v6, Lxg/c;

    iget-object v1, v6, Lxg/c;->b:Lfg/c;

    iget-object v1, v1, Lfg/c;->a:Ljava/lang/String;

    invoke-virtual {v6, v1}, Lxg/c;->e(Ljava/lang/String;)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_2f
    check-cast v6, Lwh/k0;

    sget-object v1, Lwh/p0$a;->a:Lcg/z;

    invoke-virtual {v1}, Lcg/z;->c()Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lwh/p0$a;->b:Lcg/z;

    invoke-virtual {v2}, Lcg/z;->c()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Lah/r2;

    const/16 v4, 0x14

    invoke-direct {v3, v6, v4}, Lah/r2;-><init>(Ljava/lang/Object;I)V

    new-instance v4, Lah/c1;

    const/16 v5, 0x10

    invoke-direct {v4, v6, v5}, Lah/c1;-><init>(Ljava/lang/Object;I)V

    if-eqz v1, :cond_59

    if-nez v2, :cond_50

    goto :goto_59

    :cond_50
    new-instance v5, Lwh/m0;

    invoke-direct {v5, v1, v2, v3, v4}, Lwh/m0;-><init>(Ljava/lang/String;Ljava/lang/String;Lpc/a;Lpc/a;)V

    invoke-static {v1, v2, v5}, Lwh/a;->b(Ljava/lang/String;Ljava/lang/String;Lpc/l;)V

    goto :goto_5c

    :cond_59
    :goto_59
    invoke-virtual {v4}, Lah/c1;->invoke()Ljava/lang/Object;

    :goto_5c
    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_5f
    check-cast v6, Lpc/a;

    if-eqz v6, :cond_66

    invoke-interface {v6}, Lpc/a;->invoke()Ljava/lang/Object;

    :cond_66
    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_69
    check-cast v6, Lvh/r0;

    new-instance v7, Lsh/h;

    const-wide v8, 0x9b000000000L

    sget-object v1, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v8, v9, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v8, Lvh/q0;

    invoke-direct {v8, v5, v6}, Lvh/q0;-><init>(ILvh/r0;)V

    const/4 v9, 0x4

    invoke-direct {v7, v3, v8, v9}, Lsh/h;-><init>(Ljava/lang/String;Lpc/a;I)V

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    const/4 v11, 0x2

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    const/4 v13, 0x3

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    const/16 v16, 0x5

    invoke-static/range {v16 .. v16}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v17

    const/16 v18, 0x6

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    const/16 v20, 0x7

    invoke-static/range {v20 .. v20}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v21

    const/16 v22, 0x4

    const/16 v9, 0x9

    new-array v9, v9, [Ljava/lang/Integer;

    aput-object v3, v9, v5

    aput-object v8, v9, v4

    aput-object v10, v9, v11

    aput-object v12, v9, v13

    aput-object v14, v9, v22

    aput-object v15, v9, v16

    aput-object v17, v9, v18

    aput-object v19, v9, v20

    const/16 v3, 0x8

    aput-object v21, v9, v3

    invoke-static {v9}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_cf
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_138

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Number;

    invoke-virtual {v4}, Ljava/lang/Number;->intValue()I

    move-result v4

    if-eq v4, v2, :cond_ff

    if-eqz v4, :cond_e9

    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v5

    :goto_e7
    move-object v8, v5

    goto :goto_115

    :cond_e9
    sget-object v5, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v5

    const v8, 0x7f13039e

    invoke-virtual {v5, v8}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v5

    const-wide v8, 0x9ce00000000L

    invoke-static {v8, v9, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    goto :goto_e7

    :cond_ff
    sget-object v5, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v5

    const v8, 0x7f13004d

    invoke-virtual {v5, v8}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v5

    const-wide v8, 0x9be00000000L

    invoke-static {v8, v9, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    goto :goto_e7

    :goto_115
    new-instance v5, Lmh/i;

    invoke-direct {v5, v4, v6}, Lmh/i;-><init>(ILvh/r0;)V

    const v24, 0xfffe

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    move-object/from16 v23, v5

    invoke-static/range {v7 .. v24}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    goto :goto_cf

    :cond_138
    iget-object v1, v6, Lvh/r0;->a:Landroid/app/Activity;

    invoke-virtual {v7, v1}, Lsh/h;->g(Landroid/app/Activity;)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_140
    check-cast v6, Lsh/c4;

    iget-object v1, v6, Lsh/d;->b:Lsh/w4;

    if-eqz v1, :cond_147

    move-object v3, v1

    :cond_147
    invoke-virtual {v3}, Landroid/app/Dialog;->dismiss()V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_14d
    check-cast v6, Llh/v;

    invoke-virtual {v6}, Llh/v;->i()V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_155
    check-cast v6, Landroid/view/View;

    return-object v6

    :pswitch_158
    check-cast v6, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;

    sget v1, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;->u:I

    sget-boolean v1, Lvh/m1;->a:Z

    iget-object v1, v6, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;->j:Lnh/u;

    if-nez v1, :cond_163

    goto :goto_164

    :cond_163
    move-object v3, v1

    :goto_164
    iget-object v1, v3, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    invoke-static {v1}, Lvh/m1;->v(Landroid/app/Activity;)Lcc/j;

    move-result-object v1

    iget-object v1, v1, Lcc/j;->b:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    return-object v1

    :pswitch_177
    check-cast v6, Loh/k4;

    sget-object v1, Lkg/g3;->i:Lkg/g3$a;

    sget-object v2, Lkg/g3;->y4:Lkg/g3;

    const-string v3, "yes"

    invoke-static {v1, v2, v3}, Lkg/g3$a;->c(Lkg/g3$a;Lkg/g3;Ljava/lang/Object;)V

    iget-object v1, v6, Loh/k4;->a:Loh/d4;

    invoke-virtual {v1, v5}, Loh/d4;->X(Z)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_18a
    check-cast v6, Lng/e;

    sget-object v1, Lah/e2;->a:Lah/e2;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v1, Lah/e2;->e:Lah/i0;

    invoke-static {v1, v3, v6, v5, v4}, Lah/i0;->w(Lah/i0;Lng/c;Lng/e;ZI)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_199
    check-cast v6, Lkotlin/jvm/internal/w;

    iget-boolean v1, v6, Lkotlin/jvm/internal/w;->a:Z

    xor-int/2addr v1, v4

    iput-boolean v1, v6, Lkotlin/jvm/internal/w;->a:Z

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_1a3
    check-cast v6, Lvh/p$a;

    iget-object v1, v6, Lvh/p$a;->b:Ljava/lang/String;

    return-object v1

    :pswitch_1a8
    check-cast v6, Lkg/t0;

    invoke-virtual {v6}, Lkg/t0;->invoke()Ljava/lang/Object;

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_1b0
    check-cast v6, Lstudio/scillarium/ottnavigator/c;

    sget-object v1, Lstudio/scillarium/ottnavigator/c;->o0:Lcc/j;

    sget-object v1, Lstudio/scillarium/ottnavigator/a;->c:Landroidx/lifecycle/x;

    invoke-virtual {v1}, Landroidx/lifecycle/w;->d()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lhh/o;

    if-nez v1, :cond_1c1

    sget-object v1, Lcc/r;->a:Lcc/r;

    goto :goto_1f3

    :cond_1c1
    invoke-virtual {v6}, Landroidx/fragment/app/c;->K()Landroidx/fragment/app/FragmentActivity;

    move-result-object v3

    sget-object v4, Lag/g0;->c:Lcc/n;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Number;->longValue()J

    move-result-wide v4

    new-instance v2, Lkg/o;

    invoke-direct {v2, v3, v1}, Lkg/o;-><init>(Landroid/app/Activity;Lhh/o;)V

    const-wide/16 v6, 0x0

    cmp-long v1, v4, v6

    if-gtz v1, :cond_1e6

    sget-object v1, Lag/g0;->c:Lcc/n;

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/Handler;

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_1f1

    :cond_1e6
    sget-object v1, Lag/g0;->c:Lcc/n;

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/Handler;

    invoke-virtual {v1, v2, v4, v5}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :goto_1f1
    sget-object v1, Lcc/r;->a:Lcc/r;

    :goto_1f3
    return-object v1

    :pswitch_1f4
    check-cast v6, Ldh/j;

    sget-object v1, Ldh/d;->b:Lcc/n;

    invoke-static {v5, v6}, Ldh/d$a;->a(ZLdh/j;)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_1fe
    check-cast v6, Lah/d5;

    invoke-virtual {v6}, Lah/d5;->F()V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_206
    check-cast v6, Landroidx/fragment/app/FragmentActivity;

    sget-boolean v1, Lvh/m1;->a:Z

    invoke-static {v6}, Lvh/m1;->o(Landroid/app/Activity;)Lstudio/scillarium/ottnavigator/c;

    move-result-object v1

    if-eqz v1, :cond_213

    invoke-static {v1, v5, v4, v4}, Lstudio/scillarium/ottnavigator/c;->k0(Lstudio/scillarium/ottnavigator/c;ZZI)V

    :cond_213
    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_data_216
    .packed-switch 0x0
        :pswitch_206
        :pswitch_1fe
        :pswitch_1f4
        :pswitch_1b0
        :pswitch_1a8
        :pswitch_1a3
        :pswitch_199
        :pswitch_18a
        :pswitch_177
        :pswitch_158
        :pswitch_155
        :pswitch_14d
        :pswitch_140
        :pswitch_69
        :pswitch_5f
        :pswitch_2f
        :pswitch_23
    .end packed-switch
.end method
