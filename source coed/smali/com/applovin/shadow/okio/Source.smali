###### Class com.applovin.shadow.okio.Source (com.applovin.shadow.okio.Source)
.class public interface abstract Lcom/applovin/shadow/okio/Source;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/io/Closeable;


# virtual methods
.method public abstract close()V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract read(Lcom/applovin/shadow/okio/Buffer;J)J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract timeout()Lcom/applovin/shadow/okio/Timeout;
.end method
