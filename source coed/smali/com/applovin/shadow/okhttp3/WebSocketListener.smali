###### Class com.applovin.shadow.okhttp3.WebSocketListener (com.applovin.shadow.okhttp3.WebSocketListener)
.class public abstract Lcom/applovin/shadow/okhttp3/WebSocketListener;
.super Ljava/lang/Object;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClosed(Lcom/applovin/shadow/okhttp3/WebSocket;ILjava/lang/String;)V
    .registers 4

    return-void
.end method

.method public onClosing(Lcom/applovin/shadow/okhttp3/WebSocket;ILjava/lang/String;)V
    .registers 4

    return-void
.end method

.method public onFailure(Lcom/applovin/shadow/okhttp3/WebSocket;Ljava/lang/Throwable;Lcom/applovin/shadow/okhttp3/Response;)V
    .registers 4

    return-void
.end method

.method public onMessage(Lcom/applovin/shadow/okhttp3/WebSocket;Lcom/applovin/shadow/okio/ByteString;)V
    .registers 3

    return-void
.end method

.method public onMessage(Lcom/applovin/shadow/okhttp3/WebSocket;Ljava/lang/String;)V
    .registers 3

    return-void
.end method

.method public onOpen(Lcom/applovin/shadow/okhttp3/WebSocket;Lcom/applovin/shadow/okhttp3/Response;)V
    .registers 3

    return-void
.end method
