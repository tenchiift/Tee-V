###### Class rh.l (rh.l)
.class public final Lrh/l;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Ljava/lang/ref/WeakReference;

.field public final synthetic b:Landroid/widget/FrameLayout;

.field public final synthetic c:Landroid/widget/FrameLayout$LayoutParams;

.field public final synthetic d:Landroid/view/View;

.field public final synthetic e:Landroid/view/ViewGroup$LayoutParams;


# direct methods
.method public constructor <init>(Ljava/lang/ref/WeakReference;Landroid/widget/FrameLayout;Landroid/widget/FrameLayout$LayoutParams;Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lrh/l;->a:Ljava/lang/ref/WeakReference;

    iput-object p2, p0, Lrh/l;->b:Landroid/widget/FrameLayout;

    iput-object p3, p0, Lrh/l;->c:Landroid/widget/FrameLayout$LayoutParams;

    iput-object p4, p0, Lrh/l;->d:Landroid/view/View;

    iput-object p5, p0, Lrh/l;->e:Landroid/view/ViewGroup$LayoutParams;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    iget-object v0, p0, Lrh/l;->d:Landroid/view/View;

    :try_start_2
    iget-object v1, p0, Lrh/l;->a:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    if-nez v1, :cond_d

    goto :goto_13

    :cond_d
    invoke-virtual {v1}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v1

    if-nez v1, :cond_14

    :goto_13
    return-void

    :cond_14
    iget-object v1, p0, Lrh/l;->b:Landroid/widget/FrameLayout;

    iget-object v2, p0, Lrh/l;->c:Landroid/widget/FrameLayout$LayoutParams;

    invoke-virtual {v1, v2}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v1, p0, Lrh/l;->e:Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {v0, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v0}, Landroid/view/View;->invalidate()V
    :try_end_23
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_23} :catch_24

    return-void

    :catch_24
    move-exception v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method
