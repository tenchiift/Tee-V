###### Class com.applovin.impl.sdk.d0 (com.applovin.impl.sdk.d0)
.class public final synthetic Lcom/applovin/impl/sdk/d0;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;

.field public final synthetic c:Ljava/lang/Object;

.field public final synthetic d:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V
    .registers 5

    iput p4, p0, Lcom/applovin/impl/sdk/d0;->a:I

    iput-object p1, p0, Lcom/applovin/impl/sdk/d0;->b:Ljava/lang/Object;

    iput-object p2, p0, Lcom/applovin/impl/sdk/d0;->c:Ljava/lang/Object;

    iput-object p3, p0, Lcom/applovin/impl/sdk/d0;->d:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 5

    iget v0, p0, Lcom/applovin/impl/sdk/d0;->a:I

    packed-switch v0, :pswitch_data_28

    iget-object v0, p0, Lcom/applovin/impl/sdk/d0;->b:Ljava/lang/Object;

    check-cast v0, Lcom/google/android/exoplayer2/drm/d$a;

    iget-object v1, p0, Lcom/applovin/impl/sdk/d0;->c:Ljava/lang/Object;

    check-cast v1, Lcom/google/android/exoplayer2/drm/d;

    iget-object v2, p0, Lcom/applovin/impl/sdk/d0;->d:Ljava/lang/Object;

    check-cast v2, Ljava/lang/Exception;

    iget v3, v0, Lcom/google/android/exoplayer2/drm/d$a;->a:I

    iget-object v0, v0, Lcom/google/android/exoplayer2/drm/d$a;->b:Lg6/q$a;

    invoke-interface {v1, v3, v0, v2}, Lcom/google/android/exoplayer2/drm/d;->G(ILg6/q$a;Ljava/lang/Exception;)V

    return-void

    :pswitch_19
    iget-object v0, p0, Lcom/applovin/impl/sdk/d0;->b:Ljava/lang/Object;

    check-cast v0, Lcom/applovin/impl/sdk/o;

    iget-object v1, p0, Lcom/applovin/impl/sdk/d0;->c:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Long;

    iget-object v2, p0, Lcom/applovin/impl/sdk/d0;->d:Ljava/lang/Object;

    invoke-static {v0, v1, v2}, Lcom/applovin/impl/sdk/o;->a(Lcom/applovin/impl/sdk/o;Ljava/lang/Long;Ljava/lang/Object;)V

    return-void

    nop

    :pswitch_data_28
    .packed-switch 0x0
        :pswitch_19
    .end packed-switch
.end method
