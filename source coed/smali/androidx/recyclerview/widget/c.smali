###### Class androidx.recyclerview.widget.c (androidx.recyclerview.widget.c)
.class public final Landroidx/recyclerview/widget/c;
.super Ljava/lang/Object;


# instance fields
.field public final a:Landroidx/recyclerview/widget/b;

.field public b:I

.field public c:I

.field public d:I


# direct methods
.method public constructor <init>(Landroidx/recyclerview/widget/b;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Landroidx/recyclerview/widget/c;->b:I

    const/4 v0, -0x1

    iput v0, p0, Landroidx/recyclerview/widget/c;->c:I

    iput v0, p0, Landroidx/recyclerview/widget/c;->d:I

    iput-object p1, p0, Landroidx/recyclerview/widget/c;->a:Landroidx/recyclerview/widget/b;

    return-void
.end method


# virtual methods
.method public final a()V
    .registers 5

    iget-object v0, p0, Landroidx/recyclerview/widget/c;->a:Landroidx/recyclerview/widget/b;

    iget-object v0, v0, Landroidx/recyclerview/widget/b;->a:Landroidx/recyclerview/widget/RecyclerView$f;

    iget v1, p0, Landroidx/recyclerview/widget/c;->b:I

    if-nez v1, :cond_9

    return-void

    :cond_9
    const/4 v2, 0x1

    if-eq v1, v2, :cond_24

    const/4 v2, 0x2

    if-eq v1, v2, :cond_1c

    const/4 v2, 0x3

    if-eq v1, v2, :cond_13

    goto :goto_2b

    :cond_13
    iget v1, p0, Landroidx/recyclerview/widget/c;->c:I

    iget v2, p0, Landroidx/recyclerview/widget/c;->d:I

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v2, v3}, Landroidx/recyclerview/widget/RecyclerView$f;->notifyItemRangeChanged(IILjava/lang/Object;)V

    goto :goto_2b

    :cond_1c
    iget v1, p0, Landroidx/recyclerview/widget/c;->c:I

    iget v2, p0, Landroidx/recyclerview/widget/c;->d:I

    invoke-virtual {v0, v1, v2}, Landroidx/recyclerview/widget/RecyclerView$f;->notifyItemRangeRemoved(II)V

    goto :goto_2b

    :cond_24
    iget v1, p0, Landroidx/recyclerview/widget/c;->c:I

    iget v2, p0, Landroidx/recyclerview/widget/c;->d:I

    invoke-virtual {v0, v1, v2}, Landroidx/recyclerview/widget/RecyclerView$f;->notifyItemRangeInserted(II)V

    :goto_2b
    const/4 v0, 0x0

    iput v0, p0, Landroidx/recyclerview/widget/c;->b:I

    return-void
.end method

.method public final b(II)V
    .registers 7
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "UnknownNullness"
        }
    .end annotation

    iget v0, p0, Landroidx/recyclerview/widget/c;->b:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_20

    iget v0, p0, Landroidx/recyclerview/widget/c;->c:I

    iget v2, p0, Landroidx/recyclerview/widget/c;->d:I

    add-int/2addr v2, v0

    if-gt p1, v2, :cond_20

    add-int v3, p1, p2

    if-lt v3, v0, :cond_20

    invoke-static {p1, v0}, Ljava/lang/Math;->min(II)I

    move-result p1

    iput p1, p0, Landroidx/recyclerview/widget/c;->c:I

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result p1

    iget p2, p0, Landroidx/recyclerview/widget/c;->c:I

    sub-int/2addr p1, p2

    iput p1, p0, Landroidx/recyclerview/widget/c;->d:I

    return-void

    :cond_20
    invoke-virtual {p0}, Landroidx/recyclerview/widget/c;->a()V

    iput p1, p0, Landroidx/recyclerview/widget/c;->c:I

    iput p2, p0, Landroidx/recyclerview/widget/c;->d:I

    iput v1, p0, Landroidx/recyclerview/widget/c;->b:I

    return-void
.end method

.method public final c(II)V
    .registers 4

    invoke-virtual {p0}, Landroidx/recyclerview/widget/c;->a()V

    iget-object v0, p0, Landroidx/recyclerview/widget/c;->a:Landroidx/recyclerview/widget/b;

    iget-object v0, v0, Landroidx/recyclerview/widget/b;->a:Landroidx/recyclerview/widget/RecyclerView$f;

    invoke-virtual {v0, p1, p2}, Landroidx/recyclerview/widget/RecyclerView$f;->notifyItemMoved(II)V

    return-void
.end method
