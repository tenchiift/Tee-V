###### Class androidx.lifecycle.d0 (androidx.lifecycle.d0)
.class public Landroidx/lifecycle/d0;
.super Landroid/app/Fragment;


# static fields
.field public static final synthetic b:I


# instance fields
.field public a:Landroidx/lifecycle/a0$b;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Landroid/app/Fragment;-><init>()V

    return-void
.end method


# virtual methods
.method public final a(Landroidx/lifecycle/k$a;)V
    .registers 4

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1d

    if-ge v0, v1, :cond_d

    invoke-virtual {p0}, Landroid/app/Fragment;->getActivity()Landroid/app/Activity;

    move-result-object v0

    invoke-static {v0, p1}, Landroidx/lifecycle/d0$a;->a(Landroid/app/Activity;Landroidx/lifecycle/k$a;)V

    :cond_d
    return-void
.end method

.method public final onActivityCreated(Landroid/os/Bundle;)V
    .registers 2

    invoke-super {p0, p1}, Landroid/app/Fragment;->onActivityCreated(Landroid/os/Bundle;)V

    sget-object p1, Landroidx/lifecycle/k$a;->ON_CREATE:Landroidx/lifecycle/k$a;

    invoke-virtual {p0, p1}, Landroidx/lifecycle/d0;->a(Landroidx/lifecycle/k$a;)V

    return-void
.end method

.method public final onDestroy()V
    .registers 2

    invoke-super {p0}, Landroid/app/Fragment;->onDestroy()V

    sget-object v0, Landroidx/lifecycle/k$a;->ON_DESTROY:Landroidx/lifecycle/k$a;

    invoke-virtual {p0, v0}, Landroidx/lifecycle/d0;->a(Landroidx/lifecycle/k$a;)V

    const/4 v0, 0x0

    iput-object v0, p0, Landroidx/lifecycle/d0;->a:Landroidx/lifecycle/a0$b;

    return-void
.end method

.method public final onPause()V
    .registers 2

    invoke-super {p0}, Landroid/app/Fragment;->onPause()V

    sget-object v0, Landroidx/lifecycle/k$a;->ON_PAUSE:Landroidx/lifecycle/k$a;

    invoke-virtual {p0, v0}, Landroidx/lifecycle/d0;->a(Landroidx/lifecycle/k$a;)V

    return-void
.end method

.method public final onResume()V
    .registers 2

    invoke-super {p0}, Landroid/app/Fragment;->onResume()V

    iget-object v0, p0, Landroidx/lifecycle/d0;->a:Landroidx/lifecycle/a0$b;

    if-eqz v0, :cond_c

    iget-object v0, v0, Landroidx/lifecycle/a0$b;->a:Landroidx/lifecycle/a0;

    invoke-virtual {v0}, Landroidx/lifecycle/a0;->a()V

    :cond_c
    sget-object v0, Landroidx/lifecycle/k$a;->ON_RESUME:Landroidx/lifecycle/k$a;

    invoke-virtual {p0, v0}, Landroidx/lifecycle/d0;->a(Landroidx/lifecycle/k$a;)V

    return-void
.end method

.method public final onStart()V
    .registers 4

    invoke-super {p0}, Landroid/app/Fragment;->onStart()V

    iget-object v0, p0, Landroidx/lifecycle/d0;->a:Landroidx/lifecycle/a0$b;

    if-eqz v0, :cond_1f

    iget-object v0, v0, Landroidx/lifecycle/a0$b;->a:Landroidx/lifecycle/a0;

    iget v1, v0, Landroidx/lifecycle/a0;->a:I

    const/4 v2, 0x1

    add-int/2addr v1, v2

    iput v1, v0, Landroidx/lifecycle/a0;->a:I

    if-ne v1, v2, :cond_1f

    iget-boolean v1, v0, Landroidx/lifecycle/a0;->d:Z

    if-eqz v1, :cond_1f

    iget-object v1, v0, Landroidx/lifecycle/a0;->f:Landroidx/lifecycle/t;

    sget-object v2, Landroidx/lifecycle/k$a;->ON_START:Landroidx/lifecycle/k$a;

    invoke-virtual {v1, v2}, Landroidx/lifecycle/t;->f(Landroidx/lifecycle/k$a;)V

    const/4 v1, 0x0

    iput-boolean v1, v0, Landroidx/lifecycle/a0;->d:Z

    :cond_1f
    sget-object v0, Landroidx/lifecycle/k$a;->ON_START:Landroidx/lifecycle/k$a;

    invoke-virtual {p0, v0}, Landroidx/lifecycle/d0;->a(Landroidx/lifecycle/k$a;)V

    return-void
