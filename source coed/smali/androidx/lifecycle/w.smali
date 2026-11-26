###### Class androidx.lifecycle.w (androidx.lifecycle.w)
.class public abstract Landroidx/lifecycle/w;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# static fields
.field public static final k:Ljava/lang/Object;


# instance fields
.field public final a:Ljava/lang/Object;

.field public final b:Lp/b;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lp/b<",
            "Landroidx/lifecycle/y<",
            "-TT;>;",
            "Landroidx/lifecycle/w<",
            "TT;>.d;>;"
        }
    .end annotation
.end field

.field public c:I

.field public d:Z

.field public volatile e:Ljava/lang/Object;

.field public volatile f:Ljava/lang/Object;

.field public g:I

.field public h:Z

.field public i:Z

.field public final j:Landroidx/lifecycle/w$a;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Landroidx/lifecycle/w;->k:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>()V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Landroidx/lifecycle/w;->a:Ljava/lang/Object;

    new-instance v0, Lp/b;

    invoke-direct {v0}, Lp/b;-><init>()V

    iput-object v0, p0, Landroidx/lifecycle/w;->b:Lp/b;

    const/4 v0, 0x0

    iput v0, p0, Landroidx/lifecycle/w;->c:I

    sget-object v0, Landroidx/lifecycle/w;->k:Ljava/lang/Object;

    iput-object v0, p0, Landroidx/lifecycle/w;->f:Ljava/lang/Object;

    new-instance v1, Landroidx/lifecycle/w$a;

    invoke-direct {v1, p0}, Landroidx/lifecycle/w$a;-><init>(Landroidx/lifecycle/w;)V

    iput-object v1, p0, Landroidx/lifecycle/w;->j:Landroidx/lifecycle/w$a;

    iput-object v0, p0, Landroidx/lifecycle/w;->e:Ljava/lang/Object;

    const/4 v0, -0x1

    iput v0, p0, Landroidx/lifecycle/w;->g:I

    return-void
.end method

.method public static a(Ljava/lang/String;)V
    .registers 4

    invoke-static {}, Lo/b;->s()Lo/b;

    move-result-object v0

    iget-object v0, v0, Lo/b;->a:Lo/c;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Looper;->getThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v1

    if-ne v0, v1, :cond_18

    return-void

    :cond_18
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Cannot invoke "

    const-string v2, " on a background thread"

    invoke-static {v1, p0, v2}, La0/a;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public final b(Landroidx/lifecycle/w$d;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/lifecycle/w<",
            "TT;>.d;)V"
        }
    .end annotation

    iget-boolean v0, p1, Landroidx/lifecycle/w$d;->b:Z

    if-nez v0, :cond_5

    goto :goto_16

    :cond_5
    invoke-virtual {p1}, Landroidx/lifecycle/w$d;->h()Z

    move-result v0

    if-nez v0, :cond_10

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroidx/lifecycle/w$d;->d(Z)V

    return-void

    :cond_10
    iget v0, p1, Landroidx/lifecycle/w$d;->c:I

    iget v1, p0, Landroidx/lifecycle/w;->g:I

    if-lt v0, v1, :cond_17

    :goto_16
    return-void

    :cond_17
    iput v1, p1, Landroidx/lifecycle/w$d;->c:I

    iget-object p1, p1, Landroidx/lifecycle/w$d;->a:Landroidx/lifecycle/y;

    iget-object v0, p0, Landroidx/lifecycle/w;->e:Ljava/lang/Object;

    invoke-interface {p1, v0}, Landroidx/lifecycle/y;->a(Ljava/lang/Object;)V

    return-void
.end method

