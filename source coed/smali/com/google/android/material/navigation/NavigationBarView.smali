###### Class com.google.android.material.navigation.NavigationBarView (com.google.android.material.navigation.NavigationBarView)
.class public abstract Lcom/google/android/material/navigation/NavigationBarView;
.super Landroid/widget/FrameLayout;


# direct methods
.method private getMenuInflater()Landroid/view/MenuInflater;
    .registers 2

    const/4 v0, 0x0

    return-object v0
.end method

.method private setMeasureBottomPaddingFromLabelBaseline(Z)V
    .registers 2

    const/4 p1, 0x0

    throw p1
.end method


# virtual methods
.method public getActiveIndicatorLabelPadding()I
    .registers 2

    const/4 v0, 0x0

    throw v0
.end method

.method public getCollapsedMaxItemCount()I
    .registers 2

    invoke-virtual {p0}, Lcom/google/android/material/navigation/NavigationBarView;->getMaxItemCount()I

    move-result v0

    return v0
.end method

.method public getHorizontalItemTextAppearanceActive()I
    .registers 2

    const/4 v0, 0x0

    throw v0
.end method

.method public getHorizontalItemTextAppearanceInactive()I
    .registers 2

    const/4 v0, 0x0

    throw v0
.end method

.method public getIconLabelHorizontalSpacing()I
    .registers 2

    const/4 v0, 0x0

    throw v0
.end method

.method public getItemActiveIndicatorColor()Landroid/content/res/ColorStateList;
    .registers 2

    const/4 v0, 0x0

    throw v0
.end method

.method public getItemActiveIndicatorExpandedHeight()I
    .registers 2

    const/4 v0, 0x0

    throw v0
.end method

.method public getItemActiveIndicatorExpandedMarginHorizontal()I
    .registers 2

    const/4 v0, 0x0

    throw v0
.end method

.method public getItemActiveIndicatorExpandedWidth()I
    .registers 2

    const/4 v0, 0x0

    throw v0
.end method

.method public getItemActiveIndicatorHeight()I
    .registers 2

    const/4 v0, 0x0

    throw v0
.end method

.method public getItemActiveIndicatorMarginHorizontal()I
    .registers 2

    const/4 v0, 0x0

    throw v0
.end method

.method public getItemActiveIndicatorShapeAppearance()Ll9/k;
    .registers 2

    const/4 v0, 0x0

    throw v0
.end method

.method public getItemActiveIndicatorWidth()I
    .registers 2

    const/4 v0, 0x0

    throw v0
.end method

.method public getItemBackground()Landroid/graphics/drawable/Drawable;
    .registers 2

    const/4 v0, 0x0

    throw v0
.end method

.method public getItemBackgroundResource()I
    .registers 2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    const/4 v0, 0x0

    throw v0
.end method

.method public getItemGravity()I
    .registers 2

    const/4 v0, 0x0

    throw v0
.end method

.method public getItemIconGravity()I
    .registers 2

    const/4 v0, 0x0

    throw v0
.end method

.method public getItemIconSize()I
    .registers 2

    const/4 v0, 0x0

    throw v0
.end method

.method public getItemIconTintList()Landroid/content/res/ColorStateList;
    .registers 2

    const/4 v0, 0x0

    throw v0
.end method

.method public getItemPaddingBottom()I
    .registers 2

    const/4 v0, 0x0

    throw v0
.end method

.method public getItemPaddingTop()I
    .registers 2

    const/4 v0, 0x0

    throw v0
.end method

.method public getItemRippleColor()Landroid/content/res/ColorStateList;
    .registers 2

    const/4 v0, 0x0

    throw v0
.end method

.method public getItemTextAppearanceActive()I
    .registers 2

    const/4 v0, 0x0

    throw v0
.end method

.method public getItemTextAppearanceInactive()I
    .registers 2

    const/4 v0, 0x0

    throw v0
.end method

.method public getItemTextColor()Landroid/content/res/ColorStateList;
    .registers 2

    const/4 v0, 0x0

    throw v0
.end method

.method public getLabelVisibilityMode()I
    .registers 2

    const/4 v0, 0x0

    throw v0
.end method

.method public abstract getMaxItemCount()I
.end method

.method public getMenu()Landroid/view/Menu;
    .registers 2

    const/4 v0, 0x0

    return-object v0
.end method

.method public getMenuView()Landroidx/appcompat/view/menu/n;
    .registers 2

    const/4 v0, 0x0

    return-object v0
.end method

.method public getMenuViewGroup()Landroid/view/ViewGroup;
    .registers 2

    const/4 v0, 0x0

    return-object v0
.end method

.method public getPresenter()Lg9/e;
    .registers 2

    const/4 v0, 0x0

    return-object v0
.end method

.method public getScaleLabelTextWithFont()Z
    .registers 2

    const/4 v0, 0x0

    throw v0
.end method

.method public getSelectedItemId()I
    .registers 2

    const/4 v0, 0x0

    throw v0
