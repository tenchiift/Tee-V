###### Class kg.j2 (kg.j2)
.class public final synthetic Lkg/j2;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/l;


# instance fields
.field public final synthetic a:I


# direct methods
.method public synthetic constructor <init>(I)V
    .registers 2

    iput p1, p0, Lkg/j2;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 29

    move-object/from16 v0, p0

    iget v1, v0, Lkg/j2;->a:I

    const/16 v5, 0x9

    const v10, 0x7f13039e

    const/4 v11, 0x0

    const/16 v12, 0x2f

    const/16 v13, 0x28

    const/16 v14, 0xa

    const/4 v15, 0x5

    const/16 v16, 0x2

    const/16 v17, 0x8

    const/4 v2, 0x3

    const/16 v18, 0x6

    const/4 v3, 0x7

    const/16 v19, 0x4

    const/16 v4, 0x10

    const/16 v20, 0xc8

    const/16 v6, 0x1e

    const/16 v21, 0x64

    sget-object v7, Lxa/k;->a:[Ljava/lang/String;

    const/16 v22, 0x32

    const/4 v8, 0x0

    const/16 v23, 0x14

    const/4 v9, 0x1

    packed-switch v1, :pswitch_data_498

    move-object/from16 v1, p1

    check-cast v1, Lnh/u;

    sget-object v1, Lkg/g3;->h4:Lkg/g3;

    invoke-virtual {v1, v9}, Lkg/g3;->l(Z)Z

    move-result v1

    xor-int/2addr v1, v9

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    return-object v1

    :pswitch_3e
    move-object/from16 v1, p1

    check-cast v1, Lnh/u;

    sget-object v1, Lkg/g3;->f3:Lkg/g3;

    invoke-virtual {v1, v9}, Lkg/g3;->t(Z)J

    move-result-wide v1

    long-to-int v2, v1

    if-ltz v2, :cond_4c

    const/4 v8, 0x1

    :cond_4c
    invoke-static {v8}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    return-object v1

    :pswitch_51
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    new-instance v1, Luc/f;

    const/16 v2, 0x384

    invoke-direct {v1, v6, v2, v9}, Luc/d;-><init>(III)V

    invoke-static {v1, v6}, Luc/j;->u(Luc/d;I)Luc/d;

    move-result-object v1

    invoke-static {v1}, Ldc/s;->x0(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v1

    check-cast v1, Ljava/lang/Iterable;

    invoke-static {v1}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v2

    invoke-static {v2}, Ldc/a0;->c(I)I

    move-result v2

    if-ge v2, v4, :cond_71

    goto :goto_72

    :cond_71
    move v4, v2

    :goto_72
    new-instance v2, Ljava/util/LinkedHashMap;

    invoke-direct {v2, v4}, Ljava/util/LinkedHashMap;-><init>(I)V

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_7b
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_a7

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->intValue()I

    move-result v3

    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    sget-object v5, Lvh/n;->a:Lag/x;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v5

    const-wide/16 v7, 0x3e8

    long-to-double v7, v7

    mul-double v5, v5, v7

    double-to-long v5, v5

    invoke-static {v5, v6}, Lvh/n;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v2, v4, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_7b

    :cond_a7
    return-object v2

    :pswitch_a8
    move-object/from16 v1, p1

    check-cast v1, Log/a0$a;

    new-instance v1, Lvg/w0;

    invoke-direct {v1}, Lvg/w0;-><init>()V

    return-object v1

    :pswitch_b2
    move-object/from16 v1, p1

    check-cast v1, Log/a0$a;

    const-wide v1, 0x5c0c00000000L    # 5.00027088183057E-310

    invoke-static {v1, v2, v7}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    new-instance v1, Lvg/r;

    invoke-direct {v1, v8}, Lvg/r;-><init>(Z)V

    return-object v1

    :pswitch_c4
    move-object/from16 v1, p1

    check-cast v1, Log/a0$a;

    const-wide v4, 0x5bb400000000L

    invoke-static {v4, v5, v7}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    new-instance v2, Lvg/x;

    new-instance v4, Log/r;

    invoke-direct {v4, v1, v8}, Log/r;-><init>(Log/a0$a;I)V

    invoke-direct {v2, v11, v11, v4, v3}, Lvg/x;-><init>(Ljava/lang/Integer;Ljava/lang/Integer;Lpc/a;I)V

    return-object v2

    :pswitch_db
    move-object/from16 v1, p1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    return-object v1

    :pswitch_e5
    move-object/from16 v1, p1

    check-cast v1, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$LauncherView;

    sget-boolean v2, Lkg/v0$a;->l:Z

    if-nez v2, :cond_ee

    goto :goto_125

    :cond_ee
    if-nez v1, :cond_f1

    goto :goto_125

    :cond_f1
    sget-object v2, Lfh/n;->b:Lcg/z;

    invoke-virtual {v2}, Lcg/z;->c()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_fa

    goto :goto_102

    :cond_fa
    invoke-static {v2}, Lag/k;->j(Ljava/lang/String;)Ljava/util/Map;

    move-result-object v2

    invoke-static {v2}, Lfh/n;->a(Ljava/util/Map;)Lfh/n$a;

    move-result-object v11

    :goto_102
    if-nez v11, :cond_105

    goto :goto_125

    :cond_105
    iget-object v2, v11, Lfh/n$a;->b:Ljava/lang/String;

    invoke-virtual {v1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3, v2}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_124

    invoke-virtual {v1, v2}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    invoke-virtual {v1}, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$LauncherView;->getTitle()Landroid/widget/TextView;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v1}, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$LauncherView;->getIcon()Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;

    move-result-object v1

    iget-object v2, v11, Lfh/n$a;->c:Ljava/lang/String;

    invoke-virtual {v1, v2}, Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;->b(Ljava/lang/String;)V

    :cond_124
    const/4 v8, 0x1

    :goto_125
    invoke-static {v8}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    return-object v1

    :pswitch_12a
    move-object/from16 v1, p1

    check-cast v1, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$LauncherView;

    sget-object v1, Lstudio/scillarium/ottnavigator/c$b;->e:Lstudio/scillarium/ottnavigator/c$b;

    iget-boolean v1, v1, Lstudio/scillarium/ottnavigator/c$b;->c:Z

    if-nez v1, :cond_135

    goto :goto_16f

    :cond_135
    sget-object v1, Lkg/g3;->A1:Lkg/g3;

    invoke-virtual {v1, v9}, Lkg/g3;->l(Z)Z

    move-result v1

    if-nez v1, :cond_13e

    goto :goto_16f

    :cond_13e
    sget-object v1, Log/a0;->a:Log/a0;

    invoke-static {}, Log/a0;->e()Z

    move-result v1

    if-eqz v1, :cond_16e

    sget-object v1, Log/a0;->c:Ljava/util/List;

    check-cast v1, Ljava/lang/Iterable;

    instance-of v2, v1, Ljava/util/Collection;

    if-eqz v2, :cond_158

    move-object v2, v1

    check-cast v2, Ljava/util/Collection;

    invoke-interface {v2}, Ljava/util/Collection;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_158

    goto :goto_16f

    :cond_158
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_15c
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_16f

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Log/a0$a;

    invoke-virtual {v2}, Log/a0$a;->c()Z

    move-result v2

    if-nez v2, :cond_15c

    :cond_16e
    const/4 v8, 0x1

    :cond_16f
    :goto_16f
    invoke-static {v8}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    return-object v1

    :pswitch_174
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    const v2, 0x7f130069

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_1ab

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v8}, Ljava/lang/String;->charAt(I)C

    move-result v3

    invoke-static {v3}, Ljava/lang/Character;->isLowerCase(C)Z

    move-result v4

    if-eqz v4, :cond_1a3

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v4

    invoke-static {v3, v4}, La4/c;->q(CLjava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    goto :goto_1a7

    :cond_1a3
    invoke-static {v3}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v3

    :goto_1a7
    invoke-static {v2, v3, v1, v9}, La0/g;->e(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v1

    :cond_1ab
    return-object v1

    :pswitch_1ac
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    invoke-virtual {v1, v10}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    const-string v3, "0"

    invoke-static {v3, v1}, Ljava/util/Collections;->singletonMap(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map;

    move-result-object v1

    const/4 v3, -0x2

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v4, -0x5

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const/16 v5, -0xa

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    new-array v2, v2, [Ljava/lang/Integer;

    aput-object v3, v2, v8

    aput-object v4, v2, v9

    aput-object v5, v2, v16

    invoke-static {v2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    check-cast v2, Ljava/lang/Iterable;

    new-instance v3, Ljava/util/ArrayList;

    invoke-static {v2}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v4

    invoke-direct {v3, v4}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_1eb
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_20d

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Number;

    invoke-virtual {v4}, Ljava/lang/Number;->intValue()I

    move-result v4

    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v5

    invoke-static {v4}, Ljava/lang/Math;->abs(I)I

    move-result v4

    const-string v6, "%"

    invoke-static {v4, v6}, Lcom/applovin/impl/v8;->c(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v5, v4, v3}, Landroidx/appcompat/view/menu/r;->i(Ljava/lang/String;Ljava/lang/String;Ljava/util/ArrayList;)V

    goto :goto_1eb

    :cond_20d
    invoke-static {v1, v3}, Ldc/b0;->k(Ljava/util/Map;Ljava/util/ArrayList;)Ljava/util/Map;

    move-result-object v1

    new-instance v2, Luc/f;

    const/16 v3, 0x19

    invoke-direct {v2, v9, v3, v9}, Luc/d;-><init>(III)V

    new-instance v3, Ljava/util/ArrayList;

    invoke-static {v2}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v4

    invoke-direct {v3, v4}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {v2}, Luc/d;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_225
    move-object v4, v2

    check-cast v4, Luc/e;

    iget-boolean v4, v4, Luc/e;->c:Z

    if-eqz v4, :cond_23f

    move-object v4, v2

    check-cast v4, Luc/e;

    invoke-virtual {v4}, Luc/e;->nextInt()I

    move-result v4

    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v5

    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    invoke-static {v5, v4, v3}, Landroidx/appcompat/view/menu/r;->i(Ljava/lang/String;Ljava/lang/String;Ljava/util/ArrayList;)V

    goto :goto_225

    :cond_23f
    invoke-static {v1, v3}, Ldc/b0;->k(Ljava/util/Map;Ljava/util/ArrayList;)Ljava/util/Map;

    move-result-object v1

    return-object v1

    :pswitch_244
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    const v2, 0x7f130499

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    return-object v1

    :pswitch_256
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    new-instance v1, Lgg/a;

    const/16 v2, 0x47

    invoke-direct {v1, v2}, Lgg/a;-><init>(I)V

    return-object v1

    :pswitch_262
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    new-instance v1, Lgg/a;

    const/16 v2, 0x22

    invoke-direct {v1, v2}, Lgg/a;-><init>(I)V

    return-object v1

    :pswitch_26e
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    invoke-static {v1}, Lkg/v0;->c(Lkg/k;)Ljava/util/Map;

    move-result-object v1

    return-object v1

    :pswitch_277
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    const v2, 0x7f130423

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    return-object v1

    :pswitch_289
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    invoke-static {v1}, Lkg/v0;->c(Lkg/k;)Ljava/util/Map;

    move-result-object v1

    return-object v1

    :pswitch_292
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    const-wide v1, 0xba2b00000000L

    invoke-static {v1, v2, v7}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    const v2, 0x7f13052d

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    const-wide v2, 0xba2f00000000L

    invoke-static {v2, v3, v7}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    return-object v1

    :pswitch_2b4
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-static/range {v23 .. v23}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-static/range {v22 .. v22}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-static/range {v21 .. v21}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    invoke-static/range {v20 .. v20}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    const/16 v20, 0x1f4

    invoke-static/range {v20 .. v20}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v20

    new-array v5, v5, [Ljava/lang/Integer;

    aput-object v1, v5, v8

    aput-object v7, v5, v9

    aput-object v10, v5, v16

    aput-object v6, v5, v2

    aput-object v11, v5, v19

    aput-object v12, v5, v15

    aput-object v13, v5, v18

    aput-object v14, v5, v3

    aput-object v20, v5, v17

    invoke-static {v5}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    check-cast v1, Ljava/lang/Iterable;

    invoke-static {v1}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v2

    invoke-static {v2}, Ldc/a0;->c(I)I

    move-result v2

    if-ge v2, v4, :cond_303

    goto :goto_304

    :cond_303
    move v4, v2

    :goto_304
    new-instance v2, Ljava/util/LinkedHashMap;

    invoke-direct {v2, v4}, Ljava/util/LinkedHashMap;-><init>(I)V

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_30d
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_329

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->intValue()I

    move-result v3

    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v2, v4, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_30d

    :cond_329
    return-object v2

    :pswitch_32a
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    new-instance v1, Lgg/a;

    invoke-direct {v1, v13}, Lgg/a;-><init>(I)V

    return-object v1

    :pswitch_334
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    const-string v1, "\ud83d\udd09 VOL+"

    return-object v1

    :pswitch_33b
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    const-string v1, "\u2193 Down"

    return-object v1

    :pswitch_342
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    new-instance v1, Lgg/a;

    invoke-direct {v1, v12}, Lgg/a;-><init>(I)V

    return-object v1

    :pswitch_34c
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    new-instance v1, Lgg/a;

    invoke-direct {v1, v12}, Lgg/a;-><init>(I)V

    return-object v1

    :pswitch_356
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    sget-object v1, Lkg/g3;->B1:Lkg/g3;

    invoke-virtual {v1, v9}, Lkg/g3;->l(Z)Z

    move-result v1

    if-eqz v1, :cond_36b

    sget-object v1, Log/a0;->a:Log/a0;

    invoke-static {}, Log/a0;->f()Z

    move-result v1

    if-eqz v1, :cond_36b

    const/4 v8, 0x1

    :cond_36b
    invoke-static {v8}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    return-object v1

    :pswitch_370
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    new-instance v1, Lgg/a;

    invoke-direct {v1, v12}, Lgg/a;-><init>(I)V

    return-object v1

    :pswitch_37a
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    const-string v1, "\u23ef Play/Pause"

    return-object v1

    :pswitch_381
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    const-wide v11, 0x86bb00000000L

    invoke-static {v11, v12, v7}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v11, 0x86be00000000L

    invoke-static {v11, v12, v7}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    sget-object v11, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v11

    invoke-virtual {v11, v10}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v10

    const-wide v11, 0x86c100000000L

    invoke-static {v11, v12, v7}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-static {v1, v10}, Ljava/util/Collections;->singletonMap(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map;

    move-result-object v1

    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-static/range {v23 .. v23}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-static/range {v22 .. v22}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    const/16 v13, 0x3c

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    const/16 v22, 0x46

    invoke-static/range {v22 .. v22}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v22

    const/16 v23, 0x50

    invoke-static/range {v23 .. v23}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v23

    const/16 v24, 0x5a

    invoke-static/range {v24 .. v24}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v24

    invoke-static/range {v21 .. v21}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v21

    const/16 v25, 0x96

    invoke-static/range {v25 .. v25}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v25

    invoke-static/range {v20 .. v20}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v20

    const/16 v26, 0x3

    const/16 v2, 0xc

    new-array v2, v2, [Ljava/lang/Integer;

    aput-object v7, v2, v8

    aput-object v10, v2, v9

    aput-object v6, v2, v16

    aput-object v11, v2, v26

    aput-object v12, v2, v19

    aput-object v13, v2, v15

    aput-object v22, v2, v18

    aput-object v23, v2, v3

    aput-object v24, v2, v17

    aput-object v21, v2, v5

    aput-object v25, v2, v14

    const/16 v3, 0xb

    aput-object v20, v2, v3

    invoke-static {v2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    check-cast v2, Ljava/lang/Iterable;

    invoke-static {v2}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v3

    invoke-static {v3}, Ldc/a0;->c(I)I

    move-result v3

    if-ge v3, v4, :cond_417

    goto :goto_418

    :cond_417
    move v4, v3

    :goto_418
    new-instance v3, Ljava/util/LinkedHashMap;

    invoke-direct {v3, v4}, Ljava/util/LinkedHashMap;-><init>(I)V

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_421
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_44a

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Number;

    invoke-virtual {v4}, Ljava/lang/Number;->intValue()I

    move-result v4

    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " Mb"

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v3, v5, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_421

    :cond_44a
    invoke-static {v1, v3}, Ldc/b0;->i(Ljava/util/Map;Ljava/util/Map;)Ljava/util/LinkedHashMap;

    move-result-object v1

    return-object v1

    :pswitch_44f
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    iget-object v1, v1, Lkg/k;->a:Landroid/app/Activity;

    const-wide v2, 0x180a00000000L

    invoke-static {v2, v3, v7}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    sget-object v2, Lkg/v0;->d:Lwh/n0;

    if-eqz v2, :cond_465

    invoke-virtual {v2, v1}, Lwh/n0;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_470

    :cond_465
    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->b()Ldh/j;

    move-result-object v1

    invoke-virtual {v1}, Ldh/j;->b()I

    sget-object v1, Lstudio/scillarium/ottnavigator/a;->b:Ljava/util/HashMap;

    :goto_470
    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_473
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    const v2, 0x7f130495

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    const v2, 0x7f1301ea

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    const-string v3, " ("

    const-string v4, ")"

    invoke-static {v1, v3, v2, v4}, Lcom/applovin/impl/v8;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    return-object v1

    :pswitch_data_498
    .packed-switch 0x0
        :pswitch_473
        :pswitch_44f
        :pswitch_381
        :pswitch_37a
        :pswitch_370
        :pswitch_356
        :pswitch_34c
        :pswitch_342
        :pswitch_33b
        :pswitch_334
        :pswitch_32a
        :pswitch_2b4
        :pswitch_292
        :pswitch_289
        :pswitch_277
        :pswitch_26e
        :pswitch_262
        :pswitch_256
        :pswitch_244
        :pswitch_1ac
        :pswitch_174
        :pswitch_12a
        :pswitch_e5
        :pswitch_db
        :pswitch_c4
        :pswitch_b2
        :pswitch_a8
        :pswitch_51
        :pswitch_3e
    .end packed-switch
.end method
