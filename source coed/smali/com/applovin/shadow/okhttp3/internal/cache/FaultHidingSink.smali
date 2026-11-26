###### Class com.applovin.shadow.okhttp3.internal.cache.FaultHidingSink (com.applovin.shadow.okhttp3.internal.cache.FaultHidingSink)
.class public Lcom/applovin/shadow/okhttp3/internal/cache/FaultHidingSink;
.super Lcom/applovin/shadow/okio/ForwardingSink;


# instance fields
.field private hasErrors:Z

.field private final onException:Lpc/l;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lpc/l<",
            "Ljava/io/IOException;",
            "Lcc/r;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcom/applovin/shadow/okio/Sink;Lpc/l;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/applovin/shadow/okio/Sink;",
            "Lpc/l<",
            "-",
            "Ljava/io/IOException;",
            "Lcc/r;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0, p1}, Lcom/applovin/shadow/okio/ForwardingSink;-><init>(Lcom/applovin/shadow/okio/Sink;)V

    iput-object p2, p0, Lcom/applovin/shadow/okhttp3/internal/cache/FaultHidingSink;->onException:Lpc/l;

    return-void
.end method


# virtual methods
.method public close()V
    .registers 3

    iget-boolean v0, p0, Lcom/applovin/shadow/okhttp3/internal/cache/FaultHidingSink;->hasErrors:Z

    if-eqz v0, :cond_5

    return-void

    :cond_5
    :try_start_5
    invoke-super {p0}, Lcom/applovin/shadow/okio/ForwardingSink;->close()V
    :try_end_8
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_8} :catch_9

    return-void

    :catch_9
    move-exception v0

    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/applovin/shadow/okhttp3/internal/cache/FaultHidingSink;->hasErrors:Z

    iget-object v1, p0, Lcom/applovin/shadow/okhttp3/internal/cache/FaultHidingSink;->onException:Lpc/l;

    invoke-interface {v1, v0}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public flush()V
    .registers 3

    iget-boolean v0, p0, Lcom/applovin/shadow/okhttp3/internal/cache/FaultHidingSink;->hasErrors:Z

    if-eqz v0, :cond_5

    return-void

    :cond_5
    :try_start_5
    invoke-super {p0}, Lcom/applovin/shadow/okio/ForwardingSink;->flush()V
    :try_end_8
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_8} :catch_9

    return-void

    :catch_9
    move-exception v0

    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/applovin/shadow/okhttp3/internal/cache/FaultHidingSink;->hasErrors:Z

    iget-object v1, p0, Lcom/applovin/shadow/okhttp3/internal/cache/FaultHidingSink;->onException:Lpc/l;

    invoke-interface {v1, v0}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public final getOnException()Lpc/l;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lpc/l<",
            "Ljava/io/IOException;",
            "Lcc/r;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/applovin/shadow/okhttp3/internal/cache/FaultHidingSink;->onException:Lpc/l;

    return-object v0
.end method

.method public write(Lcom/applovin/shadow/okio/Buffer;J)V
    .registers 5

    iget-boolean v0, p0, Lcom/applovin/shadow/okhttp3/internal/cache/FaultHidingSink;->hasErrors:Z

    if-eqz v0, :cond_8

    invoke-virtual {p1, p2, p3}, Lcom/applovin/shadow/okio/Buffer;->skip(J)V

    return-void

    :cond_8
    :try_start_8
    invoke-super {p0, p1, p2, p3}, Lcom/applovin/shadow/okio/ForwardingSink;->write(Lcom/applovin/shadow/okio/Buffer;J)V
    :try_end_b
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_b} :catch_c

    return-void

    :catch_c
    move-exception p1

    const/4 p2, 0x1

    iput-boolean p2, p0, Lcom/applovin/shadow/okhttp3/internal/cache/FaultHidingSink;->hasErrors:Z

    iget-object p2, p0, Lcom/applovin/shadow/okhttp3/internal/cache/FaultHidingSink;->onException:Lpc/l;

    invoke-interface {p2, p1}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method
