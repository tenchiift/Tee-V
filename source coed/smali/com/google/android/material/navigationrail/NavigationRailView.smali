###### Class com.google.android.material.navigationrail.NavigationRailView (com.google.android.material.navigationrail.NavigationRailView)
.class public Lcom/google/android/material/navigationrail/NavigationRailView;
.super Lcom/google/android/material/navigation/NavigationBarView;


# static fields
.field public static final k:Landroid/view/animation/PathInterpolator;


# instance fields
.field public a:Z

.field public b:Z

.field public c:I

.field public d:I

.field public e:I

.field public f:I

.field public g:I

.field public h:I

.field public i:I

.field public j:I


# direct methods
.method static constructor <clinit>()V
    .registers 5

    new-instance v0, Landroid/view/animation/PathInterpolator;

    const v1, 0x3e6147ae    # 0.22f

    const/high16 v2, 0x3f800000    # 1.0f

    const v3, 0x3ec28f5c    # 0.38f

    const v4, 0x3f9ae148    # 1.21f

    invoke-direct {v0, v3, v4, v1, v2}, Landroid/view/animation/PathInterpolator;-><init>(FFFF)V

    sput-object v0, Lcom/google/android/material/navigationrail/NavigationRailView;->k:Landroid/view/animation/PathInterpolator;

    return-void
.end method

