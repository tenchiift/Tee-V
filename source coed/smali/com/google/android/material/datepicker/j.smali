###### Class com.google.android.material.datepicker.j (com.google.android.material.datepicker.j)
.class public final Lcom/google/android/material/datepicker/j;
.super Lt0/a;


# instance fields
.field public final synthetic d:Lcom/google/android/material/datepicker/g;


# direct methods
.method public constructor <init>(Lcom/google/android/material/datepicker/g;)V
    .registers 2

    iput-object p1, p0, Lcom/google/android/material/datepicker/j;->d:Lcom/google/android/material/datepicker/g;

    invoke-direct {p0}, Lt0/a;-><init>()V

    return-void
.end method


# virtual methods
.method public final d(Landroid/view/View;Lu0/b;)V
    .registers 5

    iget-object v0, p0, Lt0/a;->a:Landroid/view/View$AccessibilityDelegate;

    iget-object v1, p2, Lu0/b;->a:Landroid/view/accessibility/AccessibilityNodeInfo;

    invoke-virtual {v0, p1, v1}, Landroid/view/View$AccessibilityDelegate;->onInitializeAccessibilityNodeInfo(Landroid/view/View;Landroid/view/accessibility/AccessibilityNodeInfo;)V

    iget-object p1, p0, Lcom/google/android/material/datepicker/j;->d:Lcom/google/android/material/datepicker/g;

    iget-object v0, p1, Lcom/google/android/material/datepicker/g;->i0:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-nez v0, :cond_1d

    const v0, 0x7f13038c

    invoke-virtual {p1}, Landroidx/fragment/app/c;->m()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p1

    goto :goto_28

    :cond_1d
    const v0, 0x7f13038a

    invoke-virtual {p1}, Landroidx/fragment/app/c;->m()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p1

    :goto_28
    new-instance v0, Lu0/b$a;

    const/16 v1, 0x10

    invoke-direct {v0, v1, p1}, Lu0/b$a;-><init>(ILjava/lang/String;)V

    invoke-virtual {p2, v0}, Lu0/b;->b(Lu0/b$a;)V

    return-void
.end method
