###### Class dh.h (dh.h)
.class public final synthetic Ldh/h;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;I)V
    .registers 3

    iput p2, p0, Ldh/h;->a:I

    iput-object p1, p0, Ldh/h;->b:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 36

    move-object/from16 v0, p0

    iget v1, v0, Ldh/h;->a:I

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    const/4 v3, 0x0

    const/4 v4, 0x1

    const/4 v5, 0x0

    iget-object v6, v0, Ldh/h;->b:Ljava/lang/Object;

    packed-switch v1, :pswitch_data_260

    check-cast v6, Lwh/e;

    invoke-virtual {v6, v3, v3, v3}, Lwh/e;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_16
    move-object v2, v6

    check-cast v2, Lsh/p3;

    const/4 v6, 0x0

    const/16 v7, 0x1f

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-static/range {v2 .. v7}, Lsh/p3;->h(Lsh/p3;Lng/c;Lng/e;Ljava/lang/Object;Lsh/n3;I)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_25
    check-cast v6, Landroid/app/Dialog;

    const v1, 0x7f0a0fe9

    invoke-virtual {v6, v1}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v1

    return-object v1

    :pswitch_2f
    check-cast v6, Lsh/q1;

    iget-object v1, v6, Lsh/q1;->e:Lnh/u;

    iget-object v1, v1, Lnh/u;->b:Lng/e;

    iget-object v1, v1, Lng/e;->c:Ljava/lang/String;

    return-object v1

    :pswitch_38
    check-cast v6, Lsh/r;

    sget-object v1, Lah/e2;->a:Lah/e2;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v1, Lah/e2;->g:Lah/q5;

    iget-object v2, v6, Lsh/r;->a:Lng/h;

    invoke-virtual {v1, v2, v4}, Lah/q5;->e(Lng/h;Z)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_49
    check-cast v6, Lsh/h;

    iget-object v1, v6, Lsh/h;->p:Lsh/h$f;

    if-nez v1, :cond_50

    move-object v1, v3

    :cond_50
    iget-object v1, v1, Lsh/h$f;->g:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    instance-of v2, v1, Landroid/view/ViewGroup;

    if-eqz v2, :cond_5d

    move-object v3, v1

    check-cast v3, Landroid/view/ViewGroup;

    :cond_5d
    return-object v3

    :pswitch_5e
    check-cast v6, Lqh/a;

    iget-object v1, v6, Lqh/a;->b:Loh/h3;

    iget-object v3, v6, Lqh/a;->a:Landroid/app/Activity;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-wide v6, 0x75cd00000000L

    invoke-static {v6, v7, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    new-instance v8, Lsh/b2;

    sget-object v6, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v6

    const v7, 0x7f13005f

    invoke-virtual {v6, v7}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v9

    const-wide v6, 0x75d700000000L

    invoke-static {v6, v7, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    sget-object v6, Lvh/b0;->a:Lcc/n;

    invoke-static {}, Lvh/k;->f()Ljava/lang/String;

    move-result-object v6

    const-wide v10, 0x75e600000000L

    invoke-static {v10, v11, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-static {v6}, Lvh/b0;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-wide v10, 0x75f400000000L

    invoke-static {v10, v11, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const-wide v10, 0x75f600000000L

    invoke-static {v10, v11, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v6, v7, v2, v5}, Lxc/l;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v2

    const-string v5, "https://app.ott-nav.com/service/addprovider?device="

    invoke-static {v5, v2}, Landroidx/appcompat/widget/y;->e(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    const/4 v2, 0x3

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v5

    const-wide/16 v11, 0x3e8

    long-to-double v11, v11

    mul-double v5, v5, v11

    double-to-long v5, v5

    new-instance v12, Lag/a0;

    invoke-direct {v12, v5, v6}, Lag/a0;-><init>(J)V

    new-instance v13, Loh/n2;

    invoke-direct {v13, v4, v3, v1}, Loh/n2;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    const/4 v11, 0x0

    invoke-direct/range {v8 .. v13}, Lsh/b2;-><init>(Ljava/lang/String;Ljava/lang/String;ZLag/a0;Loh/n2;)V

    invoke-virtual {v8, v3}, Lsh/b2;->m(Landroid/app/Activity;)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_d7
    check-cast v6, Loh/k4;

    sget-object v1, Lkg/g3;->i:Lkg/g3$a;

    sget-object v2, Lkg/g3;->y4:Lkg/g3;

    const-string v3, "no"

    invoke-static {v1, v2, v3}, Lkg/g3$a;->c(Lkg/g3$a;Lkg/g3;Ljava/lang/Object;)V

    iget-object v1, v6, Loh/k4;->a:Loh/d4;

    invoke-virtual {v1, v5}, Loh/d4;->X(Z)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_ea
    check-cast v6, Ljh/j;

    sget-object v1, Lah/e2;->a:Lah/e2;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v2, Lah/e2;->h:Lah/d5;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v2, Lah/c5;

    invoke-direct {v2, v6, v5}, Lah/c5;-><init>(Ljava/lang/Object;I)V

    invoke-static {v1, v2}, Lah/e2;->f(Lah/e2;Lpc/a;)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_101
    check-cast v6, Loh/h3;

    invoke-virtual {v6}, Loh/h3;->r()V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_109
    check-cast v6, Lng/e;

    invoke-virtual {v6}, Lng/e;->q()Lah/m1;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v2, v1, Lah/m1;->s:Ljava/lang/Boolean;

    if-eqz v2, :cond_11a

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v5

    :cond_11a
    xor-int/lit8 v2, v5, 0x1

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    iput-object v2, v1, Lah/m1;->s:Ljava/lang/Boolean;

    sget-object v1, Lcc/r;->a:Lcc/r;

    sget-object v1, Lah/e2;->a:Lah/e2;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v1, Lah/e2;->i:Lah/v1;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v2, Lag/g0;->c:Lcc/n;

    iget-object v1, v1, Lah/v1;->f:Lah/v1$a;

    invoke-virtual {v1}, Lah/v1$a;->a()V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_138
    check-cast v6, Lmh/p;

    invoke-virtual {v6, v5}, Lmh/p;->g(I)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_140
    check-cast v6, Lsh/z0;

    invoke-virtual {v6}, Lsh/z0;->invoke()Ljava/lang/Object;

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_148
    check-cast v6, Lkg/k;

    iget-object v1, v6, Lkg/k;->j:Lpc/a;

    if-eqz v1, :cond_151

    invoke-interface {v1}, Lpc/a;->invoke()Ljava/lang/Object;

    :cond_151
    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_154
    check-cast v6, Lstudio/scillarium/ottnavigator/i;

    sget-object v1, Lag/g0;->c:Lcc/n;

    const/4 v1, -0x1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Number;->longValue()J

    move-result-wide v1

    new-instance v3, Ljg/t1;

    invoke-direct {v3, v6}, Ljg/t1;-><init>(Lstudio/scillarium/ottnavigator/i;)V

    const-wide/16 v4, 0x0

    cmp-long v6, v1, v4

    if-gtz v6, :cond_178

    sget-object v1, Lag/g0;->c:Lcc/n;

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/Handler;

    invoke-virtual {v1, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_183

    :cond_178
    sget-object v4, Lag/g0;->c:Lcc/n;

    invoke-virtual {v4}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/os/Handler;

    invoke-virtual {v4, v3, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :goto_183
    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_186
    check-cast v6, Lstudio/scillarium/ottnavigator/StudioActivity;

    sget v1, Lstudio/scillarium/ottnavigator/StudioActivity;->u:I

    new-instance v7, Lkg/u2;

    new-instance v9, Lkg/e2;

    const/16 v1, 0xe

    invoke-direct {v9, v1}, Lkg/e2;-><init>(I)V

    sget-object v18, Lkg/g3;->A3:Lkg/g3;

    new-instance v10, Lkg/z0;

    new-instance v12, Lkg/a2;

    const/16 v1, 0xf

    invoke-direct {v12, v1}, Lkg/a2;-><init>(I)V

    new-instance v15, Lkg/x1;

    invoke-direct {v15, v5}, Lkg/x1;-><init>(I)V

    new-instance v1, Lkg/o1;

    const/16 v2, 0x11

    invoke-direct {v1, v2}, Lkg/o1;-><init>(I)V

    const/16 v32, 0x0

    const v33, 0x7ffd6d

    const/4 v11, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v19, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x0

    const/16 v29, 0x0

    const/16 v30, 0x0

    const/16 v31, 0x0

    move-object/from16 v20, v1

    invoke-direct/range {v10 .. v33}, Lkg/z0;-><init>(ZLpc/l;Lpc/l;Lpc/l;Lpc/l;Lpc/l;Lpc/l;Lkg/g3;Lcg/z;Lpc/l;Lpc/l;Lpc/l;Lpc/l;Ljava/util/List;Lpc/l;Lpc/l;ZLpc/l;ZZZZI)V

    sget-object v19, Lkg/g3;->B3:Lkg/g3;

    new-instance v11, Lkg/z0;

    new-instance v13, Lkg/q1;

    const/16 v1, 0x11

    invoke-direct {v13, v1}, Lkg/q1;-><init>(I)V

    new-instance v1, Lcg/g;

    const/16 v2, 0x16

    invoke-direct {v1, v2}, Lcg/g;-><init>(I)V

    new-instance v2, Lkg/r1;

    const/16 v8, 0x11

    invoke-direct {v2, v8}, Lkg/r1;-><init>(I)V

    new-instance v8, Lkg/f2;

    const/16 v12, 0xe

    invoke-direct {v8, v12}, Lkg/f2;-><init>(I)V

    const/16 v33, 0x0

    const v34, 0x7fbd6d

    const/4 v12, 0x0

    const/4 v15, 0x0

    const/16 v18, 0x0

    const/16 v20, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x0

    const/16 v29, 0x0

    move-object/from16 v16, v1

    move-object/from16 v21, v2

    move-object/from16 v26, v8

    invoke-direct/range {v11 .. v34}, Lkg/z0;-><init>(ZLpc/l;Lpc/l;Lpc/l;Lpc/l;Lpc/l;Lpc/l;Lkg/g3;Lcg/z;Lpc/l;Lpc/l;Lpc/l;Lpc/l;Ljava/util/List;Lpc/l;Lpc/l;ZLpc/l;ZZZZI)V

    const/4 v1, 0x2

    new-array v1, v1, [Lkg/z0;

    aput-object v10, v1, v5

    aput-object v11, v1, v4

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v21

    const/16 v29, 0x0

    const v30, 0x7fdffd

    const/4 v8, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/16 v16, 0x0

    const/16 v19, 0x0

    const/16 v24, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    invoke-direct/range {v7 .. v30}, Lkg/z0;-><init>(ZLpc/l;Lpc/l;Lpc/l;Lpc/l;Lpc/l;Lpc/l;Lkg/g3;Lcg/z;Lpc/l;Lpc/l;Lpc/l;Lpc/l;Ljava/util/List;Lpc/l;Lpc/l;ZLpc/l;ZZZZI)V

    invoke-virtual {v7, v6, v3}, Lkg/z0;->a(Landroid/app/Activity;Lkg/z0;)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_235
    check-cast v6, Lstudio/scillarium/ottnavigator/c;

    sget-object v1, Lstudio/scillarium/ottnavigator/c;->o0:Lcc/j;

    invoke-virtual {v6, v4, v5}, Lstudio/scillarium/ottnavigator/c;->m0(ZZ)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_23f
    check-cast v6, Ldh/j;

    sget-boolean v1, Lstudio/scillarium/ottnavigator/a;->f:Z

    if-nez v1, :cond_250

    sget-boolean v1, Lstudio/scillarium/ottnavigator/a;->e:Z

    if-eqz v1, :cond_24a

    goto :goto_250

    :cond_24a
    new-instance v1, Ldh/d;

    invoke-direct {v1}, Ldh/j$a;-><init>()V

    goto :goto_255

    :cond_250
    :goto_250
    new-instance v1, Ldh/j$a;

    invoke-direct {v1}, Ldh/j$a;-><init>()V

    :goto_255
    const-wide v3, 0x180200000000L

    invoke-static {v3, v4, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    iput-object v6, v1, Ldh/j$a;->a:Ldh/j;

    return-object v1

    :pswitch_data_260
    .packed-switch 0x0
        :pswitch_23f
        :pswitch_235
        :pswitch_186
        :pswitch_154
        :pswitch_148
        :pswitch_140
        :pswitch_138
        :pswitch_109
        :pswitch_101
        :pswitch_ea
        :pswitch_d7
        :pswitch_5e
        :pswitch_49
        :pswitch_38
        :pswitch_2f
        :pswitch_25
        :pswitch_16
    .end packed-switch
.end method
