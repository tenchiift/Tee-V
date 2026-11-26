###### Class com.applovin.impl.i9 (com.applovin.impl.i9)
.class public final synthetic Lcom/applovin/impl/i9;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;

.field public final synthetic c:Ljava/lang/Object;

.field public final synthetic d:Ljava/lang/Object;

.field public final synthetic e:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V
    .registers 6

    iput p5, p0, Lcom/applovin/impl/i9;->a:I

    iput-object p1, p0, Lcom/applovin/impl/i9;->b:Ljava/lang/Object;

    iput-object p2, p0, Lcom/applovin/impl/i9;->c:Ljava/lang/Object;

    iput-object p3, p0, Lcom/applovin/impl/i9;->d:Ljava/lang/Object;

    iput-object p4, p0, Lcom/applovin/impl/i9;->e:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 5

    iget v0, p0, Lcom/applovin/impl/i9;->a:I

    packed-switch v0, :pswitch_data_42

    iget-object v0, p0, Lcom/applovin/impl/i9;->b:Ljava/lang/Object;

    check-cast v0, Lcom/applovin/impl/sdk/d;

    iget-object v1, p0, Lcom/applovin/impl/i9;->c:Ljava/lang/Object;

    check-cast v1, Ljava/io/File;

    iget-object v2, p0, Lcom/applovin/impl/i9;->d:Ljava/lang/Object;

    check-cast v2, Lcom/applovin/impl/sdk/d$c;

    iget-object v3, p0, Lcom/applovin/impl/i9;->e:Ljava/lang/Object;

    check-cast v3, Lcom/applovin/impl/sdk/d$a;

    invoke-static {v0, v1, v2, v3}, Lcom/applovin/impl/sdk/d;->b(Lcom/applovin/impl/sdk/d;Ljava/io/File;Lcom/applovin/impl/sdk/d$c;Lcom/applovin/impl/sdk/d$a;)V

    return-void

    :pswitch_19
    iget-object v0, p0, Lcom/applovin/impl/i9;->b:Ljava/lang/Object;

    check-cast v0, Lcom/applovin/impl/sdk/EventServiceImpl;

    iget-object v1, p0, Lcom/applovin/impl/i9;->c:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    iget-object v2, p0, Lcom/applovin/impl/i9;->d:Ljava/lang/Object;

    check-cast v2, Ljava/util/Map;

    iget-object v3, p0, Lcom/applovin/impl/i9;->e:Ljava/lang/Object;

    check-cast v3, Ljava/util/Map;

    invoke-static {v0, v1, v2, v3}, Lcom/applovin/impl/sdk/EventServiceImpl;->b(Lcom/applovin/impl/sdk/EventServiceImpl;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;)V

    return-void

    :pswitch_2d
    iget-object v0, p0, Lcom/applovin/impl/i9;->b:Ljava/lang/Object;

    check-cast v0, Lcom/applovin/impl/g1;

    iget-object v1, p0, Lcom/applovin/impl/i9;->c:Ljava/lang/Object;

    check-cast v1, Lcom/applovin/impl/sdk/nativeAd/AppLovinNativeAdImpl;

    iget-object v2, p0, Lcom/applovin/impl/i9;->d:Ljava/lang/Object;

    check-cast v2, Landroid/app/Activity;

    iget-object v3, p0, Lcom/applovin/impl/i9;->e:Ljava/lang/Object;

    check-cast v3, Landroid/net/Uri;

    invoke-static {v0, v1, v2, v3}, Lcom/applovin/impl/g1;->c(Lcom/applovin/impl/g1;Lcom/applovin/impl/sdk/nativeAd/AppLovinNativeAdImpl;Landroid/app/Activity;Landroid/net/Uri;)V

    return-void

    nop

    :pswitch_data_42
    .packed-switch 0x0
        :pswitch_2d
        :pswitch_19
    .end packed-switch
.end method
