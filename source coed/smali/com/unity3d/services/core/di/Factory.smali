###### Class com.unity3d.services.core.di.Factory (com.unity3d.services.core.di.Factory)
.class final Lcom/unity3d/services/core/di/Factory;
.super Ljava/lang/Object;

# interfaces
.implements Lcc/e;


# instance fields
.field private final initializer:Lpc/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lpc/a<",
            "TT;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lpc/a;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lpc/a<",
            "+TT;>;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/unity3d/services/core/di/Factory;->initializer:Lpc/a;

    return-void
.end method


# virtual methods
.method public getValue()Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    iget-object v0, p0, Lcom/unity3d/services/core/di/Factory;->initializer:Lpc/a;

    invoke-interface {v0}, Lpc/a;->invoke()Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public isInitialized()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method