.end method

.method public final onStop()V
    .registers 2

    invoke-super {p0}, Landroid/app/Fragment;->onStop()V

    sget-object v0, Landroidx/lifecycle/k$a;->ON_STOP:Landroidx/lifecycle/k$a;

    invoke-virtual {p0, v0}, Landroidx/lifecycle/d0;->a(Landroidx/lifecycle/k$a;)V

    return-void
.end method

###### Class androidx.lifecycle.d0.a (androidx.lifecycle.d0$a)
.class public final Landroidx/lifecycle/d0$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# direct methods
.method public static a(Landroid/app/Activity;Landroidx/lifecycle/k$a;)V
    .registers 3

    instance-of v0, p0, Landroidx/lifecycle/u;

    if-eqz v0, :cond_e

    check-cast p0, Landroidx/lifecycle/u;

    invoke-interface {p0}, Landroidx/lifecycle/u;->getLifecycle()Landroidx/lifecycle/t;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroidx/lifecycle/t;->f(Landroidx/lifecycle/k$a;)V

    return-void

    :cond_e
    instance-of v0, p0, Landroidx/lifecycle/r;

    if-eqz v0, :cond_21

    check-cast p0, Landroidx/lifecycle/r;

    invoke-interface {p0}, Landroidx/lifecycle/r;->getLifecycle()Landroidx/lifecycle/k;

    move-result-object p0

    instance-of v0, p0, Landroidx/lifecycle/t;

    if-eqz v0, :cond_21

    check-cast p0, Landroidx/lifecycle/t;

    invoke-virtual {p0, p1}, Landroidx/lifecycle/t;->f(Landroidx/lifecycle/k$a;)V

    :cond_21
    return-void
.end method

.method public static b(Landroid/app/Activity;)V
    .registers 4

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1d

    if-lt v0, v1, :cond_e

    sget-object v0, Landroidx/lifecycle/d0$b;->Companion:Landroidx/lifecycle/d0$b$a;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p0}, Landroidx/lifecycle/d0$b$a;->a(Landroid/app/Activity;)V

    :cond_e
    invoke-virtual {p0}, Landroid/app/Activity;->getFragmentManager()Landroid/app/FragmentManager;

    move-result-object p0

    const-string v0, "androidx.lifecycle.LifecycleDispatcher.report_fragment_tag"

    invoke-virtual {p0, v0}, Landroid/app/FragmentManager;->findFragmentByTag(Ljava/lang/String;)Landroid/app/Fragment;

    move-result-object v1

    if-nez v1, :cond_2d

    invoke-virtual {p0}, Landroid/app/FragmentManager;->beginTransaction()Landroid/app/FragmentTransaction;

    move-result-object v1

    new-instance v2, Landroidx/lifecycle/d0;

    invoke-direct {v2}, Landroidx/lifecycle/d0;-><init>()V

    invoke-virtual {v1, v2, v0}, Landroid/app/FragmentTransaction;->add(Landroid/app/Fragment;Ljava/lang/String;)Landroid/app/FragmentTransaction;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/FragmentTransaction;->commit()I

    invoke-virtual {p0}, Landroid/app/FragmentManager;->executePendingTransactions()Z

    :cond_2d
    return-void
.end method

###### Class androidx.lifecycle.d0.b (androidx.lifecycle.d0$b)
.class public final Landroidx/lifecycle/d0$b;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/app/Application$ActivityLifecycleCallbacks;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "b"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroidx/lifecycle/d0$b$a;
    }
.end annotation


# static fields
.field public static final Companion:Landroidx/lifecycle/d0$b$a;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Landroidx/lifecycle/d0$b$a;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Landroidx/lifecycle/d0$b;->Companion:Landroidx/lifecycle/d0$b$a;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static final registerIn(Landroid/app/Activity;)V
    .registers 2

    sget-object v0, Landroidx/lifecycle/d0$b;->Companion:Landroidx/lifecycle/d0$b$a;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p0}, Landroidx/lifecycle/d0$b$a;->a(Landroid/app/Activity;)V

    return-void
