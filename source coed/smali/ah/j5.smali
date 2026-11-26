###### Class ah.j5 (ah.j5)
.class public final synthetic Lah/j5;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;

.field public final synthetic c:Ljava/lang/Object;

.field public final synthetic d:Ljava/lang/Object;

.field public final synthetic e:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V
    .registers 6

    iput p5, p0, Lah/j5;->a:I

    iput-object p1, p0, Lah/j5;->b:Ljava/lang/Object;

    iput-object p2, p0, Lah/j5;->c:Ljava/lang/Object;

    iput-object p3, p0, Lah/j5;->d:Ljava/lang/Object;

    iput-object p4, p0, Lah/j5;->e:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 29

    move-object/from16 v0, p0

    iget v1, v0, Lah/j5;->a:I

    const/4 v2, 0x2

    packed-switch v1, :pswitch_data_1c6

    iget-object v1, v0, Lah/j5;->b:Ljava/lang/Object;

    move-object v6, v1

    check-cast v6, Landroid/app/Activity;

    iget-object v1, v0, Lah/j5;->c:Ljava/lang/Object;

    move-object v7, v1

    check-cast v7, Lng/c;

    iget-object v1, v0, Lah/j5;->d:Ljava/lang/Object;

    move-object v8, v1

    check-cast v8, Lpc/a;

    iget-object v1, v0, Lah/j5;->e:Ljava/lang/Object;

    move-object v9, v1

    check-cast v9, Lpc/l;

    new-instance v10, Lsh/h;

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    const v4, 0x7f13013e

    invoke-virtual {v1, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    const-wide v4, 0x721300000000L

    sget-object v11, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v4, v5, v11}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    new-instance v4, Loh/a;

    const/4 v5, 0x1

    invoke-direct/range {v4 .. v9}, Loh/a;-><init>(ILandroid/app/Activity;Lng/c;Lpc/a;Lpc/l;)V

    const/4 v5, 0x4

    invoke-direct {v10, v1, v4, v5}, Lsh/h;-><init>(Ljava/lang/String;Lpc/a;I)V

    sget-object v1, Log/i;->d:Lcc/n;

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Log/i;

    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    array-length v5, v1

    const/4 v3, 0x0

    :goto_4e
    if-ge v3, v5, :cond_5e

    aget-object v9, v1, v3

    invoke-virtual {v9}, Log/i;->k()Z

    move-result v11

    if-nez v11, :cond_5b

    invoke-virtual {v4, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_5b
    add-int/lit8 v3, v3, 0x1

    goto :goto_4e

    :cond_5e
    new-instance v1, Loh/u$a;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    invoke-static {v4, v1}, Ldc/s;->r0(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object v1

    check-cast v1, Ljava/lang/Iterable;

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_6d
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_a7

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Log/i;

    invoke-virtual {v3}, Ljava/lang/Enum;->name()Ljava/lang/String;

    move-result-object v11

    iget v4, v3, Log/i;->b:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v17

    new-instance v4, Ljg/q1;

    invoke-direct {v4, v7, v3, v8, v2}, Ljg/q1;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    const v27, 0xff9e

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    move-object/from16 v26, v4

    invoke-static/range {v10 .. v27}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    goto :goto_6d

    :cond_a7
    invoke-virtual {v10, v6}, Lsh/h;->g(Landroid/app/Activity;)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_ad
    iget-object v1, v0, Lah/j5;->b:Ljava/lang/Object;

    check-cast v1, Ljh/j;

    iget-object v4, v0, Lah/j5;->c:Ljava/lang/Object;

    check-cast v4, Lfg/c;

    iget-object v5, v0, Lah/j5;->d:Ljava/lang/Object;

    check-cast v5, Lng/h;

    iget-object v6, v0, Lah/j5;->e:Ljava/lang/Object;

    check-cast v6, Ljava/lang/Integer;

    invoke-static {v1, v4, v5}, Lah/k5;->a(Ljh/j;Lfg/c;Lng/h;)Ljava/lang/String;

    move-result-object v8

    if-nez v8, :cond_c7

    sget-object v1, Lcc/r;->a:Lcc/r;

    goto/16 :goto_1c4

    :cond_c7
    if-eqz v1, :cond_d2

    iget-object v4, v1, Ljh/j;->c:Lfg/c;

    iget v1, v1, Ljh/j;->e:I

    const/4 v2, 0x3

    move v13, v1

    move-object v14, v4

    const/4 v9, 0x3

    goto :goto_107

    :cond_d2
    if-eqz v4, :cond_eb

    sget-object v1, Lah/e2;->a:Lah/e2;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v1, Lah/e2;->e:Lah/i0;

    iget-object v5, v4, Lfg/c;->i:Ljava/lang/String;

    invoke-static {v1, v5}, Lah/i0;->h(Lah/i0;Ljava/lang/String;)Lng/e;

    move-result-object v1

    if-eqz v1, :cond_e6

    iget v1, v1, Lng/e;->m:I

    goto :goto_e7

    :cond_e6
    const/4 v1, 0x0

    :goto_e7
    move v13, v1

    move-object v14, v4

    const/4 v9, 0x2

    goto :goto_107

    :cond_eb
    if-eqz v5, :cond_1c2

    invoke-virtual {v5}, Lng/h;->A()Lfg/c;

    move-result-object v4

    sget-object v1, Lah/e2;->a:Lah/e2;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v1, Lah/e2;->e:Lah/i0;

    iget-object v2, v5, Lng/h;->a:Ljava/lang/String;

    invoke-static {v1, v2}, Lah/i0;->h(Lah/i0;Ljava/lang/String;)Lng/e;

    move-result-object v1

    if-eqz v1, :cond_103

    iget v1, v1, Lng/e;->m:I

    goto :goto_104

    :cond_103
    const/4 v1, 0x0

    :goto_104
    move v13, v1

    move-object v14, v4

    const/4 v9, 0x1

    :goto_107
    sget-object v1, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    sget-wide v4, Lag/g0;->a:J

    add-long/2addr v1, v4

    const/16 v4, 0x5a

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {v4}, Lag/h0;->r(Ljava/lang/Number;)J

    move-result-wide v4

    sub-long/2addr v1, v4

    sget-object v4, Lah/k5;->a:Ljava/util/List;

    const/4 v5, 0x0

    if-nez v4, :cond_137

    sget-object v4, Lcg/l;->m:Lcg/l;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v4, v5}, Lcg/k;->b(Lcg/l;Ljava/lang/String;)Lcg/w;

    move-result-object v4

    if-eqz v4, :cond_134

    iget-object v4, v4, Lcg/w;->d:Lcg/r;

    check-cast v4, Lcg/v;

    if-eqz v4, :cond_134

    iget-object v4, v4, Lcg/v;->b:Ljava/util/ArrayList;

    goto :goto_135

    :cond_134
    move-object v4, v5

    :goto_135
    sput-object v4, Lah/k5;->a:Ljava/util/List;

    :cond_137
    if-eqz v4, :cond_179

    check-cast v4, Ljava/lang/Iterable;

    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    const/4 v11, 0x0

    :goto_145
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_16f

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    move-object v15, v12

    check-cast v15, Lcg/v$a;

    iget-object v3, v15, Lcg/v$a;->a:Ljava/lang/String;

    invoke-static {v3, v8}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_15f

    iget v11, v15, Lcg/v$a;->d:I

    move-object v3, v8

    :goto_15d
    const/4 v7, 0x0

    goto :goto_168

    :cond_15f
    move-object v3, v8

    iget-wide v7, v15, Lcg/v$a;->c:J

    cmp-long v15, v7, v1

    if-gez v15, :cond_167

    goto :goto_15d

    :cond_167
    const/4 v7, 0x1

    :goto_168
    if-eqz v7, :cond_16d

    invoke-virtual {v10, v12}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_16d
    move-object v8, v3

    goto :goto_145

    :cond_16f
    move-object v3, v8

    const/16 v1, 0x1f8

    invoke-static {v10, v1}, Ldc/s;->s0(Ljava/lang/Iterable;I)Ljava/util/List;

    move-result-object v1

    move/from16 v16, v11

    goto :goto_17e

    :cond_179
    move-object v3, v8

    sget-object v1, Ldc/u;->a:Ldc/u;

    const/16 v16, 0x0

    :goto_17e
    if-eqz v6, :cond_190

    invoke-virtual {v6}, Ljava/lang/Number;->intValue()I

    move-result v2

    const/16 v4, 0x1e

    if-le v2, v4, :cond_189

    goto :goto_18a

    :cond_189
    move-object v6, v5

    :goto_18a
    if-eqz v6, :cond_190

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v16

    :cond_190
    move/from16 v12, v16

    new-instance v7, Lcg/v$a;

    sget-object v2, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v10

    sget-wide v15, Lag/g0;->a:J

    add-long/2addr v10, v15

    move-object v8, v3

    invoke-direct/range {v7 .. v14}, Lcg/v$a;-><init>(Ljava/lang/String;BJIILfg/c;)V

    invoke-static {v7}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    check-cast v2, Ljava/util/Collection;

    check-cast v1, Ljava/lang/Iterable;

    invoke-static {v1, v2}, Ldc/s;->l0(Ljava/lang/Iterable;Ljava/util/Collection;)Ljava/util/ArrayList;

    move-result-object v1

    new-instance v2, Lcg/v;

    invoke-direct {v2, v1}, Lcg/v;-><init>(Ljava/util/ArrayList;)V

    sput-object v1, Lah/k5;->a:Ljava/util/List;

    sget-object v1, Lcg/l;->m:Lcg/l;

    new-instance v3, Lcg/w;

    const/4 v4, 0x7

    invoke-direct {v3, v5, v5, v2, v4}, Lcg/w;-><init>(Lfg/c;Ljava/util/Map;Lcg/r;I)V

    invoke-virtual {v1, v3}, Lcg/l;->a(Lcg/w;)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    goto :goto_1c4

    :cond_1c2
    sget-object v1, Lcc/r;->a:Lcc/r;

    :goto_1c4
    return-object v1

    nop

    :pswitch_data_1c6
    .packed-switch 0x0
        :pswitch_ad
    .end packed-switch
.end method
