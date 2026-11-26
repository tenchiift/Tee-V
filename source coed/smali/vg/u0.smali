###### Class vg.u0 (vg.u0)
.class public final Lvg/u0;
.super Log/m;


# instance fields
.field public b:Ljava/util/LinkedHashMap;


# direct methods
.method public static S()Lag/c0;
    .registers 5

    const-wide v0, 0x47b800000000L

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v3, 0x6

    invoke-static {v3, v0, v1}, Lag/c0$a;->a(ILjava/lang/String;Ljava/lang/String;)Lag/c0;

    move-result-object v0

    const-wide v3, 0x47c400000000L

    invoke-static {v3, v4, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lag/c0;->c(Lag/c0;Ljava/lang/String;)V

    const-wide v3, 0x47c800000000L

    invoke-static {v3, v4, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lag/c0;->c(Lag/c0;Ljava/lang/String;)V

    return-object v0
.end method


# virtual methods
.method public final C(Lng/e;)Ljava/lang/String;
    .registers 4

    const-wide v0, 0x489e00000000L

    sget-object p1, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, p1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public final F()Ljava/util/List;
    .registers 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lng/e;",
            ">;"
        }
    .end annotation

    :try_start_0
    invoke-virtual {p0}, Lvg/u0;->R()Ljava/util/Map;

    move-result-object v0

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    new-instance v2, Ljava/util/ArrayList;

    const/16 v3, 0xa

    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {p0}, Lvg/u0;->Q()Ljava/util/ArrayList;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v4

    const/4 v5, 0x0

    const/4 v6, 0x0

    :goto_1a
    if-ge v6, v4, :cond_b4

    invoke-virtual {v3, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    add-int/lit8 v6, v6, 0x1

    check-cast v7, Lvg/u0$b;

    new-instance v8, Lng/e;

    invoke-direct {v8}, Lng/e;-><init>()V

    iget-object v9, v7, Lvg/u0$b;->a:Ljava/lang/String;

    iget-object v10, v7, Lvg/u0$b;->b:Ljava/lang/String;

    invoke-virtual {v8, v9, v10}, Lng/e;->w(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v9, v7, Lvg/u0$b;->b:Ljava/lang/String;

    iput-object v9, v8, Lng/e;->c:Ljava/lang/String;

    sget-object v10, Lxa/k;->a:[Ljava/lang/String;

    const-wide v11, 0x47d000000000L

    invoke-static {v11, v12, v10}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-static {v9, v10, v5}, Lxc/l;->q(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v9

    if-eqz v9, :cond_56

    iget-object v9, v8, Lng/e;->c:Ljava/lang/String;

    invoke-static {v9, v2}, Landroidx/lifecycle/s;->q(Ljava/lang/String;Ljava/util/ArrayList;)V

    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    invoke-virtual {v8, v9}, Lng/e;->x(Ljava/lang/String;)V

    goto :goto_56

    :catch_54
    move-exception v0

    goto :goto_b5

    :cond_56
    :goto_56
    iget v9, v7, Lvg/u0$b;->c:I

    invoke-static {v9}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v9

    move-object v10, v0

    check-cast v10, Ljava/util/LinkedHashMap;

    invoke-virtual {v10, v9}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lng/c;

    if-nez v9, :cond_68

    goto :goto_1a

    :cond_68
    iput-object v9, v8, Lng/e;->f:Lng/c;

    iget-object v9, v7, Lvg/u0$b;->a:Ljava/lang/String;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "http://tvclub.us/logo/200_115_0/"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v9, ".png"

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    if-eqz v9, :cond_a6

    invoke-static {v9}, Lxc/n;->J(Ljava/lang/CharSequence;)Z

    move-result v10

    if-eqz v10, :cond_8b

    goto :goto_a6

    :cond_8b
    const-string v10, "://"

    invoke-static {v9, v10, v5}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v10

    if-nez v10, :cond_94

    goto :goto_a6

    :cond_94
    const-string v10, "http"

    invoke-static {v9, v10, v5}, Lxc/l;->w(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v10

    if-nez v10, :cond_9d

    goto :goto_a6

    :cond_9d
    invoke-static {v9}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    if-nez v9, :cond_a4

    goto :goto_a6

    :cond_a4
    iput-object v9, v8, Lng/e;->e:Ljava/lang/String;

    :cond_a6
    :goto_a6
    iget v7, v7, Lvg/u0$b;->d:I

    if-lez v7, :cond_ac

    const/4 v7, 0x1

    goto :goto_ad

    :cond_ac
    const/4 v7, 0x0

    :goto_ad
    iput-boolean v7, v8, Lng/e;->k:Z

    invoke-virtual {v1, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_b2
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_b2} :catch_54

    goto/16 :goto_1a

    :cond_b4
    return-object v1

    :goto_b5
    invoke-static {v0}, Log/b0;->b(Ljava/lang/Exception;)V

    sget-object v0, Ldc/u;->a:Ldc/u;

    return-object v0
.end method

.method public final H(Ljava/util/List;Lhh/o;Lhh/n;)V
    .registers 21

    move-object/from16 v1, p0

    const-wide v2, 0x47dc00000000L

    sget-object v6, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v2, v3, v6}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v2, 0x47e500000000L

    invoke-static {v2, v3, v6}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v2, 0x47eb00000000L

    invoke-static {v2, v3, v6}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-object/from16 v0, p1

    check-cast v0, Ljava/lang/Iterable;

    const/16 v2, 0x14

    invoke-static {v0, v2}, Ldc/s;->T(Ljava/lang/Iterable;I)Ljava/util/ArrayList;

    move-result-object v7

    invoke-virtual {v7}, Ljava/util/ArrayList;->size()I

    move-result v8

    const/4 v9, 0x0

    const/4 v0, 0x0

    :goto_2c
    if-ge v0, v8, :cond_e4

    invoke-virtual {v7, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    add-int/lit8 v10, v0, 0x1

    check-cast v2, Ljava/util/List;

    iget-object v0, v1, Log/m;->a:Log/a0$a;

    const/4 v3, 0x0

    if-eqz v0, :cond_3c

    goto :goto_3d

    :cond_3c
    move-object v0, v3

    :goto_3d
    iget-boolean v0, v0, Log/a0$a;->k:Z

    if-nez v0, :cond_43

    goto/16 :goto_e4

    :cond_43
    check-cast v2, Ljava/lang/Iterable;

    invoke-static {v2}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v0

    invoke-static {v0}, Ldc/a0;->c(I)I

    move-result v0

    const/16 v4, 0x10

    if-ge v0, v4, :cond_53

    const/16 v0, 0x10

    :cond_53
    new-instance v4, Ljava/util/LinkedHashMap;

    invoke-direct {v4, v0}, Ljava/util/LinkedHashMap;-><init>(I)V

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_5c
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_6f

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v5, v2

    check-cast v5, Lng/e;

    iget-object v5, v5, Lng/e;->a:Ljava/lang/String;

    invoke-interface {v4, v5, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_5c

    :cond_6f
    invoke-virtual {v4}, Ljava/util/LinkedHashMap;->keySet()Ljava/util/Set;

    move-result-object v11

    const-wide v12, 0x47da00000000L

    invoke-static {v12, v13, v6}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    const/4 v15, 0x0

    const/16 v16, 0x3e

    const/4 v13, 0x0

    const/4 v14, 0x0

    invoke-static/range {v11 .. v16}, Ldc/s;->h0(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/String;Lpc/l;I)Ljava/lang/String;

    move-result-object v2

    sget-object v0, Lkg/g3;->B1:Lkg/g3;

    const/4 v5, 0x1

    invoke-virtual {v0, v5}, Lkg/g3;->l(Z)Z

    move-result v0

    const/4 v11, -0x1

    if-nez v0, :cond_91

    const/4 v0, 0x0

    goto :goto_a5

    :cond_91
    const-wide/high16 v12, 0x4075000000000000L    # 336.0

    double-to-int v0, v12

    div-int/lit8 v0, v0, 0x18

    sget-object v12, Lkg/g3;->K0:Lkg/g3;

    invoke-virtual {v12, v5}, Lkg/g3;->t(Z)J

    move-result-wide v12

    long-to-int v13, v12

    if-lez v13, :cond_a3

    invoke-static {v0, v13}, Ljava/lang/Math;->min(II)I

    move-result v0

    :cond_a3
    mul-int/lit8 v0, v0, -0x1

    :goto_a5
    iget-object v12, v1, Log/m;->a:Log/a0$a;

    if-eqz v12, :cond_aa

    move-object v3, v12

    :cond_aa
    invoke-static {v3}, Lhh/o;->a(Log/a0$a;)Z

    move-result v3

    if-eqz v3, :cond_b9

    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v0

    invoke-static {v11, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    goto :goto_c2

    :cond_b9
    const/4 v3, -0x7

    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v0

    invoke-static {v3, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    :goto_c2
    sget-object v11, Lah/e2;->a:Lah/e2;

    new-instance v3, Luc/f;

    const/4 v12, 0x2

    invoke-direct {v3, v0, v12, v5}, Luc/d;-><init>(III)V

    new-instance v12, Ldc/r;

    invoke-direct {v12, v3}, Ldc/r;-><init>(Ljava/lang/Iterable;)V

    new-instance v0, Lvg/t0;

    move-object/from16 v3, p2

    move-object/from16 v5, p3

    invoke-direct/range {v0 .. v5}, Lvg/t0;-><init>(Lvg/u0;Ljava/lang/String;Lhh/o;Ljava/util/LinkedHashMap;Lhh/n;)V

    invoke-virtual {v11}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v1, 0x3

    invoke-static {v12, v0, v1}, Lah/e2;->b(Lwc/h;Lpc/l;I)Lag/y;

    move-object/from16 v1, p0

    move v0, v10

    goto/16 :goto_2c

    :cond_e4
    :goto_e4
    return-void
.end method

.method public final N()Ljava/lang/String;
    .registers 4

    iget-object v0, p0, Log/m;->a:Log/a0$a;

    const/4 v1, 0x0

    if-eqz v0, :cond_7

    move-object v2, v0

    goto :goto_8

    :cond_7
    move-object v2, v1

    :goto_8
    iget-object v2, v2, Log/a0$a;->f:Ljava/lang/String;

    if-eqz v0, :cond_d

    goto :goto_e

    :cond_d
    move-object v0, v1

    :goto_e
    iget-object v0, v0, Log/a0$a;->g:Ljava/lang/String;

    if-eqz v0, :cond_16

    invoke-static {v0}, La4/b;->j(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :cond_16
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, La4/b;->j(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final O(Lng/e;Ljava/lang/Long;)Ljava/lang/String;
    .registers 13

    new-instance v1, Lkotlin/jvm/internal/a0;

    invoke-direct {v1}, Lkotlin/jvm/internal/a0;-><init>()V

    sget-object v0, Lxa/k;->a:[Ljava/lang/String;

    if-nez p2, :cond_57

    :try_start_9
    invoke-static {}, Lvg/u0;->S()Lag/c0;

    move-result-object p2

    const-wide v2, 0x480e00000000L

    invoke-static {v2, v3, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {p2, v2}, Lag/c0;->c(Lag/c0;Ljava/lang/String;)V

    const-wide v2, 0x481300000000L

    invoke-static {v2, v3, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0}, Lvg/u0;->N()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p2, v3, v2}, Lag/c0;->a(Ljava/lang/Object;Ljava/lang/String;)V

    const-wide v2, 0x481900000000L

    invoke-static {v2, v3, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iget-object p1, p1, Lng/e;->a:Ljava/lang/String;

    invoke-virtual {p2, p1, v2}, Lag/c0;->a(Ljava/lang/Object;Ljava/lang/String;)V

    const-wide v2, 0x481d00000000L

    invoke-static {v2, v3, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-wide v2, 0x482700000000L

    invoke-static {v2, v3, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0, p1}, Lag/c0;->a(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p1, p2, Lag/c0;->a:Landroid/net/Uri$Builder;

    invoke-virtual {p1}, Landroid/net/Uri$Builder;->toString()Ljava/lang/String;

    move-result-object p1

    :goto_52
    move-object v2, p1

    goto :goto_ad

    :catch_54
    move-exception v0

    move-object p1, v0

    goto :goto_be

    :cond_57
    invoke-static {}, Lvg/u0;->S()Lag/c0;

    move-result-object v2

    const-wide v3, 0x482c00000000L

    invoke-static {v3, v4, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lag/c0;->c(Lag/c0;Ljava/lang/String;)V

    const-wide v3, 0x483000000000L

    invoke-static {v3, v4, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0}, Lvg/u0;->N()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4, v3}, Lag/c0;->a(Ljava/lang/Object;Ljava/lang/String;)V

    const-wide v3, 0x483600000000L

    invoke-static {v3, v4, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iget-object p1, p1, Lng/e;->a:Ljava/lang/String;

    invoke-virtual {v2, p1, v3}, Lag/c0;->a(Ljava/lang/Object;Ljava/lang/String;)V

    const-wide v3, 0x483a00000000L

    invoke-static {v3, v4, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p2, p1}, Lag/c0;->a(Ljava/lang/Object;Ljava/lang/String;)V

    const-wide p1, 0x483f00000000L

    invoke-static {p1, p2, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-wide v3, 0x484900000000L

    invoke-static {v3, v4, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v2, p2, p1}, Lag/c0;->a(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p1, v2, Lag/c0;->a:Landroid/net/Uri$Builder;

    invoke-virtual {p1}, Landroid/net/Uri$Builder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_52

    :goto_ad
    new-instance v8, Lgh/i;

    const/4 p1, 0x1

    invoke-direct {v8, v1, p1}, Lgh/i;-><init>(Lkotlin/jvm/internal/a0;I)V

    const/16 v9, 0x3e

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-static/range {v2 .. v9}, Lbg/f;->p(Ljava/lang/String;Ljava/util/Map;ZLpc/p;Lah/e4;Lvg/f0;Lpc/l;I)V
    :try_end_bd
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_bd} :catch_54

    goto :goto_c2

    :goto_be
    const/4 p2, 0x0

    invoke-static {p1, p2}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    :goto_c2
    iget-object p1, v1, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    check-cast p1, Ljava/lang/String;

    return-object p1
.end method

.method public final P(ILjava/lang/String;)Ljava/util/ArrayList;
    .registers 13

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    :try_start_5
    invoke-static {}, Lvg/u0;->S()Lag/c0;

    move-result-object v0

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    const-wide v3, 0x487500000000L    # 3.9360899926615E-310

    invoke-static {v3, v4, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Lag/c0;->c(Lag/c0;Ljava/lang/String;)V

    const-wide v3, 0x487900000000L

    invoke-static {v3, v4, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0}, Lvg/u0;->N()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4, v3}, Lag/c0;->a(Ljava/lang/Object;Ljava/lang/String;)V

    const-wide v3, 0x487f00000000L

    invoke-static {v3, v4, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, p2, v3}, Lag/c0;->a(Ljava/lang/Object;Ljava/lang/String;)V

    const-wide v3, 0x488800000000L

    invoke-static {v3, v4, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1, p2}, Lag/c0;->a(Ljava/lang/Object;Ljava/lang/String;)V

    const-wide p1, 0x488d00000000L

    invoke-static {p1, p2, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-wide v3, 0x489200000000L

    invoke-static {v3, v4, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2, p1}, Lag/c0;->a(Ljava/lang/Object;Ljava/lang/String;)V

    const-wide p1, 0x489400000000L

    invoke-static {p1, p2, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-wide v3, 0x489b00000000L

    invoke-static {v3, v4, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2, p1}, Lag/c0;->a(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p1, v0, Lag/c0;->a:Landroid/net/Uri$Builder;

    invoke-virtual {p1}, Landroid/net/Uri$Builder;->toString()Ljava/lang/String;

    move-result-object v2

    new-instance v8, Lhh/s;

    const/4 p1, 0x1

    invoke-direct {v8, p1, v1}, Lhh/s;-><init>(ILjava/util/ArrayList;)V

    const/16 v9, 0x3e

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-static/range {v2 .. v9}, Lbg/f;->p(Ljava/lang/String;Ljava/util/Map;ZLpc/p;Lah/e4;Lvg/f0;Lpc/l;I)V
    :try_end_83
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_83} :catch_84

    return-object v1

    :catch_84
    move-exception v0

    move-object p1, v0

    const/4 p2, 0x0

    invoke-static {p1, p2}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-object v1
.end method

.method public final Q()Ljava/util/ArrayList;
    .registers 11

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    :try_start_5
    invoke-static {}, Lvg/u0;->S()Lag/c0;

    move-result-object v0

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    const-wide v3, 0x484e00000000L

    invoke-static {v3, v4, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Lag/c0;->c(Lag/c0;Ljava/lang/String;)V

    const-wide v3, 0x485700000000L

    invoke-static {v3, v4, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0}, Lvg/u0;->N()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4, v3}, Lag/c0;->a(Ljava/lang/Object;Ljava/lang/String;)V

    const-wide v3, 0x485d00000000L

    invoke-static {v3, v4, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-wide v4, 0x486100000000L

    invoke-static {v4, v5, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4, v3}, Lag/c0;->a(Ljava/lang/Object;Ljava/lang/String;)V

    const-wide v3, 0x486500000000L

    invoke-static {v3, v4, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-wide v4, 0x486b00000000L

    invoke-static {v4, v5, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4, v3}, Lag/c0;->a(Ljava/lang/Object;Ljava/lang/String;)V

    const-wide v3, 0x486e00000000L

    invoke-static {v3, v4, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-wide v4, 0x487200000000L

    invoke-static {v4, v5, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2, v3}, Lag/c0;->a(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, v0, Lag/c0;->a:Landroid/net/Uri$Builder;

    invoke-virtual {v0}, Landroid/net/Uri$Builder;->toString()Ljava/lang/String;

    move-result-object v2

    new-instance v8, Lhh/e0;

    const/4 v0, 0x6

    invoke-direct {v8, v1, v0}, Lhh/e0;-><init>(Ljava/lang/Object;I)V

    const/16 v9, 0x3e

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-static/range {v2 .. v9}, Lbg/f;->p(Ljava/lang/String;Ljava/util/Map;ZLpc/p;Lah/e4;Lvg/f0;Lpc/l;I)V
    :try_end_7c
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_7c} :catch_7d

    return-object v1

    :catch_7d
    move-exception v0

    const/4 v2, 0x0

    invoke-static {v0, v2}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-object v1
.end method

.method public final R()Ljava/util/Map;
    .registers 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lng/c;",
            ">;"
        }
    .end annotation

    sget-object v1, Lxa/k;->a:[Ljava/lang/String;

    iget-object v0, p0, Lvg/u0;->b:Ljava/util/LinkedHashMap;

    if-eqz v0, :cond_7

    return-object v0

    :cond_7
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    const/4 v3, 0x0

    :try_start_d
    invoke-static {}, Lvg/u0;->S()Lag/c0;

    move-result-object v0

    const-wide v4, 0x480100000000L

    invoke-static {v4, v5, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Lag/c0;->c(Lag/c0;Ljava/lang/String;)V

    const-wide v4, 0x480800000000L

    invoke-static {v4, v5, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0}, Lvg/u0;->N()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5, v4}, Lag/c0;->a(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, v0, Lag/c0;->a:Landroid/net/Uri$Builder;

    invoke-virtual {v0}, Landroid/net/Uri$Builder;->toString()Ljava/lang/String;

    move-result-object v4

    new-instance v10, Ljh/e;

    const/4 v0, 0x7

    invoke-direct {v10, v2, v0}, Ljh/e;-><init>(Ljava/lang/Object;I)V

    const/16 v11, 0x3e

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    invoke-static/range {v4 .. v11}, Lbg/f;->p(Ljava/lang/String;Ljava/util/Map;ZLpc/p;Lah/e4;Lvg/f0;Lpc/l;I)V
    :try_end_43
    .catch Ljava/lang/Exception; {:try_start_d .. :try_end_43} :catch_44

    goto :goto_48

    :catch_44
    move-exception v0

    invoke-static {v0, v3}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    :goto_48
    invoke-static {v2}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v0

    invoke-static {v0}, Ldc/a0;->c(I)I

    move-result v0

    const/16 v4, 0x10

    if-ge v0, v4, :cond_56

    const/16 v0, 0x10

    :cond_56
    new-instance v4, Ljava/util/LinkedHashMap;

    invoke-direct {v4, v0}, Ljava/util/LinkedHashMap;-><init>(I)V

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v5, 0x0

    :goto_60
    if-ge v5, v0, :cond_fe

    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    add-int/lit8 v5, v5, 0x1

    check-cast v6, Lvg/u0$d;

    iget-object v7, v6, Lvg/u0$d;->a:Ljava/lang/String;

    sget-object v8, Lng/d;->f:Lng/d$a;

    iget-object v9, v6, Lvg/u0$d;->b:Ljava/lang/String;

    invoke-static {v8, v9}, Lng/d$a;->b(Lng/d$a;Ljava/lang/String;)Lng/d;

    move-result-object v8

    if-nez v8, :cond_7c

    iget-object v8, v6, Lvg/u0$d;->c:Ljava/lang/String;

    invoke-static {v8, v3}, Lng/d$a;->a(Ljava/lang/String;Lng/d;)Lng/d;

    move-result-object v8

    :cond_7c
    const/4 v9, -0x1

    if-nez v8, :cond_81

    const/4 v10, -0x1

    goto :goto_89

    :cond_81
    sget-object v10, Lvg/u0$e;->a:[I

    invoke-virtual {v8}, Ljava/lang/Enum;->ordinal()I

    move-result v11

    aget v10, v10, v11

    :goto_89
    if-ne v10, v9, :cond_e4

    new-instance v8, Lng/c;

    sget-object v9, Log/i;->e:Log/i;

    iget-object v10, v6, Lvg/u0$d;->a:Ljava/lang/String;

    sget-object v11, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v11

    sget-object v12, Lvh/z;->b:Ljava/lang/String;

    if-eqz v12, :cond_9c

    goto :goto_cc

    :cond_9c
    if-nez v11, :cond_a2

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v11

    :cond_a2
    invoke-static {v11}, Ls1/a;->a(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v11

    sget-object v12, Lstudio/scillarium/ottnavigator/a;->b:Ljava/util/HashMap;

    const-string v13, "ui-lang"

    invoke-virtual {v12, v13}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/String;

    if-nez v12, :cond_ba

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v12

    invoke-virtual {v12}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v12

    :cond_ba
    sget-object v13, Lkg/g3;->m1:Lkg/g3;

    iget-object v13, v13, Lkg/g3;->a:Ljava/lang/String;

    invoke-interface {v11, v13, v12}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-static {v11}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    if-nez v11, :cond_c9

    goto :goto_ca

    :cond_c9
    move-object v12, v11

    :goto_ca
    sput-object v12, Lvh/z;->b:Ljava/lang/String;

    :goto_cc
    const-wide v13, 0x47cd00000000L

    invoke-static {v13, v14, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-static {v12, v11}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_de

    iget-object v6, v6, Lvg/u0$d;->c:Ljava/lang/String;

    goto :goto_e0

    :cond_de
    iget-object v6, v6, Lvg/u0$d;->b:Ljava/lang/String;

    :goto_e0
    invoke-direct {v8, v9, v10, v6}, Lng/c;-><init>(Log/i;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_f9

    :cond_e4
    new-instance v9, Lng/c;

    iget-object v10, v8, Lng/d;->a:Log/i;

    iget-object v6, v6, Lvg/u0$d;->a:Ljava/lang/String;

    invoke-static {}, Lvh/z;->c()Z

    move-result v11

    if-eqz v11, :cond_f3

    iget-object v8, v8, Lng/d;->b:Ljava/lang/String;

    goto :goto_f5

    :cond_f3
    iget-object v8, v8, Lng/d;->c:Ljava/lang/String;

    :goto_f5
    invoke-direct {v9, v10, v6, v8}, Lng/c;-><init>(Log/i;Ljava/lang/String;Ljava/lang/String;)V

    move-object v8, v9

    :goto_f9
    invoke-interface {v4, v7, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_60

    :cond_fe
    iput-object v4, p0, Lvg/u0;->b:Ljava/util/LinkedHashMap;

    return-object v4
.end method

.method public final d()D
    .registers 3

    const-wide/high16 v0, 0x4075000000000000L    # 336.0

    return-wide v0
.end method

.method public final f(Lng/e;)Ljava/lang/String;
    .registers 5

    const-wide v0, 0x47d200000000L

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lvg/u0;->O(Lng/e;Ljava/lang/Long;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public final m(Lng/e;Lng/h;I)Ljava/lang/String;
    .registers 7

    const-wide v0, 0x47f400000000L

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v0, 0x47fc00000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    iget p2, p2, Lng/h;->c:I

    int-to-long v0, p2

    int-to-long p2, p3

    add-long/2addr v0, p2

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lvg/u0;->O(Lng/e;Ljava/lang/Long;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public final r()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public final s()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public final t()Z
    .registers 4

    iget-object v0, p0, Log/m;->a:Log/a0$a;

    const/4 v1, 0x0

    if-eqz v0, :cond_7

    move-object v2, v0

    goto :goto_8

    :cond_7
    move-object v2, v1

    :goto_8
    iget-object v2, v2, Log/a0$a;->f:Ljava/lang/String;

    if-eqz v2, :cond_16

    if-eqz v0, :cond_f

    goto :goto_10

    :cond_f
    move-object v0, v1

    :goto_10
    iget-object v0, v0, Log/a0$a;->g:Ljava/lang/String;

    if-eqz v0, :cond_16

    const/4 v0, 0x1

    return v0

    :cond_16
    const/4 v0, 0x0

    return v0
.end method

###### Class vg.u0.a (vg.u0$a)
.class public final Lvg/u0$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public a:Ljava/lang/String;

.field public final b:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lvg/u0$c;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide v0, 0x526700000000L

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lvg/u0$a;->a:Ljava/lang/String;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lvg/u0$a;->b:Ljava/util/ArrayList;

    return-void
.end method

###### Class vg.u0.b (vg.u0$b)
.class public final Lvg/u0$b;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "b"
.end annotation


# instance fields
.field public a:Ljava/lang/String;

.field public b:Ljava/lang/String;

.field public c:I

.field public d:I


# direct methods
.method public constructor <init>()V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide v0, 0x4fd900000000L

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lvg/u0$b;->a:Ljava/lang/String;

    const-wide v0, 0x4fda00000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lvg/u0$b;->b:Ljava/lang/String;

    return-void
.end method

###### Class vg.u0.c (vg.u0$c)
.class public final Lvg/u0$c;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "c"
.end annotation


# instance fields
.field public a:Ljava/lang/String;

.field public b:I

.field public c:I

.field public d:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide v0, 0x509e00000000L

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lvg/u0$c;->a:Ljava/lang/String;

    const-wide v0, 0x509f00000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lvg/u0$c;->d:Ljava/lang/String;

    return-void
.end method

###### Class vg.u0.d (vg.u0$d)
.class public final Lvg/u0$d;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "d"
.end annotation


# instance fields
.field public a:Ljava/lang/String;

.field public b:Ljava/lang/String;

.field public c:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide v0, 0x27fb00000000L

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lvg/u0$d;->a:Ljava/lang/String;

    const-wide v0, 0x27fc00000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lvg/u0$d;->b:Ljava/lang/String;

    const-wide v0, 0x27fd00000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lvg/u0$d;->c:Ljava/lang/String;

    return-void
.end method

###### Class vg.u0.e (vg.u0$e)
.class public final synthetic Lvg/u0$e;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1019
    name = "e"
.end annotation


# static fields
.field public static final synthetic a:[I


# direct methods
.method static constructor <clinit>()V
    .registers 1

    invoke-static {}, Lng/d;->values()[Lng/d;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Lvg/u0$e;->a:[I

    return-void
.end method

###### Class vg.t0 (vg.t0)
.class public final synthetic Lvg/t0;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/l;


# instance fields
.field public final synthetic a:Lvg/u0;

.field public final synthetic b:Ljava/lang/String;

.field public final synthetic c:Lhh/o;

.field public final synthetic d:Ljava/util/LinkedHashMap;

.field public final synthetic e:Lhh/n;


# direct methods
.method public synthetic constructor <init>(Lvg/u0;Ljava/lang/String;Lhh/o;Ljava/util/LinkedHashMap;Lhh/n;)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lvg/t0;->a:Lvg/u0;

    iput-object p2, p0, Lvg/t0;->b:Ljava/lang/String;

    iput-object p3, p0, Lvg/t0;->c:Lhh/o;

    iput-object p4, p0, Lvg/t0;->d:Ljava/util/LinkedHashMap;

    iput-object p5, p0, Lvg/t0;->e:Lhh/n;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 20

    move-object/from16 v1, p0

    iget-object v0, v1, Lvg/t0;->a:Lvg/u0;

    iget-object v2, v1, Lvg/t0;->b:Ljava/lang/String;

    iget-object v3, v1, Lvg/t0;->c:Lhh/o;

    iget-object v4, v1, Lvg/t0;->d:Ljava/util/LinkedHashMap;

    iget-object v5, v1, Lvg/t0;->e:Lhh/n;

    move-object/from16 v6, p1

    check-cast v6, Ljava/lang/Integer;

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v7, Lxa/k;->a:[Ljava/lang/String;

    :try_start_15
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    iget-wide v9, v3, Lhh/o;->b:J

    invoke-static {v6}, Lag/h0;->r(Ljava/lang/Number;)J

    move-result-wide v11

    add-long/2addr v9, v11

    const/16 v3, 0x3e8

    int-to-long v11, v3

    div-long/2addr v9, v11

    long-to-int v3, v9

    invoke-virtual {v0, v3, v2}, Lvg/u0;->P(ILjava/lang/String;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v3, 0x0

    :goto_2f
    if-ge v3, v2, :cond_a9

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    add-int/lit8 v3, v3, 0x1

    check-cast v6, Lvg/u0$a;

    iget-object v9, v6, Lvg/u0$a;->a:Ljava/lang/String;

    iget-object v6, v6, Lvg/u0$a;->b:Ljava/util/ArrayList;

    invoke-virtual {v4, v9}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lng/e;

    if-eqz v9, :cond_4b

    invoke-virtual {v6}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v10

    if-eqz v10, :cond_4e

    :cond_4b
    move-object/from16 p1, v0

    goto :goto_a3

    :cond_4e
    invoke-virtual {v8}, Ljava/util/ArrayList;->clear()V

    invoke-virtual {v6}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v6

    const-wide v10, 0x48a100000000L

    invoke-static {v10, v11, v7}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    :goto_5d
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_9e

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    const-wide v11, 0x48af00000000L

    invoke-static {v11, v12, v7}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    check-cast v10, Lvg/u0$c;

    new-instance v11, Lfg/c;

    iget v12, v10, Lvg/u0$c;->b:I

    int-to-long v12, v12

    const-wide/16 v14, 0x3e8

    mul-long v12, v12, v14

    move-wide/from16 v16, v14

    iget v14, v10, Lvg/u0$c;->c:I

    int-to-long v14, v14

    mul-long v14, v14, v16

    move-object/from16 p1, v0

    iget-object v0, v9, Lng/e;->a:Ljava/lang/String;

    move-object/from16 v16, v0

    invoke-direct/range {v11 .. v16}, Lfg/c;-><init>(JJLjava/lang/String;)V

    iget-object v0, v10, Lvg/u0$c;->a:Ljava/lang/String;

    iput-object v0, v11, Lfg/c;->a:Ljava/lang/String;

    iget-object v0, v10, Lvg/u0$c;->d:Ljava/lang/String;

    invoke-static {v0}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v11, Lfg/c;->b:Ljava/lang/String;

    invoke-virtual {v8, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move-object/from16 v0, p1

    goto :goto_5d

    :catch_9c
    move-exception v0

    goto :goto_a6

    :cond_9e
    move-object/from16 p1, v0

    invoke-virtual {v5, v8, v9}, Lhh/n;->a(Ljava/util/List;Lng/e;)V
    :try_end_a3
    .catch Ljava/lang/Exception; {:try_start_15 .. :try_end_a3} :catch_9c

    :goto_a3
    move-object/from16 v0, p1

    goto :goto_2f

    :goto_a6
    invoke-static {v0}, Log/b0;->b(Ljava/lang/Exception;)V

    :cond_a9
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0
.end method
