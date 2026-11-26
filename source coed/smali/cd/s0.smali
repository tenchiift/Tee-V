###### Class cd.s0 (cd.s0)
.class public final Lcd/s0;
.super Ldd/b;

# interfaces
.implements Lcd/g0;
.implements Lcd/d;


# static fields
.field public static final synthetic e:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;


# instance fields
.field private volatile synthetic _state$volatile:Ljava/lang/Object;

.field public d:I


# direct methods
.method static constructor <clinit>()V
    .registers 3

    const-class v0, Ljava/lang/Object;

    const-string v1, "_state$volatile"

    const-class v2, Lcd/s0;

    invoke-static {v2, v0, v1}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->newUpdater(Ljava/lang/Class;Ljava/lang/Class;Ljava/lang/String;)Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    move-result-object v0

    sput-object v0, Lcd/s0;->e:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    return-void
.end method

.method public constructor <init>(Ljava/lang/Object;)V
    .registers 2

    invoke-direct {p0}, Ldd/b;-><init>()V

    iput-object p1, p0, Lcd/s0;->_state$volatile:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final b()Ldd/d;
    .registers 2

    new-instance v0, Lcd/u0;

    invoke-direct {v0}, Lcd/u0;-><init>()V

    return-object v0
.end method

.method public final c(Ljava/lang/Object;)Z
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)Z"
        }
    .end annotation

    invoke-virtual {p0, p1}, Lcd/s0;->setValue(Ljava/lang/Object;)V

    const/4 p1, 0x1

    return p1
.end method

