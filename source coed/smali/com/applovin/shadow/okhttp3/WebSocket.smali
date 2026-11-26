###### Class com.applovin.shadow.okhttp3.WebSocket (com.applovin.shadow.okhttp3.WebSocket)
.class public interface abstract Lcom/applovin/shadow/okhttp3/WebSocket;
.super Ljava/lang/Object;


# virtual methods
.method public abstract cancel()V
.end method

.method public abstract close(ILjava/lang/String;)Z
.end method

.method public abstract queueSize()J
.end method

.method public abstract request()Lcom/applovin/shadow/okhttp3/Request;
.end method

.method public abstract send(Lcom/applovin/shadow/okio/ByteString;)Z
.end method

.method public abstract send(Ljava/lang/String;)Z
.end method

###### Class com.applovin.shadow.okhttp3.WebSocket.Factory (com.applovin.shadow.okhttp3.WebSocket$Factory)
.class public interface abstract Lcom/applovin/shadow/okhttp3/WebSocket$Factory;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "Factory"
.end annotation


# virtual methods
.method public abstract newWebSocket(Lcom/applovin/shadow/okhttp3/Request;Lcom/applovin/shadow/okhttp3/WebSocketListener;)Lcom/applovin/shadow/okhttp3/WebSocket;
.end method
