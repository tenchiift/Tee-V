###### Class com.applovin.impl.na (com.applovin.impl.na)
.class public final synthetic Lcom/applovin/impl/na;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;I)V
    .registers 3

    iput p2, p0, Lcom/applovin/impl/na;->a:I

    iput-object p1, p0, Lcom/applovin/impl/na;->b:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    iget v0, p0, Lcom/applovin/impl/na;->a:I

    packed-switch v0, :pswitch_data_2e

    iget-object v0, p0, Lcom/applovin/impl/na;->b:Ljava/lang/Object;

    check-cast v0, Lcom/applovin/impl/z1;

    invoke-static {v0}, Lcom/applovin/impl/z1;->E(Lcom/applovin/impl/z1;)V

    return-void

    :pswitch_d
    iget-object v0, p0, Lcom/applovin/impl/na;->b:Ljava/lang/Object;

    check-cast v0, Lcom/applovin/impl/h4;

    invoke-static {v0}, Lcom/applovin/impl/h4;->g(Lcom/applovin/impl/h4;)V

    return-void

    :pswitch_15
    iget-object v0, p0, Lcom/applovin/impl/na;->b:Ljava/lang/Object;

    check-cast v0, Lcom/applovin/impl/f1;

    invoke-static {v0}, Lcom/applovin/impl/f1;->e(Lcom/applovin/impl/f1;)V

    return-void

    :pswitch_1d
    iget-object v0, p0, Lcom/applovin/impl/na;->b:Ljava/lang/Object;

    check-cast v0, Lcom/applovin/impl/a;

    invoke-virtual {v0}, Lcom/applovin/impl/a;->b()V

    return-void

    :pswitch_25
    iget-object v0, p0, Lcom/applovin/impl/na;->b:Ljava/lang/Object;

    check-cast v0, Lcom/applovin/impl/n8$a;

    invoke-static {v0}, Lcom/applovin/impl/n8$a;->b(Lcom/applovin/impl/n8$a;)V

    return-void

    nop

    :pswitch_data_2e
    .packed-switch 0x0
        :pswitch_25
        :pswitch_1d
        :pswitch_15
        :pswitch_d
    .end packed-switch
.end method
