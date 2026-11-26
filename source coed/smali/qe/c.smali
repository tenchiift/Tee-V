###### Class qe.c (qe.c)
.class public final Lqe/c;
.super Lqe/a;


# instance fields
.field public final b:Lqe/c$a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lqe/c$a<",
            "[B>;"
        }
    .end annotation
.end field

.field public final c:Lqe/c$a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lqe/c$a<",
            "[I>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lqe/c$a;

    invoke-direct {v0}, Lqe/c$a;-><init>()V

    iput-object v0, p0, Lqe/c;->b:Lqe/c$a;

    new-instance v0, Lqe/c$a;

    invoke-direct {v0}, Lqe/c$a;-><init>()V

    iput-object v0, p0, Lqe/c;->c:Lqe/c$a;

    return-void
.end method

.method public static e(Lqe/c$a;I)Ljava/lang/Object;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lqe/c$a<",
            "TT;>;I)TT;"
        }
    .end annotation

    const v0, 0x8000

    if-ge p1, v0, :cond_6

    goto :goto_1d

    :cond_6
    monitor-enter p0

    :try_start_7
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/util/AbstractMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lqe/c$b;

    monitor-exit p0
    :try_end_12
    .catchall {:try_start_7 .. :try_end_12} :catchall_26

    if-nez p1, :cond_15

    goto :goto_1d

    :cond_15
    invoke-virtual {p1}, Lqe/c$b;->a()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/ref/Reference;

    if-nez p0, :cond_1f

    :goto_1d
    const/4 p0, 0x0

    return-object p0

    :cond_1f
    invoke-virtual {p0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object p0

    if-eqz p0, :cond_15

    return-object p0

    :catchall_26
    move-exception p1

    :try_start_27
    monitor-exit p0
    :try_end_28
    .catchall {:try_start_27 .. :try_end_28} :catchall_26

    throw p1
.end method

.method public static f(Lqe/c$a;Ljava/lang/Object;I)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lqe/c$a<",
            "TT;>;TT;I)V"
        }
    .end annotation

    const v0, 0x8000

    if-ge p2, v0, :cond_6

    return-void

    :cond_6
    monitor-enter p0

    :try_start_7
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/util/AbstractMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lqe/c$b;

    if-nez v0, :cond_22

    new-instance v0, Lqe/c$b;

    invoke-direct {v0}, Lqe/c$b;-><init>()V

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {p0, p2, v0}, Ljava/util/AbstractMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_22

    :catchall_20
    move-exception p1

    goto :goto_2c

    :cond_22
    :goto_22
    monitor-exit p0
    :try_end_23
    .catchall {:try_start_7 .. :try_end_23} :catchall_20

    new-instance p0, Ljava/lang/ref/SoftReference;

    invoke-direct {p0, p1}, Ljava/lang/ref/SoftReference;-><init>(Ljava/lang/Object;)V

    invoke-virtual {v0, p0}, Lqe/c$b;->b(Ljava/lang/ref/SoftReference;)V

    return-void

    :goto_2c
    :try_start_2c
    monitor-exit p0
    :try_end_2d
    .catchall {:try_start_2c .. :try_end_2d} :catchall_20

    throw p1
.end method


