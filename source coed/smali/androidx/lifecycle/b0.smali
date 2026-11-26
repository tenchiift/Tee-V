###### Class androidx.lifecycle.b0 (androidx.lifecycle.b0)
.class public final Landroidx/lifecycle/b0;
.super Landroidx/lifecycle/f;


# instance fields
.field final synthetic this$0:Landroidx/lifecycle/a0;


# direct methods
.method public constructor <init>(Landroidx/lifecycle/a0;)V
    .registers 2

    iput-object p1, p0, Landroidx/lifecycle/b0;->this$0:Landroidx/lifecycle/a0;

    invoke-direct {p0}, Landroidx/lifecycle/f;-><init>()V

    return-void
.end method


# virtual methods
.method public onActivityCreated(Landroid/app/Activity;Landroid/os/Bundle;)V
    .registers 4

    sget p2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x1d

    if-ge p2, v0, :cond_1a

    sget p2, Landroidx/lifecycle/d0;->b:I

    invoke-virtual {p1}, Landroid/app/Activity;->getFragmentManager()Landroid/app/FragmentManager;

    move-result-object p1

    const-string p2, "androidx.lifecycle.LifecycleDispatcher.report_fragment_tag"

    invoke-virtual {p1, p2}, Landroid/app/FragmentManager;->findFragmentByTag(Ljava/lang/String;)Landroid/app/Fragment;

    move-result-object p1

    check-cast p1, Landroidx/lifecycle/d0;

    iget-object p2, p0, Landroidx/lifecycle/b0;->this$0:Landroidx/lifecycle/a0;

    iget-object p2, p2, Landroidx/lifecycle/a0;->h:Landroidx/lifecycle/a0$b;

    iput-object p2, p1, Landroidx/lifecycle/d0;->a:Landroidx/lifecycle/a0$b;

    :cond_1a
    return-void
.end method

.method public onActivityPaused(Landroid/app/Activity;)V
    .registers 5

    iget-object p1, p0, Landroidx/lifecycle/b0;->this$0:Landroidx/lifecycle/a0;

    iget v0, p1, Landroidx/lifecycle/a0;->b:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p1, Landroidx/lifecycle/a0;->b:I

    if-nez v0, :cond_13

    iget-object v0, p1, Landroidx/lifecycle/a0;->e:Landroid/os/Handler;

    iget-object p1, p1, Landroidx/lifecycle/a0;->g:Lah/p5;

    const-wide/16 v1, 0x2bc

    invoke-virtual {v0, p1, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_13
    return-void
.end method

.method public onActivityPreCreated(Landroid/app/Activity;Landroid/os/Bundle;)V
    .registers 4

    new-instance p2, Landroidx/lifecycle/b0$a;

    iget-object v0, p0, Landroidx/lifecycle/b0;->this$0:Landroidx/lifecycle/a0;

    invoke-direct {p2, v0}, Landroidx/lifecycle/b0$a;-><init>(Landroidx/lifecycle/a0;)V

    invoke-static {p1, p2}, Landroidx/lifecycle/a0$a;->a(Landroid/app/Activity;Landroid/app/Application$ActivityLifecycleCallbacks;)V

    return-void
.end method

.method public onActivityStopped(Landroid/app/Activity;)V
    .registers 4

    iget-object p1, p0, Landroidx/lifecycle/b0;->this$0:Landroidx/lifecycle/a0;

    iget v0, p1, Landroidx/lifecycle/a0;->a:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p1, Landroidx/lifecycle/a0;->a:I

    if-nez v0, :cond_18

    iget-boolean v0, p1, Landroidx/lifecycle/a0;->c:Z

    if-eqz v0, :cond_18

    iget-object v0, p1, Landroidx/lifecycle/a0;->f:Landroidx/lifecycle/t;

    sget-object v1, Landroidx/lifecycle/k$a;->ON_STOP:Landroidx/lifecycle/k$a;

    invoke-virtual {v0, v1}, Landroidx/lifecycle/t;->f(Landroidx/lifecycle/k$a;)V

    const/4 v0, 0x1

    iput-boolean v0, p1, Landroidx/lifecycle/a0;->d:Z

    :cond_18
    return-void
.end method

###### Class androidx.lifecycle.b0.a (androidx.lifecycle.b0$a)
.class public final Landroidx/lifecycle/b0$a;
.super Landroidx/lifecycle/f;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Landroidx/lifecycle/a0;


# direct methods
.method public constructor <init>(Landroidx/lifecycle/a0;)V
    .registers 2

    iput-object p1, p0, Landroidx/lifecycle/b0$a;->this$0:Landroidx/lifecycle/a0;

    invoke-direct {p0}, Landroidx/lifecycle/f;-><init>()V

    return-void
.end method


# virtual methods
.method public onActivityPostResumed(Landroid/app/Activity;)V
    .registers 2

    iget-object p1, p0, Landroidx/lifecycle/b0$a;->this$0:Landroidx/lifecycle/a0;

    invoke-virtual {p1}, Landroidx/lifecycle/a0;->a()V

    return-void
.end method

.method public onActivityPostStarted(Landroid/app/Activity;)V
    .registers 4

    iget-object p1, p0, Landroidx/lifecycle/b0$a;->this$0:Landroidx/lifecycle/a0;

    iget v0, p1, Landroidx/lifecycle/a0;->a:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    iput v0, p1, Landroidx/lifecycle/a0;->a:I

    if-ne v0, v1, :cond_18

    iget-boolean v0, p1, Landroidx/lifecycle/a0;->d:Z

    if-eqz v0, :cond_18

    iget-object v0, p1, Landroidx/lifecycle/a0;->f:Landroidx/lifecycle/t;

    sget-object v1, Landroidx/lifecycle/k$a;->ON_START:Landroidx/lifecycle/k$a;

    invoke-virtual {v0, v1}, Landroidx/lifecycle/t;->f(Landroidx/lifecycle/k$a;)V

    const/4 v0, 0x0

    iput-boolean v0, p1, Landroidx/lifecycle/a0;->d:Z

    :cond_18
    return-void
.end method
