###### Class com.google.android.material.datepicker.b0 (com.google.android.material.datepicker.b0)
.class public Lcom/google/android/material/datepicker/b0;
.super Landroidx/recyclerview/widget/LinearLayoutManager;


# virtual methods
.method public final M0(Landroidx/recyclerview/widget/RecyclerView;I)V
    .registers 4

    new-instance v0, Lcom/google/android/material/datepicker/a0;

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-direct {v0, p1}, Landroidx/recyclerview/widget/o;-><init>(Landroid/content/Context;)V

    iput p2, v0, Landroidx/recyclerview/widget/RecyclerView$y;->a:I

    invoke-virtual {p0, v0}, Landroidx/recyclerview/widget/RecyclerView$o;->N0(Landroidx/recyclerview/widget/RecyclerView$y;)V

    return-void
.end method
