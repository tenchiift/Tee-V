###### Class wc.i (wc.i)
.class public final Lwc/i;
.super Lwc/j;

# interfaces
.implements Ljava/util/Iterator;
.implements Lgc/d;
.implements Lqc/a;


# instance fields
.field public a:I

.field public b:Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TT;"
        }
    .end annotation
.end field

.field public c:Ljava/util/Iterator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Iterator<",
            "+TT;>;"
        }
    .end annotation
.end field

.field public d:Lgc/d;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lgc/d<",
            "-",
            "Lcc/r;",
            ">;"
        }
    .end annotation
.end field


# virtual methods
.method public final a(Ljava/lang/Object;Lic/a;)V
    .registers 3

    iput-object p1, p0, Lwc/i;->b:Ljava/lang/Object;

    const/4 p1, 0x3

    iput p1, p0, Lwc/i;->a:I

    iput-object p2, p0, Lwc/i;->d:Lgc/d;

    return-void
.end method

.method public final b(Ljava/util/Iterator;Lt0/n0;)Ljava/lang/Object;
    .registers 4

    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_9

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :cond_9
    iput-object p1, p0, Lwc/i;->c:Ljava/util/Iterator;

    const/4 p1, 0x2

    iput p1, p0, Lwc/i;->a:I

    iput-object p2, p0, Lwc/i;->d:Lgc/d;

    sget-object p1, Lhc/a;->a:Lhc/a;

    return-object p1
.end method

.method public final c()Ljava/lang/RuntimeException;
    .registers 4

    iget v0, p0, Lwc/i;->a:I

    const/4 v1, 0x4

    if-eq v0, v1, :cond_26

    const/4 v1, 0x5

    if-eq v0, v1, :cond_1e

    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Unexpected state of the iterator: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Lwc/i;->a:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    return-object v0

    :cond_1e
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Iterator has failed."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    return-object v0

    :cond_26
    new-instance v0, Ljava/util/NoSuchElementException;

    invoke-direct {v0}, Ljava/util/NoSuchElementException;-><init>()V

    return-object v0
.end method

.method public final getContext()Lgc/f;
    .registers 2

    sget-object v0, Lgc/g;->a:Lgc/g;

    return-object v0
.end method

.method public final hasNext()Z
    .registers 5

    :goto_0
    iget v0, p0, Lwc/i;->a:I

    const/4 v1, 0x0

    if-eqz v0, :cond_26

    const/4 v2, 0x2

    const/4 v3, 0x1

    if-eq v0, v3, :cond_19

    if-eq v0, v2, :cond_18

    const/4 v1, 0x3

    if-eq v0, v1, :cond_18

    const/4 v1, 0x4

    if-ne v0, v1, :cond_13

    const/4 v0, 0x0

    return v0

    :cond_13
    invoke-virtual {p0}, Lwc/i;->c()Ljava/lang/RuntimeException;

    move-result-object v0

    throw v0

    :cond_18
    return v3

    :cond_19
    iget-object v0, p0, Lwc/i;->c:Ljava/util/Iterator;

    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_24

    iput v2, p0, Lwc/i;->a:I

    return v3

    :cond_24
    iput-object v1, p0, Lwc/i;->c:Ljava/util/Iterator;

    :cond_26
    const/4 v0, 0x5

    iput v0, p0, Lwc/i;->a:I

    iget-object v0, p0, Lwc/i;->d:Lgc/d;

    iput-object v1, p0, Lwc/i;->d:Lgc/d;

    sget-object v1, Lcc/r;->a:Lcc/r;

    invoke-interface {v0, v1}, Lgc/d;->resumeWith(Ljava/lang/Object;)V

    goto :goto_0
.end method

.method public final next()Ljava/lang/Object;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    iget v0, p0, Lwc/i;->a:I

    if-eqz v0, :cond_24

    const/4 v1, 0x1

    if-eq v0, v1, :cond_24

    const/4 v2, 0x2

    if-eq v0, v2, :cond_1b

    const/4 v1, 0x3

    if-ne v0, v1, :cond_16

    const/4 v0, 0x0

    iput v0, p0, Lwc/i;->a:I

    iget-object v0, p0, Lwc/i;->b:Ljava/lang/Object;

    const/4 v1, 0x0

    iput-object v1, p0, Lwc/i;->b:Ljava/lang/Object;

    return-object v0

    :cond_16
    invoke-virtual {p0}, Lwc/i;->c()Ljava/lang/RuntimeException;

    move-result-object v0

    throw v0

    :cond_1b
    iput v1, p0, Lwc/i;->a:I

    iget-object v0, p0, Lwc/i;->c:Ljava/util/Iterator;

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    return-object v0

    :cond_24
    invoke-virtual {p0}, Lwc/i;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2f

    invoke-virtual {p0}, Lwc/i;->next()Ljava/lang/Object;

    move-result-object v0

    return-object v0

    :cond_2f
    new-instance v0, Ljava/util/NoSuchElementException;

    invoke-direct {v0}, Ljava/util/NoSuchElementException;-><init>()V

    throw v0
.end method

.method public final remove()V
    .registers 3

    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "Operation is not supported for read-only collection"

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final resumeWith(Ljava/lang/Object;)V
    .registers 2

    invoke-static {p1}, Lcc/l;->a(Ljava/lang/Object;)V

    const/4 p1, 0x4

    iput p1, p0, Lwc/i;->a:I

    return-void
.end method
