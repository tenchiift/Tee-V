###### Class com.unity3d.services.SDKErrorHandler$special$$inlined$CoroutineExceptionHandler$1 (com.unity3d.services.SDKErrorHandler$special$$inlined$CoroutineExceptionHandler$1)
.class public final Lcom/unity3d/services/SDKErrorHandler$special$$inlined$CoroutineExceptionHandler$1;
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

    const/4 p1, 0x1

    new-array p1, p1, [Ljava/lang/Object;

    const/4 v0, 0x0

    aput-object p2, p1, v0

    const-string p2, "SDKErrorHandler encountered an exception: %s"

    invoke-static {p2, p1}, Lcom/unity3d/services/core/log/DeviceLog;->error(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method
