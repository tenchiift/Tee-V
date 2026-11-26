###### Class com.google.android.material.navigation.NavigationBarMenuView (com.google.android.material.navigation.NavigationBarMenuView)
.class public abstract Lcom/google/android/material/navigation/NavigationBarMenuView;
.super Landroid/view/ViewGroup;

# interfaces
.implements Landroidx/appcompat/view/menu/n;


# instance fields
.field public A:Lg9/d;

.field public B:Z

.field public C:I

.field public D:Z

.field public E:Landroid/view/MenuItem;

.field public F:I

.field public G:Z

.field public a:I

.field public b:I

.field public c:Landroid/content/res/ColorStateList;

.field public d:I

.field public e:Landroid/content/res/ColorStateList;

.field public f:I

.field public g:I

.field public h:I

.field public i:I

.field public j:Landroid/graphics/drawable/Drawable;

.field public k:Landroid/content/res/ColorStateList;

.field public l:I

.field public m:I

.field public n:I

.field public o:I

.field public p:I

.field public q:Z

.field public r:I

.field public s:I

.field public t:I

.field public u:I

.field public v:I

.field public w:I

.field public x:I

.field public y:Ll9/k;

.field public z:Landroid/content/res/ColorStateList;


# direct methods
.method private getCollapsedVisibleItemCount()I
    .registers 3

    iget v0, p0, Lcom/google/android/material/navigation/NavigationBarMenuView;->F:I

    iget-object v1, p0, Lcom/google/android/material/navigation/NavigationBarMenuView;->A:Lg9/d;

    iget v1, v1, Lg9/d;->b:I

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    return v0
.end method

.method private getNewItem()Lcom/google/android/material/navigation/NavigationBarItemView;
    .registers 2

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/google/android/material/navigation/NavigationBarMenuView;->b(Landroid/content/Context;)Lcom/google/android/material/navigation/NavigationBarItemView;

    move-result-object v0

    return-object v0
.end method

.method private setBadgeIfNeeded(Lcom/google/android/material/navigation/NavigationBarItemView;)V
    .registers 3

    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    const/4 v0, -0x1

    if-ne p1, v0, :cond_8

    return-void

    :cond_8
    const/4 p1, 0x0

    throw p1
.end method


# virtual methods
.method public final a(Landroidx/appcompat/view/menu/h;)V
    .registers 3

    new-instance v0, Lg9/d;

    invoke-direct {v0, p1}, Lg9/d;-><init>(Landroidx/appcompat/view/menu/h;)V

    iput-object v0, p0, Lcom/google/android/material/navigation/NavigationBarMenuView;->A:Lg9/d;

    return-void
.end method

.method public abstract b(Landroid/content/Context;)Lcom/google/android/material/navigation/NavigationBarItemView;
.end method

.method public getActiveIndicatorLabelPadding()I
    .registers 2

    iget v0, p0, Lcom/google/android/material/navigation/NavigationBarMenuView;->o:I

    return v0
.end method

.method public getBadgeDrawables()Landroid/util/SparseArray;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Landroid/util/SparseArray<",
            "Lcom/google/android/material/badge/a;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x0

    return-object v0
.end method

.method public getCurrentVisibleContentItemCount()I
    .registers 2

    iget-boolean v0, p0, Lcom/google/android/material/navigation/NavigationBarMenuView;->D:Z

    if-eqz v0, :cond_9

    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationBarMenuView;->A:Lg9/d;

    iget v0, v0, Lg9/d;->a:I

    return v0

    :cond_9
    invoke-direct {p0}, Lcom/google/android/material/navigation/NavigationBarMenuView;->getCollapsedVisibleItemCount()I

    move-result v0

    return v0
.end method

.method public getHorizontalItemTextAppearanceActive()I
    .registers 2

    iget v0, p0, Lcom/google/android/material/navigation/NavigationBarMenuView;->i:I

    return v0
.end method

.method public getHorizontalItemTextAppearanceInactive()I
    .registers 2

    iget v0, p0, Lcom/google/android/material/navigation/NavigationBarMenuView;->h:I

    return v0
.end method

.method public getIconLabelHorizontalSpacing()I
    .registers 2

    iget v0, p0, Lcom/google/android/material/navigation/NavigationBarMenuView;->p:I

    return v0
.end method

.method public getIconTintList()Landroid/content/res/ColorStateList;
    .registers 2

    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationBarMenuView;->c:Landroid/content/res/ColorStateList;

    return-object v0
.end method

