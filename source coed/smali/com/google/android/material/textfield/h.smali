###### Class com.google.android.material.textfield.h (com.google.android.material.textfield.h)
.class public final Lcom/google/android/material/textfield/h;
.super Lcom/google/android/material/textfield/q;


# virtual methods
.method public final q()V
    .registers 3

    iget-object v0, p0, Lcom/google/android/material/textfield/q;->b:Lcom/google/android/material/textfield/EndCompoundLayout;

    const/4 v1, 0x0

    iput-object v1, v0, Lcom/google/android/material/textfield/EndCompoundLayout;->o:Landroid/view/View$OnLongClickListener;

    iget-object v0, v0, Lcom/google/android/material/textfield/EndCompoundLayout;->g:Lcom/google/android/material/internal/CheckableImageButton;

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    invoke-static {v0, v1}, Lcom/google/android/material/textfield/r;->d(Lcom/google/android/material/internal/CheckableImageButton;Landroid/view/View$OnLongClickListener;)V

    return-void
.end method
