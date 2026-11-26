###### Class qa.d (qa.d)
.class public Lqa/d;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/app/Application$ActivityLifecycleCallbacks;


# instance fields
.field public a:Z

.field public b:Z

.field public c:Lqa/d$a;


# virtual methods
.method public a(Z)V
    .registers 2

    return-void
.end method

.method public b()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public final onActivityCreated(Landroid/app/Activity;Landroid/os/Bundle;)V
    .registers 3

    return-void
.end method

.method public final onActivityDestroyed(Landroid/app/Activity;)V
    .registers 2

    return-void
.end method

.method public final onActivityPaused(Landroid/app/Activity;)V
    .registers 2

    return-void
.end method

.method public final onActivityResumed(Landroid/app/Activity;)V
    .registers 2

    return-void
.end method

.method public final onActivitySaveInstanceState(Landroid/app/Activity;Landroid/os/Bundle;)V
    .registers 3

    return-void
.end method

.method public final onActivityStarted(Landroid/app/Activity;)V
    .registers 3

    iget-boolean p1, p0, Lqa/d;->b:Z

    const/4 v0, 0x1

    if-eq p1, v0, :cond_15

    iput-boolean v0, p0, Lqa/d;->b:Z

    iget-boolean p1, p0, Lqa/d;->a:Z

    if-eqz p1, :cond_15

    invoke-virtual {p0, v0}, Lqa/d;->a(Z)V

    iget-object p1, p0, Lqa/d;->c:Lqa/d$a;

    if-eqz p1, :cond_15

    invoke-interface {p1, v0}, Lqa/d$a;->a(Z)V

    :cond_15
    return-void
.end method

.method public final onActivityStopped(Landroid/app/Activity;)V
    .registers 3

    new-instance p1, Landroid/app/ActivityManager$RunningAppProcessInfo;

    invoke-direct {p1}, Landroid/app/ActivityManager$RunningAppProcessInfo;-><init>()V

    invoke-static {p1}, Landroid/app/ActivityManager;->getMyMemoryState(Landroid/app/ActivityManager$RunningAppProcessInfo;)V

    iget p1, p1, Landroid/app/ActivityManager$RunningAppProcessInfo;->importance:I

    const/16 v0, 0x64

    if-ne p1, v0, :cond_f

    goto :goto_15

    :cond_f
    invoke-virtual {p0}, Lqa/d;->b()Z

    move-result p1

    if-eqz p1, :cond_17

    :goto_15
    const/4 p1, 0x1

    goto :goto_18

    :cond_17
    const/4 p1, 0x0

    :goto_18
    iget-boolean v0, p0, Lqa/d;->b:Z

    if-eq v0, p1, :cond_2c

    iput-boolean p1, p0, Lqa/d;->b:Z

    iget-boolean v0, p0, Lqa/d;->a:Z

    if-eqz v0, :cond_2c

    invoke-virtual {p0, p1}, Lqa/d;->a(Z)V

    iget-object v0, p0, Lqa/d;->c:Lqa/d$a;

    if-eqz v0, :cond_2c

    invoke-interface {v0, p1}, Lqa/d$a;->a(Z)V

    :cond_2c
    return-void
.end method

###### Class qa.d.a (qa.d$a)
.class public interface abstract Lqa/d$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "a"
.end annotation


# virtual methods
.method public abstract a(Z)V
.end method
