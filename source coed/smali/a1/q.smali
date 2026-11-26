###### Class a1.q (a1.q)
.class public final La1/q;
.super Ljava/lang/Object;


# instance fields
.field public final a:Led/e;

.field public final b:La1/u;

.field public final c:Lbd/b;

.field public final d:Ljava/util/concurrent/atomic/AtomicInteger;


# direct methods
.method public constructor <init>(Led/e;La1/s;Lpc/p;La1/u;)V
    .registers 7

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, La1/q;->a:Led/e;

    iput-object p4, p0, La1/q;->b:La1/u;

    const/4 p4, 0x0

    const/4 v0, 0x6

    const v1, 0x7fffffff

    invoke-static {v1, v0, p4}, Lbd/j;->a(IILbd/a;)Lbd/b;

    move-result-object p4

    iput-object p4, p0, La1/q;->c:Lbd/b;

    new-instance p4, Ljava/util/concurrent/atomic/AtomicInteger;

    const/4 v0, 0x0

    invoke-direct {p4, v0}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    iput-object p4, p0, La1/q;->d:Ljava/util/concurrent/atomic/AtomicInteger;

    iget-object p1, p1, Led/e;->a:Lgc/f;

    sget-object p4, Lzc/j1$a;->a:Lzc/j1$a;

    invoke-interface {p1, p4}, Lgc/f;->get(Lgc/f$c;)Lgc/f$b;

    move-result-object p1

    check-cast p1, Lzc/j1;

    if-nez p1, :cond_27

    return-void

    :cond_27
    new-instance p4, La1/o;

    invoke-direct {p4, p2, p0, p3}, La1/o;-><init>(La1/s;La1/q;Lpc/p;)V

    invoke-interface {p1, p4}, Lzc/j1;->w(Lpc/l;)Lzc/s0;

    return-void
.end method


# virtual methods
.method public final a(La1/r$a;)V
    .registers 5

    iget-object v0, p0, La1/q;->c:Lbd/b;

    invoke-interface {v0, p1}, Lbd/x;->e(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    instance-of v0, p1, Lbd/k$a;

    if-eqz v0, :cond_18

    check-cast p1, Lbd/k$a;

    iget-object p1, p1, Lbd/k$a;->a:Ljava/lang/Throwable;

    if-nez p1, :cond_17

    new-instance p1, Lbd/o;

    const-string v0, "Channel was closed normally"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    :cond_17
    throw p1

    :cond_18
    instance-of p1, p1, Lbd/k$b;

    if-nez p1, :cond_31

    iget-object p1, p0, La1/q;->d:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicInteger;->getAndIncrement()I

    move-result p1

    if-nez p1, :cond_30

    new-instance p1, La1/p;

    const/4 v0, 0x0

    invoke-direct {p1, p0, v0}, La1/p;-><init>(La1/q;Lgc/d;)V

    const/4 v1, 0x3

    iget-object v2, p0, La1/q;->a:Led/e;

    invoke-static {v2, v0, p1, v1}, Lzc/f;->b(Lzc/c0;Lgc/f;Lpc/p;I)Lzc/z1;

    :cond_30
    return-void

    :cond_31
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "Check failed."

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
