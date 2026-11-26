###### Class m3.k (m3.k)
.class public final Lm3/k;
.super Ljava/lang/Object;

# interfaces
.implements Lokhttp3/Callback;
.implements Lpc/l;


# instance fields
.field public final a:Lokhttp3/Call;

.field public final b:Lzc/i;


# direct methods
.method public constructor <init>(Lokhttp3/Call;Lzc/i;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lm3/k;->a:Lokhttp3/Call;

    iput-object p2, p0, Lm3/k;->b:Lzc/i;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    check-cast p1, Ljava/lang/Throwable;

    :try_start_2
    iget-object p1, p0, Lm3/k;->a:Lokhttp3/Call;

    invoke-interface {p1}, Lokhttp3/Call;->cancel()V
    :try_end_7
    .catchall {:try_start_2 .. :try_end_7} :catchall_7

    :catchall_7
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1
.end method

.method public final onFailure(Lokhttp3/Call;Ljava/io/IOException;)V
    .registers 3

    invoke-interface {p1}, Lokhttp3/Call;->isCanceled()Z

    move-result p1

    if-nez p1, :cond_10

    new-instance p1, Lcc/k$a;

    invoke-direct {p1, p2}, Lcc/k$a;-><init>(Ljava/lang/Throwable;)V

    iget-object p2, p0, Lm3/k;->b:Lzc/i;

    invoke-virtual {p2, p1}, Lzc/i;->resumeWith(Ljava/lang/Object;)V

    :cond_10
    return-void
.end method

.method public final onResponse(Lokhttp3/Call;Lokhttp3/Response;)V
    .registers 3

    iget-object p1, p0, Lm3/k;->b:Lzc/i;

    invoke-virtual {p1, p2}, Lzc/i;->resumeWith(Ljava/lang/Object;)V

    return-void
.end method
