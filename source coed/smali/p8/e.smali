###### Class p8.e (p8.e)
.class public Lp8/e;
.super Landroidx/coordinatorlayout/widget/CoordinatorLayout$c;


# instance fields
.field public a:Lp8/f;

.field public b:I


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Landroidx/coordinatorlayout/widget/CoordinatorLayout$c;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Lp8/e;->b:I

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Landroidx/coordinatorlayout/widget/CoordinatorLayout$c;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p1, 0x0

    iput p1, p0, Lp8/e;->b:I

    return-void
.end method


# virtual methods
.method public h(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Landroid/view/View;I)Z
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/coordinatorlayout/widget/CoordinatorLayout;",
            "TV;I)Z"
        }
    .end annotation

    invoke-virtual {p0, p1, p2, p3}, Lp8/e;->u(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Landroid/view/View;I)V

    iget-object p1, p0, Lp8/e;->a:Lp8/f;

    if-nez p1, :cond_e

    new-instance p1, Lp8/f;

    invoke-direct {p1, p2}, Lp8/f;-><init>(Landroid/view/View;)V

    iput-object p1, p0, Lp8/e;->a:Lp8/f;

    :cond_e
    iget-object p1, p0, Lp8/e;->a:Lp8/f;

    iget-object p2, p1, Lp8/f;->a:Landroid/view/View;

    invoke-virtual {p2}, Landroid/view/View;->getTop()I

    move-result p3

    iput p3, p1, Lp8/f;->b:I

    invoke-virtual {p2}, Landroid/view/View;->getLeft()I

    move-result p2

    iput p2, p1, Lp8/f;->c:I

    iget-object p1, p0, Lp8/e;->a:Lp8/f;

    invoke-virtual {p1}, Lp8/f;->a()V

    iget p1, p0, Lp8/e;->b:I

    if-eqz p1, :cond_2f

    iget-object p2, p0, Lp8/e;->a:Lp8/f;

    invoke-virtual {p2, p1}, Lp8/f;->b(I)Z

    const/4 p1, 0x0

    iput p1, p0, Lp8/e;->b:I

    :cond_2f
    const/4 p1, 0x1

    return p1
.end method

.method public final s()I
    .registers 2

    iget-object v0, p0, Lp8/e;->a:Lp8/f;

    if-eqz v0, :cond_7

    iget v0, v0, Lp8/f;->d:I

    return v0

    :cond_7
    const/4 v0, 0x0

    return v0
.end method

.method public t()I
    .registers 2

    invoke-virtual {p0}, Lp8/e;->s()I

    move-result v0

    return v0
.end method

.method public u(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Landroid/view/View;I)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/coordinatorlayout/widget/CoordinatorLayout;",
            "TV;I)V"
        }
    .end annotation

    invoke-virtual {p1, p3, p2}, Landroidx/coordinatorlayout/widget/CoordinatorLayout;->q(ILandroid/view/View;)V

    return-void
.end method
