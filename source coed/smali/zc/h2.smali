###### Class zc.h2 (zc.h2)
.class public final Lzc/h2;
.super Lzc/y;


# static fields
.field public static final synthetic a:I


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lzc/h2;

    invoke-direct {v0}, Lzc/y;-><init>()V

    return-void
.end method


# virtual methods
.method public final P(Lgc/f;Ljava/lang/Runnable;)V
    .registers 3

    sget-object p2, Lzc/l2;->b:Lzc/l2$a;

    invoke-interface {p1, p2}, Lgc/f;->get(Lgc/f$c;)Lgc/f$b;

    move-result-object p1

    check-cast p1, Lzc/l2;

    if-eqz p1, :cond_e

    const/4 p2, 0x1

    iput-boolean p2, p1, Lzc/l2;->a:Z

    return-void

    :cond_e
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    const-string p2, "Dispatchers.Unconfined.dispatch function can only be used by the yield function. If you wrap Unconfined dispatcher in your code, make sure you properly delegate isDispatchNeeded and dispatch calls."

    invoke-direct {p1, p2}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final S(I)Lzc/y;
    .registers 3

    new-instance p1, Ljava/lang/UnsupportedOperationException;

    const-string v0, "limitedParallelism is not supported for Dispatchers.Unconfined"

    invoke-direct {p1, v0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final toString()Ljava/lang/String;
    .registers 2

    const-string v0, "Dispatchers.Unconfined"

    return-object v0
.end method
