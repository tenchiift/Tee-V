###### Class th.m (th.m)
.class public final Lth/m;
.super Ljava/lang/Object;


# instance fields
.field public final a:Landroid/app/Activity;

.field public final b:Lth/o;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lth/o<",
            "Landroidx/recyclerview/widget/RecyclerView$d0;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field public final c:Z

.field public final d:Lth/m$a;


# direct methods
.method public constructor <init>(Landroid/view/ViewGroup;Landroid/app/Activity;Lth/o;Z)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/ViewGroup;",
            "Landroid/app/Activity;",
            "Lth/o<",
            "Landroidx/recyclerview/widget/RecyclerView$d0;",
            "Ljava/lang/Object;",
            ">;Z)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lth/m;->a:Landroid/app/Activity;

    iput-object p3, p0, Lth/m;->b:Lth/o;

    iput-boolean p4, p0, Lth/m;->c:Z

    new-instance p2, Lth/m$a;

    invoke-direct {p2, p0, p1}, Lth/m$a;-><init>(Lth/m;Landroid/view/ViewGroup;)V

    iput-object p2, p0, Lth/m;->d:Lth/m$a;

    invoke-virtual {p3}, Lth/o;->a()V

    return-void
.end method


# virtual methods
.method public final a()V
    .registers 7

    iget-object v0, p0, Lth/m;->d:Lth/m$a;

    iget-object v0, v0, Lth/m$a;->h:Lmh/p;

    const/4 v1, 0x0

    if-eqz v0, :cond_8

    goto :goto_9

    :cond_8
    move-object v0, v1

    :goto_9
    invoke-virtual {v0}, Lmh/p;->k()Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_18
    :goto_18
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_65

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    instance-of v4, v3, Lng/h;

    if-eqz v4, :cond_2e

    move-object v4, v3

    check-cast v4, Lng/h;

    invoke-virtual {v4}, Lng/h;->k()Ljava/lang/String;

    move-result-object v4

    goto :goto_43

    :cond_2e
    instance-of v4, v3, Lng/e;

    if-eqz v4, :cond_38

    move-object v4, v3

    check-cast v4, Lng/e;

    iget-object v4, v4, Lng/e;->c:Ljava/lang/String;

    goto :goto_43

    :cond_38
    instance-of v4, v3, Lng/c;

    if-eqz v4, :cond_42

    move-object v4, v3

    check-cast v4, Lng/c;

    iget-object v4, v4, Lng/c;->b:Ljava/lang/String;

    goto :goto_43

    :cond_42
    move-object v4, v1

    :goto_43
    if-eqz v4, :cond_55

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v5

    if-nez v5, :cond_4c

    goto :goto_56

    :cond_4c
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v4

    goto :goto_56

    :cond_55
    move-object v4, v1

    :goto_56
    if-nez v4, :cond_5a

    move-object v5, v1

    goto :goto_5f

    :cond_5a
    new-instance v5, Lcc/j;

    invoke-direct {v5, v4, v3}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    :goto_5f
    if-eqz v5, :cond_18

    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_18

    :cond_65
    invoke-static {v2}, Ldc/b0;->n(Ljava/lang/Iterable;)Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_70

    move-object v1, v0

    :cond_70
    if-nez v1, :cond_73

    return-void

    :cond_73
    invoke-interface {v1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-static {v0}, Ldc/s;->x0(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    invoke-static {v0}, Ldc/s;->q0(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v0

    const-string v2, ""

    invoke-virtual {p0, v1, v2, v0}, Lth/m;->b(Ljava/util/Map;Ljava/lang/String;Ljava/util/List;)V

    return-void
.end method

.method public final b(Ljava/util/Map;Ljava/lang/String;Ljava/util/List;)V
    .registers 27

    move-object/from16 v2, p0

    move-object/from16 v0, p3

    new-instance v3, Lsh/h;

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    const v4, 0x7f13006d

    invoke-virtual {v1, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    const/4 v4, 0x6

    const/4 v5, 0x0

    invoke-direct {v3, v1, v5, v4}, Lsh/h;-><init>(Ljava/lang/String;Lpc/a;I)V

    invoke-static/range {p2 .. p2}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v4, 0x2

    invoke-static {v3, v1, v5, v4}, Lsh/h;->h(Lsh/h;Ljava/lang/String;Ljava/lang/Integer;I)V

    invoke-static/range {p2 .. p2}, Lxc/n;->J(Ljava/lang/CharSequence;)Z

    move-result v1

    const/16 v21, 0x732

    if-nez v1, :cond_69

    invoke-static {v0}, Ldc/s;->b0(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v1

    move-object v4, v1

    check-cast v4, Ljava/lang/CharSequence;

    invoke-static/range {v21 .. v21}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    new-instance v1, Ljh/u;

    const/4 v6, 0x3

    move-object/from16 v7, p1

    invoke-direct {v1, v2, v7, v0, v6}, Ljh/u;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    const v20, 0xffbe

    move-object v6, v5

    const/4 v5, 0x0

    move-object v8, v6

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object v9, v8

    const/4 v8, 0x0

    move-object v11, v9

    const/4 v9, 0x0

    move-object v12, v11

    const/4 v11, 0x0

    move-object v13, v12

    const/4 v12, 0x0

    move-object v14, v13

    const/4 v13, 0x0

    move-object v15, v14

    const/4 v14, 0x0

    move-object/from16 v16, v15

    const/4 v15, 0x0

    move-object/from16 v17, v16

    const/16 v16, 0x0

    move-object/from16 v18, v17

    const/16 v17, 0x0

    move-object/from16 v19, v18

    const/16 v18, 0x0

    move-object/from16 v22, v19

    move-object/from16 v19, v1

    move-object/from16 v1, v22

    invoke-static/range {v3 .. v20}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    :goto_67
    move-object v6, v3

    goto :goto_6b

    :cond_69
    move-object v1, v5

    goto :goto_67

    :goto_6b
    move-object/from16 v18, v0

    check-cast v18, Ljava/lang/Iterable;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-interface/range {v18 .. v18}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_78
    :goto_78
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    const/4 v7, 0x0

    if-eqz v4, :cond_a3

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-virtual/range {p2 .. p2}, Ljava/lang/String;->length()I

    move-result v5

    invoke-static {v5, v4}, Lxc/o;->n0(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v5

    if-nez v5, :cond_95

    move-object v5, v1

    goto :goto_9d

    :cond_95
    invoke-virtual {v4, v7}, Ljava/lang/String;->charAt(I)C

    move-result v4

    invoke-static {v4}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v5

    :goto_9d
    if-eqz v5, :cond_78

    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_78

    :cond_a3
    invoke-static {v0}, Ldc/s;->V(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v19

    :goto_ad
    invoke-interface/range {v19 .. v19}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_154

    invoke-interface/range {v19 .. v19}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Character;

    invoke-virtual {v0}, Ljava/lang/Character;->charValue()C

    move-result v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v8, p2

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-interface/range {v18 .. v18}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_d7
    :goto_d7
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_ee

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    move-object v5, v4

    check-cast v5, Ljava/lang/String;

    invoke-static {v5, v1, v7}, Lxc/l;->w(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v5

    if-eqz v5, :cond_d7

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_d7

    :cond_ee
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v3

    invoke-static {v0}, Ldc/s;->c0(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    if-nez v4, :cond_fc

    const-string v4, ""

    :cond_fc
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, "  "

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "\u2026"

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v3

    const/4 v4, 0x1

    if-ne v3, v4, :cond_11f

    const/16 v3, 0x732

    goto :goto_121

    :cond_11f
    const/16 v3, 0x235

    :goto_121
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    new-instance v16, Lkg/t0;

    const/4 v5, 0x2

    move-object/from16 v3, p1

    move-object v4, v1

    move-object v1, v0

    move-object/from16 v0, v16

    invoke-direct/range {v0 .. v5}, Lkg/t0;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    move-object v1, v4

    const v17, 0xffbc

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v0, v6

    const/4 v6, 0x0

    const/4 v8, 0x0

    move-object v2, v9

    const/4 v9, 0x0

    move-object v7, v10

    const/4 v11, 0x0

    const/4 v10, 0x0

    const/4 v12, 0x0

    const/4 v11, 0x0

    const/4 v13, 0x0

    const/4 v12, 0x0

    const/4 v14, 0x0

    const/4 v13, 0x0

    const/4 v15, 0x0

    const/4 v14, 0x0

    const/16 v20, 0x0

    const/4 v15, 0x0

    invoke-static/range {v0 .. v17}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    move-object/from16 v2, p0

    move-object v6, v0

    const/4 v7, 0x0

    goto/16 :goto_ad

    :cond_154
    move-object v0, v6

    iget-object v1, v2, Lth/m;->a:Landroid/app/Activity;

    invoke-virtual {v0, v1}, Lsh/h;->g(Landroid/app/Activity;)V

    return-void
.end method

###### Class th.m.a (th.m$a)
.class public final Lth/m$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "a"
.end annotation


# instance fields
.field public final a:Landroid/view/View;

.field public final b:Landroid/view/View;

.field public final c:Landroid/view/View;

.field public final d:Landroid/view/View;

.field public final e:Landroid/view/View;

.field public final f:Landroid/widget/TextView;

.field public final g:Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;

.field public final h:Lmh/p;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lmh/p<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lth/m;Landroid/view/ViewGroup;)V
    .registers 24
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/ViewGroup;",
            ")V"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    iget-object v3, v1, Lth/m;->b:Lth/o;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    const v4, 0x7f0a0a25

    invoke-virtual {v2, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    iput-object v4, v0, Lth/m$a;->a:Landroid/view/View;

    const v5, 0x7f0a035b

    invoke-virtual {v2, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v5

    iput-object v5, v0, Lth/m$a;->b:Landroid/view/View;

    const v6, 0x7f0a0377

    invoke-virtual {v2, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v6

    iput-object v6, v0, Lth/m$a;->c:Landroid/view/View;

    const v7, 0x7f0a0362

    invoke-virtual {v2, v7}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v7

    iput-object v7, v0, Lth/m$a;->d:Landroid/view/View;

    const v8, 0x7f0a0365

    invoke-virtual {v2, v8}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v8

    iput-object v8, v0, Lth/m$a;->e:Landroid/view/View;

    const v9, 0x7f0a02c2

    invoke-virtual {v2, v9}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v9

    check-cast v9, Landroid/widget/TextView;

    iput-object v9, v0, Lth/m$a;->f:Landroid/widget/TextView;

    const v9, 0x7f0a0ae8

    invoke-virtual {v2, v9}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v9

    check-cast v9, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;

    iput-object v9, v0, Lth/m$a;->g:Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;

    const v10, 0x7f0a0b9f

    invoke-virtual {v2, v10}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    move-object v11, v2

    check-cast v11, Landroidx/recyclerview/widget/RecyclerView;

    const/4 v2, 0x0

    if-eqz v9, :cond_5e

    invoke-virtual {v9, v2}, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->setMaxPrevShows(I)V

    :cond_5e
    if-eqz v9, :cond_63

    invoke-virtual {v9, v2}, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->setMaxNextShows(I)V

    :cond_63
    const/4 v10, 0x2

    if-eqz v9, :cond_6d

    iget-object v12, v1, Lth/m;->a:Landroid/app/Activity;

    instance-of v12, v12, Lstudio/scillarium/ottnavigator/PlayerActivity;

    invoke-static {v9, v12, v10}, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->h(Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;ZI)V

    :cond_6d
    const/4 v12, 0x1

    if-eqz v9, :cond_73

    invoke-virtual {v9, v12}, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->setWithHints(Z)V

    :cond_73
    if-eqz v9, :cond_7a

    sget v13, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->U:I

    invoke-virtual {v9, v2}, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->c(Z)V

    :cond_7a
    const/4 v9, 0x2

    new-instance v10, Lmh/p;

    invoke-virtual {v3}, Lth/o;->f()Lmh/b;

    move-result-object v13

    move-object v14, v13

    invoke-virtual {v3}, Lth/o;->c()Lmh/s;

    move-result-object v13

    move-object v15, v14

    new-instance v14, Lth/k;

    invoke-direct {v14, v0, v1}, Lth/k;-><init>(Lth/m$a;Lth/m;)V

    move-object/from16 v16, v15

    new-instance v15, Ljg/h;

    invoke-direct {v15, v12, v1, v0}, Ljg/h;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    new-instance v9, Lnh/k;

    const/4 v12, 0x3

    invoke-direct {v9, v1, v12}, Lnh/k;-><init>(Ljava/lang/Object;I)V

    const/16 v19, 0x0

    const/16 v20, 0x6e0

    move-object/from16 v12, v16

    const/16 v16, 0x0

    const/16 v18, 0x0

    move-object/from16 v17, v9

    const/4 v9, 0x2

    invoke-direct/range {v10 .. v20}, Lmh/p;-><init>(Landroidx/recyclerview/widget/RecyclerView;Lmh/b;Lmh/s;Landroid/view/View$OnKeyListener;Lpc/l;Lpc/p;Lpc/l;III)V

    iput-object v10, v0, Lth/m$a;->h:Lmh/p;

    invoke-virtual {v10, v9, v2}, Lmh/p;->j(IZ)V

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-boolean v9, v1, Lth/m;->c:Z

    const/16 v10, 0x8

    if-eqz v9, :cond_c8

    invoke-virtual {v4}, Landroid/view/View;->isInTouchMode()Z

    move-result v9

    if-nez v9, :cond_be

    goto :goto_c8

    :cond_be
    new-instance v9, Lcom/applovin/impl/ya;

    const/4 v11, 0x6

    invoke-direct {v9, v1, v11}, Lcom/applovin/impl/ya;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {v4, v9}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    goto :goto_cb

    :cond_c8
    :goto_c8
    invoke-virtual {v4, v10}, Landroid/view/View;->setVisibility(I)V

    :goto_cb
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v7, v10}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v6, v10}, Landroid/view/View;->setVisibility(I)V

    sget-boolean v4, Lvh/m1;->a:Z

    const/4 v4, 0x1

    new-array v6, v4, [Landroid/view/View;

    aput-object v8, v6, v2

    invoke-static {v6}, Lvh/m1;->a([Landroid/view/View;)V

    new-instance v6, Lcom/applovin/impl/za;

    const/4 v7, 0x4

    invoke-direct {v6, v1, v7}, Lcom/applovin/impl/za;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {v8, v6}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-array v6, v4, [Landroid/view/View;

    aput-object v5, v6, v2

    invoke-static {v6}, Lvh/m1;->a([Landroid/view/View;)V

    new-instance v2, Lsh/s2;

    invoke-direct {v2, v1, v4}, Lsh/s2;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {v5, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v1, Lth/l;

    invoke-direct {v1, v0}, Lth/l;-><init>(Lth/m$a;)V

    iput-object v1, v3, Lth/o;->b:Lpc/q;

    return-void
.end method

###### Class th.k (th.k)
.class public final synthetic Lth/k;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnKeyListener;


# instance fields
.field public final synthetic a:Lth/m$a;

.field public final synthetic b:Lth/m;


# direct methods
.method public synthetic constructor <init>(Lth/m$a;Lth/m;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lth/k;->a:Lth/m$a;

    iput-object p2, p0, Lth/k;->b:Lth/m;

    return-void
.end method


# virtual methods
.method public final onKey(Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .registers 9

    iget-object p1, p0, Lth/k;->b:Lth/m;

    iget-object v0, p1, Lth/m;->b:Lth/o;

    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result v1

    if-nez v1, :cond_6b

    invoke-virtual {p3}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result v1

    iget-object v2, p0, Lth/k;->a:Lth/m$a;

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-lez v1, :cond_37

    invoke-virtual {p3}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result p1

    rem-int/lit8 p1, p1, 0x3

    if-ne p1, v4, :cond_6b

    sget-object p1, Lvh/k0;->a:Ljava/util/Set;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-interface {p1, p2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_6b

    iget-object p1, v2, Lth/m$a;->h:Lmh/p;

    if-eqz p1, :cond_2d

    move-object v3, p1

    :cond_2d
    invoke-virtual {v3}, Lmh/p;->h()Ljava/lang/Object;

    move-result-object p1

    if-eqz p1, :cond_52

    invoke-virtual {v0, p1}, Lth/o;->e(Ljava/lang/Object;)V

    return v4

    :cond_37
    const/16 p3, 0x15

    if-eq p2, p3, :cond_5f

    const/16 p3, 0x16

    if-eq p2, p3, :cond_53

    const/16 p1, 0x52

    if-eq p2, p1, :cond_44

    goto :goto_6b

    :cond_44
    iget-object p1, v2, Lth/m$a;->h:Lmh/p;

    if-eqz p1, :cond_49

    move-object v3, p1

    :cond_49
    invoke-virtual {v3}, Lmh/p;->h()Ljava/lang/Object;

    move-result-object p1

    if-eqz p1, :cond_52

    invoke-virtual {v0, p1}, Lth/o;->e(Ljava/lang/Object;)V

    :cond_52
    return v4

    :cond_53
    sget-object p2, Lkg/g3;->p1:Lkg/g3;

    invoke-virtual {p2, v4}, Lkg/g3;->l(Z)Z

    move-result p2

    if-nez p2, :cond_6b

    invoke-virtual {p1}, Lth/m;->a()V

    return v4

    :cond_5f
    sget-object p1, Lkg/g3;->p1:Lkg/g3;

    invoke-virtual {p1, v4}, Lkg/g3;->l(Z)Z

    move-result p1

    if-nez p1, :cond_6b

    invoke-virtual {v0}, Lth/o;->d()V

    return v4

    :cond_6b
    :goto_6b
    const/4 p1, 0x0

    return p1
.end method

###### Class th.l (th.l)
.class public final synthetic Lth/l;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/q;


# instance fields
.field public final synthetic a:Lth/m$a;


# direct methods
.method public synthetic constructor <init>(Lth/m$a;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lth/l;->a:Lth/m$a;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 6

    check-cast p1, Ljava/lang/String;

    check-cast p2, Ljava/util/List;

    iget-object v0, p0, Lth/l;->a:Lth/m$a;

    iget-object v1, v0, Lth/m$a;->f:Landroid/widget/TextView;

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object p1, v0, Lth/m$a;->h:Lmh/p;

    const/4 v1, 0x0

    if-eqz p1, :cond_11

    goto :goto_12

    :cond_11
    move-object p1, v1

    :goto_12
    invoke-virtual {p1, p2}, Lmh/p;->i(Ljava/util/List;)V

    if-eqz p3, :cond_20

    iget-object p1, v0, Lth/m$a;->h:Lmh/p;

    if-eqz p1, :cond_1c

    goto :goto_1d

    :cond_1c
    move-object p1, v1

    :goto_1d
    invoke-virtual {p1, p3, v1}, Lmh/p;->f(Ljava/lang/Object;Loh/d4$h;)Ljava/lang/Object;

    :cond_20
    iget-object p1, v0, Lth/m$a;->h:Lmh/p;

    if-eqz p1, :cond_25

    move-object v1, p1

    :cond_25
    invoke-virtual {v1}, Lmh/p;->e()V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1
.end method
