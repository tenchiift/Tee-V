###### Class ag.l (ag.l)
.class public final Lag/l;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/google/android/gms/tasks/OnCompleteListener;
.implements Lj7/h;
.implements Lkd/s;


# instance fields
.field public final a:Ljava/lang/Object;


# direct methods
.method public constructor <init>(I)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-array v0, p1, [Ljava/util/concurrent/locks/ReentrantLock;

    const/4 v1, 0x0

    :goto_6
    if-ge v1, p1, :cond_12

    new-instance v2, Ljava/util/concurrent/locks/ReentrantLock;

    invoke-direct {v2}, Ljava/util/concurrent/locks/ReentrantLock;-><init>()V

    aput-object v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    :cond_12
    iput-object v0, p0, Lag/l;->a:Ljava/lang/Object;

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/Object;)V
    .registers 2

    iput-object p1, p0, Lag/l;->a:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Lqd/d;Ljava/lang/Iterable;La1/s;)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lpd/h;

    invoke-direct {v0, p1, p3}, Lpd/h;-><init>(Lqd/d;La1/s;)V

    new-instance v1, Lpd/i;

    invoke-direct {v1, p1, p3}, Lpd/i;-><init>(Lqd/d;La1/s;)V

    invoke-static {p2, v0, v1}, La1/h;->h(Ljava/lang/Iterable;Lpc/l;Lpc/l;)Ljava/util/ArrayList;

    move-result-object p1

    iput-object p1, p0, Lag/l;->a:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public a(Ljava/lang/Object;)Ljava/util/concurrent/locks/ReentrantLock;
    .registers 4

    invoke-virtual {p1}, Ljava/lang/Object;->hashCode()I

    move-result p1

    const v0, 0x7fffffff

    and-int/2addr p1, v0

    iget-object v0, p0, Lag/l;->a:Ljava/lang/Object;

    check-cast v0, [Ljava/util/concurrent/locks/ReentrantLock;

    array-length v1, v0

    rem-int/2addr p1, v1

    aget-object p1, v0, p1

    return-object p1
.end method

.method public b(Lpc/a;)Z
    .registers 4

    iget-object v0, p0, Lag/l;->a:Ljava/lang/Object;

    check-cast v0, Lkd/s;

    new-instance v1, Lqd/b;

    invoke-direct {v1, p1}, Lqd/b;-><init>(Lpc/a;)V

    invoke-interface {v0, v1}, Lkd/s;->execute(Ljava/lang/Runnable;)Z

    move-result p1

    return p1
.end method

.method public bridge synthetic c(Lj7/f;)V
    .registers 2

    check-cast p1, Lj7/c;

    return-void
.end method

.method public execute(Ljava/lang/Runnable;)Z
    .registers 3

    iget-object v0, p0, Lag/l;->a:Ljava/lang/Object;

    check-cast v0, Lkd/s;

    invoke-interface {v0, p1}, Lkd/s;->execute(Ljava/lang/Runnable;)Z

    move-result p1

    return p1
.end method

.method public bridge synthetic f(Lj7/f;I)V
    .registers 3

    check-cast p1, Lj7/c;

    return-void
.end method

.method public synthetic g(Lj7/f;I)V
    .registers 3

    check-cast p1, Lj7/c;

    iget-object p1, p0, Lag/l;->a:Ljava/lang/Object;

    check-cast p1, Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;

    invoke-virtual {p1}, Landroid/app/Activity;->finish()V

    return-void
.end method

.method public bridge synthetic h(Lj7/f;Ljava/lang/String;)V
    .registers 3

    check-cast p1, Lj7/c;

    return-void
.end method

.method public bridge synthetic i(Lj7/f;I)V
    .registers 3

    check-cast p1, Lj7/c;

    return-void
.end method

.method public bridge synthetic j(Lj7/f;Z)V
    .registers 3

    check-cast p1, Lj7/c;

    return-void
.end method

.method public bridge synthetic k(Lj7/f;)V
    .registers 2

    check-cast p1, Lj7/c;

    return-void
.end method

.method public bridge synthetic m(Lj7/f;I)V
    .registers 3

    check-cast p1, Lj7/c;

    return-void
.end method

.method public bridge synthetic o(Lj7/f;Ljava/lang/String;)V
    .registers 3

    check-cast p1, Lj7/c;

    return-void
.end method

.method public onComplete(Lcom/google/android/gms/tasks/Task;)V
    .registers 4

    iget-object v0, p0, Lag/l;->a:Ljava/lang/Object;

    check-cast v0, Lj7/d0;

    iget-object v0, v0, Lj7/d0;->a:Lj7/c;

    const-string v1, "joinApplication"

    invoke-static {v0, v1, p1}, Lj7/c;->l(Lj7/c;Ljava/lang/String;Lcom/google/android/gms/tasks/Task;)V

    return-void
.end method

.method public terminate()V
    .registers 2

    iget-object v0, p0, Lag/l;->a:Ljava/lang/Object;

    check-cast v0, Lkd/s;

    invoke-interface {v0}, Lkd/s;->terminate()V

    return-void
.end method
