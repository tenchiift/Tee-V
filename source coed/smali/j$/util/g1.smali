###### Class j$.util.g1 (j$.util.g1)
.class public final Lj$/util/g1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/util/Iterator;
.implements Ljava/util/function/Consumer;


# instance fields
.field public a:Z

.field public b:Ljava/lang/Object;

.field public final synthetic c:Lj$/util/Spliterator;


# direct methods
.method public constructor <init>(Lj$/util/Spliterator;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lj$/util/g1;->c:Lj$/util/Spliterator;

    const/4 p1, 0x0

    iput-boolean p1, p0, Lj$/util/g1;->a:Z

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 3

    const/4 v0, 0x1

    iput-boolean v0, p0, Lj$/util/g1;->a:Z

    iput-object p1, p0, Lj$/util/g1;->b:Ljava/lang/Object;

    return-void
.end method

.method public final synthetic andThen(Ljava/util/function/Consumer;)Ljava/util/function/Consumer;
    .registers 2

    invoke-static {p0, p1}, Lj$/com/android/tools/r8/a;->c(Ljava/util/function/Consumer;Ljava/util/function/Consumer;)Lj$/util/concurrent/t;

    move-result-object p1

    return-object p1
.end method

.method public final hasNext()Z
    .registers 2

    iget-boolean v0, p0, Lj$/util/g1;->a:Z

    if-nez v0, :cond_9

    iget-object v0, p0, Lj$/util/g1;->c:Lj$/util/Spliterator;

    invoke-interface {v0, p0}, Lj$/util/Spliterator;->tryAdvance(Ljava/util/function/Consumer;)Z

    :cond_9
    iget-boolean v0, p0, Lj$/util/g1;->a:Z

    return v0
.end method

.method public final next()Ljava/lang/Object;
    .registers 2

    iget-boolean v0, p0, Lj$/util/g1;->a:Z

    if-nez v0, :cond_11

    invoke-virtual {p0}, Lj$/util/g1;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_b

    goto :goto_11

    :cond_b
    new-instance v0, Ljava/util/NoSuchElementException;

    invoke-direct {v0}, Ljava/util/NoSuchElementException;-><init>()V

    throw v0

    :cond_11
    :goto_11
    const/4 v0, 0x0

    iput-boolean v0, p0, Lj$/util/g1;->a:Z

    iget-object v0, p0, Lj$/util/g1;->b:Ljava/lang/Object;

    return-object v0
.end method
