###### Class com.unity3d.ads.core.domain.CleanUpWhenOpportunityExpires$special$$inlined$CoroutineExceptionHandler$1 (com.unity3d.ads.core.domain.CleanUpWhenOpportunityExpires$special$$inlined$CoroutineExceptionHandler$1)
.class public final Lcom/unity3d/ads/core/domain/CleanUpWhenOpportunityExpires$special$$inlined$CoroutineExceptionHandler$1;
.super Lgc/a;

# interfaces
.implements Lzc/z;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# direct methods
.method public constructor <init>(Lzc/z$a;)V
    .registers 2

    invoke-direct {p0, p1}, Lgc/a;-><init>(Lgc/f$c;)V

    return-void
.end method


# virtual methods
.method public handleException(Lgc/f;Ljava/lang/Throwable;)V
    .registers 4

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "CleanUpExpiredOpportunity: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/unity3d/services/core/log/DeviceLog;->debug(Ljava/lang/String;)V

    return-void
.end method
