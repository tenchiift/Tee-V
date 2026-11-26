###### Class com.applovin.shadow.okhttp3.internal.http.ExchangeCodec (com.applovin.shadow.okhttp3.internal.http.ExchangeCodec)
.class public interface abstract Lcom/applovin/shadow/okhttp3/internal/http/ExchangeCodec;
.super Ljava/lang/Object;


# static fields
.field public static final Companion:Lcom/applovin/shadow/okhttp3/internal/http/ExchangeCodec$Companion;

.field public static final DISCARD_STREAM_TIMEOUT_MILLIS:I = 0x64


# direct methods
.method static constructor <clinit>()V
    .registers 1

    sget-object v0, Lcom/applovin/shadow/okhttp3/internal/http/ExchangeCodec$Companion;->$$INSTANCE:Lcom/applovin/shadow/okhttp3/internal/http/ExchangeCodec$Companion;

    sput-object v0, Lcom/applovin/shadow/okhttp3/internal/http/ExchangeCodec;->Companion:Lcom/applovin/shadow/okhttp3/internal/http/ExchangeCodec$Companion;

    return-void
.end method


# virtual methods
.method public abstract cancel()V
.end method

.method public abstract createRequestBody(Lcom/applovin/shadow/okhttp3/Request;J)Lcom/applovin/shadow/okio/Sink;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract finishRequest()V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract flushRequest()V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract getConnection()Lcom/applovin/shadow/okhttp3/internal/connection/RealConnection;
.end method

.method public abstract openResponseBodySource(Lcom/applovin/shadow/okhttp3/Response;)Lcom/applovin/shadow/okio/Source;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract readResponseHeaders(Z)Lcom/applovin/shadow/okhttp3/Response$Builder;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract reportedContentLength(Lcom/applovin/shadow/okhttp3/Response;)J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract trailers()Lcom/applovin/shadow/okhttp3/Headers;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract writeRequestHeaders(Lcom/applovin/shadow/okhttp3/Request;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

###### Class com.applovin.shadow.okhttp3.internal.http.ExchangeCodec.Companion (com.applovin.shadow.okhttp3.internal.http.ExchangeCodec$Companion)
.class public final Lcom/applovin/shadow/okhttp3/internal/http/ExchangeCodec$Companion;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Companion"
.end annotation


# static fields
.field static final synthetic $$INSTANCE:Lcom/applovin/shadow/okhttp3/internal/http/ExchangeCodec$Companion;

.field public static final DISCARD_STREAM_TIMEOUT_MILLIS:I = 0x64


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lcom/applovin/shadow/okhttp3/internal/http/ExchangeCodec$Companion;

    invoke-direct {v0}, Lcom/applovin/shadow/okhttp3/internal/http/ExchangeCodec$Companion;-><init>()V

    sput-object v0, Lcom/applovin/shadow/okhttp3/internal/http/ExchangeCodec$Companion;->$$INSTANCE:Lcom/applovin/shadow/okhttp3/internal/http/ExchangeCodec$Companion;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
