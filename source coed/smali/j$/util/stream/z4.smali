###### Class j$.util.stream.z4 (j$.util.stream.z4)
.class public final Lj$/util/stream/z4;
.super Lj$/util/stream/i5;


# instance fields
.field public final synthetic b:I

.field public c:Z

.field public final d:Ljava/lang/Object;

.field public final synthetic e:Lj$/util/stream/a;


# direct methods
.method public constructor <init>(Lj$/util/stream/g1;Lj$/util/stream/m5;)V
    .registers 4

    const/4 v0, 0x0

    iput v0, p0, Lj$/util/stream/z4;->b:I

    iput-object p1, p0, Lj$/util/stream/z4;->e:Lj$/util/stream/a;

    invoke-direct {p0, p2}, Lj$/util/stream/i5;-><init>(Lj$/util/stream/m5;)V

    iget-object p1, p0, Lj$/util/stream/i5;->a:Lj$/util/stream/m5;

    invoke-static {p1}, Lj$/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance p2, Lj$/util/n0;

    const/4 v0, 0x1

    invoke-direct {p2, p1, v0}, Lj$/util/n0;-><init>(Ljava/util/function/Consumer;I)V

    iput-object p2, p0, Lj$/util/stream/z4;->d:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Lj$/util/stream/v0;Lj$/util/stream/m5;)V
    .registers 4

    const/4 v0, 0x1

    iput v0, p0, Lj$/util/stream/z4;->b:I

    iput-object p1, p0, Lj$/util/stream/z4;->e:Lj$/util/stream/a;

    invoke-direct {p0, p2}, Lj$/util/stream/i5;-><init>(Lj$/util/stream/m5;)V

    iget-object p1, p0, Lj$/util/stream/i5;->a:Lj$/util/stream/m5;

    invoke-static {p1}, Lj$/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance p2, Lj$/util/j0;

    invoke-direct {p2, p1, v0}, Lj$/util/j0;-><init>(Ljava/util/function/Consumer;I)V

    iput-object p2, p0, Lj$/util/stream/z4;->d:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Lj$/util/stream/x;Lj$/util/stream/m5;)V
    .registers 4

    const/4 v0, 0x2

    iput v0, p0, Lj$/util/stream/z4;->b:I

    iput-object p1, p0, Lj$/util/stream/z4;->e:Lj$/util/stream/a;

    invoke-direct {p0, p2}, Lj$/util/stream/i5;-><init>(Lj$/util/stream/m5;)V

    iget-object p1, p0, Lj$/util/stream/i5;->a:Lj$/util/stream/m5;

    invoke-static {p1}, Lj$/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance p2, Lj$/util/f0;

    const/4 v0, 0x1

    invoke-direct {p2, p1, v0}, Lj$/util/f0;-><init>(Ljava/util/function/Consumer;I)V

    iput-object p2, p0, Lj$/util/stream/z4;->d:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 5

    iget v0, p0, Lj$/util/stream/z4;->b:I

    packed-switch v0, :pswitch_data_de

    iget-object v0, p0, Lj$/util/stream/z4;->d:Ljava/lang/Object;

    check-cast v0, Lj$/util/f0;

    iget-object v1, p0, Lj$/util/stream/z4;->e:Lj$/util/stream/a;

    check-cast v1, Lj$/util/stream/x;

    iget-object v1, v1, Lj$/util/stream/x;->t:Ljava/lang/Object;

    check-cast v1, Lj$/util/q;

    invoke-interface {v1, p1}, Ljava/util/function/Function;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lj$/util/stream/e0;

    if-eqz p1, :cond_47

    :try_start_19
    iget-boolean v1, p0, Lj$/util/stream/z4;->c:Z

    if-nez v1, :cond_27

    invoke-interface {p1}, Lj$/util/stream/e0;->sequential()Lj$/util/stream/e0;

    move-result-object v1

    invoke-interface {v1, v0}, Lj$/util/stream/e0;->forEach(Ljava/util/function/DoubleConsumer;)V

    goto :goto_47

    :catchall_25
    move-exception v0

    goto :goto_3e

    :cond_27
    invoke-interface {p1}, Lj$/util/stream/e0;->sequential()Lj$/util/stream/e0;

    move-result-object v1

    invoke-interface {v1}, Lj$/util/stream/e0;->spliterator()Lj$/util/v0;

    move-result-object v1

    :cond_2f
    iget-object v2, p0, Lj$/util/stream/i5;->a:Lj$/util/stream/m5;

    invoke-interface {v2}, Lj$/util/stream/m5;->e()Z

    move-result v2

    if-nez v2, :cond_47

    invoke-interface {v1, v0}, Lj$/util/v0;->tryAdvance(Ljava/util/function/DoubleConsumer;)Z

    move-result v2
    :try_end_3b
    .catchall {:try_start_19 .. :try_end_3b} :catchall_25

    if-nez v2, :cond_2f

    goto :goto_47

    :goto_3e
    :try_start_3e
    invoke-interface {p1}, Ljava/lang/AutoCloseable;->close()V
    :try_end_41
    .catchall {:try_start_3e .. :try_end_41} :catchall_42

    goto :goto_46

    :catchall_42
    move-exception p1

    invoke-virtual {v0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_46
    throw v0

    :cond_47
    :goto_47
    if-eqz p1, :cond_4c

    invoke-interface {p1}, Ljava/lang/AutoCloseable;->close()V

    :cond_4c
    return-void

    :pswitch_4d
    iget-object v0, p0, Lj$/util/stream/z4;->d:Ljava/lang/Object;

    check-cast v0, Lj$/util/j0;

    iget-object v1, p0, Lj$/util/stream/z4;->e:Lj$/util/stream/a;

    check-cast v1, Lj$/util/stream/v0;

    iget-object v1, v1, Lj$/util/stream/v0;->t:Ljava/lang/Object;

    check-cast v1, Lj$/util/q;

    invoke-interface {v1, p1}, Ljava/util/function/Function;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lj$/util/stream/IntStream;

    if-eqz p1, :cond_8f

    :try_start_61
    iget-boolean v1, p0, Lj$/util/stream/z4;->c:Z

    if-nez v1, :cond_6f

    invoke-interface {p1}, Lj$/util/stream/IntStream;->sequential()Lj$/util/stream/IntStream;

    move-result-object v1

    invoke-interface {v1, v0}, Lj$/util/stream/IntStream;->forEach(Ljava/util/function/IntConsumer;)V

    goto :goto_8f

    :catchall_6d
    move-exception v0

    goto :goto_86

    :cond_6f
    invoke-interface {p1}, Lj$/util/stream/IntStream;->sequential()Lj$/util/stream/IntStream;

    move-result-object v1

    invoke-interface {v1}, Lj$/util/stream/IntStream;->spliterator()Lj$/util/y0;

    move-result-object v1

    :cond_77
    iget-object v2, p0, Lj$/util/stream/i5;->a:Lj$/util/stream/m5;

    invoke-interface {v2}, Lj$/util/stream/m5;->e()Z

    move-result v2

    if-nez v2, :cond_8f

    invoke-interface {v1, v0}, Lj$/util/y0;->tryAdvance(Ljava/util/function/IntConsumer;)Z

    move-result v2
    :try_end_83
    .catchall {:try_start_61 .. :try_end_83} :catchall_6d

    if-nez v2, :cond_77

    goto :goto_8f

    :goto_86
    :try_start_86
    invoke-interface {p1}, Ljava/lang/AutoCloseable;->close()V
    :try_end_89
    .catchall {:try_start_86 .. :try_end_89} :catchall_8a

    goto :goto_8e

    :catchall_8a
    move-exception p1

    invoke-virtual {v0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_8e
    throw v0

    :cond_8f
    :goto_8f
    if-eqz p1, :cond_94

    invoke-interface {p1}, Ljava/lang/AutoCloseable;->close()V

    :cond_94
    return-void

    :pswitch_95
    iget-object v0, p0, Lj$/util/stream/z4;->d:Ljava/lang/Object;

    check-cast v0, Lj$/util/n0;

    iget-object v1, p0, Lj$/util/stream/z4;->e:Lj$/util/stream/a;

    check-cast v1, Lj$/util/stream/g1;

    iget-object v1, v1, Lj$/util/stream/g1;->t:Ljava/lang/Object;

    check-cast v1, Lj$/util/q;

    invoke-interface {v1, p1}, Ljava/util/function/Function;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lj$/util/stream/n1;

    if-eqz p1, :cond_d7

    :try_start_a9
    iget-boolean v1, p0, Lj$/util/stream/z4;->c:Z

    if-nez v1, :cond_b7

    invoke-interface {p1}, Lj$/util/stream/n1;->sequential()Lj$/util/stream/n1;

    move-result-object v1

    invoke-interface {v1, v0}, Lj$/util/stream/n1;->forEach(Ljava/util/function/LongConsumer;)V

    goto :goto_d7

    :catchall_b5
    move-exception v0

    goto :goto_ce

    :cond_b7
    invoke-interface {p1}, Lj$/util/stream/n1;->sequential()Lj$/util/stream/n1;

    move-result-object v1

    invoke-interface {v1}, Lj$/util/stream/n1;->spliterator()Lj$/util/b1;

    move-result-object v1

    :cond_bf
    iget-object v2, p0, Lj$/util/stream/i5;->a:Lj$/util/stream/m5;

    invoke-interface {v2}, Lj$/util/stream/m5;->e()Z

    move-result v2

    if-nez v2, :cond_d7

    invoke-interface {v1, v0}, Lj$/util/b1;->tryAdvance(Ljava/util/function/LongConsumer;)Z

    move-result v2
    :try_end_cb
    .catchall {:try_start_a9 .. :try_end_cb} :catchall_b5

    if-nez v2, :cond_bf

    goto :goto_d7

    :goto_ce
    :try_start_ce
    invoke-interface {p1}, Ljava/lang/AutoCloseable;->close()V
    :try_end_d1
    .catchall {:try_start_ce .. :try_end_d1} :catchall_d2

    goto :goto_d6

    :catchall_d2
    move-exception p1

    invoke-virtual {v0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_d6
    throw v0

    :cond_d7
    :goto_d7
    if-eqz p1, :cond_dc

    invoke-interface {p1}, Ljava/lang/AutoCloseable;->close()V

    :cond_dc
    return-void

    nop

    :pswitch_data_de
    .packed-switch 0x0
        :pswitch_95
        :pswitch_4d
    .end packed-switch
.end method

.method public final c(J)V
    .registers 5

    iget p1, p0, Lj$/util/stream/z4;->b:I

    packed-switch p1, :pswitch_data_1e

    iget-object p1, p0, Lj$/util/stream/i5;->a:Lj$/util/stream/m5;

    const-wide/16 v0, -0x1

    invoke-interface {p1, v0, v1}, Lj$/util/stream/m5;->c(J)V

    return-void

    :pswitch_d
    iget-object p1, p0, Lj$/util/stream/i5;->a:Lj$/util/stream/m5;

    const-wide/16 v0, -0x1

    invoke-interface {p1, v0, v1}, Lj$/util/stream/m5;->c(J)V

    return-void

    :pswitch_15
    iget-object p1, p0, Lj$/util/stream/i5;->a:Lj$/util/stream/m5;

    const-wide/16 v0, -0x1

    invoke-interface {p1, v0, v1}, Lj$/util/stream/m5;->c(J)V

    return-void

    nop

    :pswitch_data_1e
    .packed-switch 0x0
        :pswitch_15
        :pswitch_d
    .end packed-switch
.end method

.method public final e()Z
    .registers 2

    iget v0, p0, Lj$/util/stream/z4;->b:I

    packed-switch v0, :pswitch_data_24

    const/4 v0, 0x1

    iput-boolean v0, p0, Lj$/util/stream/z4;->c:Z

    iget-object v0, p0, Lj$/util/stream/i5;->a:Lj$/util/stream/m5;

    invoke-interface {v0}, Lj$/util/stream/m5;->e()Z

    move-result v0

    return v0

    :pswitch_f
    const/4 v0, 0x1

    iput-boolean v0, p0, Lj$/util/stream/z4;->c:Z

    iget-object v0, p0, Lj$/util/stream/i5;->a:Lj$/util/stream/m5;

    invoke-interface {v0}, Lj$/util/stream/m5;->e()Z

    move-result v0

    return v0

    :pswitch_19
    const/4 v0, 0x1

    iput-boolean v0, p0, Lj$/util/stream/z4;->c:Z

    iget-object v0, p0, Lj$/util/stream/i5;->a:Lj$/util/stream/m5;

    invoke-interface {v0}, Lj$/util/stream/m5;->e()Z

    move-result v0

    return v0

    nop

    :pswitch_data_24
    .packed-switch 0x0
        :pswitch_19
        :pswitch_f
    .end packed-switch
.end method
