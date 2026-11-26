###### Class d7.o (d7.o)
.class public final Ld7/o;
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


# instance fields
.field public final a:Ld7/b;

.field public final b:Ld7/k;

.field public final c:Ld7/o$b;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ld7/o$b<",
            "TT;>;"
        }
    .end annotation
.end field

.field public final d:Ljava/util/concurrent/CopyOnWriteArraySet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/CopyOnWriteArraySet<",
            "Ld7/o$c<",
            "TT;>;>;"
        }
    .end annotation
.end field

.field public final e:Ljava/util/ArrayDeque;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayDeque<",
            "Ljava/lang/Runnable;",
            ">;"
        }
    .end annotation
.end field

.field public final f:Ljava/util/ArrayDeque;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayDeque<",
            "Ljava/lang/Runnable;",
            ">;"
        }
    .end annotation
.end field

.field public g:Z


# direct methods
.method public constructor <init>(Landroid/os/Looper;Ld7/b;Ld7/o$b;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/os/Looper;",
            "Ld7/b;",
            "Ld7/o$b<",
            "TT;>;)V"
        }
    .end annotation

    new-instance v0, Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArraySet;-><init>()V

    invoke-direct {p0, v0, p1, p2, p3}, Ld7/o;-><init>(Ljava/util/concurrent/CopyOnWriteArraySet;Landroid/os/Looper;Ld7/b;Ld7/o$b;)V

    return-void
.end method