.method public final c(Landroidx/lifecycle/w$d;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/lifecycle/w<",
            "TT;>.d;)V"
        }
    .end annotation

    iget-boolean v0, p0, Landroidx/lifecycle/w;->h:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_8

    iput-boolean v1, p0, Landroidx/lifecycle/w;->i:Z

    return-void

    :cond_8
    iput-boolean v1, p0, Landroidx/lifecycle/w;->h:Z

    :cond_a
    const/4 v0, 0x0

    iput-boolean v0, p0, Landroidx/lifecycle/w;->i:Z

    if-eqz p1, :cond_14

    invoke-virtual {p0, p1}, Landroidx/lifecycle/w;->b(Landroidx/lifecycle/w$d;)V

    const/4 p1, 0x0

    goto :goto_3e

    :cond_14
    iget-object v1, p0, Landroidx/lifecycle/w;->b:Lp/b;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v2, Lp/b$d;

    invoke-direct {v2, v1}, Lp/b$d;-><init>(Lp/b;)V

    iget-object v1, v1, Lp/b;->c:Ljava/util/WeakHashMap;

    sget-object v3, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {v1, v2, v3}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_25
    invoke-virtual {v2}, Lp/b$d;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3e

    invoke-virtual {v2}, Lp/b$d;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/lifecycle/w$d;

    invoke-virtual {p0, v1}, Landroidx/lifecycle/w;->b(Landroidx/lifecycle/w$d;)V

    iget-boolean v1, p0, Landroidx/lifecycle/w;->i:Z

    if-eqz v1, :cond_25

    :cond_3e
    :goto_3e
    iget-boolean v1, p0, Landroidx/lifecycle/w;->i:Z

    if-nez v1, :cond_a

    iput-boolean v0, p0, Landroidx/lifecycle/w;->h:Z

    return-void
.end method

.method public final d()Ljava/lang/Object;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    iget-object v0, p0, Landroidx/lifecycle/w;->e:Ljava/lang/Object;

    sget-object v1, Landroidx/lifecycle/w;->k:Ljava/lang/Object;

    if-eq v0, v1, :cond_7

    return-object v0

    :cond_7
    const/4 v0, 0x0

    return-object v0
.end method

.method public final e(Lj1/t;Lstudio/scillarium/ottnavigator/c$k;)V
    .registers 6

    const-string v0, "observe"

    invoke-static {v0}, Landroidx/lifecycle/w;->a(Ljava/lang/String;)V

    invoke-virtual {p1}, Lj1/t;->b()V

    iget-object v0, p1, Lj1/t;->d:Landroidx/lifecycle/t;

    iget-object v0, v0, Landroidx/lifecycle/t;->d:Landroidx/lifecycle/k$b;

    sget-object v1, Landroidx/lifecycle/k$b;->a:Landroidx/lifecycle/k$b;

    if-ne v0, v1, :cond_11

    goto :goto_51

    :cond_11
    new-instance v0, Landroidx/lifecycle/w$c;

    invoke-direct {v0, p0, p1, p2}, Landroidx/lifecycle/w$c;-><init>(Landroidx/lifecycle/w;Landroidx/lifecycle/r;Lstudio/scillarium/ottnavigator/c$k;)V

    iget-object v1, p0, Landroidx/lifecycle/w;->b:Lp/b;

    invoke-virtual {v1, p2}, Lp/b;->a(Ljava/lang/Object;)Lp/b$c;

    move-result-object v2

    if-eqz v2, :cond_21

    iget-object p2, v2, Lp/b$c;->b:Ljava/lang/Object;

    goto :goto_3c

    :cond_21
    new-instance v2, Lp/b$c;

    invoke-direct {v2, p2, v0}, Lp/b$c;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    iget p2, v1, Lp/b;->d:I

    add-int/lit8 p2, p2, 0x1

    iput p2, v1, Lp/b;->d:I

    iget-object p2, v1, Lp/b;->b:Lp/b$c;

    if-nez p2, :cond_35

    iput-object v2, v1, Lp/b;->a:Lp/b$c;

    iput-object v2, v1, Lp/b;->b:Lp/b$c;

    goto :goto_3b

    :cond_35
    iput-object v2, p2, Lp/b$c;->c:Lp/b$c;

    iput-object p2, v2, Lp/b$c;->d:Lp/b$c;

    iput-object v2, v1, Lp/b;->b:Lp/b$c;

    :goto_3b
    const/4 p2, 0x0

    :goto_3c
    check-cast p2, Landroidx/lifecycle/w$d;

    if-eqz p2, :cond_4f

    invoke-virtual {p2, p1}, Landroidx/lifecycle/w$d;->f(Landroidx/lifecycle/r;)Z

    move-result v1

    if-eqz v1, :cond_47

    goto :goto_4f

    :cond_47
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Cannot add the same observer with different lifecycles"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_4f
    :goto_4f
    if-eqz p2, :cond_52

    :goto_51
    return-void

    :cond_52
    invoke-virtual {p1}, Lj1/t;->b()V

    iget-object p1, p1, Lj1/t;->d:Landroidx/lifecycle/t;

    invoke-virtual {p1, v0}, Landroidx/lifecycle/t;->a(Landroidx/lifecycle/q;)V

    return-void
