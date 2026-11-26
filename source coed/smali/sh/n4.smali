###### Class sh.n4 (sh.n4)
.class public final Lsh/n4;
.super Lsh/d;


# instance fields
.field public final e:Ljh/j;


# direct methods
.method public constructor <init>(Ljh/j;)V
    .registers 5

    const-wide v0, 0x7cb900000000L

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const/16 v0, 0x16

    invoke-direct {p0, v0}, Lsh/d;-><init>(I)V

    iput-object p1, p0, Lsh/n4;->e:Ljh/j;

    return-void
.end method


# virtual methods
.method public final h()I
    .registers 2

    const v0, 0x7f0d01da

    return v0
.end method

.method public final m(Landroid/app/Activity;)V
    .registers 7
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "SetTextI18n"
        }
    .end annotation

    const-wide v0, 0x7cbd00000000L

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-super {p0, p1}, Lsh/d;->m(Landroid/app/Activity;)V

    iget-object v0, p0, Lsh/d;->b:Lsh/w4;

    const/4 v1, 0x0

    if-eqz v0, :cond_13

    goto :goto_14

    :cond_13
    move-object v0, v1

    :goto_14
    const v2, 0x7f0a0ae1

    invoke-virtual {v0, v2}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iget-object v2, p0, Lsh/d;->b:Lsh/w4;

    if-eqz v2, :cond_22

    goto :goto_23

    :cond_22
    move-object v2, v1

    :goto_23
    const v3, 0x7f0a0ae5

    invoke-virtual {v2, v3}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    iget-object v3, p0, Lsh/d;->b:Lsh/w4;

    if-eqz v3, :cond_31

    goto :goto_32

    :cond_31
    move-object v3, v1

    :goto_32
    const v4, 0x7f0a0ba4

    invoke-virtual {v3, v4}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/LinearLayout;

    iget-object v4, p0, Lsh/n4;->e:Ljh/j;

    check-cast p1, Landroidx/fragment/app/FragmentActivity;

    invoke-static {p1, v4, v0, v2, v3}, Lsh/n4$a;->a(Landroidx/fragment/app/FragmentActivity;Ljh/j;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/LinearLayout;)V

    iget-object p1, p0, Lsh/d;->b:Lsh/w4;

    if-eqz p1, :cond_47

    move-object v1, p1

    :cond_47
    invoke-virtual {v1}, Lsh/w4;->show()V

    return-void
.end method

