###### Class com.google.android.material.datepicker.n (com.google.android.material.datepicker.n)
.class public final Lcom/google/android/material/datepicker/n;
.super Lt0/a;


# virtual methods
.method public final d(Landroid/view/View;Lu0/b;)V
    .registers 5

    iget-object v0, p0, Lt0/a;->a:Landroid/view/View$AccessibilityDelegate;

    iget-object v1, p2, Lu0/b;->a:Landroid/view/accessibility/AccessibilityNodeInfo;

    invoke-virtual {v0, p1, v1}, Landroid/view/View$AccessibilityDelegate;->onInitializeAccessibilityNodeInfo(Landroid/view/View;Landroid/view/accessibility/AccessibilityNodeInfo;)V

    const/4 p1, 0x0

    invoke-virtual {p2, p1}, Lu0/b;->k(Lu0/b$f;)V

    return-void
.end method
