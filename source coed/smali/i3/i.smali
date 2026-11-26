###### Class i3.i (i3.i)
.class public final Li3/i;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/l;


# instance fields
.field public final synthetic a:Li3/e;

.field public final synthetic b:Landroid/view/ViewTreeObserver;

.field public final synthetic c:Li3/j;


# direct methods
.method public constructor <init>(Li3/e;Landroid/view/ViewTreeObserver;Li3/j;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Li3/i;->a:Li3/e;

    iput-object p2, p0, Li3/i;->b:Landroid/view/ViewTreeObserver;

    iput-object p3, p0, Li3/i;->c:Li3/j;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    check-cast p1, Ljava/lang/Throwable;

    iget-object p1, p0, Li3/i;->b:Landroid/view/ViewTreeObserver;

    invoke-virtual {p1}, Landroid/view/ViewTreeObserver;->isAlive()Z

    move-result v0

    iget-object v1, p0, Li3/i;->c:Li3/j;

    if-eqz v0, :cond_10

    invoke-virtual {p1, v1}, Landroid/view/ViewTreeObserver;->removeOnPreDrawListener(Landroid/view/ViewTreeObserver$OnPreDrawListener;)V

    goto :goto_1b

    :cond_10
    iget-object p1, p0, Li3/i;->a:Li3/e;

    iget-object p1, p1, Li3/e;->a:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/view/ViewTreeObserver;->removeOnPreDrawListener(Landroid/view/ViewTreeObserver$OnPreDrawListener;)V

    :goto_1b
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1
.end method
