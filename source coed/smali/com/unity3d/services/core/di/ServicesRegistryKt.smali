###### Class com.unity3d.services.core.di.ServicesRegistryKt (com.unity3d.services.core.di.ServicesRegistryKt)
.class public final Lcom/unity3d/services/core/di/ServicesRegistryKt;
.super Ljava/lang/Object;


# direct methods
.method public static final registry(Lpc/l;)Lcom/unity3d/services/core/di/ServicesRegistry;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lpc/l<",
            "-",
            "Lcom/unity3d/services/core/di/ServicesRegistry;",
            "Lcc/r;",
            ">;)",
            "Lcom/unity3d/services/core/di/ServicesRegistry;"
        }
    .end annotation

    new-instance v0, Lcom/unity3d/services/core/di/ServicesRegistry;

    invoke-direct {v0}, Lcom/unity3d/services/core/di/ServicesRegistry;-><init>()V

    invoke-interface {p0, v0}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-object v0
.end method
