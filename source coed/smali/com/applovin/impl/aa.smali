###### Class com.applovin.impl.aa (com.applovin.impl.aa)
.class public final synthetic Lcom/applovin/impl/aa;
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

    iput p1, p0, Lcom/applovin/impl/aa;->a:I

    iput-object p2, p0, Lcom/applovin/impl/aa;->b:Ljava/lang/Object;

    iput-object p3, p0, Lcom/applovin/impl/aa;->c:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    iget v0, p0, Lcom/applovin/impl/aa;->a:I

    packed-switch v0, :pswitch_data_2a

    iget-object v0, p0, Lcom/applovin/impl/aa;->b:Ljava/lang/Object;

    check-cast v0, Landroid/webkit/WebView;

    iget-object v1, p0, Lcom/applovin/impl/aa;->c:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/applovin/impl/p8;->f(Landroid/webkit/WebView;Ljava/lang/String;)V

    return-void

    :pswitch_11
    iget-object v0, p0, Lcom/applovin/impl/aa;->b:Ljava/lang/Object;

    check-cast v0, Lcom/applovin/impl/n8;

    iget-object v1, p0, Lcom/applovin/impl/aa;->c:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/applovin/impl/n8;->e(Lcom/applovin/impl/n8;Ljava/lang/String;)V

    return-void

    :pswitch_1d
    iget-object v0, p0, Lcom/applovin/impl/aa;->b:Ljava/lang/Object;

    check-cast v0, Lcom/applovin/impl/k2$b;

    iget-object v1, p0, Lcom/applovin/impl/aa;->c:Ljava/lang/Object;

    check-cast v1, Lcom/applovin/sdk/AppLovinAd;

    invoke-static {v0, v1}, Lcom/applovin/impl/k2$b;->b(Lcom/applovin/impl/k2$b;Lcom/applovin/sdk/AppLovinAd;)V

    return-void

    nop

    :pswitch_data_2a
    .packed-switch 0x0
        :pswitch_1d
        :pswitch_11
    .end packed-switch
.end method
