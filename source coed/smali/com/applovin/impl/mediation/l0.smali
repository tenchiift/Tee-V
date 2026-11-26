###### Class com.applovin.impl.mediation.l0 (com.applovin.impl.mediation.l0)
.class public final synthetic Lcom/applovin/impl/mediation/l0;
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

    iput p1, p0, Lcom/applovin/impl/mediation/l0;->a:I

    iput-object p2, p0, Lcom/applovin/impl/mediation/l0;->b:Ljava/lang/Object;

    iput-object p3, p0, Lcom/applovin/impl/mediation/l0;->c:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    iget v0, p0, Lcom/applovin/impl/mediation/l0;->a:I

    packed-switch v0, :pswitch_data_1e

    iget-object v0, p0, Lcom/applovin/impl/mediation/l0;->b:Ljava/lang/Object;

    check-cast v0, Lcom/applovin/impl/mediation/h;

    iget-object v1, p0, Lcom/applovin/impl/mediation/l0;->c:Ljava/lang/Object;

    check-cast v1, Landroid/app/Activity;

    invoke-static {v0, v1}, Lcom/applovin/impl/mediation/h;->d(Lcom/applovin/impl/mediation/h;Landroid/app/Activity;)V

    return-void

    :pswitch_11
    iget-object v0, p0, Lcom/applovin/impl/mediation/l0;->b:Ljava/lang/Object;

    check-cast v0, Lcom/applovin/impl/mediation/h$b;

    iget-object v1, p0, Lcom/applovin/impl/mediation/l0;->c:Ljava/lang/Object;

    check-cast v1, Landroid/os/Bundle;

    invoke-static {v0, v1}, Lcom/applovin/impl/mediation/h$b;->f(Lcom/applovin/impl/mediation/h$b;Landroid/os/Bundle;)V

    return-void

    nop

    :pswitch_data_1e
    .packed-switch 0x0
        :pswitch_11
    .end packed-switch
.end method
