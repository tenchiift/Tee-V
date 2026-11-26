###### Class com.applovin.impl.xa (com.applovin.impl.xa)
.class public final synthetic Lcom/applovin/impl/xa;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;I)V
    .registers 3

    iput p2, p0, Lcom/applovin/impl/xa;->a:I

    iput-object p1, p0, Lcom/applovin/impl/xa;->b:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    iget v0, p0, Lcom/applovin/impl/xa;->a:I

    packed-switch v0, :pswitch_data_16

    iget-object v0, p0, Lcom/applovin/impl/xa;->b:Ljava/lang/Object;

    check-cast v0, Lcom/applovin/impl/n4;

    invoke-static {v0}, Lcom/applovin/impl/n4;->o(Lcom/applovin/impl/n4;)V

    return-void

    :pswitch_d
    iget-object v0, p0, Lcom/applovin/impl/xa;->b:Ljava/lang/Object;

    check-cast v0, Lcom/applovin/impl/q2$a;

    invoke-static {v0}, Lcom/applovin/impl/q2$a;->a(Lcom/applovin/impl/q2$a;)V

    return-void

    nop

    :pswitch_data_16
    .packed-switch 0x0
        :pswitch_d
    .end packed-switch
.end method
