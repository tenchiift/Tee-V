###### Class fh.j (fh.j)
.class public final Lfh/j;
.super Ljava/lang/Object;


# instance fields
.field public final a:Ljava/util/TreeSet;

.field public final b:Ljava/util/TreeSet;

.field public final c:Ljava/util/TreeMap;

.field public final d:Ljava/util/ArrayList;

.field public final e:Ljava/util/ArrayList;

.field public final f:Ljava/lang/StringBuilder;

.field public final g:Ljava/util/HashSet;

.field public final h:Ljava/util/HashSet;

.field public final i:Ljava/util/TreeMap;

.field public final j:Ljava/util/ArrayList;

.field public final k:Z

.field public final l:Z

.field public m:Ljava/lang/String;

.field public n:I

.field public o:I

.field public p:Ljava/lang/String;

.field public q:I

.field public r:I

.field public s:I

.field public final t:Ljava/util/ArrayList;

.field public u:I


# direct methods
.method public constructor <init>()V
    .registers 10

    invoke-static {}, Lvh/z;->c()Z

    move-result v0

    sget-object v1, Lkg/f3;->U:Lcg/z;

    invoke-virtual {v1}, Lcg/z;->a()Z

    move-result v1

    const/4 v2, 0x2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x1

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v4, Ljava/util/TreeSet;

    sget-object v5, Ljava/lang/String;->CASE_INSENSITIVE_ORDER:Ljava/util/Comparator;

    invoke-direct {v4, v5}, Ljava/util/TreeSet;-><init>(Ljava/util/Comparator;)V

    iput-object v4, p0, Lfh/j;->a:Ljava/util/TreeSet;

    new-instance v6, Ljava/util/TreeSet;

    invoke-direct {v6, v5}, Ljava/util/TreeSet;-><init>(Ljava/util/Comparator;)V

    iput-object v6, p0, Lfh/j;->b:Ljava/util/TreeSet;

    new-instance v7, Ljava/util/TreeMap;

    invoke-direct {v7, v5}, Ljava/util/TreeMap;-><init>(Ljava/util/Comparator;)V

    iput-object v7, p0, Lfh/j;->c:Ljava/util/TreeMap;

    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    iput-object v5, p0, Lfh/j;->d:Ljava/util/ArrayList;

    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    iput-object v5, p0, Lfh/j;->e:Ljava/util/ArrayList;

    new-instance v5, Ljava/lang/StringBuilder;

    const/16 v8, 0x3e8

    invoke-direct {v5, v8}, Ljava/lang/StringBuilder;-><init>(I)V

    iput-object v5, p0, Lfh/j;->f:Ljava/lang/StringBuilder;

    new-instance v5, Ljava/util/HashSet;

    invoke-direct {v5}, Ljava/util/HashSet;-><init>()V

    iput-object v5, p0, Lfh/j;->g:Ljava/util/HashSet;

    new-instance v5, Ljava/util/HashSet;

    invoke-direct {v5}, Ljava/util/HashSet;-><init>()V

    iput-object v5, p0, Lfh/j;->h:Ljava/util/HashSet;

    new-instance v5, Ljava/util/TreeMap;

    invoke-direct {v5}, Ljava/util/TreeMap;-><init>()V

    iput-object v5, p0, Lfh/j;->i:Ljava/util/TreeMap;

    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    iput-object v5, p0, Lfh/j;->j:Ljava/util/ArrayList;

    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    iput-object v5, p0, Lfh/j;->t:Ljava/util/ArrayList;

    iput-boolean v0, p0, Lfh/j;->k:Z

    iput-boolean v1, p0, Lfh/j;->l:Z

    if-eqz v0, :cond_a8

    const-string v0, "\u043f\u0440\u044f\u043c\u0430\u044f \u0442\u0440\u0430\u043d\u0441\u043b\u044f\u0446\u0438\u044f"

    const-string v1, "\u043f\u0440\u044f\u043c\u043e\u0439 \u044d\u0444\u0438\u0440"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/util/TreeSet;->addAll(Ljava/util/Collection;)Z

    const-string v0, "\u043f\u0440\u0435\u043c\u044c\u0435\u0440\u0430"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-virtual {v6, v0}, Ljava/util/TreeSet;->addAll(Ljava/util/Collection;)Z

    const-string v0, "\u0445/\u0444"

    invoke-virtual {v7, v0, v3}, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v0, "\u0442/\u0441"

    invoke-virtual {v7, v0, v2}, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v0, "\u0434/\u0441"

    invoke-virtual {v7, v0, v2}, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v0, "\u0434/\u0444"

    invoke-virtual {v7, v0, v3}, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v0, 0x5

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const-string v1, "\u043c/\u0441"

    invoke-virtual {v7, v1, v0}, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_a8
    return-void
.end method


