###### Class og.y (og.y)
.class public final synthetic Log/y;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/l;


# instance fields
.field public final synthetic a:I


# direct methods
.method public synthetic constructor <init>(I)V
    .registers 2

    iput p1, p0, Log/y;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Log/a0$a;)V
    .registers 2

    const/4 p1, 0x3

    iput p1, p0, Log/y;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 25

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iget v2, v0, Log/y;->a:I

    const/4 v3, 0x1

    const/4 v4, 0x0

    packed-switch v2, :pswitch_data_156

    check-cast v1, Landroid/view/View;

    new-instance v2, Lth/c$b;

    invoke-direct {v2, v1}, Lth/c$b;-><init>(Landroid/view/View;)V

    return-object v2

    :pswitch_13
    instance-of v2, v1, Lng/c;

    if-eqz v2, :cond_18

    goto :goto_23

    :cond_18
    instance-of v2, v1, Lng/e;

    if-eqz v2, :cond_1e

    :goto_1c
    const/4 v3, 0x0

    goto :goto_23

    :cond_1e
    instance-of v1, v1, Lng/h;

    if-eqz v1, :cond_23

    goto :goto_1c

    :cond_23
    :goto_23
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    return-object v1

    :pswitch_28
    check-cast v1, Lnh/u;

    new-instance v5, Lsh/h;

    sget-object v2, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    const v3, 0x7f1301f0

    invoke-virtual {v2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x6

    const/4 v6, 0x0

    invoke-direct {v5, v2, v6, v3}, Lsh/h;-><init>(Ljava/lang/String;Lpc/a;I)V

    invoke-virtual {v1, v4}, Lnh/u;->m(Z)Lfg/c;

    move-result-object v2

    if-eqz v2, :cond_49

    invoke-virtual {v2}, Lfg/c;->e()Ljava/lang/String;

    move-result-object v2

    goto :goto_4a

    :cond_49
    move-object v2, v6

    :goto_4a
    const/4 v3, 0x2

    invoke-static {v5, v2, v6, v3}, Lsh/h;->h(Lsh/h;Ljava/lang/String;Ljava/lang/Integer;I)V

    iget-object v2, v1, Lnh/u;->t:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_54
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_d1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lng/h;

    sget-object v4, Lah/e2;->a:Lah/e2;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v4, Lah/e2;->e:Lah/i0;

    iget-object v6, v3, Lng/h;->a:Ljava/lang/String;

    invoke-static {v4, v6}, Lah/i0;->h(Lah/i0;Ljava/lang/String;)Lng/e;

    move-result-object v4

    if-nez v4, :cond_70

    goto :goto_54

    :cond_70
    invoke-virtual {v3}, Lng/h;->u()J

    move-result-wide v6

    invoke-static {v6, v7}, Lvh/j1;->c(J)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3}, Lng/h;->u()J

    move-result-wide v7

    sget-boolean v9, Lvh/j1;->a:Z

    invoke-static {v7, v8, v9}, Lvh/j1;->f(JZ)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v3}, Lng/h;->v()J

    move-result-wide v8

    sget-boolean v10, Lvh/j1;->a:Z

    invoke-static {v8, v9, v10}, Lvh/j1;->f(JZ)Ljava/lang/String;

    move-result-object v8

    const-string v9, "  "

    const-string v10, "-"

    invoke-static {v6, v9, v7, v10, v8}, Landroidx/appcompat/app/s;->f(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3}, Lng/h;->r()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v4}, Lng/e;->displayName()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v3}, Lng/h;->u()J

    move-result-wide v9

    iget-object v11, v1, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    invoke-virtual {v11}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v11

    invoke-static {v9, v10, v11}, Lvh/j1;->d(JLandroid/content/res/Resources;)Ljava/lang/String;

    move-result-object v9

    const-string v10, "\n"

    invoke-static {v7, v10, v8, v10, v9}, Landroidx/appcompat/app/s;->f(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    new-instance v8, Lkg/o0;

    const/4 v9, 0x4

    invoke-direct {v8, v1, v3, v4, v9}, Lkg/o0;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    const v22, 0xfffc

    move-object/from16 v21, v8

    const/4 v8, 0x0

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

    invoke-static/range {v5 .. v22}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    goto :goto_54

    :cond_d1
    iget-object v1, v1, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    invoke-virtual {v5, v1}, Lsh/h;->g(Landroid/app/Activity;)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_d9
    check-cast v1, Lnh/u;

    iget-object v1, v1, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object v1, v1, Lstudio/scillarium/ottnavigator/PlayerActivity;->A:Lcc/n;

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Llh/v;

    invoke-virtual {v1}, Llh/v;->c()Z

    move-result v1

    if-eqz v1, :cond_ec

    goto :goto_104

    :cond_ec
    sget-object v1, Lkg/g3;->E1:Lkg/g3;

    invoke-virtual {v1, v3}, Lkg/g3;->l(Z)Z

    move-result v1

    if-nez v1, :cond_fe

    sget-object v1, Lkg/g3;->G1:Lkg/g3;

    invoke-virtual {v1, v3}, Lkg/g3;->l(Z)Z

    move-result v1

    if-nez v1, :cond_fe

    const/4 v3, 0x0

    goto :goto_104

    :cond_fe
    sget-object v1, Log/a0;->a:Log/a0;

    invoke-static {}, Log/a0;->g()Z

    move-result v3

    :goto_104
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    return-object v1

    :pswitch_109
    check-cast v1, Lkg/k;

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    const v2, 0x7f1301ec

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    return-object v1

    :pswitch_119
    check-cast v1, Lah/d1$a;

    const-wide v2, 0x76b000000000L

    sget-object v4, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v2, v3, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-interface {v1}, Lah/d1$a;->o()V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_12b
    check-cast v1, Ljava/lang/String;

    const-wide v1, 0x6ec900000000L

    sget-object v3, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v1, v2, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_13a
    check-cast v1, Lkg/k;

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    const v2, 0x7f13047b

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    return-object v1

    :pswitch_14a
    check-cast v1, Log/a0$a;

    new-instance v1, Lvg/v;

    invoke-direct {v1}, Log/m;-><init>()V

    const/16 v2, 0x48

    iput v2, v1, Lvg/v;->c:I

    return-object v1

    :pswitch_data_156
    .packed-switch 0x0
        :pswitch_14a
        :pswitch_13a
        :pswitch_12b
        :pswitch_119
        :pswitch_109
        :pswitch_d9
        :pswitch_28
        :pswitch_13
    .end packed-switch
.end method
