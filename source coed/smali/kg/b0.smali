###### Class kg.b0 (kg.b0)
.class public final synthetic Lkg/b0;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;

.field public final synthetic c:Ljava/lang/Object;

.field public final synthetic d:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V
    .registers 5

    iput p4, p0, Lkg/b0;->a:I

    iput-object p1, p0, Lkg/b0;->b:Ljava/lang/Object;

    iput-object p2, p0, Lkg/b0;->c:Ljava/lang/Object;

    iput-object p3, p0, Lkg/b0;->d:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;IZ)V
    .registers 6

    iput p4, p0, Lkg/b0;->a:I

    iput-object p1, p0, Lkg/b0;->c:Ljava/lang/Object;

    iput-object p2, p0, Lkg/b0;->b:Ljava/lang/Object;

    iput-object p3, p0, Lkg/b0;->d:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 31

    move-object/from16 v0, p0

    iget v1, v0, Lkg/b0;->a:I

    const/4 v2, 0x4

    const/16 v3, 0xe

    const/4 v4, 0x0

    const/4 v5, 0x1

    const/4 v6, 0x2

    const/4 v7, 0x0

    packed-switch v1, :pswitch_data_29e

    iget-object v1, v0, Lkg/b0;->c:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    iget-object v2, v0, Lkg/b0;->b:Ljava/lang/Object;

    check-cast v2, Ljava/lang/String;

    iget-object v3, v0, Lkg/b0;->d:Ljava/lang/Object;

    check-cast v3, Lpc/l;

    sget-object v4, Lwh/a;->a:Lwh/t0;

    if-eqz v4, :cond_7c

    iget-object v4, v4, Lwh/t0;->a:Ljava/lang/String;

    if-nez v4, :cond_23

    goto :goto_7c

    :cond_23
    sget-object v8, Lxa/j;->a:[Ljava/lang/String;

    const-wide v9, 0x31e00000000L

    invoke-static {v9, v10, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    new-instance v10, Lcc/j;

    invoke-direct {v10, v9, v4}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const-wide v11, 0x32600000000L

    invoke-static {v11, v12, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    new-instance v9, Lcc/j;

    invoke-direct {v9, v4, v1}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    new-array v1, v6, [Lcc/j;

    aput-object v10, v1, v7

    aput-object v9, v1, v5

    invoke-static {v1}, Ldc/b0;->h([Lcc/j;)Ljava/util/LinkedHashMap;

    move-result-object v1

    if-eqz v2, :cond_59

    const-wide v6, 0x32b00000000L

    invoke-static {v6, v7, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v1, v4, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_59
    new-instance v2, Lzf/a;

    const-wide v6, 0x33000000000L

    invoke-static {v6, v7, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-wide v6, 0x33800000000L

    invoke-static {v6, v7, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-direct {v2, v4, v6, v1, v5}, Lzf/a;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Z)V

    new-instance v1, Lah/e4;

    const/4 v4, 0x6

    invoke-direct {v1, v3, v4}, Lah/e4;-><init>(Ljava/lang/Object;I)V

    invoke-static {v1, v2}, Lwh/a;->a(Lpc/l;Lzf/a;)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    goto :goto_7e

    :cond_7c
    :goto_7c
    sget-object v1, Lcc/r;->a:Lcc/r;

    :goto_7e
    return-object v1

    :pswitch_7f
    iget-object v1, v0, Lkg/b0;->c:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    iget-object v2, v0, Lkg/b0;->b:Ljava/lang/Object;

    check-cast v2, Lvh/r0;

    iget-object v5, v0, Lkg/b0;->d:Ljava/lang/Object;

    check-cast v5, Ljava/lang/String;

    new-instance v8, Lsh/a3;

    invoke-direct {v8, v1, v7, v4, v3}, Lsh/a3;-><init>(Ljava/lang/String;ZLhh/p;I)V

    iget-object v1, v2, Lvh/r0;->b:Log/a0$a;

    iget-object v1, v1, Log/a0$a;->m:Lag/z;

    invoke-virtual {v1, v5}, Lag/z;->d(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v8, v1, v6}, Lsh/a3;->p(Lsh/a3;Ljava/lang/CharSequence;I)V

    iget-object v1, v2, Lvh/r0;->a:Landroid/app/Activity;

    new-instance v4, Lah/y0;

    invoke-direct {v4, v2, v3}, Lah/y0;-><init>(Ljava/lang/Object;I)V

    new-instance v3, Lhh/d;

    const/4 v6, 0x5

    invoke-direct {v3, v6, v2, v5}, Lhh/d;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v8, v1, v4, v3}, Lsh/a3;->q(Landroid/app/Activity;Lpc/a;Lpc/l;)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_b0
    iget-object v1, v0, Lkg/b0;->b:Ljava/lang/Object;

    check-cast v1, Landroid/app/Activity;

    iget-object v5, v0, Lkg/b0;->c:Ljava/lang/Object;

    check-cast v5, Lng/e;

    iget-object v8, v0, Lkg/b0;->d:Ljava/lang/Object;

    check-cast v8, Lng/a;

    new-instance v9, Lsh/a3;

    sget-object v10, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v10

    const v11, 0x7f130026

    invoke-virtual {v10, v11}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v10

    invoke-direct {v9, v10, v7, v4, v3}, Lsh/a3;-><init>(Ljava/lang/String;ZLhh/p;I)V

    new-instance v3, Llh/u;

    invoke-direct {v3, v1, v5, v8, v2}, Llh/u;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    new-instance v2, Lkg/j1;

    invoke-direct {v2, v1, v5, v8, v6}, Lkg/j1;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-virtual {v9, v1, v3, v2}, Lsh/a3;->q(Landroid/app/Activity;Lpc/a;Lpc/l;)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_de
    iget-object v1, v0, Lkg/b0;->c:Ljava/lang/Object;

    move-object v9, v1

    check-cast v9, Loh/i1;

    iget-object v1, v0, Lkg/b0;->b:Ljava/lang/Object;

    move-object v10, v1

    check-cast v10, Ljava/util/ArrayList;

    iget-object v1, v0, Lkg/b0;->d:Ljava/lang/Object;

    move-object v11, v1

    check-cast v11, Lhh/v$b;

    new-instance v12, Lsh/h;

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    const v3, 0x7f130067

    invoke-virtual {v1, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    new-instance v3, Lag/i;

    invoke-direct {v3, v9, v10, v11, v2}, Lag/i;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-direct {v12, v1, v3, v2}, Lsh/h;-><init>(Ljava/lang/String;Lpc/a;I)V

    iget-object v1, v9, Loh/i1;->b:Lng/e;

    iget-object v1, v1, Lng/e;->c:Ljava/lang/String;

    invoke-static {v12, v1, v4, v6}, Lsh/h;->h(Lsh/h;Ljava/lang/String;Ljava/lang/Integer;I)V

    const v1, 0x7f1300b4

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v13

    new-instance v1, Lgg/a;

    const/16 v2, 0xc

    invoke-direct {v1, v2}, Lgg/a;-><init>(I)V

    new-instance v2, Llh/f;

    const/4 v3, 0x3

    invoke-direct {v2, v9, v10, v11, v3}, Llh/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    const v29, 0xffde

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    move-object/from16 v18, v1

    move-object/from16 v28, v2

    invoke-static/range {v12 .. v29}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    move-object v1, v12

    new-instance v2, Ljava/util/LinkedHashMap;

    invoke-direct {v2}, Ljava/util/LinkedHashMap;-><init>()V

    invoke-virtual {v10}, Ljava/util/ArrayList;->size()I

    move-result v3

    const/4 v4, 0x0

    :cond_150
    if-ge v4, v3, :cond_19f

    invoke-virtual {v10, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    add-int/lit8 v4, v4, 0x1

    check-cast v6, Lhh/v$a;

    iget-object v6, v6, Lhh/v$a;->b:Ljava/lang/Object;

    check-cast v6, Ljava/lang/Iterable;

    invoke-interface {v6}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_162
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_150

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v12

    if-eqz v12, :cond_197

    invoke-virtual {v8, v7}, Ljava/lang/String;->charAt(I)C

    move-result v8

    invoke-static {v8}, Ljava/lang/Character;->toUpperCase(C)C

    move-result v8

    invoke-static {v8}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v2, v8}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/Integer;

    if-eqz v12, :cond_18d

    invoke-virtual {v12}, Ljava/lang/Integer;->intValue()I

    move-result v12

    goto :goto_18e

    :cond_18d
    const/4 v12, 0x0

    :goto_18e
    add-int/2addr v12, v5

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-interface {v2, v8, v12}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_162

    :cond_197
    new-instance v1, Ljava/util/NoSuchElementException;

    const-string v2, "Char sequence is empty."

    invoke-direct {v1, v2}, Ljava/util/NoSuchElementException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_19f
    invoke-virtual {v2}, Ljava/util/LinkedHashMap;->entrySet()Ljava/util/Set;

    move-result-object v2

    new-instance v3, Loh/f1;

    invoke-direct {v3, v7}, Loh/f1;-><init>(I)V

    invoke-static {v2, v3}, Ldc/s;->r0(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object v2

    check-cast v2, Ljava/lang/Iterable;

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_1b2
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_213

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    move-object v12, v4

    check-cast v12, Ljava/lang/String;

    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->intValue()I

    move-result v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "  ("

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ")"

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    new-instance v8, Loh/f;

    const/4 v13, 0x1

    invoke-direct/range {v8 .. v13}, Loh/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    const v29, 0xfffe

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    move-object v12, v1

    move-object v13, v3

    move-object/from16 v28, v8

    invoke-static/range {v12 .. v29}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    goto :goto_1b2

    :cond_213
    move-object v12, v1

    iget-object v1, v9, Loh/i1;->a:Landroid/app/Activity;

    invoke-virtual {v12, v1}, Lsh/h;->g(Landroid/app/Activity;)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_21c
    iget-object v1, v0, Lkg/b0;->b:Ljava/lang/Object;

    check-cast v1, Lng/c;

    iget-object v2, v0, Lkg/b0;->c:Ljava/lang/Object;

    check-cast v2, Landroid/app/Activity;

    iget-object v3, v0, Lkg/b0;->d:Ljava/lang/Object;

    check-cast v3, Lpc/a;

    invoke-static {v1, v2, v3}, Loh/u;->a(Lng/c;Landroid/app/Activity;Lpc/a;)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_22e
    iget-object v1, v0, Lkg/b0;->b:Ljava/lang/Object;

    check-cast v1, Lmg/h;

    iget-object v2, v0, Lkg/b0;->c:Ljava/lang/Object;

    check-cast v2, Landroid/app/Activity;

    iget-object v3, v0, Lkg/b0;->d:Ljava/lang/Object;

    check-cast v3, Lmg/n;

    new-instance v4, Lsh/x;

    const/16 v5, 0xa

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Number;->longValue()J

    move-result-wide v5

    invoke-direct {v4, v2, v5, v6}, Lsh/x;-><init>(Landroid/app/Activity;J)V

    sget-object v5, Lah/e2;->a:Lah/e2;

    new-instance v6, Lmg/d;

    invoke-direct {v6, v3, v4, v2, v1}, Lmg/d;-><init>(Lmg/n;Lsh/x;Landroid/app/Activity;Lmg/h;)V

    invoke-static {v5, v6}, Lah/e2;->f(Lah/e2;Lpc/a;)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_256
    iget-object v1, v0, Lkg/b0;->b:Ljava/lang/Object;

    check-cast v1, Lcg/z;

    iget-object v2, v0, Lkg/b0;->c:Ljava/lang/Object;

    check-cast v2, Ljava/util/Map$Entry;

    iget-object v3, v0, Lkg/b0;->d:Ljava/lang/Object;

    check-cast v3, Lpc/a;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcg/z;->e(Ljava/lang/Object;)V

    if-eqz v3, :cond_26e

    invoke-interface {v3}, Lpc/a;->invoke()Ljava/lang/Object;

    :cond_26e
    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_271
    iget-object v1, v0, Lkg/b0;->b:Ljava/lang/Object;

    move-object v2, v1

    check-cast v2, Ljava/util/ArrayList;

    iget-object v1, v0, Lkg/b0;->c:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    iget-object v3, v0, Lkg/b0;->d:Ljava/lang/Object;

    move-object v8, v3

    check-cast v8, Lkg/k;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    sget-object v1, Lkg/g3;->i:Lkg/g3$a;

    sget-object v9, Lkg/g3;->m4:Lkg/g3;

    const/4 v6, 0x0

    const/16 v7, 0x3e

    const-string v3, ";"

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-static/range {v2 .. v7}, Ldc/s;->h0(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/String;Lpc/l;I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v9, v2}, Lkg/g3$a;->c(Lkg/g3$a;Lkg/g3;Ljava/lang/Object;)V

    invoke-static {v8}, Lkg/d0;->b(Lkg/k;)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_data_29e
    .packed-switch 0x0
        :pswitch_271
        :pswitch_256
        :pswitch_22e
        :pswitch_21c
        :pswitch_de
        :pswitch_b0
        :pswitch_7f
    .end packed-switch
.end method
