###### Class com.applovin.shadow.okhttp3.EventListener (com.applovin.shadow.okhttp3.EventListener)
.class public abstract Lcom/applovin/shadow/okhttp3/EventListener;
.super Ljava/lang/Object;


# static fields
.field public static final Companion:Lcom/applovin/shadow/okhttp3/EventListener$Companion;

.field public static final NONE:Lcom/applovin/shadow/okhttp3/EventListener;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lcom/applovin/shadow/okhttp3/EventListener$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/applovin/shadow/okhttp3/EventListener$Companion;-><init>(Lkotlin/jvm/internal/g;)V

    sput-object v0, Lcom/applovin/shadow/okhttp3/EventListener;->Companion:Lcom/applovin/shadow/okhttp3/EventListener$Companion;

    new-instance v0, Lcom/applovin/shadow/okhttp3/EventListener$Companion$NONE$1;

    invoke-direct {v0}, Lcom/applovin/shadow/okhttp3/EventListener$Companion$NONE$1;-><init>()V

    sput-object v0, Lcom/applovin/shadow/okhttp3/EventListener;->NONE:Lcom/applovin/shadow/okhttp3/EventListener;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public cacheConditionalHit(Lcom/applovin/shadow/okhttp3/Call;Lcom/applovin/shadow/okhttp3/Response;)V
    .registers 3

    return-void
.end method

.method public cacheHit(Lcom/applovin/shadow/okhttp3/Call;Lcom/applovin/shadow/okhttp3/Response;)V
    .registers 3

    return-void
.end method

.method public cacheMiss(Lcom/applovin/shadow/okhttp3/Call;)V
    .registers 2

    return-void
.end method

.method public callEnd(Lcom/applovin/shadow/okhttp3/Call;)V
    .registers 2

    return-void
.end method

.method public callFailed(Lcom/applovin/shadow/okhttp3/Call;Ljava/io/IOException;)V
    .registers 3

    return-void
.end method

.method public callStart(Lcom/applovin/shadow/okhttp3/Call;)V
    .registers 2

    return-void
.end method

.method public canceled(Lcom/applovin/shadow/okhttp3/Call;)V
    .registers 2

    return-void
.end method

.method public connectEnd(Lcom/applovin/shadow/okhttp3/Call;Ljava/net/InetSocketAddress;Ljava/net/Proxy;Lcom/applovin/shadow/okhttp3/Protocol;)V
    .registers 5

    return-void
.end method

.method public connectFailed(Lcom/applovin/shadow/okhttp3/Call;Ljava/net/InetSocketAddress;Ljava/net/Proxy;Lcom/applovin/shadow/okhttp3/Protocol;Ljava/io/IOException;)V
    .registers 6

    return-void
.end method

.method public connectStart(Lcom/applovin/shadow/okhttp3/Call;Ljava/net/InetSocketAddress;Ljava/net/Proxy;)V
    .registers 4

    return-void
.end method

.method public connectionAcquired(Lcom/applovin/shadow/okhttp3/Call;Lcom/applovin/shadow/okhttp3/Connection;)V
    .registers 3

    return-void
.end method

.method public connectionReleased(Lcom/applovin/shadow/okhttp3/Call;Lcom/applovin/shadow/okhttp3/Connection;)V
    .registers 3

    return-void
.end method

.method public dnsEnd(Lcom/applovin/shadow/okhttp3/Call;Ljava/lang/String;Ljava/util/List;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/applovin/shadow/okhttp3/Call;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/net/InetAddress;",
            ">;)V"
        }
    .end annotation

    return-void
.end method

.method public dnsStart(Lcom/applovin/shadow/okhttp3/Call;Ljava/lang/String;)V
    .registers 3

    return-void
.end method

.method public proxySelectEnd(Lcom/applovin/shadow/okhttp3/Call;Lcom/applovin/shadow/okhttp3/HttpUrl;Ljava/util/List;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/applovin/shadow/okhttp3/Call;",
            "Lcom/applovin/shadow/okhttp3/HttpUrl;",
            "Ljava/util/List<",
            "Ljava/net/Proxy;",
            ">;)V"
        }
    .end annotation

    return-void
.end method

.method public proxySelectStart(Lcom/applovin/shadow/okhttp3/Call;Lcom/applovin/shadow/okhttp3/HttpUrl;)V
    .registers 3

    return-void
.end method

.method public requestBodyEnd(Lcom/applovin/shadow/okhttp3/Call;J)V
    .registers 4

    return-void
.end method

.method public requestBodyStart(Lcom/applovin/shadow/okhttp3/Call;)V
    .registers 2

    return-void
.end method

.method public requestFailed(Lcom/applovin/shadow/okhttp3/Call;Ljava/io/IOException;)V
    .registers 3

    return-void
.end method

.method public requestHeadersEnd(Lcom/applovin/shadow/okhttp3/Call;Lcom/applovin/shadow/okhttp3/Request;)V
    .registers 3

    return-void
.end method

.method public requestHeadersStart(Lcom/applovin/shadow/okhttp3/Call;)V
    .registers 2

    return-void
.end method

.method public responseBodyEnd(Lcom/applovin/shadow/okhttp3/Call;J)V
    .registers 4

    return-void
.end method

.method public responseBodyStart(Lcom/applovin/shadow/okhttp3/Call;)V
    .registers 2

    return-void
.end method

.method public responseFailed(Lcom/applovin/shadow/okhttp3/Call;Ljava/io/IOException;)V
    .registers 3

    return-void
.end method

.method public responseHeadersEnd(Lcom/applovin/shadow/okhttp3/Call;Lcom/applovin/shadow/okhttp3/Response;)V
    .registers 3

    return-void
.end method

.method public responseHeadersStart(Lcom/applovin/shadow/okhttp3/Call;)V
    .registers 2

    return-void
.end method

.method public satisfactionFailure(Lcom/applovin/shadow/okhttp3/Call;Lcom/applovin/shadow/okhttp3/Response;)V
    .registers 3

    return-void
.end method

.method public secureConnectEnd(Lcom/applovin/shadow/okhttp3/Call;Lcom/applovin/shadow/okhttp3/Handshake;)V
    .registers 3

    return-void
.end method

.method public secureConnectStart(Lcom/applovin/shadow/okhttp3/Call;)V
    .registers 2

    return-void
.end method

###### Class com.applovin.shadow.okhttp3.EventListener.Companion (com.applovin.shadow.okhttp3.EventListener$Companion)
.class public final Lcom/applovin/shadow/okhttp3/EventListener$Companion;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Companion"
.end annotation


# direct methods
.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/g;)V
    .registers 2

    invoke-direct {p0}, Lcom/applovin/shadow/okhttp3/EventListener$Companion;-><init>()V

    return-void
.end method

###### Class com.applovin.shadow.okhttp3.EventListener.Factory (com.applovin.shadow.okhttp3.EventListener$Factory)
.class public interface abstract Lcom/applovin/shadow/okhttp3/EventListener$Factory;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "Factory"
.end annotation


# virtual methods
.method public abstract create(Lcom/applovin/shadow/okhttp3/Call;)Lcom/applovin/shadow/okhttp3/EventListener;
.end method

###### Class com.applovin.shadow.okhttp3.EventListener$Companion$NONE$1 (com.applovin.shadow.okhttp3.EventListener$Companion$NONE$1)
.class public final Lcom/applovin/shadow/okhttp3/EventListener$Companion$NONE$1;
.super Lcom/applovin/shadow/okhttp3/EventListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lcom/applovin/shadow/okhttp3/EventListener;-><init>()V

    return-void
.end method
