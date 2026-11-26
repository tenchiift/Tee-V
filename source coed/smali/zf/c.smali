###### Class zf.c (zf.c)
.class public final Lzf/c;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Lpc/p;

.field public final synthetic b:Ljava/io/IOException;


# direct methods
.method public constructor <init>(Lpc/p;Lzf/e;Ljava/io/IOException;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lzf/c;->a:Lpc/p;

    iput-object p3, p0, Lzf/c;->b:Ljava/io/IOException;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 5

    iget-object v0, p0, Lzf/c;->b:Ljava/io/IOException;

    :try_start_2
    iget-object v1, p0, Lzf/c;->a:Lpc/p;

    instance-of v2, v0, Ljava/net/SocketTimeoutException;

    if-eqz v2, :cond_b

    const/16 v2, 0x1f8

    goto :goto_2f

    :cond_b
    instance-of v2, v0, Ljava/net/UnknownHostException;

    const/16 v3, 0x1f6

    if-eqz v2, :cond_14

    :goto_11
    const/16 v2, 0x1f6

    goto :goto_2f

    :cond_14
    instance-of v2, v0, Ljava/net/ConnectException;

    if-eqz v2, :cond_1b

    const/16 v2, 0x1f7

    goto :goto_2f

    :cond_1b
    instance-of v2, v0, Ljavax/net/ssl/SSLException;

    if-eqz v2, :cond_22

    const/16 v2, 0x1ef

    goto :goto_2f

    :cond_22
    instance-of v2, v0, Ljava/net/NoRouteToHostException;

    if-eqz v2, :cond_27

    goto :goto_11

    :cond_27
    instance-of v2, v0, Ljava/net/ProtocolException;

    if-eqz v2, :cond_2e

    const/16 v2, 0x190

    goto :goto_2f

    :cond_2e
    const/4 v2, -0x1

    :goto_2f
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_3e

    const-string v0, ""

    goto :goto_3e

    :catch_3c
    move-exception v0

    goto :goto_42

    :cond_3e
    :goto_3e
    invoke-interface {v1, v2, v0}, Lpc/p;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_41
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_41} :catch_3c

    return-void

    :goto_42
    const/4 v1, 0x0

    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method
