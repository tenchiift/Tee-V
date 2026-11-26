###### Class id.d (id.d)
.class public final Lid/d;
.super Lid/i;

# interfaces
.implements Lid/a;


# static fields
.field public static final synthetic h:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;


# instance fields
.field private volatile synthetic owner$volatile:Ljava/lang/Object;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    const-class v0, Ljava/lang/Object;

    const-string v1, "owner$volatile"

    const-class v2, Lid/d;

    invoke-static {v2, v0, v1}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->newUpdater(Ljava/lang/Class;Ljava/lang/Class;Ljava/lang/String;)Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    move-result-object v0

    sput-object v0, Lid/d;->h:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lid/i;-><init>(I)V

    sget-object v0, Lid/g;->a:Led/z;

    iput-object v0, p0, Lid/d;->owner$volatile:Ljava/lang/Object;

    new-instance v0, Lid/f;

    invoke-direct {v0, p0}, Lid/f;-><init>(Lid/d;)V

    return-void
.end method


# virtual methods
.method public final b(Ljava/lang/Object;)V
    .registers 6

    :cond_0
    :goto_0
    sget-object v0, Lid/i;->g:Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;

    invoke-virtual {v0, p0}, Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;->get(Ljava/lang/Object;)I

    move-result v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    if-nez v0, :cond_52

    sget-object v0, Lid/d;->h:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    invoke-virtual {v0, p0}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    sget-object v2, Lid/g;->a:Led/z;

    if-eq v1, v2, :cond_0

    if-eq v1, p1, :cond_41

    if-nez p1, :cond_1c

    goto :goto_41

    :cond_1c
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "This mutex is locked by "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", but "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, " is expected"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_41
    :goto_41
    invoke-virtual {v0, p0, v1, v2}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->compareAndSet(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4b

    invoke-virtual {p0}, Lid/i;->release()V

    return-void

    :cond_4b
    invoke-virtual {v0, p0}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    if-eq v3, v1, :cond_41

    goto :goto_0

    :cond_52
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "This mutex is not locked"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final c(Lic/c;)Ljava/lang/Object;
    .registers 6

    :cond_0
    :goto_0
    sget-object v0, Lid/i;->g:Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;

    invoke-virtual {v0, p0}, Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;->get(Ljava/lang/Object;)I

    move-result v1

    iget v2, p0, Lid/i;->a:I

    if-le v1, v2, :cond_17

    :cond_a
    invoke-virtual {v0, p0}, Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;->get(Ljava/lang/Object;)I

    move-result v1

    if-le v1, v2, :cond_0

    invoke-virtual {v0, p0, v1, v2}, Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;->compareAndSet(Ljava/lang/Object;II)Z

    move-result v1

    if-eqz v1, :cond_a

    goto :goto_0

    :cond_17
    if-gtz v1, :cond_52

    invoke-static {p1}, Landroidx/appcompat/widget/i;->n(Lgc/d;)Lgc/d;

    move-result-object p1

    invoke-static {p1}, Lcc/f;->e(Lgc/d;)Lzc/i;

    move-result-object p1

    :try_start_21
    new-instance v1, Lid/d$a;

    invoke-direct {v1, p0, p1}, Lid/d$a;-><init>(Lid/d;Lzc/i;)V

    :cond_26
    invoke-virtual {v0, p0}, Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;->getAndDecrement(Ljava/lang/Object;)I

    move-result v3

    if-gt v3, v2, :cond_26

    if-lez v3, :cond_36

    sget-object v0, Lcc/r;->a:Lcc/r;

    iget-object v2, p0, Lid/i;->b:Lid/j;

    invoke-virtual {v1, v2, v0}, Lid/d$a;->k(Lpc/l;Ljava/lang/Object;)V

    goto :goto_3c

    :cond_36
    invoke-virtual {p0, v1}, Lid/i;->d(Lzc/k2;)Z

    move-result v3
    :try_end_3a
    .catchall {:try_start_21 .. :try_end_3a} :catchall_4d

    if-eqz v3, :cond_26

    :goto_3c
    invoke-virtual {p1}, Lzc/i;->r()Ljava/lang/Object;

    move-result-object p1

    sget-object v0, Lhc/a;->a:Lhc/a;

    if-ne p1, v0, :cond_45

    goto :goto_47

    :cond_45
    sget-object p1, Lcc/r;->a:Lcc/r;

    :goto_47
    if-ne p1, v0, :cond_4a

    return-object p1

    :cond_4a
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :catchall_4d
    move-exception v0

    invoke-virtual {p1}, Lzc/i;->z()V

    throw v0

    :cond_52
    add-int/lit8 v2, v1, -0x1

    invoke-virtual {v0, p0, v1, v2}, Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;->compareAndSet(Ljava/lang/Object;II)Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object p1, Lid/d;->h:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    const/4 v0, 0x0

    invoke-virtual {p1, p0, v0}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1
.end method

.method public final toString()Ljava/lang/String;
    .registers 4

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Mutex@"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Lzc/g0;->b(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "[isLocked="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Lid/i;->g:Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;

    invoke-virtual {v1, p0}, Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;->get(Ljava/lang/Object;)I

    move-result v1

    const/4 v2, 0x0

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    if-nez v1, :cond_21

    const/4 v2, 0x1

    :cond_21
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ",owner="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Lid/d;->h:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    invoke-virtual {v1, p0}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const/16 v1, 0x5d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class id.d.a (id.d$a)
.class public final Lid/d$a;
.super Ljava/lang/Object;

# interfaces
.implements Lzc/h;
.implements Lzc/k2;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lzc/h<",
        "Lcc/r;",
        ">;",
        "Lzc/k2;"
    }
.end annotation


# instance fields
.field public final a:Lzc/i;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lzc/i<",
            "Lcc/r;",
            ">;"
        }
    .end annotation
