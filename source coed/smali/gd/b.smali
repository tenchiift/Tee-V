###### Class gd.b (gd.b)
.class public final Lgd/b;
.super Lzc/a1;

# interfaces
.implements Ljava/util/concurrent/Executor;


# static fields
.field public static final a:Lgd/b;

.field public static final b:Lzc/y;


# direct methods
.method static constructor <clinit>()V
    .registers 4

    new-instance v0, Lgd/b;

    invoke-direct {v0}, Lzc/a1;-><init>()V

    sput-object v0, Lgd/b;->a:Lgd/b;

    sget-object v0, Lgd/j;->a:Lgd/j;

    sget v1, Led/a0;->a:I

    const/16 v2, 0x40

    if-ge v2, v1, :cond_10

    goto :goto_12

    :cond_10
    const/16 v1, 0x40

    :goto_12
    const/16 v2, 0xc

    const-string v3, "kotlinx.coroutines.io.parallelism"

    invoke-static {v1, v2, v3}, Lcom/google/android/gms/common/api/internal/n;->i(IILjava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lgd/j;->S(I)Lzc/y;

    move-result-object v0

    sput-object v0, Lgd/b;->b:Lzc/y;

    return-void
.end method


# virtual methods
.method public final P(Lgc/f;Ljava/lang/Runnable;)V
    .registers 4

    sget-object v0, Lgd/b;->b:Lzc/y;

    invoke-virtual {v0, p1, p2}, Lzc/y;->P(Lgc/f;Ljava/lang/Runnable;)V

    return-void
.end method

.method public final Q(Lgc/f;Ljava/lang/Runnable;)V
    .registers 4

    sget-object v0, Lgd/b;->b:Lzc/y;

    invoke-virtual {v0, p1, p2}, Lzc/y;->Q(Lgc/f;Ljava/lang/Runnable;)V

    return-void
.end method

.method public final S(I)Lzc/y;
    .registers 3

    const/4 p1, 0x1

    sget-object v0, Lgd/j;->a:Lgd/j;

    invoke-virtual {v0, p1}, Lgd/j;->S(I)Lzc/y;

    move-result-object p1

    return-object p1
.end method

.method public final T()Ljava/util/concurrent/Executor;
    .registers 1

    return-object p0
.end method

.method public final close()V
    .registers 3

    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Cannot be invoked on Dispatchers.IO"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final execute(Ljava/lang/Runnable;)V
    .registers 3

    sget-object v0, Lgc/g;->a:Lgc/g;

    invoke-virtual {p0, v0, p1}, Lgd/b;->P(Lgc/f;Ljava/lang/Runnable;)V

    return-void
.end method

.method public final toString()Ljava/lang/String;
    .registers 2

    const-string v0, "Dispatchers.IO"

    return-object v0
.end method
