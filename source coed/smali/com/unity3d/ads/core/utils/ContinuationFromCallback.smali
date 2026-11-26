###### Class com.unity3d.ads.core.utils.ContinuationFromCallback (com.unity3d.ads.core.utils.ContinuationFromCallback)
.class public final Lcom/unity3d/ads/core/utils/ContinuationFromCallback;
.super Lcom/unity3d/services/core/webview/bridge/WebViewCallback;


# instance fields
.field private final continuation:Lgc/d;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lgc/d<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lgc/d;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lgc/d<",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    const-string v0, ""

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lcom/unity3d/services/core/webview/bridge/WebViewCallback;-><init>(Ljava/lang/String;I)V

    iput-object p1, p0, Lcom/unity3d/ads/core/utils/ContinuationFromCallback;->continuation:Lgc/d;

    return-void
.end method


# virtual methods
.method public varargs error(Ljava/lang/Enum;[Ljava/lang/Object;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Enum<",
            "*>;[",
            "Ljava/lang/Object;",
            ")V"
        }
    .end annotation

    iget-object v0, p0, Lcom/unity3d/ads/core/utils/ContinuationFromCallback;->continuation:Lgc/d;

    new-instance v1, Lcom/unity3d/ads/core/data/model/exception/ExposureException;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Invocation failed with: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, p1, p2}, Lcom/unity3d/ads/core/data/model/exception/ExposureException;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    new-instance p1, Lcc/k$a;

    invoke-direct {p1, v1}, Lcc/k$a;-><init>(Ljava/lang/Throwable;)V

    invoke-interface {v0, p1}, Lgc/d;->resumeWith(Ljava/lang/Object;)V

    return-void
.end method

.method public varargs invoke([Ljava/lang/Object;)V
    .registers 3

    iget-object v0, p0, Lcom/unity3d/ads/core/utils/ContinuationFromCallback;->continuation:Lgc/d;

    invoke-interface {v0, p1}, Lgc/d;->resumeWith(Ljava/lang/Object;)V

    return-void
.end method