.end method

.method public final onAttachedToWindow()V
    .registers 1

    invoke-super {p0}, Landroid/widget/FrameLayout;->onAttachedToWindow()V

    invoke-static {p0}, La4/b;->p(Landroid/view/ViewGroup;)V

    return-void
.end method

.method public final onRestoreInstanceState(Landroid/os/Parcelable;)V
    .registers 3

    instance-of v0, p1, Lcom/google/android/material/navigation/NavigationBarView$SavedState;

    if-nez v0, :cond_8

    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->onRestoreInstanceState(Landroid/os/Parcelable;)V

    return-void

    :cond_8
    check-cast p1, Lcom/google/android/material/navigation/NavigationBarView$SavedState;

    iget-object p1, p1, Landroidx/customview/view/AbsSavedState;->a:Landroid/os/Parcelable;

    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->onRestoreInstanceState(Landroid/os/Parcelable;)V

    const/4 p1, 0x0

    throw p1
.end method

.method public final onSaveInstanceState()Landroid/os/Parcelable;
    .registers 3

    invoke-super {p0}, Landroid/widget/FrameLayout;->onSaveInstanceState()Landroid/os/Parcelable;

    move-result-object v0

    new-instance v1, Lcom/google/android/material/navigation/NavigationBarView$SavedState;

    invoke-direct {v1, v0}, Landroidx/customview/view/AbsSavedState;-><init>(Landroid/os/Parcelable;)V

    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    iput-object v0, v1, Lcom/google/android/material/navigation/NavigationBarView$SavedState;->c:Landroid/os/Bundle;

    const/4 v0, 0x0

    throw v0
.end method

.method public setActiveIndicatorLabelPadding(I)V
    .registers 2

    const/4 p1, 0x0

    throw p1
.end method

.method public setElevation(F)V
    .registers 2

    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->setElevation(F)V

    invoke-static {p0, p1}, La4/b;->n(Landroid/view/ViewGroup;F)V

    return-void
.end method

.method public setHorizontalItemTextAppearanceActive(I)V
    .registers 2

    const/4 p1, 0x0

    throw p1
.end method

.method public setHorizontalItemTextAppearanceInactive(I)V
    .registers 2

    const/4 p1, 0x0

    throw p1
.end method

.method public setIconLabelHorizontalSpacing(I)V
    .registers 2

    const/4 p1, 0x0

    throw p1
.end method

.method public setItemActiveIndicatorColor(Landroid/content/res/ColorStateList;)V
    .registers 2

    const/4 p1, 0x0

    throw p1
.end method

.method public setItemActiveIndicatorEnabled(Z)V
    .registers 2

    const/4 p1, 0x0

    throw p1
.end method

.method public setItemActiveIndicatorExpandedHeight(I)V
    .registers 2

    const/4 p1, 0x0

    throw p1
.end method

.method public setItemActiveIndicatorExpandedMarginHorizontal(I)V
    .registers 2

    const/4 p1, 0x0

    throw p1
.end method

.method public setItemActiveIndicatorExpandedWidth(I)V
    .registers 2

    const/4 p1, 0x0

    throw p1
.end method

.method public setItemActiveIndicatorHeight(I)V
    .registers 2

    const/4 p1, 0x0

    throw p1
.end method

.method public setItemActiveIndicatorMarginHorizontal(I)V
    .registers 2

    const/4 p1, 0x0

    throw p1
.end method

.method public setItemActiveIndicatorShapeAppearance(Ll9/k;)V
    .registers 2

    const/4 p1, 0x0

    throw p1
.end method

.method public setItemActiveIndicatorWidth(I)V
    .registers 2

    const/4 p1, 0x0

    throw p1
.end method

.method public setItemBackground(Landroid/graphics/drawable/Drawable;)V
    .registers 2

    const/4 p1, 0x0

    throw p1
.end method

.method public setItemBackgroundResource(I)V
    .registers 2

    const/4 p1, 0x0

    throw p1
.end method

.method public setItemGravity(I)V
    .registers 2

    const/4 p1, 0x0

    throw p1
.end method

.method public setItemIconGravity(I)V
    .registers 2

    const/4 p1, 0x0

    throw p1
.end method

.method public setItemIconSize(I)V
    .registers 2

    const/4 p1, 0x0

    throw p1
.end method

.method public setItemIconSizeRes(I)V
    .registers 3

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/google/android/material/navigation/NavigationBarView;->setItemIconSize(I)V

    return-void
.end method

.method public setItemIconTintList(Landroid/content/res/ColorStateList;)V
    .registers 2

    const/4 p1, 0x0

    throw p1
.end method

.method public setItemPaddingBottom(I)V
    .registers 2

    const/4 p1, 0x0

    throw p1
.end method

.method public setItemPaddingTop(I)V
    .registers 2

    const/4 p1, 0x0

    throw p1
.end method

.method public setItemRippleColor(Landroid/content/res/ColorStateList;)V
    .registers 2

    const/4 p1, 0x0

    throw p1
