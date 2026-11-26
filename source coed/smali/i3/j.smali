###### Class i3.j (i3.j)
.class public final Li3/j;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/ViewTreeObserver$OnPreDrawListener;


# instance fields
.field public a:Z

.field public final synthetic b:Li3/e;

.field public final synthetic c:Landroid/view/ViewTreeObserver;

.field public final synthetic d:Lzc/i;


# direct methods
.method public constructor <init>(Li3/e;Landroid/view/ViewTreeObserver;Lzc/i;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Li3/j;->b:Li3/e;

    iput-object p2, p0, Li3/j;->c:Landroid/view/ViewTreeObserver;

    iput-object p3, p0, Li3/j;->d:Lzc/i;

    return-void
.end method


# virtual methods
.method public final onPreDraw()Z
    .registers 6

    iget-object v0, p0, Li3/j;->b:Li3/e;

    invoke-static {v0}, Landroidx/appcompat/app/s;->b(Li3/e;)Li3/g;

    move-result-object v1

    const/4 v2, 0x1

    if-eqz v1, :cond_29

    iget-object v3, p0, Li3/j;->c:Landroid/view/ViewTreeObserver;

    invoke-virtual {v3}, Landroid/view/ViewTreeObserver;->isAlive()Z

    move-result v4

    if-eqz v4, :cond_15

    invoke-virtual {v3, p0}, Landroid/view/ViewTreeObserver;->removeOnPreDrawListener(Landroid/view/ViewTreeObserver$OnPreDrawListener;)V

    goto :goto_1e

    :cond_15
    iget-object v0, v0, Li3/e;->a:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/ViewTreeObserver;->removeOnPreDrawListener(Landroid/view/ViewTreeObserver$OnPreDrawListener;)V

    :goto_1e
    iget-boolean v0, p0, Li3/j;->a:Z

    if-nez v0, :cond_29

    iput-boolean v2, p0, Li3/j;->a:Z

    iget-object v0, p0, Li3/j;->d:Lzc/i;

    invoke-virtual {v0, v1}, Lzc/i;->resumeWith(Ljava/lang/Object;)V

    :cond_29
    return v2
.end method