###### Class sh.n4.a (sh.n4$a)
.class public final Lsh/n4$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# direct methods
.method public static a(Landroidx/fragment/app/FragmentActivity;Ljh/j;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/LinearLayout;)V
    .registers 28
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "SetTextI18n"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const-wide v2, 0x823a00000000L

    sget-object v4, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v2, v3, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v2, 0x823e00000000L

    invoke-static {v2, v3, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v2, 0x824200000000L

    invoke-static {v2, v3, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v2, 0x824c00000000L

    invoke-static {v2, v3, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v2, 0x825800000000L

    invoke-static {v2, v3, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    sget-object v3, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v3

    const v5, 0x7f1300b4

    invoke-virtual {v3, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    const-wide v5, 0x825e00000000L

    invoke-static {v5, v6, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    iget-object v4, v1, Ljh/j;->d:Lag/y;

    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v4}, Lag/y;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_53
    :goto_53
    move-object v6, v4

    check-cast v6, Lag/y$a;

    invoke-virtual {v6}, Lag/y$a;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_6d

    invoke-virtual {v6}, Lag/y$a;->next()Ljava/lang/Object;

    move-result-object v6

    move-object v7, v6

    check-cast v7, Ljh/j;

    iget-object v7, v7, Ljh/j;->b:Lng/j;

    sget-object v8, Lng/j;->g:Lng/j;

    if-ne v7, v8, :cond_53

    invoke-virtual {v5, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_53

    :cond_6d
    new-instance v4, Lcc/j;

    invoke-direct {v4, v3, v5}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-interface {v5}, Ljava/util/Collection;->isEmpty()Z

    move-result v3

    const/4 v5, 0x0

    if-nez v3, :cond_7a

    goto :goto_7b

    :cond_7a
    move-object v4, v5

    :goto_7b
    if-eqz v4, :cond_80

    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_80
    iget-object v1, v1, Ljh/j;->d:Lag/y;

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v1}, Lag/y;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_8b
    :goto_8b
    move-object v4, v1

    check-cast v4, Lag/y$a;

    invoke-virtual {v4}, Lag/y$a;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_a5

    invoke-virtual {v4}, Lag/y$a;->next()Ljava/lang/Object;

    move-result-object v4

    move-object v6, v4

    check-cast v6, Ljh/j;

    iget-object v6, v6, Ljh/j;->b:Lng/j;

    sget-object v7, Lng/j;->f:Lng/j;

    if-ne v6, v7, :cond_8b

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_8b

    :cond_a5
    new-instance v1, Ljava/util/ArrayList;

    invoke-static {v3}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v4

    invoke-direct {v1, v4}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v4

    const/4 v6, 0x0

    const/4 v7, 0x0

    :goto_b4
    if-ge v7, v4, :cond_cd

    invoke-virtual {v3, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    add-int/lit8 v7, v7, 0x1

    check-cast v8, Ljh/j;

    iget-object v9, v8, Ljh/j;->c:Lfg/c;

    iget-object v9, v9, Lfg/c;->a:Ljava/lang/String;

    iget-object v8, v8, Ljh/j;->d:Lag/y;

    new-instance v10, Lcc/j;

    invoke-direct {v10, v9, v8}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v1, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_b4

    :cond_cd
    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    new-instance v1, Ljava/util/LinkedHashMap;

    invoke-direct {v1}, Ljava/util/LinkedHashMap;-><init>()V

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v3

    const/4 v4, 0x1

    const/4 v7, 0x1

    const/4 v8, 0x0

    :goto_dc
    if-ge v8, v3, :cond_166

    invoke-virtual {v2, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    add-int/lit8 v8, v8, 0x1

    check-cast v9, Lcc/j;

    iget-object v10, v9, Lcc/j;->a:Ljava/lang/Object;

    check-cast v10, Ljava/lang/String;

    iget-object v9, v9, Lcc/j;->b:Ljava/lang/Object;

    check-cast v9, Ljava/util/List;

    add-int/lit8 v11, v7, -0x1

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-virtual {v1, v11}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lmh/p;

    new-instance v13, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;

    const/4 v12, 0x6

    invoke-direct {v13, v0, v5, v12}, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    invoke-virtual {v13, v6}, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->setOrientation(I)V

    invoke-virtual {v13, v6}, Landroid/view/ViewGroup;->setClipChildren(Z)V

    invoke-virtual {v13, v6}, Landroidx/recyclerview/widget/RecyclerView;->setClipToPadding(Z)V

    new-instance v12, Landroid/view/ViewGroup$MarginLayoutParams;

    sget-boolean v14, Lvh/m1;->a:Z

    const/16 v14, 0xaa

    invoke-static {v14}, Lvh/m1;->m(I)I

    move-result v14

    const/4 v15, -0x1

    invoke-direct {v12, v15, v14}, Landroid/view/ViewGroup$MarginLayoutParams;-><init>(II)V

    const/16 v14, 0x8

    invoke-static {v14}, Lvh/m1;->m(I)I

    move-result v15

    invoke-static {v14}, Lvh/m1;->m(I)I

    move-result v14

    invoke-virtual {v12, v6, v15, v6, v14}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    sget-object v14, Lcc/r;->a:Lcc/r;

    move-object/from16 v14, p4

    invoke-virtual {v14, v13, v12}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v12, Log/t;

    const/4 v15, 0x4

    invoke-direct {v12, v15}, Log/t;-><init>(I)V

    new-instance v14, Lsh/m4;

    move-object/from16 v15, p2

    invoke-direct {v14, v0, v15, v10, v12}, Lsh/m4;-><init>(Landroidx/fragment/app/FragmentActivity;Landroid/widget/TextView;Ljava/lang/String;Log/t;)V

    new-instance v10, Lsh/j4;

    invoke-direct {v10, v11}, Lsh/j4;-><init>(Lmh/p;)V

    new-instance v12, Lmh/p;

    new-instance v11, Llh/j;

    move-object/from16 v5, p3

    invoke-direct {v11, v5, v4}, Llh/j;-><init>(Ljava/lang/Object;I)V

    const/16 v21, 0x0

    const/16 v22, 0x5d4

    const/4 v15, 0x0

    const/16 v17, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x1

    move-object/from16 v16, v10

    move-object/from16 v18, v11

    invoke-direct/range {v12 .. v22}, Lmh/p;-><init>(Landroidx/recyclerview/widget/RecyclerView;Lmh/b;Lmh/s;Landroid/view/View$OnKeyListener;Lpc/l;Lpc/p;Lpc/l;III)V

    invoke-virtual {v12, v9}, Lmh/p;->i(Ljava/util/List;)V

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-interface {v1, v9, v12}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/2addr v7, v4

    const/4 v5, 0x0

    goto/16 :goto_dc

    :cond_166
    return-void
.end method

###### Class sh.j4 (sh.j4)
.class public final synthetic Lsh/j4;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnKeyListener;


# instance fields
.field public final synthetic a:Lmh/p;


# direct methods
.method public synthetic constructor <init>(Lmh/p;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lsh/j4;->a:Lmh/p;

    return-void
.end method


# virtual methods
.method public final onKey(Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .registers 4

    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result p1

    if-nez p1, :cond_13

    const/16 p1, 0x13

    if-ne p2, p1, :cond_13

    iget-object p1, p0, Lsh/j4;->a:Lmh/p;

    if-eqz p1, :cond_13

    invoke-virtual {p1}, Lmh/p;->e()V

    const/4 p1, 0x1

    return p1

    :cond_13
    const/4 p1, 0x0

    return p1
.end method
