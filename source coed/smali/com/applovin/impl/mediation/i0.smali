###### Class com.applovin.impl.mediation.i0 (com.applovin.impl.mediation.i0)
.class public final synthetic Lcom/applovin/impl/mediation/i0;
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

    iput p5, p0, Lcom/applovin/impl/mediation/i0;->a:I

    iput-object p1, p0, Lcom/applovin/impl/mediation/i0;->b:Ljava/lang/Object;

    iput-object p2, p0, Lcom/applovin/impl/mediation/i0;->c:Ljava/lang/Object;

    iput-object p3, p0, Lcom/applovin/impl/mediation/i0;->d:Ljava/lang/Object;

    iput-object p4, p0, Lcom/applovin/impl/mediation/i0;->e:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 5

    iget v0, p0, Lcom/applovin/impl/mediation/i0;->a:I

    packed-switch v0, :pswitch_data_2e

    iget-object v0, p0, Lcom/applovin/impl/mediation/i0;->b:Ljava/lang/Object;

    check-cast v0, Lcom/applovin/impl/mediation/h;

    iget-object v1, p0, Lcom/applovin/impl/mediation/i0;->c:Ljava/lang/Object;

    check-cast v1, Lcom/applovin/mediation/adapter/MaxAdapter$OnCompletionListener;

    iget-object v2, p0, Lcom/applovin/impl/mediation/i0;->d:Ljava/lang/Object;

    check-cast v2, Lcom/applovin/mediation/adapter/parameters/MaxAdapterInitializationParameters;

    iget-object v3, p0, Lcom/applovin/impl/mediation/i0;->e:Ljava/lang/Object;

    check-cast v3, Landroid/app/Activity;

    invoke-static {v0, v1, v2, v3}, Lcom/applovin/impl/mediation/h;->p(Lcom/applovin/impl/mediation/h;Lcom/applovin/mediation/adapter/MaxAdapter$OnCompletionListener;Lcom/applovin/mediation/adapter/parameters/MaxAdapterInitializationParameters;Landroid/app/Activity;)V

    return-void

    :pswitch_19
    iget-object v0, p0, Lcom/applovin/impl/mediation/i0;->b:Ljava/lang/Object;

    check-cast v0, Lcom/applovin/impl/mediation/h$b;

    iget-object v1, p0, Lcom/applovin/impl/mediation/i0;->c:Ljava/lang/Object;

    check-cast v1, Lcom/applovin/impl/e3;

    iget-object v2, p0, Lcom/applovin/impl/mediation/i0;->d:Ljava/lang/Object;

    check-cast v2, Lcom/applovin/mediation/MaxReward;

    iget-object v3, p0, Lcom/applovin/impl/mediation/i0;->e:Ljava/lang/Object;

    check-cast v3, Landroid/os/Bundle;

    invoke-static {v0, v1, v2, v3}, Lcom/applovin/impl/mediation/h$b;->i(Lcom/applovin/impl/mediation/h$b;Lcom/applovin/impl/e3;Lcom/applovin/mediation/MaxReward;Landroid/os/Bundle;)V

    return-void

    nop

    :pswitch_data_2e
    .packed-switch 0x0
        :pswitch_19
    .end packed-switch
.end method
