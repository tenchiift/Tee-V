###### Class com.google.android.material.internal.VisibilityAwareImageButton (com.google.android.material.internal.VisibilityAwareImageButton)
.class public Lcom/google/android/material/internal/VisibilityAwareImageButton;
.super Landroid/widget/ImageButton;


# instance fields
.field public a:I


# virtual methods
.method public final getUserSetVisibility()I
    .registers 2

    iget v0, p0, Lcom/google/android/material/internal/VisibilityAwareImageButton;->a:I

    return v0
.end method

.method public setVisibility(I)V
    .registers 2

    invoke-super {p0, p1}, Landroid/widget/ImageButton;->setVisibility(I)V

    iput p1, p0, Lcom/google/android/material/internal/VisibilityAwareImageButton;->a:I

    return-void
.end method
