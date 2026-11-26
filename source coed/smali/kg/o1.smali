###### Class kg.o1 (kg.o1)
.class public final synthetic Lkg/o1;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/l;


# instance fields
.field public final synthetic a:I


# direct methods
.method public synthetic constructor <init>(I)V
    .registers 2

    iput p1, p0, Lkg/o1;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 20

    move-object/from16 v0, p0

    iget v1, v0, Lkg/o1;->a:I

    const/16 v2, 0x2f

    const-string v3, ""

    const v4, 0x7f130180

    const-string v5, "no"

    const/16 v6, 0x32

    const/16 v7, 0xb

    const/4 v8, 0x3

    const/4 v9, 0x2

    const/4 v10, 0x0

    sget-object v11, Lxa/k;->a:[Ljava/lang/String;

    const/4 v12, 0x0

    const/4 v13, 0x1

    packed-switch v1, :pswitch_data_3f2

    move-object/from16 v1, p1

    check-cast v1, Log/a0$a;

    const-wide v1, 0x5a4600000000L

    invoke-static {v1, v2, v11}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    new-instance v1, Lvg/h;

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-direct {v1, v10, v2, v10, v7}, Lvg/x;-><init>(Ljava/lang/Integer;Ljava/lang/Integer;Lpc/a;I)V

    sget-object v2, Lfh/a;->i:Lfh/a$j;

    iput-object v2, v1, Lvg/x;->i:Lfh/a;

    const-wide/high16 v2, 0x4052000000000000L    # 72.0

    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v2

    iput-object v2, v1, Lvg/x;->g:Ljava/lang/Double;

    iput-boolean v13, v1, Lvg/x;->f:Z

    return-object v1

    :pswitch_3f
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    const-wide v1, 0x208c00000000L

    invoke-static {v1, v2, v11}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    new-instance v1, Lgg/a;

    const/16 v2, 0x60

    invoke-direct {v1, v2}, Lgg/a;-><init>(I)V

    return-object v1

    :pswitch_53
    move-object/from16 v1, p1

    check-cast v1, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$LauncherView;

    sget-object v1, Lkg/g3;->F1:Lkg/g3;

    invoke-virtual {v1, v13}, Lkg/g3;->l(Z)Z

    move-result v1

    if-nez v1, :cond_60

    goto :goto_6d

    :cond_60
    sget-object v1, Lah/e2;->a:Lah/e2;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v1, Lah/e2;->e:Lah/i0;

    iget-boolean v1, v1, Lah/i0;->g:Z

    if-nez v1, :cond_6c

    goto :goto_6d

    :cond_6c
    const/4 v12, 0x1

    :goto_6d
    invoke-static {v12}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    return-object v1

    :pswitch_72
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    const v2, 0x7f130126

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    return-object v1

    :pswitch_84
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    const/16 v1, 0x64

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/16 v2, 0x5a

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/16 v3, 0x50

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/16 v4, 0x46

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const/16 v5, 0x3c

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    const/16 v10, 0x28

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    const/16 v11, 0x1e

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    const/16 v14, 0x14

    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    const/16 v15, 0xa

    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v16

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v17

    new-array v7, v7, [Ljava/lang/Integer;

    aput-object v1, v7, v12

    aput-object v2, v7, v13

    aput-object v3, v7, v9

    aput-object v4, v7, v8

    const/4 v1, 0x4

    aput-object v5, v7, v1

    const/4 v1, 0x5

    aput-object v6, v7, v1

    const/4 v1, 0x6

    aput-object v10, v7, v1

    const/4 v1, 0x7

    aput-object v11, v7, v1

    const/16 v1, 0x8

    aput-object v14, v7, v1

    const/16 v1, 0x9

    aput-object v16, v7, v1

    aput-object v17, v7, v15

    invoke-static {v7}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    check-cast v1, Ljava/lang/Iterable;

    invoke-static {v1}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v2

    invoke-static {v2}, Ldc/a0;->c(I)I

    move-result v2

    const/16 v3, 0x10

    if-ge v2, v3, :cond_fa

    const/16 v2, 0x10

    :cond_fa
    new-instance v3, Ljava/util/LinkedHashMap;

    invoke-direct {v3, v2}, Ljava/util/LinkedHashMap;-><init>(I)V

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_103
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_12c

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I

    move-result v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "%"

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v3, v4, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_103

    :cond_12c
    return-object v3

    :pswitch_12d
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    new-instance v1, Lgg/a;

    const/16 v2, 0x22

    invoke-direct {v1, v2}, Lgg/a;-><init>(I)V

    return-object v1

    :pswitch_139
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    sget-object v2, Lstudio/scillarium/ottnavigator/a;->b:Ljava/util/HashMap;

    sget-object v2, Lkg/g3;->X3:Lkg/g3;

    invoke-virtual {v2, v13}, Lkg/g3;->t(Z)J

    move-result-wide v2

    long-to-int v3, v2

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    sput-object v2, Lstudio/scillarium/ottnavigator/a;->i:Ljava/lang/Integer;

    sget-boolean v2, Lvh/m1;->a:Z

    iget-object v1, v1, Lkg/k;->a:Landroid/app/Activity;

    sget-object v2, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    const v2, 0x7f1301df

    invoke-static {v2, v1, v10}, La3/c;->e(ILandroid/app/Activity;Ljava/lang/Number;)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_15b
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    invoke-virtual {v1, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcc/j;

    invoke-direct {v2, v5, v1}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const v1, 0x7f1303ad

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v3

    invoke-virtual {v3, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    new-instance v3, Lcc/j;

    const-string v4, "top"

    invoke-direct {v3, v4, v1}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const v1, 0x7f1303ac

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v4

    invoke-virtual {v4, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    new-instance v4, Lcc/j;

    const-string v5, "bottom"

    invoke-direct {v4, v5, v1}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    new-array v1, v8, [Lcc/j;

    aput-object v2, v1, v12

    aput-object v3, v1, v13

    aput-object v4, v1, v9

    invoke-static {v1}, Ldc/b0;->g([Lcc/j;)Ljava/util/Map;

    move-result-object v1

    return-object v1

    :pswitch_19f
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    invoke-static {v1}, Lkg/v0;->c(Lkg/k;)Ljava/util/Map;

    move-result-object v1

    return-object v1

    :pswitch_1a8
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    const v2, 0x7f130425

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    return-object v1

    :pswitch_1ba
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    new-instance v1, Lgg/a;

    invoke-direct {v1, v6}, Lgg/a;-><init>(I)V

    return-object v1

    :pswitch_1c4
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    const-wide v1, 0xba8800000000L

    invoke-static {v1, v2, v11}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    sget-boolean v1, Lkg/v0$a;->o:Z

    if-eqz v1, :cond_1dd

    sget-object v1, Lvh/p;->a:Lcc/n;

    invoke-static {}, Lvh/p;->i()Z

    move-result v1

    if-eqz v1, :cond_1dd

    const/4 v12, 0x1

    :cond_1dd
    invoke-static {v12}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    return-object v1

    :pswitch_1e2
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    sget-object v1, Lkg/g3;->i:Lkg/g3$a;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v1, Lkg/g3;->q:Lcc/n;

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map;

    new-instance v2, Ljava/util/ArrayList;

    invoke-interface {v1}, Ljava/util/Map;->size()I

    move-result v4

    invoke-direct {v2, v4}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_204
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_235

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map$Entry;

    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    invoke-interface {v4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Number;

    invoke-virtual {v4}, Ljava/lang/Number;->intValue()I

    move-result v4

    if-nez v4, :cond_222

    move-object v4, v3

    goto :goto_22c

    :cond_222
    sget-object v6, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v6

    invoke-virtual {v6, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    :goto_22c
    new-instance v6, Lcc/j;

    invoke-direct {v6, v5, v4}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v2, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_204

    :cond_235
    invoke-static {v2}, Ldc/b0;->n(Ljava/lang/Iterable;)Ljava/util/Map;

    move-result-object v1

    return-object v1

    :pswitch_23a
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    const v2, 0x7f130184

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    return-object v1

    :pswitch_24c
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    const-string v1, "\u232b Backspace"

    return-object v1

    :pswitch_253
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    new-instance v1, Lgg/a;

    invoke-direct {v1, v2}, Lgg/a;-><init>(I)V

    return-object v1

    :pswitch_25d
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    return-object v1

    :pswitch_264
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    const-string v1, "F10"

    return-object v1

    :pswitch_26b
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    sget-object v1, Lvh/p;->a:Lcc/n;

    invoke-static {}, Lvh/p;->i()Z

    move-result v1

    xor-int/2addr v1, v13

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    return-object v1

    :pswitch_27b
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    invoke-static {v1}, Lkg/v0;->c(Lkg/k;)Ljava/util/Map;

    move-result-object v1

    return-object v1

    :pswitch_284
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    const-string v1, "\u23ea RW"

    return-object v1

    :pswitch_28b
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    new-instance v1, Lgg/a;

    invoke-direct {v1, v2}, Lgg/a;-><init>(I)V

    return-object v1

    :pswitch_295
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    const-wide v1, 0x861d00000000L

    invoke-static {v1, v2, v11}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    const v2, 0x7f130036

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    const-wide v2, 0x862100000000L

    invoke-static {v2, v3, v11}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    return-object v1

    :pswitch_2b7
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    sget-object v1, Lkg/g3;->i:Lkg/g3$a;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v1, Lkg/g3;->q:Lcc/n;

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map;

    new-instance v2, Ljava/util/ArrayList;

    invoke-interface {v1}, Ljava/util/Map;->size()I

    move-result v4

    invoke-direct {v2, v4}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_2d9
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_30a

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map$Entry;

    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    invoke-interface {v4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Number;

    invoke-virtual {v4}, Ljava/lang/Number;->intValue()I

    move-result v4

    if-nez v4, :cond_2f7

    move-object v4, v3

    goto :goto_301

    :cond_2f7
    sget-object v6, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v6

    invoke-virtual {v6, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    :goto_301
    new-instance v6, Lcc/j;

    invoke-direct {v6, v5, v4}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v2, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2d9

    :cond_30a
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v3

    :goto_313
    if-ge v12, v3, :cond_333

    invoke-virtual {v2, v12}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    add-int/lit8 v12, v12, 0x1

    move-object v5, v4

    check-cast v5, Lcc/j;

    iget-object v5, v5, Lcc/j;->a:Ljava/lang/Object;

    const-string v6, "soft_vlc"

    invoke-static {v5, v6}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_32f

    invoke-static {}, Lhg/b;->b()Z

    move-result v5

    if-nez v5, :cond_32f

    goto :goto_313

    :cond_32f
    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_313

    :cond_333
    invoke-static {v1}, Ldc/b0;->n(Ljava/lang/Iterable;)Ljava/util/Map;

    move-result-object v1

    return-object v1

    :pswitch_338
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    const v2, 0x7f1304b0

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    const-wide v2, 0x183300000000L

    invoke-static {v2, v3, v11}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v2, 0x183700000000L

    invoke-static {v2, v3, v11}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->b()Ldh/j;

    move-result-object v2

    const-wide v3, 0x170a00000000L

    invoke-static {v3, v4, v11}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    iget-object v2, v2, Ldh/j;->c:Lcc/n;

    invoke-virtual {v2}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ldh/e;

    if-eqz v2, :cond_382

    const-wide v3, 0x17cb00000000L

    invoke-static {v3, v4, v11}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    iget-object v2, v2, Ldh/e;->d:Lag/z;

    const-string v3, "ads_pack"

    invoke-virtual {v2, v3}, Lag/z;->d(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    move-object v10, v2

    check-cast v10, Ljava/lang/String;

    :cond_382
    if-nez v10, :cond_385

    goto :goto_38b

    :cond_385
    const-string v2, ". "

    invoke-static {v1, v2, v10}, La9/b;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :goto_38b
    return-object v1

    :pswitch_38c
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    const v2, 0x7f130107

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    return-object v1

    :pswitch_39e
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    invoke-virtual {v1, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcc/j;

    invoke-direct {v2, v5, v1}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    new-instance v1, Lcc/j;

    const-string v3, "hd"

    const-string v4, "SD / HD / FHD\u2026"

    invoke-direct {v1, v3, v4}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    new-instance v3, Lcc/j;

    const-string v4, "num"

    const-string v5, "704\u00d7576 / 1280\u00d7800 / 1080p \u2026"

    invoke-direct {v3, v4, v5}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    new-array v4, v8, [Lcc/j;

    aput-object v2, v4, v12

    aput-object v1, v4, v13

    aput-object v3, v4, v9

    invoke-static {v4}, Ldc/b0;->g([Lcc/j;)Ljava/util/Map;

    move-result-object v1

    return-object v1

    :pswitch_3d0
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    const/16 v1, 0x6eb

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    return-object v1

    :pswitch_3db
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    iget-boolean v1, v1, Lkg/k;->h:Z

    xor-int/2addr v1, v13

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    return-object v1

    :pswitch_3e7
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    sget-boolean v1, Lkg/v0$a;->d:Z

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    return-object v1

    :pswitch_data_3f2
    .packed-switch 0x0
        :pswitch_3e7
        :pswitch_3db
        :pswitch_3d0
        :pswitch_39e
        :pswitch_38c
        :pswitch_338
        :pswitch_2b7
        :pswitch_295
        :pswitch_28b
        :pswitch_284
        :pswitch_27b
        :pswitch_26b
        :pswitch_264
        :pswitch_25d
        :pswitch_253
        :pswitch_24c
        :pswitch_23a
        :pswitch_1e2
        :pswitch_1c4
        :pswitch_1ba
        :pswitch_1a8
        :pswitch_19f
        :pswitch_15b
        :pswitch_139
        :pswitch_12d
        :pswitch_84
        :pswitch_72
        :pswitch_53
        :pswitch_3f
    .end packed-switch
.end method
