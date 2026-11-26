###### Class vg.q (vg.q)
.class public final Lvg/q;
.super Log/m;


# instance fields
.field public final b:Lcc/n;


# direct methods
.method public constructor <init>()V
    .registers 3

    invoke-direct {p0}, Log/m;-><init>()V

    new-instance v0, Lah/m0;

    const/16 v1, 0x13

    invoke-direct {v0, v1}, Lah/m0;-><init>(I)V

    new-instance v1, Lcc/n;

    invoke-direct {v1, v0}, Lcc/n;-><init>(Lpc/a;)V

    iput-object v1, p0, Lvg/q;->b:Lcc/n;

    return-void
.end method

.method public static Q(Ljh/j;Ljava/lang/String;Lng/c;)Lng/e;
    .registers 11

    new-instance v0, Lng/e;

    invoke-direct {v0}, Lng/e;-><init>()V

    iget-object v1, p0, Ljh/j;->c:Lfg/c;

    iget-object v1, v1, Lfg/c;->a:Ljava/lang/String;

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Lng/e;->w(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p0, p0, Ljh/j;->c:Lfg/c;

    iget-object v1, p0, Lfg/c;->a:Ljava/lang/String;

    iput-object v1, v0, Lng/e;->c:Ljava/lang/String;

    iget-object p0, p0, Lfg/c;->p:Ljava/lang/String;

    if-eqz p0, :cond_4d

    const-string v1, "://"

    const/4 v2, 0x6

    const/4 v3, 0x0

    invoke-static {p0, v1, v3, v3, v2}, Lxc/n;->H(Ljava/lang/CharSequence;Ljava/lang/String;IZI)I

    move-result v1

    if-gez v1, :cond_22

    goto :goto_2d

    :cond_22
    add-int/lit8 v1, v1, 0x3

    const/16 v2, 0x2f

    const/4 v4, 0x4

    invoke-static {p0, v2, v1, v4}, Lxc/n;->G(Ljava/lang/CharSequence;CII)I

    move-result v2

    if-gez v2, :cond_2f

    :goto_2d
    move-object v2, p0

    goto :goto_4d

    :cond_2f
    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p0, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v6

    const/4 v7, 0x1

    invoke-static {v6, v5, v7, v3, v4}, Lxc/n;->H(Ljava/lang/CharSequence;Ljava/lang/String;IZI)I

    move-result v4

    if-gez v4, :cond_3f

    goto :goto_2d

    :cond_3f
    invoke-virtual {p0, v3, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    add-int/2addr v2, v4

    invoke-virtual {p0, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto :goto_2d

    :cond_4d
    :goto_4d
    iput-object v2, v0, Lng/e;->e:Ljava/lang/String;

    iput-object p1, v0, Lng/e;->g:Ljava/lang/String;

    iput-object p2, v0, Lng/e;->f:Lng/c;

    return-object v0
.end method


# virtual methods
.method public final F()Ljava/util/List;
    .registers 17
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lng/e;",
            ">;"
        }
    .end annotation

    move-object/from16 v1, p0

    invoke-virtual {v1}, Lvg/q;->P()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    sget-object v3, Ldc/u;->a:Ldc/u;

    if-nez v2, :cond_f

    return-object v3

    :cond_f
    new-instance v2, Lah/d5$a;

    const/16 v4, 0xf

    const/4 v5, 0x0

    invoke-direct {v2, v5, v4}, Lah/d5$a;-><init>(Ljava/lang/String;I)V

    :try_start_17
    invoke-virtual {v1}, Lvg/q;->R()Ljh/f0;

    move-result-object v4

    invoke-virtual {v4, v0, v2}, Ljh/f0;->e(Ljava/lang/String;Lah/d5$a;)Ljava/util/ArrayList;

    move-result-object v0
    :try_end_1f
    .catch Ljava/lang/Exception; {:try_start_17 .. :try_end_1f} :catch_165

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v4

    const/4 v6, 0x0

    const/4 v7, 0x0

    :cond_2a
    :goto_2a
    sget-object v8, Lxa/k;->a:[Ljava/lang/String;

    if-ge v7, v4, :cond_8f

    invoke-virtual {v0, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    add-int/lit8 v7, v7, 0x1

    move-object v10, v9

    check-cast v10, Ljh/j;

    iget-object v11, v10, Ljh/j;->c:Lfg/c;

    iget-object v11, v11, Lfg/c;->a:Ljava/lang/String;

    invoke-virtual {v11}, Ljava/lang/String;->length()I

    move-result v12

    if-nez v12, :cond_42

    goto :goto_5a

    :cond_42
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v12

    const-wide v13, 0x4aed00000000L

    invoke-static {v13, v14, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-virtual {v11, v12}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v11

    const-wide v12, 0x4afd00000000L

    invoke-static {v12, v13, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    :goto_5a
    iget-object v10, v10, Ljh/j;->l:Ljava/lang/String;

    if-eqz v10, :cond_2a

    const-wide v12, 0x4b0e00000000L

    invoke-static {v12, v13, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-static {v11, v10, v6}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v10

    if-nez v10, :cond_2a

    const-wide v12, 0x4b1600000000L

    invoke-static {v12, v13, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-static {v11, v10, v6}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v10

    if-nez v10, :cond_2a

    const-wide v12, 0x4b1c00000000L

    invoke-static {v12, v13, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-static {v11, v8, v6}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v8

    if-nez v8, :cond_2a

    invoke-virtual {v3, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2a

    :cond_8f
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v7

    const/4 v0, 0x0

    :goto_99
    if-ge v0, v7, :cond_164

    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    add-int/lit8 v10, v0, 0x1

    check-cast v9, Ljh/j;

    iget-object v0, v9, Ljh/j;->l:Ljava/lang/String;

    const-wide v11, 0x4b2400000000L

    :try_start_aa
    invoke-static {v11, v12, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-static {v0, v9, v6}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v9
    :try_end_b2
    .catch Ljava/lang/Exception; {:try_start_aa .. :try_end_b2} :catch_151

    if-eqz v9, :cond_bf

    :try_start_b4
    invoke-virtual {v1, v0, v4}, Lvg/q;->N(Ljava/lang/String;Ljava/util/ArrayList;)V
    :try_end_b7
    .catch Ljava/lang/Exception; {:try_start_b4 .. :try_end_b7} :catch_b9

    move v0, v10

    goto :goto_99

    :catch_b9
    move-exception v0

    move-object v6, v5

    move v5, v7

    const/4 v7, 0x0

    goto/16 :goto_15b

    :cond_bf
    :try_start_bf
    invoke-virtual {v1}, Lvg/q;->R()Ljh/f0;

    move-result-object v9

    invoke-virtual {v9, v0, v2}, Ljh/f0;->e(Ljava/lang/String;Lah/d5$a;)Ljava/util/ArrayList;

    move-result-object v9

    invoke-virtual {v9}, Ljava/util/ArrayList;->size()I

    move-result v11

    const/4 v0, 0x0

    :goto_cc
    if-ge v0, v11, :cond_157

    invoke-virtual {v9, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v12

    add-int/lit8 v13, v0, 0x1

    check-cast v12, Ljh/j;

    iget-object v0, v12, Ljh/j;->l:Ljava/lang/String;
    :try_end_d8
    .catch Ljava/lang/Exception; {:try_start_bf .. :try_end_d8} :catch_151

    if-nez v0, :cond_dc

    move v0, v13

    goto :goto_cc

    :cond_dc
    :try_start_dc
    iget-object v14, v12, Ljh/j;->c:Lfg/c;

    iget-object v14, v14, Lfg/c;->a:Ljava/lang/String;
    :try_end_e0
    .catch Ljava/lang/Exception; {:try_start_dc .. :try_end_e0} :catch_154

    :try_start_e0
    invoke-virtual {v14}, Ljava/lang/String;->length()I

    move-result v15

    if-nez v15, :cond_e7

    goto :goto_ff

    :cond_e7
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v15

    const-wide v5, 0x4b2900000000L

    invoke-static {v5, v6, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-virtual {v14, v15}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v14

    const-wide v5, 0x4b3900000000L

    invoke-static {v5, v6, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    :goto_ff
    const-wide v5, 0x4b4a00000000L

    invoke-static {v5, v6, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x0

    invoke-static {v14, v5, v6}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v5
    :try_end_10d
    .catch Ljava/lang/Exception; {:try_start_e0 .. :try_end_10d} :catch_151

    if-nez v5, :cond_14d

    move v5, v7

    const-wide v6, 0x4b5200000000L

    :try_start_115
    invoke-static {v6, v7, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6
    :try_end_119
    .catch Ljava/lang/Exception; {:try_start_115 .. :try_end_119} :catch_14a

    const/4 v7, 0x0

    :try_start_11a
    invoke-static {v14, v6, v7}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v6
    :try_end_11e
    .catch Ljava/lang/Exception; {:try_start_11a .. :try_end_11e} :catch_147

    if-eqz v6, :cond_125

    :goto_120
    move v7, v5

    move v0, v13

    const/4 v5, 0x0

    const/4 v6, 0x0

    goto :goto_cc

    :cond_125
    const-wide v14, 0x4b5800000000L

    :try_start_12a
    invoke-static {v14, v15, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v0, v6, v7}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v6

    if-eqz v6, :cond_13b

    invoke-virtual {v1, v0, v4}, Lvg/q;->N(Ljava/lang/String;Ljava/util/ArrayList;)V

    goto :goto_120

    :catch_138
    move-exception v0

    const/4 v6, 0x0

    goto :goto_143

    :cond_13b
    iget-object v6, v12, Ljh/j;->c:Lfg/c;

    iget-object v6, v6, Lfg/c;->a:Ljava/lang/String;

    invoke-virtual {v1, v0, v6, v4, v2}, Lvg/q;->O(Ljava/lang/String;Ljava/lang/String;Ljava/util/ArrayList;Lah/d5$a;)V
    :try_end_142
    .catch Ljava/lang/Exception; {:try_start_12a .. :try_end_142} :catch_138

    goto :goto_120

    :goto_143
    :try_start_143
    invoke-static {v0, v6}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V
    :try_end_146
    .catch Ljava/lang/Exception; {:try_start_143 .. :try_end_146} :catch_147

    goto :goto_120

    :catch_147
    move-exception v0

    :goto_148
    const/4 v6, 0x0

    goto :goto_15b

    :catch_14a
    move-exception v0

    :goto_14b
    const/4 v7, 0x0

    goto :goto_148

    :cond_14d
    move v0, v13

    const/4 v5, 0x0

    goto/16 :goto_cc

    :catch_151
    move-exception v0

    move v5, v7

    goto :goto_14b

    :catch_154
    move-exception v0

    move v5, v7

    goto :goto_14b

    :cond_157
    move v0, v10

    const/4 v5, 0x0

    goto/16 :goto_99

    :goto_15b
    invoke-static {v0, v6}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    move v7, v5

    move-object v5, v6

    move v0, v10

    const/4 v6, 0x0

    goto/16 :goto_99

    :cond_164
    return-object v4

    :catch_165
    move-exception v0

    move-object v6, v5

    invoke-static {v0, v6}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-object v3
.end method

.method public final G(Ljh/j;Lah/d5$a;)Ljava/util/List;
    .registers 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljh/j;",
            "Lah/d5$a;",
            ")",
            "Ljava/util/List<",
            "Ljh/j;",
            ">;"
        }
    .end annotation

    const-wide v0, 0x4b7900000000L    # 4.099908067724E-310

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    sget-object v0, Ldc/u;->a:Ldc/u;

    if-eqz p1, :cond_1d

    iget-object v1, p1, Ljh/j;->l:Ljava/lang/String;

    if-eqz v1, :cond_88

    invoke-virtual {p0}, Lvg/q;->R()Ljh/f0;

    move-result-object v0

    iget-object v1, p2, Lah/d5$a;->d:Ljava/lang/String;

    invoke-virtual {v0, p2, v1, p1}, Ljh/f0;->d(Lah/d5$a;Ljava/lang/String;Ljh/j;)Ljava/util/List;

    move-result-object p1

    return-object p1

    :cond_1d
    invoke-virtual {p0}, Lvg/q;->P()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_28

    goto :goto_88

    :cond_28
    const/4 v1, 0x0

    :try_start_29
    invoke-virtual {p0}, Lvg/q;->R()Ljh/f0;

    move-result-object v3

    invoke-virtual {v3, p1, p2}, Ljh/f0;->e(Ljava/lang/String;Lah/d5$a;)Ljava/util/ArrayList;

    move-result-object p1
    :try_end_31
    .catch Ljava/lang/Exception; {:try_start_29 .. :try_end_31} :catch_89

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v3

    const/4 v4, 0x0

    const/4 v5, 0x0

    :cond_37
    if-ge v5, v3, :cond_75

    invoke-virtual {p1, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    add-int/lit8 v5, v5, 0x1

    move-object v7, v6

    check-cast v7, Ljh/j;

    iget-object v7, v7, Ljh/j;->c:Lfg/c;

    iget-object v7, v7, Lfg/c;->a:Ljava/lang/String;

    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v8

    if-nez v8, :cond_4d

    goto :goto_65

    :cond_4d
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v8

    const-wide v9, 0x4b7d00000000L

    invoke-static {v9, v10, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-virtual {v7, v8}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v7

    const-wide v8, 0x4b8d00000000L

    invoke-static {v8, v9, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    :goto_65
    const-wide v8, 0x4b9e00000000L

    invoke-static {v8, v9, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8, v4}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v7

    if-eqz v7, :cond_37

    goto :goto_76

    :cond_75
    move-object v6, v1

    :goto_76
    check-cast v6, Ljh/j;

    if-nez v6, :cond_7b

    goto :goto_88

    :cond_7b
    iget-object p1, v6, Ljh/j;->l:Ljava/lang/String;

    if-eqz p1, :cond_88

    invoke-virtual {p0}, Lvg/q;->R()Ljh/f0;

    move-result-object p1

    invoke-virtual {p1, p2, v1, v6}, Ljh/f0;->d(Lah/d5$a;Ljava/lang/String;Ljh/j;)Ljava/util/List;

    move-result-object p1

    return-object p1

    :cond_88
    :goto_88
    return-object v0

    :catch_89
    move-exception p1

    invoke-static {p1, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-object v0
.end method

.method public final N(Ljava/lang/String;Ljava/util/ArrayList;)V
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/ArrayList<",
            "Lng/e;",
            ">;)V"
        }
    .end annotation

    sget-object v0, Lbg/f;->a:Lbg/f;

    iget-object v0, p0, Lvg/q;->b:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map;

    const/16 v1, 0xc

    const/4 v2, 0x0

    invoke-static {p1, v0, v2, v1}, Lbg/f;->o(Ljava/lang/String;Ljava/util/Map;Ljava/lang/Integer;I)Ljava/io/BufferedReader;

    move-result-object p1

    if-nez p1, :cond_14

    return-void

    :cond_14
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    new-instance v1, Lfh/g;

    new-instance v3, Lgh/f;

    new-instance v4, Lvg/p;

    invoke-direct {v4, v0, p2}, Lvg/p;-><init>(Ljava/util/HashMap;Ljava/util/ArrayList;)V

    const/16 p2, 0xb

    invoke-direct {v3, v2, v4, p2}, Lgh/f;-><init>(Lch/m;Lpc/p;I)V

    invoke-direct {v1, p1, v3}, Lfh/g;-><init>(Ljava/io/BufferedReader;Lgh/f;)V

    return-void
.end method

.method public final O(Ljava/lang/String;Ljava/lang/String;Ljava/util/ArrayList;Lah/d5$a;)V
    .registers 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/ArrayList<",
            "Lng/e;",
            ">;",
            "Lah/d5$a;",
            ")V"
        }
    .end annotation

    invoke-virtual {p0}, Lvg/q;->R()Ljh/f0;

    move-result-object v0

    invoke-virtual {v0, p1, p4}, Ljh/f0;->e(Ljava/lang/String;Lah/d5$a;)Ljava/util/ArrayList;

    move-result-object p1

    new-instance p4, Lng/c;

    sget-object v0, Log/i;->e:Log/i;

    invoke-direct {p4, v0, p2, p2}, Lng/c;-><init>(Log/i;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p2

    const/4 v0, 0x0

    const/4 v1, 0x0

    :cond_15
    :goto_15
    if-ge v1, p2, :cond_49

    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    add-int/lit8 v1, v1, 0x1

    check-cast v2, Ljh/j;

    iget-object v3, v2, Ljh/j;->l:Ljava/lang/String;

    if-eqz v3, :cond_3d

    const-wide v4, 0x4b5d00000000L

    sget-object v6, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v4, v5, v6}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4, v0}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v4

    const/4 v5, 0x1

    if-ne v4, v5, :cond_3d

    invoke-static {v2, v3, p4}, Lvg/q;->Q(Ljh/j;Ljava/lang/String;Lng/c;)Lng/e;

    move-result-object v2

    invoke-virtual {p3, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_15

    :cond_3d
    iget-object v3, v2, Ljh/j;->j:Ljava/lang/String;

    if-eqz v3, :cond_15

    invoke-static {v2, v3, p4}, Lvg/q;->Q(Ljh/j;Ljava/lang/String;Lng/c;)Lng/e;

    move-result-object v2

    invoke-virtual {p3, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_15

    :cond_49
    return-void
.end method

.method public final P()Ljava/lang/String;
    .registers 7

    iget-object v0, p0, Log/m;->a:Log/a0$a;

    const/4 v1, 0x0

    if-eqz v0, :cond_6

    goto :goto_7

    :cond_6
    move-object v0, v1

    :goto_7
    iget-object v0, v0, Log/a0$a;->h:Ljava/lang/String;

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    if-eqz v0, :cond_5d

    const-wide v3, 0x4ac200000000L

    invoke-static {v3, v4, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-wide v4, 0x4ac400000000L    # 4.06149994390753E-310

    invoke-static {v4, v5, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x0

    invoke-static {v0, v3, v4, v5}, Lxc/l;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_27

    goto :goto_5d

    :cond_27
    const-wide v3, 0x4ac600000000L

    invoke-static {v3, v4, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x4

    invoke-static {v4, v3, v1}, Lag/c0$a;->a(ILjava/lang/String;Ljava/lang/String;)Lag/c0;

    move-result-object v1

    const-wide v3, 0x4ad300000000L

    invoke-static {v3, v4, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-wide v4, 0x4ade00000000L

    invoke-static {v4, v5, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4, v3}, Lag/c0;->a(Ljava/lang/Object;Ljava/lang/String;)V

    const-wide v3, 0x4ae500000000L

    invoke-static {v3, v4, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Lag/c0;->a(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, v1, Lag/c0;->a:Landroid/net/Uri$Builder;

    invoke-virtual {v0}, Landroid/net/Uri$Builder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_5d
    :goto_5d
    const-wide v0, 0x4ac500000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final R()Ljh/f0;
    .registers 3

    new-instance v0, Ljh/f0;

    iget-object v1, p0, Lvg/q;->b:Lcc/n;

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map;

    invoke-direct {v0, v1}, Ljh/f0;-><init>(Ljava/util/Map;)V

    return-object v0
.end method

.method public final f(Lng/e;)Ljava/lang/String;
    .registers 7

    const-wide v0, 0x4b6700000000L

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    iget-object p1, p1, Lng/e;->g:Ljava/lang/String;

    const/4 v0, 0x0

    if-nez p1, :cond_10

    goto :goto_3d

    :cond_10
    const-wide v3, 0x4b6f00000000L

    invoke-static {v3, v4, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {p1, v1, v2}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v1

    if-nez v1, :cond_21

    return-object p1

    :cond_21
    :try_start_21
    invoke-virtual {p0}, Lvg/q;->R()Ljh/f0;

    move-result-object v1

    new-instance v2, Lah/d5$a;

    const/16 v3, 0xf

    invoke-direct {v2, v0, v3}, Lah/d5$a;-><init>(Ljava/lang/String;I)V

    invoke-virtual {v1, p1, v2}, Ljh/f0;->e(Ljava/lang/String;Lah/d5$a;)Ljava/util/ArrayList;

    move-result-object p1

    invoke-static {p1}, Ldc/s;->c0(Ljava/util/List;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljh/j;

    if-eqz p1, :cond_3d

    iget-object p1, p1, Ljh/j;->j:Ljava/lang/String;
    :try_end_3a
    .catch Ljava/lang/Exception; {:try_start_21 .. :try_end_3a} :catch_3b

    return-object p1

    :catch_3b
    move-exception p1

    goto :goto_3e

    :cond_3d
    :goto_3d
    return-object v0

    :goto_3e
    invoke-static {p1, v0}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-object v0
.end method

###### Class vg.p (vg.p)
.class public final synthetic Lvg/p;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/p;


# instance fields
.field public final synthetic a:Ljava/util/HashMap;

.field public final synthetic b:Ljava/util/ArrayList;


# direct methods
.method public synthetic constructor <init>(Ljava/util/HashMap;Ljava/util/ArrayList;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lvg/p;->a:Ljava/util/HashMap;

    iput-object p2, p0, Lvg/p;->b:Ljava/util/ArrayList;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 9

    check-cast p1, Ljava/util/Map;

    check-cast p2, Ljava/lang/String;

    const-wide v0, 0x4bb200000000L

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v0, 0x4bb700000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    sget-object v0, Lfh/g$b;->e:Lfh/g$b;

    invoke-interface {p1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    if-nez v0, :cond_23

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :cond_23
    sget-object v1, Lfh/g$b;->g:Lfh/g$b;

    invoke-interface {p1, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    const/4 v2, 0x0

    if-eqz v1, :cond_43

    iget-object v3, p0, Lvg/p;->a:Ljava/util/HashMap;

    invoke-interface {v3, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    if-nez v4, :cond_40

    new-instance v4, Lng/c;

    sget-object v5, Log/i;->e:Log/i;

    invoke-direct {v4, v5, v1, v1}, Lng/c;-><init>(Log/i;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v3, v1, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_40
    check-cast v4, Lng/c;

    goto :goto_44

    :cond_43
    move-object v4, v2

    :goto_44
    new-instance v1, Lng/e;

    invoke-direct {v1}, Lng/e;-><init>()V

    invoke-virtual {v1, v2, v0}, Lng/e;->w(Ljava/lang/String;Ljava/lang/String;)V

    iput-object v0, v1, Lng/e;->c:Ljava/lang/String;

    sget-object v0, Lfh/g$b;->m:Lfh/g$b;

    invoke-interface {p1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    iput-object p1, v1, Lng/e;->e:Ljava/lang/String;

    iput-object p2, v1, Lng/e;->g:Ljava/lang/String;

    iput-object v4, v1, Lng/e;->f:Lng/c;

    iget-object p1, p0, Lvg/p;->b:Ljava/util/ArrayList;

    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1
.end method
