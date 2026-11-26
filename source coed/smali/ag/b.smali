###### Class ag.b (ag.b)
.class public final Lag/b;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/app/Application$ActivityLifecycleCallbacks;


# instance fields
.field public final synthetic a:Ljg/f;

.field public final synthetic b:Lag/c;


# direct methods
.method public constructor <init>(Ljg/f;Lag/c;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lag/b;->a:Ljg/f;

    iput-object p2, p0, Lag/b;->b:Lag/c;

    return-void
.end method


# virtual methods
.method public final onActivityCreated(Landroid/app/Activity;Landroid/os/Bundle;)V
    .registers 3

    iget-object p2, p0, Lag/b;->a:Ljg/f;

    invoke-virtual {p2, p1}, Ljg/f;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public final onActivityDestroyed(Landroid/app/Activity;)V
    .registers 2

    return-void
.end method

.method public final onActivityPaused(Landroid/app/Activity;)V
    .registers 3

    iget-object p1, p0, Lag/b;->b:Lag/c;

    iget p1, p1, Lag/c;->a:I

    iget-object v0, p0, Lag/b;->b:Lag/c;

    add-int/lit8 p1, p1, -0x1

    iput p1, v0, Lag/c;->a:I

    iget-object p1, p0, Lag/b;->b:Lag/c;

    const/4 v0, 0x0

    iput-object v0, p1, Lag/c;->b:Ljava/lang/ref/WeakReference;

    return-void
.end method

.method public final onActivityResumed(Landroid/app/Activity;)V
    .registers 4

    iget-object v0, p0, Lag/b;->b:Lag/c;

    iget v0, v0, Lag/c;->a:I

    iget-object v1, p0, Lag/b;->b:Lag/c;

    add-int/lit8 v0, v0, 0x1

    iput v0, v1, Lag/c;->a:I

    iget-object v0, p0, Lag/b;->b:Lag/c;

    new-instance v1, Ljava/lang/ref/WeakReference;

    invoke-direct {v1, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v1, v0, Lag/c;->b:Ljava/lang/ref/WeakReference;

    return-void
.end method

.method public final onActivitySaveInstanceState(Landroid/app/Activity;Landroid/os/Bundle;)V
    .registers 3

    return-void
.end method

.method public final onActivityStarted(Landroid/app/Activity;)V
    .registers 2

    return-void
.end method

.method public final onActivityStopped(Landroid/app/Activity;)V
    .registers 2

    iget-object p1, p0, Lag/b;->b:Lag/c;

    iget p1, p1, Lag/c;->a:I

    if-gtz p1, :cond_8

    sget-object p1, Lag/g0;->c:Lcc/n;

    :cond_8
    return-void
.end method
