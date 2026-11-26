###### Class androidx.lifecycle.n0 (androidx.lifecycle.n0)
.class public final Landroidx/lifecycle/n0;
.super Ljava/lang/Object;


# instance fields
.field public final a:Landroidx/lifecycle/t;

.field public final b:Landroid/os/Handler;

.field public c:Landroidx/lifecycle/n0$a;


# direct methods
.method public constructor <init>(Landroidx/lifecycle/LifecycleService;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Landroidx/lifecycle/t;

    invoke-direct {v0, p1}, Landroidx/lifecycle/t;-><init>(Landroidx/lifecycle/r;)V

    iput-object v0, p0, Landroidx/lifecycle/n0;->a:Landroidx/lifecycle/t;

    new-instance p1, Landroid/os/Handler;

    invoke-direct {p1}, Landroid/os/Handler;-><init>()V

    iput-object p1, p0, Landroidx/lifecycle/n0;->b:Landroid/os/Handler;

    return-void
.end method


# virtual methods
.method public final a(Landroidx/lifecycle/k$a;)V
    .registers 4

    iget-object v0, p0, Landroidx/lifecycle/n0;->c:Landroidx/lifecycle/n0$a;

    if-eqz v0, :cond_7

    invoke-virtual {v0}, Landroidx/lifecycle/n0$a;->run()V

    :cond_7
    new-instance v0, Landroidx/lifecycle/n0$a;

    iget-object v1, p0, Landroidx/lifecycle/n0;->a:Landroidx/lifecycle/t;

    invoke-direct {v0, v1, p1}, Landroidx/lifecycle/n0$a;-><init>(Landroidx/lifecycle/t;Landroidx/lifecycle/k$a;)V

    iput-object v0, p0, Landroidx/lifecycle/n0;->c:Landroidx/lifecycle/n0$a;

    iget-object p1, p0, Landroidx/lifecycle/n0;->b:Landroid/os/Handler;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->postAtFrontOfQueue(Ljava/lang/Runnable;)Z

    return-void
.end method

###### Class androidx.lifecycle.n0.a (androidx.lifecycle.n0$a)
.class public final Landroidx/lifecycle/n0$a;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public final a:Landroidx/lifecycle/t;

.field public final b:Landroidx/lifecycle/k$a;

.field public c:Z


# direct methods
.method public constructor <init>(Landroidx/lifecycle/t;Landroidx/lifecycle/k$a;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/lifecycle/n0$a;->a:Landroidx/lifecycle/t;

    iput-object p2, p0, Landroidx/lifecycle/n0$a;->b:Landroidx/lifecycle/k$a;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    iget-boolean v0, p0, Landroidx/lifecycle/n0$a;->c:Z

    if-nez v0, :cond_e

    iget-object v0, p0, Landroidx/lifecycle/n0$a;->a:Landroidx/lifecycle/t;

    iget-object v1, p0, Landroidx/lifecycle/n0$a;->b:Landroidx/lifecycle/k$a;

    invoke-virtual {v0, v1}, Landroidx/lifecycle/t;->f(Landroidx/lifecycle/k$a;)V

    const/4 v0, 0x1

    iput-boolean v0, p0, Landroidx/lifecycle/n0$a;->c:Z

    :cond_e
    return-void
.end method
