###### Class kg.v0 (kg.v0)
.class public final Lkg/v0;
.super Ljava/lang/Object;


# static fields
.field public static a:Lfh/e;

.field public static b:Lah/e;

.field public static c:Lpc/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lpc/a<",
            "+",
            "Lkg/z0;",
            ">;"
        }
    .end annotation
.end field

.field public static d:Lwh/n0;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lah/e;

    const/4 v1, 0x7

    invoke-direct {v0, v1}, Lah/e;-><init>(I)V

    sput-object v0, Lkg/v0;->c:Lpc/a;

    return-void
.end method

.method public static a(Ljava/util/List;)Ljava/lang/String;
    .registers 9

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    const/16 v1, 0xa

    if-le v0, v1, :cond_17

    move-object v2, p0

    check-cast v2, Ljava/lang/Iterable;

    const/4 v6, 0x0

    const/16 v7, 0x3e

    const-string v3, "; "

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-static/range {v2 .. v7}, Ldc/s;->h0(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/String;Lpc/l;I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_17
    move-object v0, p0

    check-cast v0, Ljava/lang/Iterable;

    const/4 v4, 0x0

    const/16 v5, 0x3e

    const-string v1, "\n"

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-static/range {v0 .. v5}, Ldc/s;->h0(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/String;Lpc/l;I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static b(Lkg/k;Lkg/z0;)Z
    .registers 3

    sget-object v0, Lkg/v0$a;->h:Ldc/v;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v0, p1, Lkg/z0;->h:Lkg/g3;

    if-eqz v0, :cond_13

    sget-object v0, Lkg/v0$a;->f:Ldc/u;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, Lkg/v0$a;->g:Ldc/u;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :cond_13
    iget-boolean v0, p1, Lkg/z0;->u:Z

    if-eqz v0, :cond_1c

    iget-boolean v0, p0, Lkg/k;->e:Z

    if-nez v0, :cond_1c

    goto :goto_24

    :cond_1c
    iget-boolean v0, p1, Lkg/z0;->t:Z

    if-eqz v0, :cond_26

    iget-boolean v0, p0, Lkg/k;->d:Z

    if-eqz v0, :cond_26

    :goto_24
    const/4 p0, 0x0

    return p0

    :cond_26
    iget-object p1, p1, Lkg/z0;->m:Lpc/l;

    invoke-interface {p1, p0}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public static c(Lkg/k;)Ljava/util/Map;
    .registers 10

    const-string v0, "playerActions"

    if-eqz p0, :cond_11

    iget-object v1, p0, Lkg/k;->l:Lag/z;

    if-eqz v1, :cond_11

    invoke-virtual {v1, v0}, Lag/z;->d(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_11

    check-cast v1, Ljava/util/Map;

    return-object v1

    :cond_11
    sget-object v1, Lkg/e3;->h:Lkg/e3;

    iget-object v2, v1, Lkg/e3;->a:Ljava/lang/String;

    invoke-virtual {v1}, Lkg/e3;->k()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Ljava/util/Collections;->singletonMap(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map;

    move-result-object v1

    sget-object v2, Lkg/e3;->f:Lkg/e3$a;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v2, Lkg/e3;->g:Lcc/n;

    invoke-virtual {v2}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [Lkg/e3;

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    array-length v4, v2

    const/4 v5, 0x0

    const/4 v6, 0x0

    :goto_32
    if-ge v6, v4, :cond_40

    aget-object v7, v2, v6

    sget-object v8, Lkg/e3;->h:Lkg/e3;

    if-eq v7, v8, :cond_3d

    invoke-virtual {v3, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_3d
    add-int/lit8 v6, v6, 0x1

    goto :goto_32

    :cond_40
    new-instance v2, Ljava/util/ArrayList;

    invoke-static {v3}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v4

    invoke-direct {v2, v4}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v4

    :goto_4d
    if-ge v5, v4, :cond_61

    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    add-int/lit8 v5, v5, 0x1

    check-cast v6, Lkg/e3;

    iget-object v7, v6, Lkg/e3;->a:Ljava/lang/String;

    invoke-virtual {v6}, Lkg/e3;->k()Ljava/lang/String;

    move-result-object v6

    invoke-static {v7, v6, v2}, Landroidx/appcompat/view/menu/r;->i(Ljava/lang/String;Ljava/lang/String;Ljava/util/ArrayList;)V

    goto :goto_4d

    :cond_61
    new-instance v3, Lkg/v0$b;

    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    invoke-static {v2, v3}, Ldc/s;->r0(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object v2

    check-cast v2, Ljava/lang/Iterable;

    invoke-static {v2}, Ldc/b0;->n(Ljava/lang/Iterable;)Ljava/util/Map;

    move-result-object v2

    invoke-static {v1, v2}, Ldc/b0;->i(Ljava/util/Map;Ljava/util/Map;)Ljava/util/LinkedHashMap;

    move-result-object v1

    if-eqz p0, :cond_7d

    iget-object p0, p0, Lkg/k;->l:Lag/z;

    if-eqz p0, :cond_7d

    invoke-virtual {p0, v0, v1}, Lag/z;->i(Ljava/lang/Object;Ljava/lang/Object;)V

    :cond_7d
    return-object v1
.end method

.method public static d(Lkg/k;Lkg/z0;Lsh/h;)Z
    .registers 5

    iget-object v0, p0, Lkg/k;->b:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_a

    const/4 p0, 0x0

    return p0

    :cond_a
    invoke-static {v0}, Ldc/s;->i0(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lkg/z0;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    invoke-static {p0, v1, p1, p2}, Lkg/v0;->e(Lkg/k;Lkg/z0;Lkg/z0;Lsh/h;)V

    const/4 p0, 0x1

    return p0
.end method

.method public static e(Lkg/k;Lkg/z0;Lkg/z0;Lsh/h;)V
    .registers 35

    move-object/from16 v1, p0

    move-object/from16 v3, p1

    move-object/from16 v4, p2

    const/4 v7, 0x0

    iput-object v7, v1, Lkg/k;->j:Lpc/a;

    invoke-static/range {p0 .. p1}, Lkg/v0;->b(Lkg/k;Lkg/z0;)Z

    move-result v0

    iget-object v2, v3, Lkg/z0;->n:Ljava/util/List;

    if-nez v0, :cond_13

    goto/16 :goto_b3c

    :cond_13
    move-object v0, v2

    check-cast v0, Ljava/util/Collection;

    if-eqz v0, :cond_b3c

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_20

    goto/16 :goto_b3c

    :cond_20
    if-eqz p3, :cond_27

    invoke-virtual/range {p3 .. p3}, Lsh/h;->e()V

    sget-object v0, Lcc/r;->a:Lcc/r;

    :cond_27
    if-nez p3, :cond_31

    new-instance v0, Lsh/h;

    const/4 v5, 0x7

    invoke-direct {v0, v7, v7, v5}, Lsh/h;-><init>(Ljava/lang/String;Lpc/a;I)V

    move-object v8, v0

    goto :goto_33

    :cond_31
    move-object/from16 v8, p3

    :goto_33
    iget-object v0, v3, Lkg/z0;->b:Lpc/l;

    const/4 v5, 0x1

    const/4 v6, 0x0

    if-eqz v0, :cond_68

    invoke-interface {v0, v1}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    if-eqz v0, :cond_68

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v9

    if-lez v9, :cond_69

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v6}, Ljava/lang/String;->charAt(I)C

    move-result v10

    invoke-static {v10}, Ljava/lang/Character;->isLowerCase(C)Z

    move-result v11

    if-eqz v11, :cond_5f

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v11

    invoke-static {v10, v11}, La4/c;->q(CLjava/util/Locale;)Ljava/lang/String;

    move-result-object v10

    goto :goto_63

    :cond_5f
    invoke-static {v10}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v10

    :goto_63
    invoke-static {v9, v10, v0, v5}, La0/g;->e(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    goto :goto_69

    :cond_68
    move-object v0, v7

    :cond_69
    :goto_69
    iput-object v0, v8, Lsh/h;->a:Ljava/lang/String;

    new-instance v0, Lkg/e0;

    invoke-direct {v0, v1, v3, v8, v5}, Lkg/e0;-><init>(Lkg/k;Lkg/z0;Lsh/h;I)V

    iput-object v0, v8, Lsh/h;->n:Lpc/a;

    iget-object v0, v1, Lkg/k;->k:Lkg/z0;

    if-eqz v0, :cond_8b

    new-instance v9, Lkg/f0;

    invoke-direct {v9, v1, v0}, Lkg/f0;-><init>(Lkg/k;Lkg/z0;)V

    new-instance v0, Lgg/a;

    const/16 v10, 0x45

    invoke-direct {v0, v10}, Lgg/a;-><init>(I)V

    new-instance v10, Lcc/j;

    invoke-direct {v10, v0, v9}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    iput-object v10, v8, Lsh/h;->k:Lcc/j;

    sget-object v0, Lcc/r;->a:Lcc/r;

    :cond_8b
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iget-object v9, v3, Lkg/z0;->d:Lpc/l;

    if-eqz v9, :cond_9f

    invoke-interface {v9, v1}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/CharSequence;

    if-eqz v9, :cond_9f

    invoke-virtual {v0, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_9f
    iget-object v9, v3, Lkg/z0;->l:Lpc/l;

    if-eqz v9, :cond_c3

    invoke-interface {v9, v1}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/util/List;

    if-eqz v9, :cond_c3

    check-cast v9, Ljava/lang/Iterable;

    invoke-interface {v9}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :goto_b1
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_c1

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/String;

    invoke-virtual {v0, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_b1

    :cond_c1
    sget-object v9, Lcc/r;->a:Lcc/r;

    :cond_c3
    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v9

    const/4 v10, 0x2

    if-nez v9, :cond_f1

    new-instance v9, Ljava/util/ArrayList;

    invoke-static {v0}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v11

    invoke-direct {v9, v11}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v11

    const/4 v12, 0x0

    :goto_d8
    if-ge v12, v11, :cond_ea

    invoke-virtual {v0, v12}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v13

    add-int/lit8 v12, v12, 0x1

    check-cast v13, Ljava/lang/CharSequence;

    invoke-virtual {v13}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v9, v13}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_d8

    :cond_ea
    invoke-static {v9}, Lkg/v0;->a(Ljava/util/List;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v8, v0, v7, v10}, Lsh/h;->h(Lsh/h;Ljava/lang/String;Ljava/lang/Integer;I)V

    :cond_f1
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v26

    :goto_f5
    invoke-interface/range {v26 .. v26}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_b37

    invoke-interface/range {v26 .. v26}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Lkg/z0;

    invoke-static {v1, v2}, Lkg/v0;->b(Lkg/k;Lkg/z0;)Z

    move-result v0

    iget-object v9, v2, Lkg/z0;->j:Lpc/l;

    iget-object v11, v2, Lkg/z0;->h:Lkg/g3;

    iget-object v12, v2, Lkg/z0;->p:Lpc/l;

    iget-object v13, v2, Lkg/z0;->f:Lpc/l;

    iget-object v14, v2, Lkg/z0;->i:Lcg/z;

    iget-object v15, v2, Lkg/z0;->d:Lpc/l;

    iget-object v10, v2, Lkg/z0;->c:Lpc/l;

    iget-object v7, v2, Lkg/z0;->g:Lpc/l;

    iget-object v5, v2, Lkg/z0;->b:Lpc/l;

    if-eqz v0, :cond_b34

    iget-boolean v0, v2, Lkg/z0;->a:Z

    if-eqz v0, :cond_157

    if-eqz v5, :cond_153

    invoke-interface {v5, v1}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    if-eqz v0, :cond_153

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_150

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v6}, Ljava/lang/String;->charAt(I)C

    move-result v5

    invoke-static {v5}, Ljava/lang/Character;->isLowerCase(C)Z

    move-result v7

    if-eqz v7, :cond_147

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v7

    invoke-static {v5, v7}, La4/c;->q(CLjava/util/Locale;)Ljava/lang/String;

    move-result-object v5

    :goto_145
    const/4 v7, 0x1

    goto :goto_14c

    :cond_147
    invoke-static {v5}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v5

    goto :goto_145

    :goto_14c
    invoke-static {v2, v5, v0, v7}, La0/g;->e(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    :cond_150
    invoke-virtual {v8, v0}, Lsh/h;->i(Ljava/lang/String;)V

    :cond_153
    const/4 v5, 0x1

    const/4 v7, 0x0

    :goto_155
    const/4 v10, 0x2

    goto :goto_f5

    :cond_157
    iget-object v0, v2, Lkg/z0;->e:Lpc/l;

    if-eqz v0, :cond_160

    invoke-interface {v0, v1}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    goto :goto_161

    :cond_160
    const/4 v0, 0x0

    :goto_161
    if-nez v0, :cond_16c

    new-instance v0, Lcc/j;

    move-object/from16 v16, v10

    const/4 v10, 0x0

    invoke-direct {v0, v10, v10}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_189

    :cond_16c
    move-object/from16 v16, v10

    const/4 v10, 0x0

    instance-of v6, v0, Ljava/lang/Integer;

    if-eqz v6, :cond_17a

    new-instance v6, Lcc/j;

    invoke-direct {v6, v10, v0}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    :goto_178
    move-object v0, v6

    goto :goto_189

    :cond_17a
    instance-of v6, v0, Lgg/a;

    if-eqz v6, :cond_184

    new-instance v6, Lcc/j;

    invoke-direct {v6, v0, v10}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_178

    :cond_184
    new-instance v0, Lcc/j;

    invoke-direct {v0, v10, v10}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    :goto_189
    iget-object v6, v0, Lcc/j;->a:Ljava/lang/Object;

    check-cast v6, Lgg/a;

    iget-object v0, v0, Lcc/j;->b:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Integer;

    iget-boolean v10, v2, Lkg/z0;->q:Z

    if-eqz v10, :cond_1ff

    iget-boolean v10, v1, Lkg/k;->c:Z

    if-nez v10, :cond_1ff

    if-eqz v5, :cond_1ce

    invoke-interface {v5, v1}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    if-eqz v5, :cond_1ce

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v7

    if-lez v7, :cond_1cc

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v9, 0x0

    invoke-virtual {v5, v9}, Ljava/lang/String;->charAt(I)C

    move-result v10

    invoke-static {v10}, Ljava/lang/Character;->isLowerCase(C)Z

    move-result v9

    if-eqz v9, :cond_1c3

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v9

    invoke-static {v10, v9}, La4/c;->q(CLjava/util/Locale;)Ljava/lang/String;

    move-result-object v9

    :goto_1c1
    const/4 v10, 0x1

    goto :goto_1c8

    :cond_1c3
    invoke-static {v10}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v9

    goto :goto_1c1

    :goto_1c8
    invoke-static {v7, v9, v5, v10}, La0/g;->e(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v5

    :cond_1cc
    move-object v9, v5

    goto :goto_1cf

    :cond_1ce
    const/4 v9, 0x0

    :goto_1cf
    invoke-static {v4, v2}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v20

    new-instance v5, Lkg/g0;

    const/4 v7, 0x0

    invoke-direct {v5, v1, v3, v2, v7}, Lkg/g0;-><init>(Lkg/k;Lkg/z0;Lkg/z0;I)V

    const v25, 0xd79e

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/16 v16, 0x0

    const/4 v2, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    move-object v15, v0

    move-object/from16 v29, v2

    move-object/from16 v24, v5

    move-object v14, v6

    const/4 v0, 0x2

    invoke-static/range {v8 .. v25}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    :goto_1f9
    move-object/from16 v7, v29

    const/4 v5, 0x1

    const/4 v6, 0x0

    goto/16 :goto_155

    :cond_1ff
    move-object v10, v15

    const/16 v29, 0x0

    move-object v15, v0

    const v0, 0x7f1301de

    if-eqz v11, :cond_507

    iget-boolean v14, v11, Lkg/g3;->g:Z

    if-eqz v14, :cond_277

    iget-boolean v14, v1, Lkg/k;->c:Z

    if-nez v14, :cond_277

    if-eqz v5, :cond_246

    invoke-interface {v5, v1}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    if-eqz v5, :cond_246

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v7

    if-lez v7, :cond_243

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v9, 0x0

    invoke-virtual {v5, v9}, Ljava/lang/String;->charAt(I)C

    move-result v10

    invoke-static {v10}, Ljava/lang/Character;->isLowerCase(C)Z

    move-result v9

    if-eqz v9, :cond_23a

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v9

    invoke-static {v10, v9}, La4/c;->q(CLjava/util/Locale;)Ljava/lang/String;

    move-result-object v9

    :goto_238
    const/4 v10, 0x1

    goto :goto_23f

    :cond_23a
    invoke-static {v10}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v9

    goto :goto_238

    :goto_23f
    invoke-static {v7, v9, v5, v10}, La0/g;->e(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v5

    :cond_243
    move-object v10, v5

    move-object v9, v10

    goto :goto_248

    :cond_246
    move-object/from16 v9, v29

    :goto_248
    sget-object v5, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v5

    invoke-virtual {v5, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v10

    invoke-static {v4, v2}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v20

    new-instance v0, Lkg/h0;

    const/4 v7, 0x0

    invoke-direct {v0, v1, v3, v2, v7}, Lkg/h0;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    const v25, 0xd79c

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    move-object/from16 v24, v0

    move-object v14, v6

    invoke-static/range {v8 .. v25}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    goto :goto_1f9

    :cond_277
    move-object v14, v6

    iget-boolean v0, v11, Lkg/g3;->h:Z

    if-eqz v0, :cond_30b

    if-eqz v12, :cond_30b

    if-eqz v5, :cond_2b3

    invoke-interface {v5, v1}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    if-eqz v0, :cond_2b3

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v5

    if-lez v5, :cond_2b1

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v9, 0x0

    invoke-virtual {v0, v9}, Ljava/lang/String;->charAt(I)C

    move-result v6

    invoke-static {v6}, Ljava/lang/Character;->isLowerCase(C)Z

    move-result v9

    if-eqz v9, :cond_2a8

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v9

    invoke-static {v6, v9}, La4/c;->q(CLjava/util/Locale;)Ljava/lang/String;

    move-result-object v6

    :goto_2a6
    const/4 v9, 0x1

    goto :goto_2ad

    :cond_2a8
    invoke-static {v6}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v6

    goto :goto_2a6

    :goto_2ad
    invoke-static {v5, v6, v0, v9}, La0/g;->e(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    :cond_2b1
    move-object v9, v0

    goto :goto_2b5

    :cond_2b3
    move-object/from16 v9, v29

    :goto_2b5
    if-eqz v7, :cond_2bf

    invoke-interface {v7, v1}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lgg/a;

    :goto_2bd
    const/4 v7, 0x1

    goto :goto_2c2

    :cond_2bf
    move-object/from16 v0, v29

    goto :goto_2bd

    :goto_2c2
    invoke-virtual {v11, v7}, Lkg/g3;->l(Z)Z

    move-result v5

    if-eqz v16, :cond_2d5

    move-object/from16 v6, v16

    invoke-interface {v6, v1}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/CharSequence;

    if-nez v6, :cond_2d3

    goto :goto_2d5

    :cond_2d3
    move-object v10, v6

    goto :goto_2e1

    :cond_2d5
    :goto_2d5
    if-eqz v10, :cond_2df

    invoke-interface {v10, v1}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    move-object v10, v6

    check-cast v10, Ljava/lang/CharSequence;

    goto :goto_2e1

    :cond_2df
    move-object/from16 v10, v29

    :goto_2e1
    invoke-static {v4, v2}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v20

    invoke-static {v1, v2}, Lkg/v0;->k(Lkg/k;Lkg/z0;)Lah/t2;

    move-result-object v21

    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v19

    new-instance v5, Lkg/i0;

    invoke-direct {v5, v1, v2, v3, v4}, Lkg/i0;-><init>(Lkg/k;Lkg/z0;Lkg/z0;Lkg/z0;)V

    const v25, 0xe37c

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    move-object/from16 v16, v0

    move-object/from16 v24, v5

    invoke-static/range {v8 .. v25}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    goto/16 :goto_1f9

    :cond_30b
    move-object/from16 v6, v16

    if-eqz v0, :cond_3a0

    if-eqz v5, :cond_344

    invoke-interface {v5, v1}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    if-eqz v0, :cond_344

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v5

    if-lez v5, :cond_342

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v9, 0x0

    invoke-virtual {v0, v9}, Ljava/lang/String;->charAt(I)C

    move-result v12

    invoke-static {v12}, Ljava/lang/Character;->isLowerCase(C)Z

    move-result v9

    if-eqz v9, :cond_339

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v9

    invoke-static {v12, v9}, La4/c;->q(CLjava/util/Locale;)Ljava/lang/String;

    move-result-object v9

    :goto_337
    const/4 v12, 0x1

    goto :goto_33e

    :cond_339
    invoke-static {v12}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v9

    goto :goto_337

    :goto_33e
    invoke-static {v5, v9, v0, v12}, La0/g;->e(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    :cond_342
    move-object v9, v0

    goto :goto_346

    :cond_344
    move-object/from16 v9, v29

    :goto_346
    if-eqz v7, :cond_352

    invoke-interface {v7, v1}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lgg/a;

    move-object/from16 v16, v0

    :goto_350
    const/4 v7, 0x1

    goto :goto_355

    :cond_352
    move-object/from16 v16, v29

    goto :goto_350

    :goto_355
    invoke-virtual {v11, v7}, Lkg/g3;->l(Z)Z

    move-result v0

    if-eqz v6, :cond_366

    invoke-interface {v6, v1}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/CharSequence;

    if-nez v5, :cond_364

    goto :goto_366

    :cond_364
    move-object v10, v5

    goto :goto_372

    :cond_366
    :goto_366
    if-eqz v10, :cond_370

    invoke-interface {v10, v1}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    move-object v10, v5

    check-cast v10, Ljava/lang/CharSequence;

    goto :goto_372

    :cond_370
    move-object/from16 v10, v29

    :goto_372
    invoke-static {v4, v2}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v20

    invoke-static {v1, v2}, Lkg/v0;->k(Lkg/k;Lkg/z0;)Lah/t2;

    move-result-object v21

    new-instance v11, Lhh/u;

    const/4 v7, 0x1

    invoke-direct {v11, v7, v2, v1}, Lhh/u;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v19

    new-instance v0, Lah/z0;

    const/4 v5, 0x2

    invoke-direct {v0, v5, v2, v1}, Lah/z0;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    const v25, 0xe378

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    move-object/from16 v24, v0

    invoke-static/range {v8 .. v25}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    goto/16 :goto_1f9

    :cond_3a0
    const/4 v0, 0x2

    if-eqz v9, :cond_467

    const/4 v0, 0x1

    invoke-virtual {v11, v0}, Lkg/g3;->y(Z)Ljava/lang/String;

    move-result-object v11

    invoke-interface {v9, v1}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map;

    if-eqz v5, :cond_3ea

    invoke-interface {v5, v1}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    if-eqz v5, :cond_3ea

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v9

    if-lez v9, :cond_3e4

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v16, v8

    const/4 v3, 0x0

    invoke-virtual {v5, v3}, Ljava/lang/String;->charAt(I)C

    move-result v8

    invoke-static {v8}, Ljava/lang/Character;->isLowerCase(C)Z

    move-result v17

    if-eqz v17, :cond_3da

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v3

    invoke-static {v8, v3}, La4/c;->q(CLjava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    :goto_3d8
    const/4 v8, 0x1

    goto :goto_3df

    :cond_3da
    invoke-static {v8}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v3

    goto :goto_3d8

    :goto_3df
    invoke-static {v9, v3, v5, v8}, La0/g;->e(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v3

    goto :goto_3e8

    :cond_3e4
    move-object/from16 v16, v8

    const/4 v8, 0x1

    move-object v3, v5

    :goto_3e8
    move-object v9, v3

    goto :goto_3ef

    :cond_3ea
    move-object/from16 v16, v8

    const/4 v8, 0x1

    move-object/from16 v9, v29

    :goto_3ef
    if-eqz v13, :cond_3fa

    invoke-interface {v13, v1}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    move-object/from16 v17, v3

    goto :goto_3fc

    :cond_3fa
    move-object/from16 v17, v29

    :goto_3fc
    if-eqz v7, :cond_409

    invoke-interface {v7, v1}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lgg/a;

    move-object/from16 v5, v16

    move-object/from16 v16, v3

    goto :goto_40d

    :cond_409
    move-object/from16 v5, v16

    move-object/from16 v16, v29

    :goto_40d
    if-eqz v6, :cond_41a

    invoke-interface {v6, v1}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/CharSequence;

    if-nez v3, :cond_418

    goto :goto_41a

    :cond_418
    :goto_418
    move-object v10, v3

    goto :goto_432

    :cond_41a
    :goto_41a
    if-eqz v10, :cond_424

    invoke-interface {v10, v1}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    move-object v10, v3

    check-cast v10, Ljava/lang/CharSequence;

    goto :goto_426

    :cond_424
    move-object/from16 v10, v29

    :goto_426
    if-nez v10, :cond_432

    invoke-interface {v0, v11}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    if-eqz v3, :cond_431

    goto :goto_418

    :cond_431
    move-object v10, v11

    :cond_432
    :goto_432
    if-eqz v12, :cond_437

    const/16 v23, 0x1

    goto :goto_439

    :cond_437
    const/16 v23, 0x0

    :goto_439
    invoke-static {v4, v2}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v20

    invoke-static {v1, v2}, Lkg/v0;->k(Lkg/k;Lkg/z0;)Lah/t2;

    move-result-object v21

    new-instance v24, Lkg/j0;

    move-object v3, v2

    move-object v2, v1

    move-object v1, v3

    move-object/from16 v3, p1

    move-object v6, v4

    const/4 v7, 0x0

    const/16 v27, 0x2

    const/16 v28, 0x1

    move-object v4, v0

    move-object/from16 v0, v24

    invoke-direct/range {v0 .. v6}, Lkg/j0;-><init>(Lkg/z0;Lkg/k;Lkg/z0;Ljava/util/Map;Lsh/h;Lkg/z0;)V

    move-object v1, v2

    move-object v8, v5

    move-object v4, v6

    const/16 v25, 0x661c

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v22, 0x0

    invoke-static/range {v8 .. v25}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    goto/16 :goto_1f9

    :cond_467
    const/4 v0, 0x1

    const/4 v9, 0x0

    const/16 v27, 0x2

    if-eqz v5, :cond_4a1

    invoke-interface {v5, v1}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    if-eqz v5, :cond_4a1

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v12

    if-lez v12, :cond_49e

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v9}, Ljava/lang/String;->charAt(I)C

    move-result v0

    invoke-static {v0}, Ljava/lang/Character;->isLowerCase(C)Z

    move-result v16

    if-eqz v16, :cond_494

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v9

    invoke-static {v0, v9}, La4/c;->q(CLjava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    :goto_492
    const/4 v9, 0x1

    goto :goto_499

    :cond_494
    invoke-static {v0}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v0

    goto :goto_492

    :goto_499
    invoke-static {v12, v0, v5, v9}, La0/g;->e(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    goto :goto_49f

    :cond_49e
    move-object v0, v5

    :goto_49f
    move-object v9, v0

    goto :goto_4a3

    :cond_4a1
    move-object/from16 v9, v29

    :goto_4a3
    if-eqz v13, :cond_4ae

    invoke-interface {v13, v1}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    move-object/from16 v17, v0

    goto :goto_4b0

    :cond_4ae
    move-object/from16 v17, v29

    :goto_4b0
    if-eqz v7, :cond_4bc

    invoke-interface {v7, v1}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lgg/a;

    move-object/from16 v16, v0

    :goto_4ba
    const/4 v7, 0x0

    goto :goto_4bf

    :cond_4bc
    move-object/from16 v16, v29

    goto :goto_4ba

    :goto_4bf
    if-eqz v6, :cond_4cd

    invoke-interface {v6, v1}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    if-nez v0, :cond_4ca

    goto :goto_4cd

    :cond_4ca
    move-object v10, v0

    const/4 v0, 0x1

    goto :goto_4e5

    :cond_4cd
    :goto_4cd
    if-eqz v10, :cond_4d7

    invoke-interface {v10, v1}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v10, v0

    check-cast v10, Ljava/lang/CharSequence;

    goto :goto_4d9

    :cond_4d7
    move-object/from16 v10, v29

    :goto_4d9
    const/4 v0, 0x1

    if-nez v10, :cond_4e5

    invoke-virtual {v11, v0}, Lkg/g3;->y(Z)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    move-object v10, v5

    :cond_4e5
    :goto_4e5
    invoke-static {v4, v2}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v20

    invoke-static {v1, v2}, Lkg/v0;->k(Lkg/k;Lkg/z0;)Lah/t2;

    move-result-object v21

    new-instance v5, Lkg/k0;

    invoke-direct {v5, v1, v2, v3, v4}, Lkg/k0;-><init>(Lkg/k;Lkg/z0;Lkg/z0;Lkg/z0;)V

    const v25, 0xe61c

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    move-object/from16 v24, v5

    invoke-static/range {v8 .. v25}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    goto/16 :goto_1f9

    :cond_507
    move-object/from16 p3, v6

    move-object/from16 v6, v16

    const/4 v11, 0x1

    const/16 v27, 0x2

    move-object/from16 v16, v12

    const/4 v12, 0x0

    if-eqz v14, :cond_959

    iget-boolean v0, v14, Lcg/z;->i:Z

    if-eqz v0, :cond_5be

    iget-boolean v0, v1, Lkg/k;->c:Z

    if-nez v0, :cond_5be

    if-eqz v5, :cond_551

    invoke-interface {v5, v1}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    if-eqz v0, :cond_551

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v5

    if-lez v5, :cond_54b

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v12}, Ljava/lang/String;->charAt(I)C

    move-result v6

    invoke-static {v6}, Ljava/lang/Character;->isLowerCase(C)Z

    move-result v7

    if-eqz v7, :cond_543

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v7

    invoke-static {v6, v7}, La4/c;->q(CLjava/util/Locale;)Ljava/lang/String;

    move-result-object v6

    goto :goto_547

    :cond_543
    invoke-static {v6}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v6

    :goto_547
    invoke-static {v5, v6, v0, v11}, La0/g;->e(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    :cond_54b
    move-object v10, v0

    if-nez v10, :cond_54f

    goto :goto_551

    :cond_54f
    :goto_54f
    move-object v9, v10

    goto :goto_587

    :cond_551
    :goto_551
    iget-object v0, v14, Lcg/z;->k:Lpc/a;

    if-eqz v0, :cond_585

    invoke-interface {v0}, Lpc/a;->invoke()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    if-eqz v0, :cond_585

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v5

    if-lez v5, :cond_583

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v12}, Ljava/lang/String;->charAt(I)C

    move-result v6

    invoke-static {v6}, Ljava/lang/Character;->isLowerCase(C)Z

    move-result v7

    if-eqz v7, :cond_57b

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v7

    invoke-static {v6, v7}, La4/c;->q(CLjava/util/Locale;)Ljava/lang/String;

    move-result-object v6

    goto :goto_57f

    :cond_57b
    invoke-static {v6}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v6

    :goto_57f
    invoke-static {v5, v6, v0, v11}, La0/g;->e(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    :cond_583
    move-object v10, v0

    goto :goto_54f

    :cond_585
    move-object/from16 v9, v29

    :goto_587
    sget-object v0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    const v5, 0x7f1301de

    invoke-virtual {v0, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v10

    invoke-static {v4, v2}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v20

    new-instance v0, Lkg/l0;

    invoke-direct {v0, v1, v3, v2, v12}, Lkg/l0;-><init>(Lkg/k;Lkg/z0;Lkg/z0;I)V

    const v25, 0xd79c

    const/16 v28, 0x1

    const/4 v11, 0x0

    const/4 v7, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    move-object/from16 v14, p3

    move-object/from16 v24, v0

    const/4 v0, 0x1

    invoke-static/range {v8 .. v25}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    goto/16 :goto_1f9

    :cond_5be
    move-object/from16 v11, p3

    const/4 v0, 0x1

    iget-boolean v0, v14, Lcg/z;->e:Z

    if-eqz v0, :cond_693

    if-eqz v16, :cond_693

    if-eqz v5, :cond_5ff

    invoke-interface {v5, v1}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    if-eqz v0, :cond_5ff

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v5

    if-lez v5, :cond_5f9

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v12}, Ljava/lang/String;->charAt(I)C

    move-result v9

    invoke-static {v9}, Ljava/lang/Character;->isLowerCase(C)Z

    move-result v11

    if-eqz v11, :cond_5f0

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v11

    invoke-static {v9, v11}, La4/c;->q(CLjava/util/Locale;)Ljava/lang/String;

    move-result-object v9

    :goto_5ee
    const/4 v11, 0x1

    goto :goto_5f5

    :cond_5f0
    invoke-static {v9}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v9

    goto :goto_5ee

    :goto_5f5
    invoke-static {v5, v9, v0, v11}, La0/g;->e(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    :cond_5f9
    if-nez v0, :cond_5fc

    goto :goto_5ff

    :cond_5fc
    move-object v9, v0

    const/4 v11, 0x1

    goto :goto_63a

    :cond_5ff
    :goto_5ff
    iget-object v0, v14, Lcg/z;->k:Lpc/a;

    if-eqz v0, :cond_637

    invoke-interface {v0}, Lpc/a;->invoke()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    if-eqz v0, :cond_637

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v5

    if-lez v5, :cond_634

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v12}, Ljava/lang/String;->charAt(I)C

    move-result v9

    invoke-static {v9}, Ljava/lang/Character;->isLowerCase(C)Z

    move-result v11

    if-eqz v11, :cond_62a

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v11

    invoke-static {v9, v11}, La4/c;->q(CLjava/util/Locale;)Ljava/lang/String;

    move-result-object v9

    :goto_628
    const/4 v11, 0x1

    goto :goto_62f

    :cond_62a
    invoke-static {v9}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v9

    goto :goto_628

    :goto_62f
    invoke-static {v5, v9, v0, v11}, La0/g;->e(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    goto :goto_635

    :cond_634
    const/4 v11, 0x1

    :goto_635
    move-object v9, v0

    goto :goto_63a

    :cond_637
    const/4 v11, 0x1

    move-object/from16 v9, v29

    :goto_63a
    if-eqz v7, :cond_645

    invoke-interface {v7, v1}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lgg/a;

    move-object/from16 v16, v0

    goto :goto_647

    :cond_645
    move-object/from16 v16, v29

    :goto_647
    invoke-virtual {v14}, Lcg/z;->a()Z

    move-result v0

    if-eqz v6, :cond_658

    invoke-interface {v6, v1}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/CharSequence;

    if-nez v5, :cond_656

    goto :goto_658

    :cond_656
    move-object v10, v5

    goto :goto_664

    :cond_658
    :goto_658
    if-eqz v10, :cond_662

    invoke-interface {v10, v1}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    move-object v10, v5

    check-cast v10, Ljava/lang/CharSequence;

    goto :goto_664

    :cond_662
    move-object/from16 v10, v29

    :goto_664
    invoke-static {v4, v2}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v20

    invoke-static {v1, v2}, Lkg/v0;->k(Lkg/k;Lkg/z0;)Lah/t2;

    move-result-object v21

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v19

    new-instance v0, Lkg/r0;

    const/4 v5, 0x0

    const/16 v28, 0x1

    invoke-direct/range {v0 .. v5}, Lkg/r0;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    const v25, 0xe37c

    const/4 v11, 0x0

    const/4 v7, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    move-object/from16 v24, v0

    const/4 v2, 0x0

    invoke-static/range {v8 .. v25}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    :goto_68f
    move-object/from16 v3, p1

    goto/16 :goto_1f9

    :cond_693
    move-object v3, v2

    const/4 v2, 0x0

    const/4 v12, 0x1

    if-eqz v0, :cond_75c

    if-eqz v5, :cond_6cd

    invoke-interface {v5, v1}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    if-eqz v0, :cond_6cd

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v5

    if-lez v5, :cond_6c8

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v9

    invoke-static {v9}, Ljava/lang/Character;->isLowerCase(C)Z

    move-result v11

    if-eqz v11, :cond_6c0

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v11

    invoke-static {v9, v11}, La4/c;->q(CLjava/util/Locale;)Ljava/lang/String;

    move-result-object v9

    goto :goto_6c4

    :cond_6c0
    invoke-static {v9}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v9

    :goto_6c4
    invoke-static {v5, v9, v0, v12}, La0/g;->e(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    :cond_6c8
    if-nez v0, :cond_6cb

    goto :goto_6cd

    :cond_6cb
    :goto_6cb
    move-object v9, v0

    goto :goto_702

    :cond_6cd
    :goto_6cd
    iget-object v0, v14, Lcg/z;->k:Lpc/a;

    if-eqz v0, :cond_700

    invoke-interface {v0}, Lpc/a;->invoke()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    if-eqz v0, :cond_700

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v5

    if-lez v5, :cond_6cb

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v9

    invoke-static {v9}, Ljava/lang/Character;->isLowerCase(C)Z

    move-result v11

    if-eqz v11, :cond_6f7

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v11

    invoke-static {v9, v11}, La4/c;->q(CLjava/util/Locale;)Ljava/lang/String;

    move-result-object v9

    goto :goto_6fb

    :cond_6f7
    invoke-static {v9}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v9

    :goto_6fb
    invoke-static {v5, v9, v0, v12}, La0/g;->e(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    goto :goto_6cb

    :cond_700
    move-object/from16 v9, v29

    :goto_702
    if-eqz v7, :cond_70d

    invoke-interface {v7, v1}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lgg/a;

    move-object/from16 v16, v0

    goto :goto_70f

    :cond_70d
    move-object/from16 v16, v29

    :goto_70f
    invoke-virtual {v14}, Lcg/z;->a()Z

    move-result v0

    if-eqz v6, :cond_720

    invoke-interface {v6, v1}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/CharSequence;

    if-nez v5, :cond_71e

    goto :goto_720

    :cond_71e
    move-object v10, v5

    goto :goto_72c

    :cond_720
    :goto_720
    if-eqz v10, :cond_72a

    invoke-interface {v10, v1}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    move-object v10, v5

    check-cast v10, Ljava/lang/CharSequence;

    goto :goto_72c

    :cond_72a
    move-object/from16 v10, v29

    :goto_72c
    invoke-static {v4, v3}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v20

    invoke-static {v1, v3}, Lkg/v0;->k(Lkg/k;Lkg/z0;)Lah/t2;

    move-result-object v21

    new-instance v11, Lhh/p;

    const/4 v5, 0x4

    invoke-direct {v11, v5, v3, v1}, Lhh/p;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v19

    new-instance v0, Lkg/f0;

    invoke-direct {v0, v3, v1}, Lkg/f0;-><init>(Lkg/z0;Lkg/k;)V

    const v25, 0xe378

    const/16 v28, 0x1

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    move-object/from16 v24, v0

    const/4 v0, 0x1

    invoke-static/range {v8 .. v25}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    goto/16 :goto_68f

    :cond_75c
    const/4 v0, 0x1

    iget-boolean v12, v14, Lcg/z;->h:Z

    if-nez v12, :cond_763

    if-eqz v9, :cond_769

    :cond_763
    move-object v2, v3

    move-object v0, v4

    const/4 v3, 0x0

    const/4 v12, 0x1

    goto/16 :goto_842

    :cond_769
    if-eqz v5, :cond_7a0

    invoke-interface {v5, v1}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    if-eqz v5, :cond_7a0

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v9

    if-lez v9, :cond_79a

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v2}, Ljava/lang/String;->charAt(I)C

    move-result v12

    invoke-static {v12}, Ljava/lang/Character;->isLowerCase(C)Z

    move-result v16

    if-eqz v16, :cond_791

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v2

    invoke-static {v12, v2}, La4/c;->q(CLjava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    goto :goto_795

    :cond_791
    invoke-static {v12}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v2

    :goto_795
    invoke-static {v9, v2, v5, v0}, La0/g;->e(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v2

    goto :goto_79b

    :cond_79a
    move-object v2, v5

    :goto_79b
    if-nez v2, :cond_79e

    goto :goto_7a0

    :cond_79e
    :goto_79e
    move-object v9, v2

    goto :goto_7d6

    :cond_7a0
    :goto_7a0
    iget-object v2, v14, Lcg/z;->k:Lpc/a;

    if-eqz v2, :cond_7d4

    invoke-interface {v2}, Lpc/a;->invoke()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    if-eqz v2, :cond_7d4

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v5

    if-lez v5, :cond_79e

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v9, 0x0

    invoke-virtual {v2, v9}, Ljava/lang/String;->charAt(I)C

    move-result v12

    invoke-static {v12}, Ljava/lang/Character;->isLowerCase(C)Z

    move-result v16

    if-eqz v16, :cond_7cb

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v9

    invoke-static {v12, v9}, La4/c;->q(CLjava/util/Locale;)Ljava/lang/String;

    move-result-object v9

    goto :goto_7cf

    :cond_7cb
    invoke-static {v12}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v9

    :goto_7cf
    invoke-static {v5, v9, v2, v0}, La0/g;->e(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v2

    goto :goto_79e

    :cond_7d4
    move-object/from16 v9, v29

    :goto_7d6
    if-eqz v13, :cond_7e1

    invoke-interface {v13, v1}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    move-object/from16 v17, v2

    goto :goto_7e3

    :cond_7e1
    move-object/from16 v17, v29

    :goto_7e3
    if-eqz v7, :cond_7ef

    invoke-interface {v7, v1}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lgg/a;

    move-object/from16 v16, v2

    :goto_7ed
    const/4 v7, 0x0

    goto :goto_7f2

    :cond_7ef
    move-object/from16 v16, v29

    goto :goto_7ed

    :goto_7f2
    if-eqz v6, :cond_7ff

    invoke-interface {v6, v1}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/CharSequence;

    if-nez v2, :cond_7fd

    goto :goto_7ff

    :cond_7fd
    :goto_7fd
    move-object v10, v2

    goto :goto_816

    :cond_7ff
    :goto_7ff
    if-eqz v10, :cond_809

    invoke-interface {v10, v1}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    move-object v10, v2

    check-cast v10, Ljava/lang/CharSequence;

    goto :goto_80b

    :cond_809
    move-object/from16 v10, v29

    :goto_80b
    if-nez v10, :cond_816

    invoke-virtual {v14}, Lcg/z;->c()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    goto :goto_7fd

    :cond_816
    :goto_816
    invoke-static {v4, v3}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v20

    invoke-static {v1, v3}, Lkg/v0;->k(Lkg/k;Lkg/z0;)Lah/t2;

    move-result-object v21

    new-instance v24, Lah/n3;

    const/4 v5, 0x1

    move-object v2, v1

    move-object v1, v3

    move-object/from16 v0, v24

    const/16 v28, 0x1

    move-object/from16 v3, p1

    invoke-direct/range {v0 .. v5}, Lah/n3;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    move-object v1, v2

    move-object v0, v4

    const v25, 0xe61c

    move-object v14, v11

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    invoke-static/range {v8 .. v25}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    goto/16 :goto_1f9

    :goto_842
    invoke-virtual {v14}, Lcg/z;->c()Ljava/lang/String;

    move-result-object v4

    iget-object v12, v14, Lcg/z;->g:Lpc/a;

    if-eqz v12, :cond_852

    invoke-interface {v12}, Lpc/a;->invoke()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/util/Map;

    if-nez v12, :cond_85e

    :cond_852
    if-eqz v9, :cond_85c

    invoke-interface {v9, v1}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    move-object v12, v9

    check-cast v12, Ljava/util/Map;

    goto :goto_85e

    :cond_85c
    sget-object v12, Ldc/v;->a:Ldc/v;

    :cond_85e
    :goto_85e
    if-eqz v5, :cond_89e

    invoke-interface {v5, v1}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    if-eqz v5, :cond_89e

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v9

    if-lez v9, :cond_893

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 p3, v8

    invoke-virtual {v5, v3}, Ljava/lang/String;->charAt(I)C

    move-result v8

    invoke-static {v8}, Ljava/lang/Character;->isLowerCase(C)Z

    move-result v17

    if-eqz v17, :cond_889

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v3

    invoke-static {v8, v3}, La4/c;->q(CLjava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    :goto_887
    const/4 v8, 0x1

    goto :goto_88e

    :cond_889
    invoke-static {v8}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v3

    goto :goto_887

    :goto_88e
    invoke-static {v9, v3, v5, v8}, La0/g;->e(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v3

    goto :goto_896

    :cond_893
    move-object/from16 p3, v8

    move-object v3, v5

    :goto_896
    if-nez v3, :cond_899

    goto :goto_8a0

    :cond_899
    move-object v9, v3

    const/4 v14, 0x1

    :goto_89b
    const/16 v17, 0x0

    goto :goto_8df

    :cond_89e
    move-object/from16 p3, v8

    :goto_8a0
    iget-object v3, v14, Lcg/z;->k:Lpc/a;

    if-eqz v3, :cond_8da

    invoke-interface {v3}, Lpc/a;->invoke()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    if-eqz v3, :cond_8da

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v5

    if-lez v5, :cond_8d6

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v9, 0x0

    invoke-virtual {v3, v9}, Ljava/lang/String;->charAt(I)C

    move-result v8

    invoke-static {v8}, Ljava/lang/Character;->isLowerCase(C)Z

    move-result v14

    if-eqz v14, :cond_8cc

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v14

    invoke-static {v8, v14}, La4/c;->q(CLjava/util/Locale;)Ljava/lang/String;

    move-result-object v8

    :goto_8ca
    const/4 v14, 0x1

    goto :goto_8d1

    :cond_8cc
    invoke-static {v8}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v8

    goto :goto_8ca

    :goto_8d1
    invoke-static {v5, v8, v3, v14}, La0/g;->e(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v3

    goto :goto_8d8

    :cond_8d6
    const/4 v9, 0x0

    const/4 v14, 0x1

    :goto_8d8
    move-object v9, v3

    goto :goto_89b

    :cond_8da
    const/4 v9, 0x0

    const/4 v14, 0x1

    move-object/from16 v9, v29

    goto :goto_89b

    :goto_8df
    if-eqz v13, :cond_8eb

    invoke-interface {v13, v1}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    move-object/from16 v17, v3

    :goto_8e9
    const/4 v3, 0x0

    goto :goto_8ee

    :cond_8eb
    move-object/from16 v17, v29

    goto :goto_8e9

    :goto_8ee
    if-eqz v7, :cond_8fb

    invoke-interface {v7, v1}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lgg/a;

    move-object/from16 v8, v16

    move-object/from16 v16, v5

    goto :goto_8ff

    :cond_8fb
    move-object/from16 v8, v16

    move-object/from16 v16, v29

    :goto_8ff
    if-eqz v6, :cond_90c

    invoke-interface {v6, v1}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/CharSequence;

    if-nez v5, :cond_90a

    goto :goto_90c

    :cond_90a
    :goto_90a
    move-object v10, v5

    goto :goto_924

    :cond_90c
    :goto_90c
    if-eqz v10, :cond_916

    invoke-interface {v10, v1}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    move-object v10, v5

    check-cast v10, Ljava/lang/CharSequence;

    goto :goto_918

    :cond_916
    move-object/from16 v10, v29

    :goto_918
    if-nez v10, :cond_924

    invoke-interface {v12, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    if-eqz v5, :cond_923

    goto :goto_90a

    :cond_923
    move-object v10, v4

    :cond_924
    :goto_924
    if-eqz v8, :cond_929

    const/16 v23, 0x1

    goto :goto_92b

    :cond_929
    const/16 v23, 0x0

    :goto_92b
    invoke-static {v0, v2}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v20

    invoke-static {v1, v2}, Lkg/v0;->k(Lkg/k;Lkg/z0;)Lah/t2;

    move-result-object v21

    new-instance v24, Lkg/u0;

    const/4 v6, 0x0

    move-object/from16 v5, p3

    move-object v3, v2

    move-object v4, v12

    move-object/from16 v0, v24

    const/4 v7, 0x0

    move-object/from16 v2, p1

    invoke-direct/range {v0 .. v6}, Lkg/u0;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    move-object v3, v2

    move-object v8, v5

    const/16 v25, 0x661c

    move-object v6, v11

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v22, 0x0

    move-object v14, v6

    const/4 v0, 0x1

    invoke-static/range {v8 .. v25}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    move-object/from16 v4, p2

    goto/16 :goto_1f9

    :cond_959
    move-object/from16 v14, p3

    move-object v9, v2

    move-object v2, v8

    move-object/from16 v8, v16

    const/4 v0, 0x1

    const/4 v11, 0x0

    iget-object v12, v9, Lkg/z0;->n:Ljava/util/List;

    if-eqz v12, :cond_9f6

    if-eqz v5, :cond_996

    invoke-interface {v5, v1}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    if-eqz v5, :cond_996

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v8

    if-lez v8, :cond_998

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v11}, Ljava/lang/String;->charAt(I)C

    move-result v12

    invoke-static {v12}, Ljava/lang/Character;->isLowerCase(C)Z

    move-result v16

    if-eqz v16, :cond_98d

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v11

    invoke-static {v12, v11}, La4/c;->q(CLjava/util/Locale;)Ljava/lang/String;

    move-result-object v11

    goto :goto_991

    :cond_98d
    invoke-static {v12}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v11

    :goto_991
    invoke-static {v8, v11, v5, v0}, La0/g;->e(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v5

    goto :goto_998

    :cond_996
    move-object/from16 v5, v29

    :cond_998
    :goto_998
    if-eqz v13, :cond_9a3

    invoke-interface {v13, v1}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Integer;

    move-object/from16 v17, v8

    goto :goto_9a5

    :cond_9a3
    move-object/from16 v17, v29

    :goto_9a5
    if-eqz v7, :cond_9b0

    invoke-interface {v7, v1}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lgg/a;

    iget v7, v7, Lgg/a;->a:I

    goto :goto_9b2

    :cond_9b0
    const/16 v7, 0x18

    :goto_9b2
    if-eqz v6, :cond_9bf

    invoke-interface {v6, v1}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/CharSequence;

    if-nez v6, :cond_9bd

    goto :goto_9bf

    :cond_9bd
    move-object v10, v6

    goto :goto_9cb

    :cond_9bf
    :goto_9bf
    if-eqz v10, :cond_9c9

    invoke-interface {v10, v1}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    move-object v10, v6

    check-cast v10, Ljava/lang/CharSequence;

    goto :goto_9cb

    :cond_9c9
    move-object/from16 v10, v29

    :goto_9cb
    invoke-static {v4, v9}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v20

    invoke-static {v1, v9}, Lkg/v0;->k(Lkg/k;Lkg/z0;)Lah/t2;

    move-result-object v21

    new-instance v6, Lgg/a;

    invoke-direct {v6, v7}, Lgg/a;-><init>(I)V

    new-instance v7, Lkg/i0;

    invoke-direct {v7, v1, v9, v3, v2}, Lkg/i0;-><init>(Lkg/k;Lkg/z0;Lkg/z0;Lsh/h;)V

    const/16 v25, 0x661c

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    move-object v8, v2

    move-object v9, v5

    move-object/from16 v16, v6

    move-object/from16 v24, v7

    const/4 v2, 0x0

    invoke-static/range {v8 .. v25}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    goto/16 :goto_1f9

    :cond_9f6
    move-object v11, v2

    const/4 v2, 0x0

    iget-object v12, v9, Lkg/z0;->o:Lpc/l;

    if-nez v12, :cond_9fe

    if-eqz v8, :cond_a01

    :cond_9fe
    move-object v8, v11

    goto/16 :goto_a94

    :cond_a01
    if-eqz v5, :cond_a34

    invoke-interface {v5, v1}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    if-eqz v5, :cond_a34

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v8

    if-lez v8, :cond_a32

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v2}, Ljava/lang/String;->charAt(I)C

    move-result v12

    invoke-static {v12}, Ljava/lang/Character;->isLowerCase(C)Z

    move-result v16

    if-eqz v16, :cond_a29

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v2

    invoke-static {v12, v2}, La4/c;->q(CLjava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    goto :goto_a2d

    :cond_a29
    invoke-static {v12}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v2

    :goto_a2d
    invoke-static {v8, v2, v5, v0}, La0/g;->e(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v2

    goto :goto_a36

    :cond_a32
    move-object v2, v5

    goto :goto_a36

    :cond_a34
    move-object/from16 v2, v29

    :goto_a36
    if-eqz v13, :cond_a41

    invoke-interface {v13, v1}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Integer;

    move-object/from16 v17, v5

    goto :goto_a43

    :cond_a41
    move-object/from16 v17, v29

    :goto_a43
    if-eqz v7, :cond_a4e

    invoke-interface {v7, v1}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lgg/a;

    iget v5, v5, Lgg/a;->a:I

    goto :goto_a50

    :cond_a4e
    const/16 v5, 0x17

    :goto_a50
    if-eqz v6, :cond_a5d

    invoke-interface {v6, v1}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/CharSequence;

    if-nez v6, :cond_a5b

    goto :goto_a5d

    :cond_a5b
    move-object v10, v6

    goto :goto_a69

    :cond_a5d
    :goto_a5d
    if-eqz v10, :cond_a67

    invoke-interface {v10, v1}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    move-object v10, v6

    check-cast v10, Ljava/lang/CharSequence;

    goto :goto_a69

    :cond_a67
    move-object/from16 v10, v29

    :goto_a69
    invoke-static {v4, v9}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v20

    invoke-static {v1, v9}, Lkg/v0;->k(Lkg/k;Lkg/z0;)Lah/t2;

    move-result-object v21

    new-instance v6, Lgg/a;

    invoke-direct {v6, v5}, Lgg/a;-><init>(I)V

    new-instance v5, Lkg/e0;

    const/4 v7, 0x0

    invoke-direct {v5, v1, v3, v11, v7}, Lkg/e0;-><init>(Lkg/k;Lkg/z0;Lsh/h;I)V

    const/16 v25, 0x661c

    move-object v8, v11

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    move-object v9, v2

    move-object/from16 v24, v5

    move-object/from16 v16, v6

    invoke-static/range {v8 .. v25}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    goto/16 :goto_1f9

    :goto_a94
    if-eqz v5, :cond_ac9

    invoke-interface {v5, v1}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    if-eqz v2, :cond_ac9

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v5

    if-lez v5, :cond_ac7

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v6, 0x0

    invoke-virtual {v2, v6}, Ljava/lang/String;->charAt(I)C

    move-result v10

    invoke-static {v10}, Ljava/lang/Character;->isLowerCase(C)Z

    move-result v11

    if-eqz v11, :cond_abd

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v11

    invoke-static {v10, v11}, La4/c;->q(CLjava/util/Locale;)Ljava/lang/String;

    move-result-object v10

    goto :goto_ac1

    :cond_abd
    invoke-static {v10}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v10

    :goto_ac1
    invoke-static {v5, v10, v2, v0}, La0/g;->e(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v2

    :goto_ac5
    move-object v10, v2

    goto :goto_acc

    :cond_ac7
    const/4 v6, 0x0

    goto :goto_ac5

    :cond_ac9
    const/4 v6, 0x0

    move-object/from16 v10, v29

    :goto_acc
    if-eqz v13, :cond_ad7

    invoke-interface {v13, v1}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    move-object/from16 v17, v2

    goto :goto_ad9

    :cond_ad7
    move-object/from16 v17, v29

    :goto_ad9
    if-eqz v7, :cond_ae4

    invoke-interface {v7, v1}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lgg/a;

    iget v2, v2, Lgg/a;->a:I

    goto :goto_ae6

    :cond_ae4
    const/16 v2, 0x16

    :goto_ae6
    iget-object v5, v9, Lkg/z0;->c:Lpc/l;

    if-eqz v5, :cond_af9

    invoke-interface {v5, v1}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/CharSequence;

    if-nez v5, :cond_af3

    goto :goto_af9

    :cond_af3
    :goto_af3
    move-object/from16 v30, v10

    move-object v10, v5

    move-object/from16 v5, v30

    goto :goto_b07

    :cond_af9
    :goto_af9
    iget-object v5, v9, Lkg/z0;->d:Lpc/l;

    if-eqz v5, :cond_b04

    invoke-interface {v5, v1}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/CharSequence;

    goto :goto_af3

    :cond_b04
    move-object v5, v10

    move-object/from16 v10, v29

    :goto_b07
    invoke-static {v4, v9}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v20

    invoke-static {v1, v9}, Lkg/v0;->k(Lkg/k;Lkg/z0;)Lah/t2;

    move-result-object v21

    new-instance v7, Lgg/a;

    invoke-direct {v7, v2}, Lgg/a;-><init>(I)V

    new-instance v2, Lkg/n0;

    invoke-direct {v2, v1, v9, v3, v4}, Lkg/n0;-><init>(Lkg/k;Lkg/z0;Lkg/z0;Lkg/z0;)V

    const v25, 0xe61c

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    move-object/from16 v24, v2

    move-object v9, v5

    move-object/from16 v16, v7

    invoke-static/range {v8 .. v25}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    :goto_b2f
    move-object/from16 v7, v29

    const/4 v5, 0x1

    goto/16 :goto_155

    :cond_b34
    const/16 v29, 0x0

    goto :goto_b2f

    :cond_b37
    iget-object v0, v1, Lkg/k;->a:Landroid/app/Activity;

    invoke-virtual {v8, v0}, Lsh/h;->g(Landroid/app/Activity;)V

    :cond_b3c
    :goto_b3c
    return-void
.end method

.method public static synthetic f(Lkg/k;Lkg/z0;Lkg/z0;Lsh/h;I)V
    .registers 7

    and-int/lit8 v0, p4, 0x4

    const/4 v1, 0x0

    if-eqz v0, :cond_6

    move-object p2, v1

    :cond_6
    and-int/lit8 p4, p4, 0x8

    if-eqz p4, :cond_b

    move-object p3, v1

    :cond_b
    invoke-static {p0, p1, p2, p3}, Lkg/v0;->e(Lkg/k;Lkg/z0;Lkg/z0;Lsh/h;)V

    return-void
.end method

.method public static g(Landroid/app/Activity;Z)V
    .registers 8

    if-nez p0, :cond_3

    return-void

    :cond_3
    sget-object v0, Lah/p0;->a:Ljava/lang/Boolean;

    if-eqz v0, :cond_c

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    goto :goto_19

    :cond_c
    sget-object v0, Lkg/g3;->e0:Lkg/g3;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lkg/g3;->l(Z)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    sput-object v1, Lah/p0;->a:Ljava/lang/Boolean;

    :goto_19
    if-eqz v0, :cond_39

    if-nez p1, :cond_39

    new-instance p1, Lsh/e0;

    sget-object v0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    const v1, 0x7f13014e

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lgh/h;

    const/4 v2, 0x5

    invoke-direct {v1, p0, v2}, Lgh/h;-><init>(Ljava/lang/Object;I)V

    invoke-direct {p1, v0, v1}, Lsh/e0;-><init>(Ljava/lang/String;Lpc/l;)V

    invoke-virtual {p1, p0}, Lsh/e0;->m(Landroid/app/Activity;)V

    return-void

    :cond_39
    sget-object p1, Lvh/h1;->a:Lvh/h1;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget p1, Lvh/h1;->b:I

    if-ltz p1, :cond_9e

    sget-object p1, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sget-wide v2, Lag/g0;->a:J

    add-long/2addr v0, v2

    const/16 p1, 0x14

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-static {p1}, Lag/h0;->t(Ljava/lang/Integer;)J

    move-result-wide v2

    sub-long/2addr v0, v2

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    sget-wide v4, Lag/g0;->a:J

    add-long/2addr v2, v4

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-wide v4, 0x19d4099f116L

    cmp-long p1, v0, v4

    if-gtz p1, :cond_9e

    cmp-long p1, v4, v2

    if-gtz p1, :cond_9e

    const/4 p1, -0x1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Number;->longValue()J

    move-result-wide v0

    new-instance p1, Lkg/v0$e;

    invoke-direct {p1, p0}, Lkg/v0$e;-><init>(Landroid/app/Activity;)V

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-gtz v4, :cond_93

    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Handler;

    invoke-virtual {v0, p1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_9e

    :cond_93
    sget-object v2, Lag/g0;->c:Lcc/n;

    invoke-virtual {v2}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/Handler;

    invoke-virtual {v2, p1, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_9e
    :goto_9e
    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->b()Ldh/j;

    move-result-object p1

    iget-object p1, p1, Ldh/j;->c:Lcc/n;

    invoke-virtual {p1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ldh/e;

    if-eqz p1, :cond_bf

    iget-object p1, p1, Ldh/e;->d:Lag/z;

    iget p1, p1, Lag/z;->a:I

    if-nez p1, :cond_bf

    sget-object p1, Lah/e2;->a:Lah/e2;

    new-instance v0, Lag/d;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Lag/d;-><init>(I)V

    invoke-static {p1, v0}, Lah/e2;->f(Lah/e2;Lpc/a;)V

    :cond_bf
    sget-object p1, Lah/x3;->a:Lcc/n;

    new-instance p1, Lah/f0;

    const/4 v0, 0x7

    invoke-direct {p1, p0, v0}, Lah/f0;-><init>(Ljava/lang/Object;I)V

    invoke-static {p0, p1}, Lah/x3;->f(Landroid/app/Activity;Lpc/a;)V

    return-void
.end method

.method public static h(Landroidx/fragment/app/FragmentActivity;)V
    .registers 7

    new-instance v0, Lkg/k;

    invoke-direct {v0, p0}, Lkg/k;-><init>(Landroid/app/Activity;)V

    sget-boolean v0, Lstudio/scillarium/ottnavigator/a;->f:Z

    if-eqz v0, :cond_a

    return-void

    :cond_a
    sget-object v0, Log/a0;->a:Log/a0;

    invoke-static {}, Log/a0;->e()Z

    move-result v0

    if-nez v0, :cond_13

    goto :goto_6b

    :cond_13
    sget-object v0, Lkg/g3;->s0:Lkg/g3;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lkg/g3;->l(Z)Z

    move-result v0

    const/4 v2, 0x0

    const-string v3, ")"

    const-string v4, " ("

    const v5, 0x7f13001f

    if-eqz v0, :cond_43

    sget-boolean v0, Lvh/m1;->a:Z

    sget-object v0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    invoke-virtual {v0, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    const v5, 0x7f1304b6

    invoke-virtual {v1, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v4, v1, v3}, Lcom/applovin/impl/v8;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0, v2}, Lvh/m1;->B(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Number;)V

    return-void

    :cond_43
    sget-object v0, Lkg/g3;->y0:Lkg/g3;

    invoke-virtual {v0, v1}, Lkg/g3;->t(Z)J

    move-result-wide v0

    long-to-int v1, v0

    if-gez v1, :cond_6b

    sget-boolean v0, Lvh/m1;->a:Z

    sget-object v0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    invoke-virtual {v0, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    const v1, 0x7f1304d2

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v5

    invoke-virtual {v5, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v4, v1, v3}, Lcom/applovin/impl/v8;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0, v2}, Lvh/m1;->B(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Number;)V

    return-void

    :cond_6b
    :goto_6b
    sget-object v0, Lah/x3;->a:Lcc/n;

    new-instance v0, Lah/u3;

    const/4 v1, 0x5

    invoke-direct {v0, p0, v1}, Lah/u3;-><init>(Ljava/lang/Object;I)V

    invoke-static {p0, v0}, Lah/x3;->f(Landroid/app/Activity;Lpc/a;)V

    return-void
.end method

.method public static i(Lkg/k;Lkg/z0;Lkg/z0;Ljava/util/Map;Lsh/h;Lkg/g3;Lcg/z;Z)V
    .registers 36

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    if-nez p7, :cond_33

    iget-object v0, v2, Lkg/z0;->w:Ljava/lang/Integer;

    if-eqz v0, :cond_33

    sget-object v3, Lah/x3;->a:Lcc/n;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-static {v0}, Lah/x3;->c(I)Z

    move-result v0

    if-eqz v0, :cond_33

    iget-object v8, v1, Lkg/k;->a:Landroid/app/Activity;

    iget-object v0, v2, Lkg/z0;->w:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v9

    new-instance v0, Lkg/m0;

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    move-object/from16 v5, p4

    move-object/from16 v6, p5

    move-object/from16 v7, p6

    invoke-direct/range {v0 .. v7}, Lkg/m0;-><init>(Lkg/k;Lkg/z0;Lkg/z0;Ljava/util/Map;Lsh/h;Lkg/g3;Lcg/z;)V

    move-object v2, v0

    move-object v0, v5

    invoke-static {v9, v8, v2}, Lah/x3;->e(ILandroid/app/Activity;Lpc/a;)V

    goto :goto_3b

    :cond_33
    move-object/from16 v3, p2

    move-object/from16 v0, p4

    move-object/from16 v6, p5

    move-object/from16 v7, p6

    :goto_3b
    const/4 v8, 0x1

    const/4 v9, 0x0

    if-eqz v6, :cond_4a

    sget-object v2, Lkg/g3;->i:Lkg/g3$a;

    invoke-virtual {v6, v8}, Lkg/g3;->y(Z)Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_48

    goto :goto_4a

    :cond_48
    :goto_48
    move-object v10, v2

    goto :goto_52

    :cond_4a
    :goto_4a
    if-eqz v7, :cond_51

    invoke-virtual {v7}, Lcg/z;->c()Ljava/lang/String;

    move-result-object v2

    goto :goto_48

    :cond_51
    move-object v10, v9

    :goto_52
    iget-object v2, v3, Lkg/z0;->k:Lpc/l;

    if-eqz v2, :cond_5e

    invoke-interface {v2, v1}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    move-object v11, v2

    goto :goto_5f

    :cond_5e
    move-object v11, v9

    :goto_5f
    invoke-virtual {v0}, Lsh/h;->e()V

    iget-object v2, v3, Lkg/z0;->b:Lpc/l;

    const/4 v12, 0x0

    if-eqz v2, :cond_97

    invoke-interface {v2, v1}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    if-eqz v2, :cond_97

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v4

    if-lez v4, :cond_95

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v12}, Ljava/lang/String;->charAt(I)C

    move-result v5

    invoke-static {v5}, Ljava/lang/Character;->isLowerCase(C)Z

    move-result v13

    if-eqz v13, :cond_8d

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v13

    invoke-static {v5, v13}, La4/c;->q(CLjava/util/Locale;)Ljava/lang/String;

    move-result-object v5

    goto :goto_91

    :cond_8d
    invoke-static {v5}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v5

    :goto_91
    invoke-static {v4, v5, v2, v8}, La0/g;->e(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v2

    :cond_95
    if-nez v2, :cond_cd

    :cond_97
    if-eqz v7, :cond_cc

    iget-object v2, v7, Lcg/z;->k:Lpc/a;

    if-eqz v2, :cond_cc

    invoke-interface {v2}, Lpc/a;->invoke()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    if-eqz v2, :cond_cc

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v4

    if-lez v4, :cond_cd

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v12}, Ljava/lang/String;->charAt(I)C

    move-result v5

    invoke-static {v5}, Ljava/lang/Character;->isLowerCase(C)Z

    move-result v13

    if-eqz v13, :cond_c3

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v13

    invoke-static {v5, v13}, La4/c;->q(CLjava/util/Locale;)Ljava/lang/String;

    move-result-object v5

    goto :goto_c7

    :cond_c3
    invoke-static {v5}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v5

    :goto_c7
    invoke-static {v4, v5, v2, v8}, La0/g;->e(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v2

    goto :goto_cd

    :cond_cc
    move-object v2, v9

    :cond_cd
    :goto_cd
    iput-object v2, v0, Lsh/h;->a:Ljava/lang/String;

    new-instance v0, Lkg/n0;

    const/4 v5, 0x0

    move-object/from16 v2, p1

    move-object/from16 v4, p4

    invoke-direct/range {v0 .. v5}, Lkg/n0;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    move-object/from16 v27, v3

    move-object v3, v0

    move-object v0, v1

    move-object v1, v2

    move-object/from16 v2, v27

    iput-object v3, v4, Lsh/h;->n:Lpc/a;

    iget-object v3, v2, Lkg/z0;->l:Lpc/l;

    if-eqz v3, :cond_ed

    invoke-interface {v3, v0}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    goto :goto_ee

    :cond_ed
    move-object v3, v9

    :goto_ee
    move-object v5, v3

    check-cast v5, Ljava/util/Collection;

    if-eqz v5, :cond_102

    invoke-interface {v5}, Ljava/util/Collection;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_fa

    goto :goto_102

    :cond_fa
    invoke-static {v3}, Lkg/v0;->a(Ljava/util/List;)Ljava/lang/String;

    move-result-object v3

    const/4 v5, 0x2

    invoke-static {v4, v3, v9, v5}, Lsh/h;->h(Lsh/h;Ljava/lang/String;Ljava/lang/Integer;I)V

    :cond_102
    :goto_102
    if-eqz v6, :cond_10a

    invoke-virtual {v6}, Lkg/g3;->v()Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_112

    :cond_10a
    if-eqz v7, :cond_111

    invoke-virtual {v7}, Lcg/z;->b()Ljava/lang/String;

    move-result-object v3

    goto :goto_112

    :cond_111
    move-object v3, v9

    :cond_112
    :goto_112
    invoke-interface/range {p3 .. p3}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v18

    :goto_11a
    invoke-interface/range {v18 .. v18}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_20b

    invoke-interface/range {v18 .. v18}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/Map$Entry;

    if-eqz v11, :cond_191

    invoke-interface {v5}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v13

    invoke-interface {v11, v13}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v13

    if-ne v13, v8, :cond_191

    iget-boolean v13, v0, Lkg/k;->c:Z

    if-nez v13, :cond_191

    invoke-interface {v5}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/CharSequence;

    sget-object v13, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v13

    const v14, 0x7f1301de

    invoke-virtual {v13, v14}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v13

    new-instance v14, Lkg/o0;

    invoke-direct {v14, v0, v1, v2, v12}, Lkg/o0;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    const v17, 0xdffc

    move-object v15, v3

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object v1, v5

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/16 v16, 0x1

    const/4 v8, 0x0

    move-object/from16 v19, v9

    const/4 v9, 0x0

    move-object/from16 v20, v10

    const/4 v10, 0x0

    move-object/from16 v21, v11

    const/4 v11, 0x0

    const/16 v22, 0x0

    const/4 v12, 0x0

    move-object v2, v13

    const/4 v13, 0x0

    move-object/from16 v16, v14

    const/16 v23, 0x1

    const/4 v14, 0x0

    move-object/from16 v24, v15

    const/4 v15, 0x0

    move-object/from16 v0, p4

    move-object/from16 v25, v20

    move-object/from16 v26, v24

    invoke-static/range {v0 .. v17}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v4, p4

    move-object/from16 v6, p5

    move-object/from16 v7, p6

    move-object/from16 v9, v19

    move-object/from16 v11, v21

    move-object/from16 v10, v25

    move-object/from16 v3, v26

    const/4 v8, 0x1

    const/4 v12, 0x0

    goto :goto_11a

    :cond_191
    move-object/from16 v26, v3

    move-object/from16 v19, v9

    move-object/from16 v25, v10

    move-object/from16 v21, v11

    const/16 v22, 0x0

    const/16 v23, 0x1

    invoke-interface {v5}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v0

    move-object/from16 v8, v26

    invoke-static {v8, v0}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1b1

    new-instance v9, Lgg/a;

    const/16 v0, 0x2d

    invoke-direct {v9, v0}, Lgg/a;-><init>(I)V

    goto :goto_1b3

    :cond_1b1
    move-object/from16 v9, v19

    :goto_1b3
    invoke-interface {v5}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    move-object v10, v0

    check-cast v10, Ljava/lang/String;

    invoke-interface {v5}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v0

    move-object/from16 v11, v25

    invoke-static {v0, v11}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v12

    new-instance v0, Lkg/p0;

    move-object/from16 v6, p1

    move-object/from16 v4, p2

    move-object/from16 v7, p4

    move-object/from16 v1, p5

    move-object/from16 v3, p6

    move-object v2, v5

    move-object/from16 v5, p0

    invoke-direct/range {v0 .. v7}, Lkg/p0;-><init>(Lkg/g3;Ljava/util/Map$Entry;Lcg/z;Lkg/z0;Lkg/k;Lkg/z0;Lsh/h;)V

    const/16 v17, 0x7b7e

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object/from16 v24, v8

    move-object v8, v9

    const/4 v9, 0x0

    move-object v1, v10

    const/4 v10, 0x0

    move-object v11, v12

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    move-object/from16 v16, v0

    move-object/from16 v0, p4

    invoke-static/range {v0 .. v17}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v6, p5

    move-object/from16 v7, p6

    move-object v4, v0

    move-object/from16 v9, v19

    move-object/from16 v11, v21

    move-object/from16 v3, v24

    move-object/from16 v10, v25

    const/4 v8, 0x1

    const/4 v12, 0x0

    move-object/from16 v0, p0

    goto/16 :goto_11a

    :cond_20b
    move-object v1, v0

    move-object v0, v4

    iget-object v1, v1, Lkg/k;->a:Landroid/app/Activity;

    invoke-virtual {v0, v1}, Lsh/h;->g(Landroid/app/Activity;)V

    return-void
.end method

.method public static synthetic j(Lkg/k;Lkg/z0;Lkg/z0;Ljava/util/Map;Lsh/h;Lkg/g3;Lcg/z;I)V
    .registers 10

    and-int/lit8 v0, p7, 0x20

    const/4 v1, 0x0

    if-eqz v0, :cond_6

    move-object p5, v1

    :cond_6
    and-int/lit8 p7, p7, 0x40

    if-eqz p7, :cond_b

    move-object p6, v1

    :cond_b
    const/4 p7, 0x0

    invoke-static/range {p0 .. p7}, Lkg/v0;->i(Lkg/k;Lkg/z0;Lkg/z0;Ljava/util/Map;Lsh/h;Lkg/g3;Lcg/z;Z)V

    return-void
.end method

.method public static k(Lkg/k;Lkg/z0;)Lah/t2;
    .registers 4

    iget-object v0, p1, Lkg/z0;->r:Lpc/l;

    if-nez v0, :cond_6

    const/4 p0, 0x0

    return-object p0

    :cond_6
    new-instance v0, Lah/t2;

    const/4 v1, 0x1

    invoke-direct {v0, v1, p1, p0}, Lah/t2;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    return-object v0
.end method

###### Class kg.v0.a (kg.v0$a)
.class public final Lkg/v0$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# static fields
.field public static final a:Z

.field public static final b:Z

.field public static final c:Z

.field public static final d:Z

.field public static final e:Ldc/v;

.field public static final f:Ldc/u;

.field public static final g:Ldc/u;

.field public static final h:Ldc/v;

.field public static i:Z

.field public static final j:Z

.field public static final k:Z

.field public static l:Z

.field public static final m:Z

.field public static final n:Z

.field public static final o:Z

.field public static final p:Z

.field public static final q:Z


# direct methods
.method static constructor <clinit>()V
    .registers 4

    sget-boolean v0, Lstudio/scillarium/ottnavigator/a;->f:Z

    const/4 v1, 0x1

    xor-int/2addr v0, v1

    sput-boolean v0, Lkg/v0$a;->a:Z

    sput-boolean v1, Lkg/v0$a;->b:Z

    sput-boolean v0, Lkg/v0$a;->c:Z

    sput-boolean v0, Lkg/v0$a;->d:Z

    sget-object v2, Ldc/v;->a:Ldc/v;

    sput-object v2, Lkg/v0$a;->e:Ldc/v;

    sget-object v3, Ldc/u;->a:Ldc/u;

    sput-object v3, Lkg/v0$a;->f:Ldc/u;

    sput-object v3, Lkg/v0$a;->g:Ldc/u;

    sput-object v2, Lkg/v0$a;->h:Ldc/v;

    sput-boolean v0, Lkg/v0$a;->j:Z

    sput-boolean v0, Lkg/v0$a;->k:Z

    sput-boolean v1, Lkg/v0$a;->m:Z

    sput-boolean v1, Lkg/v0$a;->n:Z

    sput-boolean v1, Lkg/v0$a;->o:Z

    sput-boolean v1, Lkg/v0$a;->p:Z

    sput-boolean v1, Lkg/v0$a;->q:Z

    return-void
.end method

###### Class kg.v0.b (kg.v0$b)
.class public final Lkg/v0$b;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Ljava/util/Comparator;"
    }
.end annotation


# virtual methods
.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;TT;)I"
        }
    .end annotation

    check-cast p1, Lcc/j;

    iget-object p1, p1, Lcc/j;->b:Ljava/lang/Object;

    check-cast p1, Ljava/lang/String;

    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-nez v0, :cond_d

    goto :goto_15

    :cond_d
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    :goto_15
    check-cast p2, Lcc/j;

    iget-object p2, p2, Lcc/j;->b:Ljava/lang/Object;

    check-cast p2, Ljava/lang/String;

    invoke-interface {p2}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-nez v0, :cond_22

    goto :goto_2a

    :cond_22
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p2

    :goto_2a
    invoke-static {p1, p2}, Lcom/google/android/gms/common/api/internal/n;->b(Ljava/lang/Comparable;Ljava/lang/Comparable;)I

    move-result p1

    return p1
.end method

###### Class kg.v0.c (kg.v0$c)
.class public final Lkg/v0$c;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lkg/k;


# direct methods
.method public constructor <init>(Lkg/k;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lkg/v0$c;->a:Lkg/k;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    :try_start_0
    iget-object v0, p0, Lkg/v0$c;->a:Lkg/k;

    iget-object v0, v0, Lkg/k;->a:Landroid/app/Activity;

    check-cast v0, Lstudio/scillarium/ottnavigator/MainActivity;

    invoke-virtual {v0}, Lstudio/scillarium/ottnavigator/MainActivity;->p()Lstudio/scillarium/ottnavigator/c;

    move-result-object v0

    if-eqz v0, :cond_12

    invoke-virtual {v0}, Lstudio/scillarium/ottnavigator/c;->h0()V
    :try_end_f
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_f} :catch_10

    return-void

    :catch_10
    move-exception v0

    goto :goto_13

    :cond_12
    return-void

    :goto_13
    const/4 v1, 0x0

    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method

###### Class kg.v0.d (kg.v0$d)
.class public final Lkg/v0$d;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lkg/k;


# direct methods
.method public constructor <init>(Lkg/k;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lkg/v0$d;->a:Lkg/k;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    :try_start_0
    iget-object v0, p0, Lkg/v0$d;->a:Lkg/k;

    iget-object v0, v0, Lkg/k;->a:Landroid/app/Activity;

    check-cast v0, Lstudio/scillarium/ottnavigator/MainActivity;

    invoke-virtual {v0}, Lstudio/scillarium/ottnavigator/MainActivity;->p()Lstudio/scillarium/ottnavigator/c;

    move-result-object v0

    if-eqz v0, :cond_12

    invoke-virtual {v0}, Lstudio/scillarium/ottnavigator/c;->h0()V
    :try_end_f
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_f} :catch_10

    return-void

    :catch_10
    move-exception v0

    goto :goto_13

    :cond_12
    return-void

    :goto_13
    const/4 v1, 0x0

    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method

###### Class kg.v0.e (kg.v0$e)
.class public final Lkg/v0$e;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic a:Landroid/app/Activity;


# direct methods
.method public constructor <init>(Landroid/app/Activity;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lkg/v0$e;->a:Landroid/app/Activity;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    :try_start_0
    sget-object v0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    invoke-virtual {v0}, Lstudio/scillarium/ottnavigator/b;->g()[I

    move-result-object v0

    const/4 v1, 0x0

    aget v0, v0, v1

    if-nez v0, :cond_1c

    sget-object v0, Lvh/h1;->a:Lvh/h1;

    iget-object v1, p0, Lkg/v0$e;->a:Landroid/app/Activity;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v1}, Lvh/h1;->b(Landroid/content/Context;)V
    :try_end_19
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_19} :catch_1a

    return-void

    :catch_1a
    move-exception v0

    goto :goto_1d

    :cond_1c
    return-void

    :goto_1d
    const/4 v1, 0x0

    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method

###### Class kg.e0 (kg.e0)
.class public final synthetic Lkg/e0;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Lkg/k;

.field public final synthetic c:Lkg/z0;

.field public final synthetic d:Lsh/h;


# direct methods
.method public synthetic constructor <init>(Lkg/k;Lkg/z0;Lsh/h;I)V
    .registers 5

    iput p4, p0, Lkg/e0;->a:I

    iput-object p1, p0, Lkg/e0;->b:Lkg/k;

    iput-object p2, p0, Lkg/e0;->c:Lkg/z0;

    iput-object p3, p0, Lkg/e0;->d:Lsh/h;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 4

    iget v0, p0, Lkg/e0;->a:I

    packed-switch v0, :pswitch_data_20

    iget-object v0, p0, Lkg/e0;->c:Lkg/z0;

    iget-object v1, p0, Lkg/e0;->d:Lsh/h;

    iget-object v2, p0, Lkg/e0;->b:Lkg/k;

    invoke-static {v2, v0, v1}, Lkg/v0;->d(Lkg/k;Lkg/z0;Lsh/h;)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0

    :pswitch_14
    iget-object v0, p0, Lkg/e0;->c:Lkg/z0;

    iget-object v1, p0, Lkg/e0;->d:Lsh/h;

    iget-object v2, p0, Lkg/e0;->b:Lkg/k;

    invoke-static {v2, v0, v1}, Lkg/v0;->d(Lkg/k;Lkg/z0;Lsh/h;)Z

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_data_20
    .packed-switch 0x0
        :pswitch_14
    .end packed-switch
.end method

###### Class kg.j0 (kg.j0)
.class public final synthetic Lkg/j0;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:Lkg/z0;

.field public final synthetic b:Lkg/k;

.field public final synthetic c:Lkg/z0;

.field public final synthetic d:Ljava/util/Map;

.field public final synthetic e:Lsh/h;

.field public final synthetic f:Lkg/z0;


# direct methods
.method public synthetic constructor <init>(Lkg/z0;Lkg/k;Lkg/z0;Ljava/util/Map;Lsh/h;Lkg/z0;)V
    .registers 7

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lkg/j0;->a:Lkg/z0;

    iput-object p2, p0, Lkg/j0;->b:Lkg/k;

    iput-object p3, p0, Lkg/j0;->c:Lkg/z0;

    iput-object p4, p0, Lkg/j0;->d:Ljava/util/Map;

    iput-object p5, p0, Lkg/j0;->e:Lsh/h;

    iput-object p6, p0, Lkg/j0;->f:Lkg/z0;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 9

    iget-object v2, p0, Lkg/j0;->a:Lkg/z0;

    iget-object v0, v2, Lkg/z0;->p:Lpc/l;

    move-object v1, v0

    iget-object v0, p0, Lkg/j0;->b:Lkg/k;

    move-object v3, v1

    iget-object v1, p0, Lkg/j0;->c:Lkg/z0;

    if-eqz v3, :cond_1a

    new-instance v2, Lkg/s0;

    const/4 v4, 0x0

    iget-object v5, p0, Lkg/j0;->f:Lkg/z0;

    invoke-direct {v2, v0, v1, v5, v4}, Lkg/s0;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    iput-object v2, v0, Lkg/k;->j:Lpc/a;

    invoke-interface {v3, v0}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_26

    :cond_1a
    iget-object v5, v2, Lkg/z0;->h:Lkg/g3;

    const/4 v6, 0x0

    const/16 v7, 0xc0

    iget-object v3, p0, Lkg/j0;->d:Ljava/util/Map;

    iget-object v4, p0, Lkg/j0;->e:Lsh/h;

    invoke-static/range {v0 .. v7}, Lkg/v0;->j(Lkg/k;Lkg/z0;Lkg/z0;Ljava/util/Map;Lsh/h;Lkg/g3;Lcg/z;I)V

    :goto_26
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0
.end method

###### Class kg.m0 (kg.m0)
.class public final synthetic Lkg/m0;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:Lkg/k;

.field public final synthetic b:Lkg/z0;

.field public final synthetic c:Lkg/z0;

.field public final synthetic d:Ljava/util/Map;

.field public final synthetic e:Lsh/h;

.field public final synthetic f:Lkg/g3;

.field public final synthetic g:Lcg/z;


# direct methods
.method public synthetic constructor <init>(Lkg/k;Lkg/z0;Lkg/z0;Ljava/util/Map;Lsh/h;Lkg/g3;Lcg/z;)V
    .registers 8

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lkg/m0;->a:Lkg/k;

    iput-object p2, p0, Lkg/m0;->b:Lkg/z0;

    iput-object p3, p0, Lkg/m0;->c:Lkg/z0;

    iput-object p4, p0, Lkg/m0;->d:Ljava/util/Map;

    iput-object p5, p0, Lkg/m0;->e:Lsh/h;

    iput-object p6, p0, Lkg/m0;->f:Lkg/g3;

    iput-object p7, p0, Lkg/m0;->g:Lcg/z;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 9

    iget-object v6, p0, Lkg/m0;->g:Lcg/z;

    const/4 v7, 0x1

    iget-object v0, p0, Lkg/m0;->a:Lkg/k;

    iget-object v1, p0, Lkg/m0;->b:Lkg/z0;

    iget-object v2, p0, Lkg/m0;->c:Lkg/z0;

    iget-object v3, p0, Lkg/m0;->d:Ljava/util/Map;

    iget-object v4, p0, Lkg/m0;->e:Lsh/h;

    iget-object v5, p0, Lkg/m0;->f:Lkg/g3;

    invoke-static/range {v0 .. v7}, Lkg/v0;->i(Lkg/k;Lkg/z0;Lkg/z0;Ljava/util/Map;Lsh/h;Lkg/g3;Lcg/z;Z)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0
.end method

###### Class kg.p0 (kg.p0)
.class public final synthetic Lkg/p0;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:Lkg/g3;

.field public final synthetic b:Ljava/util/Map$Entry;

.field public final synthetic c:Lcg/z;

.field public final synthetic d:Lkg/z0;

.field public final synthetic e:Lkg/k;

.field public final synthetic f:Lkg/z0;

.field public final synthetic g:Lsh/h;


# direct methods
.method public synthetic constructor <init>(Lkg/g3;Ljava/util/Map$Entry;Lcg/z;Lkg/z0;Lkg/k;Lkg/z0;Lsh/h;)V
    .registers 8

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lkg/p0;->a:Lkg/g3;

    iput-object p2, p0, Lkg/p0;->b:Ljava/util/Map$Entry;

    iput-object p3, p0, Lkg/p0;->c:Lcg/z;

    iput-object p4, p0, Lkg/p0;->d:Lkg/z0;

    iput-object p5, p0, Lkg/p0;->e:Lkg/k;

    iput-object p6, p0, Lkg/p0;->f:Lkg/z0;

    iput-object p7, p0, Lkg/p0;->g:Lsh/h;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 7

    iget-object v0, p0, Lkg/p0;->a:Lkg/g3;

    iget-object v1, p0, Lkg/p0;->b:Ljava/util/Map$Entry;

    if-eqz v0, :cond_15

    sget-object v2, Lkg/g3;->i:Lkg/g3$a;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    invoke-static {v2, v0, v1}, Lkg/g3$a;->c(Lkg/g3$a;Lkg/g3;Ljava/lang/Object;)V

    iget-object v0, v0, Lkg/g3;->a:Ljava/lang/String;

    invoke-static {v0}, Log/b0;->h(Ljava/lang/String;)V

    goto :goto_20

    :cond_15
    iget-object v0, p0, Lkg/p0;->c:Lcg/z;

    if-eqz v0, :cond_20

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcg/z;->e(Ljava/lang/Object;)V

    :cond_20
    :goto_20
    iget-object v0, p0, Lkg/p0;->d:Lkg/z0;

    iget-object v1, v0, Lkg/z0;->o:Lpc/l;

    iget-object v2, p0, Lkg/p0;->e:Lkg/k;

    if-eqz v1, :cond_2b

    invoke-interface {v1, v2}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_2b
    iget-object v1, p0, Lkg/p0;->f:Lkg/z0;

    iget-object v3, p0, Lkg/p0;->g:Lsh/h;

    invoke-static {v2, v1, v0, v3}, Lkg/v0;->e(Lkg/k;Lkg/z0;Lkg/z0;Lsh/h;)V

    iget-object v0, v2, Lkg/k;->a:Landroid/app/Activity;

    instance-of v0, v0, Lstudio/scillarium/ottnavigator/MainActivity;

    if-eqz v0, :cond_65

    sget-object v0, Lag/g0;->c:Lcc/n;

    const/4 v0, -0x1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v0

    new-instance v3, Lkg/y0;

    invoke-direct {v3, v2}, Lkg/y0;-><init>(Lkg/k;)V

    const-wide/16 v4, 0x0

    cmp-long v2, v0, v4

    if-gtz v2, :cond_5a

    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Handler;

    invoke-virtual {v0, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_65

    :cond_5a
    sget-object v2, Lag/g0;->c:Lcc/n;

    invoke-virtual {v2}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/Handler;

    invoke-virtual {v2, v3, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_65
    :goto_65
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0
.end method