.method public final collect(Lcd/e;Lgc/d;)Ljava/lang/Object;
    .registers 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcd/e<",
            "-TT;>;",
            "Lgc/d<",
            "*>;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    instance-of v0, p2, Lcd/s0$a;

    if-eqz v0, :cond_13

    move-object v0, p2

    check-cast v0, Lcd/s0$a;

    iget v1, v0, Lcd/s0$a;->h:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_13

    sub-int/2addr v1, v2

    iput v1, v0, Lcd/s0$a;->h:I

    goto :goto_18

    :cond_13
    new-instance v0, Lcd/s0$a;

    invoke-direct {v0, p0, p2}, Lcd/s0$a;-><init>(Lcd/s0;Lgc/d;)V

    :goto_18
    iget-object p2, v0, Lcd/s0$a;->f:Ljava/lang/Object;

    iget v1, v0, Lcd/s0$a;->h:I

    const/4 v2, 0x0

    const/4 v3, 0x3

    const/4 v4, 0x2

    sget-object v5, Lhc/a;->a:Lhc/a;

    const/4 v6, 0x1

    if-eqz v1, :cond_5c

    if-eq v1, v6, :cond_52

    if-eq v1, v4, :cond_43

    if-ne v1, v3, :cond_3b

    iget-object p1, v0, Lcd/s0$a;->e:Ljava/lang/Object;

    iget-object v1, v0, Lcd/s0$a;->d:Lzc/j1;

    iget-object v7, v0, Lcd/s0$a;->c:Lcd/u0;

    iget-object v8, v0, Lcd/s0$a;->b:Lcd/e;

    iget-object v9, v0, Lcd/s0$a;->a:Lcd/s0;

    :try_start_34
    invoke-static {p2}, Lcc/l;->a(Ljava/lang/Object;)V
    :try_end_37
    .catchall {:try_start_34 .. :try_end_37} :catchall_38

    goto :goto_91

    :catchall_38
    move-exception p1

    goto/16 :goto_10d

    :cond_3b
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_43
    iget-object p1, v0, Lcd/s0$a;->e:Ljava/lang/Object;

    iget-object v1, v0, Lcd/s0$a;->d:Lzc/j1;

    iget-object v7, v0, Lcd/s0$a;->c:Lcd/u0;

    iget-object v8, v0, Lcd/s0$a;->b:Lcd/e;

    iget-object v9, v0, Lcd/s0$a;->a:Lcd/s0;

    :try_start_4d
    invoke-static {p2}, Lcc/l;->a(Ljava/lang/Object;)V
    :try_end_50
    .catchall {:try_start_4d .. :try_end_50} :catchall_38

    goto/16 :goto_c8

    :cond_52
    iget-object v7, v0, Lcd/s0$a;->c:Lcd/u0;

    iget-object p1, v0, Lcd/s0$a;->b:Lcd/e;

    iget-object v9, v0, Lcd/s0$a;->a:Lcd/s0;

    :try_start_58
    invoke-static {p2}, Lcc/l;->a(Ljava/lang/Object;)V
    :try_end_5b
    .catchall {:try_start_58 .. :try_end_5b} :catchall_38

    goto :goto_82

    :cond_5c
    invoke-static {p2}, Lcc/l;->a(Ljava/lang/Object;)V

    invoke-virtual {p0}, Ldd/b;->a()Ldd/d;

    move-result-object p2

    move-object v7, p2

    check-cast v7, Lcd/u0;

    :try_start_66
    instance-of p2, p1, Lcd/w0;

    if-eqz p2, :cond_81

    move-object p2, p1

    check-cast p2, Lcd/w0;

    iput-object p0, v0, Lcd/s0$a;->a:Lcd/s0;

    iput-object p1, v0, Lcd/s0$a;->b:Lcd/e;

    iput-object v7, v0, Lcd/s0$a;->c:Lcd/u0;

    iput v6, v0, Lcd/s0$a;->h:I

    invoke-virtual {p2, v0}, Lcd/w0;->a(Lic/c;)Ljava/lang/Object;

    move-result-object p2
    :try_end_79
    .catchall {:try_start_66 .. :try_end_79} :catchall_7d

    if-ne p2, v5, :cond_81

    goto/16 :goto_10c

    :catchall_7d
    move-exception p1

    move-object v9, p0

    goto/16 :goto_10d

    :cond_81
    move-object v9, p0

    :goto_82
    :try_start_82
    invoke-interface {v0}, Lgc/d;->getContext()Lgc/f;

    move-result-object p2

    sget-object v1, Lzc/j1$a;->a:Lzc/j1$a;

    invoke-interface {p2, v1}, Lgc/f;->get(Lgc/f$c;)Lgc/f$b;

    move-result-object p2

    check-cast p2, Lzc/j1;

    move-object v8, p1

    move-object v1, p2

    move-object p1, v2

    :cond_91
    :goto_91
    sget-object p2, Lcd/s0;->e:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    invoke-virtual {p2, v9}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    if-eqz v1, :cond_a5

    invoke-interface {v1}, Lzc/j1;->isActive()Z

    move-result v10

    if-eqz v10, :cond_a0

    goto :goto_a5

    :cond_a0
    invoke-interface {v1}, Lzc/j1;->q()Ljava/util/concurrent/CancellationException;

    move-result-object p1

    throw p1

    :cond_a5
    :goto_a5
    if-eqz p1, :cond_ad

    invoke-virtual {p1, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_c8

    :cond_ad
    sget-object p1, Ldd/m;->a:Led/z;

    if-ne p2, p1, :cond_b3

    move-object p1, v2

    goto :goto_b4

    :cond_b3
    move-object p1, p2

    :goto_b4
    iput-object v9, v0, Lcd/s0$a;->a:Lcd/s0;

    iput-object v8, v0, Lcd/s0$a;->b:Lcd/e;

    iput-object v7, v0, Lcd/s0$a;->c:Lcd/u0;

    iput-object v1, v0, Lcd/s0$a;->d:Lzc/j1;

    iput-object p2, v0, Lcd/s0$a;->e:Ljava/lang/Object;

    iput v4, v0, Lcd/s0$a;->h:I

    invoke-interface {v8, p1, v0}, Lcd/e;->emit(Ljava/lang/Object;Lgc/d;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v5, :cond_c7

    goto :goto_10c

    :cond_c7
    move-object p1, p2

    :cond_c8
    :goto_c8
    iget-object p2, v7, Lcd/u0;->a:Ljava/util/concurrent/atomic/AtomicReference;

    sget-object v10, Lcd/t0;->a:Led/z;

    invoke-virtual {p2, v10}, Ljava/util/concurrent/atomic/AtomicReference;->getAndSet(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    sget-object v11, Lcd/t0;->b:Led/z;

    if-ne p2, v11, :cond_d5

    goto :goto_91

    :cond_d5
    iput-object v9, v0, Lcd/s0$a;->a:Lcd/s0;

    iput-object v8, v0, Lcd/s0$a;->b:Lcd/e;

    iput-object v7, v0, Lcd/s0$a;->c:Lcd/u0;

    iput-object v1, v0, Lcd/s0$a;->d:Lzc/j1;

    iput-object p1, v0, Lcd/s0$a;->e:Ljava/lang/Object;

    iput v3, v0, Lcd/s0$a;->h:I

    new-instance p2, Lzc/i;

    invoke-static {v0}, Landroidx/appcompat/widget/i;->n(Lgc/d;)Lgc/d;

    move-result-object v11

    invoke-direct {p2, v6, v11}, Lzc/i;-><init>(ILgc/d;)V

    invoke-virtual {p2}, Lzc/i;->s()V

    iget-object v11, v7, Lcd/u0;->a:Ljava/util/concurrent/atomic/AtomicReference;

    :cond_ef
    invoke-virtual {v11, v10, p2}, Ljava/util/concurrent/atomic/AtomicReference;->compareAndSet(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_f6

    goto :goto_101

    :cond_f6
    invoke-virtual {v11}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v12

    if-eq v12, v10, :cond_ef

    sget-object v10, Lcc/r;->a:Lcc/r;

    invoke-virtual {p2, v10}, Lzc/i;->resumeWith(Ljava/lang/Object;)V

    :goto_101
    invoke-virtual {p2}, Lzc/i;->r()Ljava/lang/Object;

    move-result-object p2

    if-ne p2, v5, :cond_108

    goto :goto_10a

    :cond_108
    sget-object p2, Lcc/r;->a:Lcc/r;
    :try_end_10a
    .catchall {:try_start_82 .. :try_end_10a} :catchall_38

    :goto_10a
    if-ne p2, v5, :cond_91

    :goto_10c
    return-object v5

    :goto_10d
    invoke-virtual {v9, v7}, Ldd/b;->e(Ldd/d;)V

    throw p1
.end method

.method public final d()[Ldd/d;
    .registers 2

    const/4 v0, 0x2

    new-array v0, v0, [Lcd/u0;

    return-object v0
.end method

.method public final emit(Ljava/lang/Object;Lgc/d;)Ljava/lang/Object;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;",
            "Lgc/d<",
            "-",
            "Lcc/r;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-virtual {p0, p1}, Lcd/s0;->setValue(Ljava/lang/Object;)V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1
.end method

.method public final f(Ljava/lang/Object;Ljava/lang/Object;)Z
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;TT;)Z"
        }
    .end annotation

    sget-object v0, Ldd/m;->a:Led/z;

    if-nez p1, :cond_5

    move-object p1, v0

    :cond_5
    if-nez p2, :cond_8

    move-object p2, v0

    :cond_8
    invoke-virtual {p0, p1, p2}, Lcd/s0;->g(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public final g(Ljava/lang/Object;Ljava/lang/Object;)Z
    .registers 12

    monitor-enter p0

    :try_start_1
    sget-object v0, Lcd/s0;->e:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    invoke-virtual {v0, p0}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    const/4 v2, 0x0

    if-eqz p1, :cond_15

    invoke-static {v1, p1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1
    :try_end_e
    .catchall {:try_start_1 .. :try_end_e} :catchall_12

    if-nez p1, :cond_15

    monitor-exit p0

    return v2

    :catchall_12
    move-exception p1

    goto/16 :goto_90

    :cond_15
    :try_start_15
    invoke-static {v1, p2}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1
    :try_end_19
    .catchall {:try_start_15 .. :try_end_19} :catchall_12

    const/4 v1, 0x1

    if-eqz p1, :cond_1e

    monitor-exit p0

    return v1

    :cond_1e
    :try_start_1e
    invoke-virtual {v0, p0, p2}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    iget p1, p0, Lcd/s0;->d:I

    and-int/lit8 p2, p1, 0x1

    if-nez p2, :cond_8a

    add-int/2addr p1, v1

    iput p1, p0, Lcd/s0;->d:I

    iget-object p2, p0, Ldd/b;->a:[Ldd/d;

    sget-object v0, Lcc/r;->a:Lcc/r;
    :try_end_2e
    .catchall {:try_start_1e .. :try_end_2e} :catchall_12

    monitor-exit p0

    :goto_2f
    check-cast p2, [Lcd/u0;

    if-eqz p2, :cond_73

    array-length v0, p2

    const/4 v3, 0x0

    :goto_35
    if-ge v3, v0, :cond_73

    aget-object v4, p2, v3

    if-eqz v4, :cond_70

    iget-object v4, v4, Lcd/u0;->a:Ljava/util/concurrent/atomic/AtomicReference;

    :goto_3d
    invoke-virtual {v4}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v5

    if-nez v5, :cond_44

    goto :goto_70

    :cond_44
    sget-object v6, Lcd/t0;->b:Led/z;

    if-ne v5, v6, :cond_49

    goto :goto_70

    :cond_49
    sget-object v7, Lcd/t0;->a:Led/z;

    if-ne v5, v7, :cond_5b

    :cond_4d
    invoke-virtual {v4, v5, v6}, Ljava/util/concurrent/atomic/AtomicReference;->compareAndSet(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_54

    goto :goto_70

    :cond_54
    invoke-virtual {v4}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v7

    if-eq v7, v5, :cond_4d

    goto :goto_3d

    :cond_5b
    invoke-virtual {v4, v5, v7}, Ljava/util/concurrent/atomic/AtomicReference;->compareAndSet(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_69

    check-cast v5, Lzc/i;

    sget-object v4, Lcc/r;->a:Lcc/r;

    invoke-virtual {v5, v4}, Lzc/i;->resumeWith(Ljava/lang/Object;)V

    goto :goto_70

    :cond_69
    invoke-virtual {v4}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v6

    if-eq v6, v5, :cond_5b

    goto :goto_3d

    :cond_70
    :goto_70
    add-int/lit8 v3, v3, 0x1

    goto :goto_35

    :cond_73
    monitor-enter p0

    :try_start_74
    iget p2, p0, Lcd/s0;->d:I

    if-ne p2, p1, :cond_7f

    add-int/2addr p1, v1

    iput p1, p0, Lcd/s0;->d:I
    :try_end_7b
    .catchall {:try_start_74 .. :try_end_7b} :catchall_7d

    monitor-exit p0

    return v1

    :catchall_7d
    move-exception p1

    goto :goto_88

    :cond_7f
    :try_start_7f
    iget-object p1, p0, Ldd/b;->a:[Ldd/d;

    sget-object v0, Lcc/r;->a:Lcc/r;
    :try_end_83
    .catchall {:try_start_7f .. :try_end_83} :catchall_7d

    monitor-exit p0

    move v8, p2

    move-object p2, p1

    move p1, v8

    goto :goto_2f

    :goto_88
    monitor-exit p0

    throw p1

    :cond_8a
    add-int/lit8 p1, p1, 0x2

    :try_start_8c
    iput p1, p0, Lcd/s0;->d:I
    :try_end_8e
    .catchall {:try_start_8c .. :try_end_8e} :catchall_12

    monitor-exit p0

    return v1

    :goto_90
    monitor-exit p0

    throw p1
.end method

.method public final getValue()Ljava/lang/Object;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    sget-object v0, Lcd/s0;->e:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    invoke-virtual {v0, p0}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    sget-object v1, Ldd/m;->a:Led/z;

    if-ne v0, v1, :cond_b

    const/4 v0, 0x0

    :cond_b
    return-object v0
.end method

.method public final setValue(Ljava/lang/Object;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    if-nez p1, :cond_4

    sget-object p1, Ldd/m;->a:Led/z;

    :cond_4
    const/4 v0, 0x0

    invoke-virtual {p0, v0, p1}, Lcd/s0;->g(Ljava/lang/Object;Ljava/lang/Object;)Z

    return-void
.end method

###### Class cd.s0.a (cd.s0$a)
.class public final Lcd/s0$a;
.super Lic/c;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lic/e;
    c = "kotlinx.coroutines.flow.StateFlowImpl"
    f = "StateFlow.kt"
    l = {
        0x180,
        0x18c,
        0x191
    }
    m = "collect"
.end annotation


# instance fields
.field public a:Lcd/s0;

.field public b:Lcd/e;

.field public c:Lcd/u0;

.field public d:Lzc/j1;

.field public e:Ljava/lang/Object;

.field public synthetic f:Ljava/lang/Object;

.field public final synthetic g:Lcd/s0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcd/s0<",
            "TT;>;"
        }
    .end annotation
.end field

.field public h:I


# direct methods
.method public constructor <init>(Lcd/s0;Lgc/d;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcd/s0<",
            "TT;>;",
            "Lgc/d<",
            "-",
            "Lcd/s0$a;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcd/s0$a;->g:Lcd/s0;

    invoke-direct {p0, p2}, Lic/c;-><init>(Lgc/d;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    iput-object p1, p0, Lcd/s0$a;->f:Ljava/lang/Object;

    iget p1, p0, Lcd/s0$a;->h:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcd/s0$a;->h:I

    iget-object p1, p0, Lcd/s0$a;->g:Lcd/s0;

    const/4 v0, 0x0

    invoke-virtual {p1, v0, p0}, Lcd/s0;->collect(Lcd/e;Lgc/d;)Ljava/lang/Object;

    sget-object p1, Lhc/a;->a:Lhc/a;

    return-object p1
.end method
