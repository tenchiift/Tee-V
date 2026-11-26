###### Class ed.c0 (ed.c0)
.class public Led/c0;
.super Ljava/lang/Object;


# static fields
.field public static final synthetic b:Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;


# instance fields
.field private volatile synthetic _size$volatile:I

.field public a:[Led/d0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "[TT;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 2

    const-class v0, Led/c0;

    const-string v1, "_size$volatile"

    invoke-static {v0, v1}, Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;->newUpdater(Ljava/lang/Class;Ljava/lang/String;)Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;

    move-result-object v0

    sput-object v0, Led/c0;->b:Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a(Lzc/x0$c;)V
    .registers 6

    move-object v0, p0

    check-cast v0, Lzc/x0$d;

    invoke-virtual {p1, v0}, Lzc/x0$c;->a(Lzc/x0$d;)V

    iget-object v0, p0, Led/c0;->a:[Led/d0;

    sget-object v1, Led/c0;->b:Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;

    if-nez v0, :cond_12

    const/4 v0, 0x4

    new-array v0, v0, [Led/d0;

    iput-object v0, p0, Led/c0;->a:[Led/d0;

    goto :goto_27

    :cond_12
    invoke-virtual {v1, p0}, Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;->get(Ljava/lang/Object;)I

    move-result v2

    array-length v3, v0

    if-lt v2, v3, :cond_27

    invoke-virtual {v1, p0}, Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;->get(Ljava/lang/Object;)I

    move-result v2

    mul-int/lit8 v2, v2, 0x2

    invoke-static {v0, v2}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Led/d0;

    iput-object v0, p0, Led/c0;->a:[Led/d0;

    :cond_27
    :goto_27
    invoke-virtual {v1, p0}, Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;->get(Ljava/lang/Object;)I

    move-result v2

    add-int/lit8 v3, v2, 0x1

    invoke-virtual {v1, p0, v3}, Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;->set(Ljava/lang/Object;I)V

    aput-object p1, v0, v2

    iput v2, p1, Lzc/x0$c;->b:I

    :goto_34
    if-gtz v2, :cond_37

    goto :goto_49

    :cond_37
    iget-object p1, p0, Led/c0;->a:[Led/d0;

    add-int/lit8 v0, v2, -0x1

    div-int/lit8 v0, v0, 0x2

    aget-object v1, p1, v0

    check-cast v1, Ljava/lang/Comparable;

    aget-object p1, p1, v2

    invoke-interface {v1, p1}, Ljava/lang/Comparable;->compareTo(Ljava/lang/Object;)I

    move-result p1

    if-gtz p1, :cond_4a

    :goto_49
    return-void

    :cond_4a
    invoke-virtual {p0, v2, v0}, Led/c0;->e(II)V

    move v2, v0

    goto :goto_34
.end method

.method public final b()Led/d0;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    monitor-enter p0

    :try_start_1
    iget-object v0, p0, Led/c0;->a:[Led/d0;

    if-eqz v0, :cond_b

    const/4 v1, 0x0

    aget-object v0, v0, v1
    :try_end_8
    .catchall {:try_start_1 .. :try_end_8} :catchall_9

    goto :goto_c

    :catchall_9
    move-exception v0

    goto :goto_e

    :cond_b
    const/4 v0, 0x0

    :goto_c
    monitor-exit p0

    return-object v0

    :goto_e
    monitor-exit p0

    throw v0
.end method

.method public final c(Lzc/x0$c;)V
    .registers 3

    monitor-enter p0

    :try_start_1
    invoke-virtual {p1}, Lzc/x0$c;->c()Led/c0;

    move-result-object v0

    if-nez v0, :cond_8

    goto :goto_d

    :cond_8
    iget p1, p1, Lzc/x0$c;->b:I

    invoke-virtual {p0, p1}, Led/c0;->d(I)Led/d0;
    :try_end_d
    .catchall {:try_start_1 .. :try_end_d} :catchall_f

    :goto_d
    monitor-exit p0

    return-void

    :catchall_f
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public final d(I)Led/d0;
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)TT;"
        }
    .end annotation

    iget-object v0, p0, Led/c0;->a:[Led/d0;

    sget-object v1, Led/c0;->b:Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;

    invoke-virtual {v1, p0}, Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;->get(Ljava/lang/Object;)I

    move-result v2

    const/4 v3, -0x1

    add-int/2addr v2, v3

    invoke-virtual {v1, p0, v2}, Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;->set(Ljava/lang/Object;I)V

    invoke-virtual {v1, p0}, Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;->get(Ljava/lang/Object;)I

    move-result v2

    if-ge p1, v2, :cond_7f

    invoke-virtual {v1, p0}, Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;->get(Ljava/lang/Object;)I

    move-result v2

    invoke-virtual {p0, p1, v2}, Led/c0;->e(II)V

    add-int/lit8 v2, p1, -0x1

    div-int/lit8 v2, v2, 0x2

    if-lez p1, :cond_4a

    aget-object v4, v0, p1

    check-cast v4, Ljava/lang/Comparable;

    aget-object v5, v0, v2

    invoke-interface {v4, v5}, Ljava/lang/Comparable;->compareTo(Ljava/lang/Object;)I

    move-result v4

    if-gez v4, :cond_4a

    invoke-virtual {p0, p1, v2}, Led/c0;->e(II)V

    :goto_2f
    if-gtz v2, :cond_32

    goto :goto_7f

    :cond_32
    iget-object p1, p0, Led/c0;->a:[Led/d0;

    add-int/lit8 v4, v2, -0x1

    div-int/lit8 v4, v4, 0x2

    aget-object v5, p1, v4

    check-cast v5, Ljava/lang/Comparable;

    aget-object p1, p1, v2

    invoke-interface {v5, p1}, Ljava/lang/Comparable;->compareTo(Ljava/lang/Object;)I

    move-result p1

    if-gtz p1, :cond_45

    goto :goto_7f

    :cond_45
    invoke-virtual {p0, v2, v4}, Led/c0;->e(II)V

    move v2, v4

    goto :goto_2f

    :cond_4a
    :goto_4a
    mul-int/lit8 v2, p1, 0x2

    add-int/lit8 v4, v2, 0x1

    invoke-virtual {v1, p0}, Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;->get(Ljava/lang/Object;)I

    move-result v5

    if-lt v4, v5, :cond_55

    goto :goto_7f

    :cond_55
    iget-object v5, p0, Led/c0;->a:[Led/d0;

    add-int/lit8 v2, v2, 0x2

    invoke-virtual {v1, p0}, Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;->get(Ljava/lang/Object;)I

    move-result v6

    if-ge v2, v6, :cond_6c

    aget-object v6, v5, v2

    check-cast v6, Ljava/lang/Comparable;

    aget-object v7, v5, v4

    invoke-interface {v6, v7}, Ljava/lang/Comparable;->compareTo(Ljava/lang/Object;)I

    move-result v6

    if-gez v6, :cond_6c

    goto :goto_6d

    :cond_6c
    move v2, v4

    :goto_6d
    aget-object v4, v5, p1

    check-cast v4, Ljava/lang/Comparable;

    aget-object v5, v5, v2

    invoke-interface {v4, v5}, Ljava/lang/Comparable;->compareTo(Ljava/lang/Object;)I

    move-result v4

    if-gtz v4, :cond_7a

    goto :goto_7f

    :cond_7a
    invoke-virtual {p0, p1, v2}, Led/c0;->e(II)V

    move p1, v2

    goto :goto_4a

    :cond_7f
    :goto_7f
    invoke-virtual {v1, p0}, Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;->get(Ljava/lang/Object;)I

    move-result p1

    aget-object p1, v0, p1

    const/4 v2, 0x0

    invoke-interface {p1, v2}, Led/d0;->a(Lzc/x0$d;)V

    invoke-interface {p1, v3}, Led/d0;->setIndex(I)V

    invoke-virtual {v1, p0}, Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;->get(Ljava/lang/Object;)I

    move-result v1

    aput-object v2, v0, v1

    return-object p1
.end method

.method public final e(II)V
    .registers 6

    iget-object v0, p0, Led/c0;->a:[Led/d0;

    aget-object v1, v0, p2

    aget-object v2, v0, p1

    aput-object v1, v0, p1

    aput-object v2, v0, p2

    invoke-interface {v1, p1}, Led/d0;->setIndex(I)V

    invoke-interface {v2, p2}, Led/d0;->setIndex(I)V

    return-void
.end method
