###### Class com.unity3d.ads.core.configuration.ForceAlternativeFlow (com.unity3d.ads.core.configuration.ForceAlternativeFlow)
.class public final Lcom/unity3d/ads/core/configuration/ForceAlternativeFlow;
.super Ljava/lang/Object;


# instance fields
.field private final _forceAlternativeFlow:Lcd/g0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcd/g0<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {v0}, Lcd/t0;->a(Ljava/lang/Object;)Lcd/s0;

    move-result-object v0

    iput-object v0, p0, Lcom/unity3d/ads/core/configuration/ForceAlternativeFlow;->_forceAlternativeFlow:Lcd/g0;

    return-void
.end method


# virtual methods
.method public final getForceAlternativeFlow()Z
    .registers 2

    iget-object v0, p0, Lcom/unity3d/ads/core/configuration/ForceAlternativeFlow;->_forceAlternativeFlow:Lcd/g0;

    invoke-interface {v0}, Lcd/g0;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method public final invoke(Z)V
    .registers 5

    iget-object v0, p0, Lcom/unity3d/ads/core/configuration/ForceAlternativeFlow;->_forceAlternativeFlow:Lcd/g0;

    :cond_2
    invoke-interface {v0}, Lcd/g0;->getValue()Ljava/lang/Object;

    move-result-object v1

    move-object v2, v1

    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Lcd/g0;->f(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    return-void
.end method
