###### Class mh.j (mh.j)
.class public final Lmh/j;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView$b;


# instance fields
.field public final synthetic a:Lmh/p;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lmh/p<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lmh/p;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lmh/p<",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmh/j;->a:Lmh/p;

    return-void
.end method


# virtual methods
.method public final a(Landroid/view/KeyEvent;)Z
    .registers 21

    move-object/from16 v0, p0

    iget-object v1, v0, Lmh/j;->a:Lmh/p;

    iget-object v2, v1, Lmh/p;->l:Lcc/n;

    iget-boolean v3, v1, Lmh/p;->m:Z

    iget-object v4, v1, Lmh/p;->j:Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;

    iget-object v5, v1, Lmh/p;->k:Landroidx/recyclerview/widget/RecyclerView;

    iget-boolean v6, v1, Lmh/p;->o:Z

    iget-object v7, v1, Lmh/p;->a:Landroid/view/View$OnKeyListener;

    const/4 v8, 0x1

    if-eqz v7, :cond_23

    invoke-virtual/range {p1 .. p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v9

    move-object/from16 v10, p1

    invoke-interface {v7, v5, v9, v10}, Landroid/view/View$OnKeyListener;->onKey(Landroid/view/View;ILandroid/view/KeyEvent;)Z

    move-result v7

    if-ne v7, v8, :cond_25

    :goto_1f
    const/16 v17, 0x1

    goto/16 :goto_1e1

    :cond_23
    move-object/from16 v10, p1

    :cond_25
    invoke-virtual {v10}, Landroid/view/KeyEvent;->isTracking()Z

    move-result v7

    const/4 v9, 0x0

    if-nez v7, :cond_1ea

    invoke-virtual {v10}, Landroid/view/KeyEvent;->isCanceled()Z

    move-result v7

    if-eqz v7, :cond_34

    goto/16 :goto_1ea

    :cond_34
    invoke-virtual {v10}, Landroid/view/KeyEvent;->getAction()I

    move-result v7

    if-eqz v7, :cond_3c

    goto/16 :goto_1ea

    :cond_3c
    invoke-virtual {v4}, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->y0()Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;

    move-result-object v7

    iget-object v7, v7, Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;->q:Lab/c;

    iget-boolean v7, v7, Lab/c;->k:Z

    const/4 v11, -0x1

    if-nez v7, :cond_b1

    if-eqz v6, :cond_50

    invoke-virtual {v5}, Landroid/view/View;->getHeight()I

    move-result v7

    :goto_4d
    div-int/lit8 v7, v7, 0x2

    goto :goto_55

    :cond_50
    invoke-virtual {v5}, Landroid/view/View;->getWidth()I

    move-result v7

    goto :goto_4d

    :goto_55
    invoke-virtual {v5}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v12

    const v13, 0x7fffffff

    const/4 v14, 0x0

    const/4 v15, -0x1

    :goto_5e
    if-ge v14, v12, :cond_a2

    invoke-virtual {v5, v14}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v16

    if-nez v16, :cond_67

    goto :goto_9e

    :cond_67
    invoke-virtual/range {v16 .. v16}, Landroid/view/View;->hasFocusable()Z

    move-result v17

    if-eqz v17, :cond_9e

    if-eqz v6, :cond_7c

    invoke-virtual/range {v16 .. v16}, Landroid/view/View;->getTop()I

    move-result v17

    invoke-virtual/range {v16 .. v16}, Landroid/view/View;->getBottom()I

    move-result v18

    :goto_77
    add-int v18, v18, v17

    div-int/lit8 v18, v18, 0x2

    goto :goto_85

    :cond_7c
    invoke-virtual/range {v16 .. v16}, Landroid/view/View;->getLeft()I

    move-result v17

    invoke-virtual/range {v16 .. v16}, Landroid/view/View;->getRight()I

    move-result v18

    goto :goto_77

    :goto_85
    sub-int v18, v18, v7

    invoke-static/range {v18 .. v18}, Ljava/lang/Math;->abs(I)I

    move-result v8

    if-ge v8, v13, :cond_9e

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static/range {v16 .. v16}, Landroidx/recyclerview/widget/RecyclerView;->O(Landroid/view/View;)Landroidx/recyclerview/widget/RecyclerView$d0;

    move-result-object v13

    if-eqz v13, :cond_9c

    invoke-virtual {v13}, Landroidx/recyclerview/widget/RecyclerView$d0;->getAbsoluteAdapterPosition()I

    move-result v13

    move v15, v13

    goto :goto_9d

    :cond_9c
    const/4 v15, -0x1

    :goto_9d
    move v13, v8

    :cond_9e
    :goto_9e
    add-int/lit8 v14, v14, 0x1

    const/4 v8, 0x1

    goto :goto_5e

    :cond_a2
    if-eq v15, v11, :cond_a7

    invoke-virtual {v4, v15}, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->setSelectedPosition(I)V

    :cond_a7
    invoke-virtual {v4, v9}, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->setSmoothFocusChangesEnabled(Z)V

    const/4 v7, 0x1

    invoke-virtual {v4, v7}, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->setScrollEnabled(Z)V

    invoke-virtual {v4, v7}, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->setSmoothFocusChangesEnabled(Z)V

    :cond_b1
    invoke-virtual {v4}, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->getSelectedPosition()I

    move-result v4

    iget-object v7, v1, Lmh/p;->h:Ljava/util/List;

    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v7

    invoke-virtual {v10}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v8

    const/16 v12, 0x5c

    if-eq v8, v12, :cond_df

    const/16 v12, 0x5d

    if-eq v8, v12, :cond_e3

    const/16 v12, 0xa6

    if-eq v8, v12, :cond_df

    const/16 v12, 0xa7

    if-eq v8, v12, :cond_e3

    const/16 v12, 0x112

    if-eq v8, v12, :cond_e3

    const/16 v12, 0x113

    if-eq v8, v12, :cond_df

    packed-switch v8, :pswitch_data_1ec

    packed-switch v8, :pswitch_data_1f8

    goto/16 :goto_1ea

    :cond_df
    :pswitch_df
    const/16 v17, 0x1

    goto/16 :goto_1e6

    :cond_e3
    :pswitch_e3
    const/16 v17, 0x1

    goto/16 :goto_1e2

    :pswitch_e7
    invoke-virtual {v10}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result v5

    if-nez v5, :cond_1ea

    if-nez v3, :cond_1ea

    invoke-virtual {v2}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    if-eqz v2, :cond_103

    if-eqz v6, :cond_103

    invoke-virtual {v1}, Lmh/p;->b()V

    :goto_100
    const/16 v17, 0x1

    return v17

    :cond_103
    const/16 v2, 0x42

    if-nez v6, :cond_11c

    if-eqz v7, :cond_10d

    add-int/lit8 v3, v7, -0x1

    if-ne v4, v3, :cond_1ea

    :cond_10d
    invoke-static {v2, v1}, Lmh/p;->a(ILmh/p;)Z

    move-result v2

    if-eqz v2, :cond_115

    goto/16 :goto_1f

    :cond_115
    const/4 v2, 0x1

    if-le v7, v2, :cond_1ea

    invoke-virtual {v1, v9}, Lmh/p;->g(I)V

    return v2

    :cond_11c
    invoke-static {v2, v1}, Lmh/p;->a(ILmh/p;)Z

    move-result v1

    if-eqz v1, :cond_1ea

    goto/16 :goto_1f

    :pswitch_124
    invoke-virtual {v10}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result v5

    if-nez v5, :cond_1ea

    if-nez v3, :cond_1ea

    invoke-virtual {v2}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    if-eqz v2, :cond_13e

    if-eqz v6, :cond_13e

    invoke-virtual {v1}, Lmh/p;->c()V

    goto :goto_100

    :cond_13e
    const/16 v2, 0x11

    if-nez v6, :cond_156

    if-eqz v7, :cond_146

    if-nez v4, :cond_1ea

    :cond_146
    invoke-static {v2, v1}, Lmh/p;->a(ILmh/p;)Z

    move-result v2

    if-eqz v2, :cond_14e

    goto/16 :goto_1f

    :cond_14e
    const/4 v2, 0x1

    if-le v7, v2, :cond_1ea

    sub-int/2addr v7, v2

    invoke-virtual {v1, v7}, Lmh/p;->g(I)V

    return v2

    :cond_156
    invoke-static {v2, v1}, Lmh/p;->a(ILmh/p;)Z

    move-result v1

    if-eqz v1, :cond_1ea

    goto/16 :goto_1f

    :pswitch_15e
    if-nez v3, :cond_17e

    if-eqz v6, :cond_17e

    if-eqz v7, :cond_168

    add-int/lit8 v2, v7, -0x1

    if-ne v4, v2, :cond_17e

    :cond_168
    const/4 v2, 0x1

    if-le v7, v2, :cond_1ea

    sub-int/2addr v7, v2

    if-ne v4, v7, :cond_1ea

    new-instance v2, Ldh/h;

    const/4 v3, 0x6

    invoke-direct {v2, v1, v3}, Ldh/h;-><init>(Ljava/lang/Object;I)V

    new-instance v3, Lcom/applovin/mediation/nativeAds/adPlacer/b;

    const/4 v6, 0x1

    invoke-direct {v3, v4, v6, v1, v2}, Lcom/applovin/mediation/nativeAds/adPlacer/b;-><init>(IILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v5, v3}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    return v9

    :cond_17e
    invoke-virtual {v10}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result v2

    if-nez v2, :cond_1ea

    if-nez v3, :cond_1ea

    if-nez v6, :cond_1ea

    const/16 v2, 0x82

    invoke-static {v2, v1}, Lmh/p;->a(ILmh/p;)Z

    move-result v1

    if-eqz v1, :cond_1ea

    goto/16 :goto_1f

    :pswitch_192
    if-nez v3, :cond_1ae

    if-eqz v6, :cond_1ae

    if-eqz v7, :cond_19a

    if-nez v4, :cond_1ae

    :cond_19a
    const/4 v2, 0x1

    if-le v7, v2, :cond_1ea

    if-nez v4, :cond_1ea

    new-instance v2, Lmh/i;

    invoke-direct {v2, v7, v1}, Lmh/i;-><init>(ILmh/p;)V

    new-instance v3, Lcom/applovin/mediation/nativeAds/adPlacer/b;

    const/4 v6, 0x1

    invoke-direct {v3, v4, v6, v1, v2}, Lcom/applovin/mediation/nativeAds/adPlacer/b;-><init>(IILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v5, v3}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    return v9

    :cond_1ae
    invoke-virtual {v10}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result v2

    if-nez v2, :cond_1ea

    const/16 v2, 0x21

    if-eqz v3, :cond_1d7

    if-eqz v6, :cond_1d7

    if-eq v4, v11, :cond_1d7

    iget v3, v1, Lmh/p;->f:I

    if-lez v3, :cond_1c1

    goto :goto_1cd

    :cond_1c1
    invoke-virtual {v5}, Landroid/view/View;->getWidth()I

    move-result v3

    iget v5, v1, Lmh/p;->g:I

    div-int/2addr v3, v5

    const/4 v7, 0x1

    invoke-static {v7, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    :goto_1cd
    if-ge v4, v3, :cond_1ea

    invoke-static {v2, v1}, Lmh/p;->a(ILmh/p;)Z

    move-result v1

    if-eqz v1, :cond_1ea

    goto/16 :goto_1f

    :cond_1d7
    if-nez v6, :cond_1ea

    invoke-static {v2, v1}, Lmh/p;->a(ILmh/p;)Z

    move-result v1

    if-eqz v1, :cond_1ea

    goto/16 :goto_1f

    :goto_1e1
    return v17

    :goto_1e2
    invoke-virtual {v1}, Lmh/p;->b()V

    return v17

    :goto_1e6
    invoke-virtual {v1}, Lmh/p;->c()V

    return v17

    :cond_1ea
    :goto_1ea
    return v9

    nop

    :pswitch_data_1ec
    .packed-switch 0x13
        :pswitch_192
        :pswitch_15e
        :pswitch_124
        :pswitch_e7
    .end packed-switch

    :pswitch_data_1f8
    .packed-switch 0x57
        :pswitch_e3
        :pswitch_df
        :pswitch_df
        :pswitch_e3
    .end packed-switch
.end method
