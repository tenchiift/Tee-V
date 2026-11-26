###### Class e.u (e.u)
.class public final Le/u;
.super Ljava/lang/Object;


# instance fields
.field public final a:Ljava/lang/Runnable;

.field public final b:Ldc/i;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldc/i<",
            "Le/n;",
            ">;"
        }
    .end annotation
.end field

.field public c:Le/n;

.field public final d:Landroid/window/OnBackInvokedCallback;

.field public e:Landroid/window/OnBackInvokedDispatcher;

.field public f:Z

.field public g:Z


# direct methods
.method public constructor <init>()V
    .registers 2

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Le/u;-><init>(Ljava/lang/Runnable;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/Runnable;)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Le/u;->a:Ljava/lang/Runnable;

    new-instance p1, Ldc/i;

    invoke-direct {p1}, Ldc/i;-><init>()V

    iput-object p1, p0, Le/u;->b:Ldc/i;

    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x21

    if-lt p1, v0, :cond_41

    const/16 v0, 0x22

    if-lt p1, v0, :cond_33

    new-instance p1, Le/o;

    invoke-direct {p1, p0}, Le/o;-><init>(Le/u;)V

    new-instance v0, Le/p;

    invoke-direct {v0, p0}, Le/p;-><init>(Le/u;)V

    new-instance v1, Le/q;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Le/q;-><init>(Ljava/lang/Object;I)V

    new-instance v2, Le/r;

    const/4 v3, 0x0

    invoke-direct {v2, p0, v3}, Le/r;-><init>(Ljava/lang/Object;I)V

    sget-object v3, Le/u$b;->a:Le/u$b;

    invoke-virtual {v3, p1, v0, v1, v2}, Le/u$b;->a(Lpc/l;Lpc/l;Lpc/a;Lpc/a;)Landroid/window/OnBackInvokedCallback;

    move-result-object p1

    goto :goto_3f

    :cond_33
    new-instance p1, Le/s;

    const/4 v0, 0x0

    invoke-direct {p1, p0, v0}, Le/s;-><init>(Ljava/lang/Object;I)V

    sget-object v0, Le/u$a;->a:Le/u$a;

    invoke-virtual {v0, p1}, Le/u$a;->a(Lpc/a;)Landroid/window/OnBackInvokedCallback;

    move-result-object p1

    :goto_3f
    iput-object p1, p0, Le/u;->d:Landroid/window/OnBackInvokedCallback;

    :cond_41
    return-void
.end method


