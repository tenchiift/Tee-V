###### Class gc.h (gc.h)
.class public final Lgc/h;
.super Ljava/lang/Object;

# interfaces
.implements Lgc/d;
.implements Lic/d;


# static fields
.field public static final b:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater<",
            "Lgc/h<",
            "*>;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field public final a:Lgc/d;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lgc/d<",
            "TT;>;"
        }
    .end annotation
.end field

.field private volatile result:Ljava/lang/Object;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    const-class v0, Ljava/lang/Object;

    const-string v1, "result"

    const-class v2, Lgc/h;

    invoke-static {v2, v0, v1}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->newUpdater(Ljava/lang/Class;Ljava/lang/Class;Ljava/lang/String;)Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    move-result-object v0

    sput-object v0, Lgc/h;->b:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    const/4 p0, 0x0

    throw p0
.end method

.method public constructor <init>(Lgc/d;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lgc/d<",
            "-TT;>;)V"
        }
    .end annotation

    sget-object v0, Lhc/a;->b:Lhc/a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lgc/h;->a:Lgc/d;

    iput-object v0, p0, Lgc/h;->result:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final a()Ljava/lang/Object;
    .registers 5

    sget-object v0, Lhc/a;->a:Lhc/a;

    iget-object v1, p0, Lgc/h;->result:Ljava/lang/Object;

    sget-object v2, Lhc/a;->b:Lhc/a;

    if-ne v1, v2, :cond_19

    sget-object v3, Lgc/h;->b:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    :cond_a
    invoke-virtual {v3, p0, v2, v0}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->compareAndSet(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_11

    return-object v0

    :cond_11
    invoke-virtual {v3, p0}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-eq v1, v2, :cond_a

    iget-object v1, p0, Lgc/h;->result:Ljava/lang/Object;

    :cond_19
    sget-object v2, Lhc/a;->c:Lhc/a;

    if-ne v1, v2, :cond_1e

    return-object v0

    :cond_1e
    instance-of v0, v1, Lcc/k$a;

    if-nez v0, :cond_23

    return-object v1

    :cond_23
    check-cast v1, Lcc/k$a;

    iget-object v0, v1, Lcc/k$a;->a:Ljava/lang/Throwable;

    throw v0
.end method

.method public final getCallerFrame()Lic/d;
    .registers 3

    iget-object v0, p0, Lgc/h;->a:Lgc/d;

    instance-of v1, v0, Lic/d;

    if-eqz v1, :cond_9

    check-cast v0, Lic/d;

    return-object v0

    :cond_9
    const/4 v0, 0x0

    return-object v0
.end method

.method public final getContext()Lgc/f;
    .registers 2

    iget-object v0, p0, Lgc/h;->a:Lgc/d;

    invoke-interface {v0}, Lgc/d;->getContext()Lgc/f;

    move-result-object v0

    return-object v0
.end method

.method public final resumeWith(Ljava/lang/Object;)V
    .registers 6

    :goto_0
    iget-object v0, p0, Lgc/h;->result:Ljava/lang/Object;

    sget-object v1, Lhc/a;->b:Lhc/a;

    if-ne v0, v1, :cond_16

    sget-object v2, Lgc/h;->b:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    :cond_8
    invoke-virtual {v2, p0, v1, p1}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->compareAndSet(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_f

    return-void

    :cond_f
    invoke-virtual {v2, p0}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-eq v0, v1, :cond_8

    goto :goto_0

    :cond_16
    sget-object v1, Lhc/a;->a:Lhc/a;

    if-ne v0, v1, :cond_31

    sget-object v0, Lgc/h;->b:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    sget-object v2, Lhc/a;->c:Lhc/a;

    :cond_1e
    invoke-virtual {v0, p0, v1, v2}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->compareAndSet(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2a

    iget-object v0, p0, Lgc/h;->a:Lgc/d;

    invoke-interface {v0, p1}, Lgc/d;->resumeWith(Ljava/lang/Object;)V

    return-void

    :cond_2a
    invoke-virtual {v0, p0}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    if-eq v3, v1, :cond_1e

    goto :goto_0

    :cond_31
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "Already resumed"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final toString()Ljava/lang/String;
    .registers 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "SafeContinuation for "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lgc/h;->a:Lgc/d;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
