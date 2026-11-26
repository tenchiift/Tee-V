###### Class com.applovin.shadow.okhttp3.Call (com.applovin.shadow.okhttp3.Call)
.class public interface abstract Lcom/applovin/shadow/okhttp3/Call;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Cloneable;


# virtual methods
.method public abstract cancel()V
.end method

.method public abstract clone()Lcom/applovin/shadow/okhttp3/Call;
.end method

.method public abstract enqueue(Lcom/applovin/shadow/okhttp3/Callback;)V
.end method

.method public abstract execute()Lcom/applovin/shadow/okhttp3/Response;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract isCanceled()Z
.end method

.method public abstract isExecuted()Z
.end method

.method public abstract request()Lcom/applovin/shadow/okhttp3/Request;
.end method

.method public abstract timeout()Lcom/applovin/shadow/okio/Timeout;
.end method

###### Class com.applovin.shadow.okhttp3.Call.Factory (com.applovin.shadow.okhttp3.Call$Factory)
.class public interface abstract Lcom/applovin/shadow/okhttp3/Call$Factory;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "Factory"
.end annotation


# virtual methods
.method public abstract newCall(Lcom/applovin/shadow/okhttp3/Request;)Lcom/applovin/shadow/okhttp3/Call;
.end method
