###### Class ze.j (ze.j)
.class public final Lze/j;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/app/Application$ActivityLifecycleCallbacks;


# instance fields
.field public final a:Lqf/b;

.field public b:I


# direct methods
.method public constructor <init>(Lqf/b;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lze/j;->a:Lqf/b;

    return-void
.end method


# virtual methods
.method public final onActivityCreated(Landroid/app/Activity;Landroid/os/Bundle;)V
    .registers 3

    return-void
.end method

.method public final onActivityDestroyed(Landroid/app/Activity;)V
    .registers 2

    return-void
.end method

.method public final onActivityPaused(Landroid/app/Activity;)V
    .registers 3

    iget p1, p0, Lze/j;->b:I

    const/4 v0, 0x1

    sub-int/2addr p1, v0

    iput p1, p0, Lze/j;->b:I

    if-nez p1, :cond_d

    iget-object p1, p0, Lze/j;->a:Lqf/b;

    invoke-virtual {p1, v0}, Lqf/b;->e(Z)V

    :cond_d
    return-void
.end method

.method public final onActivityResumed(Landroid/app/Activity;)V
    .registers 3

    iget p1, p0, Lze/j;->b:I

    if-nez p1, :cond_a

    iget-object p1, p0, Lze/j;->a:Lqf/b;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lqf/b;->e(Z)V

    :cond_a
    iget p1, p0, Lze/j;->b:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lze/j;->b:I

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

    return-void
.end method
