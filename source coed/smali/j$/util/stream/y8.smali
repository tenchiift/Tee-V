###### Class j$.util.stream.y8 (j$.util.stream.y8)
.class public final Lj$/util/stream/y8;
.super Lj$/util/stream/z8;

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final e:Ljava/util/function/Predicate;

.field public f:Ljava/lang/Object;

.field public final synthetic g:I


# direct methods
.method public constructor <init>(Lj$/util/Spliterator;Lj$/util/stream/y8;I)V
    .registers 4

    iput p3, p0, Lj$/util/stream/y8;->g:I

    invoke-direct {p0, p1, p2}, Lj$/util/stream/z8;-><init>(Lj$/util/Spliterator;Lj$/util/stream/z8;)V

    iget-object p1, p2, Lj$/util/stream/y8;->e:Ljava/util/function/Predicate;

    iput-object p1, p0, Lj$/util/stream/y8;->e:Ljava/util/function/Predicate;

    return-void
.end method

.method public constructor <init>(Lj$/util/Spliterator;Ljava/util/function/Predicate;I)V
    .registers 4

    iput p3, p0, Lj$/util/stream/y8;->g:I

    invoke-direct {p0, p1}, Lj$/util/stream/z8;-><init>(Lj$/util/Spliterator;)V

    iput-object p2, p0, Lj$/util/stream/y8;->e:Ljava/util/function/Predicate;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 3

    iget v0, p0, Lj$/util/stream/z8;->d:I

    add-int/lit8 v0, v0, 0x1

    and-int/lit8 v0, v0, 0x3f

    iput v0, p0, Lj$/util/stream/z8;->d:I

    iput-object p1, p0, Lj$/util/stream/y8;->f:Ljava/lang/Object;

    return-void
.end method

.method public final synthetic andThen(Ljava/util/function/Consumer;)Ljava/util/function/Consumer;
    .registers 2

    invoke-static {p0, p1}, Lj$/com/android/tools/r8/a;->c(Ljava/util/function/Consumer;Ljava/util/function/Consumer;)Lj$/util/concurrent/t;

    move-result-object p1

    return-object p1
.end method

.method public final b(Lj$/util/Spliterator;)Lj$/util/Spliterator;
    .registers 4

    iget v0, p0, Lj$/util/stream/y8;->g:I

    packed-switch v0, :pswitch_data_14

    new-instance v0, Lj$/util/stream/y8;

    const/4 v1, 0x1

    invoke-direct {v0, p1, p0, v1}, Lj$/util/stream/y8;-><init>(Lj$/util/Spliterator;Lj$/util/stream/y8;I)V

    return-object v0

    :pswitch_c
    new-instance v0, Lj$/util/stream/y8;

    const/4 v1, 0x0

    invoke-direct {v0, p1, p0, v1}, Lj$/util/stream/y8;-><init>(Lj$/util/Spliterator;Lj$/util/stream/y8;I)V

    return-object v0

    nop

    :pswitch_data_14
    .packed-switch 0x0
        :pswitch_c
    .end packed-switch
.end method

.method public final tryAdvance(Ljava/util/function/Consumer;)Z
    .registers 8

    iget v0, p0, Lj$/util/stream/y8;->g:I

    packed-switch v0, :pswitch_data_6c

    iget-boolean v0, p0, Lj$/util/stream/z8;->c:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_28

    invoke-virtual {p0}, Lj$/util/stream/z8;->a()Z

    move-result v0

    if-eqz v0, :cond_28

    iget-object v0, p0, Lj$/util/stream/z8;->a:Lj$/util/Spliterator;

    invoke-interface {v0, p0}, Lj$/util/Spliterator;->tryAdvance(Ljava/util/function/Consumer;)Z

    move-result v0

    if-eqz v0, :cond_28

    iget-object v0, p0, Lj$/util/stream/y8;->e:Ljava/util/function/Predicate;

    iget-object v2, p0, Lj$/util/stream/y8;->f:Ljava/lang/Object;

    invoke-interface {v0, v2}, Ljava/util/function/Predicate;->test(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_29

    iget-object v0, p0, Lj$/util/stream/y8;->f:Ljava/lang/Object;

    invoke-interface {p1, v0}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    goto :goto_34

    :cond_28
    const/4 v0, 0x1

    :cond_29
    const/4 p1, 0x0

    iput-boolean p1, p0, Lj$/util/stream/z8;->c:Z

    if-nez v0, :cond_33

    iget-object v0, p0, Lj$/util/stream/z8;->b:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    :cond_33
    const/4 v1, 0x0

    :goto_34
    return v1

    :pswitch_35
    iget-boolean v0, p0, Lj$/util/stream/z8;->c:Z

    iget-object v1, p0, Lj$/util/stream/z8;->a:Lj$/util/Spliterator;

    if-eqz v0, :cond_66

    const/4 v0, 0x0

    iput-boolean v0, p0, Lj$/util/stream/z8;->c:Z

    :goto_3e
    invoke-interface {v1, p0}, Lj$/util/Spliterator;->tryAdvance(Ljava/util/function/Consumer;)Z

    move-result v2

    const/4 v3, 0x1

    if-eqz v2, :cond_57

    invoke-virtual {p0}, Lj$/util/stream/z8;->a()Z

    move-result v4

    if-eqz v4, :cond_57

    iget-object v4, p0, Lj$/util/stream/y8;->e:Ljava/util/function/Predicate;

    iget-object v5, p0, Lj$/util/stream/y8;->f:Ljava/lang/Object;

    invoke-interface {v4, v5}, Ljava/util/function/Predicate;->test(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_57

    const/4 v0, 0x1

    goto :goto_3e

    :cond_57
    if-eqz v2, :cond_6a

    if-eqz v0, :cond_60

    iget-object v0, p0, Lj$/util/stream/z8;->b:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0, v3}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    :cond_60
    iget-object v0, p0, Lj$/util/stream/y8;->f:Ljava/lang/Object;

    invoke-interface {p1, v0}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    goto :goto_6a

    :cond_66
    invoke-interface {v1, p1}, Lj$/util/Spliterator;->tryAdvance(Ljava/util/function/Consumer;)Z

    move-result v2

    :cond_6a
    :goto_6a
    return v2

    nop

    :pswitch_data_6c
    .packed-switch 0x0
        :pswitch_35
    .end packed-switch
.end method

.method public trySplit()Lj$/util/Spliterator;
    .registers 2

    iget v0, p0, Lj$/util/stream/y8;->g:I

    packed-switch v0, :pswitch_data_1a

    invoke-super {p0}, Lj$/util/stream/z8;->trySplit()Lj$/util/Spliterator;

    move-result-object v0

    return-object v0

    :pswitch_a
    iget-object v0, p0, Lj$/util/stream/z8;->b:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_14

    const/4 v0, 0x0

    goto :goto_18

    :cond_14
    invoke-super {p0}, Lj$/util/stream/z8;->trySplit()Lj$/util/Spliterator;

    move-result-object v0

    :goto_18
    return-object v0

    nop

    :pswitch_data_1a
    .packed-switch 0x1
        :pswitch_a
    .end packed-switch
.end method
