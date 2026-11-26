###### Class com.unity3d.services.core.di.ServiceFactoryKt (com.unity3d.services.core.di.ServiceFactoryKt)
.class public final Lcom/unity3d/services/core/di/ServiceFactoryKt;
.super Ljava/lang/Object;


# direct methods
.method public static final factoryOf(Lpc/a;)Lcc/e;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lpc/a<",
            "+TT;>;)",
            "Lcc/e<",
            "TT;>;"
        }
    .end annotation

    new-instance v0, Lcom/unity3d/services/core/di/Factory;

    invoke-direct {v0, p0}, Lcom/unity3d/services/core/di/Factory;-><init>(Lpc/a;)V

    return-object v0
.end method