# virtual methods
.method public final a(I)[B
    .registers 3

    iget-object v0, p0, Lqe/c;->b:Lqe/c$a;

    invoke-static {v0, p1}, Lqe/c;->e(Lqe/c$a;I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    if-nez v0, :cond_d

    new-array p1, p1, [B

    return-object p1

    :cond_d
    return-object v0
.end method

.method public final b(IZ)[I
    .registers 4

    iget-object v0, p0, Lqe/c;->c:Lqe/c$a;

    invoke-static {v0, p1}, Lqe/c;->e(Lqe/c$a;I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [I

    if-nez v0, :cond_d

    new-array p1, p1, [I

    return-object p1

    :cond_d
    if-eqz p2, :cond_13

    const/4 p1, 0x0

    invoke-static {v0, p1}, Ljava/util/Arrays;->fill([II)V

    :cond_13
    return-object v0
.end method

.method public final c([B)V
    .registers 4

    iget-object v0, p0, Lqe/c;->b:Lqe/c$a;

    array-length v1, p1

    invoke-static {v0, p1, v1}, Lqe/c;->f(Lqe/c$a;Ljava/lang/Object;I)V

    return-void
.end method

.method public final d([I)V
    .registers 4

    iget-object v0, p0, Lqe/c;->c:Lqe/c$a;

    array-length v1, p1

    invoke-static {v0, p1, v1}, Lqe/c;->f(Lqe/c$a;Ljava/lang/Object;I)V

    return-void
.end method

###### Class qe.c.a (qe.c$a)
.class public final Lqe/c$a;
.super Ljava/util/LinkedHashMap;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/util/LinkedHashMap<",
        "Ljava/lang/Integer;",
        "Lqe/c$b<",
        "Ljava/lang/ref/Reference<",
        "TT;>;>;>;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 4

    const/high16 v0, 0x3f400000    # 0.75f

    const/4 v1, 0x1

    const/16 v2, 0x40

    invoke-direct {p0, v2, v0, v1}, Ljava/util/LinkedHashMap;-><init>(IFZ)V

    return-void
.end method


# virtual methods
.method public final removeEldestEntry(Ljava/util/Map$Entry;)Z
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map$Entry<",
            "Ljava/lang/Integer;",
            "Lqe/c$b<",
            "Ljava/lang/ref/Reference<",
            "TT;>;>;>;)Z"
        }
    .end annotation

    invoke-virtual {p0}, Ljava/util/AbstractMap;->size()I

    move-result p1

    const/16 v0, 0x20

    if-le p1, v0, :cond_a

    const/4 p1, 0x1

    return p1

    :cond_a
    const/4 p1, 0x0

    return p1
.end method

###### Class qe.c.b (qe.c$b)
.class public final Lqe/c$b;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "b"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# instance fields
.field public final a:[Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "[TT;"
        }
    .end annotation
.end field

.field public b:I


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x200

    new-array v0, v0, [Ljava/lang/Object;

    iput-object v0, p0, Lqe/c$b;->a:[Ljava/lang/Object;

    const/4 v0, 0x0

    iput v0, p0, Lqe/c$b;->b:I

    return-void
.end method


# virtual methods
.method public final declared-synchronized a()Ljava/lang/Object;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    monitor-enter p0

    :try_start_1
    iget-object v0, p0, Lqe/c$b;->a:[Ljava/lang/Object;

    iget v1, p0, Lqe/c$b;->b:I

    aget-object v2, v0, v1

    const/4 v3, 0x0

    aput-object v3, v0, v1

    add-int/lit8 v1, v1, -0x1

    and-int/lit16 v0, v1, 0x1ff

    iput v0, p0, Lqe/c$b;->b:I
    :try_end_10
    .catchall {:try_start_1 .. :try_end_10} :catchall_12

    monitor-exit p0

    return-object v2

    :catchall_12
    move-exception v0

    :try_start_13
    monitor-exit p0
    :try_end_14
    .catchall {:try_start_13 .. :try_end_14} :catchall_12

    throw v0
.end method

.method public final declared-synchronized b(Ljava/lang/ref/SoftReference;)V
    .registers 4

    monitor-enter p0

    :try_start_1
    iget v0, p0, Lqe/c$b;->b:I

    add-int/lit8 v0, v0, 0x1

    and-int/lit16 v0, v0, 0x1ff

    iput v0, p0, Lqe/c$b;->b:I

    iget-object v1, p0, Lqe/c$b;->a:[Ljava/lang/Object;

    aput-object p1, v1, v0
    :try_end_d
    .catchall {:try_start_1 .. :try_end_d} :catchall_f

    monitor-exit p0

    return-void

    :catchall_f
    move-exception p1

    :try_start_10
    monitor-exit p0
    :try_end_11
    .catchall {:try_start_10 .. :try_end_11} :catchall_f

    throw p1
.end method

###### Class qe.c.C0318c (qe.c$c)
.class public final Lqe/c$c;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "c"
.end annotation


# static fields
.field public static final a:Lqe/c;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lqe/c;

    invoke-direct {v0}, Lqe/c;-><init>()V

    sput-object v0, Lqe/c$c;->a:Lqe/c;

    return-void
.end method
