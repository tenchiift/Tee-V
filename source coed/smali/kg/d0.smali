###### Class kg.d0 (kg.d0)
.class public final Lkg/d0;
.super Ljava/lang/Object;


# direct methods
.method public static final a(Ljava/lang/String;)Lcc/j;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Lcc/j<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x6

    const/16 v1, 0x7c

    const/4 v2, 0x0

    invoke-static {p0, v1, v2, v0}, Lxc/n;->G(Ljava/lang/CharSequence;CII)I

    move-result v0

    const/4 v1, -0x1

    if-ne v0, v1, :cond_12

    new-instance v0, Lcc/j;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object v0

    :cond_12
    invoke-virtual {p0, v2, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    new-instance v0, Lcc/j;

    invoke-direct {v0, v1, p0}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object v0
.end method

.method public static final b(Lkg/k;)V
    .registers 26

    move-object/from16 v1, p0

    new-instance v8, Lsh/h;

    sget-object v0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    const v2, 0x7f13051a

    invoke-virtual {v0, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    new-instance v2, Lkg/r;

    const/4 v9, 0x0

    invoke-direct {v2, v1, v9}, Lkg/r;-><init>(Lkg/k;I)V

    const/4 v3, 0x4

    invoke-direct {v8, v0, v2, v3}, Lsh/h;-><init>(Ljava/lang/String;Lpc/a;I)V

    const v0, 0x7f13018b

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x2

    const/4 v10, 0x0

    invoke-static {v8, v0, v10, v2}, Lsh/h;->h(Lsh/h;Ljava/lang/String;Ljava/lang/Integer;I)V

    new-instance v4, Ljava/util/ArrayList;

    sget-object v0, Lkg/g3;->m4:Lkg/g3;

    const/16 v2, 0x3b

    invoke-static {v0, v2}, Lkg/g3;->s(Lkg/g3;C)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/util/Collection;

    invoke-direct {v4, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v11

    const/4 v0, 0x0

    const/4 v2, 0x0

    :goto_40
    const/4 v3, 0x1

    if-ge v2, v11, :cond_cb

    invoke-virtual {v4, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    add-int/lit8 v18, v2, 0x1

    add-int/lit8 v19, v0, 0x1

    if-ltz v0, :cond_c5

    check-cast v5, Ljava/lang/String;

    const-string v2, "-"

    invoke-static {v5, v2, v9}, Lxc/l;->w(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_5d

    invoke-static {v3, v5}, Lxc/o;->n0(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v3

    move-object v6, v3

    goto :goto_5e

    :cond_5d
    move-object v6, v5

    :goto_5e
    invoke-static {v6}, Lkg/d0;->a(Ljava/lang/String;)Lcc/j;

    move-result-object v3

    iget-object v7, v3, Lcc/j;->a:Ljava/lang/Object;

    check-cast v7, Ljava/lang/String;

    iget-object v3, v3, Lcc/j;->b:Ljava/lang/Object;

    check-cast v3, Ljava/lang/String;

    if-nez v3, :cond_76

    sget-object v12, Lvh/y0;->a:Lvh/y0;

    invoke-virtual {v12, v7}, Lvh/y0;->f(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    if-nez v12, :cond_77

    move-object v12, v7

    goto :goto_77

    :cond_76
    move-object v12, v3

    :cond_77
    :goto_77
    sget-boolean v13, Lvh/m1;->a:Z

    invoke-static {v0}, Lvh/m1;->s(I)I

    move-result v0

    new-instance v13, Lgg/a;

    invoke-direct {v13, v0}, Lgg/a;-><init>(I)V

    xor-int/lit8 v0, v2, 0x1

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v14

    new-instance v0, Lkg/w;

    move-object/from16 v24, v3

    move v3, v2

    move-object v2, v7

    move-object/from16 v7, v24

    invoke-direct/range {v0 .. v7}, Lkg/w;-><init>(Lkg/k;Ljava/lang/String;ZLjava/util/ArrayList;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const v17, 0xfbdc

    const/4 v3, 0x0

    move-object v1, v4

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v7, 0x0

    move-object/from16 v16, v0

    move-object v0, v8

    const/4 v8, 0x0

    const/4 v6, 0x0

    const/4 v9, 0x0

    move-object v15, v10

    const/4 v10, 0x0

    move-object/from16 v20, v1

    move-object v1, v12

    const/4 v12, 0x0

    move-object v6, v13

    const/16 v21, 0x0

    const/4 v13, 0x0

    move/from16 v22, v11

    move-object v11, v14

    const/4 v14, 0x0

    move-object/from16 v23, v15

    const/4 v15, 0x0

    invoke-static/range {v0 .. v17}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    move-object/from16 v1, p0

    move-object v8, v0

    move/from16 v2, v18

    move/from16 v0, v19

    move-object/from16 v4, v20

    move/from16 v11, v22

    move-object/from16 v10, v23

    const/4 v9, 0x0

    goto/16 :goto_40

    :cond_c5
    move-object/from16 v23, v10

    invoke-static {}, Ldc/l;->N()V

    throw v23

    :cond_cb
    move-object/from16 v20, v4

    move-object v0, v8

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    const v2, 0x7f130033

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual/range {v20 .. v20}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v2

    xor-int/lit8 v5, v2, 0x1

    new-instance v6, Lgg/a;

    const/16 v2, 0x60

    invoke-direct {v6, v2}, Lgg/a;-><init>(I)V

    new-instance v2, Lah/b5;

    const/4 v4, 0x3

    move-object/from16 v7, p0

    move-object/from16 v8, v20

    invoke-direct {v2, v4, v7, v8}, Lah/b5;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    const v17, 0xffce

    move-object/from16 v16, v2

    const/4 v2, 0x0

    const/4 v4, 0x1

    const/4 v3, 0x0

    const/4 v9, 0x1

    const/4 v4, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v10, 0x1

    const/4 v9, 0x0

    const/4 v11, 0x1

    const/4 v10, 0x0

    const/4 v12, 0x1

    const/4 v11, 0x0

    const/4 v13, 0x1

    const/4 v12, 0x0

    const/4 v14, 0x1

    const/4 v13, 0x0

    const/4 v15, 0x1

    const/4 v14, 0x0

    const/16 v18, 0x1

    const/4 v15, 0x0

    invoke-static/range {v0 .. v17}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    invoke-virtual/range {v20 .. v20}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_149

    const v1, 0x7f130504

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lkg/g3;->n4:Lkg/g3;

    const/4 v15, 0x1

    invoke-virtual {v2, v15}, Lkg/g3;->l(Z)Z

    move-result v2

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v11

    new-instance v2, Lkg/x;

    const/4 v6, 0x0

    move-object/from16 v3, p0

    invoke-direct {v2, v3, v6}, Lkg/x;-><init>(Lkg/k;I)V

    const v17, 0xfbfe

    move-object/from16 v16, v2

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    invoke-static/range {v0 .. v17}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    :cond_149
    move-object/from16 v1, p0

    iget-object v1, v1, Lkg/k;->a:Landroid/app/Activity;

    invoke-virtual {v0, v1}, Lsh/h;->g(Landroid/app/Activity;)V

    return-void
.end method

###### Class kg.w (kg.w)
.class public final synthetic Lkg/w;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:Lkg/k;

.field public final synthetic b:Ljava/lang/String;

.field public final synthetic c:Z

.field public final synthetic d:Ljava/util/ArrayList;

.field public final synthetic e:Ljava/lang/String;

.field public final synthetic f:Ljava/lang/String;

.field public final synthetic g:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lkg/k;Ljava/lang/String;ZLjava/util/ArrayList;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 8

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lkg/w;->a:Lkg/k;

    iput-object p2, p0, Lkg/w;->b:Ljava/lang/String;

    iput-boolean p3, p0, Lkg/w;->c:Z

    iput-object p4, p0, Lkg/w;->d:Ljava/util/ArrayList;

    iput-object p5, p0, Lkg/w;->e:Ljava/lang/String;

    iput-object p6, p0, Lkg/w;->f:Ljava/lang/String;

    iput-object p7, p0, Lkg/w;->g:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 28

    move-object/from16 v0, p0

    new-instance v1, Lsh/h;

    sget-object v2, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    const v3, 0x7f13051a

    invoke-virtual {v2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Lah/c5;

    const/4 v4, 0x3

    iget-object v7, v0, Lkg/w;->a:Lkg/k;

    invoke-direct {v3, v7, v4}, Lah/c5;-><init>(Ljava/lang/Object;I)V

    const/4 v4, 0x4

    invoke-direct {v1, v2, v3, v4}, Lsh/h;-><init>(Ljava/lang/String;Lpc/a;I)V

    const/4 v2, 0x0

    const/4 v3, 0x2

    iget-object v4, v0, Lkg/w;->b:Ljava/lang/String;

    invoke-static {v1, v4, v2, v3}, Lsh/h;->h(Lsh/h;Ljava/lang/String;Ljava/lang/Integer;I)V

    iget-boolean v10, v0, Lkg/w;->c:Z

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v10, :cond_5d

    const v5, 0x7f130187

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v6

    invoke-virtual {v6, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v6

    if-lez v6, :cond_5b

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v3}, Ljava/lang/String;->charAt(I)C

    move-result v8

    invoke-static {v8}, Ljava/lang/Character;->isLowerCase(C)Z

    move-result v9

    if-eqz v9, :cond_53

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v9

    invoke-static {v8, v9}, La4/c;->q(CLjava/util/Locale;)Ljava/lang/String;

    move-result-object v8

    goto :goto_57

    :cond_53
    invoke-static {v8}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v8

    :goto_57
    invoke-static {v6, v8, v5, v2}, La0/g;->e(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v5

    :cond_5b
    :goto_5b
    move-object v2, v5

    goto :goto_90

    :cond_5d
    const v5, 0x7f130069

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v6

    invoke-virtual {v6, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v6

    if-lez v6, :cond_5b

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v3}, Ljava/lang/String;->charAt(I)C

    move-result v8

    invoke-static {v8}, Ljava/lang/Character;->isLowerCase(C)Z

    move-result v9

    if-eqz v9, :cond_86

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v9

    invoke-static {v8, v9}, La4/c;->q(CLjava/util/Locale;)Ljava/lang/String;

    move-result-object v8

    goto :goto_8a

    :cond_86
    invoke-static {v8}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v8

    :goto_8a
    invoke-static {v6, v8, v5, v2}, La0/g;->e(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v2

    move-object v5, v2

    goto :goto_5b

    :goto_90
    if-eqz v10, :cond_95

    const/16 v5, 0x6cf

    goto :goto_97

    :cond_95
    const/16 v5, 0x6ce

    :goto_97
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    new-instance v17, Lkg/y;

    iget-object v8, v0, Lkg/w;->d:Ljava/util/ArrayList;

    iget-object v9, v0, Lkg/w;->e:Ljava/lang/String;

    move-object v6, v8

    move v8, v10

    move-object v10, v7

    move-object v7, v9

    iget-object v9, v0, Lkg/w;->f:Ljava/lang/String;

    move-object/from16 v5, v17

    invoke-direct/range {v5 .. v10}, Lkg/y;-><init>(Ljava/util/ArrayList;Ljava/lang/String;ZLjava/lang/String;Lkg/k;)V

    move-object/from16 v21, v6

    move-object/from16 v22, v7

    move/from16 v20, v8

    move-object/from16 v19, v10

    const v18, 0xffbe

    const/4 v5, 0x0

    const/4 v3, 0x0

    move-object v6, v4

    const/4 v4, 0x0

    const/4 v7, 0x0

    const/4 v5, 0x0

    move-object v8, v6

    const/4 v6, 0x0

    const/4 v9, 0x0

    const/4 v7, 0x0

    const/4 v10, 0x0

    const/4 v9, 0x0

    const/4 v12, 0x0

    const/4 v10, 0x0

    move-object v13, v8

    move-object v8, v11

    const/4 v11, 0x0

    const/4 v14, 0x0

    const/4 v12, 0x0

    move-object v15, v13

    const/4 v13, 0x0

    const/16 v16, 0x0

    const/4 v14, 0x0

    move-object/from16 v23, v15

    const/4 v15, 0x0

    const/16 v24, 0x0

    const/16 v16, 0x0

    invoke-static/range {v1 .. v18}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    const v2, 0x7f130136

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    const/16 v3, 0x454

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    new-instance v17, Lkg/z;

    iget-object v6, v0, Lkg/w;->g:Ljava/lang/String;

    move-object/from16 v5, v17

    move-object/from16 v7, v19

    move/from16 v10, v20

    move-object/from16 v8, v21

    move-object/from16 v9, v22

    move-object/from16 v11, v23

    invoke-direct/range {v5 .. v11}, Lkg/z;-><init>(Ljava/lang/String;Lkg/k;Ljava/util/ArrayList;Ljava/lang/String;ZLjava/lang/String;)V

    move-object/from16 v24, v6

    move-object v8, v3

    const/4 v3, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    invoke-static/range {v1 .. v18}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    const v2, 0x7f13006b

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    const/16 v3, 0x8fe

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    new-instance v17, Lkg/a0;

    move-object/from16 v5, v17

    move-object/from16 v7, v19

    move/from16 v10, v20

    move-object/from16 v8, v21

    move-object/from16 v9, v22

    move-object/from16 v6, v23

    move-object/from16 v11, v24

    invoke-direct/range {v5 .. v11}, Lkg/a0;-><init>(Ljava/lang/String;Lkg/k;Ljava/util/ArrayList;Ljava/lang/String;ZLjava/lang/String;)V

    move-object v8, v3

    const/4 v3, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    move-object/from16 v0, v19

    move-object/from16 v25, v21

    move-object/from16 v26, v22

    invoke-static/range {v1 .. v18}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    const v2, 0x7f13006a

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    const/16 v3, 0x1bf

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    new-instance v3, Lkg/b0;

    move-object/from16 v6, v25

    move-object/from16 v7, v26

    const/4 v5, 0x0

    invoke-direct {v3, v6, v7, v0, v5}, Lkg/b0;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    move-object/from16 v17, v3

    const/4 v3, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-static/range {v1 .. v18}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    iget-object v0, v0, Lkg/k;->a:Landroid/app/Activity;

    invoke-virtual {v1, v0}, Lsh/h;->g(Landroid/app/Activity;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0
.end method

###### Class kg.a0 (kg.a0)
.class public final synthetic Lkg/a0;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:Ljava/lang/String;

.field public final synthetic b:Lkg/k;

.field public final synthetic c:Ljava/util/ArrayList;

.field public final synthetic d:Ljava/lang/String;

.field public final synthetic e:Z

.field public final synthetic f:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/String;Lkg/k;Ljava/util/ArrayList;Ljava/lang/String;ZLjava/lang/String;)V
    .registers 7

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lkg/a0;->a:Ljava/lang/String;

    iput-object p2, p0, Lkg/a0;->b:Lkg/k;

    iput-object p3, p0, Lkg/a0;->c:Ljava/util/ArrayList;

    iput-object p4, p0, Lkg/a0;->d:Ljava/lang/String;

    iput-boolean p5, p0, Lkg/a0;->e:Z

    iput-object p6, p0, Lkg/a0;->f:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 12

    new-instance v0, Lsh/a3;

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    const v2, 0x7f13051a

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    const/16 v3, 0xe

    const/4 v4, 0x0

    invoke-direct {v0, v1, v4, v2, v3}, Lsh/a3;-><init>(Ljava/lang/String;ZLhh/p;I)V

    const/4 v1, 0x2

    iget-object v2, p0, Lkg/a0;->a:Ljava/lang/String;

    invoke-static {v0, v2, v1}, Lsh/a3;->p(Lsh/a3;Ljava/lang/CharSequence;I)V

    iget-object v10, p0, Lkg/a0;->b:Lkg/k;

    iget-object v1, v10, Lkg/k;->a:Landroid/app/Activity;

    new-instance v2, Lkg/u;

    invoke-direct {v2, v10, v4}, Lkg/u;-><init>(Lkg/k;I)V

    new-instance v5, Lkg/v;

    iget-object v6, p0, Lkg/a0;->c:Ljava/util/ArrayList;

    iget-object v7, p0, Lkg/a0;->d:Ljava/lang/String;

    iget-boolean v8, p0, Lkg/a0;->e:Z

    iget-object v9, p0, Lkg/a0;->f:Ljava/lang/String;

    invoke-direct/range {v5 .. v10}, Lkg/v;-><init>(Ljava/util/ArrayList;Ljava/lang/String;ZLjava/lang/String;Lkg/k;)V

    invoke-virtual {v0, v1, v2, v5}, Lsh/a3;->q(Landroid/app/Activity;Lpc/a;Lpc/l;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0
.end method

###### Class kg.v (kg.v)
.class public final synthetic Lkg/v;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/l;


# instance fields
.field public final synthetic a:Ljava/util/ArrayList;

.field public final synthetic b:Ljava/lang/String;

.field public final synthetic c:Z

.field public final synthetic d:Ljava/lang/String;

.field public final synthetic e:Lkg/k;


# direct methods
.method public synthetic constructor <init>(Ljava/util/ArrayList;Ljava/lang/String;ZLjava/lang/String;Lkg/k;)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lkg/v;->a:Ljava/util/ArrayList;

    iput-object p2, p0, Lkg/v;->b:Ljava/lang/String;

    iput-boolean p3, p0, Lkg/v;->c:Z

    iput-object p4, p0, Lkg/v;->d:Ljava/lang/String;

    iput-object p5, p0, Lkg/v;->e:Lkg/k;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 9

    check-cast p1, Ljava/lang/String;

    iget-object v0, p0, Lkg/v;->a:Ljava/util/ArrayList;

    iget-object v1, p0, Lkg/v;->b:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->indexOf(Ljava/lang/Object;)I

    move-result v1

    const/4 v2, -0x1

    if-eq v1, v2, :cond_5b

    invoke-static {p1}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_5b

    iget-boolean v2, p0, Lkg/v;->c:Z

    if-eqz v2, :cond_1a

    const-string v2, "-"

    goto :goto_1c

    :cond_1a
    const-string v2, ""

    :goto_1c
    invoke-static {p1}, Lxc/n;->l0(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    iget-object v3, p0, Lkg/v;->d:Ljava/lang/String;

    if-eqz v3, :cond_2e

    const-string v4, "|"

    invoke-static {p1, v4, v3}, La9/b;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    :cond_2e
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    sget-object p1, Lkg/g3;->i:Lkg/g3$a;

    sget-object v6, Lkg/g3;->m4:Lkg/g3;

    const/4 v4, 0x0

    const/16 v5, 0x3e

    const-string v1, ";"

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-static/range {v0 .. v5}, Ldc/s;->h0(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/String;Lpc/l;I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v6, v0}, Lkg/g3$a;->c(Lkg/g3$a;Lkg/g3;Ljava/lang/Object;)V

    iget-object p1, p0, Lkg/v;->e:Lkg/k;

    invoke-static {p1}, Lkg/d0;->b(Lkg/k;)V

    :cond_5b
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1
.end method

###### Class kg.y (kg.y)
.class public final synthetic Lkg/y;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:Ljava/util/ArrayList;

.field public final synthetic b:Ljava/lang/String;

.field public final synthetic c:Z

.field public final synthetic d:Ljava/lang/String;

.field public final synthetic e:Lkg/k;


# direct methods
.method public synthetic constructor <init>(Ljava/util/ArrayList;Ljava/lang/String;ZLjava/lang/String;Lkg/k;)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lkg/y;->a:Ljava/util/ArrayList;

    iput-object p2, p0, Lkg/y;->b:Ljava/lang/String;

    iput-boolean p3, p0, Lkg/y;->c:Z

    iput-object p4, p0, Lkg/y;->d:Ljava/lang/String;

    iput-object p5, p0, Lkg/y;->e:Lkg/k;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 9

    iget-object v0, p0, Lkg/y;->a:Ljava/util/ArrayList;

    iget-object v1, p0, Lkg/y;->b:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->indexOf(Ljava/lang/Object;)I

    move-result v1

    const/4 v2, -0x1

    if-eq v1, v2, :cond_31

    iget-boolean v2, p0, Lkg/y;->c:Z

    iget-object v3, p0, Lkg/y;->d:Ljava/lang/String;

    if-eqz v2, :cond_12

    goto :goto_18

    :cond_12
    const-string v2, "-"

    invoke-static {v2, v3}, Landroidx/appcompat/widget/y;->e(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    :goto_18
    invoke-virtual {v0, v1, v3}, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    sget-object v6, Lkg/g3;->i:Lkg/g3$a;

    sget-object v7, Lkg/g3;->m4:Lkg/g3;

    const/4 v4, 0x0

    const/16 v5, 0x3e

    const-string v1, ";"

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-static/range {v0 .. v5}, Ldc/s;->h0(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/String;Lpc/l;I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v6, v7, v0}, Lkg/g3$a;->c(Lkg/g3$a;Lkg/g3;Ljava/lang/Object;)V

    :cond_31
    iget-object v0, p0, Lkg/y;->e:Lkg/k;

    invoke-static {v0}, Lkg/d0;->b(Lkg/k;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0
.end method

###### Class kg.z (kg.z)
.class public final synthetic Lkg/z;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:Ljava/lang/String;

.field public final synthetic b:Lkg/k;

.field public final synthetic c:Ljava/util/ArrayList;

.field public final synthetic d:Ljava/lang/String;

.field public final synthetic e:Z

.field public final synthetic f:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/String;Lkg/k;Ljava/util/ArrayList;Ljava/lang/String;ZLjava/lang/String;)V
    .registers 7

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lkg/z;->a:Ljava/lang/String;

    iput-object p2, p0, Lkg/z;->b:Lkg/k;

    iput-object p3, p0, Lkg/z;->c:Ljava/util/ArrayList;

    iput-object p4, p0, Lkg/z;->d:Ljava/lang/String;

    iput-boolean p5, p0, Lkg/z;->e:Z

    iput-object p6, p0, Lkg/z;->f:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 12

    new-instance v0, Lsh/a3;

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    const v2, 0x7f130136

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    const/16 v3, 0xe

    const/4 v4, 0x0

    invoke-direct {v0, v1, v4, v2, v3}, Lsh/a3;-><init>(Ljava/lang/String;ZLhh/p;I)V

    iget-object v1, p0, Lkg/z;->a:Ljava/lang/String;

    if-nez v1, :cond_1c

    const-string v1, ""

    :cond_1c
    const/4 v2, 0x2

    invoke-static {v0, v1, v2}, Lsh/a3;->p(Lsh/a3;Ljava/lang/CharSequence;I)V

    iget-object v10, p0, Lkg/z;->b:Lkg/k;

    iget-object v1, v10, Lkg/k;->a:Landroid/app/Activity;

    new-instance v2, Lkg/s;

    invoke-direct {v2, v10, v4}, Lkg/s;-><init>(Lkg/k;I)V

    new-instance v5, Lkg/t;

    iget-object v6, p0, Lkg/z;->c:Ljava/util/ArrayList;

    iget-object v7, p0, Lkg/z;->d:Ljava/lang/String;

    iget-boolean v8, p0, Lkg/z;->e:Z

    iget-object v9, p0, Lkg/z;->f:Ljava/lang/String;

    invoke-direct/range {v5 .. v10}, Lkg/t;-><init>(Ljava/util/ArrayList;Ljava/lang/String;ZLjava/lang/String;Lkg/k;)V

    invoke-virtual {v0, v1, v2, v5}, Lsh/a3;->q(Landroid/app/Activity;Lpc/a;Lpc/l;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0
.end method

###### Class kg.t (kg.t)
.class public final synthetic Lkg/t;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/l;


# instance fields
.field public final synthetic a:Ljava/util/ArrayList;

.field public final synthetic b:Ljava/lang/String;

.field public final synthetic c:Z

.field public final synthetic d:Ljava/lang/String;

.field public final synthetic e:Lkg/k;


# direct methods
.method public synthetic constructor <init>(Ljava/util/ArrayList;Ljava/lang/String;ZLjava/lang/String;Lkg/k;)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lkg/t;->a:Ljava/util/ArrayList;

    iput-object p2, p0, Lkg/t;->b:Ljava/lang/String;

    iput-boolean p3, p0, Lkg/t;->c:Z

    iput-object p4, p0, Lkg/t;->d:Ljava/lang/String;

    iput-object p5, p0, Lkg/t;->e:Lkg/k;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 9

    check-cast p1, Ljava/lang/String;

    iget-object v0, p0, Lkg/t;->a:Ljava/util/ArrayList;

    iget-object v1, p0, Lkg/t;->b:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->indexOf(Ljava/lang/Object;)I

    move-result v1

    const/4 v2, -0x1

    if-eq v1, v2, :cond_5e

    invoke-static {p1}, Lxc/n;->l0(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v2, ";"

    const-string v3, ""

    const/4 v4, 0x0

    invoke-static {p1, v2, v3, v4}, Lxc/l;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object p1

    const-string v2, "|"

    invoke-static {p1, v2, v3, v4}, Lxc/l;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iget-boolean v4, p0, Lkg/t;->c:Z

    if-eqz v4, :cond_2e

    const-string v3, "-"

    :cond_2e
    iget-object v4, p0, Lkg/t;->d:Ljava/lang/String;

    if-eqz p1, :cond_36

    invoke-static {v4, v2, p1}, La9/b;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    :cond_36
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    sget-object p1, Lkg/g3;->i:Lkg/g3$a;

    sget-object v6, Lkg/g3;->m4:Lkg/g3;

    const/4 v4, 0x0

    const/16 v5, 0x3e

    const-string v1, ";"

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-static/range {v0 .. v5}, Ldc/s;->h0(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/String;Lpc/l;I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v6, v0}, Lkg/g3$a;->c(Lkg/g3$a;Lkg/g3;Ljava/lang/Object;)V

    :cond_5e
    iget-object p1, p0, Lkg/t;->e:Lkg/k;

    invoke-static {p1}, Lkg/d0;->b(Lkg/k;)V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1
.end method
