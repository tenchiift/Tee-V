###### Class ed.k (ed.k)
.class public final Led/k;
.super Lzc/y;

# interfaces
.implements Lzc/l0;


# static fields
.field public static final synthetic f:Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;


# instance fields
.field public final a:Lzc/y;

.field public final b:I

.field public final synthetic c:Lzc/l0;

.field public final d:Led/o;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Led/o<",
            "Ljava/lang/Runnable;",
            ">;"
        }
    .end annotation
.end field

.field public final e:Ljava/lang/Object;

.field private volatile synthetic runningWorkers$volatile:I


# direct methods
.method static constructor <clinit>()V
    .registers 2

    const-class v0, Led/k;

    const-string v1, "runningWorkers$volatile"

    invoke-static {v0, v1}, Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;->newUpdater(Ljava/lang/Class;Ljava/lang/String;)Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;

    move-result-object v0

    sput-object v0, Led/k;->f:Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;

    return-void
.end method

.method public constructor <init>(Lzc/y;I)V
    .registers 3

    invoke-direct {p0}, Lzc/y;-><init>()V

    iput-object p1, p0, Led/k;->a:Lzc/y;

    iput p2, p0, Led/k;->b:I

    instance-of p2, p1, Lzc/l0;

    if-eqz p2, :cond_e

    check-cast p1, Lzc/l0;

    goto :goto_f

    :cond_e
    const/4 p1, 0x0

    :goto_f
    if-nez p1, :cond_13

    sget-object p1, Lzc/i0;->a:Lzc/l0;

    :cond_13
    iput-object p1, p0, Led/k;->c:Lzc/l0;

    new-instance p1, Led/o;

    invoke-direct {p1}, Led/o;-><init>()V

    iput-object p1, p0, Led/k;->d:Led/o;

    new-instance p1, Ljava/lang/Object;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Led/k;->e:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final D(JLzc/i;)V
    .registers 5

    iget-object v0, p0, Led/k;->c:Lzc/l0;

    invoke-interface {v0, p1, p2, p3}, Lzc/l0;->D(JLzc/i;)V

    return-void
.end method

.method public final F(JLzc/f2;Lgc/f;)Lzc/s0;
    .registers 6

    iget-object v0, p0, Led/k;->c:Lzc/l0;

    invoke-interface {v0, p1, p2, p3, p4}, Lzc/l0;->F(JLzc/f2;Lgc/f;)Lzc/s0;

    move-result-object p1

    return-object p1
.end method

.method public final P(Lgc/f;Ljava/lang/Runnable;)V
    .registers 3

    iget-object p1, p0, Led/k;->d:Led/o;

    invoke-virtual {p1, p2}, Led/o;->a(Ljava/lang/Runnable;)Z

    sget-object p1, Led/k;->f:Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;

    invoke-virtual {p1, p0}, Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;->get(Ljava/lang/Object;)I

    move-result p1

    iget p2, p0, Led/k;->b:I

    if-ge p1, p2, :cond_26

    invoke-virtual {p0}, Led/k;->U()Z

    move-result p1

    if-eqz p1, :cond_26

    invoke-virtual {p0}, Led/k;->T()Ljava/lang/Runnable;

    move-result-object p1

    if-nez p1, :cond_1c

    goto :goto_26

    :cond_1c
    new-instance p2, Led/k$a;

    invoke-direct {p2, p0, p1}, Led/k$a;-><init>(Led/k;Ljava/lang/Runnable;)V

    iget-object p1, p0, Led/k;->a:Lzc/y;

    invoke-virtual {p1, p0, p2}, Lzc/y;->P(Lgc/f;Ljava/lang/Runnable;)V

    :cond_26
    :goto_26
    return-void
.end method

.method public final Q(Lgc/f;Ljava/lang/Runnable;)V
    .registers 3

    iget-object p1, p0, Led/k;->d:Led/o;

    invoke-virtual {p1, p2}, Led/o;->a(Ljava/lang/Runnable;)Z

    sget-object p1, Led/k;->f:Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;

    invoke-virtual {p1, p0}, Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;->get(Ljava/lang/Object;)I

    move-result p1

    iget p2, p0, Led/k;->b:I

    if-ge p1, p2, :cond_26

    invoke-virtual {p0}, Led/k;->U()Z

    move-result p1

    if-eqz p1, :cond_26

    invoke-virtual {p0}, Led/k;->T()Ljava/lang/Runnable;

    move-result-object p1

    if-nez p1, :cond_1c

    goto :goto_26

    :cond_1c
    new-instance p2, Led/k$a;

    invoke-direct {p2, p0, p1}, Led/k$a;-><init>(Led/k;Ljava/lang/Runnable;)V

    iget-object p1, p0, Led/k;->a:Lzc/y;

    invoke-virtual {p1, p0, p2}, Lzc/y;->Q(Lgc/f;Ljava/lang/Runnable;)V

    :cond_26
    :goto_26
    return-void
