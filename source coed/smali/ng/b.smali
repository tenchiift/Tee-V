###### Class ng.b (ng.b)
.class public final Lng/b;
.super Ljava/lang/Object;


# static fields
.field public static final a:Lcc/n;

.field public static final b:Lcc/n;

.field public static final c:Lcc/n;

.field public static final d:Lcc/n;

.field public static final e:Lcc/n;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lcg/y;

    const/16 v1, 0x9

    invoke-direct {v0, v1}, Lcg/y;-><init>(I)V

    new-instance v1, Lcc/n;

    invoke-direct {v1, v0}, Lcc/n;-><init>(Lpc/a;)V

    sput-object v1, Lng/b;->a:Lcc/n;

    new-instance v0, Lbg/b;

    const/16 v1, 0x9

    invoke-direct {v0, v1}, Lbg/b;-><init>(I)V

    new-instance v1, Lcc/n;

    invoke-direct {v1, v0}, Lcc/n;-><init>(Lpc/a;)V

    sput-object v1, Lng/b;->b:Lcc/n;

    new-instance v0, Lbg/c;

    const/16 v1, 0x9

    invoke-direct {v0, v1}, Lbg/c;-><init>(I)V

    new-instance v1, Lcc/n;

    invoke-direct {v1, v0}, Lcc/n;-><init>(Lpc/a;)V

    sput-object v1, Lng/b;->c:Lcc/n;

    new-instance v0, Ldh/c;

    const/16 v1, 0xb

    invoke-direct {v0, v1}, Ldh/c;-><init>(I)V

    new-instance v1, Lcc/n;

    invoke-direct {v1, v0}, Lcc/n;-><init>(Lpc/a;)V

    sput-object v1, Lng/b;->d:Lcc/n;

    new-instance v0, Lgh/j;

    const/16 v1, 0x8

    invoke-direct {v0, v1}, Lgh/j;-><init>(I)V

    new-instance v1, Lcc/n;

    invoke-direct {v1, v0}, Lcc/n;-><init>(Lpc/a;)V

    sput-object v1, Lng/b;->e:Lcc/n;

    return-void
.end method

.method public static a(ILandroid/app/Activity;Lng/c;Lpc/a;Lpc/l;)Z
    .registers 32

    move-object/from16 v0, p1

    move-object/from16 v1, p2

    and-int/lit8 v2, p0, 0x4

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-eqz v2, :cond_c

    const/4 v2, 0x0

    goto :goto_d

    :cond_c
    const/4 v2, 0x1

    :goto_d
    and-int/lit8 v5, p0, 0x8

    const/4 v6, 0x0

    if-eqz v5, :cond_14

    move-object v5, v6

    goto :goto_16

    :cond_14
    move-object/from16 v5, p4

    :goto_16
    and-int/lit8 v7, p0, 0x10

    if-eqz v7, :cond_1c

    move-object v7, v6

    goto :goto_1e

    :cond_1c
    move-object/from16 v7, p3

    :goto_1e
    const-wide v8, 0x19f400000000L

    sget-object v10, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v8, v9, v10}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    if-nez v1, :cond_2c

    goto/16 :goto_f2

    :cond_2c
    iget-object v8, v1, Lng/c;->a:Log/i;

    sget-object v9, Log/i;->t:Log/i;

    if-ne v8, v9, :cond_40

    if-nez v2, :cond_100

    new-instance v1, Lsh/g2;

    new-instance v2, Lng/a;

    const/4 v4, 0x0

    invoke-direct {v2, v7, v4}, Lng/a;-><init>(Lpc/a;I)V

    invoke-direct {v1, v0, v2}, Lsh/g2;-><init>(Landroid/app/Activity;Lpc/a;)V

    return v3

    :cond_40
    sget-object v7, Log/i;->u:Log/i;

    if-ne v8, v7, :cond_ad

    if-nez v2, :cond_100

    if-eqz v5, :cond_100

    new-instance v9, Lsh/h;

    iget-object v2, v1, Lng/c;->b:Ljava/lang/String;

    const/4 v4, 0x2

    invoke-direct {v9, v2, v6, v4}, Lsh/h;-><init>(Ljava/lang/String;Lpc/a;I)V

    iget-object v1, v1, Lng/c;->e:Ljava/util/List;

    if-eqz v1, :cond_a9

    check-cast v1, Ljava/lang/Iterable;

    new-instance v2, Lah/h5;

    const/4 v4, 0x1

    invoke-direct {v2, v4}, Lah/h5;-><init>(I)V

    invoke-static {v1, v2}, Ldc/s;->r0(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object v1

    check-cast v1, Ljava/lang/Iterable;

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_66
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_a9

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lng/c;

    iget-object v10, v2, Lng/c;->b:Ljava/lang/String;

    iget-object v4, v2, Lng/c;->a:Log/i;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget v4, v4, Log/i;->b:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v16

    new-instance v4, Lig/a;

    const/4 v6, 0x2

    invoke-direct {v4, v6, v2, v0}, Lig/a;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    new-instance v6, Ljg/p0;

    const/4 v7, 0x1

    invoke-direct {v6, v7, v5, v2}, Ljg/p0;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    const v26, 0xef9e

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    move-object/from16 v22, v4

    move-object/from16 v25, v6

    invoke-static/range {v9 .. v26}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    goto :goto_66

    :cond_a9
    invoke-virtual {v9, v0}, Lsh/h;->g(Landroid/app/Activity;)V

    return v3

    :cond_ad
    sget-object v6, Log/i;->i:Log/i;

    if-eq v8, v6, :cond_bf

    invoke-virtual {v1}, Lng/c;->p()Lah/r;

    move-result-object v6

    iget-object v6, v6, Lah/r;->h:Ljava/lang/Boolean;

    sget-object v7, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {v6, v7}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_f2

    :cond_bf
    sget-object v6, Lah/e2;->a:Lah/e2;

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v6, Lah/e2;->e:Lah/i0;

    const/16 v7, 0x3e

    invoke-static {v6, v1, v4, v7}, Lah/i0;->l(Lah/i0;Lng/c;ZI)Ljava/util/List;

    move-result-object v6

    check-cast v6, Ljava/lang/Iterable;

    instance-of v7, v6, Ljava/util/Collection;

    if-eqz v7, :cond_dc

    move-object v7, v6

    check-cast v7, Ljava/util/Collection;

    invoke-interface {v7}, Ljava/util/Collection;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_dc

    goto :goto_f3

    :cond_dc
    invoke-interface {v6}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_e0
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_f3

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lng/e;

    invoke-virtual {v7}, Lng/e;->u()Z

    move-result v7

    if-nez v7, :cond_e0

    :cond_f2
    :goto_f2
    return v4

    :cond_f3
    :goto_f3
    if-nez v2, :cond_100

    if-eqz v5, :cond_100

    new-instance v2, Ljg/q0;

    const/4 v4, 0x1

    invoke-direct {v2, v4, v5, v1}, Ljg/q0;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-static {v0, v3, v3, v2}, Lah/x3;->d(Landroid/app/Activity;IZLpc/a;)V

    :cond_100
    return v3
.end method
