###### Class hh.y (hh.y)
.class public final Lhh/y;
.super Ljava/lang/Object;


# static fields
.field public static final m:Ljava/util/List;


# instance fields
.field public final a:Ljava/util/ArrayList;

.field public final b:Ljava/lang/StringBuilder;

.field public final c:Ljava/util/LinkedHashSet;

.field public final d:Ljava/util/LinkedHashSet;

.field public final e:Ljava/util/LinkedHashSet;

.field public final f:Ljava/util/LinkedHashSet;

.field public final g:Ljava/util/ArrayList;

.field public final h:Ljava/util/ArrayList;

.field public i:I

.field public j:D

.field public final k:Ljava/util/ArrayList;

.field public final l:Z


# direct methods
.method static constructor <clinit>()V
    .registers 7

    const-string v5, "series"

    const-string v6, "studio"

    const-string v0, "cinema"

    const-string v1, "film"

    const-string v2, "group"

    const-string v3, "pictures"

    const-string v4, "productions"

    filled-new-array/range {v0 .. v6}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    sput-object v0, Lhh/y;->m:Ljava/util/List;

    return-void
.end method

.method public constructor <init>()V
    .registers 4

    invoke-static {}, Lvh/z;->c()Z

    move-result v0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lhh/y;->a:Ljava/util/ArrayList;

    new-instance v1, Ljava/lang/StringBuilder;

    const/16 v2, 0x1f4

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(I)V

    iput-object v1, p0, Lhh/y;->b:Ljava/lang/StringBuilder;

    new-instance v1, Ljava/util/LinkedHashSet;

    invoke-direct {v1}, Ljava/util/LinkedHashSet;-><init>()V

    iput-object v1, p0, Lhh/y;->c:Ljava/util/LinkedHashSet;

    new-instance v1, Ljava/util/LinkedHashSet;

    invoke-direct {v1}, Ljava/util/LinkedHashSet;-><init>()V

    iput-object v1, p0, Lhh/y;->d:Ljava/util/LinkedHashSet;

    new-instance v1, Ljava/util/LinkedHashSet;

    invoke-direct {v1}, Ljava/util/LinkedHashSet;-><init>()V

    iput-object v1, p0, Lhh/y;->e:Ljava/util/LinkedHashSet;

    new-instance v1, Ljava/util/LinkedHashSet;

    invoke-direct {v1}, Ljava/util/LinkedHashSet;-><init>()V

    iput-object v1, p0, Lhh/y;->f:Ljava/util/LinkedHashSet;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lhh/y;->g:Ljava/util/ArrayList;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lhh/y;->h:Ljava/util/ArrayList;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lhh/y;->k:Ljava/util/ArrayList;

    iput-boolean v0, p0, Lhh/y;->l:Z

    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/String;Ljava/lang/String;Ljava/util/Set;)Z
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)Z"
        }
    .end annotation

    const/4 v0, 0x0

    if-eqz p3, :cond_60

    invoke-virtual {p1, p2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_60

    const-string v1, "\u2026"

    invoke-virtual {p1, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_16

    invoke-static {v2, v0, p1}, Landroidx/appcompat/widget/z;->d(IILjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    :cond_16
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p2

    invoke-virtual {p1, p2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    const/16 p2, 0x2c

    iget-object v1, p0, Lhh/y;->k:Ljava/util/ArrayList;

    invoke-static {p1, p2, v1}, Landroidx/lifecycle/s;->p(Ljava/lang/String;CLjava/util/ArrayList;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_2a
    :goto_2a
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_5f

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    const-string v1, " \u0438 \u0434\u0440"

    invoke-virtual {p2, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_47

    const/4 v1, 0x5

    invoke-static {v1, v0, p2}, Landroidx/appcompat/widget/z;->d(IILjava/lang/String;)Ljava/lang/String;

    move-result-object p2

    :cond_47
    const-string v1, " \u0438 \u0434\u0440\u0443\u0433\u0438\u0435"

    invoke-virtual {p2, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_55

    const/16 v1, 0x9

    invoke-static {v1, v0, p2}, Landroidx/appcompat/widget/z;->d(IILjava/lang/String;)Ljava/lang/String;

    move-result-object p2

    :cond_55
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_2a

    invoke-interface {p3, p2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_2a

    :cond_5f
    return v2

    :cond_60
    return v0
.end method

.method public final b(Lfg/c;)V
    .registers 28

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-virtual {v1}, Lfg/c;->i()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_3a6

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_12

    goto/16 :goto_3a6

    :cond_12
    iget-boolean v3, v0, Lhh/y;->l:Z

    if-nez v3, :cond_1d

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    iput-object v2, v1, Lfg/c;->b:Ljava/lang/String;

    return-void

    :cond_1d
    iget-object v2, v0, Lhh/y;->c:Ljava/util/LinkedHashSet;

    invoke-interface {v2}, Ljava/util/Set;->clear()V

    iget-object v3, v0, Lhh/y;->d:Ljava/util/LinkedHashSet;

    invoke-interface {v3}, Ljava/util/Set;->clear()V

    iget-object v4, v0, Lhh/y;->e:Ljava/util/LinkedHashSet;

    invoke-interface {v4}, Ljava/util/Set;->clear()V

    iget-object v5, v0, Lhh/y;->f:Ljava/util/LinkedHashSet;

    invoke-interface {v5}, Ljava/util/Set;->clear()V

    iget-object v6, v0, Lhh/y;->b:Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->length()I

    move-result v7

    const/4 v8, 0x0

    invoke-virtual {v6, v8, v7}, Ljava/lang/StringBuilder;->delete(II)Ljava/lang/StringBuilder;

    iput v8, v0, Lhh/y;->i:I

    const-wide/16 v9, 0x0

    iput-wide v9, v0, Lhh/y;->j:D

    iget-object v7, v0, Lhh/y;->a:Ljava/util/ArrayList;

    invoke-virtual {v7}, Ljava/util/ArrayList;->clear()V

    invoke-virtual {v1}, Lfg/c;->i()Ljava/lang/String;

    move-result-object v9

    if-nez v9, :cond_4e

    goto/16 :goto_328

    :cond_4e
    const-string v10, "\\n"

    invoke-virtual {v9, v10}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v11

    const-string v12, "\n"

    if-eqz v11, :cond_5c

    invoke-virtual {v9, v10, v12}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v9

    :cond_5c
    invoke-virtual {v9, v12}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v10

    const/16 v11, 0x2e

    const/16 v12, 0xa

    if-eqz v10, :cond_6e

    invoke-virtual {v9, v12, v11}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v9

    invoke-static {v9, v7}, Landroidx/lifecycle/s;->r(Ljava/lang/String;Ljava/util/ArrayList;)V

    goto :goto_71

    :cond_6e
    invoke-static {v9, v7}, Landroidx/lifecycle/s;->r(Ljava/lang/String;Ljava/util/ArrayList;)V

    :goto_71
    invoke-virtual {v7}, Ljava/util/ArrayList;->size()I

    move-result v9

    const/4 v10, 0x0

    const/4 v13, 0x0

    :cond_77
    :goto_77
    if-ge v13, v9, :cond_8a

    invoke-virtual {v7, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v14

    add-int/lit8 v13, v13, 0x1

    check-cast v14, Ljava/lang/String;

    invoke-virtual {v14}, Ljava/lang/String;->isEmpty()Z

    move-result v14

    if-nez v14, :cond_77

    add-int/lit8 v10, v10, 0x1

    goto :goto_77

    :cond_8a
    invoke-virtual {v7}, Ljava/util/ArrayList;->size()I

    move-result v9

    const/4 v13, 0x0

    const/4 v14, 0x0

    :goto_90
    if-ge v14, v9, :cond_328

    invoke-virtual {v7, v14}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v15

    add-int/lit8 v14, v14, 0x1

    check-cast v15, Ljava/lang/String;

    invoke-virtual {v15}, Ljava/lang/String;->isEmpty()Z

    move-result v16

    if-eqz v16, :cond_a1

    goto :goto_90

    :cond_a1
    add-int/lit8 v13, v13, 0x1

    const/16 v11, 0x3a

    invoke-virtual {v15, v11}, Ljava/lang/String;->indexOf(I)I

    move-result v17

    iget-object v12, v0, Lhh/y;->g:Ljava/util/ArrayList;

    if-lez v17, :cond_12e

    const-string v8, "\u0420\u0435\u0436\u0438\u0441\u0441\u0435\u0440: "

    invoke-virtual {v0, v15, v8, v2}, Lhh/y;->a(Ljava/lang/String;Ljava/lang/String;Ljava/util/Set;)Z

    move-result v8

    if-eqz v8, :cond_bd

    :cond_b5
    :goto_b5
    move-object/from16 v20, v7

    :goto_b7
    move/from16 v25, v9

    :goto_b9
    const/16 v7, 0x2e

    goto/16 :goto_31d

    :cond_bd
    const-string v8, "\u0420\u0435\u0436\u0438\u0441\u0441\u0435\u0440(\u044b): "

    invoke-virtual {v0, v15, v8, v2}, Lhh/y;->a(Ljava/lang/String;Ljava/lang/String;Ljava/util/Set;)Z

    move-result v8

    if-eqz v8, :cond_c6

    goto :goto_b5

    :cond_c6
    const-string v8, "\u0420\u0435\u0436.: "

    invoke-virtual {v0, v15, v8, v2}, Lhh/y;->a(Ljava/lang/String;Ljava/lang/String;Ljava/util/Set;)Z

    move-result v8

    if-eqz v8, :cond_cf

    goto :goto_b5

    :cond_cf
    const-string v8, "\u0412 \u0440\u043e\u043b\u044f\u0445: "

    invoke-virtual {v0, v15, v8, v3}, Lhh/y;->a(Ljava/lang/String;Ljava/lang/String;Ljava/util/Set;)Z

    move-result v8

    if-eqz v8, :cond_d8

    goto :goto_b5

    :cond_d8
    const-string v8, "\u0412\u0435\u0434.: "

    invoke-virtual {v0, v15, v8, v3}, Lhh/y;->a(Ljava/lang/String;Ljava/lang/String;Ljava/util/Set;)Z

    move-result v8

    if-eqz v8, :cond_e1

    goto :goto_b5

    :cond_e1
    const-string v8, "\u0416\u0430\u043d\u0440: "

    invoke-virtual {v0, v15, v8, v4}, Lhh/y;->a(Ljava/lang/String;Ljava/lang/String;Ljava/util/Set;)Z

    move-result v8

    if-eqz v8, :cond_ea

    goto :goto_b5

    :cond_ea
    const-string v8, "\u041d\u0430\u0437\u0432\u0430\u043d\u0438\u0435: "

    invoke-virtual {v15, v8}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_f3

    goto :goto_b5

    :cond_f3
    const-string v8, "\u041e\u0440\u0438\u0433\u0438\u043d\u0430\u043b\u044c\u043d\u043e\u0435 \u043d\u0430\u0437\u0432\u0430\u043d\u0438\u0435: "

    invoke-virtual {v15, v8}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_fc

    goto :goto_b5

    :cond_fc
    const-string v8, "\u041f\u0440\u043e\u0438\u0437\u0432\u043e\u0434\u0441\u0442\u0432\u043e: "

    invoke-virtual {v15, v8}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v8

    if-nez v8, :cond_132

    const-string v8, "\u041f\u0440-\u0432\u043e: "

    invoke-virtual {v15, v8}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_10d

    goto :goto_132

    :cond_10d
    const-string v8, "\u0420\u0435\u0439\u0442\u0438\u043d\u0433 \u043a\u0438\u043d\u043e\u043f\u043e\u0438\u0441\u043a\u0430:"

    invoke-virtual {v15, v8}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_12e

    const/16 v8, 0x13

    invoke-virtual {v15, v8}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v11

    if-nez v11, :cond_b5

    iget-wide v11, v0, Lhh/y;->j:D

    :try_start_127
    invoke-static {v8}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v11
    :try_end_12b
    .catch Ljava/lang/NumberFormatException; {:try_start_127 .. :try_end_12b} :catch_12b

    :catch_12b
    iput-wide v11, v0, Lhh/y;->j:D

    goto :goto_b5

    :cond_12e
    move-object/from16 v20, v7

    goto/16 :goto_1ac

    :cond_132
    :goto_132
    const/4 v8, 0x0

    invoke-static {v15, v11, v8}, Landroidx/lifecycle/s;->p(Ljava/lang/String;CLjava/util/ArrayList;)Ljava/util/List;

    move-result-object v8

    const/4 v11, 0x1

    invoke-interface {v8, v11}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    invoke-virtual {v8}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v8

    iget-object v15, v0, Lhh/y;->h:Ljava/util/ArrayList;

    invoke-static {v8, v15}, Landroidx/lifecycle/s;->q(Ljava/lang/String;Ljava/util/ArrayList;)V

    invoke-virtual {v15}, Ljava/util/ArrayList;->size()I

    move-result v8

    if-le v8, v11, :cond_17e

    invoke-virtual {v15, v11}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    invoke-static {v8, v12}, Landroidx/lifecycle/s;->s(Ljava/lang/String;Ljava/util/List;)V

    invoke-virtual {v12}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v8

    if-eqz v8, :cond_15e

    goto/16 :goto_b5

    :cond_15e
    const/4 v8, 0x0

    invoke-virtual {v12, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/String;

    invoke-virtual {v11}, Ljava/lang/String;->length()I

    move-result v8

    move-object/from16 v20, v7

    const/4 v7, 0x4

    if-ne v8, v7, :cond_17c

    invoke-static {v11}, Landroidx/lifecycle/s;->l(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_17c

    const/4 v8, 0x0

    invoke-static {v8, v11}, Landroidx/lifecycle/s;->t(ILjava/lang/String;)I

    move-result v7

    iput v7, v0, Lhh/y;->i:I

    goto :goto_181

    :cond_17c
    :goto_17c
    const/4 v8, 0x0

    goto :goto_181

    :cond_17e
    move-object/from16 v20, v7

    goto :goto_17c

    :goto_181
    invoke-virtual {v15, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    invoke-virtual {v7}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7, v12}, Landroidx/lifecycle/s;->s(Ljava/lang/String;Ljava/util/List;)V

    invoke-virtual {v12}, Ljava/util/ArrayList;->size()I

    move-result v7

    const/4 v8, 0x0

    :cond_193
    if-ge v8, v7, :cond_1a7

    invoke-virtual {v12, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v11

    add-int/lit8 v8, v8, 0x1

    check-cast v11, Ljava/lang/String;

    sget-object v15, Lhh/y;->m:Ljava/util/List;

    invoke-interface {v15, v11}, Ljava/util/Collection;->contains(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_193

    goto/16 :goto_b7

    :cond_1a7
    invoke-interface {v5, v12}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    goto/16 :goto_b7

    :goto_1ac
    invoke-virtual {v15}, Ljava/lang/String;->length()I

    move-result v7

    const/4 v8, 0x6

    if-ne v7, v8, :cond_1d3

    const-string v7, " \u0433"

    invoke-virtual {v15, v7}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_1d3

    const/4 v7, 0x0

    invoke-virtual {v15, v7}, Ljava/lang/String;->charAt(I)C

    move-result v19

    invoke-static/range {v19 .. v19}, Landroidx/lifecycle/s;->m(C)Z

    move-result v19

    if-eqz v19, :cond_1d3

    const/4 v11, 0x4

    invoke-virtual {v15, v7, v11}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Landroidx/lifecycle/s;->t(ILjava/lang/String;)I

    move-result v8

    iput v8, v0, Lhh/y;->i:I

    goto/16 :goto_b7

    :cond_1d3
    const/4 v7, 0x5

    const/16 v11, 0x2c

    if-ge v13, v7, :cond_1e7

    invoke-virtual {v15, v11}, Ljava/lang/String;->indexOf(I)I

    move-result v7

    if-gtz v7, :cond_1eb

    const-string v8, " "

    invoke-virtual {v15, v8}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v8

    if-nez v8, :cond_1e7

    goto :goto_1eb

    :cond_1e7
    :goto_1e7
    move/from16 v25, v9

    goto/16 :goto_279

    :cond_1eb
    :goto_1eb
    iget-object v8, v0, Lhh/y;->k:Ljava/util/ArrayList;

    if-lez v7, :cond_201

    invoke-static {v15, v11, v8}, Landroidx/lifecycle/s;->p(Ljava/lang/String;CLjava/util/ArrayList;)Ljava/util/List;

    invoke-virtual {v15}, Ljava/lang/String;->length()I

    move-result v7

    invoke-virtual {v8}, Ljava/util/ArrayList;->size()I

    move-result v22

    div-int v7, v7, v22

    const/16 v11, 0xa

    if-le v7, v11, :cond_209

    goto :goto_1e7

    :cond_201
    const/16 v11, 0xa

    invoke-virtual {v8}, Ljava/util/ArrayList;->clear()V

    invoke-virtual {v8, v15}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_209
    invoke-virtual {v8}, Ljava/util/ArrayList;->size()I

    move-result v7

    const/4 v11, 0x0

    const/16 v18, 0x0

    :goto_210
    if-ge v11, v7, :cond_273

    invoke-virtual {v8, v11}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v23

    add-int/lit8 v11, v11, 0x1

    check-cast v23, Ljava/lang/String;

    move/from16 v24, v7

    invoke-virtual/range {v23 .. v23}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v7

    move-object/from16 v23, v8

    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v8

    move/from16 v25, v9

    const/4 v9, 0x4

    if-lt v8, v9, :cond_26c

    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v8

    const/4 v9, 0x6

    if-ge v8, v9, :cond_26c

    const/4 v8, 0x0

    invoke-virtual {v7, v8}, Ljava/lang/String;->charAt(I)C

    move-result v21

    invoke-static/range {v21 .. v21}, Landroidx/lifecycle/s;->m(C)Z

    move-result v8

    if-eqz v8, :cond_26c

    const/4 v8, 0x1

    invoke-virtual {v7, v8}, Ljava/lang/String;->charAt(I)C

    move-result v17

    invoke-static/range {v17 .. v17}, Landroidx/lifecycle/s;->m(C)Z

    move-result v17

    if-eqz v17, :cond_26c

    const/4 v8, 0x2

    invoke-virtual {v7, v8}, Ljava/lang/String;->charAt(I)C

    move-result v8

    invoke-static {v8}, Landroidx/lifecycle/s;->m(C)Z

    move-result v8

    if-eqz v8, :cond_26c

    const/4 v8, 0x3

    invoke-virtual {v7, v8}, Ljava/lang/String;->charAt(I)C

    move-result v21

    invoke-static/range {v21 .. v21}, Landroidx/lifecycle/s;->m(C)Z

    move-result v8

    if-eqz v8, :cond_26c

    const/4 v8, 0x0

    const/4 v9, 0x4

    invoke-virtual {v7, v8, v9}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v7

    invoke-static {v8, v7}, Landroidx/lifecycle/s;->t(ILjava/lang/String;)I

    move-result v7

    iput v7, v0, Lhh/y;->i:I

    const/16 v18, 0x1

    :cond_26c
    move-object/from16 v8, v23

    move/from16 v7, v24

    move/from16 v9, v25

    goto :goto_210

    :cond_273
    move/from16 v25, v9

    if-eqz v18, :cond_279

    :goto_277
    goto/16 :goto_b9

    :cond_279
    :goto_279
    invoke-interface {v4}, Ljava/util/Set;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_294

    if-ne v13, v10, :cond_294

    const/16 v7, 0x2c

    invoke-virtual {v15, v7}, Ljava/lang/String;->indexOf(I)I

    move-result v8

    const/4 v7, -0x1

    if-eq v8, v7, :cond_294

    const/16 v8, 0x3a

    invoke-virtual {v15, v8}, Ljava/lang/String;->indexOf(I)I

    move-result v8

    if-ne v8, v7, :cond_294

    const/4 v11, 0x1

    goto :goto_295

    :cond_294
    const/4 v11, 0x0

    :goto_295
    if-eqz v11, :cond_2c0

    const/4 v7, 0x0

    const/4 v8, 0x0

    :goto_299
    invoke-virtual {v15}, Ljava/lang/String;->length()I

    move-result v9

    if-ge v8, v9, :cond_2b2

    invoke-virtual {v15, v8}, Ljava/lang/String;->charAt(I)C

    move-result v9

    move/from16 v18, v7

    const/16 v7, 0x2c

    if-ne v9, v7, :cond_2ad

    add-int/lit8 v9, v18, 0x1

    move/from16 v18, v9

    :cond_2ad
    add-int/lit8 v8, v8, 0x1

    move/from16 v7, v18

    goto :goto_299

    :cond_2b2
    move/from16 v18, v7

    invoke-virtual {v15}, Ljava/lang/String;->length()I

    move-result v7

    div-int v7, v7, v18

    const/16 v8, 0x11

    if-lt v7, v8, :cond_2c0

    const/4 v8, 0x0

    goto :goto_2c1

    :cond_2c0
    move v8, v11

    :goto_2c1
    if-eqz v8, :cond_30a

    invoke-static {v15, v12}, Landroidx/lifecycle/s;->s(Ljava/lang/String;Ljava/util/List;)V

    const/4 v8, 0x0

    const/4 v11, 0x0

    :goto_2c8
    invoke-virtual {v12}, Ljava/util/ArrayList;->size()I

    move-result v7

    if-ge v8, v7, :cond_306

    invoke-virtual {v12, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    if-nez v11, :cond_2f1

    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v9

    move/from16 v18, v8

    const/4 v8, 0x4

    if-ne v9, v8, :cond_2ef

    invoke-static {v7}, Landroidx/lifecycle/s;->l(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_2ef

    const/4 v9, 0x0

    invoke-static {v9, v7}, Landroidx/lifecycle/s;->t(ILjava/lang/String;)I

    move-result v7

    iput v7, v0, Lhh/y;->i:I

    const/4 v9, 0x3

    const/4 v11, 0x1

    goto :goto_303

    :cond_2ef
    :goto_2ef
    const/4 v9, 0x0

    goto :goto_2f5

    :cond_2f1
    move/from16 v18, v8

    const/4 v8, 0x4

    goto :goto_2ef

    :goto_2f5
    if-eqz v11, :cond_302

    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v8

    const/4 v9, 0x3

    if-lt v8, v9, :cond_303

    invoke-interface {v4, v7}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_303

    :cond_302
    const/4 v9, 0x3

    :cond_303
    :goto_303
    add-int/lit8 v8, v18, 0x1

    goto :goto_2c8

    :cond_306
    if-eqz v11, :cond_30a

    goto/16 :goto_277

    :cond_30a
    invoke-virtual {v6}, Ljava/lang/StringBuilder;->length()I

    move-result v7

    if-lez v7, :cond_315

    const/16 v7, 0x20

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_315
    invoke-virtual {v6, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v7, 0x2e

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :goto_31d
    move-object/from16 v7, v20

    move/from16 v9, v25

    const/4 v8, 0x0

    const/16 v11, 0x2e

    const/16 v12, 0xa

    goto/16 :goto_90

    :cond_328
    :goto_328
    iget v7, v0, Lhh/y;->i:I

    if-eqz v7, :cond_32e

    iput v7, v1, Lfg/c;->f:I

    :cond_32e
    invoke-interface {v3}, Ljava/util/Set;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_348

    invoke-virtual {v1}, Lfg/c;->f()Ljava/util/List;

    move-result-object v7

    if-eqz v7, :cond_341

    invoke-virtual {v1}, Lfg/c;->f()Ljava/util/List;

    move-result-object v7

    invoke-interface {v3, v7}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    :cond_341
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7, v3}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iput-object v7, v1, Lfg/c;->d:Ljava/util/List;

    :cond_348
    invoke-interface {v2}, Ljava/util/Set;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_362

    invoke-virtual {v1}, Lfg/c;->j()Ljava/util/List;

    move-result-object v3

    if-eqz v3, :cond_35b

    invoke-virtual {v1}, Lfg/c;->j()Ljava/util/List;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    :cond_35b
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iput-object v3, v1, Lfg/c;->e:Ljava/util/List;

    :cond_362
    invoke-interface {v4}, Ljava/util/Set;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_37c

    invoke-virtual {v1}, Lfg/c;->g()Ljava/util/List;

    move-result-object v2

    if-eqz v2, :cond_375

    invoke-virtual {v1}, Lfg/c;->g()Ljava/util/List;

    move-result-object v2

    invoke-interface {v4, v2}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    :cond_375
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2, v4}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iput-object v2, v1, Lfg/c;->c:Ljava/util/List;

    :cond_37c
    invoke-interface {v5}, Ljava/util/Set;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_396

    invoke-virtual {v1}, Lfg/c;->h()Ljava/util/List;

    move-result-object v2

    if-eqz v2, :cond_38f

    invoke-virtual {v1}, Lfg/c;->h()Ljava/util/List;

    move-result-object v2

    invoke-interface {v5, v2}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    :cond_38f
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2, v5}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iput-object v2, v1, Lfg/c;->n:Ljava/util/List;

    :cond_396
    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iput-object v2, v1, Lfg/c;->b:Ljava/lang/String;

    iget-wide v2, v0, Lhh/y;->j:D

    const-wide/high16 v4, 0x3ff0000000000000L    # 1.0

    cmpl-double v6, v2, v4

    if-ltz v6, :cond_3a6

    iput-wide v2, v1, Lfg/c;->q:D

    :cond_3a6
    :goto_3a6
    return-void
.end method
