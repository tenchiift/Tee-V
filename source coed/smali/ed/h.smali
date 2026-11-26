###### Class ed.h (ed.h)
.class public final Led/h;
.super Lzc/p0;

# interfaces
.implements Lic/d;
.implements Lgc/d;


# static fields
.field public static final synthetic h:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;


# instance fields
.field private volatile synthetic _reusableCancellableContinuation$volatile:Ljava/lang/Object;

.field public final d:Lzc/y;

.field public final e:Lic/c;

.field public f:Ljava/lang/Object;

.field public final g:Ljava/lang/Object;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    const-class v0, Ljava/lang/Object;

    const-string v1, "_reusableCancellableContinuation$volatile"

    const-class v2, Led/h;

    invoke-static {v2, v0, v1}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->newUpdater(Ljava/lang/Class;Ljava/lang/Class;Ljava/lang/String;)Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    move-result-object v0

    sput-object v0, Led/h;->h:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    return-void
.end method

.method public constructor <init>(Lzc/y;Lic/c;)V
    .registers 4

    const/4 v0, -0x1

    invoke-direct {p0, v0}, Lzc/p0;-><init>(I)V

    iput-object p1, p0, Led/h;->d:Lzc/y;

    iput-object p2, p0, Led/h;->e:Lic/c;

    sget-object p1, Led/i;->a:Led/z;

    iput-object p1, p0, Led/h;->f:Ljava/lang/Object;

    invoke-interface {p2}, Lgc/d;->getContext()Lgc/f;

    move-result-object p1

    const/4 p2, 0x0

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    sget-object v0, Led/b0;->b:Led/b0$a;

    invoke-interface {p1, p2, v0}, Lgc/f;->fold(Ljava/lang/Object;Lpc/p;)Ljava/lang/Object;

    move-result-object p1

    iput-object p1, p0, Led/h;->g:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/Object;Ljava/util/concurrent/CancellationException;)V
    .registers 3

    instance-of p1, p1, Lzc/t;

    if-nez p1, :cond_5

    return-void

    :cond_5
    const/4 p1, 0x0

    throw p1
.end method

.method public final c()Lgc/d;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lgc/d<",
            "TT;>;"
        }
    .end annotation

    return-object p0
.end method

.method public final g()Ljava/lang/Object;
    .registers 3

    iget-object v0, p0, Led/h;->f:Ljava/lang/Object;

    sget-object v1, Led/i;->a:Led/z;

    iput-object v1, p0, Led/h;->f:Ljava/lang/Object;

    return-object v0
.end method

.method public final getCallerFrame()Lic/d;
    .registers 3

    iget-object v0, p0, Led/h;->e:Lic/c;

    invoke-static {v0}, Landroidx/mediarouter/media/x;->e(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_9

    return-object v0

    :cond_9
    const/4 v0, 0x0

    return-object v0
.end method

.method public final getContext()Lgc/f;
    .registers 2

    iget-object v0, p0, Led/h;->e:Lic/c;

    invoke-interface {v0}, Lgc/d;->getContext()Lgc/f;

    move-result-object v0

    return-object v0
.end method

.method public final resumeWith(Ljava/lang/Object;)V
    .registers 11

    iget-object v0, p0, Led/h;->e:Lic/c;

    invoke-interface {v0}, Lgc/d;->getContext()Lgc/f;

    move-result-object v1

    invoke-static {p1}, Lcc/k;->a(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object v2

    const/4 v3, 0x0

    if-nez v2, :cond_f

    move-object v4, p1

    goto :goto_14

    :cond_f
    new-instance v4, Lzc/s;

    invoke-direct {v4, v2, v3}, Lzc/s;-><init>(Ljava/lang/Throwable;Z)V

    :goto_14
    iget-object v2, p0, Led/h;->d:Lzc/y;

    invoke-virtual {v2}, Lzc/y;->R()Z

    move-result v5

    if-eqz v5, :cond_24

    iput-object v4, p0, Led/h;->f:Ljava/lang/Object;

    iput v3, p0, Lzc/p0;->c:I

    invoke-virtual {v2, v1, p0}, Lzc/y;->P(Lgc/f;Ljava/lang/Runnable;)V

    return-void

    :cond_24
    invoke-static {}, Lzc/c2;->a()Lzc/w0;

    move-result-object v1

    iget-wide v5, v1, Lzc/w0;->a:J

    const-wide v7, 0x100000000L

    cmp-long v2, v5, v7

    if-ltz v2, :cond_3b

    iput-object v4, p0, Led/h;->f:Ljava/lang/Object;

    iput v3, p0, Lzc/p0;->c:I

    invoke-virtual {v1, p0}, Lzc/w0;->U(Lzc/p0;)V

    return-void

    :cond_3b
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Lzc/w0;->V(Z)V

    :try_start_3f
    invoke-interface {v0}, Lgc/d;->getContext()Lgc/f;

    move-result-object v3

    iget-object v4, p0, Led/h;->g:Ljava/lang/Object;

    invoke-static {v3, v4}, Led/b0;->b(Lgc/f;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4
    :try_end_49
    .catchall {:try_start_3f .. :try_end_49} :catchall_5b

    :try_start_49
    invoke-interface {v0, p1}, Lgc/d;->resumeWith(Ljava/lang/Object;)V

    sget-object p1, Lcc/r;->a:Lcc/r;
    :try_end_4e
    .catchall {:try_start_49 .. :try_end_4e} :catchall_5d

    :try_start_4e
    invoke-static {v3, v4}, Led/b0;->a(Lgc/f;Ljava/lang/Object;)V

    :cond_51
    invoke-virtual {v1}, Lzc/w0;->X()Z

    move-result p1
    :try_end_55
    .catchall {:try_start_4e .. :try_end_55} :catchall_5b

    if-nez p1, :cond_51

    :goto_57
    invoke-virtual {v1, v2}, Lzc/w0;->T(Z)V

    goto :goto_67

    :catchall_5b
    move-exception p1

    goto :goto_62

    :catchall_5d
    move-exception p1

    :try_start_5e
    invoke-static {v3, v4}, Led/b0;->a(Lgc/f;Ljava/lang/Object;)V

    throw p1
    :try_end_62
    .catchall {:try_start_5e .. :try_end_62} :catchall_5b

    :goto_62
    const/4 v0, 0x0

    :try_start_63
    invoke-virtual {p0, p1, v0}, Lzc/p0;->f(Ljava/lang/Throwable;Ljava/lang/Throwable;)V
    :try_end_66
    .catchall {:try_start_63 .. :try_end_66} :catchall_68

    goto :goto_57

    :goto_67
    return-void

    :catchall_68
    move-exception p1

    invoke-virtual {v1, v2}, Lzc/w0;->T(Z)V

    throw p1
.end method

.method public final toString()Ljava/lang/String;
    .registers 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "DispatchedContinuation["

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Led/h;->d:Lzc/y;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Led/h;->e:Lic/c;

    invoke-static {v1}, Lzc/g0;->e(Lgc/d;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0x5d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