.end method

.method public f()V
    .registers 1

    return-void
.end method

.method public g()V
    .registers 1

    return-void
.end method

.method public h(Landroidx/lifecycle/y;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/lifecycle/y<",
            "-TT;>;)V"
        }
    .end annotation

    const-string v0, "removeObserver"

    invoke-static {v0}, Landroidx/lifecycle/w;->a(Ljava/lang/String;)V

    iget-object v0, p0, Landroidx/lifecycle/w;->b:Lp/b;

    invoke-virtual {v0, p1}, Lp/b;->b(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroidx/lifecycle/w$d;

    if-nez p1, :cond_10

    return-void

    :cond_10
    invoke-virtual {p1}, Landroidx/lifecycle/w$d;->e()V

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroidx/lifecycle/w$d;->d(Z)V

    return-void
.end method

.method public abstract i(Ljava/lang/Object;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation
.end method

###### Class androidx.lifecycle.w.a (androidx.lifecycle.w$a)
.class public final Landroidx/lifecycle/w$a;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Landroidx/lifecycle/w;


# direct methods
.method public constructor <init>(Landroidx/lifecycle/w;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/lifecycle/w$a;->a:Landroidx/lifecycle/w;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 5

    iget-object v0, p0, Landroidx/lifecycle/w$a;->a:Landroidx/lifecycle/w;

    iget-object v0, v0, Landroidx/lifecycle/w;->a:Ljava/lang/Object;

    monitor-enter v0

    :try_start_5
    iget-object v1, p0, Landroidx/lifecycle/w$a;->a:Landroidx/lifecycle/w;

    iget-object v1, v1, Landroidx/lifecycle/w;->f:Ljava/lang/Object;

    iget-object v2, p0, Landroidx/lifecycle/w$a;->a:Landroidx/lifecycle/w;

    sget-object v3, Landroidx/lifecycle/w;->k:Ljava/lang/Object;

    iput-object v3, v2, Landroidx/lifecycle/w;->f:Ljava/lang/Object;

    monitor-exit v0
    :try_end_10
    .catchall {:try_start_5 .. :try_end_10} :catchall_16

    iget-object v0, p0, Landroidx/lifecycle/w$a;->a:Landroidx/lifecycle/w;

    invoke-virtual {v0, v1}, Landroidx/lifecycle/w;->i(Ljava/lang/Object;)V

    return-void

    :catchall_16
    move-exception v1

    :try_start_17
    monitor-exit v0
    :try_end_18
    .catchall {:try_start_17 .. :try_end_18} :catchall_16

    throw v1
.end method

###### Class androidx.lifecycle.w.b (androidx.lifecycle.w$b)
.class public final Landroidx/lifecycle/w$b;
.super Landroidx/lifecycle/w$d;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "b"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroidx/lifecycle/w<",
        "TT;>.d;"
    }
.end annotation


# virtual methods
.method public final h()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

###### Class androidx.lifecycle.w.c (androidx.lifecycle.w$c)
.class public final Landroidx/lifecycle/w$c;
.super Landroidx/lifecycle/w$d;

# interfaces
.implements Landroidx/lifecycle/p;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "c"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroidx/lifecycle/w<",
        "TT;>.d;",
        "Landroidx/lifecycle/p;"
    }
.end annotation


# instance fields
.field public final e:Landroidx/lifecycle/r;

.field public final synthetic f:Landroidx/lifecycle/w;


# direct methods
.method public constructor <init>(Landroidx/lifecycle/w;Landroidx/lifecycle/r;Lstudio/scillarium/ottnavigator/c$k;)V
    .registers 4

    iput-object p1, p0, Landroidx/lifecycle/w$c;->f:Landroidx/lifecycle/w;

    invoke-direct {p0, p1, p3}, Landroidx/lifecycle/w$d;-><init>(Landroidx/lifecycle/w;Landroidx/lifecycle/y;)V

    iput-object p2, p0, Landroidx/lifecycle/w$c;->e:Landroidx/lifecycle/r;

    return-void
.end method


# virtual methods
.method public final e()V
    .registers 2

    iget-object v0, p0, Landroidx/lifecycle/w$c;->e:Landroidx/lifecycle/r;

    invoke-interface {v0}, Landroidx/lifecycle/r;->getLifecycle()Landroidx/lifecycle/k;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroidx/lifecycle/k;->c(Landroidx/lifecycle/q;)V

    return-void
.end method

.method public final f(Landroidx/lifecycle/r;)Z
    .registers 3

    iget-object v0, p0, Landroidx/lifecycle/w$c;->e:Landroidx/lifecycle/r;

    if-ne v0, p1, :cond_6

    const/4 p1, 0x1

    return p1

    :cond_6
    const/4 p1, 0x0

    return p1
.end method

.method public final h()Z
    .registers 3

    iget-object v0, p0, Landroidx/lifecycle/w$c;->e:Landroidx/lifecycle/r;

    invoke-interface {v0}, Landroidx/lifecycle/r;->getLifecycle()Landroidx/lifecycle/k;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/lifecycle/k;->b()Landroidx/lifecycle/k$b;

    move-result-object v0

    sget-object v1, Landroidx/lifecycle/k$b;->d:Landroidx/lifecycle/k$b;

    invoke-virtual {v0, v1}, Landroidx/lifecycle/k$b;->a(Landroidx/lifecycle/k$b;)Z

    move-result v0

    return v0
.end method

.method public final onStateChanged(Landroidx/lifecycle/r;Landroidx/lifecycle/k$a;)V
    .registers 5

    iget-object p1, p0, Landroidx/lifecycle/w$c;->e:Landroidx/lifecycle/r;

    invoke-interface {p1}, Landroidx/lifecycle/r;->getLifecycle()Landroidx/lifecycle/k;

    move-result-object p2

    invoke-virtual {p2}, Landroidx/lifecycle/k;->b()Landroidx/lifecycle/k$b;

    move-result-object p2

    sget-object v0, Landroidx/lifecycle/k$b;->a:Landroidx/lifecycle/k$b;

    if-ne p2, v0, :cond_16

    iget-object p1, p0, Landroidx/lifecycle/w$c;->f:Landroidx/lifecycle/w;

    iget-object p2, p0, Landroidx/lifecycle/w$d;->a:Landroidx/lifecycle/y;

    invoke-virtual {p1, p2}, Landroidx/lifecycle/w;->h(Landroidx/lifecycle/y;)V

    return-void

    :cond_16
    const/4 v0, 0x0

    :goto_17
    if-eq v0, p2, :cond_2c

    invoke-virtual {p0}, Landroidx/lifecycle/w$c;->h()Z

    move-result v0

    invoke-virtual {p0, v0}, Landroidx/lifecycle/w$d;->d(Z)V

    invoke-interface {p1}, Landroidx/lifecycle/r;->getLifecycle()Landroidx/lifecycle/k;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/lifecycle/k;->b()Landroidx/lifecycle/k$b;

    move-result-object v0

    move-object v1, v0

    move-object v0, p2

    move-object p2, v1

    goto :goto_17

    :cond_2c
    return-void
.end method

###### Class androidx.lifecycle.w.d (androidx.lifecycle.w$d)
.class public abstract Landroidx/lifecycle/w$d;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x401
    name = "d"
.end annotation


# instance fields
.field public final a:Landroidx/lifecycle/y;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/lifecycle/y<",
            "-TT;>;"
        }
    .end annotation