.method public getItemActiveIndicatorColor()Landroid/content/res/ColorStateList;
    .registers 2

    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationBarMenuView;->z:Landroid/content/res/ColorStateList;

    return-object v0
.end method

.method public getItemActiveIndicatorEnabled()Z
    .registers 2

    iget-boolean v0, p0, Lcom/google/android/material/navigation/NavigationBarMenuView;->q:Z

    return v0
.end method

.method public getItemActiveIndicatorExpandedHeight()I
    .registers 2

    iget v0, p0, Lcom/google/android/material/navigation/NavigationBarMenuView;->u:I

    return v0
.end method

.method public getItemActiveIndicatorExpandedMarginHorizontal()I
    .registers 2

    iget v0, p0, Lcom/google/android/material/navigation/NavigationBarMenuView;->w:I

    return v0
.end method

.method public getItemActiveIndicatorExpandedWidth()I
    .registers 2

    iget v0, p0, Lcom/google/android/material/navigation/NavigationBarMenuView;->t:I

    return v0
.end method

.method public getItemActiveIndicatorHeight()I
    .registers 2

    iget v0, p0, Lcom/google/android/material/navigation/NavigationBarMenuView;->s:I

    return v0
.end method

.method public getItemActiveIndicatorMarginHorizontal()I
    .registers 2

    iget v0, p0, Lcom/google/android/material/navigation/NavigationBarMenuView;->v:I

    return v0
.end method

.method public getItemActiveIndicatorShapeAppearance()Ll9/k;
    .registers 2

    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationBarMenuView;->y:Ll9/k;

    return-object v0
.end method

.method public getItemActiveIndicatorWidth()I
    .registers 2

    iget v0, p0, Lcom/google/android/material/navigation/NavigationBarMenuView;->r:I

    return v0
.end method

.method public getItemBackground()Landroid/graphics/drawable/Drawable;
    .registers 2

    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationBarMenuView;->j:Landroid/graphics/drawable/Drawable;

    return-object v0
.end method

.method public getItemBackgroundRes()I
    .registers 2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    iget v0, p0, Lcom/google/android/material/navigation/NavigationBarMenuView;->l:I

    return v0
.end method

.method public getItemGravity()I
    .registers 2

    iget v0, p0, Lcom/google/android/material/navigation/NavigationBarMenuView;->x:I

    return v0
.end method

.method public getItemIconGravity()I
    .registers 2

    iget v0, p0, Lcom/google/android/material/navigation/NavigationBarMenuView;->b:I

    return v0
.end method

.method public getItemIconSize()I
    .registers 2

    iget v0, p0, Lcom/google/android/material/navigation/NavigationBarMenuView;->d:I

    return v0
.end method

.method public getItemPaddingBottom()I
    .registers 2

    iget v0, p0, Lcom/google/android/material/navigation/NavigationBarMenuView;->n:I

    return v0
.end method

.method public getItemPaddingTop()I
    .registers 2

    iget v0, p0, Lcom/google/android/material/navigation/NavigationBarMenuView;->m:I

    return v0
.end method

.method public getItemRippleColor()Landroid/content/res/ColorStateList;
    .registers 2

    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationBarMenuView;->k:Landroid/content/res/ColorStateList;

    return-object v0
.end method

.method public getItemTextAppearanceActive()I
    .registers 2

    iget v0, p0, Lcom/google/android/material/navigation/NavigationBarMenuView;->g:I

    return v0
.end method

.method public getItemTextAppearanceInactive()I
    .registers 2

    iget v0, p0, Lcom/google/android/material/navigation/NavigationBarMenuView;->f:I

    return v0
.end method

.method public getItemTextColor()Landroid/content/res/ColorStateList;
    .registers 2

    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationBarMenuView;->e:Landroid/content/res/ColorStateList;

    return-object v0
.end method

.method public getLabelMaxLines()I
    .registers 2

    iget v0, p0, Lcom/google/android/material/navigation/NavigationBarMenuView;->C:I

    return v0
.end method

.method public getLabelVisibilityMode()I
    .registers 2

    iget v0, p0, Lcom/google/android/material/navigation/NavigationBarMenuView;->a:I

    return v0
.end method

.method public getMenu()Lg9/d;
    .registers 2

    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationBarMenuView;->A:Lg9/d;

    return-object v0
.end method

.method public getScaleLabelTextWithFont()Z
    .registers 2

    iget-boolean v0, p0, Lcom/google/android/material/navigation/NavigationBarMenuView;->B:Z

    return v0
.end method

