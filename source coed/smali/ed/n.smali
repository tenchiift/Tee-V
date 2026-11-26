###### Class ed.n (ed.n)
.class public Led/n;
.super Ljava/lang/Object;


# static fields
.field public static final synthetic a:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

.field public static final synthetic b:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

.field public static final synthetic c:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;


# instance fields
.field private volatile synthetic _next$volatile:Ljava/lang/Object;

.field private volatile synthetic _prev$volatile:Ljava/lang/Object;

.field private volatile synthetic _removedRef$volatile:Ljava/lang/Object;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    const-string v0, "_next$volatile"

    const-class v1, Led/n;

    const-class v2, Ljava/lang/Object;

    invoke-static {v1, v2, v0}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->newUpdater(Ljava/lang/Class;Ljava/lang/Class;Ljava/lang/String;)Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    move-result-object v0

    sput-object v0, Led/n;->a:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    const-string v0, "_prev$volatile"

    invoke-static {v1, v2, v0}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->newUpdater(Ljava/lang/Class;Ljava/lang/Class;Ljava/lang/String;)Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    move-result-object v0

    sput-object v0, Led/n;->b:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    const-string v0, "_removedRef$volatile"

    invoke-static {v1, v2, v0}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->newUpdater(Ljava/lang/Class;Ljava/lang/Class;Ljava/lang/String;)Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    move-result-object v0

    sput-object v0, Led/n;->c:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p0, p0, Led/n;->_next$volatile:Ljava/lang/Object;

    iput-object p0, p0, Led/n;->_prev$volatile:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final e()Led/n;
    .registers 10

    :goto_0
    sget-object v0, Led/n;->b:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    invoke-virtual {v0, p0}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Led/n;

    const/4 v2, 0x0

    move-object v3, v1

    :goto_a
    move-object v4, v2

    :goto_b
    sget-object v5, Led/n;->a:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    invoke-virtual {v5, v3}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    if-ne v6, p0, :cond_24

    if-ne v1, v3, :cond_16

    goto :goto_2d

    :cond_16
    invoke-virtual {v0, p0, v1, v3}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->compareAndSet(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1d

    goto :goto_2d

    :cond_1d
    invoke-virtual {v0, p0}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-eq v2, v1, :cond_16

    goto :goto_0

    :cond_24
    invoke-virtual {p0}, Led/n;->i()Z

    move-result v7

    if-eqz v7, :cond_2b

    return-object v2

    :cond_2b
    if-nez v6, :cond_2e

    :goto_2d
    return-object v3

    :cond_2e
    instance-of v7, v6, Led/t;

    if-eqz v7, :cond_38

    check-cast v6, Led/t;

    invoke-virtual {v6, v3}, Led/t;->a(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_38
    instance-of v7, v6, Led/u;

    if-eqz v7, :cond_58

    if-eqz v4, :cond_51

    check-cast v6, Led/u;

    iget-object v6, v6, Led/u;->a:Led/n;

    :cond_42
    invoke-virtual {v5, v4, v3, v6}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->compareAndSet(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_4a

    move-object v3, v4

    goto :goto_a

    :cond_4a
    invoke-virtual {v5, v4}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    if-eq v7, v3, :cond_42

    goto :goto_0

    :cond_51
    invoke-virtual {v0, v3}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Led/n;

    goto :goto_b

    :cond_58
    move-object v4, v6

    check-cast v4, Led/n;

    move-object v8, v4

    move-object v4, v3

    move-object v3, v8

    goto :goto_b
.end method

.method public final f(Led/n;)V
    .registers 5

    :goto_0
    sget-object v0, Led/n;->b:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Led/n;

    invoke-virtual {p0}, Led/n;->g()Ljava/lang/Object;

    move-result-object v2

    if-eq v2, p1, :cond_f

    goto :goto_1e

    :cond_f
    invoke-virtual {v0, p1, v1, p0}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->compareAndSet(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1f

    invoke-virtual {p0}, Led/n;->i()Z

    move-result v0

    if-eqz v0, :cond_1e

    invoke-virtual {p1}, Led/n;->e()Led/n;

    :cond_1e
    :goto_1e
    return-void

    :cond_1f
    invoke-virtual {v0, p1}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-eq v2, v1, :cond_f

    goto :goto_0
.end method

.method public final g()Ljava/lang/Object;
    .registers 3

    :goto_0
    sget-object v0, Led/n;->a:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    invoke-virtual {v0, p0}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    instance-of v1, v0, Led/t;

    if-nez v1, :cond_b

    return-object v0

    :cond_b
    check-cast v0, Led/t;

    invoke-virtual {v0, p0}, Led/t;->a(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0
.end method

.method public final h()Led/n;
    .registers 3

    invoke-virtual {p0}, Led/n;->g()Ljava/lang/Object;

    move-result-object v0

    instance-of v1, v0, Led/u;

    if-eqz v1, :cond_c

    move-object v1, v0

    check-cast v1, Led/u;

    goto :goto_d

    :cond_c
    const/4 v1, 0x0

    :goto_d
    if-eqz v1, :cond_15

    iget-object v1, v1, Led/u;->a:Led/n;

    if-nez v1, :cond_14

    goto :goto_15

    :cond_14
    return-object v1

    :cond_15
    :goto_15
    check-cast v0, Led/n;

    return-object v0
.end method

.method public i()Z
    .registers 2

    invoke-virtual {p0}, Led/n;->g()Ljava/lang/Object;

    move-result-object v0

    instance-of v0, v0, Led/u;

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 8

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    new-instance v1, Led/n$b;

    const-string v5, "getClassSimpleName(Ljava/lang/Object;)Ljava/lang/String;"

    const/4 v6, 0x1

    const-class v3, Lzc/g0;

    const-string v4, "classSimpleName"

    move-object v2, p0

    invoke-direct/range {v1 .. v6}, Lkotlin/jvm/internal/v;-><init>(Ljava/lang/Object;Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;I)V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const/16 v1, 0x40

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-static {p0}, Lzc/g0;->b(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class ed.n.a (ed.n$a)
.class public abstract Led/n$a;
.super Led/b;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Led/b<",
        "Led/n;",
        ">;"
    }
.end annotation


# instance fields
.field public final b:Lzc/o1;

.field public c:Lzc/s1;


# direct methods
.method public constructor <init>(Lzc/o1;)V
    .registers 2

    invoke-direct {p0}, Led/b;-><init>()V

    iput-object p1, p0, Led/n$a;->b:Lzc/o1;

    return-void
.end method


# virtual methods
.method public final b(Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 7

    check-cast p1, Led/n;

    if-nez p2, :cond_6

    const/4 p2, 0x1

    goto :goto_7

    :cond_6
    const/4 p2, 0x0

    :goto_7
    iget-object v0, p0, Led/n$a;->b:Lzc/o1;

    if-eqz p2, :cond_d

    move-object v1, v0

    goto :goto_f

    :cond_d
    iget-object v1, p0, Led/n$a;->c:Lzc/s1;

    :goto_f
    if-eqz v1, :cond_27

    sget-object v2, Led/n;->a:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    :cond_13
    invoke-virtual {v2, p1, p0, v1}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->compareAndSet(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_21

    if-eqz p2, :cond_27

    iget-object p1, p0, Led/n$a;->c:Lzc/s1;

    invoke-virtual {v0, p1}, Led/n;->f(Led/n;)V

    return-void

    :cond_21
    invoke-virtual {v2, p1}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    if-eq v3, p0, :cond_13

    :cond_27
    return-void
.end method

###### Class ed.n.b (ed.n$b)
.class public final synthetic Led/n$b;
.super Lkotlin/jvm/internal/s;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1001
    name = null
.end annotation


# virtual methods
.method public final get()Ljava/lang/Object;
    .registers 2

    iget-object v0, p0, Lkotlin/jvm/internal/c;->receiver:Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