.end method

.method public setItemTextAppearanceActive(I)V
    .registers 2

    const/4 p1, 0x0

    throw p1
.end method

.method public setItemTextAppearanceActiveBoldEnabled(Z)V
    .registers 2

    const/4 p1, 0x0

    throw p1
.end method

.method public setItemTextAppearanceInactive(I)V
    .registers 2

    const/4 p1, 0x0

    throw p1
.end method

.method public setItemTextColor(Landroid/content/res/ColorStateList;)V
    .registers 2

    const/4 p1, 0x0

    throw p1
.end method

.method public setLabelFontScalingEnabled(Z)V
    .registers 2

    const/4 p1, 0x0

    throw p1
.end method

.method public setLabelMaxLines(I)V
    .registers 2

    const/4 p1, 0x0

    throw p1
.end method

.method public setLabelVisibilityMode(I)V
    .registers 2

    const/4 p1, 0x0

    throw p1
.end method

.method public setOnItemReselectedListener(Lcom/google/android/material/navigation/NavigationBarView$a;)V
    .registers 2

    return-void
.end method

.method public setOnItemSelectedListener(Lcom/google/android/material/navigation/NavigationBarView$b;)V
    .registers 2

    return-void
.end method

.method public setSelectedItemId(I)V
    .registers 2

    const/4 p1, 0x0

    throw p1
.end method

###### Class com.google.android.material.navigation.NavigationBarView.SavedState (com.google.android.material.navigation.NavigationBarView$SavedState)
.class Lcom/google/android/material/navigation/NavigationBarView$SavedState;
.super Landroidx/customview/view/AbsSavedState;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "SavedState"
.end annotation


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lcom/google/android/material/navigation/NavigationBarView$SavedState;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field public c:Landroid/os/Bundle;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lcom/google/android/material/navigation/NavigationBarView$SavedState$a;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/google/android/material/navigation/NavigationBarView$SavedState;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>(Landroid/os/Parcel;Ljava/lang/ClassLoader;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Landroidx/customview/view/AbsSavedState;-><init>(Landroid/os/Parcel;Ljava/lang/ClassLoader;)V

    if-nez p2, :cond_d

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object p2

    :cond_d
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->readBundle(Ljava/lang/ClassLoader;)Landroid/os/Bundle;

    move-result-object p1

    iput-object p1, p0, Lcom/google/android/material/navigation/NavigationBarView$SavedState;->c:Landroid/os/Bundle;

    return-void
.end method


# virtual methods
.method public final writeToParcel(Landroid/os/Parcel;I)V
    .registers 3

    invoke-super {p0, p1, p2}, Landroidx/customview/view/AbsSavedState;->writeToParcel(Landroid/os/Parcel;I)V

    iget-object p2, p0, Lcom/google/android/material/navigation/NavigationBarView$SavedState;->c:Landroid/os/Bundle;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeBundle(Landroid/os/Bundle;)V

    return-void
.end method

###### Class com.google.android.material.navigation.NavigationBarView.SavedState.a (com.google.android.material.navigation.NavigationBarView$SavedState$a)
.class public final Lcom/google/android/material/navigation/NavigationBarView$SavedState$a;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/os/Parcelable$ClassLoaderCreator;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/os/Parcelable$ClassLoaderCreator<",
        "Lcom/google/android/material/navigation/NavigationBarView$SavedState;",
        ">;"
    }
.end annotation


# virtual methods
.method public final createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .registers 4

    new-instance v0, Lcom/google/android/material/navigation/NavigationBarView$SavedState;

    const/4 v1, 0x0

    invoke-direct {v0, p1, v1}, Lcom/google/android/material/navigation/NavigationBarView$SavedState;-><init>(Landroid/os/Parcel;Ljava/lang/ClassLoader;)V

    return-object v0
.end method

.method public final createFromParcel(Landroid/os/Parcel;Ljava/lang/ClassLoader;)Ljava/lang/Object;
    .registers 4

    new-instance v0, Lcom/google/android/material/navigation/NavigationBarView$SavedState;

    invoke-direct {v0, p1, p2}, Lcom/google/android/material/navigation/NavigationBarView$SavedState;-><init>(Landroid/os/Parcel;Ljava/lang/ClassLoader;)V

    return-object v0
.end method

.method public final newArray(I)[Ljava/lang/Object;
    .registers 2

    new-array p1, p1, [Lcom/google/android/material/navigation/NavigationBarView$SavedState;

    return-object p1
.end method

###### Class com.google.android.material.navigation.NavigationBarView.a (com.google.android.material.navigation.NavigationBarView$a)
.class public interface abstract Lcom/google/android/material/navigation/NavigationBarView$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "a"
.end annotation

###### Class com.google.android.material.navigation.NavigationBarView.b (com.google.android.material.navigation.NavigationBarView$b)
.class public interface abstract Lcom/google/android/material/navigation/NavigationBarView$b;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "b"
.end annotation
