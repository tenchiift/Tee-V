###### Class oh.i (oh.i)
.class public final synthetic Loh/i;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Landroid/app/Activity;

.field public final synthetic c:Llh/f;

.field public final synthetic d:Lcc/n;

.field public final synthetic e:Lpc/a;


# direct methods
.method public synthetic constructor <init>(Landroid/app/Activity;Llh/f;Lcc/n;Lpc/a;)V
    .registers 6

    const/4 v0, 0x1

    iput v0, p0, Loh/i;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Loh/i;->b:Landroid/app/Activity;

    iput-object p2, p0, Loh/i;->c:Llh/f;

    iput-object p3, p0, Loh/i;->d:Lcc/n;

    iput-object p4, p0, Loh/i;->e:Lpc/a;

    return-void
.end method

.method public synthetic constructor <init>(Llh/f;Landroid/app/Activity;Lpc/a;Lcc/n;)V
    .registers 6

    const/4 v0, 0x0

    iput v0, p0, Loh/i;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Loh/i;->c:Llh/f;

    iput-object p2, p0, Loh/i;->b:Landroid/app/Activity;

    iput-object p3, p0, Loh/i;->e:Lpc/a;

    iput-object p4, p0, Loh/i;->d:Lcc/n;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 28

    move-object/from16 v0, p0

    iget v1, v0, Loh/i;->a:I

    const/4 v2, 0x1

    const/4 v3, 0x4

    sget-object v4, Lxa/k;->a:[Ljava/lang/String;

    iget-object v5, v0, Loh/i;->e:Lpc/a;

    iget-object v6, v0, Loh/i;->d:Lcc/n;

    iget-object v7, v0, Loh/i;->c:Llh/f;

    iget-object v8, v0, Loh/i;->b:Landroid/app/Activity;

    packed-switch v1, :pswitch_data_ca

    new-instance v1, Llh/t;

    invoke-virtual {v6}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/util/List;

    sget-object v10, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v10

    const v11, 0x7f130134

    invoke-virtual {v10, v11}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    const-wide v10, 0x730100000000L

    invoke-static {v10, v11, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    new-instance v4, Log/p;

    invoke-direct {v4, v3}, Log/p;-><init>(I)V

    invoke-direct {v1, v8, v9, v7, v4}, Llh/t;-><init>(Landroid/app/Activity;Ljava/util/List;Lpc/a;Lpc/l;)V

    invoke-virtual {v6}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    check-cast v3, Ljava/lang/Iterable;

    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_48
    :goto_48
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_67

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    move-object v7, v6

    check-cast v7, Lng/e;

    invoke-virtual {v7}, Lng/e;->q()Lah/m1;

    move-result-object v7

    iget-object v7, v7, Lah/m1;->j:Ljava/lang/Boolean;

    sget-object v8, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {v7, v8}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_48

    invoke-virtual {v4, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_48

    :cond_67
    new-instance v3, Lmg/u;

    invoke-direct {v3, v5, v2}, Lmg/u;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {v1, v4, v3}, Llh/t;->b(Ljava/util/Collection;Lpc/p;)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_72
    new-instance v9, Lsh/h;

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    const v10, 0x7f13047d

    invoke-virtual {v1, v10}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    const-wide v10, 0x734000000000L

    invoke-static {v10, v11, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-direct {v9, v1, v7, v3}, Lsh/h;-><init>(Ljava/lang/String;Lpc/a;I)V

    const/16 v1, 0x270f

    const/16 v3, 0x32

    invoke-static {v2, v1, v3}, Lah/s0;->a(III)I

    move-result v1

    if-gt v2, v1, :cond_c3

    :goto_96
    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v10

    new-instance v3, Loh/n;

    invoke-direct {v3, v2, v5, v6}, Loh/n;-><init>(ILpc/a;Lcc/n;)V

    const v26, 0xfffe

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

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    move-object/from16 v25, v3

    invoke-static/range {v9 .. v26}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    if-eq v2, v1, :cond_c3

    add-int/lit8 v2, v2, 0x32

    goto :goto_96

    :cond_c3
    invoke-virtual {v9, v8}, Lsh/h;->g(Landroid/app/Activity;)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    nop

    :pswitch_data_ca
    .packed-switch 0x0
        :pswitch_72
    .end packed-switch
.end method

###### Class oh.n (oh.n)
.class public final synthetic Loh/n;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Lpc/a;

.field public final synthetic c:Lcc/n;


# direct methods
.method public synthetic constructor <init>(ILpc/a;Lcc/n;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Loh/n;->a:I

    iput-object p2, p0, Loh/n;->b:Lpc/a;

    iput-object p3, p0, Loh/n;->c:Lcc/n;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 8

    sget-object v0, Lah/e2;->a:Lah/e2;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, Lah/e2;->i:Lah/v1;

    iget-object v1, p0, Loh/n;->c:Lcc/n;

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    check-cast v1, Ljava/lang/Iterable;

    new-instance v2, Ljava/util/LinkedHashMap;

    invoke-static {v1}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v3

    invoke-static {v3}, Ldc/a0;->c(I)I

    move-result v3

    const/16 v4, 0x10

    if-ge v3, v4, :cond_21

    const/16 v3, 0x10

    :cond_21
    invoke-direct {v2, v3}, Ljava/util/LinkedHashMap;-><init>(I)V

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    iget v3, p0, Loh/n;->a:I

    :goto_2a
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_42

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    move-object v5, v4

    check-cast v5, Lng/e;

    add-int/lit8 v5, v3, 0x1

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v2, v4, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move v3, v5

    goto :goto_2a

    :cond_42
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, Lah/e2;->a:Lah/e2;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, Lah/e2;->e:Lah/i0;

    const/4 v1, 0x0

    const/16 v3, 0x3f

    const/4 v4, 0x0

    invoke-static {v0, v4, v1, v3}, Lah/i0;->l(Lah/i0;Lng/c;ZI)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_5f
    :goto_5f
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_80

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lng/e;

    invoke-virtual {v3}, Lng/e;->q()Lah/m1;

    move-result-object v5

    iget-object v5, v5, Lah/m1;->i:Ljava/lang/Integer;

    if-eqz v5, :cond_79

    new-instance v6, Lcc/j;

    invoke-direct {v6, v5, v3}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_7a

    :cond_79
    move-object v6, v4

    :goto_7a
    if-eqz v6, :cond_5f

    invoke-virtual {v1, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_5f

    :cond_80
    invoke-static {v1}, Ldc/b0;->n(Ljava/lang/Iterable;)Ljava/util/Map;

    move-result-object v0

    invoke-virtual {v2}, Ljava/util/LinkedHashMap;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_8c
    :goto_8c
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_e7

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lng/e;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I

    move-result v2

    invoke-virtual {v3}, Lng/e;->q()Lah/m1;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    iput-object v6, v5, Lah/m1;->i:Ljava/lang/Integer;

    sget-object v5, Lcc/r;->a:Lcc/r;

    sget-object v5, Lah/e2;->a:Lah/e2;

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v5, Lah/e2;->i:Lah/v1;

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v5, v5, Lah/v1;->f:Lah/v1$a;

    sget-object v6, Lag/g0;->c:Lcc/n;

    invoke-virtual {v5}, Lah/v1$a;->a()V

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lng/e;

    if-eqz v2, :cond_8c

    invoke-virtual {v2, v3}, Lng/e;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_8c

    invoke-virtual {v2}, Lng/e;->q()Lah/m1;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iput-object v4, v2, Lah/m1;->i:Ljava/lang/Integer;

    invoke-virtual {v5}, Lah/v1$a;->a()V

    goto :goto_8c

    :cond_e7
    iget-object v0, p0, Loh/n;->b:Lpc/a;

    if-eqz v0, :cond_ee

    invoke-interface {v0}, Lpc/a;->invoke()Ljava/lang/Object;

    :cond_ee
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0
.end method