# virtual methods
.method public final a(Landroidx/lifecycle/r;Le/n;)V
    .registers 11

    invoke-interface {p1}, Landroidx/lifecycle/r;->getLifecycle()Landroidx/lifecycle/k;

    move-result-object p1

    invoke-virtual {p1}, Landroidx/lifecycle/k;->b()Landroidx/lifecycle/k$b;

    move-result-object v0

    sget-object v1, Landroidx/lifecycle/k$b;->a:Landroidx/lifecycle/k$b;

    if-ne v0, v1, :cond_d

    return-void

    :cond_d
    new-instance v0, Le/u$c;

    invoke-direct {v0, p0, p1, p2}, Le/u$c;-><init>(Le/u;Landroidx/lifecycle/k;Le/n;)V

    iget-object p1, p2, Le/n;->b:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {p1, v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {p0}, Le/u;->e()V

    new-instance v1, Le/u$e;

    const-string v6, "updateEnabledCallbacks()V"

    const/4 v7, 0x0

    const/4 v2, 0x0

    const-class v4, Le/u;

    const-string v5, "updateEnabledCallbacks"

    move-object v3, p0

    invoke-direct/range {v1 .. v7}, Lkotlin/jvm/internal/k;-><init>(ILjava/lang/Object;Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;I)V

    iput-object v1, p2, Le/n;->c:Lkotlin/jvm/internal/k;

    return-void
.end method

.method public final b()V
    .registers 5

    iget-object v0, p0, Le/u;->c:Le/n;

    const/4 v1, 0x0

    if-nez v0, :cond_25

    iget-object v0, p0, Le/u;->b:Ldc/i;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    invoke-interface {v0, v2}, Ljava/util/List;->listIterator(I)Ljava/util/ListIterator;

    move-result-object v0

    :cond_f
    invoke-interface {v0}, Ljava/util/ListIterator;->hasPrevious()Z

    move-result v2

    if-eqz v2, :cond_21

    invoke-interface {v0}, Ljava/util/ListIterator;->previous()Ljava/lang/Object;

    move-result-object v2

    move-object v3, v2

    check-cast v3, Le/n;

    iget-boolean v3, v3, Le/n;->a:Z

    if-eqz v3, :cond_f

    goto :goto_22

    :cond_21
    move-object v2, v1

    :goto_22
    move-object v0, v2

    check-cast v0, Le/n;

    :cond_25
    iput-object v1, p0, Le/u;->c:Le/n;

    if-eqz v0, :cond_2c

    invoke-virtual {v0}, Le/n;->a()V

    :cond_2c
    return-void
.end method

.method public final c()V
    .registers 5

    iget-object v0, p0, Le/u;->c:Le/n;

    const/4 v1, 0x0

    if-nez v0, :cond_25

    iget-object v0, p0, Le/u;->b:Ldc/i;

    invoke-virtual {v0}, Ldc/i;->v()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/util/AbstractList;->listIterator(I)Ljava/util/ListIterator;

    move-result-object v0

    :cond_f
    invoke-interface {v0}, Ljava/util/ListIterator;->hasPrevious()Z

    move-result v2

    if-eqz v2, :cond_21

    invoke-interface {v0}, Ljava/util/ListIterator;->previous()Ljava/lang/Object;

    move-result-object v2

    move-object v3, v2

    check-cast v3, Le/n;

    iget-boolean v3, v3, Le/n;->a:Z

    if-eqz v3, :cond_f

    goto :goto_22

    :cond_21
    move-object v2, v1

    :goto_22
    move-object v0, v2

    check-cast v0, Le/n;

    :cond_25
    iput-object v1, p0, Le/u;->c:Le/n;

    if-eqz v0, :cond_2d

    invoke-virtual {v0}, Le/n;->b()V

    return-void

    :cond_2d
    iget-object v0, p0, Le/u;->a:Ljava/lang/Runnable;

    if-eqz v0, :cond_34

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    :cond_34
    return-void
.end method

.method public final d(Z)V
    .registers 7

    iget-object v0, p0, Le/u;->e:Landroid/window/OnBackInvokedDispatcher;

    iget-object v1, p0, Le/u;->d:Landroid/window/OnBackInvokedCallback;

    if-eqz v0, :cond_23

    if-eqz v1, :cond_23

    const/4 v2, 0x0

    sget-object v3, Le/u$a;->a:Le/u$a;

    if-eqz p1, :cond_18

    iget-boolean v4, p0, Le/u;->f:Z

    if-nez v4, :cond_18

    invoke-virtual {v3, v0, v2, v1}, Le/u$a;->b(Ljava/lang/Object;ILjava/lang/Object;)V

    const/4 p1, 0x1

    iput-boolean p1, p0, Le/u;->f:Z

    return-void

    :cond_18
    if-nez p1, :cond_23

    iget-boolean p1, p0, Le/u;->f:Z

    if-eqz p1, :cond_23

    invoke-virtual {v3, v0, v1}, Le/u$a;->c(Ljava/lang/Object;Ljava/lang/Object;)V

    iput-boolean v2, p0, Le/u;->f:Z

    :cond_23
    return-void
.end method

.method public final e()V
    .registers 5

    iget-boolean v0, p0, Le/u;->g:Z

    const/4 v1, 0x0

    iget-object v2, p0, Le/u;->b:Ldc/i;

    if-eqz v2, :cond_e

    invoke-virtual {v2}, Ldc/i;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_e

    goto :goto_23

    :cond_e
    invoke-virtual {v2}, Ljava/util/AbstractList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_12
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_23

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Le/n;

    iget-boolean v3, v3, Le/n;->a:Z

    if-eqz v3, :cond_12

    const/4 v1, 0x1

    :cond_23
    :goto_23
    iput-boolean v1, p0, Le/u;->g:Z

    if-eq v1, v0, :cond_30

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x21

    if-lt v0, v2, :cond_30

    invoke-virtual {p0, v1}, Le/u;->d(Z)V

    :cond_30
    return-void
.end method

###### Class e.u.a (e.u$a)
.class public final Le/u$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# static fields
.field public static final a:Le/u$a;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Le/u$a;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Le/u$a;->a:Le/u$a;

    return-void
.end method


# virtual methods
.method public final a(Lpc/a;)Landroid/window/OnBackInvokedCallback;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lpc/a<",
            "Lcc/r;",
            ">;)",
            "Landroid/window/OnBackInvokedCallback;"
        }
    .end annotation

    new-instance v0, Le/t;

    invoke-direct {v0, p1}, Le/t;-><init>(Lpc/a;)V

    return-object v0