.end field

.field public final synthetic b:Lid/d;


# direct methods
.method public constructor <init>(Lid/d;Lzc/i;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lid/d$a;->b:Lid/d;

    iput-object p2, p0, Lid/d$a;->a:Lzc/i;

    return-void
.end method


# virtual methods
.method public final b(Led/x;I)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Led/x<",
            "*>;I)V"
        }
    .end annotation

    iget-object v0, p0, Lid/d$a;->a:Lzc/i;

    invoke-virtual {v0, p1, p2}, Lzc/i;->b(Led/x;I)V

    return-void
.end method

.method public final getContext()Lgc/f;
    .registers 2

    iget-object v0, p0, Lid/d$a;->a:Lzc/i;

    iget-object v0, v0, Lzc/i;->e:Lgc/f;

    return-object v0
.end method

.method public final isActive()Z
    .registers 2

    iget-object v0, p0, Lid/d$a;->a:Lzc/i;

    invoke-virtual {v0}, Lzc/i;->isActive()Z

    move-result v0

    return v0
.end method

.method public final k(Lpc/l;Ljava/lang/Object;)V
    .registers 5

    check-cast p2, Lcc/r;

    sget-object p1, Lid/d;->h:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    const/4 v0, 0x0

    iget-object v1, p0, Lid/d$a;->b:Lid/d;

    invoke-virtual {p1, v1, v0}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    new-instance p1, Lid/b;

    invoke-direct {p1, v1, p0}, Lid/b;-><init>(Lid/d;Lid/d$a;)V

    iget-object v0, p0, Lid/d$a;->a:Lzc/i;

    invoke-virtual {v0, p1, p2}, Lzc/i;->k(Lpc/l;Ljava/lang/Object;)V

    return-void
.end method

.method public final l(Lpc/l;Ljava/lang/Object;)Led/z;
    .registers 5

    check-cast p2, Lcc/r;

    new-instance p1, Lid/c;

    iget-object v0, p0, Lid/d$a;->b:Lid/d;

    invoke-direct {p1, v0, p0}, Lid/c;-><init>(Lid/d;Lid/d$a;)V

    iget-object v1, p0, Lid/d$a;->a:Lzc/i;

    invoke-virtual {v1, p1, p2}, Lzc/i;->D(Lpc/l;Ljava/lang/Object;)Led/z;

    move-result-object p1

    if-eqz p1, :cond_17

    sget-object p2, Lid/d;->h:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    const/4 v1, 0x0

    invoke-virtual {p2, v0, v1}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    :cond_17
    return-object p1
.end method

.method public final o(Ljava/lang/Object;)V
    .registers 3

    iget-object v0, p0, Lid/d$a;->a:Lzc/i;

    invoke-virtual {v0, p1}, Lzc/i;->o(Ljava/lang/Object;)V

    return-void
.end method

.method public final resumeWith(Ljava/lang/Object;)V
    .registers 3

    iget-object v0, p0, Lid/d$a;->a:Lzc/i;

    invoke-virtual {v0, p1}, Lzc/i;->resumeWith(Ljava/lang/Object;)V

    return-void
.end method
