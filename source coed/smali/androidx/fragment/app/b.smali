###### Class androidx.fragment.app.b (androidx.fragment.app.b)
.class public final Landroidx/fragment/app/b;
.super Landroidx/fragment/app/h;


# virtual methods
.method public final b(Ljava/util/ArrayList;Z)V
    .registers 21

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p2

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v3

    const/4 v5, 0x0

    :cond_b
    const-string v7, "Unknown visibility "

    const/16 v8, 0x8

    const/4 v9, 0x4

    const/4 v10, 0x0

    sget-object v11, Landroidx/fragment/app/h$c$b;->c:Landroidx/fragment/app/h$c$b;

    sget-object v12, Landroidx/fragment/app/h$c$b;->b:Landroidx/fragment/app/h$c$b;

    sget-object v13, Landroidx/fragment/app/h$c$b;->d:Landroidx/fragment/app/h$c$b;

    if-ge v5, v3, :cond_54

    invoke-virtual {v1, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v14

    add-int/lit8 v5, v5, 0x1

    move-object v15, v14

    check-cast v15, Landroidx/fragment/app/h$c;

    iget-object v6, v15, Landroidx/fragment/app/h$c;->c:Landroidx/fragment/app/c;

    iget-object v6, v6, Landroidx/fragment/app/c;->G:Landroid/view/View;

    invoke-virtual {v6}, Landroid/view/View;->getAlpha()F

    move-result v17

    cmpg-float v17, v17, v10

    if-nez v17, :cond_36

    invoke-virtual {v6}, Landroid/view/View;->getVisibility()I

    move-result v17

    if-nez v17, :cond_36

    :cond_34
    move-object v6, v13

    goto :goto_4d

    :cond_36
    invoke-virtual {v6}, Landroid/view/View;->getVisibility()I

    move-result v6

    if-eqz v6, :cond_4c

    if-eq v6, v9, :cond_34

    if-ne v6, v8, :cond_42

    move-object v6, v11

    goto :goto_4d

    :cond_42
    new-instance v1, Ljava/lang/IllegalArgumentException;

    invoke-static {v6, v7}, Landroidx/appcompat/view/menu/r;->f(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_4c
    move-object v6, v12

    :goto_4d
    if-ne v6, v12, :cond_b

    iget-object v6, v15, Landroidx/fragment/app/h$c;->a:Landroidx/fragment/app/h$c$b;

    if-eq v6, v12, :cond_b

    goto :goto_55

    :cond_54
    const/4 v14, 0x0

    :goto_55
    check-cast v14, Landroidx/fragment/app/h$c;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v3

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->listIterator(I)Ljava/util/ListIterator;

    move-result-object v3

    :cond_5f
    invoke-interface {v3}, Ljava/util/ListIterator;->hasPrevious()Z

    move-result v5

    if-eqz v5, :cond_9f

    invoke-interface {v3}, Ljava/util/ListIterator;->previous()Ljava/lang/Object;

    move-result-object v5

    move-object v6, v5

    check-cast v6, Landroidx/fragment/app/h$c;

    iget-object v15, v6, Landroidx/fragment/app/h$c;->c:Landroidx/fragment/app/c;

    iget-object v15, v15, Landroidx/fragment/app/c;->G:Landroid/view/View;

    invoke-virtual {v15}, Landroid/view/View;->getAlpha()F

    move-result v17

    cmpg-float v17, v17, v10

    if-nez v17, :cond_80

    invoke-virtual {v15}, Landroid/view/View;->getVisibility()I

    move-result v17

    if-nez v17, :cond_80

    :cond_7e
    move-object v15, v13

    goto :goto_97

    :cond_80
    invoke-virtual {v15}, Landroid/view/View;->getVisibility()I

    move-result v15

    if-eqz v15, :cond_96

    if-eq v15, v9, :cond_7e

    if-ne v15, v8, :cond_8c

    move-object v15, v11

    goto :goto_97

    :cond_8c
    new-instance v1, Ljava/lang/IllegalArgumentException;

    invoke-static {v15, v7}, Landroidx/appcompat/view/menu/r;->f(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_96
    move-object v15, v12

    :goto_97
    if-eq v15, v12, :cond_5f

    iget-object v6, v6, Landroidx/fragment/app/h$c;->a:Landroidx/fragment/app/h$c$b;

    if-ne v6, v12, :cond_5f

    move-object v6, v5

    goto :goto_a0

    :cond_9f
    const/4 v6, 0x0

    :goto_a0
    check-cast v6, Landroidx/fragment/app/h$c;

    const/4 v3, 0x2

    invoke-static {v3}, Landroidx/fragment/app/FragmentManager;->L(I)Z

    move-result v5

    const-string v7, "FragmentManager"

    if-eqz v5, :cond_c4

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v8, "Executing operations from "

    invoke-direct {v5, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v8, " to "

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v7, v5}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_c4
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    invoke-static {v1}, Ldc/s;->i0(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Landroidx/fragment/app/h$c;

    iget-object v9, v9, Landroidx/fragment/app/h$c;->c:Landroidx/fragment/app/c;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v10

    const/4 v13, 0x0

    :goto_db
    if-ge v13, v10, :cond_ff

    invoke-virtual {v1, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v15

    add-int/lit8 v13, v13, 0x1

    check-cast v15, Landroidx/fragment/app/h$c;

    iget-object v15, v15, Landroidx/fragment/app/h$c;->c:Landroidx/fragment/app/c;

    iget-object v15, v15, Landroidx/fragment/app/c;->J:Landroidx/fragment/app/c$d;

    const/16 v16, 0x2

    iget-object v3, v9, Landroidx/fragment/app/c;->J:Landroidx/fragment/app/c$d;

    iget v4, v3, Landroidx/fragment/app/c$d;->b:I

    iput v4, v15, Landroidx/fragment/app/c$d;->b:I

    iget v4, v3, Landroidx/fragment/app/c$d;->c:I

    iput v4, v15, Landroidx/fragment/app/c$d;->c:I

    iget v4, v3, Landroidx/fragment/app/c$d;->d:I

    iput v4, v15, Landroidx/fragment/app/c$d;->d:I

    iget v3, v3, Landroidx/fragment/app/c$d;->e:I

    iput v3, v15, Landroidx/fragment/app/c$d;->e:I

    const/4 v3, 0x2

    goto :goto_db

    :cond_ff
    const/16 v16, 0x2

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v3

    const/4 v4, 0x0

    :goto_106
    const/4 v9, 0x1

    if-ge v4, v3, :cond_164

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v10

    add-int/lit8 v4, v4, 0x1

    check-cast v10, Landroidx/fragment/app/h$c;

    new-instance v13, Landroidx/fragment/app/b$b;

    invoke-direct {v13, v10, v2}, Landroidx/fragment/app/b$b;-><init>(Landroidx/fragment/app/h$c;Z)V

    invoke-virtual {v5, v13}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance v13, Landroidx/fragment/app/b$g;

    if-eqz v2, :cond_122

    if-ne v10, v14, :cond_120

    goto :goto_124

    :cond_120
    const/4 v9, 0x0

    goto :goto_124

    :cond_122
    if-ne v10, v6, :cond_120

    :goto_124
    invoke-direct {v13, v10}, Landroidx/fragment/app/b$f;-><init>(Landroidx/fragment/app/h$c;)V

    iget-object v15, v10, Landroidx/fragment/app/h$c;->a:Landroidx/fragment/app/h$c$b;

    iget-object v1, v10, Landroidx/fragment/app/h$c;->c:Landroidx/fragment/app/c;

    if-ne v15, v12, :cond_136

    if-eqz v2, :cond_132

    iget-object v15, v1, Landroidx/fragment/app/c;->J:Landroidx/fragment/app/c$d;

    goto :goto_13e

    :cond_132
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    goto :goto_13e

    :cond_136
    if-eqz v2, :cond_13b

    iget-object v15, v1, Landroidx/fragment/app/c;->J:Landroidx/fragment/app/c$d;

    goto :goto_13e

    :cond_13b
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :goto_13e
    iget-object v15, v10, Landroidx/fragment/app/h$c;->a:Landroidx/fragment/app/h$c$b;

    if-ne v15, v12, :cond_149

    if-eqz v2, :cond_147

    iget-object v15, v1, Landroidx/fragment/app/c;->J:Landroidx/fragment/app/c$d;

    goto :goto_149

    :cond_147
    iget-object v15, v1, Landroidx/fragment/app/c;->J:Landroidx/fragment/app/c$d;

    :cond_149
    :goto_149
    if-eqz v9, :cond_153

    if-eqz v2, :cond_150

    iget-object v1, v1, Landroidx/fragment/app/c;->J:Landroidx/fragment/app/c$d;

    goto :goto_153

    :cond_150
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :cond_153
    :goto_153
    invoke-virtual {v8, v13}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance v1, Lcom/applovin/impl/adview/q;

    const/4 v9, 0x5

    invoke-direct {v1, v9, v0, v10}, Lcom/applovin/impl/adview/q;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    iget-object v9, v10, Landroidx/fragment/app/h$c;->d:Ljava/util/ArrayList;

    invoke-virtual {v9, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move-object/from16 v1, p1

    goto :goto_106

    :cond_164
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v8}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v3, 0x0

    :cond_16e
    :goto_16e
    if-ge v3, v2, :cond_183

    invoke-virtual {v8, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    add-int/lit8 v3, v3, 0x1

    move-object v6, v4

    check-cast v6, Landroidx/fragment/app/b$g;

    invoke-virtual {v6}, Landroidx/fragment/app/b$f;->a()Z

    move-result v6

    if-nez v6, :cond_16e

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_16e

    :cond_183
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v3

    const/4 v4, 0x0

    :goto_18d
    if-ge v4, v3, :cond_19b

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    add-int/lit8 v4, v4, 0x1

    check-cast v6, Landroidx/fragment/app/b$g;

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    goto :goto_18d

    :cond_19b
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v3, 0x0

    :goto_1a0
    if-ge v3, v1, :cond_1ae

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    add-int/lit8 v3, v3, 0x1

    check-cast v4, Landroidx/fragment/app/b$g;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    goto :goto_1a0

    :cond_1ae
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v3

    const/4 v4, 0x0

    :goto_1bd
    if-ge v4, v3, :cond_1cf

    invoke-virtual {v5, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    add-int/lit8 v4, v4, 0x1

    check-cast v6, Landroidx/fragment/app/b$b;

    iget-object v6, v6, Landroidx/fragment/app/b$f;->a:Landroidx/fragment/app/h$c;

    iget-object v6, v6, Landroidx/fragment/app/h$c;->k:Ljava/util/ArrayList;

    invoke-static {v6, v2}, Ldc/p;->P(Ljava/lang/Iterable;Ljava/util/Collection;)V

    goto :goto_1bd

    :cond_1cf
    invoke-virtual {v2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v2

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v3

    const/4 v4, 0x0

    const/4 v6, 0x0

    :cond_1d9
    :goto_1d9
    if-ge v6, v3, :cond_236

    invoke-virtual {v5, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    add-int/lit8 v6, v6, 0x1

    check-cast v8, Landroidx/fragment/app/b$b;

    iget-object v10, v0, Landroidx/fragment/app/h;->a:Landroid/view/ViewGroup;

    invoke-virtual {v10}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v10

    iget-object v12, v8, Landroidx/fragment/app/b$f;->a:Landroidx/fragment/app/h$c;

    invoke-virtual {v8, v10}, Landroidx/fragment/app/b$b;->b(Landroid/content/Context;)Landroidx/fragment/app/d$a;

    move-result-object v10

    if-nez v10, :cond_1f2

    goto :goto_1d9

    :cond_1f2
    iget-object v10, v10, Landroidx/fragment/app/d$a;->b:Landroid/animation/AnimatorSet;

    if-nez v10, :cond_1fa

    invoke-virtual {v1, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1d9

    :cond_1fa
    iget-object v10, v12, Landroidx/fragment/app/h$c;->c:Landroidx/fragment/app/c;

    iget-object v13, v12, Landroidx/fragment/app/h$c;->k:Ljava/util/ArrayList;

    invoke-virtual {v13}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v13

    if-nez v13, :cond_221

    invoke-static/range {v16 .. v16}, Landroidx/fragment/app/FragmentManager;->L(I)Z

    move-result v8

    if-eqz v8, :cond_1d9

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v12, "Ignoring Animator set on "

    invoke-direct {v8, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v10, " as this Fragment was involved in a Transition."

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1d9

    :cond_221
    iget-object v4, v12, Landroidx/fragment/app/h$c;->a:Landroidx/fragment/app/h$c$b;

    if-ne v4, v11, :cond_229

    const/4 v10, 0x0

    iput-boolean v10, v12, Landroidx/fragment/app/h$c;->i:Z

    goto :goto_22a

    :cond_229
    const/4 v10, 0x0

    :goto_22a
    new-instance v4, Landroidx/fragment/app/b$c;

    invoke-direct {v4, v8}, Landroidx/fragment/app/b$c;-><init>(Landroidx/fragment/app/b$b;)V

    iget-object v8, v12, Landroidx/fragment/app/h$c;->j:Ljava/util/ArrayList;

    invoke-virtual {v8, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const/4 v4, 0x1

    goto :goto_1d9

    :cond_236
    const/4 v10, 0x0

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v3

    :cond_23b
    :goto_23b
    if-ge v10, v3, :cond_290

    invoke-virtual {v1, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    add-int/lit8 v10, v10, 0x1

    check-cast v5, Landroidx/fragment/app/b$b;

    iget-object v6, v5, Landroidx/fragment/app/b$f;->a:Landroidx/fragment/app/h$c;

    iget-object v8, v6, Landroidx/fragment/app/h$c;->c:Landroidx/fragment/app/c;

    const-string v9, "Ignoring Animation set on "

    if-nez v2, :cond_268

    invoke-static/range {v16 .. v16}, Landroidx/fragment/app/FragmentManager;->L(I)Z

    move-result v5

    if-eqz v5, :cond_23b

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v6, " as Animations cannot run alongside Transitions."

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v7, v5}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_23b

    :cond_268
    if-eqz v4, :cond_285

    invoke-static/range {v16 .. v16}, Landroidx/fragment/app/FragmentManager;->L(I)Z

    move-result v5

    if-eqz v5, :cond_23b

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v6, " as Animations cannot run alongside Animators."

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v7, v5}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_23b

    :cond_285
    new-instance v8, Landroidx/fragment/app/b$a;

    invoke-direct {v8, v5}, Landroidx/fragment/app/b$a;-><init>(Landroidx/fragment/app/b$b;)V

    iget-object v5, v6, Landroidx/fragment/app/h$c;->j:Ljava/util/ArrayList;

    invoke-virtual {v5, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_23b

    :cond_290
    return-void
.end method

###### Class androidx.fragment.app.b.a (androidx.fragment.app.b$a)
.class public final Landroidx/fragment/app/b$a;
.super Landroidx/fragment/app/h$a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public final c:Landroidx/fragment/app/b$b;


# direct methods
.method public constructor <init>(Landroidx/fragment/app/b$b;)V
    .registers 2

    invoke-direct {p0}, Landroidx/fragment/app/h$a;-><init>()V

    iput-object p1, p0, Landroidx/fragment/app/b$a;->c:Landroidx/fragment/app/b$b;

    return-void
.end method


# virtual methods
.method public final a(Landroid/view/ViewGroup;)V
    .registers 5

    iget-object v0, p0, Landroidx/fragment/app/b$a;->c:Landroidx/fragment/app/b$b;

    iget-object v1, v0, Landroidx/fragment/app/b$f;->a:Landroidx/fragment/app/h$c;

    iget-object v2, v1, Landroidx/fragment/app/h$c;->c:Landroidx/fragment/app/c;

    iget-object v2, v2, Landroidx/fragment/app/c;->G:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->clearAnimation()V

    invoke-virtual {p1, v2}, Landroid/view/ViewGroup;->endViewTransition(Landroid/view/View;)V

    iget-object p1, v0, Landroidx/fragment/app/b$f;->a:Landroidx/fragment/app/h$c;

    invoke-virtual {p1, p0}, Landroidx/fragment/app/h$c;->c(Landroidx/fragment/app/h$a;)V

    const/4 p1, 0x2

    invoke-static {p1}, Landroidx/fragment/app/FragmentManager;->L(I)Z

    move-result p1

    if-eqz p1, :cond_32

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Animation from operation "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, " has been cancelled."

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "FragmentManager"

    invoke-static {v0, p1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_32
    return-void
.end method

.method public final b(Landroid/view/ViewGroup;)V
    .registers 7

    iget-object v0, p0, Landroidx/fragment/app/b$a;->c:Landroidx/fragment/app/b$b;

    invoke-virtual {v0}, Landroidx/fragment/app/b$f;->a()Z

    move-result v1

    iget-object v2, v0, Landroidx/fragment/app/b$f;->a:Landroidx/fragment/app/h$c;

    if-eqz v1, :cond_e

    invoke-virtual {v2, p0}, Landroidx/fragment/app/h$c;->c(Landroidx/fragment/app/h$a;)V

    return-void

    :cond_e
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    iget-object v3, v2, Landroidx/fragment/app/h$c;->c:Landroidx/fragment/app/c;

    iget-object v3, v3, Landroidx/fragment/app/c;->G:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroidx/fragment/app/b$b;->b(Landroid/content/Context;)Landroidx/fragment/app/d$a;

    move-result-object v0

    const-string v1, "Required value was null."

    if-eqz v0, :cond_68

    iget-object v0, v0, Landroidx/fragment/app/d$a;->a:Landroid/view/animation/Animation;

    if-eqz v0, :cond_62

    iget-object v1, v2, Landroidx/fragment/app/h$c;->a:Landroidx/fragment/app/h$c$b;

    sget-object v4, Landroidx/fragment/app/h$c$b;->a:Landroidx/fragment/app/h$c$b;

    if-eq v1, v4, :cond_2f

    invoke-virtual {v3, v0}, Landroid/view/View;->startAnimation(Landroid/view/animation/Animation;)V

    invoke-virtual {v2, p0}, Landroidx/fragment/app/h$c;->c(Landroidx/fragment/app/h$a;)V

    return-void

    :cond_2f
    invoke-virtual {p1, v3}, Landroid/view/ViewGroup;->startViewTransition(Landroid/view/View;)V

    new-instance v1, Landroidx/fragment/app/d$b;

    invoke-direct {v1, v0, p1, v3}, Landroidx/fragment/app/d$b;-><init>(Landroid/view/animation/Animation;Landroid/view/ViewGroup;Landroid/view/View;)V

    new-instance v0, Landroidx/fragment/app/b$a$a;

    invoke-direct {v0, v2, p1, v3, p0}, Landroidx/fragment/app/b$a$a;-><init>(Landroidx/fragment/app/h$c;Landroid/view/ViewGroup;Landroid/view/View;Landroidx/fragment/app/b$a;)V

    invoke-virtual {v1, v0}, Landroid/view/animation/Animation;->setAnimationListener(Landroid/view/animation/Animation$AnimationListener;)V

    invoke-virtual {v3, v1}, Landroid/view/View;->startAnimation(Landroid/view/animation/Animation;)V

    const/4 p1, 0x2

    invoke-static {p1}, Landroidx/fragment/app/FragmentManager;->L(I)Z

    move-result p1

    if-eqz p1, :cond_61

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Animation from operation "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, " has started."

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "FragmentManager"

    invoke-static {v0, p1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_61
    return-void

    :cond_62
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_68
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

###### Class androidx.fragment.app.b.a.AnimationAnimationListenerC0022a (androidx.fragment.app.b$a$a)
.class public final Landroidx/fragment/app/b$a$a;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/animation/Animation$AnimationListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic a:Landroidx/fragment/app/h$c;

.field public final synthetic b:Landroid/view/ViewGroup;

.field public final synthetic c:Landroid/view/View;

.field public final synthetic d:Landroidx/fragment/app/b$a;


# direct methods
.method public constructor <init>(Landroidx/fragment/app/h$c;Landroid/view/ViewGroup;Landroid/view/View;Landroidx/fragment/app/b$a;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/fragment/app/b$a$a;->a:Landroidx/fragment/app/h$c;

    iput-object p2, p0, Landroidx/fragment/app/b$a$a;->b:Landroid/view/ViewGroup;

    iput-object p3, p0, Landroidx/fragment/app/b$a$a;->c:Landroid/view/View;

    iput-object p4, p0, Landroidx/fragment/app/b$a$a;->d:Landroidx/fragment/app/b$a;

    return-void
.end method


# virtual methods
.method public final onAnimationEnd(Landroid/view/animation/Animation;)V
    .registers 6

    new-instance p1, Lcom/applovin/impl/mediation/u;

    const/4 v0, 0x2

    iget-object v1, p0, Landroidx/fragment/app/b$a$a;->b:Landroid/view/ViewGroup;

    iget-object v2, p0, Landroidx/fragment/app/b$a$a;->c:Landroid/view/View;

    iget-object v3, p0, Landroidx/fragment/app/b$a$a;->d:Landroidx/fragment/app/b$a;

    invoke-direct {p1, v1, v2, v3, v0}, Lcom/applovin/impl/mediation/u;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-virtual {v1, p1}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    const/4 p1, 0x2

    invoke-static {p1}, Landroidx/fragment/app/FragmentManager;->L(I)Z

    move-result p1

    if-eqz p1, :cond_30

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Animation from operation "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Landroidx/fragment/app/b$a$a;->a:Landroidx/fragment/app/h$c;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, " has ended."

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "FragmentManager"

    invoke-static {v0, p1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_30
    return-void
.end method

.method public final onAnimationRepeat(Landroid/view/animation/Animation;)V
    .registers 2

    return-void
.end method

.method public final onAnimationStart(Landroid/view/animation/Animation;)V
    .registers 3

    const/4 p1, 0x2

    invoke-static {p1}, Landroidx/fragment/app/FragmentManager;->L(I)Z

    move-result p1

    if-eqz p1, :cond_21

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Animation from operation "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Landroidx/fragment/app/b$a$a;->a:Landroidx/fragment/app/h$c;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, " has reached onAnimationStart."

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "FragmentManager"

    invoke-static {v0, p1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_21
    return-void
.end method

###### Class androidx.fragment.app.b.C0023b (androidx.fragment.app.b$b)
.class public final Landroidx/fragment/app/b$b;
.super Landroidx/fragment/app/b$f;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "b"
.end annotation


# instance fields
.field public final b:Z

.field public c:Z

.field public d:Landroidx/fragment/app/d$a;


# direct methods
.method public constructor <init>(Landroidx/fragment/app/h$c;Z)V
    .registers 3

    invoke-direct {p0, p1}, Landroidx/fragment/app/b$f;-><init>(Landroidx/fragment/app/h$c;)V

    iput-boolean p2, p0, Landroidx/fragment/app/b$b;->b:Z

    return-void
.end method


# virtual methods
.method public final b(Landroid/content/Context;)Landroidx/fragment/app/d$a;
    .registers 10

    iget-boolean v0, p0, Landroidx/fragment/app/b$b;->c:Z

    if-eqz v0, :cond_7

    iget-object p1, p0, Landroidx/fragment/app/b$b;->d:Landroidx/fragment/app/d$a;

    return-object p1

    :cond_7
    iget-object v0, p0, Landroidx/fragment/app/b$f;->a:Landroidx/fragment/app/h$c;

    iget-object v1, v0, Landroidx/fragment/app/h$c;->c:Landroidx/fragment/app/c;

    iget-object v0, v0, Landroidx/fragment/app/h$c;->a:Landroidx/fragment/app/h$c$b;

    sget-object v2, Landroidx/fragment/app/h$c$b;->b:Landroidx/fragment/app/h$c$b;

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-ne v0, v2, :cond_15

    const/4 v0, 0x1

    goto :goto_16

    :cond_15
    const/4 v0, 0x0

    :goto_16
    iget-object v2, v1, Landroidx/fragment/app/c;->J:Landroidx/fragment/app/c$d;

    if-nez v2, :cond_1c

    const/4 v5, 0x0

    goto :goto_1e

    :cond_1c
    iget v5, v2, Landroidx/fragment/app/c$d;->f:I

    :goto_1e
    iget-boolean v6, p0, Landroidx/fragment/app/b$b;->b:Z

    if-eqz v6, :cond_31

    if-eqz v0, :cond_2b

    if-nez v2, :cond_28

    :goto_26
    const/4 v2, 0x0

    goto :goto_3e

    :cond_28
    iget v2, v2, Landroidx/fragment/app/c$d;->d:I

    goto :goto_3e

    :cond_2b
    if-nez v2, :cond_2e

    goto :goto_26

    :cond_2e
    iget v2, v2, Landroidx/fragment/app/c$d;->e:I

    goto :goto_3e

    :cond_31
    if-eqz v0, :cond_39

    if-nez v2, :cond_36

    goto :goto_26

    :cond_36
    iget v2, v2, Landroidx/fragment/app/c$d;->b:I

    goto :goto_3e

    :cond_39
    if-nez v2, :cond_3c

    goto :goto_26

    :cond_3c
    iget v2, v2, Landroidx/fragment/app/c$d;->c:I

    :goto_3e
    invoke-virtual {v1, v3, v3, v3, v3}, Landroidx/fragment/app/c;->N(IIII)V

    iget-object v3, v1, Landroidx/fragment/app/c;->F:Landroid/view/ViewGroup;

    const/4 v6, 0x0

    if-eqz v3, :cond_54

    const v7, 0x7f0a132c

    invoke-virtual {v3, v7}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object v3

    if-eqz v3, :cond_54

    iget-object v3, v1, Landroidx/fragment/app/c;->F:Landroid/view/ViewGroup;

    invoke-virtual {v3, v7, v6}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    :cond_54
    iget-object v1, v1, Landroidx/fragment/app/c;->F:Landroid/view/ViewGroup;

    if-eqz v1, :cond_60

    invoke-virtual {v1}, Landroid/view/ViewGroup;->getLayoutTransition()Landroid/animation/LayoutTransition;

    move-result-object v1

    if-eqz v1, :cond_60

    goto/16 :goto_10c

    :cond_60
    if-nez v2, :cond_cf

    if-eqz v5, :cond_cf

    const/16 v1, 0x1001

    if-eq v5, v1, :cond_c0

    const/16 v1, 0x2002

    if-eq v5, v1, :cond_b0

    const/16 v1, 0x2005

    if-eq v5, v1, :cond_9e

    const/16 v1, 0x1003

    if-eq v5, v1, :cond_8e

    const/16 v1, 0x1004

    if-eq v5, v1, :cond_7b

    const/4 v0, -0x1

    const/4 v2, -0x1

    goto :goto_cf

    :cond_7b
    if-eqz v0, :cond_86

    const v0, 0x10100b8

    invoke-static {v0, p1}, Landroidx/fragment/app/d;->a(ILandroid/content/Context;)I

    move-result v0

    :goto_84
    move v2, v0

    goto :goto_cf

    :cond_86
    const v0, 0x10100b9

    invoke-static {v0, p1}, Landroidx/fragment/app/d;->a(ILandroid/content/Context;)I

    move-result v0

    goto :goto_84

    :cond_8e
    if-eqz v0, :cond_97

    const v0, 0x7f020009

    const v2, 0x7f020009

    goto :goto_cf

    :cond_97
    const v0, 0x7f02000a

    const v2, 0x7f02000a

    goto :goto_cf

    :cond_9e
    if-eqz v0, :cond_a8

    const v0, 0x10100ba

    invoke-static {v0, p1}, Landroidx/fragment/app/d;->a(ILandroid/content/Context;)I

    move-result v0

    goto :goto_84

    :cond_a8
    const v0, 0x10100bb

    invoke-static {v0, p1}, Landroidx/fragment/app/d;->a(ILandroid/content/Context;)I

    move-result v0

    goto :goto_84

    :cond_b0
    if-eqz v0, :cond_b9

    const v0, 0x7f020007

    const v2, 0x7f020007

    goto :goto_cf

    :cond_b9
    const v0, 0x7f020008

    const v2, 0x7f020008

    goto :goto_cf

    :cond_c0
    if-eqz v0, :cond_c9

    const v0, 0x7f02000b

    const v2, 0x7f02000b

    goto :goto_cf

    :cond_c9
    const v0, 0x7f02000c

    const v2, 0x7f02000c

    :cond_cf
    :goto_cf
    if-eqz v2, :cond_10c

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getResourceTypeName(I)Ljava/lang/String;

    move-result-object v0

    const-string v1, "anim"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_f0

    :try_start_e1
    invoke-static {p1, v2}, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;

    move-result-object v1

    if-eqz v1, :cond_10c

    new-instance v3, Landroidx/fragment/app/d$a;

    invoke-direct {v3, v1}, Landroidx/fragment/app/d$a;-><init>(Landroid/view/animation/Animation;)V
    :try_end_ec
    .catch Landroid/content/res/Resources$NotFoundException; {:try_start_e1 .. :try_end_ec} :catch_ee
    .catch Ljava/lang/RuntimeException; {:try_start_e1 .. :try_end_ec} :catch_f0

    :goto_ec
    move-object v6, v3

    goto :goto_10c

    :catch_ee
    move-exception p1

    throw p1

    :catch_f0
    :cond_f0
    :try_start_f0
    invoke-static {p1, v2}, Landroid/animation/AnimatorInflater;->loadAnimator(Landroid/content/Context;I)Landroid/animation/Animator;

    move-result-object v1

    if-eqz v1, :cond_10c

    new-instance v3, Landroidx/fragment/app/d$a;

    invoke-direct {v3, v1}, Landroidx/fragment/app/d$a;-><init>(Landroid/animation/Animator;)V
    :try_end_fb
    .catch Ljava/lang/RuntimeException; {:try_start_f0 .. :try_end_fb} :catch_fc

    goto :goto_ec

    :catch_fc
    move-exception v1

    if-nez v0, :cond_10b

    invoke-static {p1, v2}, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;

    move-result-object p1

    if-eqz p1, :cond_10c

    new-instance v6, Landroidx/fragment/app/d$a;

    invoke-direct {v6, p1}, Landroidx/fragment/app/d$a;-><init>(Landroid/view/animation/Animation;)V

    goto :goto_10c

    :cond_10b
    throw v1

    :cond_10c
    :goto_10c
    iput-object v6, p0, Landroidx/fragment/app/b$b;->d:Landroidx/fragment/app/d$a;

    iput-boolean v4, p0, Landroidx/fragment/app/b$b;->c:Z

    return-object v6
.end method

###### Class androidx.fragment.app.b.c (androidx.fragment.app.b$c)
.class public final Landroidx/fragment/app/b$c;
.super Landroidx/fragment/app/h$a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "c"
.end annotation


# instance fields
.field public final c:Landroidx/fragment/app/b$b;

.field public d:Landroid/animation/AnimatorSet;


# direct methods
.method public constructor <init>(Landroidx/fragment/app/b$b;)V
    .registers 2

    invoke-direct {p0}, Landroidx/fragment/app/h$a;-><init>()V

    iput-object p1, p0, Landroidx/fragment/app/b$c;->c:Landroidx/fragment/app/b$b;

    return-void
.end method


# virtual methods
.method public final a(Landroid/view/ViewGroup;)V
    .registers 5

    iget-object p1, p0, Landroidx/fragment/app/b$c;->d:Landroid/animation/AnimatorSet;

    iget-object v0, p0, Landroidx/fragment/app/b$c;->c:Landroidx/fragment/app/b$b;

    if-nez p1, :cond_c

    iget-object p1, v0, Landroidx/fragment/app/b$f;->a:Landroidx/fragment/app/h$c;

    invoke-virtual {p1, p0}, Landroidx/fragment/app/h$c;->c(Landroidx/fragment/app/h$a;)V

    return-void

    :cond_c
    iget-object v0, v0, Landroidx/fragment/app/b$f;->a:Landroidx/fragment/app/h$c;

    iget-boolean v1, v0, Landroidx/fragment/app/h$c;->g:Z

    if-eqz v1, :cond_1e

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1a

    if-lt v1, v2, :cond_21

    sget-object v1, Landroidx/fragment/app/b$e;->a:Landroidx/fragment/app/b$e;

    invoke-virtual {v1, p1}, Landroidx/fragment/app/b$e;->a(Landroid/animation/AnimatorSet;)V

    goto :goto_21

    :cond_1e
    invoke-virtual {p1}, Landroid/animation/AnimatorSet;->end()V

    :cond_21
    :goto_21
    const/4 p1, 0x2

    invoke-static {p1}, Landroidx/fragment/app/FragmentManager;->L(I)Z

    move-result p1

    if-eqz p1, :cond_51

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "Animator from operation "

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " has been canceled"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v0, v0, Landroidx/fragment/app/h$c;->g:Z

    if-eqz v0, :cond_3e

    const-string v0, " with seeking."

    goto :goto_40

    :cond_3e
    const-string v0, "."

    :goto_40
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v0, 0x20

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "FragmentManager"

    invoke-static {v0, p1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_51
    return-void
.end method

.method public final b(Landroid/view/ViewGroup;)V
    .registers 4

    iget-object p1, p0, Landroidx/fragment/app/b$c;->c:Landroidx/fragment/app/b$b;

    iget-object p1, p1, Landroidx/fragment/app/b$f;->a:Landroidx/fragment/app/h$c;

    iget-object v0, p0, Landroidx/fragment/app/b$c;->d:Landroid/animation/AnimatorSet;

    if-nez v0, :cond_c

    invoke-virtual {p1, p0}, Landroidx/fragment/app/h$c;->c(Landroidx/fragment/app/h$a;)V

    return-void

    :cond_c
    invoke-virtual {v0}, Landroid/animation/AnimatorSet;->start()V

    const/4 v0, 0x2

    invoke-static {v0}, Landroidx/fragment/app/FragmentManager;->L(I)Z

    move-result v0

    if-eqz v0, :cond_2e

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Animator from operation "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, " has started."

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "FragmentManager"

    invoke-static {v0, p1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2e
    return-void
.end method

.method public final c(Le/b;)V
    .registers 15

    iget-object v0, p0, Landroidx/fragment/app/b$c;->c:Landroidx/fragment/app/b$b;

    iget-object v0, v0, Landroidx/fragment/app/b$f;->a:Landroidx/fragment/app/h$c;

    iget-object v1, p0, Landroidx/fragment/app/b$c;->d:Landroid/animation/AnimatorSet;

    if-nez v1, :cond_c

    invoke-virtual {v0, p0}, Landroidx/fragment/app/h$c;->c(Landroidx/fragment/app/h$a;)V

    return-void

    :cond_c
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x22

    if-lt v2, v3, :cond_79

    iget-object v2, v0, Landroidx/fragment/app/h$c;->c:Landroidx/fragment/app/c;

    iget-boolean v2, v2, Landroidx/fragment/app/c;->m:Z

    if-eqz v2, :cond_79

    const/4 v2, 0x2

    invoke-static {v2}, Landroidx/fragment/app/FragmentManager;->L(I)Z

    move-result v3

    const-string v4, "FragmentManager"

    if-eqz v3, :cond_32

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v5, "Adding BackProgressCallbacks for Animators to operation "

    invoke-direct {v3, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v4, v3}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_32
    sget-object v3, Landroidx/fragment/app/b$d;->a:Landroidx/fragment/app/b$d;

    invoke-virtual {v3, v1}, Landroidx/fragment/app/b$d;->a(Landroid/animation/AnimatorSet;)J

    move-result-wide v5

    iget p1, p1, Le/b;->c:F

    long-to-float v3, v5

    mul-float p1, p1, v3

    float-to-long v7, p1

    const-wide/16 v9, 0x0

    const-wide/16 v11, 0x1

    cmp-long p1, v7, v9

    if-nez p1, :cond_47

    move-wide v7, v11

    :cond_47
    cmp-long p1, v7, v5

    if-nez p1, :cond_4d

    sub-long v7, v5, v11

    :cond_4d
    invoke-static {v2}, Landroidx/fragment/app/FragmentManager;->L(I)Z

    move-result p1

    if-eqz p1, :cond_74

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v2, "Setting currentPlayTime to "

    invoke-direct {p1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, " for Animator "

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " on operation "

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v4, p1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_74
    sget-object p1, Landroidx/fragment/app/b$e;->a:Landroidx/fragment/app/b$e;

    invoke-virtual {p1, v1, v7, v8}, Landroidx/fragment/app/b$e;->b(Landroid/animation/AnimatorSet;J)V

    :cond_79
    return-void
.end method

.method public final d(Landroid/view/ViewGroup;)V
    .registers 10

    iget-object v0, p0, Landroidx/fragment/app/b$c;->c:Landroidx/fragment/app/b$b;

    invoke-virtual {v0}, Landroidx/fragment/app/b$f;->a()Z

    move-result v1

    if-eqz v1, :cond_a

    move-object v7, p0

    goto :goto_45

    :cond_a
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroidx/fragment/app/b$b;->b(Landroid/content/Context;)Landroidx/fragment/app/d$a;

    move-result-object v1

    if-eqz v1, :cond_17

    iget-object v1, v1, Landroidx/fragment/app/d$a;->b:Landroid/animation/AnimatorSet;

    goto :goto_18

    :cond_17
    const/4 v1, 0x0

    :goto_18
    iput-object v1, p0, Landroidx/fragment/app/b$c;->d:Landroid/animation/AnimatorSet;

    iget-object v6, v0, Landroidx/fragment/app/b$f;->a:Landroidx/fragment/app/h$c;

    iget-object v0, v6, Landroidx/fragment/app/h$c;->c:Landroidx/fragment/app/c;

    iget-object v1, v6, Landroidx/fragment/app/h$c;->a:Landroidx/fragment/app/h$c$b;

    sget-object v2, Landroidx/fragment/app/h$c$b;->c:Landroidx/fragment/app/h$c$b;

    if-ne v1, v2, :cond_27

    const/4 v1, 0x1

    const/4 v5, 0x1

    goto :goto_29

    :cond_27
    const/4 v1, 0x0

    const/4 v5, 0x0

    :goto_29
    iget-object v4, v0, Landroidx/fragment/app/c;->G:Landroid/view/View;

    invoke-virtual {p1, v4}, Landroid/view/ViewGroup;->startViewTransition(Landroid/view/View;)V

    iget-object v0, p0, Landroidx/fragment/app/b$c;->d:Landroid/animation/AnimatorSet;

    if-eqz v0, :cond_3d

    new-instance v2, Landroidx/fragment/app/b$c$a;

    move-object v7, p0

    move-object v3, p1

    invoke-direct/range {v2 .. v7}, Landroidx/fragment/app/b$c$a;-><init>(Landroid/view/ViewGroup;Landroid/view/View;ZLandroidx/fragment/app/h$c;Landroidx/fragment/app/b$c;)V

    invoke-virtual {v0, v2}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    goto :goto_3e

    :cond_3d
    move-object v7, p0

    :goto_3e
    iget-object p1, v7, Landroidx/fragment/app/b$c;->d:Landroid/animation/AnimatorSet;

    if-eqz p1, :cond_45

    invoke-virtual {p1, v4}, Landroid/animation/AnimatorSet;->setTarget(Ljava/lang/Object;)V

    :cond_45
    :goto_45
    return-void
.end method

###### Class androidx.fragment.app.b.c.a (androidx.fragment.app.b$c$a)
.class public final Landroidx/fragment/app/b$c$a;
.super Landroid/animation/AnimatorListenerAdapter;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic a:Landroid/view/ViewGroup;

.field public final synthetic b:Landroid/view/View;

.field public final synthetic c:Z

.field public final synthetic d:Landroidx/fragment/app/h$c;

.field public final synthetic e:Landroidx/fragment/app/b$c;


# direct methods
.method public constructor <init>(Landroid/view/ViewGroup;Landroid/view/View;ZLandroidx/fragment/app/h$c;Landroidx/fragment/app/b$c;)V
    .registers 6

    iput-object p1, p0, Landroidx/fragment/app/b$c$a;->a:Landroid/view/ViewGroup;

    iput-object p2, p0, Landroidx/fragment/app/b$c$a;->b:Landroid/view/View;

    iput-boolean p3, p0, Landroidx/fragment/app/b$c$a;->c:Z

    iput-object p4, p0, Landroidx/fragment/app/b$c$a;->d:Landroidx/fragment/app/h$c;

    iput-object p5, p0, Landroidx/fragment/app/b$c$a;->e:Landroidx/fragment/app/b$c;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public final onAnimationEnd(Landroid/animation/Animator;)V
    .registers 5

    iget-object p1, p0, Landroidx/fragment/app/b$c$a;->a:Landroid/view/ViewGroup;

    iget-object v0, p0, Landroidx/fragment/app/b$c$a;->b:Landroid/view/View;

    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->endViewTransition(Landroid/view/View;)V

    iget-boolean v1, p0, Landroidx/fragment/app/b$c$a;->c:Z

    iget-object v2, p0, Landroidx/fragment/app/b$c$a;->d:Landroidx/fragment/app/h$c;

    if-eqz v1, :cond_12

    iget-object v1, v2, Landroidx/fragment/app/h$c;->a:Landroidx/fragment/app/h$c$b;

    invoke-virtual {v1, p1, v0}, Landroidx/fragment/app/h$c$b;->a(Landroid/view/ViewGroup;Landroid/view/View;)V

    :cond_12
    iget-object p1, p0, Landroidx/fragment/app/b$c$a;->e:Landroidx/fragment/app/b$c;

    iget-object v0, p1, Landroidx/fragment/app/b$c;->c:Landroidx/fragment/app/b$b;

    iget-object v0, v0, Landroidx/fragment/app/b$f;->a:Landroidx/fragment/app/h$c;

    invoke-virtual {v0, p1}, Landroidx/fragment/app/h$c;->c(Landroidx/fragment/app/h$a;)V

    const/4 p1, 0x2

    invoke-static {p1}, Landroidx/fragment/app/FragmentManager;->L(I)Z

    move-result p1

    if-eqz p1, :cond_3a

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Animator from operation "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, " has ended."

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "FragmentManager"

    invoke-static {v0, p1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_3a
    return-void
.end method

###### Class androidx.fragment.app.b.d (androidx.fragment.app.b$d)
.class public final Landroidx/fragment/app/b$d;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "d"
.end annotation


# static fields
.field public static final a:Landroidx/fragment/app/b$d;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Landroidx/fragment/app/b$d;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Landroidx/fragment/app/b$d;->a:Landroidx/fragment/app/b$d;

    return-void
.end method


# virtual methods
.method public final a(Landroid/animation/AnimatorSet;)J
    .registers 4

    invoke-virtual {p1}, Landroid/animation/AnimatorSet;->getTotalDuration()J

    move-result-wide v0

    return-wide v0
.end method

###### Class androidx.fragment.app.b.e (androidx.fragment.app.b$e)
.class public final Landroidx/fragment/app/b$e;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "e"
.end annotation


# static fields
.field public static final a:Landroidx/fragment/app/b$e;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Landroidx/fragment/app/b$e;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Landroidx/fragment/app/b$e;->a:Landroidx/fragment/app/b$e;

    return-void
.end method


# virtual methods
.method public final a(Landroid/animation/AnimatorSet;)V
    .registers 2

    invoke-virtual {p1}, Landroid/animation/AnimatorSet;->reverse()V

    return-void
.end method

.method public final b(Landroid/animation/AnimatorSet;J)V
    .registers 4

    invoke-virtual {p1, p2, p3}, Landroid/animation/AnimatorSet;->setCurrentPlayTime(J)V

    return-void
.end method

###### Class androidx.fragment.app.b.f (androidx.fragment.app.b$f)
.class public Landroidx/fragment/app/b$f;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "f"
.end annotation


# instance fields
.field public final a:Landroidx/fragment/app/h$c;


# direct methods
.method public constructor <init>(Landroidx/fragment/app/h$c;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/fragment/app/b$f;->a:Landroidx/fragment/app/h$c;

    return-void
.end method


# virtual methods
.method public final a()Z
    .registers 7

    iget-object v0, p0, Landroidx/fragment/app/b$f;->a:Landroidx/fragment/app/h$c;

    iget-object v1, v0, Landroidx/fragment/app/h$c;->c:Landroidx/fragment/app/c;

    iget-object v1, v1, Landroidx/fragment/app/c;->G:Landroid/view/View;

    sget-object v2, Landroidx/fragment/app/h$c$b;->b:Landroidx/fragment/app/h$c$b;

    if-eqz v1, :cond_3a

    invoke-virtual {v1}, Landroid/view/View;->getAlpha()F

    move-result v3

    const/4 v4, 0x0

    sget-object v5, Landroidx/fragment/app/h$c$b;->d:Landroidx/fragment/app/h$c$b;

    cmpg-float v3, v3, v4

    if-nez v3, :cond_1c

    invoke-virtual {v1}, Landroid/view/View;->getVisibility()I

    move-result v3

    if-nez v3, :cond_1c

    goto :goto_3b

    :cond_1c
    invoke-virtual {v1}, Landroid/view/View;->getVisibility()I

    move-result v1

    if-eqz v1, :cond_38

    const/4 v3, 0x4

    if-eq v1, v3, :cond_3b

    const/16 v3, 0x8

    if-ne v1, v3, :cond_2c

    sget-object v5, Landroidx/fragment/app/h$c$b;->c:Landroidx/fragment/app/h$c$b;

    goto :goto_3b

    :cond_2c
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v2, "Unknown visibility "

    invoke-static {v1, v2}, Landroidx/appcompat/view/menu/r;->f(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_38
    move-object v5, v2

    goto :goto_3b

    :cond_3a
    const/4 v5, 0x0

    :cond_3b
    :goto_3b
    iget-object v0, v0, Landroidx/fragment/app/h$c;->a:Landroidx/fragment/app/h$c$b;

    if-eq v5, v0, :cond_46

    if-eq v5, v2, :cond_44

    if-eq v0, v2, :cond_44

    goto :goto_46

    :cond_44
    const/4 v0, 0x0

    return v0

    :cond_46
    :goto_46
    const/4 v0, 0x1

    return v0
.end method

###### Class androidx.fragment.app.b.g (androidx.fragment.app.b$g)
.class public final Landroidx/fragment/app/b$g;
.super Landroidx/fragment/app/b$f;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "g"
.end annotation