.end method

.method public final b(Ljava/lang/Object;ILjava/lang/Object;)V
    .registers 4

    check-cast p1, Landroid/window/OnBackInvokedDispatcher;

    check-cast p3, Landroid/window/OnBackInvokedCallback;

    invoke-interface {p1, p2, p3}, Landroid/window/OnBackInvokedDispatcher;->registerOnBackInvokedCallback(ILandroid/window/OnBackInvokedCallback;)V

    return-void
.end method

.method public final c(Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 3

    check-cast p1, Landroid/window/OnBackInvokedDispatcher;

    check-cast p2, Landroid/window/OnBackInvokedCallback;

    invoke-interface {p1, p2}, Landroid/window/OnBackInvokedDispatcher;->unregisterOnBackInvokedCallback(Landroid/window/OnBackInvokedCallback;)V

    return-void
.end method

###### Class e.t (e.t)
.class public final synthetic Le/t;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/window/OnBackInvokedCallback;


# instance fields
.field public final synthetic a:Lpc/a;


# direct methods
.method public synthetic constructor <init>(Lpc/a;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Le/t;->a:Lpc/a;

    return-void
.end method


# virtual methods
.method public final onBackInvoked()V
    .registers 2

    iget-object v0, p0, Le/t;->a:Lpc/a;

    invoke-interface {v0}, Lpc/a;->invoke()Ljava/lang/Object;

    return-void
.end method

###### Class e.u.b (e.u$b)
.class public final Le/u$b;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "b"
.end annotation


# static fields
.field public static final a:Le/u$b;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Le/u$b;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Le/u$b;->a:Le/u$b;

    return-void
.end method


# virtual methods
.method public final a(Lpc/l;Lpc/l;Lpc/a;Lpc/a;)Landroid/window/OnBackInvokedCallback;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lpc/l<",
            "-",
            "Le/b;",
            "Lcc/r;",
            ">;",
            "Lpc/l<",
            "-",
            "Le/b;",
            "Lcc/r;",
            ">;",
            "Lpc/a<",
            "Lcc/r;",
            ">;",
            "Lpc/a<",
            "Lcc/r;",
            ">;)",
            "Landroid/window/OnBackInvokedCallback;"
        }
    .end annotation

    new-instance v0, Le/u$b$a;

    invoke-direct {v0, p1, p2, p3, p4}, Le/u$b$a;-><init>(Lpc/l;Lpc/l;Lpc/a;Lpc/a;)V

    return-object v0
.end method

###### Class e.u.b.a (e.u$b$a)
.class public final Le/u$b$a;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/window/OnBackAnimationCallback;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lpc/l;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lpc/l<",
            "Le/b;",
            "Lcc/r;",
            ">;"
        }
    .end annotation
.end field

.field public final synthetic b:Lpc/l;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lpc/l<",
            "Le/b;",
            "Lcc/r;",
            ">;"
        }
    .end annotation
.end field

.field public final synthetic c:Lpc/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lpc/a<",
            "Lcc/r;",
            ">;"
        }
    .end annotation
