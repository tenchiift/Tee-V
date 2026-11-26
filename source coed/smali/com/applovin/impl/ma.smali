###### Class com.applovin.impl.ma (com.applovin.impl.ma)
.class public final synthetic Lcom/applovin/impl/ma;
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

    iput p1, p0, Lcom/applovin/impl/ma;->a:I

    iput-object p2, p0, Lcom/applovin/impl/ma;->b:Ljava/lang/Object;

    iput-object p3, p0, Lcom/applovin/impl/ma;->c:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    iget v0, p0, Lcom/applovin/impl/ma;->a:I

    packed-switch v0, :pswitch_data_48

    iget-object v0, p0, Lcom/applovin/impl/ma;->b:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Integer;

    iget-object v1, p0, Lcom/applovin/impl/ma;->c:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/unity3d/services/store/core/api/Store;->a(Ljava/lang/Integer;Ljava/lang/String;)V

    return-void

    :pswitch_11
    iget-object v0, p0, Lcom/applovin/impl/ma;->b:Ljava/lang/Object;

    check-cast v0, Lmf/e;

    iget-object v1, p0, Lcom/applovin/impl/ma;->c:Ljava/lang/Object;

    check-cast v1, Lmf/c;

    iget-object v0, v0, Lmf/e;->f:Landroidx/lifecycle/s;

    invoke-static {v1}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, Landroidx/lifecycle/s;->v(Ljava/util/List;)V

    return-void

    :pswitch_23
    iget-object v0, p0, Lcom/applovin/impl/ma;->b:Ljava/lang/Object;

    check-cast v0, Lcom/applovin/sdk/AppLovinAdClickListener;

    iget-object v1, p0, Lcom/applovin/impl/ma;->c:Ljava/lang/Object;

    check-cast v1, Lcom/applovin/sdk/AppLovinAd;

    invoke-static {v0, v1}, Lcom/applovin/impl/v2;->s(Lcom/applovin/sdk/AppLovinAdClickListener;Lcom/applovin/sdk/AppLovinAd;)V

    return-void

    :pswitch_2f
    iget-object v0, p0, Lcom/applovin/impl/ma;->b:Ljava/lang/Object;

    check-cast v0, Lcom/applovin/impl/sdk/l;

    iget-object v1, p0, Lcom/applovin/impl/ma;->c:Ljava/lang/Object;

    check-cast v1, Lcom/applovin/sdk/AppLovinSdk$SdkInitializationListener;

    invoke-static {v0, v1}, Lcom/applovin/impl/sdk/l;->a(Lcom/applovin/impl/sdk/l;Lcom/applovin/sdk/AppLovinSdk$SdkInitializationListener;)V

    return-void

    :pswitch_3b
    iget-object v0, p0, Lcom/applovin/impl/ma;->b:Ljava/lang/Object;

    check-cast v0, Lcom/applovin/impl/n8;

    iget-object v1, p0, Lcom/applovin/impl/ma;->c:Ljava/lang/Object;

    check-cast v1, Landroid/webkit/WebView;

    invoke-static {v0, v1}, Lcom/applovin/impl/n8;->f(Lcom/applovin/impl/n8;Landroid/webkit/WebView;)V

    return-void

    nop

    :pswitch_data_48
    .packed-switch 0x0
        :pswitch_3b
        :pswitch_2f
        :pswitch_23
        :pswitch_11
    .end packed-switch
.end method
