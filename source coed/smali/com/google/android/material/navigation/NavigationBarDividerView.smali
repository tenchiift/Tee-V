###### Class com.google.android.material.navigation.NavigationBarDividerView (com.google.android.material.navigation.NavigationBarDividerView)
.class public Lcom/google/android/material/navigation/NavigationBarDividerView;
.super Landroid/widget/FrameLayout;

# interfaces
.implements Landroidx/appcompat/view/menu/n$a;


# instance fields
.field public a:Z

.field public b:Z

.field public c:Z


# virtual methods
.method public final a()V
    .registers 2

    iget-boolean v0, p0, Lcom/google/android/material/navigation/NavigationBarDividerView;->c:Z

    if-eqz v0, :cond_e

    iget-boolean v0, p0, Lcom/google/android/material/navigation/NavigationBarDividerView;->a:Z

    if-nez v0, :cond_c

    iget-boolean v0, p0, Lcom/google/android/material/navigation/NavigationBarDividerView;->b:Z

    if-nez v0, :cond_e

    :cond_c
    const/4 v0, 0x0

    goto :goto_10

    :cond_e
    const/16 v0, 0x8

    :goto_10
    invoke-virtual {p0, v0}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method public final c(Landroidx/appcompat/view/menu/j;)V
    .registers 2

    invoke-virtual {p0}, Lcom/google/android/material/navigation/NavigationBarDividerView;->a()V

    return-void
.end method

.method public getItemData()Landroidx/appcompat/view/menu/j;
    .registers 2

    const/4 v0, 0x0

    return-object v0
.end method

.method public final onLayout(ZIIII)V
    .registers 6

    invoke-super/range {p0 .. p5}, Landroid/widget/FrameLayout;->onLayout(ZIIII)V

    return-void
.end method

.method public final onMeasure(II)V
    .registers 3

    invoke-super {p0, p1, p2}, Landroid/widget/FrameLayout;->onMeasure(II)V

    return-void
.end method

.method public setCheckable(Z)V
    .registers 2

    return-void
.end method

.method public setChecked(Z)V
    .registers 2

    return-void
.end method

.method public setDividersEnabled(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/google/android/material/navigation/NavigationBarDividerView;->c:Z

    invoke-virtual {p0}, Lcom/google/android/material/navigation/NavigationBarDividerView;->a()V

    return-void
.end method

.method public setEnabled(Z)V
    .registers 2

    return-void
.end method

.method public setExpanded(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/google/android/material/navigation/NavigationBarDividerView;->a:Z

    invoke-virtual {p0}, Lcom/google/android/material/navigation/NavigationBarDividerView;->a()V

    return-void
.end method

.method public setIcon(Landroid/graphics/drawable/Drawable;)V
    .registers 2

    return-void
.end method

.method public setOnlyShowWhenExpanded(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/google/android/material/navigation/NavigationBarDividerView;->b:Z

    invoke-virtual {p0}, Lcom/google/android/material/navigation/NavigationBarDividerView;->a()V

    return-void
.end method

.method public setTitle(Ljava/lang/CharSequence;)V
    .registers 2

    return-void
.end method
