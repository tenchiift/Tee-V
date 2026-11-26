###### Class ah.c4 (ah.c4)
.class public final synthetic Lah/c4;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/l;


# instance fields
.field public final synthetic a:I


# direct methods
.method public synthetic constructor <init>(I)V
    .registers 2

    iput p1, p0, Lah/c4;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 22

    move-object/from16 v0, p0

    iget v1, v0, Lah/c4;->a:I

    const-string v2, "0"

    const/4 v3, 0x2

    const/4 v4, 0x0

    const/4 v5, 0x1

    packed-switch v1, :pswitch_data_30e

    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    const v2, 0x7f1300f0

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    return-object v1

    :pswitch_1e
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    new-instance v1, Lgg/a;

    const/16 v2, 0x5f

    invoke-direct {v1, v2}, Lgg/a;-><init>(I)V

    return-object v1

    :pswitch_2a
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    iget-object v2, v1, Lkg/k;->a:Landroid/app/Activity;

    instance-of v3, v2, Lstudio/scillarium/ottnavigator/PlayerActivity;

    if-eqz v3, :cond_48

    check-cast v2, Lstudio/scillarium/ottnavigator/PlayerActivity;

    sget v3, Lstudio/scillarium/ottnavigator/PlayerActivity;->O:I

    sget-object v3, Lkg/g3;->q4:Lkg/g3;

    invoke-virtual {v3, v5}, Lkg/g3;->y(Z)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lstudio/scillarium/ottnavigator/PlayerActivity;->s(Ljava/lang/String;)V

    iget-object v1, v1, Lkg/k;->j:Lpc/a;

    if-eqz v1, :cond_48

    invoke-interface {v1}, Lpc/a;->invoke()Ljava/lang/Object;

    :cond_48
    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_4b
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    sget-object v1, Lkg/f3;->T:Lcg/z;

    invoke-virtual {v1}, Lcg/z;->a()Z

    move-result v1

    if-eqz v1, :cond_58

    goto :goto_62

    :cond_58
    sget-boolean v1, Lkg/v0$a;->p:Z

    if-nez v1, :cond_5d

    goto :goto_63

    :cond_5d
    sget-boolean v1, Lstudio/scillarium/ottnavigator/a;->f:Z

    if-eqz v1, :cond_62

    goto :goto_63

    :cond_62
    :goto_62
    const/4 v4, 0x1

    :goto_63
    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    return-object v1

    :pswitch_68
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    sget-object v1, Lkg/g3;->o4:Lkg/g3;

    const/16 v2, 0x3b

    invoke-static {v1, v2}, Lkg/g3;->s(Lkg/g3;C)Ljava/util/List;

    move-result-object v1

    move-object v2, v1

    check-cast v2, Ljava/lang/Iterable;

    new-instance v6, Lah/g4;

    const/16 v1, 0x1d

    invoke-direct {v6, v1}, Lah/g4;-><init>(I)V

    const/16 v7, 0x1e

    const-string v3, "\n"

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-static/range {v2 .. v7}, Ldc/s;->h0(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/String;Lpc/l;I)Ljava/lang/String;

    move-result-object v1

    return-object v1

    :pswitch_89
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    const v6, 0x7f13004d

    invoke-virtual {v1, v6}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Ljava/util/Collections;->singletonMap(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map;

    move-result-object v1

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    const/4 v7, 0x3

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    const/4 v9, 0x4

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    const/4 v11, 0x5

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    const/4 v13, 0x6

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    const/4 v15, 0x7

    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v16

    const/16 v17, 0x8

    invoke-static/range {v17 .. v17}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    const/16 p1, 0x3

    const/16 v7, 0x9

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    new-array v7, v7, [Ljava/lang/Integer;

    aput-object v2, v7, v4

    aput-object v6, v7, v5

    aput-object v8, v7, v3

    aput-object v10, v7, p1

    aput-object v12, v7, v9

    aput-object v14, v7, v11

    aput-object v16, v7, v13

    aput-object v18, v7, v15

    aput-object v19, v7, v17

    invoke-static {v7}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    check-cast v2, Ljava/lang/Iterable;

    new-instance v3, Ljava/util/ArrayList;

    invoke-static {v2}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v4

    invoke-direct {v3, v4}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_f4
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_110

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Number;

    invoke-virtual {v4}, Ljava/lang/Number;->intValue()I

    move-result v4

    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v5

    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    invoke-static {v5, v4, v3}, Landroidx/appcompat/view/menu/r;->i(Ljava/lang/String;Ljava/lang/String;Ljava/util/ArrayList;)V

    goto :goto_f4

    :cond_110
    invoke-static {v1, v3}, Ldc/b0;->k(Ljava/util/Map;Ljava/util/ArrayList;)Ljava/util/Map;

    move-result-object v1

    return-object v1

    :pswitch_115
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    sget-object v1, Lkg/g3;->K:Lkg/g3;

    invoke-virtual {v1, v5}, Lkg/g3;->l(Z)Z

    move-result v1

    sput-boolean v1, Lvh/c0;->b:Z

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_124
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    const v2, 0x7f13047b

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    return-object v1

    :pswitch_136
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    const v2, 0x7f130486

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    return-object v1

    :pswitch_148
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    const/16 v1, 0x154

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    return-object v1

    :pswitch_153
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    const v2, 0x7f13019d

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    return-object v1

    :pswitch_165
    move-object/from16 v1, p1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/16 v1, 0x1f4

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    sget-object v2, Lah/e2;->a:Lah/e2;

    new-instance v3, Lah/s;

    invoke-direct {v3, v4}, Lah/s;-><init>(I)V

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v1, v3}, Lah/e2;->e(Ljava/lang/Number;Lpc/a;)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_182
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    sget-boolean v1, Lkg/v0$a;->n:Z

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    return-object v1

    :pswitch_18d
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    const v2, 0x7f130518

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    return-object v1

    :pswitch_19f
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    const/16 v1, 0x305

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    return-object v1

    :pswitch_1aa
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    sget-object v1, Lxa/k;->a:[Ljava/lang/String;

    const-wide v2, 0x89e000000000L

    invoke-static {v2, v3, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    sget-object v2, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    const v3, 0x7f13042f

    invoke-virtual {v2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    const-wide v3, 0x89e400000000L

    invoke-static {v3, v4, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    return-object v2

    :pswitch_1ce
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    sget-object v1, Lxa/k;->a:[Ljava/lang/String;

    const-wide v2, 0x88ed00000000L

    invoke-static {v2, v3, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    sget-object v2, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    const v3, 0x7f1300cf

    invoke-virtual {v2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    const-wide v3, 0x88f100000000L

    invoke-static {v3, v4, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    return-object v2

    :pswitch_1f2
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    new-instance v1, Lhh/e;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Lhh/e;-><init>(Lkg/r;)V

    invoke-virtual {v1, v5}, Lhh/e;->a(Z)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_202
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    const v2, 0x7f1303a1

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    return-object v1

    :pswitch_214
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    const-string v1, "Service"

    return-object v1

    :pswitch_21b
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    const v2, 0x7f130494

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    return-object v1

    :pswitch_22d
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    const v6, 0x7f130180

    invoke-virtual {v1, v6}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    new-instance v6, Lcc/j;

    const-string v7, "-1"

    invoke-direct {v6, v7, v1}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const v1, 0x7f130187

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v7

    invoke-virtual {v7, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    new-instance v7, Lcc/j;

    invoke-direct {v7, v2, v1}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    new-array v1, v3, [Lcc/j;

    aput-object v6, v1, v4

    aput-object v7, v1, v5

    invoke-static {v1}, Ldc/b0;->g([Lcc/j;)Ljava/util/Map;

    move-result-object v1

    return-object v1

    :pswitch_260
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    const-wide v1, 0xb8e600000000L

    sget-object v3, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v1, v2, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const/16 v1, 0x229

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    return-object v1

    :pswitch_275
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    const-wide v1, 0xb94600000000L

    sget-object v3, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v1, v2, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    sget-boolean v1, Lkg/a;->e:Z

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    return-object v1

    :pswitch_28a
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    const v2, 0x7f130491

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    return-object v1

    :pswitch_29c
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    iget-object v2, v1, Lkg/k;->a:Landroid/app/Activity;

    iget-object v1, v1, Lkg/k;->j:Lpc/a;

    const-wide v3, 0x180a00000000L

    sget-object v5, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v3, v4, v5}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    sget-object v3, Lkg/v0;->d:Lwh/n0;

    if-eqz v3, :cond_2b6

    invoke-virtual {v3, v2}, Lwh/n0;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_2c6

    :cond_2b6
    sget-object v2, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->b()Ldh/j;

    move-result-object v2

    invoke-virtual {v2}, Ldh/j;->b()I

    sget-object v2, Lstudio/scillarium/ottnavigator/a;->b:Ljava/util/HashMap;

    if-eqz v1, :cond_2c6

    invoke-interface {v1}, Lpc/a;->invoke()Ljava/lang/Object;

    :cond_2c6
    :goto_2c6
    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_2c9
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    sget-object v1, Lkg/g3;->I:Lkg/g3;

    invoke-virtual {v1, v5}, Lkg/g3;->y(Z)Ljava/lang/String;

    move-result-object v1

    const-string v2, "no"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2e2

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x17

    if-lt v1, v2, :cond_2e2

    const/4 v4, 0x1

    :cond_2e2
    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    return-object v1

    :pswitch_2e7
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    const/16 v1, 0x451

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    return-object v1

    :pswitch_2f2
    move-object/from16 v1, p1

    check-cast v1, Lah/q5$a;

    iget-boolean v1, v1, Lah/q5$a;->b:Z

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    return-object v1

    :pswitch_2fd
    move-object/from16 v1, p1

    check-cast v1, Ljh/j;

    iget-object v1, v1, Ljh/j;->c:Lfg/c;

    iget v1, v1, Lfg/c;->r:I

    if-lez v1, :cond_308

    const/4 v4, 0x1

    :cond_308
    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    return-object v1

    nop

    :pswitch_data_30e
    .packed-switch 0x0
        :pswitch_2fd
        :pswitch_2f2
        :pswitch_2e7
        :pswitch_2c9
        :pswitch_29c
        :pswitch_28a
        :pswitch_275
        :pswitch_260
        :pswitch_22d
        :pswitch_21b
        :pswitch_214
        :pswitch_202
        :pswitch_1f2
        :pswitch_1ce
        :pswitch_1aa
        :pswitch_19f
        :pswitch_18d
        :pswitch_182
        :pswitch_165
        :pswitch_153
        :pswitch_148
        :pswitch_136
        :pswitch_124
        :pswitch_115
        :pswitch_89
        :pswitch_68
        :pswitch_4b
        :pswitch_2a
        :pswitch_1e
    .end packed-switch
.end method