.method public constructor <init>(Ljava/util/concurrent/CopyOnWriteArraySet;Landroid/os/Looper;Ld7/b;Ld7/o$b;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/concurrent/CopyOnWriteArraySet<",
            "Ld7/o$c<",
            "TT;>;>;",
            "Landroid/os/Looper;",
            "Ld7/b;",
            "Ld7/o$b<",
            "TT;>;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p3, p0, Ld7/o;->a:Ld7/b;

    iput-object p1, p0, Ld7/o;->d:Ljava/util/concurrent/CopyOnWriteArraySet;

    iput-object p4, p0, Ld7/o;->c:Ld7/o$b;

    new-instance p1, Ljava/util/ArrayDeque;

    invoke-direct {p1}, Ljava/util/ArrayDeque;-><init>()V

    iput-object p1, p0, Ld7/o;->e:Ljava/util/ArrayDeque;

    new-instance p1, Ljava/util/ArrayDeque;

    invoke-direct {p1}, Ljava/util/ArrayDeque;-><init>()V

    iput-object p1, p0, Ld7/o;->f:Ljava/util/ArrayDeque;

    new-instance p1, Ld7/n;

    invoke-direct {p1, p0}, Ld7/n;-><init>(Ld7/o;)V

    invoke-interface {p3, p2, p1}, Ld7/b;->b(Landroid/os/Looper;Landroid/os/Handler$Callback;)Ld7/e0;

    move-result-object p1

    iput-object p1, p0, Ld7/o;->b:Ld7/k;

    return-void
.end method


# virtual methods
.method public final a()V
    .registers 4

    iget-object v0, p0, Ld7/o;->f:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_9

    goto :goto_37

    :cond_9
    iget-object v1, p0, Ld7/o;->b:Ld7/k;

    invoke-interface {v1}, Ld7/k;->a()Z

    move-result v2

    if-nez v2, :cond_19

    const/4 v2, 0x0

    invoke-interface {v1, v2}, Ld7/k;->b(I)Ld7/e0$a;

    move-result-object v2

    invoke-interface {v1, v2}, Ld7/k;->g(Ld7/k$a;)Z

    :cond_19
    iget-object v1, p0, Ld7/o;->e:Ljava/util/ArrayDeque;

    invoke-virtual {v1}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v2

    invoke-virtual {v1, v0}, Ljava/util/ArrayDeque;->addAll(Ljava/util/Collection;)Z

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->clear()V

    if-nez v2, :cond_28

    goto :goto_37

    :cond_28
    :goto_28
    invoke-virtual {v1}, Ljava/util/ArrayDeque;->peekFirst()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Runnable;

    if-eqz v0, :cond_37

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    invoke-virtual {v1, v0}, Ljava/util/ArrayDeque;->removeFirstOccurrence(Ljava/lang/Object;)Z

    goto :goto_28

    :cond_37
    :goto_37
    return-void
.end method

.method public final b(ILd7/o$a;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ld7/o$a<",
            "TT;>;)V"
        }
    .end annotation

    new-instance v0, Ljava/util/concurrent/CopyOnWriteArraySet;

    iget-object v1, p0, Ld7/o;->d:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-direct {v0, v1}, Ljava/util/concurrent/CopyOnWriteArraySet;-><init>(Ljava/util/Collection;)V

    new-instance v1, Ld7/m;

    invoke-direct {v1, v0, p1, p2}, Ld7/m;-><init>(Ljava/util/concurrent/CopyOnWriteArraySet;ILd7/o$a;)V

    iget-object p1, p0, Ld7/o;->f:Ljava/util/ArrayDeque;

    invoke-virtual {p1, v1}, Ljava/util/ArrayDeque;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public final c(Lc5/g1$d;)V
    .registers 8

    iget-object v0, p0, Ld7/o;->d:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArraySet;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_6
    :goto_6
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_32

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ld7/o$c;

    iget-object v3, v2, Ld7/o$c;->a:Ljava/lang/Object;

    invoke-virtual {v3, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_6

    const/4 v3, 0x1

    iput-boolean v3, v2, Ld7/o$c;->d:Z

    iget-boolean v3, v2, Ld7/o$c;->c:Z

    if-eqz v3, :cond_2e

    iget-object v3, v2, Ld7/o$c;->a:Ljava/lang/Object;

    iget-object v4, v2, Ld7/o$c;->b:Ld7/i$a;

    invoke-virtual {v4}, Ld7/i$a;->b()Ld7/i;

    move-result-object v4

    iget-object v5, p0, Ld7/o;->c:Ld7/o$b;

    invoke-interface {v5, v3, v4}, Ld7/o$b;->a(Ljava/lang/Object;Ld7/i;)V

    :cond_2e
    invoke-virtual {v0, v2}, Ljava/util/concurrent/CopyOnWriteArraySet;->remove(Ljava/lang/Object;)Z

    goto :goto_6

    :cond_32
    return-void
.end method

###### Class d7.o.a (d7.o$a)
.class public interface abstract Ld7/o$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# virtual methods
.method public abstract invoke(Ljava/lang/Object;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation
.end method

###### Class d7.o.b (d7.o$b)
.class public interface abstract Ld7/o$b;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "b"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# virtual methods
.method public abstract a(Ljava/lang/Object;Ld7/i;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;",
            "Ld7/i;",
            ")V"
        }
    .end annotation
.end method

###### Class d7.o.c (d7.o$c)
.class public final Ld7/o$c;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "c"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# instance fields
.field public final a:Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TT;"
        }
    .end annotation

    .annotation runtime Ljavax/annotation/Nonnull;
    .end annotation
.end field

.field public b:Ld7/i$a;

.field public c:Z

.field public d:Z


# direct methods
.method public constructor <init>(Ljava/lang/Object;)V
    .registers 2
    .param p1    # Ljava/lang/Object;
        .annotation runtime Ljavax/annotation/Nonnull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ld7/o$c;->a:Ljava/lang/Object;

    new-instance p1, Ld7/i$a;

    invoke-direct {p1}, Ld7/i$a;-><init>()V

    iput-object p1, p0, Ld7/o$c;->b:Ld7/i$a;

    return-void
.end method


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .registers 4

    if-ne p0, p1, :cond_4

    const/4 p1, 0x1

    return p1

    :cond_4
    if-eqz p1, :cond_1a

    const-class v0, Ld7/o$c;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    if-eq v0, v1, :cond_f

    goto :goto_1a

    :cond_f
    check-cast p1, Ld7/o$c;

    iget-object p1, p1, Ld7/o$c;->a:Ljava/lang/Object;

    iget-object v0, p0, Ld7/o$c;->a:Ljava/lang/Object;

    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    return p1

    :cond_1a
    :goto_1a
    const/4 p1, 0x0

    return p1
.end method

.method public final hashCode()I
    .registers 2

    iget-object v0, p0, Ld7/o$c;->a:Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    return v0
.end method

###### Class d7.m (d7.m)
.class public final synthetic Ld7/m;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Ljava/util/concurrent/CopyOnWriteArraySet;

.field public final synthetic b:I

.field public final synthetic c:Ld7/o$a;


# direct methods
.method public synthetic constructor <init>(Ljava/util/concurrent/CopyOnWriteArraySet;ILd7/o$a;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ld7/m;->a:Ljava/util/concurrent/CopyOnWriteArraySet;

    iput p2, p0, Ld7/m;->b:I

    iput-object p3, p0, Ld7/m;->c:Ld7/o$a;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 5

    iget-object v0, p0, Ld7/m;->a:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArraySet;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_6
    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2b

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ld7/o$c;

    iget-boolean v2, v1, Ld7/o$c;->d:Z

    if-nez v2, :cond_6

    const/4 v2, -0x1

    iget v3, p0, Ld7/m;->b:I

    if-eq v3, v2, :cond_20

    iget-object v2, v1, Ld7/o$c;->b:Ld7/i$a;

    invoke-virtual {v2, v3}, Ld7/i$a;->a(I)V

    :cond_20
    const/4 v2, 0x1

    iput-boolean v2, v1, Ld7/o$c;->c:Z

    iget-object v1, v1, Ld7/o$c;->a:Ljava/lang/Object;

    iget-object v2, p0, Ld7/m;->c:Ld7/o$a;

    invoke-interface {v2, v1}, Ld7/o$a;->invoke(Ljava/lang/Object;)V

    goto :goto_6

    :cond_2b
    return-void
.end method

###### Class d7.n (d7.n)
.class public final synthetic Ld7/n;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/os/Handler$Callback;


# instance fields
.field public final synthetic a:Ld7/o;


# direct methods
.method public synthetic constructor <init>(Ld7/o;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ld7/n;->a:Ld7/o;

    return-void
.end method


# virtual methods
.method public final handleMessage(Landroid/os/Message;)Z
    .registers 7

    iget-object p1, p0, Ld7/n;->a:Ld7/o;

    iget-object v0, p1, Ld7/o;->d:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArraySet;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_8
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3b

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ld7/o$c;

    iget-object v2, p1, Ld7/o;->c:Ld7/o$b;

    iget-boolean v3, v1, Ld7/o$c;->d:Z

    if-nez v3, :cond_33

    iget-boolean v3, v1, Ld7/o$c;->c:Z

    if-eqz v3, :cond_33

    iget-object v3, v1, Ld7/o$c;->b:Ld7/i$a;

    invoke-virtual {v3}, Ld7/i$a;->b()Ld7/i;

    move-result-object v3

    new-instance v4, Ld7/i$a;

    invoke-direct {v4}, Ld7/i$a;-><init>()V

    iput-object v4, v1, Ld7/o$c;->b:Ld7/i$a;

    const/4 v4, 0x0

    iput-boolean v4, v1, Ld7/o$c;->c:Z

    iget-object v1, v1, Ld7/o$c;->a:Ljava/lang/Object;

    invoke-interface {v2, v1, v3}, Ld7/o$b;->a(Ljava/lang/Object;Ld7/i;)V

    :cond_33
    iget-object v1, p1, Ld7/o;->b:Ld7/k;

    invoke-interface {v1}, Ld7/k;->a()Z

    move-result v1

    if-eqz v1, :cond_8

    :cond_3b
    const/4 p1, 0x1

    return p1
.end method