# virtual methods
.method public final a()V
    .registers 24

    move-object/from16 v0, p0

    :goto_2
    iget-object v1, v0, Lfh/j;->m:Ljava/lang/String;

    const-string v2, "&quot;"

    invoke-virtual {v1, v2}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    const/4 v2, -0x1

    const/4 v3, 0x0

    if-eq v1, v2, :cond_2e

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, v0, Lfh/j;->m:Ljava/lang/String;

    invoke-virtual {v4, v3, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, v0, Lfh/j;->m:Ljava/lang/String;

    add-int/lit8 v1, v1, 0x6

    invoke-virtual {v3, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lfh/j;->m:Ljava/lang/String;

    goto :goto_2

    :cond_2e
    iget-object v1, v0, Lfh/j;->m:Ljava/lang/String;

    const/16 v4, 0xa0

    invoke-static {v1, v4}, Lxc/n;->z(Ljava/lang/CharSequence;C)Z

    move-result v5

    const/16 v6, 0x20

    if-eqz v5, :cond_3e

    invoke-virtual {v1, v4, v6}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v1

    :cond_3e
    invoke-static {v1, v6}, Lxc/n;->z(Ljava/lang/CharSequence;C)Z

    move-result v4

    const/4 v5, 0x1

    if-eqz v4, :cond_4d

    const-string v4, "\u0447\u0435\u043c\u043f\u0438\u043e\u043d\u0430\u0442 \u043c\u0438\u0440\u0430"

    const-string v7, "\u0427\u041c"

    invoke-static {v1, v4, v7, v5}, Lxc/l;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v1

    :cond_4d
    iput-object v1, v0, Lfh/j;->m:Ljava/lang/String;

    const/16 v4, 0x2f

    iget-boolean v7, v0, Lfh/j;->k:Z

    const/4 v8, 0x4

    const/4 v9, 0x3

    if-eqz v7, :cond_9d

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-le v1, v8, :cond_9d

    iget-object v1, v0, Lfh/j;->m:Ljava/lang/String;

    invoke-virtual {v1, v9}, Ljava/lang/String;->charAt(I)C

    move-result v1

    iget-object v10, v0, Lfh/j;->m:Ljava/lang/String;

    invoke-virtual {v10, v5}, Ljava/lang/String;->charAt(I)C

    move-result v10

    if-ne v10, v4, :cond_9d

    if-eq v1, v6, :cond_71

    const/16 v10, 0x3a

    if-ne v1, v10, :cond_9d

    :cond_71
    iget-object v1, v0, Lfh/j;->m:Ljava/lang/String;

    invoke-virtual {v1, v3, v9}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v1

    iget-object v10, v0, Lfh/j;->c:Ljava/util/TreeMap;

    invoke-virtual {v10, v1}, Ljava/util/TreeMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    if-eqz v1, :cond_9d

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v10

    iput v10, v0, Lfh/j;->n:I

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    iput v1, v0, Lfh/j;->o:I

    iget-object v1, v0, Lfh/j;->m:Ljava/lang/String;

    invoke-virtual {v1, v8}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lfh/j;->m:Ljava/lang/String;

    :cond_9d
    iget-object v1, v0, Lfh/j;->m:Ljava/lang/String;

    const-string v10, "+)"

    invoke-virtual {v1, v10}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    const/4 v11, 0x2

    if-lez v1, :cond_df

    iget-object v12, v0, Lfh/j;->m:Ljava/lang/String;

    const-string v13, "("

    invoke-virtual {v12, v13, v1}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;I)I

    move-result v12

    if-lez v12, :cond_df

    iget-object v13, v0, Lfh/j;->m:Ljava/lang/String;

    add-int/lit8 v14, v12, 0x1

    invoke-virtual {v13, v14, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v13

    invoke-static {v13}, Landroidx/lifecycle/s;->l(Ljava/lang/String;)Z

    move-result v14

    if-eqz v14, :cond_df

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v15, v0, Lfh/j;->m:Ljava/lang/String;

    invoke-virtual {v15, v3, v12}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v14, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v12, v0, Lfh/j;->m:Ljava/lang/String;

    add-int/2addr v1, v11

    invoke-virtual {v12, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v14, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lfh/j;->m:Ljava/lang/String;

    goto :goto_121

    :cond_df
    iget-object v1, v0, Lfh/j;->m:Ljava/lang/String;

    const-string v12, "+]"

    invoke-virtual {v1, v12}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    if-lez v1, :cond_120

    iget-object v12, v0, Lfh/j;->m:Ljava/lang/String;

    const-string v13, "["

    invoke-virtual {v12, v13, v1}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;I)I

    move-result v12

    if-lez v12, :cond_120

    iget-object v13, v0, Lfh/j;->m:Ljava/lang/String;

    add-int/lit8 v14, v12, 0x1

    invoke-virtual {v13, v14, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v13

    invoke-static {v13}, Landroidx/lifecycle/s;->l(Ljava/lang/String;)Z

    move-result v14

    if-eqz v14, :cond_120

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v15, v0, Lfh/j;->m:Ljava/lang/String;

    invoke-virtual {v15, v3, v12}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v14, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v12, v0, Lfh/j;->m:Ljava/lang/String;

    add-int/2addr v1, v11

    invoke-virtual {v12, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v14, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lfh/j;->m:Ljava/lang/String;

    goto :goto_121

    :cond_120
    const/4 v13, 0x0

    :goto_121
    if-eqz v13, :cond_129

    invoke-static {v3, v13}, Landroidx/lifecycle/s;->t(ILjava/lang/String;)I

    move-result v1

    iput v1, v0, Lfh/j;->s:I

    :cond_129
    iget-object v1, v0, Lfh/j;->m:Ljava/lang/String;

    iget-object v12, v0, Lfh/j;->d:Ljava/util/ArrayList;

    invoke-static {v1, v12}, Landroidx/lifecycle/s;->q(Ljava/lang/String;Ljava/util/ArrayList;)V

    invoke-virtual {v12, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    iput-object v1, v0, Lfh/j;->m:Ljava/lang/String;

    const/4 v1, 0x1

    :goto_139
    invoke-virtual {v12}, Ljava/util/ArrayList;->size()I

    move-result v13

    const-string v14, " \u0441\u0435\u0440\u0438\u0438"

    const-string v15, " \u0441\u0435\u0440\u0438\u044f"

    const/16 v10, 0x65

    const/16 v4, 0x73

    const/4 v6, 0x6

    if-ge v1, v13, :cond_2da

    invoke-virtual {v12, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/lang/String;

    invoke-virtual {v13}, Ljava/lang/String;->length()I

    move-result v2

    if-lt v2, v11, :cond_182

    invoke-virtual {v13}, Ljava/lang/String;->length()I

    move-result v2

    if-gt v2, v9, :cond_182

    invoke-virtual {v13}, Ljava/lang/String;->length()I

    move-result v2

    sub-int/2addr v2, v5

    invoke-virtual {v13, v2}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const/16 v11, 0x2b

    if-ne v2, v11, :cond_182

    invoke-virtual {v13, v3}, Ljava/lang/String;->charAt(I)C

    move-result v2

    invoke-static {v2}, Landroidx/lifecycle/s;->m(C)Z

    move-result v2

    if-eqz v2, :cond_182

    invoke-virtual {v13}, Ljava/lang/String;->length()I

    move-result v2

    sub-int/2addr v2, v5

    invoke-virtual {v13, v3, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Landroidx/lifecycle/s;->t(ILjava/lang/String;)I

    move-result v2

    iput v2, v0, Lfh/j;->s:I

    goto/16 :goto_2d0

    :cond_182
    if-eqz v7, :cond_18f

    invoke-virtual {v13, v15}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_18f

    invoke-virtual {v0, v13}, Lfh/j;->b(Ljava/lang/String;)V

    goto/16 :goto_2d0

    :cond_18f
    invoke-virtual {v13}, Ljava/lang/String;->length()I

    move-result v2

    if-ne v2, v6, :cond_1d3

    invoke-virtual {v13, v3}, Ljava/lang/String;->charAt(I)C

    move-result v2

    invoke-static {v2}, Ljava/lang/Character;->toLowerCase(C)C

    move-result v2

    if-ne v2, v4, :cond_1d3

    invoke-virtual {v13, v9}, Ljava/lang/String;->charAt(I)C

    move-result v2

    invoke-static {v2}, Ljava/lang/Character;->toLowerCase(C)C

    move-result v2

    if-ne v2, v10, :cond_1d3

    invoke-virtual {v13, v5}, Ljava/lang/String;->charAt(I)C

    move-result v2

    invoke-static {v2}, Landroidx/lifecycle/s;->m(C)Z

    move-result v2

    if-eqz v2, :cond_1d3

    invoke-virtual {v13, v8}, Ljava/lang/String;->charAt(I)C

    move-result v2

    invoke-static {v2}, Landroidx/lifecycle/s;->m(C)Z

    move-result v2

    if-eqz v2, :cond_1d3

    invoke-virtual {v13, v5, v9}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-static {v3, v1}, Landroidx/lifecycle/s;->t(ILjava/lang/String;)I

    move-result v1

    iput v1, v0, Lfh/j;->r:I

    invoke-virtual {v13, v8, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-static {v3, v1}, Landroidx/lifecycle/s;->t(ILjava/lang/String;)I

    move-result v1

    iput v1, v0, Lfh/j;->q:I

    goto/16 :goto_2da

    :cond_1d3
    invoke-virtual {v13}, Ljava/lang/String;->length()I

    move-result v2

    const/4 v11, 0x5

    if-ne v2, v11, :cond_219

    invoke-virtual {v13, v3}, Ljava/lang/String;->charAt(I)C

    move-result v2

    invoke-static {v2}, Ljava/lang/Character;->toLowerCase(C)C

    move-result v2

    if-ne v2, v4, :cond_219

    const/4 v2, 0x2

    invoke-virtual {v13, v2}, Ljava/lang/String;->charAt(I)C

    move-result v16

    invoke-static/range {v16 .. v16}, Ljava/lang/Character;->toLowerCase(C)C

    move-result v4

    if-ne v4, v10, :cond_219

    invoke-virtual {v13, v5}, Ljava/lang/String;->charAt(I)C

    move-result v4

    invoke-static {v4}, Landroidx/lifecycle/s;->m(C)Z

    move-result v4

    if-eqz v4, :cond_219

    invoke-virtual {v13, v9}, Ljava/lang/String;->charAt(I)C

    move-result v4

    invoke-static {v4}, Landroidx/lifecycle/s;->m(C)Z

    move-result v4

    if-eqz v4, :cond_219

    invoke-virtual {v13, v5, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-static {v3, v1}, Landroidx/lifecycle/s;->t(ILjava/lang/String;)I

    move-result v1

    iput v1, v0, Lfh/j;->r:I

    invoke-virtual {v13, v9, v11}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-static {v3, v1}, Landroidx/lifecycle/s;->t(ILjava/lang/String;)I

    move-result v1

    iput v1, v0, Lfh/j;->q:I

    goto/16 :goto_2da

    :cond_219
    if-eqz v7, :cond_253

    invoke-virtual {v13, v14}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_253

    iget v2, v0, Lfh/j;->o:I

    iput v2, v0, Lfh/j;->n:I

    const/4 v2, -0x1

    const/4 v4, 0x0

    :goto_227
    invoke-virtual {v13}, Ljava/lang/String;->length()I

    move-result v6

    if-ge v4, v6, :cond_2d0

    invoke-virtual {v13, v4}, Ljava/lang/String;->charAt(I)C

    move-result v6

    const/16 v10, 0x39

    const/16 v11, 0x30

    const/4 v14, -0x1

    if-ne v2, v14, :cond_23e

    if-lt v6, v11, :cond_23e

    if-gt v6, v10, :cond_23e

    move v2, v4

    goto :goto_250

    :cond_23e
    if-eq v2, v14, :cond_250

    if-lt v6, v11, :cond_244

    if-le v6, v10, :cond_250

    :cond_244
    invoke-virtual {v13, v2, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Landroidx/lifecycle/s;->t(ILjava/lang/String;)I

    move-result v2

    iput v2, v0, Lfh/j;->q:I

    goto/16 :goto_2d0

    :cond_250
    :goto_250
    add-int/lit8 v4, v4, 0x1

    goto :goto_227

    :cond_253
    if-eqz v7, :cond_295

    const-string v2, "\u0441."

    invoke-virtual {v13, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_295

    invoke-virtual {v13}, Ljava/lang/String;->length()I

    move-result v2

    const/4 v4, 0x2

    if-le v2, v4, :cond_295

    invoke-virtual {v13, v4}, Ljava/lang/String;->charAt(I)C

    move-result v2

    invoke-static {v2}, Landroidx/lifecycle/s;->m(C)Z

    move-result v2

    if-eqz v2, :cond_295

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2, v4}, Ljava/util/ArrayList;-><init>(I)V

    invoke-static {v13, v2}, Landroidx/lifecycle/s;->s(Ljava/lang/String;Ljava/util/List;)V

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v6

    if-ne v6, v4, :cond_2d0

    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-static {v4}, Landroidx/lifecycle/s;->l(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_2d0

    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-static {v3, v2}, Landroidx/lifecycle/s;->t(ILjava/lang/String;)I

    move-result v2

    iput v2, v0, Lfh/j;->q:I

    goto :goto_2d0

    :cond_295
    invoke-virtual {v13}, Ljava/lang/String;->length()I

    move-result v2

    if-ne v2, v8, :cond_2b8

    invoke-static {v13}, Landroidx/lifecycle/s;->l(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_2b8

    const-string v2, "19"

    invoke-virtual {v13, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_2b1

    const-string v2, "2"

    invoke-virtual {v13, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_2b8

    :cond_2b1
    invoke-static {v3, v13}, Landroidx/lifecycle/s;->t(ILjava/lang/String;)I

    move-result v2

    iput v2, v0, Lfh/j;->u:I

    goto :goto_2d0

    :cond_2b8
    iget v2, v0, Lfh/j;->o:I

    iput v2, v0, Lfh/j;->n:I

    iget-object v2, v0, Lfh/j;->p:Ljava/lang/String;

    if-nez v2, :cond_2c1

    goto :goto_2ce

    :cond_2c1
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, v0, Lfh/j;->p:Ljava/lang/String;

    const-string v6, ", "

    invoke-static {v2, v4, v6, v13}, Landroidx/appcompat/app/q;->c(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    :goto_2ce
    iput-object v13, v0, Lfh/j;->p:Ljava/lang/String;

    :cond_2d0
    :goto_2d0
    add-int/lit8 v1, v1, 0x1

    const/4 v2, -0x1

    const/16 v4, 0x2f

    const/16 v6, 0x20

    const/4 v11, 0x2

    goto/16 :goto_139

    :cond_2da
    :goto_2da
    iget v1, v0, Lfh/j;->q:I

    const/16 v2, 0x2d

    if-lez v1, :cond_319

    iget-object v1, v0, Lfh/j;->p:Ljava/lang/String;

    if-nez v1, :cond_319

    iget-object v1, v0, Lfh/j;->m:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    if-lez v1, :cond_319

    iget-object v4, v0, Lfh/j;->m:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    sub-int/2addr v4, v5

    if-ge v1, v4, :cond_319

    iget-object v4, v0, Lfh/j;->m:Ljava/lang/String;

    add-int/lit8 v11, v1, 0x1

    invoke-virtual {v4, v11}, Ljava/lang/String;->charAt(I)C

    move-result v4

    const/16 v12, 0x20

    if-ne v4, v12, :cond_319

    iget-object v4, v0, Lfh/j;->m:Ljava/lang/String;

    invoke-virtual {v4, v11}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    iput-object v4, v0, Lfh/j;->p:Ljava/lang/String;

    iget-object v4, v0, Lfh/j;->m:Ljava/lang/String;

    invoke-virtual {v4, v3, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lfh/j;->m:Ljava/lang/String;

    :cond_319
    iget-object v1, v0, Lfh/j;->m:Ljava/lang/String;

    const/16 v4, 0x2c

    const/16 v11, 0x2e

    invoke-virtual {v1, v4, v11}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v1

    iget-object v12, v0, Lfh/j;->e:Ljava/util/ArrayList;

    invoke-static {v1, v12}, Landroidx/lifecycle/s;->r(Ljava/lang/String;Ljava/util/ArrayList;)V

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget-object v13, v0, Lfh/j;->g:Ljava/util/HashSet;

    invoke-virtual {v13}, Ljava/util/HashSet;->clear()V

    iget-object v11, v0, Lfh/j;->h:Ljava/util/HashSet;

    invoke-virtual {v11}, Ljava/util/HashSet;->clear()V

    iget-object v2, v0, Lfh/j;->i:Ljava/util/TreeMap;

    invoke-virtual {v2}, Ljava/util/TreeMap;->clear()V

    const/4 v4, 0x0

    :goto_33c
    invoke-virtual {v12}, Ljava/util/ArrayList;->size()I

    move-result v10

    if-ge v4, v10, :cond_9cc

    invoke-virtual {v12, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/String;

    const-string v9, "live"

    iget-object v8, v0, Lfh/j;->t:Ljava/util/ArrayList;

    const/16 v17, 0x6

    if-eqz v7, :cond_35a

    iget-object v6, v0, Lfh/j;->b:Ljava/util/TreeSet;

    invoke-virtual {v6, v10}, Ljava/util/TreeSet;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_35a

    :cond_358
    :goto_358
    const/4 v6, 0x1

    goto :goto_376

    :cond_35a
    invoke-virtual {v10}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_361

    goto :goto_358

    :cond_361
    if-eqz v7, :cond_375

    iget-object v6, v0, Lfh/j;->a:Ljava/util/TreeSet;

    invoke-virtual {v6, v10}, Ljava/util/TreeSet;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_375

    invoke-virtual {v8, v9}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_358

    invoke-virtual {v8, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_358

    :cond_375
    const/4 v6, 0x0

    :goto_376
    if-nez v6, :cond_394

    if-eqz v7, :cond_394

    const-string v3, "\u041f\u0440\u044f\u043c\u0430\u044f \u0442\u0440\u0430\u043d\u0441\u043b\u044f\u0446\u0438\u044f \u0438\u0437 "

    invoke-virtual {v10, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_38a

    const-string v3, "\u0422\u0440\u0430\u043d\u0441\u043b\u044f\u0446\u0438\u044f \u0438\u0437 "

    invoke-virtual {v10, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_394

    :cond_38a
    invoke-virtual {v8, v9}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_393

    invoke-virtual {v8, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_393
    const/4 v6, 0x1

    :cond_394
    if-nez v6, :cond_3a7

    if-eqz v7, :cond_3a7

    invoke-virtual {v12}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-le v3, v5, :cond_3a7

    const-string v3, "\u041f\u0440\u0435\u043c\u044c\u0435\u0440\u0430 \u0432 "

    invoke-virtual {v10, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_3a7

    const/4 v6, 0x1

    :cond_3a7
    if-nez v6, :cond_3db

    if-eqz v7, :cond_3db

    iget v3, v0, Lfh/j;->q:I

    if-nez v3, :cond_3db

    invoke-virtual {v10, v15}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_3db

    invoke-virtual {v10, v15}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_3ce

    invoke-virtual {v10, v15}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v3

    add-int/lit8 v3, v3, 0x6

    invoke-virtual {v10, v3}, Ljava/lang/String;->charAt(I)C

    move-result v3

    const-string v8, " .,-:!?\""

    invoke-virtual {v8, v3}, Ljava/lang/String;->indexOf(I)I

    move-result v3

    const/4 v8, -0x1

    if-eq v3, v8, :cond_3db

    :cond_3ce
    invoke-virtual {v0, v10}, Lfh/j;->b(Ljava/lang/String;)V

    iget v3, v0, Lfh/j;->q:I

    if-lez v3, :cond_3d9

    if-lez v4, :cond_3d9

    const/4 v3, 0x1

    goto :goto_3da

    :cond_3d9
    const/4 v3, 0x0

    :goto_3da
    move v6, v3

    :cond_3db
    iget-object v3, v0, Lfh/j;->j:Ljava/util/ArrayList;

    if-nez v6, :cond_4e6

    if-eqz v7, :cond_4e6

    iget v8, v0, Lfh/j;->q:I

    if-nez v8, :cond_4e6

    invoke-virtual {v10, v14}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v8

    if-eqz v8, :cond_4e6

    const/4 v8, 0x0

    invoke-static {v10, v3, v8}, Landroidx/lifecycle/s;->f(Ljava/lang/String;Ljava/util/List;Z)V

    const-string v8, "\u0441\u0435\u0440\u0438\u0438"

    invoke-virtual {v3, v8}, Ljava/util/ArrayList;->indexOf(Ljava/lang/Object;)I

    move-result v8

    if-lez v8, :cond_4e0

    add-int/lit8 v9, v8, -0x1

    invoke-virtual {v3, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v18

    move-object/from16 v5, v18

    check-cast v5, Ljava/lang/String;

    move/from16 v18, v6

    const-string v6, "\u044f"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_4c1

    const/4 v5, 0x1

    if-le v8, v5, :cond_4e2

    add-int/lit8 v8, v8, -0x2

    invoke-virtual {v3, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-static {v5}, Landroidx/lifecycle/s;->l(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_4e2

    iget v5, v0, Lfh/j;->o:I

    iput v5, v0, Lfh/j;->n:I

    invoke-virtual {v3, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    const/4 v8, 0x0

    invoke-static {v8, v5}, Landroidx/lifecycle/s;->t(ILjava/lang/String;)I

    move-result v5

    iput v5, v0, Lfh/j;->q:I

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v5

    const/4 v6, 0x6

    if-gt v5, v6, :cond_438

    :goto_434
    const/4 v5, 0x1

    const/4 v6, 0x1

    goto/16 :goto_4e9

    :cond_438
    const/4 v5, 0x0

    :goto_439
    if-ge v5, v6, :cond_447

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v8

    const/4 v9, 0x1

    sub-int/2addr v8, v9

    invoke-virtual {v3, v8}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    add-int/lit8 v5, v5, 0x1

    goto :goto_439

    :cond_447
    const/4 v9, 0x1

    if-eqz v3, :cond_4b4

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v5

    if-nez v5, :cond_451

    goto :goto_4b4

    :cond_451
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v5

    if-ne v5, v9, :cond_45f

    const/4 v8, 0x0

    invoke-virtual {v3, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    goto :goto_4b6

    :cond_45f
    const/4 v8, 0x0

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v5

    const/4 v9, 0x2

    if-ne v5, v9, :cond_489

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v8, 0x20

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const/4 v9, 0x1

    invoke-virtual {v3, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    goto :goto_4b6

    :cond_489
    new-instance v5, Ljava/lang/StringBuilder;

    const/16 v8, 0x32

    invoke-direct {v5, v8}, Ljava/lang/StringBuilder;-><init>(I)V

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v8

    const/4 v9, 0x0

    :goto_495
    if-ge v9, v8, :cond_4af

    invoke-virtual {v3, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v10

    add-int/lit8 v9, v9, 0x1

    check-cast v10, Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->length()I

    move-result v17

    if-lez v17, :cond_4aa

    const/16 v6, 0x20

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_4aa
    invoke-virtual {v5, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v6, 0x6

    goto :goto_495

    :cond_4af
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    goto :goto_4b6

    :cond_4b4
    :goto_4b4
    const-string v5, ""

    :goto_4b6
    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v12, v4, v10}, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    :goto_4bd
    move/from16 v6, v18

    const/4 v5, 0x0

    goto :goto_4e9

    :cond_4c1
    invoke-virtual {v3, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-static {v5}, Landroidx/lifecycle/s;->l(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_4e2

    iget v5, v0, Lfh/j;->o:I

    iput v5, v0, Lfh/j;->n:I

    invoke-virtual {v3, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    const/4 v8, 0x0

    invoke-static {v8, v5}, Landroidx/lifecycle/s;->t(ILjava/lang/String;)I

    move-result v5

    iput v5, v0, Lfh/j;->q:I

    goto/16 :goto_434

    :cond_4e0
    move/from16 v18, v6

    :cond_4e2
    move/from16 v6, v18

    const/4 v5, 0x1

    goto :goto_4e9

    :cond_4e6
    move/from16 v18, v6

    goto :goto_4bd

    :goto_4e9
    if-nez v6, :cond_52c

    if-eqz v7, :cond_52c

    const-string v8, " \u044d\u043f"

    invoke-virtual {v10, v8}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_52c

    invoke-static {v10, v3, v5}, Landroidx/lifecycle/s;->f(Ljava/lang/String;Ljava/util/List;Z)V

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v5

    add-int/lit8 v8, v5, -0x1

    if-lez v8, :cond_52b

    add-int/lit8 v5, v5, -0x2

    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    invoke-static {v9}, Landroidx/lifecycle/s;->l(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_52b

    const/4 v9, 0x1

    if-ne v8, v9, :cond_513

    const/4 v6, 0x1

    goto :goto_51a

    :cond_513
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-virtual {v11, v8}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    :goto_51a
    iget v8, v0, Lfh/j;->o:I

    iput v8, v0, Lfh/j;->n:I

    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    const/4 v8, 0x0

    invoke-static {v8, v5}, Landroidx/lifecycle/s;->t(ILjava/lang/String;)I

    move-result v5

    iput v5, v0, Lfh/j;->q:I

    :cond_52b
    const/4 v5, 0x1

    :cond_52c
    if-nez v6, :cond_56f

    if-eqz v7, :cond_56f

    const-string v8, " \u0441\u0435\u0437"

    invoke-virtual {v10, v8}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_56f

    invoke-static {v10, v3, v5}, Landroidx/lifecycle/s;->f(Ljava/lang/String;Ljava/util/List;Z)V

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v5

    add-int/lit8 v8, v5, -0x1

    if-lez v8, :cond_56e

    add-int/lit8 v5, v5, -0x2

    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    invoke-static {v9}, Landroidx/lifecycle/s;->l(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_56e

    const/4 v9, 0x1

    if-ne v8, v9, :cond_556

    const/4 v6, 0x1

    goto :goto_55d

    :cond_556
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-virtual {v11, v8}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    :goto_55d
    iget v8, v0, Lfh/j;->o:I

    iput v8, v0, Lfh/j;->n:I

    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    const/4 v8, 0x0

    invoke-static {v8, v5}, Landroidx/lifecycle/s;->t(ILjava/lang/String;)I

    move-result v5

    iput v5, v0, Lfh/j;->r:I

    :cond_56e
    const/4 v5, 0x1

    :cond_56f
    const-string v8, "\u0441"

    const-string v9, " \u0441"

    if-nez v6, :cond_627

    if-eqz v7, :cond_627

    move/from16 v18, v6

    iget v6, v0, Lfh/j;->q:I

    if-nez v6, :cond_622

    invoke-virtual {v10, v9}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_622

    invoke-static {v10, v3, v5}, Landroidx/lifecycle/s;->f(Ljava/lang/String;Ljava/util/List;Z)V

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v5

    add-int/lit8 v6, v5, -0x1

    if-lez v6, :cond_61f

    move/from16 v20, v5

    add-int/lit8 v5, v20, -0x2

    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v21

    check-cast v21, Ljava/lang/String;

    invoke-static/range {v21 .. v21}, Landroidx/lifecycle/s;->l(Ljava/lang/String;)Z

    move-result v21

    if-eqz v21, :cond_61f

    move/from16 v21, v7

    const/4 v7, 0x1

    if-ne v6, v7, :cond_5bb

    iget v6, v0, Lfh/j;->o:I

    iput v6, v0, Lfh/j;->n:I

    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    const/4 v6, 0x0

    invoke-static {v6, v5}, Landroidx/lifecycle/s;->t(ILjava/lang/String;)I

    move-result v5

    iput v5, v0, Lfh/j;->q:I

    move-object/from16 v22, v14

    const/4 v5, 0x1

    const/16 v18, 0x1

    goto/16 :goto_62a

    :cond_5bb
    const/4 v7, 0x4

    if-lt v6, v7, :cond_61c

    add-int/lit8 v7, v20, -0x3

    invoke-virtual {v3, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    move-object/from16 v22, v14

    const-string v14, "\u043d"

    invoke-virtual {v7, v14}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_61a

    add-int/lit8 v7, v20, -0x4

    invoke-virtual {v3, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    invoke-virtual {v7, v8}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_61a

    add-int/lit8 v7, v20, -0x5

    invoke-virtual {v3, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/lang/String;

    invoke-static {v14}, Landroidx/lifecycle/s;->l(Ljava/lang/String;)Z

    move-result v14

    if-eqz v14, :cond_61a

    invoke-virtual {v3, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    const/4 v14, 0x0

    invoke-static {v14, v7}, Landroidx/lifecycle/s;->t(ILjava/lang/String;)I

    move-result v7

    iput v7, v0, Lfh/j;->r:I

    iget v7, v0, Lfh/j;->o:I

    iput v7, v0, Lfh/j;->n:I

    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-static {v14, v5}, Landroidx/lifecycle/s;->t(ILjava/lang/String;)I

    move-result v5

    iput v5, v0, Lfh/j;->q:I

    const/4 v7, 0x4

    if-ne v6, v7, :cond_60e

    const/4 v5, 0x1

    goto :goto_60f

    :cond_60e
    const/4 v5, 0x0

    :goto_60f
    if-nez v5, :cond_618

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v11, v6}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    :cond_618
    move/from16 v18, v5

    :cond_61a
    :goto_61a
    const/4 v5, 0x1

    goto :goto_62a

    :cond_61c
    :goto_61c
    move-object/from16 v22, v14

    goto :goto_61a

    :cond_61f
    move/from16 v21, v7

    goto :goto_61c

    :cond_622
    :goto_622
    move/from16 v21, v7

    move-object/from16 v22, v14

    goto :goto_62a

    :cond_627
    move/from16 v18, v6

    goto :goto_622

    :goto_62a
    if-nez v18, :cond_66f

    if-eqz v21, :cond_66f

    iget v6, v0, Lfh/j;->r:I

    if-nez v6, :cond_66f

    const-string v6, "\u0421\u0435\u0437\u043e\u043d "

    invoke-virtual {v10, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_66f

    invoke-static {v10, v3, v5}, Landroidx/lifecycle/s;->f(Ljava/lang/String;Ljava/util/List;Z)V

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v5

    const/4 v6, 0x2

    if-lt v5, v6, :cond_66e

    const/4 v5, 0x1

    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    invoke-static {v6}, Landroidx/lifecycle/s;->l(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_66e

    iget v6, v0, Lfh/j;->o:I

    iput v6, v0, Lfh/j;->n:I

    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    const/4 v14, 0x0

    invoke-static {v14, v6}, Landroidx/lifecycle/s;->t(ILjava/lang/String;)I

    move-result v5

    iput v5, v0, Lfh/j;->r:I

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v5

    const/4 v6, 0x2

    if-ne v5, v6, :cond_66b

    const/4 v5, 0x1

    goto :goto_66c

    :cond_66b
    const/4 v5, 0x0

    :goto_66c
    move/from16 v18, v5

    :cond_66e
    const/4 v5, 0x1

    :cond_66f
    const-string v6, " \u0441\u0435\u0437\u043e\u043d"

    if-nez v18, :cond_6ab

    if-eqz v21, :cond_6ab

    iget v7, v0, Lfh/j;->r:I

    if-nez v7, :cond_6ab

    invoke-virtual {v10, v6}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_6ab

    invoke-static {v10, v3, v5}, Landroidx/lifecycle/s;->f(Ljava/lang/String;Ljava/util/List;Z)V

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v5

    const/4 v7, 0x2

    if-ne v5, v7, :cond_6aa

    const/4 v14, 0x0

    invoke-virtual {v3, v14}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-static {v5}, Landroidx/lifecycle/s;->l(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_6aa

    iget v5, v0, Lfh/j;->o:I

    iput v5, v0, Lfh/j;->n:I

    invoke-virtual {v3, v14}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-static {v14, v5}, Landroidx/lifecycle/s;->t(ILjava/lang/String;)I

    move-result v5

    iput v5, v0, Lfh/j;->r:I

    const/4 v5, 0x1

    const/16 v18, 0x1

    goto :goto_6ab

    :cond_6aa
    const/4 v5, 0x1

    :cond_6ab
    :goto_6ab
    if-nez v18, :cond_739

    if-eqz v21, :cond_739

    iget v7, v0, Lfh/j;->r:I

    if-nez v7, :cond_739

    invoke-virtual {v10, v9}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_739

    invoke-static {v10, v3, v5}, Landroidx/lifecycle/s;->f(Ljava/lang/String;Ljava/util/List;Z)V

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v5

    const/4 v7, 0x2

    const/4 v14, 0x0

    if-ne v5, v7, :cond_6e4

    invoke-virtual {v3, v14}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-static {v5}, Landroidx/lifecycle/s;->l(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_6e4

    iget v5, v0, Lfh/j;->o:I

    iput v5, v0, Lfh/j;->n:I

    invoke-static {v7, v3}, La9/b;->b(ILjava/util/ArrayList;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-static {v14, v5}, Landroidx/lifecycle/s;->t(ILjava/lang/String;)I

    move-result v5

    iput v5, v0, Lfh/j;->q:I

    :goto_6e0
    const/4 v5, 0x1

    const/16 v18, 0x1

    goto :goto_739

    :cond_6e4
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v5

    const/4 v7, 0x3

    if-ne v5, v7, :cond_738

    invoke-virtual {v3, v14}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-static {v5}, Landroidx/lifecycle/s;->l(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_738

    const/4 v9, 0x1

    invoke-virtual {v3, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-static {v5}, Landroidx/lifecycle/s;->l(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_738

    iget v5, v0, Lfh/j;->o:I

    iput v5, v0, Lfh/j;->n:I

    invoke-virtual {v3, v14}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-static {v14, v5}, Landroidx/lifecycle/s;->t(ILjava/lang/String;)I

    move-result v5

    iput v5, v0, Lfh/j;->q:I

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v14}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, "-"

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v9, 0x1

    invoke-virtual {v3, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    iput-object v5, v0, Lfh/j;->p:Ljava/lang/String;

    goto :goto_6e0

    :cond_738
    const/4 v5, 0x1

    :cond_739
    :goto_739
    if-nez v18, :cond_7b3

    if-eqz v21, :cond_7b3

    iget v7, v0, Lfh/j;->r:I

    if-nez v7, :cond_7b3

    invoke-virtual {v10, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_7b3

    invoke-static {v10, v3, v5}, Landroidx/lifecycle/s;->f(Ljava/lang/String;Ljava/util/List;Z)V

    const/4 v5, 0x0

    :goto_74b
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v6

    if-ge v5, v6, :cond_7b2

    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    if-lez v5, :cond_780

    const-string v7, "\u0441\u0435\u0437\u043e\u043d"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_780

    add-int/lit8 v7, v5, -0x1

    invoke-virtual {v3, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    invoke-static {v9}, Landroidx/lifecycle/s;->l(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_780

    iget v9, v0, Lfh/j;->o:I

    iput v9, v0, Lfh/j;->n:I

    invoke-virtual {v3, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    const/4 v14, 0x0

    invoke-static {v14, v7}, Landroidx/lifecycle/s;->t(ILjava/lang/String;)I

    move-result v7

    iput v7, v0, Lfh/j;->r:I

    :cond_780
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v7

    const/16 v19, 0x1

    add-int/lit8 v7, v7, -0x1

    if-ne v5, v7, :cond_7af

    invoke-virtual {v6, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_7af

    add-int/lit8 v6, v5, -0x1

    invoke-virtual {v3, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    invoke-static {v7}, Landroidx/lifecycle/s;->l(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_7af

    iget v7, v0, Lfh/j;->o:I

    iput v7, v0, Lfh/j;->n:I

    invoke-virtual {v3, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    const/4 v14, 0x0

    invoke-static {v14, v6}, Landroidx/lifecycle/s;->t(ILjava/lang/String;)I

    move-result v6

    iput v6, v0, Lfh/j;->q:I

    :cond_7af
    add-int/lit8 v5, v5, 0x1

    goto :goto_74b

    :cond_7b2
    const/4 v5, 0x1

    :cond_7b3
    if-nez v18, :cond_87b

    if-lez v4, :cond_87b

    invoke-virtual {v13}, Ljava/util/HashSet;->size()I

    move-result v6

    if-ge v6, v4, :cond_87b

    const-string v6, "- \""

    invoke-virtual {v10, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    const-string v7, "\""

    if-eqz v6, :cond_7eb

    invoke-virtual {v10, v7}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_7eb

    invoke-virtual {v10}, Ljava/lang/String;->length()I

    move-result v6

    const/16 v19, 0x1

    add-int/lit8 v6, v6, -0x1

    const/4 v7, 0x3

    invoke-virtual {v10, v7, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_87b

    iget v7, v0, Lfh/j;->o:I

    iput v7, v0, Lfh/j;->n:I

    iput-object v6, v0, Lfh/j;->p:Ljava/lang/String;

    goto :goto_829

    :cond_7eb
    const-string v6, "- \u00ab"

    invoke-virtual {v10, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    const-string v8, "\u00bb"

    if-eqz v6, :cond_819

    invoke-virtual {v10, v8}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_819

    invoke-virtual {v10}, Ljava/lang/String;->length()I

    move-result v6

    const/16 v19, 0x1

    add-int/lit8 v6, v6, -0x1

    const/4 v7, 0x3

    invoke-virtual {v10, v7, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_87b

    iget v7, v0, Lfh/j;->o:I

    iput v7, v0, Lfh/j;->n:I

    iput-object v6, v0, Lfh/j;->p:Ljava/lang/String;

    goto :goto_829

    :cond_819
    invoke-virtual {v10}, Ljava/lang/String;->length()I

    move-result v6

    const/4 v9, 0x1

    if-ne v6, v9, :cond_82c

    const/4 v14, 0x0

    invoke-virtual {v10, v14}, Ljava/lang/String;->charAt(I)C

    move-result v6

    const/16 v14, 0x22

    if-ne v6, v14, :cond_82c

    :goto_829
    const/16 v18, 0x1

    goto :goto_87b

    :cond_82c
    invoke-virtual {v10, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_852

    invoke-virtual {v10, v7}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_852

    invoke-virtual {v10}, Ljava/lang/String;->length()I

    move-result v6

    sub-int/2addr v6, v9

    invoke-virtual {v10, v9, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_87b

    iget v7, v0, Lfh/j;->o:I

    iput v7, v0, Lfh/j;->n:I

    iput-object v6, v0, Lfh/j;->p:Ljava/lang/String;

    goto :goto_829

    :cond_852
    const-string v6, "\u00ab"

    invoke-virtual {v10, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_87b

    invoke-virtual {v10, v8}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_87b

    invoke-virtual {v10}, Ljava/lang/String;->length()I

    move-result v6

    const/4 v9, 0x1

    sub-int/2addr v6, v9

    invoke-virtual {v10, v9, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_87b

    iget v7, v0, Lfh/j;->o:I

    iput v7, v0, Lfh/j;->n:I

    iput-object v6, v0, Lfh/j;->p:Ljava/lang/String;

    goto :goto_829

    :cond_87b
    :goto_87b
    if-nez v18, :cond_927

    iget v6, v0, Lfh/j;->q:I

    if-nez v6, :cond_927

    iget v6, v0, Lfh/j;->r:I

    if-nez v6, :cond_927

    invoke-virtual {v10}, Ljava/lang/String;->length()I

    move-result v6

    const/4 v9, 0x1

    sub-int/2addr v6, v9

    invoke-virtual {v10, v6}, Ljava/lang/String;->charAt(I)C

    move-result v6

    invoke-static {v6}, Landroidx/lifecycle/s;->m(C)Z

    move-result v6

    if-eqz v6, :cond_927

    invoke-static {v10, v3, v5}, Landroidx/lifecycle/s;->f(Ljava/lang/String;Ljava/util/List;Z)V

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v5

    sub-int/2addr v5, v9

    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v6

    const-string v7, "/"

    const/4 v8, 0x2

    if-lt v6, v8, :cond_92e

    const/4 v14, 0x0

    invoke-virtual {v5, v14}, Ljava/lang/String;->charAt(I)C

    move-result v6

    invoke-static {v6}, Ljava/lang/Character;->toLowerCase(C)C

    move-result v6

    const/16 v8, 0x65

    if-ne v6, v8, :cond_92e

    invoke-virtual {v5, v9}, Ljava/lang/String;->charAt(I)C

    move-result v6

    invoke-static {v6}, Landroidx/lifecycle/s;->m(C)Z

    move-result v6

    if-eqz v6, :cond_92e

    invoke-virtual {v5, v7}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_8d6

    invoke-virtual {v5, v7}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v6

    invoke-virtual {v5, v9, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    invoke-static {v14, v5}, Landroidx/lifecycle/s;->t(ILjava/lang/String;)I

    move-result v5

    goto :goto_8de

    :cond_8d6
    invoke-virtual {v5, v9}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v5

    invoke-static {v14, v5}, Landroidx/lifecycle/s;->t(ILjava/lang/String;)I

    move-result v5

    :goto_8de
    iput v5, v0, Lfh/j;->q:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v2, v5, v1}, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v5

    const/4 v6, 0x3

    if-lt v5, v6, :cond_927

    const/4 v7, 0x2

    invoke-static {v7, v3}, La9/b;->b(ILjava/util/ArrayList;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v5

    if-lt v5, v7, :cond_927

    invoke-virtual {v3, v14}, Ljava/lang/String;->charAt(I)C

    move-result v5

    invoke-static {v5}, Ljava/lang/Character;->toLowerCase(C)C

    move-result v5

    const/16 v8, 0x73

    if-ne v5, v8, :cond_927

    const/4 v9, 0x1

    invoke-virtual {v3, v9}, Ljava/lang/String;->charAt(I)C

    move-result v5

    invoke-static {v5}, Landroidx/lifecycle/s;->m(C)Z

    move-result v5

    if-eqz v5, :cond_927

    invoke-virtual {v3, v9}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    invoke-static {v14, v3}, Landroidx/lifecycle/s;->t(ILjava/lang/String;)I

    move-result v3

    iput v3, v0, Lfh/j;->r:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v2, v3, v5}, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_927
    const/16 v5, 0x2f

    const/4 v8, 0x4

    :goto_92a
    const/16 v9, 0x73

    goto/16 :goto_9b7

    :cond_92e
    const/4 v6, 0x3

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v3

    const/4 v8, 0x4

    if-lt v3, v8, :cond_9b3

    const/4 v14, 0x0

    invoke-virtual {v5, v14}, Ljava/lang/String;->charAt(I)C

    move-result v3

    invoke-static {v3}, Ljava/lang/Character;->toLowerCase(C)C

    move-result v3

    const/16 v9, 0x73

    if-ne v3, v9, :cond_970

    const/4 v3, 0x1

    invoke-virtual {v5, v3}, Ljava/lang/String;->charAt(I)C

    move-result v10

    invoke-static {v10}, Landroidx/lifecycle/s;->m(C)Z

    move-result v10

    if-eqz v10, :cond_970

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v10

    sub-int/2addr v10, v3

    invoke-virtual {v5, v10}, Ljava/lang/String;->charAt(I)C

    move-result v3

    invoke-static {v3}, Landroidx/lifecycle/s;->m(C)Z

    move-result v3

    if-eqz v3, :cond_970

    const-string v3, "e"

    invoke-virtual {v5, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_96d

    const-string v3, "E"

    invoke-virtual {v5, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_970

    :cond_96d
    const/16 v3, 0x65

    goto :goto_973

    :cond_970
    const/16 v5, 0x2f

    goto :goto_9b7

    :goto_973
    invoke-virtual {v5, v3}, Ljava/lang/String;->indexOf(I)I

    move-result v10

    const/16 v14, 0x45

    invoke-virtual {v5, v14}, Ljava/lang/String;->indexOf(I)I

    move-result v14

    invoke-static {v10, v14}, Ljava/lang/Math;->max(II)I

    move-result v10

    const/4 v14, 0x1

    invoke-virtual {v5, v14, v10}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    const/4 v6, 0x0

    invoke-static {v6, v3}, Landroidx/lifecycle/s;->t(ILjava/lang/String;)I

    move-result v3

    iput v3, v0, Lfh/j;->r:I

    add-int/2addr v10, v14

    invoke-virtual {v5, v10}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3, v7}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_9a3

    const/16 v5, 0x2f

    invoke-virtual {v3, v5}, Ljava/lang/String;->indexOf(I)I

    move-result v7

    invoke-virtual {v3, v6, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    goto :goto_9a5

    :cond_9a3
    const/16 v5, 0x2f

    :goto_9a5
    invoke-static {v6, v3}, Landroidx/lifecycle/s;->t(ILjava/lang/String;)I

    move-result v3

    iput v3, v0, Lfh/j;->q:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3, v1}, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_9b7

    :cond_9b3
    const/16 v5, 0x2f

    goto/16 :goto_92a

    :goto_9b7
    if-eqz v18, :cond_9c0

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v13, v3}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    :cond_9c0
    add-int/lit8 v4, v4, 0x1

    move/from16 v7, v21

    move-object/from16 v14, v22

    const/4 v3, 0x0

    const/4 v5, 0x1

    const/4 v6, 0x6

    const/4 v9, 0x3

    goto/16 :goto_33c

    :cond_9cc
    invoke-virtual {v11}, Ljava/util/HashSet;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_a06

    invoke-virtual {v11}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_9d6
    :goto_9d6
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_a06

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v4

    invoke-virtual {v12, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    const/16 v5, 0x2c

    invoke-virtual {v4, v5}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v6

    const/4 v8, -0x1

    if-eq v6, v8, :cond_9d6

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    const/4 v14, 0x0

    invoke-virtual {v4, v14, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v12, v3, v4}, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    goto :goto_9d6

    :cond_a06
    invoke-virtual {v2}, Ljava/util/TreeMap;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_a0e
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_a4f

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    const/4 v4, 0x0

    :goto_a2f
    if-ge v4, v2, :cond_a0e

    invoke-virtual {v12, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    const/16 v6, 0x20

    invoke-virtual {v5, v6}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v7

    const/4 v8, -0x1

    if-eq v7, v8, :cond_a4c

    const/4 v14, 0x0

    invoke-virtual {v5, v14, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v12, v3, v5}, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    :cond_a4c
    add-int/lit8 v4, v4, 0x1

    goto :goto_a2f

    :cond_a4f
    iget-object v1, v0, Lfh/j;->f:Ljava/lang/StringBuilder;

    if-nez v1, :cond_a5f

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/util/ArrayList;->size()I

    move-result v2

    mul-int/lit8 v2, v2, 0xa

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(I)V

    goto :goto_a67

    :cond_a5f
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result v2

    const/4 v14, 0x0

    invoke-virtual {v1, v14, v2}, Ljava/lang/StringBuilder;->delete(II)Ljava/lang/StringBuilder;

    :goto_a67
    const/4 v2, 0x0

    :goto_a68
    invoke-virtual {v12}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge v2, v3, :cond_a92

    if-eqz v13, :cond_a7b

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v13, v3}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_a7b

    goto :goto_a8f

    :cond_a7b
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result v3

    if-eqz v3, :cond_a86

    const-string v3, ". "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_a86
    invoke-interface {v12, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :goto_a8f
    add-int/lit8 v2, v2, 0x1

    goto :goto_a68

    :cond_a92
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lfh/j;->m:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    const-string v2, " "

    if-nez v1, :cond_b32

    iget-object v1, v0, Lfh/j;->m:Ljava/lang/String;

    const/4 v14, 0x0

    invoke-virtual {v1, v14}, Ljava/lang/String;->charAt(I)C

    move-result v1

    const/16 v14, 0x22

    if-ne v1, v14, :cond_b32

    iget-object v1, v0, Lfh/j;->m:Ljava/lang/String;

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_aaf
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v5

    if-ge v3, v5, :cond_ac2

    invoke-virtual {v1, v3}, Ljava/lang/String;->charAt(I)C

    move-result v5

    if-ne v5, v14, :cond_abd

    add-int/lit8 v4, v4, 0x1

    :cond_abd
    add-int/lit8 v3, v3, 0x1

    const/16 v14, 0x22

    goto :goto_aaf

    :cond_ac2
    const/4 v7, 0x2

    if-ne v4, v7, :cond_b32

    iget-object v1, v0, Lfh/j;->m:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v3

    const/4 v9, 0x1

    sub-int/2addr v3, v9

    invoke-virtual {v1, v3}, Ljava/lang/String;->charAt(I)C

    move-result v1

    const/16 v14, 0x22

    if-ne v1, v14, :cond_ae7

    iget-object v1, v0, Lfh/j;->m:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v3

    sub-int/2addr v3, v9

    invoke-virtual {v1, v9, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lfh/j;->m:Ljava/lang/String;

    goto :goto_b32

    :cond_ae7
    iget-object v1, v0, Lfh/j;->m:Ljava/lang/String;

    invoke-virtual {v1, v14, v9}, Ljava/lang/String;->indexOf(II)I

    move-result v1

    const/4 v8, -0x1

    if-eq v1, v8, :cond_b32

    iget-object v3, v0, Lfh/j;->m:Ljava/lang/String;

    invoke-virtual {v3, v9, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    iget-object v4, v0, Lfh/j;->m:Ljava/lang/String;

    add-int/2addr v1, v9

    invoke-virtual {v4, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_b1d

    invoke-static {v3, v2}, Landroidx/appcompat/app/t;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lfh/j;->m:Ljava/lang/String;

    goto :goto_b32

    :cond_b1d
    invoke-static {v3}, Landroidx/appcompat/app/q;->d(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lfh/j;->m:Ljava/lang/String;

    :cond_b32
    :goto_b32
    iget-object v1, v0, Lfh/j;->m:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_bc9

    iget-object v1, v0, Lfh/j;->m:Ljava/lang/String;

    const/4 v14, 0x0

    invoke-virtual {v1, v14}, Ljava/lang/String;->charAt(I)C

    move-result v1

    const/16 v3, 0xab

    if-ne v1, v3, :cond_bc9

    iget-object v1, v0, Lfh/j;->m:Ljava/lang/String;

    const/4 v4, 0x0

    const/4 v5, 0x0

    :goto_b49
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v6

    if-ge v4, v6, :cond_b5a

    invoke-virtual {v1, v4}, Ljava/lang/String;->charAt(I)C

    move-result v6

    if-ne v6, v3, :cond_b57

    add-int/lit8 v5, v5, 0x1

    :cond_b57
    add-int/lit8 v4, v4, 0x1

    goto :goto_b49

    :cond_b5a
    const/4 v9, 0x1

    if-ne v5, v9, :cond_bc9

    iget-object v1, v0, Lfh/j;->m:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v3

    sub-int/2addr v3, v9

    invoke-virtual {v1, v3}, Ljava/lang/String;->charAt(I)C

    move-result v1

    const/16 v3, 0xbb

    if-ne v1, v3, :cond_b7e

    iget-object v1, v0, Lfh/j;->m:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    sub-int/2addr v2, v9

    invoke-virtual {v1, v9, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lfh/j;->m:Ljava/lang/String;

    goto :goto_bc9

    :cond_b7e
    iget-object v1, v0, Lfh/j;->m:Ljava/lang/String;

    invoke-virtual {v1, v3, v9}, Ljava/lang/String;->indexOf(II)I

    move-result v1

    const/4 v8, -0x1

    if-eq v1, v8, :cond_bc9

    iget-object v3, v0, Lfh/j;->m:Ljava/lang/String;

    invoke-virtual {v3, v9, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    iget-object v4, v0, Lfh/j;->m:Ljava/lang/String;

    add-int/2addr v1, v9

    invoke-virtual {v4, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_bb4

    invoke-static {v3, v2}, Landroidx/appcompat/app/t;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lfh/j;->m:Ljava/lang/String;

    goto :goto_bc9

    :cond_bb4
    invoke-static {v3}, Landroidx/appcompat/app/q;->d(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lfh/j;->m:Ljava/lang/String;

    :cond_bc9
    :goto_bc9
    iget-object v1, v0, Lfh/j;->m:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_bf6

    iget-object v1, v0, Lfh/j;->m:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    const/16 v19, 0x1

    add-int/lit8 v2, v2, -0x1

    invoke-virtual {v1, v2}, Ljava/lang/String;->charAt(I)C

    move-result v1

    const/16 v2, 0x2d

    if-ne v1, v2, :cond_bf6

    iget-object v1, v0, Lfh/j;->m:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    const/4 v14, 0x0

    invoke-virtual {v1, v14, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lfh/j;->m:Ljava/lang/String;

    :cond_bf6
    :goto_bf6
    iget-object v1, v0, Lfh/j;->m:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_c24

    iget-object v1, v0, Lfh/j;->m:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    const/16 v19, 0x1

    add-int/lit8 v2, v2, -0x1

    invoke-virtual {v1, v2}, Ljava/lang/String;->charAt(I)C

    move-result v1

    const/16 v2, 0x2e

    if-ne v1, v2, :cond_c24

    iget-object v1, v0, Lfh/j;->m:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v3

    add-int/lit8 v3, v3, -0x1

    const/4 v14, 0x0

    invoke-virtual {v1, v14, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lfh/j;->m:Ljava/lang/String;

    goto :goto_bf6

    :cond_c24
    iget-object v1, v0, Lfh/j;->m:Ljava/lang/String;

    iget-object v2, v0, Lfh/j;->p:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_c31

    const/4 v1, 0x0

    iput-object v1, v0, Lfh/j;->p:Ljava/lang/String;

    :cond_c31
    return-void
.end method

.method public final b(Ljava/lang/String;)V
    .registers 10

    const/16 v0, 0x22

    invoke-virtual {p1, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    invoke-virtual {p1, v0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v0

    const/16 v2, 0x39

    const/16 v3, 0x30

    const/4 v4, 0x0

    const/4 v5, 0x1

    const/4 v6, -0x1

    if-eq v1, v6, :cond_23

    if-eq v0, v6, :cond_23

    if-ge v1, v0, :cond_23

    iget v6, p0, Lfh/j;->o:I

    iput v6, p0, Lfh/j;->n:I

    add-int/2addr v1, v5

    invoke-virtual {p1, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lfh/j;->p:Ljava/lang/String;

    goto :goto_2d

    :cond_23
    invoke-virtual {p1, v4}, Ljava/lang/String;->charAt(I)C

    move-result v0

    if-lt v0, v3, :cond_2b

    if-le v0, v2, :cond_2d

    :cond_2b
    iput-object p1, p0, Lfh/j;->p:Ljava/lang/String;

    :cond_2d
    :goto_2d
    iget-boolean v0, p0, Lfh/j;->k:Z

    if-eqz v0, :cond_a6

    const-string v0, " \u0441\u0435\u0440\u0438\u044f"

    invoke-virtual {p1, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p1, v4, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    const-string v1, "-\u044f"

    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    const/4 v6, 0x2

    if-eqz v1, :cond_49

    invoke-static {v6, v4, v0}, Landroidx/appcompat/widget/z;->d(IILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_6f

    :cond_49
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-le v1, v6, :cond_6f

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    sub-int/2addr v1, v5

    invoke-virtual {v0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v1

    const/16 v7, 0x44f

    if-ne v1, v7, :cond_6f

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    sub-int/2addr v1, v6

    invoke-virtual {v0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v1

    invoke-static {v1}, Landroidx/lifecycle/s;->m(C)Z

    move-result v1

    if-eqz v1, :cond_6f

    invoke-static {v5, v4, v0}, Landroidx/appcompat/widget/z;->d(IILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :cond_6f
    :goto_6f
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_a6

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    sub-int/2addr v1, v5

    invoke-virtual {v0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v1

    invoke-static {v1}, Landroidx/lifecycle/s;->m(C)Z

    move-result v1

    if-eqz v1, :cond_a6

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    sub-int/2addr v1, v5

    :goto_89
    if-ltz v1, :cond_97

    invoke-virtual {v0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v6

    if-lt v6, v3, :cond_97

    if-le v6, v2, :cond_94

    goto :goto_97

    :cond_94
    add-int/lit8 v1, v1, -0x1

    goto :goto_89

    :cond_97
    :goto_97
    iget v2, p0, Lfh/j;->o:I

    iput v2, p0, Lfh/j;->n:I

    add-int/2addr v1, v5

    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Landroidx/lifecycle/s;->t(ILjava/lang/String;)I

    move-result v0

    iput v0, p0, Lfh/j;->q:I

    :cond_a6
    iget-object v0, p0, Lfh/j;->p:Ljava/lang/String;

    if-nez v0, :cond_d1

    const/16 v0, 0x2d

    invoke-virtual {p1, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    if-lez v1, :cond_d1

    iget-object v1, p0, Lfh/j;->j:Ljava/util/ArrayList;

    invoke-static {p1, v0, v1}, Landroidx/lifecycle/s;->p(Ljava/lang/String;CLjava/util/ArrayList;)Ljava/util/List;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result p1

    if-lt p1, v5, :cond_d1

    invoke-static {v5, v1}, La9/b;->b(ILjava/util/ArrayList;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    const-string v0, " "

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_d1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lfh/j;->p:Ljava/lang/String;

    :cond_d1
    return-void
.end method

.method public final c(Lfg/c;I)V
    .registers 7

    const/4 v0, 0x0

    iput v0, p0, Lfh/j;->n:I

    const/4 v1, 0x2

    const/4 v2, 0x1

    if-eq p2, v2, :cond_10

    if-eq p2, v1, :cond_10

    const/4 v1, 0x4

    if-eq p2, v1, :cond_10

    const/4 v1, 0x5

    if-eq p2, v1, :cond_10

    const/4 v1, 0x3

    :cond_10
    iput v1, p0, Lfh/j;->o:I

    iput v0, p0, Lfh/j;->s:I

    iput v0, p0, Lfh/j;->u:I

    invoke-static {p1}, Landroidx/mediarouter/media/x;->e(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_34

    iget-object p2, p1, Lfg/c;->a:Ljava/lang/String;

    iput-object p2, p0, Lfh/j;->m:Ljava/lang/String;

    iget-object p2, p1, Lfg/c;->l:Ljava/lang/String;

    iput-object p2, p0, Lfh/j;->p:Ljava/lang/String;

    iget p2, p1, Lfg/c;->k:I

    iput p2, p0, Lfh/j;->q:I

    iget p2, p1, Lfg/c;->j:I

    iput p2, p0, Lfh/j;->r:I

    iget p2, p1, Lfg/c;->o:I

    iput p2, p0, Lfh/j;->s:I

    iget p2, p1, Lfg/c;->f:I

    iput p2, p0, Lfh/j;->u:I

    :cond_34
    iget-object p2, p0, Lfh/j;->t:Ljava/util/ArrayList;

    invoke-virtual {p2}, Ljava/util/ArrayList;->clear()V

    :try_start_39
    invoke-virtual {p0}, Lfh/j;->a()V
    :try_end_3c
    .catch Ljava/lang/Exception; {:try_start_39 .. :try_end_3c} :catch_3d

    goto :goto_41

    :catch_3d
    move-exception v1

    invoke-static {v1}, Log/b0;->b(Ljava/lang/Exception;)V

    :goto_41
    iget-boolean v1, p0, Lfh/j;->l:Z

    invoke-static {p1}, Landroidx/mediarouter/media/x;->e(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_cb

    if-eqz v1, :cond_5a

    iget-object v1, p0, Lfh/j;->m:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_56

    iget-object v1, p1, Lfg/c;->a:Ljava/lang/String;

    goto :goto_58

    :cond_56
    iget-object v1, p0, Lfh/j;->m:Ljava/lang/String;

    :goto_58
    iput-object v1, p1, Lfg/c;->a:Ljava/lang/String;

    :cond_5a
    iget v1, p0, Lfh/j;->r:I

    iput v1, p1, Lfg/c;->j:I

    iget v1, p0, Lfh/j;->q:I

    iput v1, p1, Lfg/c;->k:I

    iget-object v1, p0, Lfh/j;->p:Ljava/lang/String;

    iput-object v1, p1, Lfg/c;->l:Ljava/lang/String;

    iget v1, p0, Lfh/j;->s:I

    iput v1, p1, Lfg/c;->o:I

    iget v1, p0, Lfh/j;->u:I

    if-eqz v1, :cond_70

    iput v1, p1, Lfg/c;->f:I

    :cond_70
    iget v1, p0, Lfh/j;->n:I

    if-eqz v1, :cond_ac

    sget-object v2, Log/k;->a:Lcc/n;

    invoke-static {}, Lvh/z;->c()Z

    move-result v2

    if-eqz v2, :cond_8f

    sget-object v2, Log/k;->c:Lcc/n;

    invoke-virtual {v2}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    goto :goto_a1

    :cond_8f
    sget-object v2, Log/k;->b:Lcc/n;

    invoke-virtual {v2}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    :goto_a1
    if-eqz v1, :cond_ac

    invoke-virtual {p2, v1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_ac

    invoke-virtual {p2, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_ac
    invoke-virtual {p2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_cb

    invoke-virtual {p1}, Lfg/c;->g()Ljava/util/List;

    move-result-object v1

    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result v2

    :goto_ba
    if-ge v0, v2, :cond_c9

    invoke-virtual {p2, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    add-int/lit8 v0, v0, 0x1

    check-cast v3, Ljava/lang/String;

    invoke-static {v3, v1}, Lfg/c;->a(Ljava/lang/String;Ljava/util/List;)Ljava/util/List;

    move-result-object v1

    goto :goto_ba

    :cond_c9
    iput-object v1, p1, Lfg/c;->c:Ljava/util/List;

    :cond_cb
    return-void
.end method