.end field

.field public final synthetic d:Lpc/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lpc/a<",
            "Lcc/r;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lpc/l;Lpc/l;Lpc/a;Lpc/a;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lpc/l<",
            "-",
            "Le/b;",
            "Lcc/r;",
            ">;",
            "Lpc/l<",
            "-",
            "Le/b;",
            "Lcc/r;",
            ">;",
            "Lpc/a<",
            "Lcc/r;",
            ">;",
            "Lpc/a<",
            "Lcc/r;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Le/u$b$a;->a:Lpc/l;

    iput-object p2, p0, Le/u$b$a;->b:Lpc/l;

    iput-object p3, p0, Le/u$b$a;->c:Lpc/a;

    iput-object p4, p0, Le/u$b$a;->d:Lpc/a;

    return-void
.end method


# virtual methods
.method public final onBackCancelled()V
    .registers 2

    iget-object v0, p0, Le/u$b$a;->d:Lpc/a;

    invoke-interface {v0}, Lpc/a;->invoke()Ljava/lang/Object;

    return-void
.end method

.method public final onBackInvoked()V
    .registers 2

    iget-object v0, p0, Le/u$b$a;->c:Lpc/a;

    invoke-interface {v0}, Lpc/a;->invoke()Ljava/lang/Object;

    return-void
.end method

.method public final onBackProgressed(Landroid/window/BackEvent;)V
    .registers 4

    iget-object v0, p0, Le/u$b$a;->b:Lpc/l;

    new-instance v1, Le/b;

    invoke-direct {v1, p1}, Le/b;-><init>(Landroid/window/BackEvent;)V

    invoke-interface {v0, v1}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public final onBackStarted(Landroid/window/BackEvent;)V
    .registers 4

    iget-object v0, p0, Le/u$b$a;->a:Lpc/l;

    new-instance v1, Le/b;

    invoke-direct {v1, p1}, Le/b;-><init>(Landroid/window/BackEvent;)V

    invoke-interface {v0, v1}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

###### Class e.u.c (e.u$c)
.class public final Le/u$c;
.super Ljava/lang/Object;

# interfaces
.implements Landroidx/lifecycle/p;
.implements Le/c;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "c"
.end annotation


# instance fields
.field public final a:Landroidx/lifecycle/k;

.field public final b:Le/n;

.field public c:Le/u$d;

.field public final synthetic d:Le/u;


# direct methods
.method public constructor <init>(Le/u;Landroidx/lifecycle/k;Le/n;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/lifecycle/k;",
            "Le/n;",
            ")V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Le/u$c;->d:Le/u;

    iput-object p2, p0, Le/u$c;->a:Landroidx/lifecycle/k;

    iput-object p3, p0, Le/u$c;->b:Le/n;

    invoke-virtual {p2, p0}, Landroidx/lifecycle/k;->a(Landroidx/lifecycle/q;)V

    return-void
.end method


# virtual methods
.method public final cancel()V
    .registers 2

    iget-object v0, p0, Le/u$c;->a:Landroidx/lifecycle/k;

    invoke-virtual {v0, p0}, Landroidx/lifecycle/k;->c(Landroidx/lifecycle/q;)V

    iget-object v0, p0, Le/u$c;->b:Le/n;

    iget-object v0, v0, Le/n;->b:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0, p0}, Ljava/util/concurrent/CopyOnWriteArrayList;->remove(Ljava/lang/Object;)Z

    iget-object v0, p0, Le/u$c;->c:Le/u$d;

    if-eqz v0, :cond_13

    invoke-virtual {v0}, Le/u$d;->cancel()V

    :cond_13
    const/4 v0, 0x0

    iput-object v0, p0, Le/u$c;->c:Le/u$d;

    return-void
.end method

