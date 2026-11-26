###### Class sh.i4 (sh.i4)
.class public final Lsh/i4;
.super Lsh/d;


# instance fields
.field public final e:Ljh/j;

.field public final f:Z


# direct methods
.method public constructor <init>(Ljh/j;Z)V
    .registers 6

    const-wide v0, 0x80c100000000L

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const/16 v0, 0x10

    invoke-direct {p0, v0}, Lsh/d;-><init>(I)V

    iput-object p1, p0, Lsh/i4;->e:Ljh/j;

    iput-boolean p2, p0, Lsh/i4;->f:Z

    return-void
.end method


# virtual methods
.method public final h()I
    .registers 2

    iget-boolean v0, p0, Lsh/i4;->f:Z

    if-eqz v0, :cond_8

    const v0, 0x7f0d0181

    return v0

    :cond_8
    const v0, 0x7f0d01cf

    return v0
.end method

.method public final m(Landroid/app/Activity;)V
    .registers 24

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const/16 v2, 0x14

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iget-object v3, v0, Lsh/i4;->e:Ljh/j;

    sget-object v4, Lxa/k;->a:[Ljava/lang/String;

    const-wide v5, 0x80c500000000L

    invoke-static {v5, v6, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-super/range {p0 .. p1}, Lsh/d;->m(Landroid/app/Activity;)V

    iget-boolean v5, v0, Lsh/i4;->f:Z

    const/16 v6, 0x8

    const/4 v7, 0x1

    const/4 v8, 0x0

    if-nez v5, :cond_3d

    sget-object v9, Lkg/g3;->W0:Lkg/g3;

    invoke-virtual {v9, v7}, Lkg/g3;->l(Z)Z

    move-result v9

    if-nez v9, :cond_3d

    iget-object v9, v0, Lsh/d;->b:Lsh/w4;

    if-eqz v9, :cond_2e

    goto :goto_2f

    :cond_2e
    move-object v9, v8

    :goto_2f
    const v10, 0x7f0a0b71

    invoke-virtual {v9, v10}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v9

    if-eqz v9, :cond_3d

    invoke-virtual {v9, v6}, Landroid/view/View;->setVisibility(I)V

    sget-object v9, Lcc/r;->a:Lcc/r;

    :cond_3d
    iget-object v9, v0, Lsh/d;->b:Lsh/w4;

    if-eqz v9, :cond_42

    goto :goto_43

    :cond_42
    move-object v9, v8

    :goto_43
    const v10, 0x7f0a0591

    invoke-virtual {v9, v10}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v9

    if-eqz v9, :cond_62

    sget-boolean v10, Lvh/m1;->a:Z

    const v10, 0x7f040086

    invoke-static {v10, v1}, Lvh/m1;->c(ILandroid/content/Context;)I

    move-result v10

    int-to-long v10, v10

    const-wide v12, 0xff000000L

    or-long/2addr v10, v12

    long-to-int v11, v10

    invoke-virtual {v9, v11}, Landroid/view/View;->setBackgroundColor(I)V

    sget-object v9, Lcc/r;->a:Lcc/r;

    :cond_62
    const/4 v9, 0x3

    const/4 v10, 0x0

    if-nez v5, :cond_a0

    iget-object v11, v0, Lsh/d;->b:Lsh/w4;

    if-eqz v11, :cond_6b

    goto :goto_6c

    :cond_6b
    move-object v11, v8

    :goto_6c
    const v12, 0x7f0a04ec

    invoke-virtual {v11, v12}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v11

    if-eqz v11, :cond_7f

    new-instance v12, Loh/y3;

    invoke-direct {v12, v0, v9}, Loh/y3;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {v11, v12}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    sget-object v11, Lcc/r;->a:Lcc/r;

    :cond_7f
    iget-object v11, v0, Lsh/d;->b:Lsh/w4;

    if-eqz v11, :cond_84

    goto :goto_85

    :cond_84
    move-object v11, v8

    :goto_85
    const v12, 0x7f0a022f

    invoke-virtual {v11, v12}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v11

    if-eqz v11, :cond_a0

    sget-boolean v12, Lvh/m1;->a:Z

    new-array v12, v7, [Landroid/view/View;

    aput-object v11, v12, v10

    invoke-static {v12}, Lvh/m1;->a([Landroid/view/View;)V

    new-instance v12, Lcom/google/android/material/textfield/a;

    const/4 v13, 0x4

    invoke-direct {v12, v0, v13}, Lcom/google/android/material/textfield/a;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {v11, v12}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_a0
    iget-object v11, v0, Lsh/d;->b:Lsh/w4;

    if-eqz v11, :cond_a5

    goto :goto_a6

    :cond_a5
    move-object v11, v8

    :goto_a6
    const v12, 0x7f0a134d

    invoke-virtual {v11, v12}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v11

    check-cast v11, Lnet/steamcrafted/materialiconlib/MaterialIconView;

    if-eqz v11, :cond_be

    invoke-virtual {v3}, Ljh/j;->f()I

    move-result v12

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-virtual {v11, v12}, Lnet/steamcrafted/materialiconlib/MaterialIconView;->setIcon(Ljava/lang/Integer;)V

    sget-object v11, Lcc/r;->a:Lcc/r;

    :cond_be
    iget-object v11, v0, Lsh/d;->b:Lsh/w4;

    if-eqz v11, :cond_c3

    goto :goto_c4

    :cond_c3
    move-object v11, v8

    :goto_c4
    const v12, 0x7f0a134b

    invoke-virtual {v11, v12}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v11

    check-cast v11, Landroid/widget/ImageView;

    if-eqz v11, :cond_10e

    iget-object v12, v3, Ljh/j;->c:Lfg/c;

    iget-object v12, v12, Lfg/c;->p:Ljava/lang/String;

    if-nez v12, :cond_db

    invoke-virtual {v11, v6}, Landroid/widget/ImageView;->setVisibility(I)V

    sget-object v11, Lcc/r;->a:Lcc/r;

    goto :goto_10e

    :cond_db
    invoke-virtual {v11}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v13

    invoke-static {v13}, Ly2/a;->a(Landroid/content/Context;)Ly2/d;

    move-result-object v13

    new-instance v14, Lh3/g$a;

    invoke-virtual {v11}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v15

    invoke-direct {v14, v15}, Lh3/g$a;-><init>(Landroid/content/Context;)V

    iput-object v12, v14, Lh3/g$a;->c:Ljava/lang/Object;

    invoke-virtual {v14, v11}, Lh3/g$a;->d(Landroid/widget/ImageView;)V

    invoke-virtual {v14, v7}, Lh3/g$a;->b(Z)V

    new-instance v11, Llh/c;

    invoke-direct {v11}, Llh/c;-><init>()V

    new-array v12, v7, [Lk3/b;

    aput-object v11, v12, v10

    invoke-static {v12}, Ldc/k;->C([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v11

    invoke-static {v11}, Lm3/b;->a(Ljava/util/List;)Ljava/util/List;

    move-result-object v11

    iput-object v11, v14, Lh3/g$a;->f:Ljava/util/List;

    invoke-virtual {v14}, Lh3/g$a;->a()Lh3/g;

    move-result-object v11

    invoke-interface {v13, v11}, Ly2/d;->a(Lh3/g;)Lh3/d;

    :cond_10e
    :goto_10e
    iget-object v11, v0, Lsh/d;->b:Lsh/w4;

    if-eqz v11, :cond_113

    goto :goto_114

    :cond_113
    move-object v11, v8

    :goto_114
    const v12, 0x7f0a133c

    invoke-virtual {v11, v12}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v11

    check-cast v11, Landroid/widget/ImageView;

    const-string v12, "bdi"

    if-eqz v11, :cond_174

    invoke-virtual {v3, v12}, Ljh/j;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    if-eqz v13, :cond_128

    goto :goto_172

    :cond_128
    iget-object v13, v3, Ljh/j;->i:Ljava/lang/String;

    if-nez v13, :cond_130

    iget-object v13, v3, Ljh/j;->c:Lfg/c;

    iget-object v13, v13, Lfg/c;->p:Ljava/lang/String;

    :cond_130
    if-nez v13, :cond_138

    invoke-virtual {v11, v6}, Landroid/widget/ImageView;->setVisibility(I)V

    sget-object v11, Lcc/r;->a:Lcc/r;

    goto :goto_172

    :cond_138
    invoke-virtual {v11, v10}, Landroid/widget/ImageView;->setVisibility(I)V

    invoke-static {v13}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v13

    invoke-virtual {v11}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v14

    invoke-static {v14}, Ly2/a;->a(Landroid/content/Context;)Ly2/d;

    move-result-object v14

    new-instance v15, Lh3/g$a;

    invoke-virtual {v11}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v9

    invoke-direct {v15, v9}, Lh3/g$a;-><init>(Landroid/content/Context;)V

    iput-object v13, v15, Lh3/g$a;->c:Ljava/lang/Object;

    invoke-virtual {v15, v11}, Lh3/g$a;->d(Landroid/widget/ImageView;)V

    invoke-virtual {v15, v7}, Lh3/g$a;->b(Z)V

    new-instance v9, Llh/d;

    invoke-direct {v9}, Ljava/lang/Object;-><init>()V

    new-array v11, v7, [Lk3/b;

    aput-object v9, v11, v10

    invoke-static {v11}, Ldc/k;->C([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v9

    invoke-static {v9}, Lm3/b;->a(Ljava/util/List;)Ljava/util/List;

    move-result-object v9

    iput-object v9, v15, Lh3/g$a;->f:Ljava/util/List;

    invoke-virtual {v15}, Lh3/g$a;->a()Lh3/g;

    move-result-object v9

    invoke-interface {v14, v9}, Ly2/d;->a(Lh3/g;)Lh3/d;

    :goto_172
    sget-object v9, Lcc/r;->a:Lcc/r;

    :cond_174
    iget-object v9, v0, Lsh/d;->b:Lsh/w4;

    if-eqz v9, :cond_179

    goto :goto_17a

    :cond_179
    move-object v9, v8

    :goto_17a
    const v11, 0x7f0a133b

    invoke-virtual {v9, v11}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v9

    check-cast v9, Landroid/widget/ImageView;

    if-eqz v9, :cond_1b1

    invoke-virtual {v3, v12}, Ljh/j;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    if-eqz v11, :cond_1af

    invoke-static {v11}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v11

    invoke-virtual {v9}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v12

    invoke-static {v12}, Ly2/a;->a(Landroid/content/Context;)Ly2/d;

    move-result-object v12

    new-instance v13, Lh3/g$a;

    invoke-virtual {v9}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v14

    invoke-direct {v13, v14}, Lh3/g$a;-><init>(Landroid/content/Context;)V

    iput-object v11, v13, Lh3/g$a;->c:Ljava/lang/Object;

    invoke-virtual {v13, v9}, Lh3/g$a;->d(Landroid/widget/ImageView;)V

    invoke-virtual {v13, v7}, Lh3/g$a;->b(Z)V

    invoke-virtual {v13}, Lh3/g$a;->a()Lh3/g;

    move-result-object v9

    invoke-interface {v12, v9}, Ly2/d;->a(Lh3/g;)Lh3/d;

    :cond_1af
    sget-object v9, Lcc/r;->a:Lcc/r;

    :cond_1b1
    iget-object v9, v0, Lsh/d;->b:Lsh/w4;

    if-eqz v9, :cond_1b6

    goto :goto_1b7

    :cond_1b6
    move-object v9, v8

    :goto_1b7
    const v11, 0x7f0a1339

    invoke-virtual {v9, v11}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v9

    check-cast v9, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;

    if-eqz v9, :cond_1ce

    invoke-static {v9, v10, v7}, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->h(Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;ZI)V

    iget-object v11, v0, Lsh/i4;->e:Ljh/j;

    const/16 v12, 0xe

    invoke-static {v9, v11, v8, v12}, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->b(Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;Ljava/lang/Object;Lpc/a;I)V

    sget-object v9, Lcc/r;->a:Lcc/r;

    :cond_1ce
    if-nez v5, :cond_260

    iget-object v5, v0, Lsh/d;->b:Lsh/w4;

    if-eqz v5, :cond_1d5

    goto :goto_1d6

    :cond_1d5
    move-object v5, v8

    :goto_1d6
    const v9, 0x7f0a1342

    invoke-virtual {v5, v9}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/TextView;

    invoke-virtual {v3}, Ljh/j;->l()Ljava/util/LinkedList;

    move-result-object v9

    new-instance v11, Ljava/util/ArrayList;

    invoke-direct {v11}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v9}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :cond_1ec
    :goto_1ec
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_206

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljh/j;

    iget-object v12, v12, Ljh/j;->c:Lfg/c;

    iget-object v12, v12, Lfg/c;->a:Ljava/lang/String;

    invoke-static {v12}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    if-eqz v12, :cond_1ec

    invoke-virtual {v11, v12}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1ec

    :cond_206
    const-wide v12, 0x80ce00000000L

    invoke-static {v12, v13, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v17

    const/16 v20, 0x0

    const/16 v21, 0x3e

    const/16 v18, 0x0

    const/16 v19, 0x0

    move-object/from16 v16, v11

    invoke-static/range {v16 .. v21}, Ldc/s;->h0(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/String;Lpc/l;I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v5, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v5, v0, Lsh/d;->b:Lsh/w4;

    if-eqz v5, :cond_225

    goto :goto_226

    :cond_225
    move-object v5, v8

    :goto_226
    const v9, 0x7f0a1356

    invoke-virtual {v5, v9}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/TextView;

    if-eqz v5, :cond_23a

    iget-object v9, v3, Ljh/j;->c:Lfg/c;

    iget-object v9, v9, Lfg/c;->a:Ljava/lang/String;

    invoke-virtual {v5, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    sget-object v5, Lcc/r;->a:Lcc/r;

    :cond_23a
    iget-object v5, v0, Lsh/d;->b:Lsh/w4;

    if-eqz v5, :cond_23f

    goto :goto_240

    :cond_23f
    move-object v5, v8

    :goto_240
    const v9, 0x7f0a1338

    invoke-virtual {v5, v9}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/TextView;

    if-eqz v5, :cond_260

    iget-object v9, v3, Ljh/j;->c:Lfg/c;

    invoke-virtual {v9}, Lfg/c;->c()Ljava/lang/String;

    move-result-object v9

    invoke-static {v9}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    if-nez v9, :cond_25b

    invoke-virtual {v5, v6}, Landroid/view/View;->setVisibility(I)V

    goto :goto_25e

    :cond_25b
    invoke-virtual {v5, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :goto_25e
    sget-object v5, Lcc/r;->a:Lcc/r;

    :cond_260
    new-instance v5, Lkotlin/jvm/internal/a0;

    invoke-direct {v5}, Lkotlin/jvm/internal/a0;-><init>()V

    iget-object v9, v3, Ljh/j;->d:Lag/y;

    invoke-virtual {v9}, Lag/y;->isEmpty()Z

    move-result v9

    if-nez v9, :cond_3a0

    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    iget-object v12, v3, Ljh/j;->d:Lag/y;

    new-instance v13, Ljava/util/ArrayList;

    invoke-direct {v13}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v12}, Lag/y;->iterator()Ljava/util/Iterator;

    move-result-object v12

    :goto_27d
    move-object v14, v12

    check-cast v14, Lag/y$a;

    invoke-virtual {v14}, Lag/y$a;->hasNext()Z

    move-result v15

    if-eqz v15, :cond_2a0

    invoke-virtual {v14}, Lag/y$a;->next()Ljava/lang/Object;

    move-result-object v14

    move-object v15, v14

    check-cast v15, Ljh/j;

    iget-object v10, v15, Ljh/j;->b:Lng/j;

    sget-object v6, Lng/j;->g:Lng/j;

    if-ne v10, v6, :cond_29c

    iget-object v6, v15, Ljh/j;->c:Lfg/c;

    iget v6, v6, Lfg/c;->k:I

    if-lez v6, :cond_29c

    invoke-virtual {v13, v14}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_29c
    const/16 v6, 0x8

    const/4 v10, 0x0

    goto :goto_27d

    :cond_2a0
    invoke-virtual {v13}, Ljava/util/ArrayList;->size()I

    move-result v6

    const/4 v10, 0x0

    :goto_2a5
    if-ge v10, v6, :cond_2b3

    invoke-virtual {v13, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v12

    add-int/lit8 v10, v10, 0x1

    check-cast v12, Ljh/j;

    invoke-virtual {v9, v12}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2a5

    :cond_2b3
    iget-object v6, v3, Ljh/j;->d:Lag/y;

    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v6}, Lag/y;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_2be
    :goto_2be
    move-object v12, v6

    check-cast v12, Lag/y$a;

    invoke-virtual {v12}, Lag/y$a;->hasNext()Z

    move-result v13

    if-eqz v13, :cond_2d8

    invoke-virtual {v12}, Lag/y$a;->next()Ljava/lang/Object;

    move-result-object v12

    move-object v13, v12

    check-cast v13, Ljh/j;

    iget-object v13, v13, Ljh/j;->b:Lng/j;

    sget-object v14, Lng/j;->f:Lng/j;

    if-ne v13, v14, :cond_2be

    invoke-virtual {v10, v12}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2be

    :cond_2d8
    invoke-virtual {v10}, Ljava/util/ArrayList;->size()I

    move-result v6

    const/4 v12, 0x0

    :goto_2dd
    if-ge v12, v6, :cond_32a

    invoke-virtual {v10, v12}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v13

    add-int/lit8 v12, v12, 0x1

    check-cast v13, Ljh/j;

    iget-object v13, v13, Ljh/j;->d:Lag/y;

    new-instance v14, Ljava/util/ArrayList;

    invoke-direct {v14}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v13}, Lag/y;->iterator()Ljava/util/Iterator;

    move-result-object v13

    :goto_2f2
    move-object v15, v13

    check-cast v15, Lag/y$a;

    invoke-virtual {v15}, Lag/y$a;->hasNext()Z

    move-result v18

    if-eqz v18, :cond_314

    invoke-virtual {v15}, Lag/y$a;->next()Ljava/lang/Object;

    move-result-object v15

    move-object v8, v15

    check-cast v8, Ljh/j;

    iget-object v11, v8, Ljh/j;->b:Lng/j;

    sget-object v7, Lng/j;->g:Lng/j;

    if-ne v11, v7, :cond_311

    iget-object v7, v8, Ljh/j;->c:Lfg/c;

    iget v7, v7, Lfg/c;->k:I

    if-lez v7, :cond_311

    invoke-virtual {v14, v15}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_311
    const/4 v7, 0x1

    const/4 v8, 0x0

    goto :goto_2f2

    :cond_314
    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    move-result v7

    const/4 v8, 0x0

    :goto_319
    if-ge v8, v7, :cond_327

    invoke-virtual {v14, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v11

    add-int/lit8 v8, v8, 0x1

    check-cast v11, Ljh/j;

    invoke-virtual {v9, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_319

    :cond_327
    const/4 v7, 0x1

    const/4 v8, 0x0

    goto :goto_2dd

    :cond_32a
    invoke-virtual {v9}, Ljava/util/ArrayList;->size()I

    move-result v6

    const/4 v7, 0x1

    if-le v6, v7, :cond_339

    new-instance v6, Lsh/i4$b;

    invoke-direct {v6}, Ljava/lang/Object;-><init>()V

    invoke-static {v9, v6}, Ldc/p;->S(Ljava/util/List;Ljava/util/Comparator;)V

    :cond_339
    invoke-static {v9}, Ldc/s;->c0(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v6

    iput-object v6, v5, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    new-instance v6, Ldc/y;

    invoke-interface {v9}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v7

    invoke-direct {v6, v7}, Ldc/y;-><init>(Ljava/util/Iterator;)V

    const/4 v7, 0x0

    :cond_349
    :goto_349
    iget-object v8, v6, Ldc/y;->a:Ljava/util/Iterator;

    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_388

    invoke-virtual {v6}, Ldc/y;->next()Ljava/lang/Object;

    move-result-object v8

    move-object v10, v8

    check-cast v10, Ldc/x;

    iget-object v11, v10, Ldc/x;->b:Ljava/lang/Object;

    check-cast v11, Ljh/j;

    const/4 v12, 0x2

    const/4 v13, 0x0

    invoke-static {v11, v13, v12}, Lah/k5;->e(Ljh/j;Lfg/c;I)Ljava/lang/Integer;

    move-result-object v11

    if-eqz v11, :cond_349

    invoke-virtual {v11}, Ljava/lang/Integer;->intValue()I

    move-result v11

    int-to-float v11, v11

    iget-object v10, v10, Ldc/x;->b:Ljava/lang/Object;

    check-cast v10, Ljh/j;

    iget-object v10, v10, Ljh/j;->c:Lfg/c;

    iget-wide v12, v10, Lfg/c;->h:J

    iget-wide v14, v10, Lfg/c;->g:J

    sub-long/2addr v12, v14

    invoke-static {v12, v13}, Ljava/lang/Math;->abs(J)J

    move-result-wide v12

    const/16 v10, 0x3e8

    int-to-long v14, v10

    div-long/2addr v12, v14

    long-to-float v10, v12

    const v12, 0x3f4ccccd    # 0.8f

    mul-float v10, v10, v12

    cmpl-float v10, v11, v10

    if-lez v10, :cond_349

    move-object v7, v8

    goto :goto_349

    :cond_388
    check-cast v7, Ldc/x;

    if-eqz v7, :cond_3a0

    iget v6, v7, Ldc/x;->a:I

    const/16 v20, 0x1

    add-int/lit8 v6, v6, 0x1

    if-ltz v6, :cond_3a0

    invoke-virtual {v9}, Ljava/util/ArrayList;->size()I

    move-result v7

    if-ge v6, v7, :cond_3a0

    invoke-virtual {v9, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    iput-object v6, v5, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    :cond_3a0
    iget-object v6, v0, Lsh/d;->b:Lsh/w4;

    if-eqz v6, :cond_3a5

    goto :goto_3a6

    :cond_3a5
    const/4 v6, 0x0

    :goto_3a6
    const v7, 0x7f0a037f

    invoke-virtual {v6, v7}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Lstudio/scillarium/ottnavigator/ui/views/IconWithText;

    iget-object v7, v3, Ljh/j;->d:Lag/y;

    invoke-virtual {v7}, Lag/y;->isEmpty()Z

    move-result v7

    const-wide/16 v8, 0x0

    if-nez v7, :cond_3c4

    iget-object v7, v5, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    if-nez v7, :cond_3c4

    const/16 v7, 0x8

    invoke-virtual {v6, v7}, Landroid/view/View;->setVisibility(I)V

    const/4 v11, 0x1

    goto :goto_417

    :cond_3c4
    const/16 v7, 0x39

    invoke-virtual {v6, v7}, Lstudio/scillarium/ottnavigator/ui/views/IconWithText;->setIcon-QDZElBA(I)V

    iget-object v7, v5, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    if-eqz v7, :cond_3da

    check-cast v7, Ljh/j;

    iget-object v7, v7, Ljh/j;->c:Lfg/c;

    invoke-virtual {v7}, Lfg/c;->d()Ljava/lang/String;

    move-result-object v7

    const/4 v10, 0x0

    invoke-virtual {v6, v7, v10}, Lstudio/scillarium/ottnavigator/ui/views/IconWithText;->a(Ljava/lang/String;Z)V

    goto :goto_3db

    :cond_3da
    const/4 v10, 0x0

    :goto_3db
    sget-boolean v7, Lvh/m1;->a:Z

    const/4 v7, 0x1

    new-array v11, v7, [Landroid/view/View;

    aput-object v6, v11, v10

    invoke-static {v11}, Lvh/m1;->a([Landroid/view/View;)V

    sget-object v7, Lag/g0;->c:Lcc/n;

    invoke-virtual {v2}, Ljava/lang/Number;->longValue()J

    move-result-wide v10

    new-instance v7, Lsh/i4$c;

    invoke-direct {v7, v6}, Lsh/i4$c;-><init>(Lstudio/scillarium/ottnavigator/ui/views/IconWithText;)V

    cmp-long v12, v10, v8

    if-gtz v12, :cond_400

    sget-object v10, Lag/g0;->c:Lcc/n;

    invoke-virtual {v10}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Landroid/os/Handler;

    invoke-virtual {v10, v7}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_40b

    :cond_400
    sget-object v12, Lag/g0;->c:Lcc/n;

    invoke-virtual {v12}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Landroid/os/Handler;

    invoke-virtual {v12, v7, v10, v11}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :goto_40b
    new-instance v7, Ljg/n;

    move-object v10, v1

    check-cast v10, Landroidx/fragment/app/FragmentActivity;

    const/4 v11, 0x1

    invoke-direct {v7, v0, v10, v5, v11}, Ljg/n;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-virtual {v6, v7}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :goto_417
    iget-object v6, v0, Lsh/d;->b:Lsh/w4;

    if-eqz v6, :cond_41c

    goto :goto_41d

    :cond_41c
    const/4 v6, 0x0

    :goto_41d
    const v7, 0x7f0a037e

    invoke-virtual {v6, v7}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v6

    sget-boolean v7, Lvh/m1;->a:Z

    new-array v7, v11, [Landroid/view/View;

    const/16 v16, 0x0

    aput-object v6, v7, v16

    invoke-static {v7}, Lvh/m1;->a([Landroid/view/View;)V

    new-instance v7, Lsh/y3;

    check-cast v1, Landroidx/fragment/app/FragmentActivity;

    invoke-direct {v7, v11, v1, v0}, Lsh/y3;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v6, v7}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v6, v0, Lsh/d;->b:Lsh/w4;

    if-eqz v6, :cond_43e

    goto :goto_43f

    :cond_43e
    const/4 v6, 0x0

    :goto_43f
    const v7, 0x7f0a0380

    invoke-virtual {v6, v7}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Lstudio/scillarium/ottnavigator/ui/views/IconWithText;

    const-string v7, "trl"

    invoke-virtual {v3, v7}, Ljh/j;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    if-nez v7, :cond_456

    const/16 v10, 0x8

    invoke-virtual {v6, v10}, Landroid/view/View;->setVisibility(I)V

    goto :goto_490

    :cond_456
    const/16 v10, 0x3b

    invoke-virtual {v6, v10}, Lstudio/scillarium/ottnavigator/ui/views/IconWithText;->setIcon-QDZElBA(I)V

    const/16 v18, 0x0

    invoke-static/range {v18 .. v18}, Lvh/m1;->p(Landroid/view/View;)Z

    move-result v10

    if-nez v10, :cond_47d

    sget-object v10, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v10

    const v11, 0x7f13052f

    invoke-virtual {v10, v11}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v10

    const-wide v11, 0x80d300000000L

    invoke-static {v11, v12, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const/4 v11, 0x1

    invoke-virtual {v6, v10, v11}, Lstudio/scillarium/ottnavigator/ui/views/IconWithText;->a(Ljava/lang/String;Z)V

    goto :goto_47e

    :cond_47d
    const/4 v11, 0x1

    :goto_47e
    new-array v10, v11, [Landroid/view/View;

    const/16 v16, 0x0

    aput-object v6, v10, v16

    invoke-static {v10}, Lvh/m1;->a([Landroid/view/View;)V

    new-instance v10, Loh/p2;

    const/4 v12, 0x2

    invoke-direct {v10, v12, v7, v1}, Loh/p2;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v6, v10}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :goto_490
    iget-object v13, v0, Lsh/d;->b:Lsh/w4;

    if-eqz v13, :cond_495

    goto :goto_496

    :cond_495
    const/4 v13, 0x0

    :goto_496
    const v6, 0x7f0a037c

    invoke-virtual {v13, v6}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Lstudio/scillarium/ottnavigator/ui/views/IconWithText;

    if-eqz v6, :cond_507

    sget-object v7, Lah/e2;->a:Lah/e2;

    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v7, Lah/e2;->h:Lah/d5;

    iget-object v7, v7, Lah/d5;->g:Ljava/util/Set;

    iget-object v10, v3, Ljh/j;->c:Lfg/c;

    iget-object v10, v10, Lfg/c;->a:Ljava/lang/String;

    invoke-interface {v7, v10}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_4b7

    const/16 v10, 0x63

    goto :goto_4b9

    :cond_4b7
    const/16 v10, 0x64

    :goto_4b9
    invoke-virtual {v6, v10}, Lstudio/scillarium/ottnavigator/ui/views/IconWithText;->setIcon-QDZElBA(I)V

    const/16 v18, 0x0

    invoke-static/range {v18 .. v18}, Lvh/m1;->p(Landroid/view/View;)Z

    move-result v10

    if-nez v10, :cond_4f4

    if-eqz v7, :cond_4dd

    sget-object v7, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v7

    const v10, 0x7f130409

    invoke-virtual {v7, v10}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v7

    const-wide v10, 0x80e300000000L

    :goto_4d8
    invoke-static {v10, v11, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const/4 v11, 0x1

    goto :goto_4f0

    :cond_4dd
    sget-object v7, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v7

    const v10, 0x7f13040a

    invoke-virtual {v7, v10}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v7

    const-wide v10, 0x80f300000000L

    goto :goto_4d8

    :goto_4f0
    invoke-virtual {v6, v7, v11}, Lstudio/scillarium/ottnavigator/ui/views/IconWithText;->a(Ljava/lang/String;Z)V

    goto :goto_4f5

    :cond_4f4
    const/4 v11, 0x1

    :goto_4f5
    new-array v7, v11, [Landroid/view/View;

    const/16 v16, 0x0

    aput-object v6, v7, v16

    invoke-static {v7}, Lvh/m1;->a([Landroid/view/View;)V

    new-instance v7, Lsh/p2;

    invoke-direct {v7, v11, v0, v6}, Lsh/p2;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v6, v7}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    goto :goto_509

    :cond_507
    const/16 v18, 0x0

    :goto_509
    iget-object v13, v0, Lsh/d;->b:Lsh/w4;

    if-eqz v13, :cond_50e

    goto :goto_510

    :cond_50e
    move-object/from16 v13, v18

    :goto_510
    const v6, 0x7f0a1017

    invoke-virtual {v13, v6}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v6

    iget-object v13, v0, Lsh/d;->b:Lsh/w4;

    if-eqz v13, :cond_51c

    goto :goto_51e

    :cond_51c
    move-object/from16 v13, v18

    :goto_51e
    const v7, 0x7f0a037d

    invoke-virtual {v13, v7}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v7

    if-eqz v7, :cond_57a

    iget-object v10, v3, Ljh/j;->d:Lag/y;

    invoke-virtual {v10}, Lag/y;->isEmpty()Z

    move-result v10

    if-eqz v10, :cond_535

    const/16 v10, 0x8

    invoke-virtual {v7, v10}, Landroid/view/View;->setVisibility(I)V

    goto :goto_57a

    :cond_535
    const/16 v10, 0x8

    if-eqz v6, :cond_53d

    invoke-virtual {v7, v10}, Landroid/view/View;->setVisibility(I)V

    goto :goto_57a

    :cond_53d
    const/4 v11, 0x1

    new-array v10, v11, [Landroid/view/View;

    const/16 v16, 0x0

    aput-object v7, v10, v16

    invoke-static {v10}, Lvh/m1;->a([Landroid/view/View;)V

    iget-object v10, v5, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    if-nez v10, :cond_571

    sget-object v10, Lag/g0;->c:Lcc/n;

    invoke-virtual {v2}, Ljava/lang/Number;->longValue()J

    move-result-wide v10

    new-instance v12, Lsh/i4$d;

    invoke-direct {v12, v7}, Lsh/i4$d;-><init>(Landroid/view/View;)V

    cmp-long v13, v10, v8

    if-gtz v13, :cond_566

    sget-object v10, Lag/g0;->c:Lcc/n;

    invoke-virtual {v10}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Landroid/os/Handler;

    invoke-virtual {v10, v12}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_571

    :cond_566
    sget-object v13, Lag/g0;->c:Lcc/n;

    invoke-virtual {v13}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Landroid/os/Handler;

    invoke-virtual {v13, v12, v10, v11}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_571
    :goto_571
    new-instance v10, Loh/q3;

    const/4 v11, 0x3

    invoke-direct {v10, v11, v0, v1}, Loh/q3;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v7, v10}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_57a
    :goto_57a
    if-eqz v6, :cond_602

    iget-object v3, v3, Ljh/j;->d:Lag/y;

    invoke-virtual {v3}, Lag/y;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_58b

    const/16 v10, 0x8

    invoke-virtual {v6, v10}, Landroid/view/View;->setVisibility(I)V

    goto/16 :goto_602

    :cond_58b
    iget-object v3, v0, Lsh/i4;->e:Ljh/j;

    iget-object v13, v0, Lsh/d;->b:Lsh/w4;

    if-eqz v13, :cond_592

    goto :goto_594

    :cond_592
    move-object/from16 v13, v18

    :goto_594
    const v7, 0x7f0a0ae1

    invoke-virtual {v13, v7}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v7

    const-wide v10, 0x810200000000L

    invoke-static {v10, v11, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    check-cast v7, Landroid/widget/TextView;

    iget-object v13, v0, Lsh/d;->b:Lsh/w4;

    if-eqz v13, :cond_5aa

    goto :goto_5ac

    :cond_5aa
    move-object/from16 v13, v18

    :goto_5ac
    const v10, 0x7f0a0ae5

    invoke-virtual {v13, v10}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v10

    const-wide v11, 0x811400000000L

    invoke-static {v11, v12, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    check-cast v10, Landroid/widget/TextView;

    iget-object v13, v0, Lsh/d;->b:Lsh/w4;

    if-eqz v13, :cond_5c2

    goto :goto_5c4

    :cond_5c2
    move-object/from16 v13, v18

    :goto_5c4
    const v11, 0x7f0a0ba4

    invoke-virtual {v13, v11}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v11

    const-wide v12, 0x812600000000L

    invoke-static {v12, v13, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    check-cast v11, Landroid/widget/LinearLayout;

    invoke-static {v1, v3, v7, v10, v11}, Lsh/n4$a;->a(Landroidx/fragment/app/FragmentActivity;Ljh/j;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/LinearLayout;)V

    iget-object v1, v5, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    if-nez v1, :cond_602

    sget-object v1, Lag/g0;->c:Lcc/n;

    invoke-virtual {v2}, Ljava/lang/Number;->longValue()J

    move-result-wide v1

    new-instance v3, Lsh/i4$a;

    invoke-direct {v3, v6}, Lsh/i4$a;-><init>(Landroid/view/View;)V

    cmp-long v4, v1, v8

    if-gtz v4, :cond_5f7

    sget-object v1, Lag/g0;->c:Lcc/n;

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/Handler;

    invoke-virtual {v1, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_602

    :cond_5f7
    sget-object v4, Lag/g0;->c:Lcc/n;

    invoke-virtual {v4}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/os/Handler;

    invoke-virtual {v4, v3, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_602
    :goto_602
    iget-object v1, v0, Lsh/d;->b:Lsh/w4;

    if-eqz v1, :cond_608

    move-object v8, v1

    goto :goto_60a

    :cond_608
    move-object/from16 v8, v18

    :goto_60a
    invoke-virtual {v8}, Lsh/w4;->show()V

    return-void
.end method

.method public final n()I
    .registers 2

    iget-boolean v0, p0, Lsh/i4;->f:Z

    if-eqz v0, :cond_8

    const v0, 0x7f0d0181

    return v0

    :cond_8
    const v0, 0x7f0d01d0

    return v0
.end method

###### Class sh.i4.a (sh.i4$a)
.class public final Lsh/i4$a;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic a:Landroid/view/View;


# direct methods
.method public constructor <init>(Landroid/view/View;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lsh/i4$a;->a:Landroid/view/View;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    :try_start_0
    iget-object v0, p0, Lsh/i4$a;->a:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->requestFocus()Z
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_5} :catch_6

    return-void

    :catch_6
    move-exception v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method

###### Class sh.i4.b (sh.i4$b)
.class public final Lsh/i4$b;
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

    check-cast p1, Ljh/j;

    iget-object p1, p1, Ljh/j;->c:Lfg/c;

    iget v0, p1, Lfg/c;->j:I

    mul-int/lit16 v0, v0, 0x3e8

    iget p1, p1, Lfg/c;->k:I

    add-int/2addr v0, p1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    check-cast p2, Ljh/j;

    iget-object p2, p2, Ljh/j;->c:Lfg/c;

    iget v0, p2, Lfg/c;->j:I

    mul-int/lit16 v0, v0, 0x3e8

    iget p2, p2, Lfg/c;->k:I

    add-int/2addr v0, p2

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/google/android/gms/common/api/internal/n;->b(Ljava/lang/Comparable;Ljava/lang/Comparable;)I

    move-result p1

    return p1
.end method

###### Class sh.i4.c (sh.i4$c)
.class public final Lsh/i4$c;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lstudio/scillarium/ottnavigator/ui/views/IconWithText;


# direct methods
.method public constructor <init>(Lstudio/scillarium/ottnavigator/ui/views/IconWithText;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lsh/i4$c;->a:Lstudio/scillarium/ottnavigator/ui/views/IconWithText;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    :try_start_0
    iget-object v0, p0, Lsh/i4$c;->a:Lstudio/scillarium/ottnavigator/ui/views/IconWithText;

    invoke-virtual {v0}, Landroid/view/View;->requestFocus()Z
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_5} :catch_6

    return-void

    :catch_6
    move-exception v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method

###### Class sh.i4.d (sh.i4$d)
.class public final Lsh/i4$d;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic a:Landroid/view/View;


# direct methods
.method public constructor <init>(Landroid/view/View;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lsh/i4$d;->a:Landroid/view/View;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    :try_start_0
    iget-object v0, p0, Lsh/i4$d;->a:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->requestFocus()Z
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_5} :catch_6

    return-void

    :catch_6
    move-exception v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method
