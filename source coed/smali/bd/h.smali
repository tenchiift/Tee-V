###### Class bd.h (bd.h)
.class public Lbd/h;
.super Lzc/a;

# interfaces
.implements Lbd/g;


# instance fields
.field public final d:Lbd/b;


# direct methods
.method public constructor <init>(Lgc/f;Lbd/b;)V
    .registers 4

    const/4 v0, 0x1

    invoke-direct {p0, p1, v0}, Lzc/a;-><init>(Lgc/f;Z)V

    iput-object p2, p0, Lbd/h;->d:Lbd/b;

    return-void
.end method


# virtual methods
.method public final D(Ljava/util/concurrent/CancellationException;)V
    .registers 4

    iget-object v0, p0, Lbd/h;->d:Lbd/b;

    const/4 v1, 0x1

    invoke-virtual {v0, p1, v1}, Lbd/b;->l(Ljava/lang/Throwable;Z)Z

    invoke-virtual {p0, p1}, Lzc/p1;->C(Ljava/lang/Object;)Z

    return-void
.end method

.method public final a(Ljava/util/concurrent/CancellationException;)V
    .registers 4

    invoke-virtual {p0}, Lzc/p1;->isCancelled()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    :cond_7
    if-nez p1, :cond_13

    new-instance p1, Lzc/k1;

    invoke-virtual {p0}, Lzc/a;->F()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-direct {p1, v0, v1, p0}, Lzc/k1;-><init>(Ljava/lang/String;Ljava/lang/Throwable;Lzc/p1;)V

    :cond_13
    invoke-virtual {p0, p1}, Lbd/h;->D(Ljava/util/concurrent/CancellationException;)V

    return-void
.end method

.method public final b(Lgc/d;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    iget-object v0, p0, Lbd/h;->d:Lbd/b;

    invoke-interface {v0, p1, p2}, Lbd/x;->b(Lgc/d;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final c(Lbd/r;)V
    .registers 3

    iget-object v0, p0, Lbd/h;->d:Lbd/b;

    invoke-virtual {v0, p1}, Lbd/b;->c(Lbd/r;)V

    return-void
.end method

.method public final e(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TE;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    iget-object v0, p0, Lbd/h;->d:Lbd/b;

    invoke-interface {v0, p1}, Lbd/x;->e(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final f()Ljava/lang/Object;
    .registers 2

    iget-object v0, p0, Lbd/h;->d:Lbd/b;

    invoke-virtual {v0}, Lbd/b;->f()Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final g(Ljava/lang/Throwable;)Z
    .registers 4

    iget-object v0, p0, Lbd/h;->d:Lbd/b;

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Lbd/b;->l(Ljava/lang/Throwable;Z)Z

    move-result p1

    return p1
.end method

.method public final j(Ldd/h;)Ljava/lang/Object;
    .registers 3

    iget-object v0, p0, Lbd/h;->d:Lbd/b;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v0, p1}, Lbd/b;->C(Lbd/b;Lic/c;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final n()Z
    .registers 2

    iget-object v0, p0, Lbd/h;->d:Lbd/b;

    invoke-virtual {v0}, Lbd/b;->n()Z

    move-result v0

    return v0
.end method
