###### Class com.unity3d.ads.core.domain.billing.IsBillingClientAvailable (com.unity3d.ads.core.domain.billing.IsBillingClientAvailable)
.class public final Lcom/unity3d/ads/core/domain/billing/IsBillingClientAvailable;
.super Ljava/lang/Object;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Z
    .registers 3

    :try_start_0
    const-string v0, "com.android.billingclient.api.BillingClient"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0
    :try_end_6
    .catchall {:try_start_0 .. :try_end_6} :catchall_7

    goto :goto_e

    :catchall_7
    move-exception v0

    new-instance v1, Lcc/k$a;

    invoke-direct {v1, v0}, Lcc/k$a;-><init>(Ljava/lang/Throwable;)V

    move-object v0, v1

    :goto_e
    instance-of v0, v0, Lcc/k$a;

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method
