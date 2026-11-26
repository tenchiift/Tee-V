###### Class com.applovin.impl.z8 (com.applovin.impl.z8)
.class public final synthetic Lcom/applovin/impl/z8;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;

.field public final synthetic c:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;Ljava/lang/Object;)V
    .registers 4

    iput p1, p0, Lcom/applovin/impl/z8;->a:I

    iput-object p2, p0, Lcom/applovin/impl/z8;->b:Ljava/lang/Object;

    iput-object p3, p0, Lcom/applovin/impl/z8;->c:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    iget v0, p0, Lcom/applovin/impl/z8;->a:I

    packed-switch v0, :pswitch_data_4e

    iget-object v0, p0, Lcom/applovin/impl/z8;->b:Ljava/lang/Object;

    check-cast v0, Lcom/applovin/impl/y1;

    iget-object v1, p0, Lcom/applovin/impl/z8;->c:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/applovin/impl/y1;->b(Lcom/applovin/impl/y1;Ljava/lang/String;)V

    return-void

    :pswitch_11
    iget-object v0, p0, Lcom/applovin/impl/z8;->b:Ljava/lang/Object;

    check-cast v0, Lcom/applovin/impl/sdk/nativeAd/AppLovinNativeAdLoadListener;

    iget-object v1, p0, Lcom/applovin/impl/z8;->c:Ljava/lang/Object;

    check-cast v1, Lcom/applovin/impl/sdk/AppLovinError;

    invoke-static {v0, v1}, Lcom/applovin/impl/v2;->q(Lcom/applovin/impl/sdk/nativeAd/AppLovinNativeAdLoadListener;Lcom/applovin/impl/sdk/AppLovinError;)V

    return-void

    :pswitch_1d
    iget-object v0, p0, Lcom/applovin/impl/z8;->b:Ljava/lang/Object;

    check-cast v0, Lcom/applovin/impl/v0;

    iget-object v1, p0, Lcom/applovin/impl/z8;->c:Ljava/lang/Object;

    check-cast v1, Landroid/app/Activity;

    invoke-static {v0, v1}, Lcom/applovin/impl/v0;->c(Lcom/applovin/impl/v0;Landroid/app/Activity;)V

    return-void

    :pswitch_29
    iget-object v0, p0, Lcom/applovin/impl/z8;->b:Ljava/lang/Object;

    check-cast v0, Landroid/content/Context;

    iget-object v1, p0, Lcom/applovin/impl/z8;->c:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/applovin/impl/q7;->c(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    :pswitch_35
    iget-object v0, p0, Lcom/applovin/impl/z8;->b:Ljava/lang/Object;

    check-cast v0, Lcom/applovin/impl/i6;

    iget-object v1, p0, Lcom/applovin/impl/z8;->c:Ljava/lang/Object;

    check-cast v1, Lcom/applovin/impl/mediation/MaxErrorImpl;

    invoke-static {v0, v1}, Lcom/applovin/impl/i6;->e(Lcom/applovin/impl/i6;Lcom/applovin/impl/mediation/MaxErrorImpl;)V

    return-void

    :pswitch_41
    iget-object v0, p0, Lcom/applovin/impl/z8;->b:Ljava/lang/Object;

    check-cast v0, Lcom/applovin/impl/d4$c;

    iget-object v1, p0, Lcom/applovin/impl/z8;->c:Ljava/lang/Object;

    check-cast v1, Lcom/applovin/impl/d4$d;

    invoke-static {v0, v1}, Lcom/applovin/impl/d4$b;->b(Lcom/applovin/impl/d4$c;Lcom/applovin/impl/d4$d;)V

    return-void

    nop

    :pswitch_data_4e
    .packed-switch 0x0
        :pswitch_41
        :pswitch_35
        :pswitch_29
        :pswitch_1d
        :pswitch_11
    .end packed-switch
.end method
