###### Class mh.h (mh.h)
.class public final Lmh/h;
.super Landroidx/recyclerview/widget/RecyclerView$t;


# instance fields
.field public final synthetic a:Lkotlin/jvm/internal/w;

.field public final synthetic b:Lkotlin/jvm/internal/y;

.field public final synthetic c:Lmh/p;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lmh/p<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lkotlin/jvm/internal/w;Lkotlin/jvm/internal/y;Lmh/p;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/jvm/internal/w;",
            "Lkotlin/jvm/internal/y;",
            "Lmh/p<",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lmh/h;->a:Lkotlin/jvm/internal/w;

    iput-object p2, p0, Lmh/h;->b:Lkotlin/jvm/internal/y;

    iput-object p3, p0, Lmh/h;->c:Lmh/p;

    invoke-direct {p0}, Landroidx/recyclerview/widget/RecyclerView$t;-><init>()V

    return-void
.end method


# virtual methods
.method public final a(I)V
    .registers 5

    const/4 v0, 0x0

    iget-object v1, p0, Lmh/h;->a:Lkotlin/jvm/internal/w;

    if-eqz p1, :cond_1e

    const/4 v2, 0x1

    if-eq p1, v2, :cond_9

    goto :goto_1d

    :cond_9
    iget-object p1, p0, Lmh/h;->c:Lmh/p;

    iget-object p1, p1, Lmh/p;->j:Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;

    invoke-virtual {p1}, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->y0()Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;

    move-result-object p1

    iget-object p1, p1, Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;->q:Lab/c;

    iget-boolean p1, p1, Lab/c;->k:Z

    if-eqz p1, :cond_1d

    iput-boolean v2, v1, Lkotlin/jvm/internal/w;->a:Z

    iget-object p1, p0, Lmh/h;->b:Lkotlin/jvm/internal/y;

    iput v0, p1, Lkotlin/jvm/internal/y;->a:I

    :cond_1d
    :goto_1d
    return-void

    :cond_1e
    iput-boolean v0, v1, Lkotlin/jvm/internal/w;->a:Z

    return-void
.end method

.method public final b(Landroidx/recyclerview/widget/RecyclerView;II)V
    .registers 6

    iget-object p1, p0, Lmh/h;->a:Lkotlin/jvm/internal/w;

    iget-boolean v0, p1, Lkotlin/jvm/internal/w;->a:Z

    if-eqz v0, :cond_2a

    iget-object v0, p0, Lmh/h;->b:Lkotlin/jvm/internal/y;

    iget v1, v0, Lkotlin/jvm/internal/y;->a:I

    invoke-static {p2}, Ljava/lang/Math;->abs(I)I

    move-result p2

    invoke-static {p3}, Ljava/lang/Math;->abs(I)I

    move-result p3

    add-int/2addr p3, p2

    add-int/2addr p3, v1

    iput p3, v0, Lkotlin/jvm/internal/y;->a:I

    sget-boolean p2, Lvh/m1;->a:Z

    const/16 p2, 0xa

    invoke-static {p2}, Lvh/m1;->m(I)I

    move-result p2

    if-le p3, p2, :cond_2a

    const/4 p2, 0x0

    iput-boolean p2, p1, Lkotlin/jvm/internal/w;->a:Z

    iget-object p1, p0, Lmh/h;->c:Lmh/p;

    iget-object p1, p1, Lmh/p;->j:Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;

    invoke-virtual {p1, p2}, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->setScrollEnabled(Z)V

    :cond_2a
    return-void
.end method
