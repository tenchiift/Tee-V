###### Class zf.h (zf.h)
.class public final Lzf/h;
.super Ljava/lang/Object;


# static fields
.field public static final a:Lcc/n;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lag/d;

    const/16 v1, 0x18

    invoke-direct {v0, v1}, Lag/d;-><init>(I)V

    new-instance v1, Lcc/n;

    invoke-direct {v1, v0}, Lcc/n;-><init>(Lpc/a;)V

    sput-object v1, Lzf/h;->a:Lcc/n;

    return-void
.end method

###### Class zf.h.a (zf.h$a)
.class public final Lzf/h$a;
.super Lzf/e;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public volatile a:Lzf/e;

.field public final b:Ljava/util/concurrent/CopyOnWriteArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/CopyOnWriteArrayList<",
            "Lzf/e;",
            ">;"
        }
    .end annotation
.end field

.field public final c:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lzf/e;",
            ">;"
        }
    .end annotation
.end field

.field public final d:Lzf/e;

.field public final e:Ljava/util/concurrent/atomic/AtomicBoolean;


# direct methods
.method public constructor <init>(Ljava/util/List;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "+",
            "Lzf/e;",
            ">;)V"
        }
    .end annotation

    const-wide/16 v0, 0x0

    sget-object v2, Lxa/f;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-direct {p0}, Lzf/e;-><init>()V

    new-instance v0, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    iput-object v0, p0, Lzf/h$a;->b:Ljava/util/concurrent/CopyOnWriteArrayList;

    new-instance v1, Ljava/util/IdentityHashMap;

    invoke-direct {v1}, Ljava/util/IdentityHashMap;-><init>()V

    invoke-static {v1}, Ljava/util/Collections;->newSetFromMap(Ljava/util/Map;)Ljava/util/Set;

    move-result-object v1

    iput-object v1, p0, Lzf/h$a;->c:Ljava/util/Set;

    new-instance v1, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v1, p0, Lzf/h$a;->e:Ljava/util/concurrent/atomic/AtomicBoolean;

    move-object v1, p1

    check-cast v1, Ljava/util/Collection;

    invoke-virtual {v0, v1}, Ljava/util/concurrent/CopyOnWriteArrayList;->addAll(Ljava/util/Collection;)Z

    invoke-static {p1}, Ldc/s;->b0(Ljava/util/List;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lzf/e;

    iput-object p1, p0, Lzf/h$a;->d:Lzf/e;

    return-void
.end method


# virtual methods
.method public final a(Lzf/a;Lpc/p;Lpc/l;)V
    .registers 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lzf/a;",
            "Lpc/p<",
            "-",
            "Ljava/lang/Integer;",
            "-",
            "Ljava/lang/String;",
            "Lcc/r;",
            ">;",
            "Lpc/l<",
            "-",
            "Ljava/lang/String;",
            "Lcc/r;",
            ">;)V"
        }
    .end annotation

    sget-object v0, Lxa/f;->a:[Ljava/lang/String;

    const-wide v1, 0xe00000000L

    invoke-static {v1, v2, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v1, 0x1600000000L

    invoke-static {v1, v2, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v1, 0x1e00000000L

    invoke-static {v1, v2, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    sget-object v0, Lag/g0;->c:Lcc/n;

    const-wide v0, 0x2300000000L

    invoke-static {v0, v1}, Lxa/f;->a(J)V

    iget-object v0, p0, Lzf/h$a;->a:Lzf/e;

    if-eqz v0, :cond_2c

    invoke-virtual {v0, p1, p2, p3}, Lzf/e;->a(Lzf/a;Lpc/p;Lpc/l;)V

    return-void

    :cond_2c
    iget-object v0, p0, Lzf/h$a;->e:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v0

    if-nez v0, :cond_50

    sget-object v0, Lag/g0;->c:Lcc/n;

    const/16 v0, 0x64

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v0

    new-instance v2, Loh/d;

    const/4 v7, 0x1

    move-object v3, p0

    move-object v4, p1

    move-object v5, p2

    move-object v6, p3

    invoke-direct/range {v2 .. v7}, Loh/d;-><init>(Ljava/lang/Object;Ljava/lang/Object;Lcc/a;Ljava/lang/Object;I)V

    invoke-static {v0, v1, v2}, Lag/g0;->c(JLpc/a;)V

    return-void

    :cond_50
    move-object v3, p0

    move-object v4, p1

    move-object v5, p2

    move-object v6, p3

    iget-object p1, v3, Lzf/h$a;->a:Lzf/e;

    if-eqz p1, :cond_61

    iget-object p2, v3, Lzf/h$a;->e:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p2, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    invoke-virtual {p1, v4, v5, v6}, Lzf/e;->a(Lzf/a;Lpc/p;Lpc/l;)V

    return-void

    :cond_61
    invoke-virtual {p0, v4, v5, v6}, Lzf/h$a;->d(Lzf/a;Lpc/p;Lpc/l;)V

    return-void
.end method

.method public final b(Lzf/g;)V
    .registers 4

    const-wide v0, 0xb00000000L

    sget-object p1, Lxa/f;->a:[Ljava/lang/String;

    invoke-static {v0, v1, p1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1}, Ljava/lang/IllegalStateException;-><init>()V

    throw p1
.end method

.method public final d(Lzf/a;Lpc/p;Lpc/l;)V
    .registers 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lzf/a;",
            "Lpc/p<",
            "-",
            "Ljava/lang/Integer;",
            "-",
            "Ljava/lang/String;",
            "Lcc/r;",
            ">;",
            "Lpc/l<",
            "-",
            "Ljava/lang/String;",
            "Lcc/r;",
            ">;)V"
        }
    .end annotation

    sget-object v0, Lag/g0;->c:Lcc/n;

    const-wide v0, 0x2700000000L

    invoke-static {v0, v1}, Lxa/f;->a(J)V

    iget-object v0, p0, Lzf/h$a;->b:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->isEmpty()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_15

    const/4 v0, 0x0

    goto :goto_19

    :cond_15
    invoke-virtual {v0, v2}, Ljava/util/concurrent/CopyOnWriteArrayList;->remove(I)Ljava/lang/Object;

    move-result-object v0

    :goto_19
    move-object v5, v0

    check-cast v5, Lzf/e;

    if-nez v5, :cond_35

    const-wide v0, 0x3100000000L

    invoke-static {v0, v1}, Lxa/f;->a(J)V

    iget-object v0, p0, Lzf/h$a;->d:Lzf/e;

    iput-object v0, p0, Lzf/h$a;->a:Lzf/e;

    iget-object v0, p0, Lzf/h$a;->e:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    iget-object v0, p0, Lzf/h$a;->d:Lzf/e;

    invoke-virtual {v0, p1, p2, p3}, Lzf/e;->a(Lzf/a;Lpc/p;Lpc/l;)V

    return-void

    :cond_35
    new-instance v3, Lzf/g;

    move-object v4, p0

    move-object v6, p1

    move-object v7, p2

    move-object v8, p3

    invoke-direct/range {v3 .. v8}, Lzf/g;-><init>(Lzf/h$a;Lzf/e;Lzf/a;Lpc/p;Lpc/l;)V

    invoke-virtual {v5, v3}, Lzf/e;->b(Lzf/g;)V

    return-void
.end method
