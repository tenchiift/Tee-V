###### Class bg.h (bg.h)
.class public final Lbg/h;
.super Ljava/io/FilterReader;


# instance fields
.field public final a:Lokhttp3/Response;


# direct methods
.method public constructor <init>(Ljava/io/InputStreamReader;Lokhttp3/Response;)V
    .registers 3

    invoke-direct {p0, p1}, Ljava/io/FilterReader;-><init>(Ljava/io/Reader;)V

    iput-object p2, p0, Lbg/h;->a:Lokhttp3/Response;

    return-void
.end method


# virtual methods
.method public final close()V
    .registers 3

    iget-object v0, p0, Lbg/h;->a:Lokhttp3/Response;

    :try_start_2
    invoke-super {p0}, Ljava/io/FilterReader;->close()V
    :try_end_5
    .catchall {:try_start_2 .. :try_end_5} :catchall_9

    invoke-virtual {v0}, Lokhttp3/Response;->close()V

    return-void

    :catchall_9
    move-exception v1

    invoke-virtual {v0}, Lokhttp3/Response;->close()V

    throw v1
.end method
