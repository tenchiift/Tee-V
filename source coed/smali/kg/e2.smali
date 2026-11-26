###### Class kg.e2 (kg.e2)
.class public final synthetic Lkg/e2;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/l;


# instance fields
.field public final synthetic a:I


# direct methods
.method public synthetic constructor <init>(I)V
    .registers 2

    iput p1, p0, Lkg/e2;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 26

    move-object/from16 v0, p0

    iget v1, v0, Lkg/e2;->a:I

    const/16 v2, 0x28

    const-string v3, "%"

    const/16 v7, 0x8

    const/16 v9, 0x32

    const/16 v10, 0x10

    const-string v11, ")"

    const/16 v12, 0x2f

    const/4 v13, 0x7

    const/4 v14, 0x5

    const/4 v15, 0x3

    const/16 v16, 0x6

    const/4 v4, 0x0

    const/16 v17, 0x4

    sget-object v5, Lxa/k;->a:[Ljava/lang/String;

    const/16 v18, 0x2

    const/4 v6, 0x0

    const/16 v19, 0x64

    const/4 v8, 0x1

    packed-switch v1, :pswitch_data_3ca

    move-object/from16 v1, p1

    check-cast v1, Lnh/u;

    new-instance v1, Lcc/o;

    const/16 v2, 0x2d9

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-direct {v1, v2, v4, v4}, Lcc/o;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    return-object v1

    :pswitch_35
    move-object/from16 v1, p1

    check-cast v1, Lsh/h$c;

    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    return-object v1

    :pswitch_3c
    move-object/from16 v1, p1

    check-cast v1, Landroid/view/View;

    new-instance v2, Loh/p1$a;

    invoke-direct {v2, v1}, Loh/p1$a;-><init>(Landroid/view/View;)V

    return-object v2

    :pswitch_46
    move-object/from16 v1, p1

    check-cast v1, Log/a0$a;

    const-wide v1, 0x5a4300000000L

    invoke-static {v1, v2, v5}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    new-instance v1, Lvg/u;

    invoke-direct {v1}, Log/m;-><init>()V

    return-object v1

    :pswitch_58
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    const-wide v2, 0x207200000000L

    invoke-static {v2, v3, v5}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    sget-object v2, Lkg/f3;->b:Lcg/z;

    invoke-virtual {v2}, Lcg/z;->c()Ljava/lang/String;

    move-result-object v2

    const-wide v3, 0x207500000000L

    invoke-static {v3, v4, v5}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_8a

    iget-boolean v2, v1, Lkg/k;->d:Z

    if-nez v2, :cond_8a

    iget-boolean v1, v1, Lkg/k;->g:Z

    if-nez v1, :cond_8a

    sget-object v1, Log/h;->i:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-le v1, v8, :cond_8a

    const/4 v6, 0x1

    :cond_8a
    invoke-static {v6}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    return-object v1

    :pswitch_8f
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    const v2, 0x7f130458

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_c6

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v6}, Ljava/lang/String;->charAt(I)C

    move-result v3

    invoke-static {v3}, Ljava/lang/Character;->isLowerCase(C)Z

    move-result v4

    if-eqz v4, :cond_be

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v4

    invoke-static {v3, v4}, La4/c;->q(CLjava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    goto :goto_c2

    :cond_be
    invoke-static {v3}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v3

    :goto_c2
    invoke-static {v2, v3, v1, v8}, La0/g;->e(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v1

    :cond_c6
    return-object v1

    :pswitch_c7
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    iget-object v1, v1, Lkg/k;->a:Landroid/app/Activity;

    instance-of v2, v1, Lstudio/scillarium/ottnavigator/PlayerActivity;

    if-eqz v2, :cond_d4

    check-cast v1, Lstudio/scillarium/ottnavigator/PlayerActivity;

    goto :goto_d5

    :cond_d4
    move-object v1, v4

    :goto_d5
    if-eqz v1, :cond_e1

    iget-object v1, v1, Lstudio/scillarium/ottnavigator/PlayerActivity;->v:Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;

    if-eqz v1, :cond_dc

    move-object v4, v1

    :cond_dc
    if-eqz v4, :cond_e1

    invoke-virtual {v4}, Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;->a()V

    :cond_e1
    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_e4
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    const v2, 0x7f13004d

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Auto ("

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, ""

    invoke-static {v2, v1}, Ljava/util/Collections;->singletonMap(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map;

    move-result-object v1

    sget-object v2, Lkg/b3;->a:Ljava/lang/Object;

    invoke-static {v2}, Ldc/d0;->p(Ljava/util/Map;)Ljava/util/List;

    move-result-object v2

    check-cast v2, Ljava/lang/Iterable;

    new-instance v3, Lah/l0;

    invoke-direct {v3, v15}, Lah/l0;-><init>(I)V

    invoke-static {v2, v3}, Ldc/s;->r0(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object v2

    check-cast v2, Ljava/lang/Iterable;

    invoke-static {v2}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v3

    invoke-static {v3}, Ldc/a0;->c(I)I

    move-result v3

    if-ge v3, v10, :cond_12a

    goto :goto_12b

    :cond_12a
    move v10, v3

    :goto_12b
    new-instance v3, Ljava/util/LinkedHashMap;

    invoke-direct {v3, v10}, Ljava/util/LinkedHashMap;-><init>(I)V

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_134
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_165

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcc/j;

    iget-object v5, v4, Lcc/j;->a:Ljava/lang/Object;

    iget-object v4, v4, Lcc/j;->b:Ljava/lang/Object;

    check-cast v4, Lcc/j;

    iget-object v6, v4, Lcc/j;->a:Ljava/lang/Object;

    iget-object v4, v4, Lcc/j;->b:Ljava/lang/Object;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v6, " ("

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v3, v5, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_134

    :cond_165
    invoke-static {v1, v3}, Ldc/b0;->i(Ljava/util/Map;Ljava/util/Map;)Ljava/util/LinkedHashMap;

    move-result-object v1

    return-object v1

    :pswitch_16a
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    new-instance v2, Lsh/j0;

    sget-object v3, Lkg/g3;->g0:Lkg/g3;

    new-instance v4, Lah/i4;

    invoke-direct {v4, v1, v14}, Lah/i4;-><init>(Ljava/lang/Object;I)V

    invoke-direct {v2, v3, v4, v13}, Lsh/j0;-><init>(Lkg/g3;Lpc/a;I)V

    iget-object v1, v1, Lkg/k;->a:Landroid/app/Activity;

    invoke-virtual {v2, v1}, Lsh/j0;->m(Landroid/app/Activity;)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_182
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    const v2, 0x7f130180

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "0"

    invoke-static {v2, v1}, Ljava/util/Collections;->singletonMap(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map;

    move-result-object v1

    const/16 v2, 0x19

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const/16 v5, 0x4b

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    const/16 v10, 0x7d

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    const/16 v11, 0x96

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    const/16 v12, 0xaf

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    const/16 v19, 0xc8

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    new-array v7, v7, [Ljava/lang/Integer;

    aput-object v2, v7, v6

    aput-object v4, v7, v8

    aput-object v5, v7, v18

    aput-object v9, v7, v15

    aput-object v10, v7, v17

    aput-object v11, v7, v14

    aput-object v12, v7, v16

    aput-object v19, v7, v13

    invoke-static {v7}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    check-cast v2, Ljava/lang/Iterable;

    new-instance v4, Ljava/util/ArrayList;

    invoke-static {v2}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v5

    invoke-direct {v4, v5}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_1ea
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_206

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Number;

    invoke-virtual {v5}, Ljava/lang/Number;->intValue()I

    move-result v5

    invoke-static {v5}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v3}, Lcom/applovin/impl/v8;->c(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v6, v5, v4}, Landroidx/appcompat/view/menu/r;->i(Ljava/lang/String;Ljava/lang/String;Ljava/util/ArrayList;)V

    goto :goto_1ea

    :cond_206
    invoke-static {v1, v4}, Ldc/b0;->k(Ljava/util/Map;Ljava/util/ArrayList;)Ljava/util/Map;

    move-result-object v1

    return-object v1

    :pswitch_20b
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/16 v4, 0xa

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    const/16 v11, 0x14

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    const/16 v12, 0x1e

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    const/16 v20, 0x3c

    invoke-static/range {v20 .. v20}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v20

    const/16 v21, 0x46

    invoke-static/range {v21 .. v21}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v21

    const/16 v22, 0x50

    invoke-static/range {v22 .. v22}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v22

    const/16 v23, 0x5a

    invoke-static/range {v23 .. v23}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v23

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    const/16 p1, 0xa

    const/16 v4, 0xb

    new-array v4, v4, [Ljava/lang/Integer;

    aput-object v1, v4, v6

    aput-object v5, v4, v8

    aput-object v11, v4, v18

    aput-object v12, v4, v15

    aput-object v2, v4, v17

    aput-object v9, v4, v14

    aput-object v20, v4, v16

    aput-object v21, v4, v13

    aput-object v22, v4, v7

    const/16 v1, 0x9

    aput-object v23, v4, v1

    aput-object v19, v4, p1

    invoke-static {v4}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    check-cast v1, Ljava/lang/Iterable;

    invoke-static {v1}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v2

    invoke-static {v2}, Ldc/a0;->c(I)I

    move-result v2

    if-ge v2, v10, :cond_278

    goto :goto_279

    :cond_278
    move v10, v2

    :goto_279
    new-instance v2, Ljava/util/LinkedHashMap;

    invoke-direct {v2, v10}, Ljava/util/LinkedHashMap;-><init>(I)V

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_282
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_2a9

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Number;

    invoke-virtual {v4}, Ljava/lang/Number;->intValue()I

    move-result v4

    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v2, v5, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_282

    :cond_2a9
    return-object v2

    :pswitch_2aa
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    new-instance v1, Lgg/a;

    const/16 v2, 0x31

    invoke-direct {v1, v2}, Lgg/a;-><init>(I)V

    return-object v1

    :pswitch_2b6
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    invoke-static {v1}, Lkg/v0;->c(Lkg/k;)Ljava/util/Map;

    move-result-object v1

    return-object v1

    :pswitch_2bf
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    const v2, 0x7f130427

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    return-object v1

    :pswitch_2d1
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    const-wide v1, 0xba6d00000000L

    invoke-static {v1, v2, v5}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    sget-object v1, Lvh/p;->a:Lcc/n;

    invoke-static {}, Lvh/p;->k()Z

    move-result v1

    xor-int/2addr v1, v8

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    return-object v1

    :pswitch_2e9
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    const v2, 0x7f1304e5

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    return-object v1

    :pswitch_2fb
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    new-instance v1, Lgg/a;

    invoke-direct {v1, v2}, Lgg/a;-><init>(I)V

    return-object v1

    :pswitch_305
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    new-instance v1, Lgg/a;

    invoke-direct {v1, v12}, Lgg/a;-><init>(I)V

    return-object v1

    :pswitch_30f
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    invoke-static {v1}, Lkg/v0;->c(Lkg/k;)Ljava/util/Map;

    move-result-object v1

    return-object v1

    :pswitch_318
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    new-instance v1, Lgg/a;

    invoke-direct {v1, v12}, Lgg/a;-><init>(I)V

    return-object v1

    :pswitch_322
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    invoke-static {v1}, Lkg/v0;->c(Lkg/k;)Ljava/util/Map;

    move-result-object v1

    return-object v1

    :pswitch_32b
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    new-instance v1, Lgg/a;

    invoke-direct {v1, v12}, Lgg/a;-><init>(I)V

    return-object v1

    :pswitch_335
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    const-string v1, "\u2191 Up"

    return-object v1

    :pswitch_33c
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    const v2, 0x7f13032a

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u2190 Left ("

    invoke-static {v2, v1, v11}, La0/a;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    return-object v1

    :pswitch_354
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    invoke-static {v1}, Lkg/v0;->c(Lkg/k;)Ljava/util/Map;

    move-result-object v1

    return-object v1

    :pswitch_35d
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    const-wide v1, 0x85ab00000000L

    invoke-static {v1, v2, v5}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    const v2, 0x7f130037

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    const-wide v2, 0x85af00000000L

    invoke-static {v2, v3, v5}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    return-object v1

    :pswitch_37f
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    const v2, 0x7f13050a

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    return-object v1

    :pswitch_391
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    const/16 v1, 0x51c

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    return-object v1

    :pswitch_39c
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    iget-object v1, v1, Lkg/k;->a:Landroid/app/Activity;

    instance-of v2, v1, Lstudio/scillarium/ottnavigator/PlayerActivity;

    if-eqz v2, :cond_3a9

    check-cast v1, Lstudio/scillarium/ottnavigator/PlayerActivity;

    goto :goto_3aa

    :cond_3a9
    move-object v1, v4

    :goto_3aa
    if-eqz v1, :cond_3bc

    iget-object v1, v1, Lstudio/scillarium/ottnavigator/PlayerActivity;->t:Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;

    if-eqz v1, :cond_3b1

    move-object v4, v1

    :cond_3b1
    if-eqz v4, :cond_3bc

    invoke-virtual {v4}, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;->getHudInfo()Lstudio/scillarium/ottnavigator/ui/views/HudInfoView;

    move-result-object v1

    if-eqz v1, :cond_3bc

    invoke-virtual {v1}, Lstudio/scillarium/ottnavigator/ui/views/HudInfoView;->c()V

    :cond_3bc
    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_3bf
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    const/16 v1, 0x40c

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    return-object v1

    :pswitch_data_3ca
    .packed-switch 0x0
        :pswitch_3bf
        :pswitch_39c
        :pswitch_391
        :pswitch_37f
        :pswitch_35d
        :pswitch_354
        :pswitch_33c
        :pswitch_335
        :pswitch_32b
        :pswitch_322
        :pswitch_318
        :pswitch_30f
        :pswitch_305
        :pswitch_2fb
        :pswitch_2e9
        :pswitch_2d1
        :pswitch_2bf
        :pswitch_2b6
        :pswitch_2aa
        :pswitch_20b
        :pswitch_182
        :pswitch_16a
        :pswitch_e4
        :pswitch_c7
        :pswitch_8f
        :pswitch_58
        :pswitch_46
        :pswitch_3c
        :pswitch_35
    .end packed-switch
.end method
