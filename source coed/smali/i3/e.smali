###### Class i3.e (i3.e)
.class public final Li3/e;
.super Ljava/lang/Object;

# interfaces
.implements Li3/k;


# instance fields
.field public final a:Landroid/view/View;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TT;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/view/View;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Li3/e;->a:Landroid/view/View;

    return-void
.end method


# virtual methods
.method public final a(Ly2/i;)Ljava/lang/Object;
    .registers 5

    invoke-static {p0}, Landroidx/appcompat/app/s;->b(Li3/e;)Li3/g;

    move-result-object v0

    if-eqz v0, :cond_7

    return-object v0

    :cond_7
    new-instance v0, Lzc/i;

    invoke-static {p1}, Landroidx/appcompat/widget/i;->n(Lgc/d;)Lgc/d;

    move-result-object p1

    const/4 v1, 0x1

    invoke-direct {v0, v1, p1}, Lzc/i;-><init>(ILgc/d;)V

    invoke-virtual {v0}, Lzc/i;->s()V

    iget-object p1, p0, Li3/e;->a:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object p1

    new-instance v1, Li3/j;

    invoke-direct {v1, p0, p1, v0}, Li3/j;-><init>(Li3/e;Landroid/view/ViewTreeObserver;Lzc/i;)V

    invoke-virtual {p1, v1}, Landroid/view/ViewTreeObserver;->addOnPreDrawListener(Landroid/view/ViewTreeObserver$OnPreDrawListener;)V

    new-instance v2, Li3/i;

    invoke-direct {v2, p0, p1, v1}, Li3/i;-><init>(Li3/e;Landroid/view/ViewTreeObserver;Li3/j;)V

    invoke-virtual {v0, v2}, Lzc/i;->u(Lpc/l;)V

    invoke-virtual {v0}, Lzc/i;->r()Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final equals(Ljava/lang/Object;)Z
    .registers 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Li3/e;

    if-eqz v1, :cond_15

    check-cast p1, Li3/e;

    iget-object p1, p1, Li3/e;->a:Landroid/view/View;

    iget-object v1, p0, Li3/e;->a:Landroid/view/View;

    invoke-static {v1, p1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_15

    return v0

    :cond_15
    const/4 p1, 0x0

    return p1
.end method

.method public final getView()Landroid/view/View;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    iget-object v0, p0, Li3/e;->a:Landroid/view/View;

    return-object v0
.end method

.method public final hashCode()I
    .registers 2

    iget-object v0, p0, Li3/e;->a:Landroid/view/View;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    add-int/lit16 v0, v0, 0x4cf

    return v0
.end method