.method public getSelectedItemId()I
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public getSelectedItemPosition()I
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public getWindowAnimations()I
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public final onInitializeAccessibilityNodeInfo(Landroid/view/accessibility/AccessibilityNodeInfo;)V
    .registers 4

    invoke-super {p0, p1}, Landroid/view/ViewGroup;->onInitializeAccessibilityNodeInfo(Landroid/view/accessibility/AccessibilityNodeInfo;)V

    const/4 v0, 0x1

    invoke-virtual {p0}, Lcom/google/android/material/navigation/NavigationBarMenuView;->getCurrentVisibleContentItemCount()I

    move-result v1

    invoke-static {v0, v1, v0}, Lu0/b$f;->a(III)Lu0/b$f;

    move-result-object v0

    iget-object v0, v0, Lu0/b$f;->a:Ljava/lang/Object;

    check-cast v0, Landroid/view/accessibility/AccessibilityNodeInfo$CollectionInfo;

    invoke-virtual {p1, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->setCollectionInfo(Landroid/view/accessibility/AccessibilityNodeInfo$CollectionInfo;)V

    return-void
.end method

.method public setActiveIndicatorLabelPadding(I)V
    .registers 2

    iput p1, p0, Lcom/google/android/material/navigation/NavigationBarMenuView;->o:I

    return-void
.end method

.method public setCheckedItem(Landroid/view/MenuItem;)V
    .registers 4

    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationBarMenuView;->E:Landroid/view/MenuItem;

    if-eq v0, p1, :cond_21

    invoke-interface {p1}, Landroid/view/MenuItem;->isCheckable()Z

    move-result v0

    if-nez v0, :cond_b

    goto :goto_21

    :cond_b
    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationBarMenuView;->E:Landroid/view/MenuItem;

    if-eqz v0, :cond_1b

    invoke-interface {v0}, Landroid/view/MenuItem;->isChecked()Z

    move-result v0

    if-eqz v0, :cond_1b

    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationBarMenuView;->E:Landroid/view/MenuItem;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Landroid/view/MenuItem;->setChecked(Z)Landroid/view/MenuItem;

    :cond_1b
    const/4 v0, 0x1

    invoke-interface {p1, v0}, Landroid/view/MenuItem;->setChecked(Z)Landroid/view/MenuItem;

    iput-object p1, p0, Lcom/google/android/material/navigation/NavigationBarMenuView;->E:Landroid/view/MenuItem;

    :cond_21
    :goto_21
    return-void
.end method

.method public setCollapsedMaxItemCount(I)V
    .registers 2

    iput p1, p0, Lcom/google/android/material/navigation/NavigationBarMenuView;->F:I

    return-void
.end method

.method public setExpanded(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/google/android/material/navigation/NavigationBarMenuView;->D:Z

    return-void
.end method

.method public setHorizontalItemTextAppearanceActive(I)V
    .registers 2

    iput p1, p0, Lcom/google/android/material/navigation/NavigationBarMenuView;->i:I

    return-void
.end method

.method public setHorizontalItemTextAppearanceInactive(I)V
    .registers 2

    iput p1, p0, Lcom/google/android/material/navigation/NavigationBarMenuView;->h:I

    return-void
.end method

.method public setIconLabelHorizontalSpacing(I)V
    .registers 2

    iput p1, p0, Lcom/google/android/material/navigation/NavigationBarMenuView;->p:I

    return-void
.end method

.method public setIconTintList(Landroid/content/res/ColorStateList;)V
    .registers 2

    iput-object p1, p0, Lcom/google/android/material/navigation/NavigationBarMenuView;->c:Landroid/content/res/ColorStateList;

    return-void
.end method

.method public setItemActiveIndicatorColor(Landroid/content/res/ColorStateList;)V
    .registers 2

    iput-object p1, p0, Lcom/google/android/material/navigation/NavigationBarMenuView;->z:Landroid/content/res/ColorStateList;

    return-void
.end method

.method public setItemActiveIndicatorEnabled(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/google/android/material/navigation/NavigationBarMenuView;->q:Z

    return-void
.end method

.method public setItemActiveIndicatorExpandedHeight(I)V
    .registers 2

    iput p1, p0, Lcom/google/android/material/navigation/NavigationBarMenuView;->u:I

    return-void
.end method

.method public setItemActiveIndicatorExpandedMarginHorizontal(I)V
    .registers 2

    iput p1, p0, Lcom/google/android/material/navigation/NavigationBarMenuView;->w:I

    return-void
.end method

.method public setItemActiveIndicatorExpandedWidth(I)V
    .registers 2

    iput p1, p0, Lcom/google/android/material/navigation/NavigationBarMenuView;->t:I

    return-void
.end method

.method public setItemActiveIndicatorHeight(I)V
    .registers 2

    iput p1, p0, Lcom/google/android/material/navigation/NavigationBarMenuView;->s:I

    return-void
.end method

.method public setItemActiveIndicatorMarginHorizontal(I)V
    .registers 2

    iput p1, p0, Lcom/google/android/material/navigation/NavigationBarMenuView;->v:I

    return-void
.end method

.method public setItemActiveIndicatorResizeable(Z)V
    .registers 2

    return-void
.end method

.method public setItemActiveIndicatorShapeAppearance(Ll9/k;)V
    .registers 2

    iput-object p1, p0, Lcom/google/android/material/navigation/NavigationBarMenuView;->y:Ll9/k;

    return-void
.end method

.method public setItemActiveIndicatorWidth(I)V
    .registers 2

    iput p1, p0, Lcom/google/android/material/navigation/NavigationBarMenuView;->r:I

    return-void
.end method

.method public setItemBackground(Landroid/graphics/drawable/Drawable;)V
    .registers 2

    iput-object p1, p0, Lcom/google/android/material/navigation/NavigationBarMenuView;->j:Landroid/graphics/drawable/Drawable;

    return-void
.end method

.method public setItemBackgroundRes(I)V
    .registers 2

    iput p1, p0, Lcom/google/android/material/navigation/NavigationBarMenuView;->l:I

    return-void
.end method

.method public setItemGravity(I)V
    .registers 2

    iput p1, p0, Lcom/google/android/material/navigation/NavigationBarMenuView;->x:I

    return-void
.end method

.method public setItemIconGravity(I)V
    .registers 2

    iput p1, p0, Lcom/google/android/material/navigation/NavigationBarMenuView;->b:I

    return-void
.end method

.method public setItemIconSize(I)V
    .registers 2

    iput p1, p0, Lcom/google/android/material/navigation/NavigationBarMenuView;->d:I

    return-void
.end method

.method public setItemPaddingBottom(I)V
    .registers 2

    iput p1, p0, Lcom/google/android/material/navigation/NavigationBarMenuView;->n:I

    return-void
.end method

.method public setItemPaddingTop(I)V
    .registers 2

    iput p1, p0, Lcom/google/android/material/navigation/NavigationBarMenuView;->m:I

    return-void
.end method

.method public setItemRippleColor(Landroid/content/res/ColorStateList;)V
    .registers 2

    iput-object p1, p0, Lcom/google/android/material/navigation/NavigationBarMenuView;->k:Landroid/content/res/ColorStateList;

    return-void
.end method

.method public setItemTextAppearanceActive(I)V
    .registers 2

    iput p1, p0, Lcom/google/android/material/navigation/NavigationBarMenuView;->g:I

    return-void
.end method

.method public setItemTextAppearanceActiveBoldEnabled(Z)V
    .registers 2

    return-void
.end method

.method public setItemTextAppearanceInactive(I)V
    .registers 2

    iput p1, p0, Lcom/google/android/material/navigation/NavigationBarMenuView;->f:I

    return-void
.end method

.method public setItemTextColor(Landroid/content/res/ColorStateList;)V
    .registers 2

    iput-object p1, p0, Lcom/google/android/material/navigation/NavigationBarMenuView;->e:Landroid/content/res/ColorStateList;

    return-void
.end method

.method public setLabelFontScalingEnabled(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/google/android/material/navigation/NavigationBarMenuView;->B:Z

    return-void
.end method

.method public setLabelMaxLines(I)V
    .registers 2

    iput p1, p0, Lcom/google/android/material/navigation/NavigationBarMenuView;->C:I

    return-void
.end method

.method public setLabelVisibilityMode(I)V
    .registers 2

    iput p1, p0, Lcom/google/android/material/navigation/NavigationBarMenuView;->a:I

    return-void
.end method

.method public setMeasurePaddingFromLabelBaseline(Z)V
    .registers 2

    return-void
.end method

.method public setPresenter(Lg9/e;)V
    .registers 2

    return-void
.end method

.method public setSubmenuDividersEnabled(Z)V
    .registers 3

    iget-boolean v0, p0, Lcom/google/android/material/navigation/NavigationBarMenuView;->G:Z

    if-ne v0, p1, :cond_5

    return-void

    :cond_5
    iput-boolean p1, p0, Lcom/google/android/material/navigation/NavigationBarMenuView;->G:Z

    return-void
.end method