.end method


# virtual methods
.method public onActivityCreated(Landroid/app/Activity;Landroid/os/Bundle;)V
    .registers 3

    return-void
.end method

.method public onActivityDestroyed(Landroid/app/Activity;)V
    .registers 2

    return-void
.end method

.method public onActivityPaused(Landroid/app/Activity;)V
    .registers 2

    return-void
.end method

.method public onActivityPostCreated(Landroid/app/Activity;Landroid/os/Bundle;)V
    .registers 3

    sget p2, Landroidx/lifecycle/d0;->b:I

    sget-object p2, Landroidx/lifecycle/k$a;->ON_CREATE:Landroidx/lifecycle/k$a;

    invoke-static {p1, p2}, Landroidx/lifecycle/d0$a;->a(Landroid/app/Activity;Landroidx/lifecycle/k$a;)V

    return-void
.end method

.method public onActivityPostResumed(Landroid/app/Activity;)V
    .registers 3

    sget v0, Landroidx/lifecycle/d0;->b:I

    sget-object v0, Landroidx/lifecycle/k$a;->ON_RESUME:Landroidx/lifecycle/k$a;

    invoke-static {p1, v0}, Landroidx/lifecycle/d0$a;->a(Landroid/app/Activity;Landroidx/lifecycle/k$a;)V

    return-void
.end method

.method public onActivityPostStarted(Landroid/app/Activity;)V
    .registers 3

    sget v0, Landroidx/lifecycle/d0;->b:I

    sget-object v0, Landroidx/lifecycle/k$a;->ON_START:Landroidx/lifecycle/k$a;

    invoke-static {p1, v0}, Landroidx/lifecycle/d0$a;->a(Landroid/app/Activity;Landroidx/lifecycle/k$a;)V

    return-void
.end method

.method public onActivityPreDestroyed(Landroid/app/Activity;)V
    .registers 3

    sget v0, Landroidx/lifecycle/d0;->b:I

    sget-object v0, Landroidx/lifecycle/k$a;->ON_DESTROY:Landroidx/lifecycle/k$a;

    invoke-static {p1, v0}, Landroidx/lifecycle/d0$a;->a(Landroid/app/Activity;Landroidx/lifecycle/k$a;)V

    return-void
.end method

.method public onActivityPrePaused(Landroid/app/Activity;)V
    .registers 3

    sget v0, Landroidx/lifecycle/d0;->b:I

    sget-object v0, Landroidx/lifecycle/k$a;->ON_PAUSE:Landroidx/lifecycle/k$a;

    invoke-static {p1, v0}, Landroidx/lifecycle/d0$a;->a(Landroid/app/Activity;Landroidx/lifecycle/k$a;)V

    return-void
.end method

.method public onActivityPreStopped(Landroid/app/Activity;)V
    .registers 3

    sget v0, Landroidx/lifecycle/d0;->b:I

    sget-object v0, Landroidx/lifecycle/k$a;->ON_STOP:Landroidx/lifecycle/k$a;

    invoke-static {p1, v0}, Landroidx/lifecycle/d0$a;->a(Landroid/app/Activity;Landroidx/lifecycle/k$a;)V

    return-void
.end method

.method public onActivityResumed(Landroid/app/Activity;)V
    .registers 2

    return-void
.end method

.method public onActivitySaveInstanceState(Landroid/app/Activity;Landroid/os/Bundle;)V
    .registers 3

    return-void
.end method

.method public onActivityStarted(Landroid/app/Activity;)V
    .registers 2

    return-void
.end method

.method public onActivityStopped(Landroid/app/Activity;)V
    .registers 2

    return-void
.end method

###### Class androidx.lifecycle.d0.b.a (androidx.lifecycle.d0$b$a)
.class public final Landroidx/lifecycle/d0$b$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# direct methods
.method public static a(Landroid/app/Activity;)V
    .registers 2

    new-instance v0, Landroidx/lifecycle/d0$b;

    invoke-direct {v0}, Landroidx/lifecycle/d0$b;-><init>()V

    invoke-virtual {p0, v0}, Landroid/app/Activity;->registerActivityLifecycleCallbacks(Landroid/app/Application$ActivityLifecycleCallbacks;)V

    return-void
.end method