.end method

.method public final S(I)Lzc/y;
    .registers 3

    const/4 p1, 0x1

    invoke-static {p1}, Landroidx/appcompat/widget/i;->f(I)V

    iget v0, p0, Led/k;->b:I

    if-lt p1, v0, :cond_9

    return-object p0

    :cond_9
    invoke-super {p0, p1}, Lzc/y;->S(I)Lzc/y;

    move-result-object p1

    return-object p1
.end method

.method public final T()Ljava/lang/Runnable;
    .registers 4

    :goto_0
    iget-object v0, p0, Led/k;->d:Led/o;

    invoke-virtual {v0}, Led/o;->d()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Runnable;

    if-nez v0, :cond_25

    iget-object v0, p0, Led/k;->e:Ljava/lang/Object;

    monitor-enter v0

    :try_start_d
    sget-object v1, Led/k;->f:Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;

    invoke-virtual {v1, p0}, Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;->decrementAndGet(Ljava/lang/Object;)I

    iget-object v2, p0, Led/k;->d:Led/o;

    invoke-virtual {v2}, Led/o;->c()I

    move-result v2
    :try_end_18
    .catchall {:try_start_d .. :try_end_18} :catchall_22

    if-nez v2, :cond_1d

    monitor-exit v0

    const/4 v0, 0x0

    return-object v0

    :cond_1d
    :try_start_1d
    invoke-virtual {v1, p0}, Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;->incrementAndGet(Ljava/lang/Object;)I
    :try_end_20
    .catchall {:try_start_1d .. :try_end_20} :catchall_22

    monitor-exit v0

    goto :goto_0

    :catchall_22
    move-exception v1

    monitor-exit v0

    throw v1

    :cond_25
    return-object v0
.end method

.method public final U()Z
    .registers 5

    iget-object v0, p0, Led/k;->e:Ljava/lang/Object;

    monitor-enter v0

    :try_start_3
    sget-object v1, Led/k;->f:Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;

    invoke-virtual {v1, p0}, Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;->get(Ljava/lang/Object;)I

    move-result v2

    iget v3, p0, Led/k;->b:I
    :try_end_b
    .catchall {:try_start_3 .. :try_end_b} :catchall_16

    if-lt v2, v3, :cond_10

    monitor-exit v0

    const/4 v0, 0x0

    return v0

    :cond_10
    :try_start_10
    invoke-virtual {v1, p0}, Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;->incrementAndGet(Ljava/lang/Object;)I
    :try_end_13
    .catchall {:try_start_10 .. :try_end_13} :catchall_16

    monitor-exit v0

    const/4 v0, 0x1

    return v0

    :catchall_16
    move-exception v1

    monitor-exit v0

    throw v1
.end method

###### Class ed.k.a (ed.k$a)
.class public final Led/k$a;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "a"
.end annotation


# instance fields
.field public a:Ljava/lang/Runnable;

.field public final synthetic b:Led/k;


# direct methods
.method public constructor <init>(Led/k;Ljava/lang/Runnable;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Runnable;",
            ")V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Led/k$a;->b:Led/k;

    iput-object p2, p0, Led/k$a;->a:Ljava/lang/Runnable;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 6

    iget-object v0, p0, Led/k$a;->b:Led/k;

    iget-object v1, v0, Led/k;->a:Lzc/y;

    const/4 v2, 0x0

    :cond_5
    :try_start_5
    iget-object v3, p0, Led/k$a;->a:Ljava/lang/Runnable;

    invoke-interface {v3}, Ljava/lang/Runnable;->run()V
    :try_end_a
    .catchall {:try_start_5 .. :try_end_a} :catchall_b

    goto :goto_11

    :catchall_b
    move-exception v3

    sget-object v4, Lgc/g;->a:Lgc/g;

    invoke-static {v4, v3}, Lzc/a0;->a(Lgc/f;Ljava/lang/Throwable;)V

    :goto_11
    invoke-virtual {v0}, Led/k;->T()Ljava/lang/Runnable;

    move-result-object v3

    if-nez v3, :cond_18

    return-void

    :cond_18
    iput-object v3, p0, Led/k$a;->a:Ljava/lang/Runnable;

    add-int/lit8 v2, v2, 0x1

    const/16 v3, 0x10

    if-lt v2, v3, :cond_5

    invoke-virtual {v1}, Lzc/y;->R()Z

    move-result v3

    if-eqz v3, :cond_5

    invoke-virtual {v1, v0, p0}, Lzc/y;->P(Lgc/f;Ljava/lang/Runnable;)V

    return-void
.end method
