###### Class s8.d (s8.d)
.class public final Ls8/d;
.super Lt0/t0$b;


# instance fields
.field public final b:Landroid/view/View;

.field public c:I

.field public d:I

.field public final e:[I


# direct methods
.method public constructor <init>(Landroid/view/View;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x2

    new-array v0, v0, [I

    iput-object v0, p0, Ls8/d;->e:[I

    iput-object p1, p0, Ls8/d;->b:Landroid/view/View;

    return-void
.end method


# virtual methods
.method public final a(Lt0/t0;)V
    .registers 3

    iget-object p1, p0, Ls8/d;->b:Landroid/view/View;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/View;->setTranslationY(F)V

    return-void
.end method

.method public final b(Lt0/t0;)V
    .registers 3

    iget-object p1, p0, Ls8/d;->b:Landroid/view/View;

    iget-object v0, p0, Ls8/d;->e:[I

    invoke-virtual {p1, v0}, Landroid/view/View;->getLocationOnScreen([I)V

    const/4 p1, 0x1

    aget p1, v0, p1

    iput p1, p0, Ls8/d;->c:I

    return-void
.end method

.method public final c(Lt0/x0;Ljava/util/List;)Lt0/x0;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lt0/x0;",
            "Ljava/util/List<",
            "Lt0/t0;",
            ">;)",
            "Lt0/x0;"
        }
    .end annotation

    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_4
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2d

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lt0/t0;

    iget-object v1, v0, Lt0/t0;->a:Lt0/t0$e;

    invoke-virtual {v1}, Lt0/t0$e;->d()I

    move-result v1

    and-int/lit8 v1, v1, 0x8

    if-eqz v1, :cond_4

    iget p2, p0, Ls8/d;->d:I

    iget-object v0, v0, Lt0/t0;->a:Lt0/t0$e;

    invoke-virtual {v0}, Lt0/t0$e;->c()F

    move-result v0

    const/4 v1, 0x0

    invoke-static {p2, v0, v1}, Lo8/a;->c(IFI)I

    move-result p2

    int-to-float p2, p2

    iget-object v0, p0, Ls8/d;->b:Landroid/view/View;

    invoke-virtual {v0, p2}, Landroid/view/View;->setTranslationY(F)V

    :cond_2d
    return-object p1
.end method

.method public final d(Lt0/t0;Lt0/t0$a;)Lt0/t0$a;
    .registers 5

    iget-object p1, p0, Ls8/d;->b:Landroid/view/View;

    iget-object v0, p0, Ls8/d;->e:[I

    invoke-virtual {p1, v0}, Landroid/view/View;->getLocationOnScreen([I)V

    const/4 v1, 0x1

    aget v0, v0, v1

    iget v1, p0, Ls8/d;->c:I

    sub-int/2addr v1, v0

    iput v1, p0, Ls8/d;->d:I

    int-to-float v0, v1

    invoke-virtual {p1, v0}, Landroid/view/View;->setTranslationY(F)V

    return-object p2
.end method
