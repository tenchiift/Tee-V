###### Class com.google.android.material.navigation.NavigationBarSubheaderView (com.google.android.material.navigation.NavigationBarSubheaderView)
.class public Lcom/google/android/material/navigation/NavigationBarSubheaderView;
.super Landroid/widget/FrameLayout;

# interfaces
.implements Landroidx/appcompat/view/menu/n$a;


# instance fields
.field public a:Z

.field public b:Z

.field public c:Landroidx/appcompat/view/menu/j;


# virtual methods
.method public final c(Landroidx/appcompat/view/menu/j;)V
    .registers 3

    iput-object p1, p0, Lcom/google/android/material/navigation/NavigationBarSubheaderView;->c:Landroidx/appcompat/view/menu/j;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroidx/appcompat/view/menu/j;->setCheckable(Z)Landroid/view/MenuItem;

    const/4 p1, 0x0

    throw p1
.end method

.method public getItemData()Landroidx/appcompat/view/menu/j;
    .registers 2

    iget-object v0, p0, Lcom/google/android/material/navigation/NavigationBarSubheaderView;->c:Landroidx/appcompat/view/menu/j;

    return-object v0
.end method

.method public setCheckable(Z)V
    .registers 2

    return-void
.end method

.method public setChecked(Z)V
    .registers 2

    return-void
.end method

.method public setEnabled(Z)V
    .registers 2

    return-void
.end method

.method public setExpanded(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/google/android/material/navigation/NavigationBarSubheaderView;->a:Z

    iget-object p1, p0, Lcom/google/android/material/navigation/NavigationBarSubheaderView;->c:Landroidx/appcompat/view/menu/j;

    if-eqz p1, :cond_1b

    invoke-virtual {p1}, Landroidx/appcompat/view/menu/j;->isVisible()Z

    move-result p1

    if-eqz p1, :cond_16

    iget-boolean p1, p0, Lcom/google/android/material/navigation/NavigationBarSubheaderView;->a:Z

    if-nez p1, :cond_14

    iget-boolean p1, p0, Lcom/google/android/material/navigation/NavigationBarSubheaderView;->b:Z

    if-nez p1, :cond_16

    :cond_14
    const/4 p1, 0x0

    goto :goto_18

    :cond_16
    const/16 p1, 0x8

    :goto_18
    invoke-virtual {p0, p1}, Landroid/view/View;->setVisibility(I)V

    :cond_1b
    return-void
.end method

.method public setIcon(Landroid/graphics/drawable/Drawable;)V
    .registers 2

    return-void
.end method

.method public setOnlyShowWhenExpanded(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/google/android/material/navigation/NavigationBarSubheaderView;->b:Z

    iget-object p1, p0, Lcom/google/android/material/navigation/NavigationBarSubheaderView;->c:Landroidx/appcompat/view/menu/j;

    if-eqz p1, :cond_1b

    invoke-virtual {p1}, Landroidx/appcompat/view/menu/j;->isVisible()Z

    move-result p1

    if-eqz p1, :cond_16

    iget-boolean p1, p0, Lcom/google/android/material/navigation/NavigationBarSubheaderView;->a:Z

    if-nez p1, :cond_14

    iget-boolean p1, p0, Lcom/google/android/material/navigation/NavigationBarSubheaderView;->b:Z

    if-nez p1, :cond_16

    :cond_14
    const/4 p1, 0x0

    goto :goto_18

    :cond_16
    const/16 p1, 0x8

    :goto_18
    invoke-virtual {p0, p1}, Landroid/view/View;->setVisibility(I)V

    :cond_1b
    return-void
.end method

.method public setTextAppearance(I)V
    .registers 3

    const/4 v0, 0x0

    invoke-static {v0, p1}, Lw0/f;->f(Landroid/widget/TextView;I)V

    throw v0
.end method

.method public setTextColor(Landroid/content/res/ColorStateList;)V
    .registers 2

    if-nez p1, :cond_3

    return-void

    :cond_3
    const/4 p1, 0x0

    throw p1
.end method

.method public setTitle(Ljava/lang/CharSequence;)V
    .registers 2

    return-void
.end method
