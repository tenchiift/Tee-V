###### Class ed.c (ed.c)
.class public final Led/c;
.super Ljava/lang/Object;


# static fields
.field public static final a:Led/z;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    new-instance v0, Led/z;

    const-string v1, "CLOSED"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Led/z;-><init>(Ljava/lang/Object;I)V

    sput-object v0, Led/c;->a:Led/z;

    return-void
.end method

.method public static final a(Led/x;JLpc/p;)Ljava/lang/Object;
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<S:",
            "Led/x<",
            "TS;>;>(TS;J",
            "Lpc/p<",
            "-",
            "Ljava/lang/Long;",
            "-TS;+TS;>;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    :goto_0
    iget-wide v0, p0, Led/x;->c:J

    cmp-long v2, v0, p1

    if-ltz v2, :cond_e

    invoke-virtual {p0}, Led/x;->d()Z

    move-result v0

    if-eqz v0, :cond_d

    goto :goto_e

    :cond_d
    return-object p0

    :cond_e
    :goto_e
    sget-object v0, Led/d;->a:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    invoke-virtual {v0, p0}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    sget-object v2, Led/c;->a:Led/z;

    if-ne v1, v2, :cond_19

    return-object v2

    :cond_19
    check-cast v1, Led/d;

    check-cast v1, Led/x;

    if-eqz v1, :cond_21

    :cond_1f
    :goto_1f
    move-object p0, v1

    goto :goto_0

    :cond_21
    iget-wide v1, p0, Led/x;->c:J

    const-wide/16 v3, 0x1

    add-long/2addr v1, v3

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-interface {p3, v1, p0}, Lpc/p;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Led/x;

    :cond_30
    const/4 v2, 0x0

    invoke-virtual {v0, p0, v2, v1}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->compareAndSet(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_41

    invoke-virtual {p0}, Led/x;->d()Z

    move-result v0

    if-eqz v0, :cond_1f

    invoke-virtual {p0}, Led/d;->e()V

    goto :goto_1f

    :cond_41
    invoke-virtual {v0, p0}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_30

    goto :goto_0
.end method
