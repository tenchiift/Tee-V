###### Class com.google.android.material.datepicker.l (com.google.android.material.datepicker.l)
.class public final Lcom/google/android/material/datepicker/l;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic a:Lcom/google/android/material/datepicker/g;


# direct methods
.method public constructor <init>(Lcom/google/android/material/datepicker/g;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/google/android/material/datepicker/l;->a:Lcom/google/android/material/datepicker/g;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 5

    iget-object p1, p0, Lcom/google/android/material/datepicker/l;->a:Lcom/google/android/material/datepicker/g;

    iget-object v0, p1, Lcom/google/android/material/datepicker/g;->b0:Lcom/google/android/material/datepicker/g$d;

    sget-object v1, Lcom/google/android/material/datepicker/g$d;->a:Lcom/google/android/material/datepicker/g$d;

    sget-object v2, Lcom/google/android/material/datepicker/g$d;->b:Lcom/google/android/material/datepicker/g$d;

    if-ne v0, v2, :cond_1e

    invoke-virtual {p1, v1}, Lcom/google/android/material/datepicker/g;->R(Lcom/google/android/material/datepicker/g$d;)V

    iget-object v0, p1, Lcom/google/android/material/datepicker/g;->e0:Landroidx/recyclerview/widget/RecyclerView;

    const v1, 0x7f13038d

    invoke-virtual {p1}, Landroidx/fragment/app/c;->m()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/view/View;->announceForAccessibility(Ljava/lang/CharSequence;)V

    return-void

    :cond_1e
    if-ne v0, v1, :cond_33

    invoke-virtual {p1, v2}, Lcom/google/android/material/datepicker/g;->R(Lcom/google/android/material/datepicker/g$d;)V

    iget-object v0, p1, Lcom/google/android/material/datepicker/g;->d0:Landroidx/recyclerview/widget/RecyclerView;

    const v1, 0x7f13038e

    invoke-virtual {p1}, Landroidx/fragment/app/c;->m()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/view/View;->announceForAccessibility(Ljava/lang/CharSequence;)V

    :cond_33
    return-void
.end method