.method public final onStateChanged(Landroidx/lifecycle/r;Landroidx/lifecycle/k$a;)V
    .registers 10

    sget-object p1, Landroidx/lifecycle/k$a;->ON_START:Landroidx/lifecycle/k$a;

    if-ne p2, p1, :cond_2c

    iget-object v2, p0, Le/u$c;->d:Le/u;

    iget-object p1, v2, Le/u;->b:Ldc/i;

    iget-object p2, p0, Le/u$c;->b:Le/n;

    invoke-virtual {p1, p2}, Ldc/i;->addLast(Ljava/lang/Object;)V

    new-instance p1, Le/u$d;

    invoke-direct {p1, v2, p2}, Le/u$d;-><init>(Le/u;Le/n;)V

    iget-object v0, p2, Le/n;->b:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/CopyOnWriteArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v2}, Le/u;->e()V

    new-instance v0, Le/v;

    const-string v5, "updateEnabledCallbacks()V"

    const/4 v6, 0x0

    const/4 v1, 0x0

    const-class v3, Le/u;

    const-string v4, "updateEnabledCallbacks"

    invoke-direct/range {v0 .. v6}, Lkotlin/jvm/internal/k;-><init>(ILjava/lang/Object;Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;I)V

    iput-object v0, p2, Le/n;->c:Lkotlin/jvm/internal/k;

    iput-object p1, p0, Le/u$c;->c:Le/u$d;

    return-void

    :cond_2c
    sget-object p1, Landroidx/lifecycle/k$a;->ON_STOP:Landroidx/lifecycle/k$a;

    if-ne p2, p1, :cond_38

    iget-object p1, p0, Le/u$c;->c:Le/u$d;

    if-eqz p1, :cond_3f

    invoke-virtual {p1}, Le/u$d;->cancel()V

    return-void

    :cond_38
    sget-object p1, Landroidx/lifecycle/k$a;->ON_DESTROY:Landroidx/lifecycle/k$a;

    if-ne p2, p1, :cond_3f

    invoke-virtual {p0}, Le/u$c;->cancel()V

    :cond_3f
    return-void
.end method

###### Class e.u.d (e.u$d)
.class public final Le/u$d;
.super Ljava/lang/Object;

# interfaces
.implements Le/c;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "d"
.end annotation


# instance fields
.field public final a:Le/n;

.field public final synthetic b:Le/u;


# direct methods
.method public constructor <init>(Le/u;Le/n;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Le/n;",
            ")V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Le/u$d;->b:Le/u;

    iput-object p2, p0, Le/u$d;->a:Le/n;

    return-void
.end method


# virtual methods
.method public final cancel()V
    .registers 5

    iget-object v0, p0, Le/u$d;->b:Le/u;

    iget-object v1, v0, Le/u;->b:Ldc/i;

    iget-object v2, p0, Le/u$d;->a:Le/n;

    invoke-virtual {v1, v2}, Ldc/i;->remove(Ljava/lang/Object;)Z

    iget-object v1, v0, Le/u;->c:Le/n;

    invoke-static {v1, v2}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    const/4 v3, 0x0

    if-eqz v1, :cond_17

    invoke-virtual {v2}, Le/n;->a()V

    iput-object v3, v0, Le/u;->c:Le/n;

    :cond_17
    iget-object v0, v2, Le/n;->b:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0, p0}, Ljava/util/concurrent/CopyOnWriteArrayList;->remove(Ljava/lang/Object;)Z

    iget-object v0, v2, Le/n;->c:Lkotlin/jvm/internal/k;

    if-eqz v0, :cond_23

    invoke-interface {v0}, Lpc/a;->invoke()Ljava/lang/Object;

    :cond_23
    iput-object v3, v2, Le/n;->c:Lkotlin/jvm/internal/k;

    return-void
.end method

###### Class e.u.e (e.u$e)
.class public final synthetic Le/u$e;
.super Lkotlin/jvm/internal/k;

# interfaces
.implements Lpc/a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1001
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/k;",
        "Lpc/a<",
        "Lcc/r;",
        ">;"
    }
.end annotation


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 2

    iget-object v0, p0, Lkotlin/jvm/internal/c;->receiver:Ljava/lang/Object;

    check-cast v0, Le/u;

    invoke-virtual {v0}, Le/u;->e()V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0
.end method
