###### Class vh.r0 (vh.r0)
.class public final Lvh/r0;
.super Ljava/lang/Object;


# instance fields
.field public final a:Landroid/app/Activity;

.field public final b:Log/a0$a;


# direct methods
.method public constructor <init>(Landroid/app/Activity;Log/a0$a;)V
    .registers 6

    const-wide v0, 0x54200000000L

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v0, 0x54600000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lvh/r0;->a:Landroid/app/Activity;

    iput-object p2, p0, Lvh/r0;->b:Log/a0$a;

    invoke-virtual {p2}, Log/a0$a;->a()Z

    move-result p2

    if-nez p2, :cond_3b

    sget-boolean p2, Lvh/m1;->a:Z

    sget-object p2, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p2

    const v0, 0x7f13007c

    invoke-virtual {p2, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p2

    const-wide v0, 0x54900000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const/4 v0, 0x0

    invoke-static {p1, p2, v0}, Lvh/m1;->B(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Number;)V

    return-void

    :cond_3b
    invoke-virtual {p0}, Lvh/r0;->e()V

    return-void
.end method

.method public static b(Lvh/r0;Lsh/h;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Lgg/a;Ljava/lang/Integer;I)V
    .registers 27

    and-int/lit8 v0, p7, 0x10

    if-eqz v0, :cond_7

    const/4 v0, 0x0

    const/4 v6, 0x0

    goto :goto_9

    :cond_7
    const/4 v0, 0x1

    const/4 v6, 0x1

    :goto_9
    and-int/lit8 v0, p7, 0x20

    const/4 v1, 0x0

    if-eqz v0, :cond_10

    move-object v0, v1

    goto :goto_12

    :cond_10
    move-object/from16 v0, p5

    :goto_12
    and-int/lit8 v2, p7, 0x40

    if-eqz v2, :cond_18

    move-object v8, v1

    goto :goto_1a

    :cond_18
    move-object/from16 v8, p6

    :goto_1a
    const-wide v1, 0x90900000000L

    sget-object v3, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v1, v2, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v1, 0x90c00000000L

    invoke-static {v1, v2, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v1, 0x91200000000L

    invoke-static {v1, v2, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v1, 0x91a00000000L

    invoke-static {v1, v2, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-object/from16 v4, p0

    iget-object v1, v4, Lvh/r0;->b:Log/a0$a;

    iget-object v1, v1, Log/a0$a;->m:Lag/z;

    move-object/from16 v7, p3

    invoke-virtual {v1, v7}, Lag/z;->d(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    if-nez v1, :cond_55

    const-wide v1, 0x92100000000L

    invoke-static {v1, v2, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :cond_55
    move-object/from16 v3, p4

    move-object v5, v1

    invoke-interface {v3, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    move-object v9, v1

    check-cast v9, Ljava/lang/String;

    new-instance v1, Lvh/m0;

    move-object/from16 v2, p2

    invoke-direct/range {v1 .. v7}, Lvh/m0;-><init>(Ljava/lang/String;Ljava/util/Map;Lvh/r0;Ljava/lang/String;ZLjava/lang/String;)V

    const v18, 0xff8c

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v3, v9

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    move-object v7, v0

    move-object/from16 v17, v1

    move-object/from16 v1, p1

    invoke-static/range {v1 .. v18}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    return-void
.end method

.method public static d(Lpc/a;)V
    .registers 2

    if-eqz p0, :cond_5

    invoke-interface {p0}, Lpc/a;->invoke()Ljava/lang/Object;

    :cond_5
    sget-object p0, Log/a0;->a:Log/a0;

    sget-object p0, Lkg/g3;->i:Lkg/g3$a;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lkg/g3$a;->f()Landroid/content/SharedPreferences;

    move-result-object p0

    sget-object v0, Log/a0;->b:Ljava/lang/Object;

    invoke-static {v0}, Log/a0;->q(Ljava/util/List;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Log/a0;->k(Landroid/content/SharedPreferences;Ljava/lang/String;)V

    return-void
.end method

.method public static g(Lvh/r0;Lsh/h;Ljava/lang/String;Ljava/lang/String;Lgg/a;Ljava/lang/Integer;I)V
    .registers 26

    and-int/lit8 v0, p6, 0x8

    if-eqz v0, :cond_7

    const/4 v0, 0x0

    const/4 v6, 0x0

    goto :goto_9

    :cond_7
    const/4 v0, 0x1

    const/4 v6, 0x1

    :goto_9
    and-int/lit8 v0, p6, 0x10

    const/4 v1, 0x0

    if-eqz v0, :cond_10

    move-object v7, v1

    goto :goto_12

    :cond_10
    move-object/from16 v7, p4

    :goto_12
    and-int/lit8 v0, p6, 0x20

    if-eqz v0, :cond_18

    move-object v8, v1

    goto :goto_1a

    :cond_18
    move-object/from16 v8, p5

    :goto_1a
    const-wide v0, 0x8e300000000L

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v0, 0x8e600000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v0, 0x8ec00000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-object/from16 v11, p0

    iget-object v0, v11, Lvh/r0;->b:Log/a0$a;

    iget-object v0, v0, Log/a0$a;->m:Lag/z;

    move-object/from16 v12, p3

    invoke-virtual {v0, v12}, Lag/z;->d(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Ljava/lang/CharSequence;

    new-instance v9, Lkg/b0;

    const/4 v13, 0x6

    const/4 v14, 0x0

    move-object/from16 v10, p2

    invoke-direct/range {v9 .. v14}, Lkg/b0;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;IZ)V

    const v18, 0xff8c

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object/from16 v17, v9

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    invoke-static/range {v1 .. v18}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    return-void
.end method


# virtual methods
.method public final a(Lsh/h;Ljava/lang/String;Ljava/lang/String;Z)V
    .registers 44

    move-object/from16 v0, p0

    move-object/from16 v1, p3

    const-wide v2, 0x8f400000000L

    sget-object v4, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v2, v3, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v2, 0x8f700000000L

    invoke-static {v2, v3, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v2, 0x8fd00000000L

    invoke-static {v2, v3, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    iget-object v2, v0, Lvh/r0;->b:Log/a0$a;

    if-nez p4, :cond_62

    iget-object v2, v2, Log/a0$a;->m:Lag/z;

    invoke-virtual {v2, v1}, Lag/z;->d(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    const-wide v5, 0x90500000000L

    invoke-static {v5, v6, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    new-instance v6, Lah/m3;

    const/16 v3, 0x9

    invoke-direct {v6, v3, v0, v1}, Lah/m3;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v14

    new-instance v2, Lah/w0;

    const/4 v3, 0x7

    invoke-direct {v2, v3, v0, v1}, Lah/w0;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    const v20, 0xfbfa

    const/4 v5, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    move-object/from16 v3, p1

    move-object/from16 v4, p2

    move-object/from16 v19, v2

    invoke-static/range {v3 .. v20}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    return-void

    :cond_62
    iget-object v2, v2, Log/a0$a;->m:Lag/z;

    invoke-virtual {v2, v1}, Lag/z;->d(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    const-wide v5, 0x90700000000L

    invoke-static {v5, v6, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    xor-int/lit8 v2, v2, 0x1

    new-instance v3, Lah/n2;

    const/4 v4, 0x4

    invoke-direct {v3, v4, v0, v1}, Lah/n2;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v32

    new-instance v2, Log/h0;

    const/16 v4, 0xb

    invoke-direct {v2, v4, v0, v1}, Log/h0;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    const v38, 0xfbfa

    const/16 v23, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x0

    const/16 v29, 0x0

    const/16 v30, 0x0

    const/16 v31, 0x0

    const/16 v33, 0x0

    const/16 v34, 0x0

    const/16 v35, 0x0

    const/16 v36, 0x0

    move-object/from16 v21, p1

    move-object/from16 v22, p2

    move-object/from16 v37, v2

    move-object/from16 v24, v3

    invoke-static/range {v21 .. v38}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    return-void
.end method

.method public final c()V
    .registers 24

    move-object/from16 v0, p0

    new-instance v1, Lsh/h;

    const-wide v2, 0x92200000000L

    sget-object v4, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v2, v3, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Lvh/l0;

    const/4 v5, 0x1

    invoke-direct {v3, v5, v0}, Lvh/l0;-><init>(ILvh/r0;)V

    const/4 v5, 0x4

    invoke-direct {v1, v2, v3, v5}, Lsh/h;-><init>(Ljava/lang/String;Lpc/a;I)V

    sget-object v2, Lag/k;->a:Lcc/n;

    iget-object v2, v0, Lvh/r0;->b:Log/a0$a;

    iget-object v2, v2, Log/a0$a;->m:Lag/z;

    const-wide v5, 0x93900000000L

    invoke-static {v5, v6, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lag/z;->d(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-static {v2}, Lag/k;->j(Ljava/lang/String;)Ljava/util/Map;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v19

    :goto_3a
    invoke-interface/range {v19 .. v19}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_8d

    invoke-interface/range {v19 .. v19}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/CharSequence;

    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/CharSequence;

    const/16 v7, 0x1bf

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    new-instance v7, Loh/d1;

    const/4 v9, 0x3

    invoke-direct {v7, v2, v0, v3, v9}, Loh/d1;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    const v18, 0xffbc

    move-object v3, v4

    const/4 v4, 0x0

    move-object v9, v2

    move-object v2, v5

    const/4 v5, 0x0

    move-object v10, v3

    move-object v3, v6

    const/4 v6, 0x0

    move-object/from16 v17, v7

    const/4 v7, 0x0

    move-object v11, v9

    const/4 v9, 0x0

    move-object v12, v10

    const/4 v10, 0x0

    move-object v13, v11

    const/4 v11, 0x0

    move-object v14, v12

    const/4 v12, 0x0

    move-object v15, v13

    const/4 v13, 0x0

    move-object/from16 v16, v14

    const/4 v14, 0x0

    move-object/from16 v20, v15

    const/4 v15, 0x0

    move-object/from16 v21, v16

    const/16 v16, 0x0

    move-object/from16 v22, v20

    move-object/from16 v0, v21

    invoke-static/range {v1 .. v18}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    move-object v4, v0

    move-object/from16 v2, v22

    move-object/from16 v0, p0

    goto :goto_3a

    :cond_8d
    move-object/from16 v22, v2

    move-object v0, v4

    sget-object v2, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    const v3, 0x7f130026

    invoke-virtual {v2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    const-wide v3, 0x93f00000000L

    invoke-static {v3, v4, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const/16 v0, 0x414

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    new-instance v0, Lah/z3;

    const/16 v3, 0xe

    move-object/from16 v4, p0

    move-object/from16 v15, v22

    invoke-direct {v0, v3, v4, v15}, Lah/z3;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    const v18, 0xffbe

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    move-object/from16 v17, v0

    move-object/from16 v0, p0

    invoke-static/range {v1 .. v18}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    iget-object v2, v0, Lvh/r0;->a:Landroid/app/Activity;

    invoke-virtual {v1, v2}, Lsh/h;->g(Landroid/app/Activity;)V

    return-void
.end method

.method public final e()V
    .registers 56

    move-object/from16 v0, p0

    const/16 v1, 0x8a7

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    const/16 v1, 0x754

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v16

    const/16 v1, 0x10

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v27

    const/16 v1, 0x14

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/16 v9, 0xa

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    new-instance v3, Lsh/h;

    sget-object v4, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v4

    const v5, 0x7f130068

    invoke-virtual {v4, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    const-wide v5, 0x55900000000L

    sget-object v10, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v5, v6, v10}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const/4 v11, 0x0

    const/4 v12, 0x6

    invoke-direct {v3, v4, v11, v12}, Lsh/h;-><init>(Ljava/lang/String;Lpc/a;I)V

    iget-object v13, v0, Lvh/r0;->b:Log/a0$a;

    iget-object v4, v13, Log/a0$a;->d:Ljava/lang/String;

    iget-object v14, v13, Log/a0$a;->m:Lag/z;

    const/4 v15, 0x2

    invoke-static {v3, v4, v11, v15}, Lsh/h;->h(Lsh/h;Ljava/lang/String;Ljava/lang/Integer;I)V

    iget-object v4, v13, Log/a0$a;->d:Ljava/lang/String;

    iget-object v5, v13, Log/a0$a;->l:Log/v;

    if-eqz v5, :cond_4f

    goto :goto_50

    :cond_4f
    move-object v5, v11

    :goto_50
    invoke-virtual {v5}, Log/v;->b()Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x1

    invoke-static {v4, v5, v6}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v4

    if-nez v4, :cond_68

    iget-object v4, v13, Log/a0$a;->l:Log/v;

    if-eqz v4, :cond_60

    goto :goto_61

    :cond_60
    move-object v4, v11

    :goto_61
    invoke-virtual {v4}, Log/v;->b()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4, v11, v15}, Lsh/h;->h(Lsh/h;Ljava/lang/String;Ljava/lang/Integer;I)V

    :cond_68
    const-wide v4, 0x56800000000L

    invoke-static {v4, v5, v10}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, v3, Lsh/h;->f:Ljava/lang/String;

    const-wide v4, 0x56a00000000L

    invoke-static {v4, v5, v10}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v14, v4}, Lag/z;->d(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    if-nez v4, :cond_8d

    const-wide v4, 0x56e00000000L

    invoke-static {v4, v5, v10}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    :cond_8d
    const v5, 0x7f13048b

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v7

    invoke-virtual {v7, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v29

    const/4 v5, 0x1

    const-wide v6, 0x57400000000L

    invoke-static {v6, v7, v10}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    sget-object v6, Lkg/g3;->i:Lkg/g3$a;

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lkg/g3$a;->g()Ljava/util/Map;

    move-result-object v6

    invoke-interface {v6, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcc/j;

    if-eqz v6, :cond_df

    iget-object v6, v6, Lcc/j;->b:Ljava/lang/Object;

    check-cast v6, Ljava/lang/Number;

    invoke-virtual {v6}, Ljava/lang/Number;->intValue()I

    move-result v6

    if-nez v6, :cond_c7

    const-wide v6, 0x58300000000L

    invoke-static {v6, v7, v10}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const/4 v7, 0x1

    goto :goto_dc

    :cond_c7
    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v7

    invoke-virtual {v7, v6}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v6

    move-object/from16 v17, v6

    const/4 v7, 0x1

    const-wide v5, 0x58400000000L

    invoke-static {v5, v6, v10}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-object/from16 v6, v17

    :goto_dc
    move-object/from16 v30, v6

    goto :goto_e2

    :cond_df
    const/4 v7, 0x1

    move-object/from16 v30, v11

    :goto_e2
    const/16 v5, 0x8fd

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v35

    new-instance v5, Lah/w4;

    const/4 v6, 0x7

    invoke-direct {v5, v6, v4, v0}, Lah/w4;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    const v45, 0xffbc

    const/16 v31, 0x0

    const/16 v32, 0x0

    const/16 v33, 0x0

    const/16 v34, 0x0

    const/16 v36, 0x0

    const/16 v37, 0x0

    const/16 v38, 0x0

    const/16 v39, 0x0

    const/16 v40, 0x0

    const/16 v41, 0x0

    const/16 v42, 0x0

    const/16 v43, 0x0

    move-object/from16 v28, v3

    move-object/from16 v44, v5

    invoke-static/range {v28 .. v45}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    invoke-virtual {v13}, Log/a0$a;->b()Z

    move-result v4

    const/4 v5, 0x0

    if-nez v4, :cond_13c

    const v4, 0x7f130179

    const/16 v17, 0x7

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v6

    invoke-virtual {v6, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    move-object/from16 v46, v8

    const/4 v6, 0x1

    const-wide v7, 0x59400000000L

    invoke-static {v7, v8, v10}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v7, 0x5a300000000L

    invoke-static {v7, v8, v10}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v0, v3, v4, v7, v5}, Lvh/r0;->a(Lsh/h;Ljava/lang/String;Ljava/lang/String;Z)V

    goto :goto_141

    :cond_13c
    move-object/from16 v46, v8

    const/4 v6, 0x1

    const/16 v17, 0x7

    :goto_141
    invoke-virtual {v13}, Log/a0$a;->b()Z

    move-result v4

    const/16 v47, 0xd

    const/16 v48, 0x8

    const/16 v49, 0xc

    const/16 v50, 0x5

    const/16 v51, 0x4

    const/16 v52, 0x3

    const/16 v53, 0x3c

    const-string v8, ")"

    const/16 v18, 0x2

    const-string v15, " ("

    if-nez v4, :cond_32d

    iget-object v4, v13, Log/a0$a;->l:Log/v;

    if-eqz v4, :cond_160

    goto :goto_161

    :cond_160
    move-object v4, v11

    :goto_161
    invoke-virtual {v4}, Log/v;->a()Z

    move-result v4

    if-nez v4, :cond_32d

    const v4, 0x7f13045b

    const/16 v19, 0x0

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v5

    invoke-virtual {v5, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x1

    const/16 v20, 0x9

    const-wide v6, 0x5a900000000L

    invoke-static {v6, v7, v10}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const v6, 0x7f1304b6

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v7

    invoke-virtual {v7, v6}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v6

    const-wide v11, 0x5b900000000L

    invoke-static {v11, v12, v10}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const v7, 0x7f1300af

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v11

    invoke-virtual {v11, v7}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v7

    const-wide v11, 0x5c900000000L

    invoke-static {v11, v12, v10}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " - "

    invoke-virtual {v11, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const-wide v6, 0x5d800000000L

    invoke-static {v6, v7, v10}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-wide v11, 0x5de00000000L

    invoke-static {v11, v12, v10}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const v11, 0x7f13004d

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v12

    invoke-virtual {v12, v11}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v11

    move-object/from16 v23, v6

    const/4 v12, 0x1

    const-wide v5, 0x5e000000000L

    invoke-static {v5, v6, v10}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-static {v7, v11}, Ljava/util/Collections;->singletonMap(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map;

    move-result-object v5

    const/16 v6, 0x1e

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    const/16 v7, 0x2d

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-static/range {v53 .. v53}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    const/16 v24, 0x5a

    invoke-static/range {v24 .. v24}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v24

    const/4 v9, 0x6

    const/16 v25, 0xa

    const/16 v26, 0x1

    new-array v12, v9, [Ljava/lang/Integer;

    aput-object v2, v12, v19

    aput-object v1, v12, v26

    aput-object v6, v12, v18

    aput-object v7, v12, v52

    aput-object v11, v12, v51

    aput-object v24, v12, v50

    invoke-static {v12}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v6

    check-cast v6, Ljava/lang/Iterable;

    new-instance v7, Ljava/util/ArrayList;

    invoke-static {v6}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v9

    invoke-direct {v7, v9}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v6}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_22a
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    const-string v11, " "

    if-eqz v9, :cond_267

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Number;

    invoke-virtual {v9}, Ljava/lang/Number;->intValue()I

    move-result v9

    invoke-static {v9}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v12

    sget-object v24, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    move-object/from16 v24, v1

    const v1, 0x7f13033c

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    move-object/from16 v28, v2

    const-wide v1, 0x5f000000000L

    invoke-static {v1, v2, v10}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-static {v9, v11, v0}, Landroidx/appcompat/widget/z;->e(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v12, v0, v7}, Landroidx/appcompat/view/menu/r;->i(Ljava/lang/String;Ljava/lang/String;Ljava/util/ArrayList;)V

    move-object/from16 v0, p0

    move-object/from16 v1, v24

    move-object/from16 v2, v28

    goto :goto_22a

    :cond_267
    move-object/from16 v24, v1

    move-object/from16 v28, v2

    invoke-static {v5, v7}, Ldc/b0;->k(Ljava/util/Map;Ljava/util/ArrayList;)Ljava/util/Map;

    move-result-object v0

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static/range {v52 .. v52}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static/range {v51 .. v51}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-static/range {v50 .. v50}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    const/16 v22, 0x6

    invoke-static/range {v22 .. v22}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-static/range {v17 .. v17}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-static/range {v48 .. v48}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-static/range {v20 .. v20}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v29

    invoke-static/range {v49 .. v49}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v30

    move-object/from16 v31, v1

    const/16 v1, 0xe

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v32

    const/16 v33, 0x12

    invoke-static/range {v33 .. v33}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v33

    new-array v1, v1, [Ljava/lang/Integer;

    aput-object v31, v1, v19

    aput-object v2, v1, v26

    aput-object v5, v1, v18

    aput-object v6, v1, v52

    aput-object v7, v1, v51

    aput-object v9, v1, v50

    const/16 v22, 0x6

    aput-object v12, v1, v22

    aput-object v29, v1, v17

    aput-object v28, v1, v48

    aput-object v30, v1, v20

    aput-object v32, v1, v25

    const/16 v2, 0xb

    aput-object v27, v1, v2

    aput-object v33, v1, v49

    aput-object v24, v1, v47

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    check-cast v1, Ljava/lang/Iterable;

    new-instance v2, Ljava/util/ArrayList;

    invoke-static {v1}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v5

    invoke-direct {v2, v5}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_2d8
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_311

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Number;

    invoke-virtual {v5}, Ljava/lang/Number;->intValue()I

    move-result v5

    mul-int/lit8 v6, v5, 0x3c

    invoke-static {v6}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v6

    sget-object v7, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v7

    const v9, 0x7f1302d0

    invoke-virtual {v7, v9}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v7

    move-object/from16 v28, v3

    move-object v9, v4

    const-wide v3, 0x60000000000L

    invoke-static {v3, v4, v10}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-static {v5, v11, v7}, Landroidx/appcompat/widget/z;->e(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v6, v3, v2}, Landroidx/appcompat/view/menu/r;->i(Ljava/lang/String;Ljava/lang/String;Ljava/util/ArrayList;)V

    move-object v4, v9

    move-object/from16 v3, v28

    goto :goto_2d8

    :cond_311
    move-object/from16 v28, v3

    move-object v9, v4

    invoke-static {v0, v2}, Ldc/b0;->k(Ljava/util/Map;Ljava/util/ArrayList;)Ljava/util/Map;

    move-result-object v4

    const/16 v0, 0x51a

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    const/16 v7, 0x20

    const/4 v5, 0x0

    move-object/from16 v0, p0

    move-object v2, v9

    move-object/from16 v3, v23

    move-object/from16 v1, v28

    const/4 v9, 0x1

    invoke-static/range {v0 .. v7}, Lvh/r0;->b(Lvh/r0;Lsh/h;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Lgg/a;Ljava/lang/Integer;I)V

    goto :goto_337

    :cond_32d
    move-object v1, v3

    const/4 v9, 0x1

    const/16 v19, 0x0

    const/16 v20, 0x9

    const/16 v22, 0x6

    const/16 v25, 0xa

    :goto_337
    iget-object v2, v13, Log/a0$a;->j:Log/m;

    if-eqz v2, :cond_33c

    goto :goto_33d

    :cond_33c
    const/4 v2, 0x0

    :goto_33d
    const-wide v3, 0x60f00000000L

    invoke-static {v3, v4, v10}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v1, v0, v3}, Log/m;->z(Lsh/h;Lvh/r0;Ljava/lang/String;)V

    sget-object v2, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    const v3, 0x7f130134

    invoke-virtual {v2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    const-wide v3, 0x61800000000L

    invoke-static {v3, v4, v10}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-virtual {v1, v2}, Lsh/h;->i(Ljava/lang/String;)V

    sget-object v2, Lah/b3;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    sget-boolean v2, Lah/b3;->c:Z

    if-eqz v2, :cond_3e7

    invoke-static {}, Lah/b3;->a()Z

    move-result v2

    if-eqz v2, :cond_3e7

    const v2, 0x7f130132

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    const-wide v3, 0x62800000000L

    invoke-static {v3, v4, v10}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v3, 0x63700000000L

    invoke-static {v3, v4, v10}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-wide v4, 0x63b00000000L

    invoke-static {v4, v5, v10}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const v5, 0x7f13051f

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v6

    invoke-virtual {v6, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v5

    const-wide v6, 0x63d00000000L

    invoke-static {v6, v7, v10}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-string v6, " *"

    invoke-virtual {v5, v6}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Ljava/util/Collections;->singletonMap(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map;

    move-result-object v4

    sget-object v5, Lah/b3;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    new-instance v6, Ljava/util/ArrayList;

    invoke-static {v5}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v7

    invoke-direct {v6, v7}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {v5}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_3be
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_3d6

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ldg/a;

    iget v11, v7, Ldg/a;->a:I

    invoke-static {v11}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v11

    iget-object v7, v7, Ldg/a;->b:Ljava/lang/String;

    invoke-static {v11, v7, v6}, Landroidx/appcompat/view/menu/r;->i(Ljava/lang/String;Ljava/lang/String;Ljava/util/ArrayList;)V

    goto :goto_3be

    :cond_3d6
    invoke-static {v4, v6}, Ldc/b0;->k(Ljava/util/Map;Ljava/util/ArrayList;)Ljava/util/Map;

    move-result-object v4

    new-instance v5, Lgg/a;

    const/16 v6, 0x53

    invoke-direct {v5, v6}, Lgg/a;-><init>(I)V

    const/4 v6, 0x0

    const/16 v7, 0x40

    invoke-static/range {v0 .. v7}, Lvh/r0;->b(Lvh/r0;Lsh/h;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Lgg/a;Ljava/lang/Integer;I)V

    :cond_3e7
    sget-object v2, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    const v3, 0x7f13007c

    invoke-virtual {v2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v29

    const-wide v2, 0x64d00000000L

    invoke-static {v2, v3, v10}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    sget-object v39, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    new-instance v2, Lvg/d1;

    invoke-direct {v2, v9, v0}, Lvg/d1;-><init>(ILvh/r0;)V

    const v45, 0xfbfe

    const/16 v30, 0x0

    const/16 v31, 0x0

    const/16 v32, 0x0

    const/16 v33, 0x0

    const/16 v34, 0x0

    const/16 v35, 0x0

    const/16 v36, 0x0

    const/16 v37, 0x0

    const/16 v38, 0x0

    const/16 v40, 0x0

    const/16 v41, 0x0

    const/16 v42, 0x0

    const/16 v43, 0x0

    move-object/from16 v28, v1

    move-object/from16 v44, v2

    invoke-static/range {v28 .. v45}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    const v2, 0x7f130188

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    const-wide v3, 0x65d00000000L

    invoke-static {v3, v4, v10}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-virtual {v1, v2}, Lsh/h;->i(Ljava/lang/String;)V

    iget-object v2, v13, Log/a0$a;->j:Log/m;

    if-eqz v2, :cond_442

    goto :goto_443

    :cond_442
    const/4 v2, 0x0

    :goto_443
    const-wide v3, 0x66c00000000L

    invoke-static {v3, v4, v10}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v1, v0, v3}, Log/m;->z(Lsh/h;Lvh/r0;Ljava/lang/String;)V

    iget-object v2, v13, Log/a0$a;->l:Log/v;

    if-eqz v2, :cond_454

    goto :goto_455

    :cond_454
    const/4 v2, 0x0

    :goto_455
    invoke-virtual {v2}, Log/v;->a()Z

    move-result v2

    if-nez v2, :cond_594

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    const v3, 0x7f13032f

    invoke-virtual {v2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    const-wide v4, 0x67500000000L

    invoke-static {v4, v5, v10}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v4, 0x68400000000L

    invoke-static {v4, v5, v10}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v1, v2, v4, v9}, Lvh/r0;->a(Lsh/h;Ljava/lang/String;Ljava/lang/String;Z)V

    const-wide v4, 0x68a00000000L

    invoke-static {v4, v5, v10}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v14, v2}, Lag/z;->d(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    const-wide v4, 0x69000000000L

    invoke-static {v4, v5, v10}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v4}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_566

    const v2, 0x7f13045e

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v4

    invoke-virtual {v4, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    const-wide v4, 0x69300000000L

    invoke-static {v4, v5, v10}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v4

    invoke-virtual {v4, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    const-wide v5, 0x6a300000000L

    invoke-static {v5, v6, v10}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-static {v2, v15, v4, v8}, Lcom/applovin/impl/v8;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-wide v4, 0x6b200000000L

    invoke-static {v4, v5, v10}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v14, v4}, Lag/z;->d(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    move-object v11, v4

    check-cast v11, Ljava/lang/String;

    new-instance v4, Lah/r2;

    const/16 v5, 0x13

    invoke-direct {v4, v0, v5}, Lah/r2;-><init>(Ljava/lang/Object;I)V

    const v26, 0xffac

    const/4 v12, 0x0

    move-object v5, v13

    const/4 v13, 0x0

    move-object v6, v14

    const/4 v14, 0x1

    move-object v7, v15

    const/4 v15, 0x0

    const/16 v23, 0x7

    const/16 v17, 0x0

    const/16 v24, 0x2

    const/16 v18, 0x0

    const/16 v28, 0x0

    const/16 v19, 0x0

    const/16 v29, 0x9

    const/16 v20, 0x0

    const/16 v30, 0x0

    const/16 v21, 0x0

    const/16 v31, 0x6

    const/16 v22, 0x0

    const/16 v32, 0x7

    const/16 v23, 0x0

    const/16 v33, 0x2

    const/16 v24, 0x0

    move-object v9, v1

    move-object/from16 v25, v4

    move-object/from16 v54, v5

    move-object v1, v6

    move-object v4, v10

    const/4 v5, 0x7

    const/4 v6, 0x6

    move-object v10, v2

    move-object v2, v7

    const/4 v7, 0x1

    invoke-static/range {v9 .. v26}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    move-object/from16 v28, v9

    const v9, 0x7f13045f

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v10

    invoke-virtual {v10, v9}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v9

    const-wide v10, 0x6b900000000L

    invoke-static {v10, v11, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v10

    invoke-virtual {v10, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    const-wide v10, 0x6c900000000L

    invoke-static {v10, v11, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-static {v9, v2, v3, v8}, Lcom/applovin/impl/v8;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v29

    const/16 v2, 0xceb

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v35

    new-instance v2, Lvh/p0;

    invoke-direct {v2, v7, v0}, Lvh/p0;-><init>(ILvh/r0;)V

    const v45, 0xffae

    const/16 v30, 0x0

    const/16 v31, 0x0

    const/16 v32, 0x0

    const/16 v33, 0x1

    const/16 v34, 0x0

    const/16 v36, 0x0

    const/16 v37, 0x0

    const/16 v38, 0x0

    const/16 v39, 0x0

    const/16 v40, 0x0

    const/16 v41, 0x0

    const/16 v42, 0x0

    const/16 v43, 0x0

    move-object/from16 v44, v2

    invoke-static/range {v28 .. v45}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    move-object/from16 v9, v28

    goto :goto_56e

    :cond_566
    move-object v9, v1

    move-object v4, v10

    move-object/from16 v54, v13

    move-object v1, v14

    const/4 v5, 0x7

    const/4 v6, 0x6

    const/4 v7, 0x1

    :goto_56e
    invoke-virtual/range {v54 .. v54}, Log/a0$a;->b()Z

    move-result v2

    if-nez v2, :cond_59c

    const v2, 0x7f130497

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    const-wide v10, 0x6d900000000L

    invoke-static {v10, v11, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v10, 0x6e800000000L

    invoke-static {v10, v11, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v9, v2, v3, v7}, Lvh/r0;->a(Lsh/h;Ljava/lang/String;Ljava/lang/String;Z)V

    goto :goto_59c

    :cond_594
    move-object v9, v1

    move-object v4, v10

    move-object/from16 v54, v13

    move-object v1, v14

    const/4 v5, 0x7

    const/4 v6, 0x6

    const/4 v7, 0x1

    :cond_59c
    :goto_59c
    const v2, 0x7f13032a

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    const-wide v10, 0x6ef00000000L

    invoke-static {v10, v11}, Lxa/k;->a(J)Ljava/lang/String;

    invoke-virtual {v9, v2}, Lsh/h;->i(Ljava/lang/String;)V

    move-object/from16 v8, v54

    iget-object v11, v8, Log/a0$a;->j:Log/m;

    if-eqz v11, :cond_5b9

    goto :goto_5ba

    :cond_5b9
    const/4 v11, 0x0

    :goto_5ba
    const-wide v2, 0x6fe00000000L

    invoke-static {v2, v3, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v11, v9, v0, v2}, Log/m;->z(Lsh/h;Lvh/r0;Ljava/lang/String;)V

    iget-object v2, v8, Log/a0$a;->c:Ljava/lang/String;

    sget-object v3, Log/a0;->a:Log/a0;

    const/16 v3, 0x1a

    invoke-static {v3}, Llg/a;->a(I)Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    const/16 v3, 0x42

    if-nez v2, :cond_5de

    invoke-virtual {v8}, Log/a0$a;->b()Z

    move-result v2

    if-eqz v2, :cond_664

    :cond_5de
    const-wide v10, 0x70600000000L

    invoke-static {v10, v11, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v29

    const-wide v10, 0x71300000000L

    invoke-static {v10, v11, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lag/z;->d(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    move-object/from16 v30, v2

    check-cast v30, Ljava/lang/CharSequence;

    new-instance v2, Lgg/a;

    invoke-direct {v2, v3}, Lgg/a;-><init>(I)V

    new-instance v10, Lah/v2;

    const/16 v11, 0xd

    invoke-direct {v10, v0, v11}, Lah/v2;-><init>(Ljava/lang/Object;I)V

    const v45, 0xffdc

    const/16 v31, 0x0

    const/16 v32, 0x0

    const/16 v33, 0x0

    const/16 v35, 0x0

    const/16 v36, 0x0

    const/16 v37, 0x0

    const/16 v38, 0x0

    const/16 v39, 0x0

    const/16 v40, 0x0

    const/16 v41, 0x0

    const/16 v42, 0x0

    const/16 v43, 0x0

    move-object/from16 v34, v2

    move-object/from16 v28, v9

    move-object/from16 v44, v10

    invoke-static/range {v28 .. v45}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    const-wide v9, 0x71700000000L

    invoke-static {v9, v10, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    const-wide v11, 0x72400000000L

    invoke-static {v11, v12, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lag/z;->d(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    move-object v11, v2

    check-cast v11, Ljava/lang/CharSequence;

    new-instance v2, Lvh/q0;

    invoke-direct {v2, v7, v0}, Lvh/q0;-><init>(ILvh/r0;)V

    const v26, 0xffbc

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    move-object/from16 v25, v2

    move-object/from16 v9, v28

    invoke-static/range {v9 .. v26}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    :cond_664
    const v2, 0x7f1300e8

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v10

    invoke-virtual {v10, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    const-wide v10, 0x72900000000L

    invoke-static {v10, v11}, Lxa/k;->a(J)Ljava/lang/String;

    invoke-virtual {v9, v2}, Lsh/h;->i(Ljava/lang/String;)V

    iget-object v11, v8, Log/a0$a;->j:Log/m;

    if-eqz v11, :cond_67f

    goto :goto_680

    :cond_67f
    const/4 v11, 0x0

    :goto_680
    const-wide v12, 0x73800000000L

    invoke-static {v12, v13, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v11, v9, v0, v2}, Log/m;->z(Lsh/h;Lvh/r0;Ljava/lang/String;)V

    const-wide v10, 0x74000000000L

    invoke-static {v10, v11, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-wide v10, 0x75600000000L

    invoke-static {v10, v11, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    move-object v11, v4

    const/4 v4, 0x0

    const/16 v22, 0x6

    const/16 v6, 0x18

    move-object v3, v9

    move-object v9, v1

    move-object v1, v3

    move-object v3, v10

    move-object v15, v11

    move-object/from16 v5, v46

    const/16 v10, 0x9

    const/4 v11, 0x0

    const/16 v12, 0x42

    const/4 v13, 0x7

    const/4 v14, 0x6

    invoke-static/range {v0 .. v6}, Lvh/r0;->g(Lvh/r0;Lsh/h;Ljava/lang/String;Ljava/lang/String;Lgg/a;Ljava/lang/Integer;I)V

    const-wide v2, 0x75900000000L

    invoke-static {v2, v3, v15}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-wide v3, 0x77300000000L

    invoke-static {v3, v4, v15}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    move-object/from16 v0, p0

    invoke-static/range {v0 .. v6}, Lvh/r0;->g(Lvh/r0;Lsh/h;Ljava/lang/String;Ljava/lang/String;Lgg/a;Ljava/lang/Integer;I)V

    const-wide v2, 0x77900000000L

    invoke-static {v2, v3, v15}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-wide v3, 0x78600000000L

    invoke-static {v3, v4, v15}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    move-object/from16 v5, v27

    invoke-static/range {v0 .. v6}, Lvh/r0;->g(Lvh/r0;Lsh/h;Ljava/lang/String;Ljava/lang/String;Lgg/a;Ljava/lang/Integer;I)V

    const-wide v2, 0x78a00000000L

    invoke-static {v2, v3, v15}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v9, v2}, Lag/z;->d(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    if-nez v2, :cond_704

    iget-object v2, v8, Log/a0$a;->j:Log/m;

    if-eqz v2, :cond_6fb

    goto :goto_6fc

    :cond_6fb
    const/4 v2, 0x0

    :goto_6fc
    invoke-virtual {v2}, Log/m;->w()I

    move-result v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    :cond_704
    const v3, 0x7f130321

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v4

    invoke-virtual {v4, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v29

    const-wide v3, 0x78f00000000L

    invoke-static {v3, v4}, Lxa/k;->a(J)Ljava/lang/String;

    new-instance v3, Lgg/a;

    const/16 v4, 0x3c

    invoke-direct {v3, v4}, Lgg/a;-><init>(I)V

    new-instance v4, Lig/a;

    invoke-direct {v4, v10, v2, v0}, Lig/a;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    const v45, 0xffdc

    const/16 v31, 0x0

    const/16 v32, 0x0

    const/16 v33, 0x0

    const/16 v35, 0x0

    const/16 v36, 0x0

    const/16 v37, 0x0

    const/16 v38, 0x0

    const/16 v39, 0x0

    const/16 v40, 0x0

    const/16 v41, 0x0

    const/16 v42, 0x0

    const/16 v43, 0x0

    move-object/from16 v28, v1

    move-object/from16 v30, v2

    move-object/from16 v34, v3

    move-object/from16 v44, v4

    invoke-static/range {v28 .. v45}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    const-wide v2, 0x79e00000000L

    invoke-static {v2, v3, v15}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v29

    sget-object v2, Lag/k;->a:Lcc/n;

    const-wide v2, 0x7b500000000L

    invoke-static {v2, v3, v15}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v9, v2}, Lag/z;->d(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-static {v2}, Lag/k;->j(Ljava/lang/String;)Ljava/util/Map;

    move-result-object v2

    new-instance v3, Ljava/util/ArrayList;

    invoke-interface {v2}, Ljava/util/Map;->size()I

    move-result v4

    invoke-direct {v3, v4}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_778
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_7a4

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map$Entry;

    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    invoke-interface {v4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v5, "="

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_778

    :cond_7a4
    const-wide v4, 0x7ba00000000L

    invoke-static {v4, v5, v15}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v17

    const/16 v20, 0x0

    const/16 v21, 0x3e

    const/16 v18, 0x0

    const/16 v19, 0x0

    move-object/from16 v16, v3

    invoke-static/range {v16 .. v21}, Ldc/s;->h0(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/String;Lpc/l;I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v30

    const/16 v2, 0x571

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v35

    new-instance v2, Lvg/d1;

    const/4 v3, 0x2

    invoke-direct {v2, v3, v0}, Lvg/d1;-><init>(ILvh/r0;)V

    const v45, 0xffbc

    const/16 v31, 0x0

    const/16 v32, 0x0

    const/16 v33, 0x0

    const/16 v34, 0x0

    const/16 v36, 0x0

    const/16 v37, 0x0

    const/16 v38, 0x0

    const/16 v39, 0x0

    const/16 v40, 0x0

    const/16 v41, 0x0

    const/16 v42, 0x0

    const/16 v43, 0x0

    move-object/from16 v28, v1

    move-object/from16 v44, v2

    invoke-static/range {v28 .. v45}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    sget-object v2, Lkg/g3;->r4:Lkg/g3;

    invoke-virtual {v2, v7}, Lkg/g3;->l(Z)Z

    move-result v2

    if-eqz v2, :cond_80a

    const-wide v2, 0x7bc00000000L

    invoke-static {v2, v3, v15}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-wide v3, 0x7d200000000L

    invoke-static {v3, v4, v15}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v1, v2, v3, v11}, Lvh/r0;->a(Lsh/h;Ljava/lang/String;Ljava/lang/String;Z)V

    :cond_80a
    sget-object v2, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    const v3, 0x7f13011e

    invoke-virtual {v2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    const-wide v3, 0x7d900000000L

    invoke-static {v3, v4}, Lxa/k;->a(J)Ljava/lang/String;

    invoke-virtual {v1, v2}, Lsh/h;->i(Ljava/lang/String;)V

    iget-object v2, v8, Log/a0$a;->j:Log/m;

    if-eqz v2, :cond_827

    goto :goto_828

    :cond_827
    const/4 v2, 0x0

    :goto_828
    const-wide v3, 0x7e800000000L

    invoke-static {v3, v4, v15}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v1, v0, v3}, Log/m;->z(Lsh/h;Lvh/r0;Ljava/lang/String;)V

    iget-object v2, v8, Log/a0$a;->l:Log/v;

    if-eqz v2, :cond_839

    goto :goto_83a

    :cond_839
    const/4 v2, 0x0

    :goto_83a
    invoke-virtual {v2}, Log/v;->a()Z

    move-result v2

    if-nez v2, :cond_87e

    const v2, 0x7f1300ea

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    const-wide v3, 0x7ef00000000L

    invoke-static {v3, v4}, Lxa/k;->a(J)Ljava/lang/String;

    const-wide v3, 0x7fe00000000L

    invoke-static {v3, v4, v15}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v1, v2, v3, v11}, Lvh/r0;->a(Lsh/h;Ljava/lang/String;Ljava/lang/String;Z)V

    const v2, 0x7f130461

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    const-wide v3, 0x80500000000L

    invoke-static {v3, v4}, Lxa/k;->a(J)Ljava/lang/String;

    const-wide v3, 0x81400000000L

    invoke-static {v3, v4, v15}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v1, v2, v3, v11}, Lvh/r0;->a(Lsh/h;Ljava/lang/String;Ljava/lang/String;Z)V

    :cond_87e
    const v2, 0x7f130490

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    const-wide v3, 0x81900000000L

    invoke-static {v3, v4}, Lxa/k;->a(J)Ljava/lang/String;

    invoke-virtual {v1, v2}, Lsh/h;->i(Ljava/lang/String;)V

    iget-object v2, v8, Log/a0$a;->j:Log/m;

    if-eqz v2, :cond_899

    goto :goto_89a

    :cond_899
    const/4 v2, 0x0

    :goto_89a
    const-wide v3, 0x82800000000L

    invoke-static {v3, v4, v15}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v1, v0, v3}, Log/m;->z(Lsh/h;Lvh/r0;Ljava/lang/String;)V

    iget-object v2, v8, Log/a0$a;->l:Log/v;

    if-eqz v2, :cond_8ab

    goto :goto_8ac

    :cond_8ab
    const/4 v2, 0x0

    :goto_8ac
    invoke-virtual {v2}, Log/v;->a()Z

    move-result v2

    if-nez v2, :cond_a49

    const-wide v2, 0x82c00000000L

    invoke-static {v2, v3, v15}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v9, v2}, Lag/z;->d(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    if-eqz v2, :cond_8ca

    const/16 v3, 0xa

    invoke-static {v3, v2}, Lxc/k;->n(ILjava/lang/String;)Ljava/lang/Integer;

    move-result-object v2

    goto :goto_8cb

    :cond_8ca
    const/4 v2, 0x0

    :goto_8cb
    if-eqz v2, :cond_901

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v3

    if-nez v3, :cond_8d4

    goto :goto_901

    :cond_8d4
    new-instance v3, Luc/f;

    const/16 v4, -0xc

    const/16 v5, 0xc

    invoke-direct {v3, v4, v5, v7}, Luc/d;-><init>(III)V

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v4

    invoke-virtual {v3, v4}, Luc/f;->a(I)Z

    move-result v3

    if-eqz v3, :cond_8f1

    invoke-static {v2}, Lag/h0;->s(Ljava/lang/Number;)J

    move-result-wide v2

    new-instance v4, Lag/a0;

    invoke-direct {v4, v2, v3}, Lag/a0;-><init>(J)V

    goto :goto_902

    :cond_8f1
    invoke-virtual {v2}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v2

    const-wide/16 v4, 0x3e8

    long-to-double v4, v4

    mul-double v2, v2, v4

    double-to-long v2, v2

    new-instance v4, Lag/a0;

    invoke-direct {v4, v2, v3}, Lag/a0;-><init>(J)V

    goto :goto_902

    :cond_901
    :goto_901
    const/4 v4, 0x0

    :goto_902
    if-nez v4, :cond_907

    const/16 v30, 0x0

    goto :goto_911

    :cond_907
    sget-object v2, Lvh/n;->a:Lag/x;

    iget-wide v2, v4, Lag/a0;->a:J

    invoke-static {v2, v3}, Lvh/n;->a(J)Ljava/lang/String;

    move-result-object v2

    move-object/from16 v30, v2

    :goto_911
    const v2, 0x7f130127

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v29

    const-wide v2, 0x83100000000L

    invoke-static {v2, v3}, Lxa/k;->a(J)Ljava/lang/String;

    new-instance v2, Lgg/a;

    invoke-direct {v2, v12}, Lgg/a;-><init>(I)V

    new-instance v3, Ljg/q0;

    const/16 v5, 0x8

    invoke-direct {v3, v5, v0, v4}, Ljg/q0;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    const v45, 0xffdc

    const/16 v31, 0x0

    const/16 v32, 0x0

    const/16 v33, 0x0

    const/16 v35, 0x0

    const/16 v36, 0x0

    const/16 v37, 0x0

    const/16 v38, 0x0

    const/16 v39, 0x0

    const/16 v40, 0x0

    const/16 v41, 0x0

    const/16 v42, 0x0

    const/16 v43, 0x0

    move-object/from16 v28, v1

    move-object/from16 v34, v2

    move-object/from16 v44, v3

    invoke-static/range {v28 .. v45}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    const v2, 0x7f13017b

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    const-wide v3, 0x84100000000L

    invoke-static {v3, v4}, Lxa/k;->a(J)Ljava/lang/String;

    const-wide v3, 0x85000000000L

    invoke-static {v3, v4, v15}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v1, v2, v3, v11}, Lvh/r0;->a(Lsh/h;Ljava/lang/String;Ljava/lang/String;Z)V

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    const v7, 0x7f130067

    invoke-virtual {v2, v7}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    const-wide v3, 0x85600000000L

    invoke-static {v3, v4}, Lxa/k;->a(J)Ljava/lang/String;

    const-string v3, " 1"

    invoke-virtual {v2, v3}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-wide v3, 0x86500000000L

    invoke-static {v3, v4, v15}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Lgg/a;

    const/4 v5, 0x3

    invoke-direct {v4, v5}, Lgg/a;-><init>(I)V

    const/4 v5, 0x0

    const/16 v6, 0x28

    invoke-static/range {v0 .. v6}, Lvh/r0;->g(Lvh/r0;Lsh/h;Ljava/lang/String;Ljava/lang/String;Lgg/a;Ljava/lang/Integer;I)V

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    invoke-virtual {v0, v7}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    const-wide v2, 0x86a00000000L

    invoke-static {v2, v3}, Lxa/k;->a(J)Ljava/lang/String;

    const-string v2, " 2"

    invoke-virtual {v0, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-wide v3, 0x87900000000L

    invoke-static {v3, v4, v15}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Lgg/a;

    const/4 v0, 0x4

    invoke-direct {v4, v0}, Lgg/a;-><init>(I)V

    const/16 v6, 0x20

    move-object/from16 v0, p0

    invoke-static/range {v0 .. v6}, Lvh/r0;->g(Lvh/r0;Lsh/h;Ljava/lang/String;Ljava/lang/String;Lgg/a;Ljava/lang/Integer;I)V

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    invoke-virtual {v0, v7}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    const-wide v2, 0x87f00000000L

    invoke-static {v2, v3}, Lxa/k;->a(J)Ljava/lang/String;

    const-string v2, " 3"

    invoke-virtual {v0, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-wide v3, 0x88e00000000L

    invoke-static {v3, v4, v15}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Lgg/a;

    const/4 v0, 0x5

    invoke-direct {v4, v0}, Lgg/a;-><init>(I)V

    move-object/from16 v0, p0

    invoke-static/range {v0 .. v6}, Lvh/r0;->g(Lvh/r0;Lsh/h;Ljava/lang/String;Ljava/lang/String;Lgg/a;Ljava/lang/Integer;I)V

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    invoke-virtual {v0, v7}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    const-wide v2, 0x89400000000L

    invoke-static {v2, v3}, Lxa/k;->a(J)Ljava/lang/String;

    const-string v2, " 4"

    invoke-virtual {v0, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-wide v3, 0x8a300000000L

    invoke-static {v3, v4, v15}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Lgg/a;

    invoke-direct {v4, v14}, Lgg/a;-><init>(I)V

    move-object/from16 v0, p0

    invoke-static/range {v0 .. v6}, Lvh/r0;->g(Lvh/r0;Lsh/h;Ljava/lang/String;Ljava/lang/String;Lgg/a;Ljava/lang/Integer;I)V

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    invoke-virtual {v0, v7}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    const-wide v2, 0x8a900000000L

    invoke-static {v2, v3}, Lxa/k;->a(J)Ljava/lang/String;

    const-string v2, " 5"

    invoke-virtual {v0, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-wide v3, 0x8b800000000L

    invoke-static {v3, v4, v15}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Lgg/a;

    invoke-direct {v4, v13}, Lgg/a;-><init>(I)V

    move-object/from16 v0, p0

    invoke-static/range {v0 .. v6}, Lvh/r0;->g(Lvh/r0;Lsh/h;Ljava/lang/String;Ljava/lang/String;Lgg/a;Ljava/lang/Integer;I)V

    :cond_a49
    iget-object v2, v0, Lvh/r0;->a:Landroid/app/Activity;

    invoke-virtual {v1, v2}, Lsh/h;->g(Landroid/app/Activity;)V

    return-void
.end method

.method public final f(Ljava/util/List;)V
    .registers 26
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    move-object/from16 v2, p0

    iget-object v0, v2, Lvh/r0;->b:Log/a0$a;

    iget-object v0, v0, Log/a0$a;->m:Lag/z;

    const-wide v3, 0x8bd00000000L

    sget-object v1, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v3, v4, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Lag/z;->d(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    if-eqz v0, :cond_59

    const/4 v3, 0x1

    new-array v3, v3, [C

    const/16 v4, 0x2c

    const/4 v5, 0x0

    aput-char v4, v3, v5

    const/4 v4, 0x6

    invoke-static {v0, v3, v4}, Lxc/n;->W(Ljava/lang/CharSequence;[CI)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    invoke-static {v0}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v3

    invoke-static {v3}, Ldc/a0;->c(I)I

    move-result v3

    const/16 v4, 0x10

    if-ge v3, v4, :cond_36

    const/16 v3, 0x10

    :cond_36
    new-instance v4, Ljava/util/LinkedHashMap;

    invoke-direct {v4, v3}, Ljava/util/LinkedHashMap;-><init>(I)V

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_3f
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_5b

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    const/16 v5, 0x3d

    invoke-static {v3, v5}, Lxc/n;->h0(Ljava/lang/String;C)Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v3, v3}, Lxc/n;->c0(CLjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v4, v6, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_3f

    :cond_59
    sget-object v4, Ldc/v;->a:Ldc/v;

    :cond_5b
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0, v4}, Ljava/util/LinkedHashMap;-><init>(Ljava/util/Map;)V

    new-instance v6, Lsh/h;

    sget-object v3, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v3

    const v4, 0x7f13045f

    invoke-virtual {v3, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    const-wide v4, 0x8c400000000L

    invoke-static {v4, v5, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const v4, 0x7f13032f

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v5

    invoke-virtual {v5, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    const-wide v7, 0x8d400000000L

    invoke-static {v7, v8, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-string v1, " ("

    const-string v5, ")"

    invoke-static {v3, v1, v4, v5}, Lcom/applovin/impl/v8;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v3, Lah/a1;

    const/16 v4, 0xd

    invoke-direct {v3, v2, v4}, Lah/a1;-><init>(Ljava/lang/Object;I)V

    const/4 v4, 0x4

    invoke-direct {v6, v1, v3, v4}, Lsh/h;-><init>(Ljava/lang/String;Lpc/a;I)V

    move-object/from16 v1, p1

    check-cast v1, Ljava/lang/Iterable;

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v23

    :goto_a5
    invoke-interface/range {v23 .. v23}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_e0

    invoke-interface/range {v23 .. v23}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    move-object v7, v3

    check-cast v7, Ljava/lang/CharSequence;

    new-instance v21, Ljh/q;

    const/4 v5, 0x1

    move-object/from16 v3, p1

    move-object v4, v0

    move-object/from16 v0, v21

    invoke-direct/range {v0 .. v5}, Ljh/q;-><init>(Ljava/lang/Comparable;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    const v22, 0xfffc

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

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

    move-object v5, v6

    move-object v6, v1

    invoke-static/range {v5 .. v22}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    move-object v0, v4

    move-object v6, v5

    goto :goto_a5

    :cond_e0
    move-object v5, v6

    iget-object v0, v2, Lvh/r0;->a:Landroid/app/Activity;

    invoke-virtual {v5, v0}, Lsh/h;->g(Landroid/app/Activity;)V

    return-void
.end method

###### Class vh.r0.a (vh.r0$a)
.class public final Lvh/r0$a;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lpc/a<",
        "Lcc/r;",
        ">;"
    }
.end annotation


# instance fields
.field public final synthetic a:Lvh/r0;


# direct methods
.method public constructor <init>(Lvh/r0;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lvh/r0$a;->a:Lvh/r0;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 2

    iget-object v0, p0, Lvh/r0$a;->a:Lvh/r0;

    invoke-virtual {v0}, Lvh/r0;->c()V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0
.end method

###### Class vh.r0.b (vh.r0$b)
.class public final Lvh/r0$b;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/l;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lpc/l<",
        "Ljava/lang/String;",
        "Lcc/r;",
        ">;"
    }
.end annotation


# instance fields
.field public final synthetic a:Lvh/r0;

.field public final synthetic b:Ljava/lang/Object;

.field public final synthetic c:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/util/Map;Lvh/r0;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p3, p0, Lvh/r0$b;->a:Lvh/r0;

    iput-object p2, p0, Lvh/r0$b;->b:Ljava/lang/Object;

    iput-object p1, p0, Lvh/r0$b;->c:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 9

    check-cast p1, Ljava/lang/String;

    iget-object v0, p0, Lvh/r0$b;->a:Lvh/r0;

    sget-object v1, Lxa/k;->a:[Ljava/lang/String;

    const-wide v2, 0xe1200000000L

    invoke-static {v2, v3, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-static {p1}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_18

    invoke-virtual {v0}, Lvh/r0;->c()V

    goto :goto_5e

    :cond_18
    iget-object v2, p0, Lvh/r0$b;->b:Ljava/lang/Object;

    new-instance v3, Ljava/util/LinkedHashMap;

    invoke-direct {v3, v2}, Ljava/util/LinkedHashMap;-><init>(Ljava/util/Map;)V

    iget-object v2, p0, Lvh/r0$b;->c:Ljava/lang/String;

    invoke-interface {v3, v2, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object p1, v0, Lvh/r0;->b:Log/a0$a;

    iget-object p1, p1, Log/a0$a;->m:Lag/z;

    const-wide v4, 0x120000000000L

    invoke-static {v4, v5, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-instance v4, Lorg/json/JSONObject;

    const-wide v5, 0x120500000000L

    invoke-static {v5, v6, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-direct {v4, v3}, Lorg/json/JSONObject;-><init>(Ljava/util/Map;)V

    invoke-virtual {v4}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v2, v1}, Lag/z;->i(Ljava/lang/Object;Ljava/lang/Object;)V

    sget-object p1, Lcc/r;->a:Lcc/r;

    sget-object p1, Log/a0;->a:Log/a0;

    sget-object p1, Lkg/g3;->i:Lkg/g3$a;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lkg/g3$a;->f()Landroid/content/SharedPreferences;

    move-result-object p1

    sget-object v1, Log/a0;->b:Ljava/lang/Object;

    invoke-static {v1}, Log/a0;->q(Ljava/util/List;)Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v1}, Log/a0;->k(Landroid/content/SharedPreferences;Ljava/lang/String;)V

    invoke-virtual {v0}, Lvh/r0;->c()V

    :goto_5e
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1
.end method

###### Class vh.r0.c (vh.r0$c)
.class public final Lvh/r0$c;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic a:Ljava/lang/String;

.field public final synthetic b:Lvh/r0;

.field public final synthetic c:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/util/Map;Lvh/r0;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lvh/r0$c;->a:Ljava/lang/String;

    iput-object p3, p0, Lvh/r0$c;->b:Lvh/r0;

    iput-object p2, p0, Lvh/r0$c;->c:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 9

    iget-object v0, p0, Lvh/r0$c;->a:Ljava/lang/String;

    const-string v1, "Value ["

    const/4 v2, 0x0

    :try_start_5
    new-instance v3, Lsh/a3;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "]"

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v4, 0x0

    const/16 v5, 0xe

    invoke-direct {v3, v1, v4, v2, v5}, Lsh/a3;-><init>(Ljava/lang/String;ZLhh/p;I)V

    iget-object v1, p0, Lvh/r0$c;->b:Lvh/r0;

    iget-object v4, v1, Lvh/r0;->a:Landroid/app/Activity;

    new-instance v5, Lvh/r0$a;

    invoke-direct {v5, v1}, Lvh/r0$a;-><init>(Lvh/r0;)V

    new-instance v6, Lvh/r0$b;

    iget-object v7, p0, Lvh/r0$c;->c:Ljava/lang/Object;

    invoke-direct {v6, v0, v7, v1}, Lvh/r0$b;-><init>(Ljava/lang/String;Ljava/util/Map;Lvh/r0;)V

    invoke-virtual {v3, v4, v5, v6}, Lsh/a3;->q(Landroid/app/Activity;Lpc/a;Lpc/l;)V
    :try_end_31
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_31} :catch_32

    return-void

    :catch_32
    move-exception v0

    invoke-static {v0, v2}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method

###### Class vh.r0.d (vh.r0$d)
.class public final Lvh/r0$d;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lpc/a<",
        "Lcc/r;",
        ">;"
    }
.end annotation


# instance fields
.field public final synthetic a:Lvh/r0;


# direct methods
.method public constructor <init>(Lvh/r0;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lvh/r0$d;->a:Lvh/r0;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 2

    iget-object v0, p0, Lvh/r0$d;->a:Lvh/r0;

    invoke-virtual {v0}, Lvh/r0;->e()V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0
.end method

###### Class vh.r0.e (vh.r0$e)
.class public final Lvh/r0$e;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/l;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lpc/l<",
        "Ljava/lang/String;",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# static fields
.field public static final a:Lvh/r0$e;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lvh/r0$e;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lvh/r0$e;->a:Lvh/r0$e;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 5

    check-cast p1, Ljava/lang/String;

    const-wide v0, 0xd5b00000000L

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    return-object p1
.end method

###### Class vh.r0.f (vh.r0$f)
.class public final Lvh/r0$f;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/p;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lpc/p<",
        "Ljava/util/Collection<",
        "+",
        "Ljava/lang/String;",
        ">;",
        "Ljava/util/Collection<",
        "+",
        "Ljava/lang/String;",
        ">;",
        "Lcc/r;",
        ">;"
    }
.end annotation


# instance fields
.field public final synthetic a:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public final synthetic b:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public final synthetic c:Lvh/r0;


# direct methods
.method public constructor <init>(Ljava/util/List;Ljava/util/List;Lvh/r0;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Lvh/r0;",
            ")V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lvh/r0$f;->a:Ljava/util/List;

    iput-object p2, p0, Lvh/r0$f;->b:Ljava/util/List;

    iput-object p3, p0, Lvh/r0$f;->c:Lvh/r0;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 13

    check-cast p1, Ljava/util/Collection;

    check-cast p2, Ljava/util/Collection;

    iget-object p2, p0, Lvh/r0$f;->c:Lvh/r0;

    sget-object v0, Lxa/k;->a:[Ljava/lang/String;

    const-wide v1, 0x11eb00000000L

    invoke-static {v1, v2, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v1, 0x11f300000000L

    invoke-static {v1, v2, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-interface {p1}, Ljava/util/Collection;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_d4

    iget-object v1, p0, Lvh/r0$f;->a:Ljava/util/List;

    invoke-virtual {v1, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_d4

    invoke-interface {p1}, Ljava/util/Collection;->size()I

    move-result v1

    iget-object v2, p0, Lvh/r0$f;->b:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ne v1, v2, :cond_5a

    iget-object p1, p2, Lvh/r0;->b:Log/a0$a;

    iget-object p1, p1, Log/a0$a;->m:Lag/z;

    const-wide v1, 0x107d00000000L

    invoke-static {v1, v2, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    const/4 v0, 0x0

    invoke-virtual {p1, p2, v0}, Lag/z;->i(Ljava/lang/Object;Ljava/lang/Object;)V

    sget-object p1, Lcc/r;->a:Lcc/r;

    sget-object p1, Log/a0;->a:Log/a0;

    sget-object p1, Lkg/g3;->i:Lkg/g3$a;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lkg/g3$a;->f()Landroid/content/SharedPreferences;

    move-result-object p1

    sget-object p2, Log/a0;->b:Ljava/lang/Object;

    invoke-static {p2}, Log/a0;->q(Ljava/util/List;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Log/a0;->k(Landroid/content/SharedPreferences;Ljava/lang/String;)V

    goto :goto_d4

    :cond_5a
    iget-object v1, p2, Lvh/r0;->b:Log/a0$a;

    iget-object v1, v1, Log/a0$a;->m:Lag/z;

    const-wide v2, 0x53a00000000L

    invoke-static {v2, v3, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    move-object v3, p1

    check-cast v3, Ljava/lang/Iterable;

    const-wide v4, 0x54000000000L

    invoke-static {v4, v5, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const/4 v7, 0x0

    const/16 v8, 0x3e

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-static/range {v3 .. v8}, Ldc/s;->h0(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/String;Lpc/l;I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, v2, p1}, Lag/z;->i(Ljava/lang/Object;Ljava/lang/Object;)V

    sget-object p1, Lcc/r;->a:Lcc/r;

    sget-object p1, Log/a0;->a:Log/a0;

    sget-object p1, Lkg/g3;->i:Lkg/g3$a;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lkg/g3$a;->f()Landroid/content/SharedPreferences;

    move-result-object p1

    sget-object v1, Log/a0;->b:Ljava/lang/Object;

    invoke-static {v1}, Log/a0;->q(Ljava/util/List;)Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v1}, Log/a0;->k(Landroid/content/SharedPreferences;Ljava/lang/String;)V

    iget-object v2, p2, Lvh/r0;->a:Landroid/app/Activity;

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    const v1, 0x7f13045b

    invoke-virtual {p1, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    const-wide v4, 0x94f00000000L

    invoke-static {v4, v5, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const/16 p1, 0x14

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v0

    const-wide/16 v4, 0x3e8

    long-to-double v4, v4

    mul-double v0, v0, v4

    double-to-long v0, v0

    new-instance v5, Lag/a0;

    invoke-direct {v5, v0, v1}, Lag/a0;-><init>(J)V

    new-instance v7, Lah/f0;

    const/16 p1, 0x13

    invoke-direct {v7, p2, p1}, Lah/f0;-><init>(Ljava/lang/Object;I)V

    new-instance v8, Lvh/o0;

    const/4 p1, 0x1

    invoke-direct {v8, p1, p2}, Lvh/o0;-><init>(ILvh/r0;)V

    const/16 v9, 0x14

    const/4 v4, 0x0

    invoke-static/range {v2 .. v9}, Lsh/h$a;->a(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Lag/a0;Lag/a0;Lpc/a;Lpc/a;I)V

    :cond_d4
    :goto_d4
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1
.end method

###### Class vh.r0.g (vh.r0$g)
.class public final Lvh/r0$g;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic a:Ljava/util/List;

.field public final synthetic b:Lvh/r0;


# direct methods
.method public constructor <init>(Ljava/util/List;Lvh/r0;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lvh/r0$g;->a:Ljava/util/List;

    iput-object p2, p0, Lvh/r0$g;->b:Lvh/r0;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 11

    iget-object v0, p0, Lvh/r0$g;->a:Ljava/util/List;

    iget-object v1, p0, Lvh/r0$g;->b:Lvh/r0;

    iget-object v2, v1, Lvh/r0;->b:Log/a0$a;

    iget-object v3, v1, Lvh/r0;->a:Landroid/app/Activity;

    const/4 v4, 0x0

    :try_start_9
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v5
    :try_end_d
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_d} :catch_2c

    sget-object v6, Lxa/k;->a:[Ljava/lang/String;

    if-eqz v5, :cond_2e

    :try_start_11
    sget-boolean v0, Lvh/m1;->a:Z

    sget-object v0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    const v1, 0x7f130197

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    const-wide v1, 0xaae00000000L

    invoke-static {v1, v2, v6}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-static {v3, v0, v4}, Lvh/m1;->B(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Number;)V

    return-void

    :catch_2c
    move-exception v0

    goto :goto_88

    :cond_2e
    iget-object v5, v2, Log/a0$a;->m:Lag/z;

    const-wide v7, 0xabd00000000L

    invoke-static {v7, v8, v6}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v7}, Lag/z;->d(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    if-eqz v5, :cond_4f

    const/4 v7, 0x1

    new-array v7, v7, [C

    const/4 v8, 0x0

    const/16 v9, 0x2c

    aput-char v9, v7, v8

    const/4 v8, 0x6

    invoke-static {v5, v7, v8}, Lxc/n;->W(Ljava/lang/CharSequence;[CI)Ljava/util/List;

    move-result-object v5

    goto :goto_51

    :cond_4f
    sget-object v5, Ldc/u;->a:Ldc/u;

    :goto_51
    new-instance v7, Llh/t;

    sget-object v8, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v8

    const v9, 0x7f1300ca

    invoke-virtual {v8, v9}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    const-wide v8, 0xac400000000L    # 5.8482203999003E-311

    invoke-static {v8, v9, v6}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    iget-object v2, v2, Log/a0$a;->d:Ljava/lang/String;

    new-instance v2, Lvh/r0$d;

    invoke-direct {v2, v1}, Lvh/r0$d;-><init>(Lvh/r0;)V

    sget-object v6, Lvh/r0$e;->a:Lvh/r0$e;

    invoke-direct {v7, v3, v0, v2, v6}, Llh/t;-><init>(Landroid/app/Activity;Ljava/util/List;Lpc/a;Lpc/l;)V

    move-object v2, v5

    check-cast v2, Ljava/util/Collection;

    invoke-interface {v2}, Ljava/util/Collection;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_7d

    move-object v2, v0

    :cond_7d
    check-cast v2, Ljava/util/Collection;

    new-instance v3, Lvh/r0$f;

    invoke-direct {v3, v5, v0, v1}, Lvh/r0$f;-><init>(Ljava/util/List;Ljava/util/List;Lvh/r0;)V

    invoke-virtual {v7, v2, v3}, Llh/t;->b(Ljava/util/Collection;Lpc/p;)V
    :try_end_87
    .catch Ljava/lang/Exception; {:try_start_11 .. :try_end_87} :catch_2c

    return-void

    :goto_88
    invoke-static {v0, v4}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method

###### Class vh.r0.h (vh.r0$h)
.class public final Lvh/r0$h;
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
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;TT;)I"
        }
    .end annotation

    check-cast p1, Ljava/lang/String;

    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v0

    sget-object v1, Lxa/k;->a:[Ljava/lang/String;

    if-nez v0, :cond_b

    goto :goto_23

    :cond_b
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    const-wide v2, 0xdd000000000L

    invoke-static {v2, v3, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    const-wide v2, 0xde000000000L

    invoke-static {v2, v3, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    :goto_23
    check-cast p2, Ljava/lang/String;

    invoke-interface {p2}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-nez v0, :cond_2c

    goto :goto_44

    :cond_2c
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    const-wide v2, 0xdf100000000L

    invoke-static {v2, v3, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-virtual {p2, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p2

    const-wide v2, 0xe0100000000L

    invoke-static {v2, v3, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    :goto_44
    invoke-static {p1, p2}, Lcom/google/android/gms/common/api/internal/n;->b(Ljava/lang/Comparable;Ljava/lang/Comparable;)I

    move-result p1

    return p1
.end method

###### Class vh.r0.i (vh.r0$i)
.class public final Lvh/r0$i;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lvh/r0;

.field public final synthetic b:Ljava/util/List;


# direct methods
.method public constructor <init>(Ljava/util/List;Lvh/r0;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lvh/r0$i;->a:Lvh/r0;

    iput-object p1, p0, Lvh/r0$i;->b:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    :try_start_0
    iget-object v0, p0, Lvh/r0$i;->a:Lvh/r0;

    iget-object v1, p0, Lvh/r0$i;->b:Ljava/util/List;

    invoke-virtual {v0, v1}, Lvh/r0;->f(Ljava/util/List;)V
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_7} :catch_8

    return-void

    :catch_8
    move-exception v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method

###### Class vh.r0.j (vh.r0$j)
.class public final Lvh/r0$j;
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
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;TT;)I"
        }
    .end annotation

    check-cast p1, Ljava/lang/String;

    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v0

    sget-object v1, Lxa/k;->a:[Ljava/lang/String;

    if-nez v0, :cond_b

    goto :goto_23

    :cond_b
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    const-wide v2, 0xe1800000000L

    invoke-static {v2, v3, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    const-wide v2, 0xe2800000000L

    invoke-static {v2, v3, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    :goto_23
    check-cast p2, Ljava/lang/String;

    invoke-interface {p2}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-nez v0, :cond_2c

    goto :goto_44

    :cond_2c
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    const-wide v2, 0xe3900000000L

    invoke-static {v2, v3, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-virtual {p2, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p2

    const-wide v2, 0xe4900000000L

    invoke-static {v2, v3, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    :goto_44
    invoke-static {p1, p2}, Lcom/google/android/gms/common/api/internal/n;->b(Ljava/lang/Comparable;Ljava/lang/Comparable;)I

    move-result p1

    return p1
.end method

###### Class vh.m0 (vh.m0)
.class public final synthetic Lvh/m0;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:Ljava/lang/String;

.field public final synthetic b:Ljava/util/Map;

.field public final synthetic c:Lvh/r0;

.field public final synthetic d:Ljava/lang/String;

.field public final synthetic e:Z

.field public final synthetic f:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/String;Ljava/util/Map;Lvh/r0;Ljava/lang/String;ZLjava/lang/String;)V
    .registers 7

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lvh/m0;->a:Ljava/lang/String;

    iput-object p2, p0, Lvh/m0;->b:Ljava/util/Map;

    iput-object p3, p0, Lvh/m0;->c:Lvh/r0;

    iput-object p4, p0, Lvh/m0;->d:Ljava/lang/String;

    iput-boolean p5, p0, Lvh/m0;->e:Z

    iput-object p6, p0, Lvh/m0;->f:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 22

    move-object/from16 v0, p0

    new-instance v1, Lsh/h;

    new-instance v2, Leg/a;

    const/16 v3, 0xc

    iget-object v4, v0, Lvh/m0;->c:Lvh/r0;

    invoke-direct {v2, v4, v3}, Leg/a;-><init>(Ljava/lang/Object;I)V

    const/4 v3, 0x4

    iget-object v5, v0, Lvh/m0;->a:Ljava/lang/String;

    invoke-direct {v1, v5, v2, v3}, Lsh/h;-><init>(Ljava/lang/String;Lpc/a;I)V

    iget-object v2, v0, Lvh/m0;->b:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v19

    :goto_1d
    invoke-interface/range {v19 .. v19}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_71

    invoke-interface/range {v19 .. v19}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    iget-object v5, v0, Lvh/m0;->d:Ljava/lang/String;

    invoke-static {v3, v5}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v12

    new-instance v5, Lhh/t;

    const/4 v6, 0x6

    iget-object v7, v0, Lvh/m0;->f:Ljava/lang/String;

    invoke-direct {v5, v3, v4, v7, v6}, Lhh/t;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    const v18, 0xfbee

    const/4 v3, 0x0

    move-object v6, v4

    const/4 v4, 0x0

    move-object/from16 v17, v5

    const/4 v5, 0x0

    move-object v7, v6

    iget-boolean v6, v0, Lvh/m0;->e:Z

    move-object v8, v7

    const/4 v7, 0x0

    move-object v9, v8

    const/4 v8, 0x0

    move-object v10, v9

    const/4 v9, 0x0

    move-object v11, v10

    const/4 v10, 0x0

    move-object v13, v11

    const/4 v11, 0x0

    move-object v14, v13

    const/4 v13, 0x0

    move-object v15, v14

    const/4 v14, 0x0

    move-object/from16 v16, v15

    const/4 v15, 0x0

    move-object/from16 v20, v16

    const/16 v16, 0x0

    move-object/from16 v0, v20

    invoke-static/range {v1 .. v18}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    move-object v4, v0

    move-object/from16 v0, p0

    goto :goto_1d

    :cond_71
    move-object v0, v4

    iget-object v0, v0, Lvh/r0;->a:Landroid/app/Activity;

    invoke-virtual {v1, v0}, Lsh/h;->g(Landroid/app/Activity;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0
.end method
