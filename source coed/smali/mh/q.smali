###### Class mh.q (mh.q)
.class public final Lmh/q;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnLayoutChangeListener;


# instance fields
.field public final synthetic a:Lmh/p;


# direct methods
.method public constructor <init>(Lmh/p;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmh/q;->a:Lmh/p;

    return-void
.end method


# virtual methods
.method public final onLayoutChange(Landroid/view/View;IIIIIIII)V
    .registers 10

    invoke-virtual {p1, p0}, Landroid/view/View;->removeOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result p2

    iget-object p3, p0, Lmh/q;->a:Lmh/p;

    iget p3, p3, Lmh/p;->g:I

    div-int/2addr p2, p3

    const/4 p3, 0x1

    invoke-static {p3, p2}, Ljava/lang/Math;->max(II)I

    move-result p2

    check-cast p1, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;

    invoke-virtual {p1, p2}, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->setSpanCount(I)V

    return-void
.end method