.end field

.field public b:Z

.field public c:I

.field public final synthetic d:Landroidx/lifecycle/w;


# direct methods
.method public constructor <init>(Landroidx/lifecycle/w;Landroidx/lifecycle/y;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/lifecycle/y<",
            "-TT;>;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/lifecycle/w$d;->d:Landroidx/lifecycle/w;

    const/4 p1, -0x1

    iput p1, p0, Landroidx/lifecycle/w$d;->c:I

    iput-object p2, p0, Landroidx/lifecycle/w$d;->a:Landroidx/lifecycle/y;

    return-void
.end method


# virtual methods
.method public final d(Z)V
    .registers 7

    iget-boolean v0, p0, Landroidx/lifecycle/w$d;->b:Z

    if-ne p1, v0, :cond_5

    goto :goto_46

    :cond_5
    iput-boolean p1, p0, Landroidx/lifecycle/w$d;->b:Z

    const/4 v0, 0x1

    if-eqz p1, :cond_c

    const/4 p1, 0x1

    goto :goto_d

    :cond_c
    const/4 p1, -0x1

    :goto_d
    iget-object v1, p0, Landroidx/lifecycle/w$d;->d:Landroidx/lifecycle/w;

    iget v2, v1, Landroidx/lifecycle/w;->c:I

    add-int/2addr p1, v2

    iput p1, v1, Landroidx/lifecycle/w;->c:I

    iget-boolean p1, v1, Landroidx/lifecycle/w;->d:Z

    if-eqz p1, :cond_19

    goto :goto_3f

    :cond_19
    iput-boolean v0, v1, Landroidx/lifecycle/w;->d:Z

    :goto_1b
    const/4 p1, 0x0

    :try_start_1c
    iget v3, v1, Landroidx/lifecycle/w;->c:I

    if-eq v2, v3, :cond_3d

    if-nez v2, :cond_26

    if-lez v3, :cond_26

    const/4 v4, 0x1

    goto :goto_27

    :cond_26
    const/4 v4, 0x0

    :goto_27
    if-lez v2, :cond_2d

    if-nez v3, :cond_2d

    const/4 v2, 0x1

    goto :goto_2e

    :cond_2d
    const/4 v2, 0x0

    :goto_2e
    if-eqz v4, :cond_36

    invoke-virtual {v1}, Landroidx/lifecycle/w;->f()V

    goto :goto_3b

    :catchall_34
    move-exception v0

    goto :goto_47

    :cond_36
    if-eqz v2, :cond_3b

    invoke-virtual {v1}, Landroidx/lifecycle/w;->g()V
    :try_end_3b
    .catchall {:try_start_1c .. :try_end_3b} :catchall_34

    :cond_3b
    :goto_3b
    move v2, v3

    goto :goto_1b

    :cond_3d
    iput-boolean p1, v1, Landroidx/lifecycle/w;->d:Z

    :goto_3f
    iget-boolean p1, p0, Landroidx/lifecycle/w$d;->b:Z

    if-eqz p1, :cond_46

    invoke-virtual {v1, p0}, Landroidx/lifecycle/w;->c(Landroidx/lifecycle/w$d;)V

    :cond_46
    :goto_46
    return-void

    :goto_47
    iput-boolean p1, v1, Landroidx/lifecycle/w;->d:Z

    throw v0
.end method

.method public e()V
    .registers 1

    return-void
.end method

.method public f(Landroidx/lifecycle/r;)Z
    .registers 2

    const/4 p1, 0x0

    return p1
.end method

.method public abstract h()Z
.end method
