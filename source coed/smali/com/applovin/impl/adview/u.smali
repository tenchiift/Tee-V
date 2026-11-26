###### Class com.applovin.impl.adview.u (com.applovin.impl.adview.u)
.class public final synthetic Lcom/applovin/impl/adview/u;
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

    iput p4, p0, Lcom/applovin/impl/adview/u;->a:I

    iput-object p1, p0, Lcom/applovin/impl/adview/u;->b:Ljava/lang/Object;

    iput-object p2, p0, Lcom/applovin/impl/adview/u;->c:Ljava/lang/Object;

    iput-object p3, p0, Lcom/applovin/impl/adview/u;->d:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lwb/m;Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;Ljava/lang/String;)V
    .registers 5

    const/4 v0, 0x4

    iput v0, p0, Lcom/applovin/impl/adview/u;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/applovin/impl/adview/u;->b:Ljava/lang/Object;

    iput-object p2, p0, Lcom/applovin/impl/adview/u;->d:Ljava/lang/Object;

    iput-object p3, p0, Lcom/applovin/impl/adview/u;->c:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    iget v0, p0, Lcom/applovin/impl/adview/u;->a:I

    packed-switch v0, :pswitch_data_58

    iget-object v0, p0, Lcom/applovin/impl/adview/u;->b:Ljava/lang/Object;

    check-cast v0, Lwb/m;

    iget-object v1, p0, Lcom/applovin/impl/adview/u;->d:Ljava/lang/Object;

    check-cast v1, Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;

    iget-object v2, p0, Lcom/applovin/impl/adview/u;->c:Ljava/lang/Object;

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-interface {v1, v0, v2}, Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;->onSharedPreferenceChanged(Landroid/content/SharedPreferences;Ljava/lang/String;)V

    return-void

    :pswitch_18
    iget-object v0, p0, Lcom/applovin/impl/adview/u;->b:Ljava/lang/Object;

    check-cast v0, Lcom/applovin/sdk/AppLovinAdRewardListener;

    iget-object v1, p0, Lcom/applovin/impl/adview/u;->c:Ljava/lang/Object;

    check-cast v1, Lcom/applovin/sdk/AppLovinAd;

    iget-object v2, p0, Lcom/applovin/impl/adview/u;->d:Ljava/lang/Object;

    check-cast v2, Ljava/util/Map;

    invoke-static {v0, v1, v2}, Lcom/applovin/impl/v2;->L(Lcom/applovin/sdk/AppLovinAdRewardListener;Lcom/applovin/sdk/AppLovinAd;Ljava/util/Map;)V

    return-void

    :pswitch_28
    iget-object v0, p0, Lcom/applovin/impl/adview/u;->b:Ljava/lang/Object;

    check-cast v0, Lcom/applovin/impl/u4;

    iget-object v1, p0, Lcom/applovin/impl/adview/u;->c:Ljava/lang/Object;

    check-cast v1, Ljava/util/concurrent/Executor;

    iget-object v2, p0, Lcom/applovin/impl/adview/u;->d:Ljava/lang/Object;

    check-cast v2, Lcom/applovin/impl/u4$b;

    invoke-static {v0, v1, v2}, Lcom/applovin/impl/u4;->a(Lcom/applovin/impl/u4;Ljava/util/concurrent/Executor;Lcom/applovin/impl/u4$b;)V

    return-void

    :pswitch_38
    iget-object v0, p0, Lcom/applovin/impl/adview/u;->b:Ljava/lang/Object;

    check-cast v0, Lcom/applovin/impl/mediation/h;

    iget-object v1, p0, Lcom/applovin/impl/adview/u;->c:Ljava/lang/Object;

    check-cast v1, Lcom/applovin/impl/a3;

    iget-object v2, p0, Lcom/applovin/impl/adview/u;->d:Ljava/lang/Object;

    check-cast v2, Ljava/lang/Runnable;

    invoke-static {v0, v1, v2}, Lcom/applovin/impl/mediation/h;->q(Lcom/applovin/impl/mediation/h;Lcom/applovin/impl/a3;Ljava/lang/Runnable;)V

    return-void

    :pswitch_48
    iget-object v0, p0, Lcom/applovin/impl/adview/u;->b:Ljava/lang/Object;

    check-cast v0, Lcom/applovin/impl/adview/a;

    iget-object v1, p0, Lcom/applovin/impl/adview/u;->c:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    iget-object v2, p0, Lcom/applovin/impl/adview/u;->d:Ljava/lang/Object;

    check-cast v2, Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lcom/applovin/impl/adview/a;->n(Lcom/applovin/impl/adview/a;Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :pswitch_data_58
    .packed-switch 0x0
        :pswitch_48
        :pswitch_38
        :pswitch_28
        :pswitch_18
    .end packed-switch
.end method
