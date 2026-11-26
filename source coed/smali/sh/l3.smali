###### Class sh.l3 (sh.l3)
.class public final Lsh/l3;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnLayoutChangeListener;


# instance fields
.field public final synthetic a:Lsh/k3;

.field public final synthetic b:Landroidx/recyclerview/widget/RecyclerView;


# direct methods
.method public constructor <init>(Lsh/k3;Landroidx/recyclerview/widget/RecyclerView;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lsh/l3;->a:Lsh/k3;

    iput-object p2, p0, Lsh/l3;->b:Landroidx/recyclerview/widget/RecyclerView;

    return-void
.end method


# virtual methods
.method public final onLayoutChange(Landroid/view/View;IIIIIIII)V
    .registers 26

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-virtual {v1, v0}, Landroid/view/View;->removeOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    iget-object v1, v0, Lsh/l3;->b:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v1}, Landroid/view/View;->getWidth()I

    move-result v2

    iget-object v3, v0, Lsh/l3;->a:Lsh/k3;

    iput v2, v3, Lsh/k3;->h:I

    const/16 v2, 0x8

    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {v1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    check-cast v1, Landroid/widget/FrameLayout;

    const/4 v2, 0x1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    new-instance v5, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;

    iget-object v6, v3, Lsh/k3;->a:Landroid/app/Activity;

    const/4 v7, 0x0

    const/4 v8, 0x6

    invoke-direct {v5, v6, v7, v8}, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    invoke-virtual {v5, v2}, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->setOrientation(I)V

    const/4 v9, 0x0

    invoke-virtual {v5, v9}, Landroid/view/ViewGroup;->setClipChildren(Z)V

    invoke-virtual {v5, v9}, Landroidx/recyclerview/widget/RecyclerView;->setClipToPadding(Z)V

    iget v10, v3, Lsh/k3;->h:I

    const/4 v11, 0x2

    div-int/2addr v10, v11

    const/4 v12, -0x1

    invoke-virtual {v1, v5, v10, v12}, Landroid/view/ViewGroup;->addView(Landroid/view/View;II)V

    sget-object v10, Lcc/r;->a:Lcc/r;

    invoke-virtual {v3, v5, v2}, Lsh/k3;->d(Landroidx/recyclerview/widget/RecyclerView;I)Lmh/p;

    move-result-object v5

    new-instance v10, Lcc/j;

    invoke-direct {v10, v4, v5}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    new-instance v5, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;

    invoke-direct {v5, v6, v7, v8}, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    invoke-virtual {v5, v2}, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->setOrientation(I)V

    invoke-virtual {v5, v9}, Landroid/view/ViewGroup;->setClipChildren(Z)V

    invoke-virtual {v5, v9}, Landroidx/recyclerview/widget/RecyclerView;->setClipToPadding(Z)V

    iget v13, v3, Lsh/k3;->h:I

    div-int/2addr v13, v11

    invoke-virtual {v1, v5, v13, v12}, Landroid/view/ViewGroup;->addView(Landroid/view/View;II)V

    invoke-virtual {v3, v5, v11}, Lsh/k3;->d(Landroidx/recyclerview/widget/RecyclerView;I)Lmh/p;

    move-result-object v5

    new-instance v13, Lcc/j;

    invoke-direct {v13, v4, v5}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 v4, 0x3

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    new-instance v14, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;

    invoke-direct {v14, v6, v7, v8}, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    invoke-virtual {v14, v2}, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->setOrientation(I)V

    invoke-virtual {v14, v9}, Landroid/view/ViewGroup;->setClipChildren(Z)V

    invoke-virtual {v14, v9}, Landroidx/recyclerview/widget/RecyclerView;->setClipToPadding(Z)V

    iget v15, v3, Lsh/k3;->h:I

    div-int/2addr v15, v11

    invoke-virtual {v1, v14, v15, v12}, Landroid/view/ViewGroup;->addView(Landroid/view/View;II)V

    invoke-virtual {v3, v14, v4}, Lsh/k3;->d(Landroidx/recyclerview/widget/RecyclerView;I)Lmh/p;

    move-result-object v14

    new-instance v15, Lcc/j;

    invoke-direct {v15, v5, v14}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 v5, 0x4

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    const/16 p1, 0x3

    new-instance v4, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;

    invoke-direct {v4, v6, v7, v8}, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    invoke-virtual {v4, v2}, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->setOrientation(I)V

    invoke-virtual {v4, v9}, Landroid/view/ViewGroup;->setClipChildren(Z)V

    invoke-virtual {v4, v9}, Landroidx/recyclerview/widget/RecyclerView;->setClipToPadding(Z)V

    iget v6, v3, Lsh/k3;->h:I

    div-int/2addr v6, v11

    invoke-virtual {v1, v4, v6, v12}, Landroid/view/ViewGroup;->addView(Landroid/view/View;II)V

    invoke-virtual {v3, v4, v5}, Lsh/k3;->d(Landroidx/recyclerview/widget/RecyclerView;I)Lmh/p;

    move-result-object v1

    new-instance v4, Lcc/j;

    invoke-direct {v4, v14, v1}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    new-array v1, v5, [Lcc/j;

    aput-object v10, v1, v9

    aput-object v13, v1, v2

    aput-object v15, v1, v11

    aput-object v4, v1, p1

    invoke-static {v1}, Ldc/b0;->g([Lcc/j;)Ljava/util/Map;

    move-result-object v1

    iput-object v1, v3, Lsh/k3;->f:Ljava/lang/Object;

    return-void
.end method