.method private getMaxChildWidth()I
    .registers 7

    invoke-direct {p0}, Lcom/google/android/material/navigationrail/NavigationRailView;->getNavigationRailMenuView()Lcom/google/android/material/navigationrail/NavigationRailMenuView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_a
    if-ge v1, v0, :cond_2b

    invoke-direct {p0}, Lcom/google/android/material/navigationrail/NavigationRailView;->getNavigationRailMenuView()Lcom/google/android/material/navigationrail/NavigationRailMenuView;

    move-result-object v3

    invoke-virtual {v3, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/View;->getVisibility()I

    move-result v4

    const/16 v5, 0x8

    if-eq v4, v5, :cond_28

    instance-of v4, v3, Lcom/google/android/material/navigation/NavigationBarDividerView;

    if-nez v4, :cond_28

    invoke-virtual {v3}, Landroid/view/View;->getMeasuredWidth()I

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v2

    :cond_28
    add-int/lit8 v1, v1, 0x1

    goto :goto_a

    :cond_2b
    return v2
.end method

.method private getNavigationRailMenuView()Lcom/google/android/material/navigationrail/NavigationRailMenuView;
    .registers 2

    invoke-virtual {p0}, Lcom/google/android/material/navigation/NavigationBarView;->getMenuView()Landroidx/appcompat/view/menu/n;

    move-result-object v0

    check-cast v0, Lcom/google/android/material/navigationrail/NavigationRailMenuView;

    return-object v0
.end method

.method private setExpanded(Z)V
    .registers 13

    iget-boolean v0, p0, Lcom/google/android/material/navigationrail/NavigationRailView;->b:Z

    if-ne v0, p1, :cond_5

    return-void

    :cond_5
    invoke-virtual {p0}, Landroid/view/View;->isLaidOut()Z

    move-result v0

    if-nez v0, :cond_d

    goto/16 :goto_cf

    :cond_d
    new-instance v0, Landroidx/transition/c;

    invoke-direct {v0}, Landroidx/transition/g;-><init>()V

    const-wide/16 v1, 0x1f4

    iput-wide v1, v0, Landroidx/transition/g;->c:J

    sget-object v1, Lcom/google/android/material/navigationrail/NavigationRailView;->k:Landroid/view/animation/PathInterpolator;

    iput-object v1, v0, Landroidx/transition/g;->d:Landroid/animation/TimeInterpolator;

    new-instance v1, Landroidx/transition/d;

    invoke-direct {v1}, Landroidx/transition/x;-><init>()V

    const-wide/16 v2, 0x64

    iput-wide v2, v1, Landroidx/transition/g;->c:J

    new-instance v4, Landroidx/transition/d;

    invoke-direct {v4}, Landroidx/transition/x;-><init>()V

    iput-wide v2, v4, Landroidx/transition/g;->c:J

    new-instance v5, Lcom/google/android/material/navigationrail/b;

    invoke-direct {v5}, Landroidx/transition/g;-><init>()V

    new-instance v6, Landroidx/transition/d;

    invoke-direct {v6}, Landroidx/transition/x;-><init>()V

    iput-wide v2, v6, Landroidx/transition/g;->c:J

    invoke-direct {p0}, Lcom/google/android/material/navigationrail/NavigationRailView;->getNavigationRailMenuView()Lcom/google/android/material/navigationrail/NavigationRailMenuView;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    const/4 v3, 0x0

    const/4 v7, 0x0

    :goto_40
    if-ge v7, v2, :cond_8d

    invoke-direct {p0}, Lcom/google/android/material/navigationrail/NavigationRailView;->getNavigationRailMenuView()Lcom/google/android/material/navigationrail/NavigationRailMenuView;

    move-result-object v8

    invoke-virtual {v8, v7}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v8

    instance-of v9, v8, Lcom/google/android/material/navigation/NavigationBarItemView;

    if-eqz v9, :cond_87

    move-object v9, v8

    check-cast v9, Lcom/google/android/material/navigation/NavigationBarItemView;

    invoke-virtual {v9}, Lcom/google/android/material/navigation/NavigationBarItemView;->getLabelGroup()Lcom/google/android/material/internal/BaselineLayout;

    move-result-object v10

    invoke-virtual {v0, v10}, Landroidx/transition/g;->n(Landroid/view/View;)Landroidx/transition/g;

    invoke-virtual {v9}, Lcom/google/android/material/navigation/NavigationBarItemView;->getExpandedLabelGroup()Lcom/google/android/material/internal/BaselineLayout;

    move-result-object v10

    invoke-virtual {v0, v10}, Landroidx/transition/g;->n(Landroid/view/View;)Landroidx/transition/g;

    iget-boolean v10, p0, Lcom/google/android/material/navigationrail/NavigationRailView;->b:Z

    if-eqz v10, :cond_72

    invoke-virtual {v9}, Lcom/google/android/material/navigation/NavigationBarItemView;->getExpandedLabelGroup()Lcom/google/android/material/internal/BaselineLayout;

    move-result-object v10

    invoke-virtual {v4, v10}, Landroidx/transition/g;->b(Landroid/view/View;)V

    invoke-virtual {v9}, Lcom/google/android/material/navigation/NavigationBarItemView;->getLabelGroup()Lcom/google/android/material/internal/BaselineLayout;

    move-result-object v10

    invoke-virtual {v1, v10}, Landroidx/transition/g;->b(Landroid/view/View;)V

    goto :goto_80

    :cond_72
    invoke-virtual {v9}, Lcom/google/android/material/navigation/NavigationBarItemView;->getLabelGroup()Lcom/google/android/material/internal/BaselineLayout;

    move-result-object v10

    invoke-virtual {v4, v10}, Landroidx/transition/g;->b(Landroid/view/View;)V

    invoke-virtual {v9}, Lcom/google/android/material/navigation/NavigationBarItemView;->getExpandedLabelGroup()Lcom/google/android/material/internal/BaselineLayout;

    move-result-object v10

    invoke-virtual {v1, v10}, Landroidx/transition/g;->b(Landroid/view/View;)V

    :goto_80
    invoke-virtual {v9}, Lcom/google/android/material/navigation/NavigationBarItemView;->getExpandedLabelGroup()Lcom/google/android/material/internal/BaselineLayout;

    move-result-object v9

    invoke-virtual {v5, v9}, Landroidx/transition/g;->b(Landroid/view/View;)V

    :cond_87
    invoke-virtual {v6, v8}, Landroidx/transition/g;->b(Landroid/view/View;)V

    add-int/lit8 v7, v7, 0x1

    goto :goto_40

    :cond_8d
    new-instance v2, Landroidx/transition/m;

    invoke-direct {v2}, Landroidx/transition/m;-><init>()V

    invoke-virtual {v2, v3}, Landroidx/transition/m;->M(I)V

    invoke-virtual {v2, v0}, Landroidx/transition/m;->L(Landroidx/transition/g;)V

    invoke-virtual {v2, v1}, Landroidx/transition/m;->L(Landroidx/transition/g;)V

    invoke-virtual {v2, v5}, Landroidx/transition/m;->L(Landroidx/transition/g;)V

    iget-boolean v0, p0, Lcom/google/android/material/navigationrail/NavigationRailView;->b:Z

    if-nez v0, :cond_a5

    invoke-virtual {v2, v6}, Landroidx/transition/m;->L(Landroidx/transition/g;)V

    :cond_a5
    new-instance v0, Landroidx/transition/m;

    invoke-direct {v0}, Landroidx/transition/m;-><init>()V

    invoke-virtual {v0, v3}, Landroidx/transition/m;->M(I)V

    invoke-virtual {v0, v4}, Landroidx/transition/m;->L(Landroidx/transition/g;)V

    iget-boolean v1, p0, Lcom/google/android/material/navigationrail/NavigationRailView;->b:Z

    if-eqz v1, :cond_b7

    invoke-virtual {v0, v6}, Landroidx/transition/m;->L(Landroidx/transition/g;)V

    :cond_b7
    new-instance v1, Landroidx/transition/m;

    invoke-direct {v1}, Landroidx/transition/m;-><init>()V

    const/4 v3, 0x1

    invoke-virtual {v1, v3}, Landroidx/transition/m;->M(I)V

    invoke-virtual {v1, v0}, Landroidx/transition/m;->L(Landroidx/transition/g;)V

    invoke-virtual {v1, v2}, Landroidx/transition/m;->L(Landroidx/transition/g;)V

    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    invoke-static {v0, v1}, Landroidx/transition/l;->a(Landroid/view/ViewGroup;Landroidx/transition/g;)V

    :goto_cf
    iput-boolean p1, p0, Lcom/google/android/material/navigationrail/NavigationRailView;->b:Z

    iget v0, p0, Lcom/google/android/material/navigationrail/NavigationRailView;->e:I

    iget v1, p0, Lcom/google/android/material/navigationrail/NavigationRailView;->c:I

    iget v2, p0, Lcom/google/android/material/navigationrail/NavigationRailView;->d:I

    iget v3, p0, Lcom/google/android/material/navigationrail/NavigationRailView;->f:I

    if-eqz p1, :cond_e3

    iget v0, p0, Lcom/google/android/material/navigationrail/NavigationRailView;->h:I

    iget v1, p0, Lcom/google/android/material/navigationrail/NavigationRailView;->j:I

    iget v2, p0, Lcom/google/android/material/navigationrail/NavigationRailView;->g:I

    iget v3, p0, Lcom/google/android/material/navigationrail/NavigationRailView;->i:I

    :cond_e3
    invoke-direct {p0}, Lcom/google/android/material/navigationrail/NavigationRailView;->getNavigationRailMenuView()Lcom/google/android/material/navigationrail/NavigationRailMenuView;

    move-result-object v4

    invoke-virtual {v4, v3}, Lcom/google/android/material/navigation/NavigationBarMenuView;->setItemGravity(I)V

    invoke-super {p0, v0}, Lcom/google/android/material/navigation/NavigationBarView;->setItemIconGravity(I)V

    invoke-direct {p0}, Lcom/google/android/material/navigationrail/NavigationRailView;->getNavigationRailMenuView()Lcom/google/android/material/navigationrail/NavigationRailMenuView;

    move-result-object v0

    invoke-virtual {v0, v1}, Lcom/google/android/material/navigationrail/NavigationRailMenuView;->setItemSpacing(I)V

    invoke-direct {p0}, Lcom/google/android/material/navigationrail/NavigationRailView;->getNavigationRailMenuView()Lcom/google/android/material/navigationrail/NavigationRailMenuView;

    move-result-object v0

    invoke-virtual {v0, v2}, Lcom/google/android/material/navigationrail/NavigationRailMenuView;->setItemMinimumHeight(I)V

    invoke-direct {p0}, Lcom/google/android/material/navigationrail/NavigationRailView;->getNavigationRailMenuView()Lcom/google/android/material/navigationrail/NavigationRailMenuView;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/google/android/material/navigation/NavigationBarMenuView;->setExpanded(Z)V

    return-void
.end method


# virtual methods
.method public getCollapsedItemMinimumHeight()I
    .registers 2

    iget v0, p0, Lcom/google/android/material/navigationrail/NavigationRailView;->d:I

    return v0
.end method

.method public getCollapsedMaxItemCount()I
    .registers 2

    const/4 v0, 0x7

    return v0
.end method

.method public getExpandedItemMinimumHeight()I
    .registers 2

    iget v0, p0, Lcom/google/android/material/navigationrail/NavigationRailView;->g:I

    return v0
.end method

.method public getHeaderView()Landroid/view/View;
    .registers 2

    const/4 v0, 0x0

    return-object v0
.end method

.method public getItemGravity()I
    .registers 2

    invoke-direct {p0}, Lcom/google/android/material/navigationrail/NavigationRailView;->getNavigationRailMenuView()Lcom/google/android/material/navigationrail/NavigationRailMenuView;

    move-result-object v0

    invoke-virtual {v0}, Lcom/google/android/material/navigation/NavigationBarMenuView;->getItemGravity()I

    move-result v0

    return v0
.end method

.method public getItemIconGravity()I
    .registers 2

    invoke-direct {p0}, Lcom/google/android/material/navigationrail/NavigationRailView;->getNavigationRailMenuView()Lcom/google/android/material/navigationrail/NavigationRailMenuView;

    move-result-object v0

    invoke-virtual {v0}, Lcom/google/android/material/navigation/NavigationBarMenuView;->getItemIconGravity()I

    move-result v0

    return v0
.end method

.method public getItemMinimumHeight()I
    .registers 2

    invoke-direct {p0}, Lcom/google/android/material/navigationrail/NavigationRailView;->getNavigationRailMenuView()Lcom/google/android/material/navigationrail/NavigationRailMenuView;

    move-result-object v0

    invoke-virtual {v0}, Lcom/google/android/material/navigationrail/NavigationRailMenuView;->getItemMinimumHeight()I

    move-result v0

    return v0
.end method

.method public getItemSpacing()I
    .registers 2

    invoke-direct {p0}, Lcom/google/android/material/navigationrail/NavigationRailView;->getNavigationRailMenuView()Lcom/google/android/material/navigationrail/NavigationRailMenuView;

    move-result-object v0

    invoke-virtual {v0}, Lcom/google/android/material/navigationrail/NavigationRailMenuView;->getItemSpacing()I

    move-result v0

    return v0
.end method

.method public getMaxItemCount()I
    .registers 2

    const v0, 0x7fffffff

    return v0
.end method

.method public getMenuGravity()I
    .registers 2

    invoke-direct {p0}, Lcom/google/android/material/navigationrail/NavigationRailView;->getNavigationRailMenuView()Lcom/google/android/material/navigationrail/NavigationRailMenuView;

    move-result-object v0

    invoke-virtual {v0}, Lcom/google/android/material/navigationrail/NavigationRailMenuView;->getMenuGravity()I

    move-result v0

    return v0
.end method

.method public getSubmenuDividersEnabled()Z
    .registers 2

    iget-boolean v0, p0, Lcom/google/android/material/navigationrail/NavigationRailView;->a:Z

    return v0
.end method

.method public final onMeasure(II)V
    .registers 8

    invoke-virtual {p0}, Landroid/view/View;->getSuggestedMinimumWidth()I

    move-result v0

    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result v1

    const/high16 v2, 0x40000000    # 2.0f

    if-eq v1, v2, :cond_25

    if-lez v0, :cond_25

    invoke-virtual {p0}, Landroid/view/View;->getPaddingLeft()I

    move-result v1

    invoke-virtual {p0}, Landroid/view/View;->getPaddingRight()I

    move-result v3

    add-int/2addr v3, v1

    add-int/2addr v3, v0

    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result v0

    invoke-static {v0, v3}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {v0, v2}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v0

    goto :goto_26

    :cond_25
    move v0, p1

    :goto_26
    iget-boolean v1, p0, Lcom/google/android/material/navigationrail/NavigationRailView;->b:Z

    if-eqz v1, :cond_6a

    invoke-direct {p0}, Lcom/google/android/material/navigationrail/NavigationRailView;->getNavigationRailMenuView()Lcom/google/android/material/navigationrail/NavigationRailMenuView;

    move-result-object v0

    invoke-virtual {p0, v0, p1, p2}, Landroid/view/ViewGroup;->measureChild(Landroid/view/View;II)V

    invoke-direct {p0}, Lcom/google/android/material/navigationrail/NavigationRailView;->getMaxChildWidth()I

    move-result v0

    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result v1

    const/4 v3, 0x0

    invoke-static {v3, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result v4

    if-eq v4, v2, :cond_58

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result p1

    invoke-virtual {p0}, Landroid/view/View;->getSuggestedMinimumWidth()I

    move-result v0

    invoke-static {p1, v3}, Ljava/lang/Math;->min(II)I

    move-result p1

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    invoke-static {p1, v2}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result p1

    :cond_58
    invoke-virtual {p0}, Lcom/google/android/material/navigation/NavigationBarView;->getItemActiveIndicatorExpandedWidth()I

    move-result v0

    const/4 v1, -0x1

    if-ne v0, v1, :cond_69

    invoke-direct {p0}, Lcom/google/android/material/navigationrail/NavigationRailView;->getNavigationRailMenuView()Lcom/google/android/material/navigationrail/NavigationRailMenuView;

    move-result-object v0

    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :cond_69
    move v0, p1

    :cond_6a
    invoke-super {p0, v0, p2}, Landroid/widget/FrameLayout;->onMeasure(II)V

    const/4 p1, 0x0

    throw p1
.end method

.method public final onTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 2
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "ClickableViewAccessibility"
        }
    .end annotation

    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->onTouchEvent(Landroid/view/MotionEvent;)Z

    const/4 p1, 0x1

    return p1
.end method

.method public setCollapsedItemMinimumHeight(I)V
    .registers 3

    iput p1, p0, Lcom/google/android/material/navigationrail/NavigationRailView;->d:I

    iget-boolean v0, p0, Lcom/google/android/material/navigationrail/NavigationRailView;->b:Z

    if-nez v0, :cond_f

    invoke-virtual {p0}, Lcom/google/android/material/navigation/NavigationBarView;->getMenuView()Landroidx/appcompat/view/menu/n;

    move-result-object v0

    check-cast v0, Lcom/google/android/material/navigationrail/NavigationRailMenuView;

    invoke-virtual {v0, p1}, Lcom/google/android/material/navigationrail/NavigationRailMenuView;->setItemMinimumHeight(I)V

    :cond_f
    return-void
.end method

.method public setCollapsedItemSpacing(I)V
    .registers 3

    iput p1, p0, Lcom/google/android/material/navigationrail/NavigationRailView;->c:I

    iget-boolean v0, p0, Lcom/google/android/material/navigationrail/NavigationRailView;->b:Z

    if-nez v0, :cond_d

    invoke-direct {p0}, Lcom/google/android/material/navigationrail/NavigationRailView;->getNavigationRailMenuView()Lcom/google/android/material/navigationrail/NavigationRailMenuView;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/google/android/material/navigationrail/NavigationRailMenuView;->setItemSpacing(I)V

    :cond_d
    return-void
.end method

.method public setExpandedItemMinimumHeight(I)V
    .registers 3

    iput p1, p0, Lcom/google/android/material/navigationrail/NavigationRailView;->g:I

    iget-boolean v0, p0, Lcom/google/android/material/navigationrail/NavigationRailView;->b:Z

    if-eqz v0, :cond_f

    invoke-virtual {p0}, Lcom/google/android/material/navigation/NavigationBarView;->getMenuView()Landroidx/appcompat/view/menu/n;

    move-result-object v0

    check-cast v0, Lcom/google/android/material/navigationrail/NavigationRailMenuView;

    invoke-virtual {v0, p1}, Lcom/google/android/material/navigationrail/NavigationRailMenuView;->setItemMinimumHeight(I)V

    :cond_f
    return-void
.end method

.method public setItemGravity(I)V
    .registers 2

    iput p1, p0, Lcom/google/android/material/navigationrail/NavigationRailView;->f:I

    iput p1, p0, Lcom/google/android/material/navigationrail/NavigationRailView;->i:I

    invoke-super {p0, p1}, Lcom/google/android/material/navigation/NavigationBarView;->setItemGravity(I)V

    return-void
.end method

.method public setItemIconGravity(I)V
    .registers 2

    iput p1, p0, Lcom/google/android/material/navigationrail/NavigationRailView;->e:I

    iput p1, p0, Lcom/google/android/material/navigationrail/NavigationRailView;->h:I

    invoke-super {p0, p1}, Lcom/google/android/material/navigation/NavigationBarView;->setItemIconGravity(I)V

    return-void
.end method

.method public setItemMinimumHeight(I)V
    .registers 3

    iput p1, p0, Lcom/google/android/material/navigationrail/NavigationRailView;->d:I

    iput p1, p0, Lcom/google/android/material/navigationrail/NavigationRailView;->g:I

    invoke-virtual {p0}, Lcom/google/android/material/navigation/NavigationBarView;->getMenuView()Landroidx/appcompat/view/menu/n;

    move-result-object v0

    check-cast v0, Lcom/google/android/material/navigationrail/NavigationRailMenuView;

    invoke-virtual {v0, p1}, Lcom/google/android/material/navigationrail/NavigationRailMenuView;->setItemMinimumHeight(I)V

    return-void
.end method

.method public setItemSpacing(I)V
    .registers 3

    iput p1, p0, Lcom/google/android/material/navigationrail/NavigationRailView;->c:I

    iput p1, p0, Lcom/google/android/material/navigationrail/NavigationRailView;->j:I

    invoke-direct {p0}, Lcom/google/android/material/navigationrail/NavigationRailView;->getNavigationRailMenuView()Lcom/google/android/material/navigationrail/NavigationRailMenuView;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/google/android/material/navigationrail/NavigationRailMenuView;->setItemSpacing(I)V

    return-void
.end method

.method public setMenuGravity(I)V
    .registers 3

    invoke-direct {p0}, Lcom/google/android/material/navigationrail/NavigationRailView;->getNavigationRailMenuView()Lcom/google/android/material/navigationrail/NavigationRailMenuView;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/google/android/material/navigationrail/NavigationRailMenuView;->setMenuGravity(I)V

    return-void
.end method

.method public setSubmenuDividersEnabled(Z)V
    .registers 3

    iget-boolean v0, p0, Lcom/google/android/material/navigationrail/NavigationRailView;->a:Z

    if-ne v0, p1, :cond_5

    return-void

    :cond_5
    iput-boolean p1, p0, Lcom/google/android/material/navigationrail/NavigationRailView;->a:Z

    invoke-direct {p0}, Lcom/google/android/material/navigationrail/NavigationRailView;->getNavigationRailMenuView()Lcom/google/android/material/navigationrail/NavigationRailMenuView;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/google/android/material/navigation/NavigationBarMenuView;->setSubmenuDividersEnabled(Z)V

    return-void
.end method
