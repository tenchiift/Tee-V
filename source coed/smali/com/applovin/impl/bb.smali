###### Class com.applovin.impl.bb (com.applovin.impl.bb)
.class public final synthetic Lcom/applovin/impl/bb;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;I)V
    .registers 3

    iput p2, p0, Lcom/applovin/impl/bb;->a:I

    iput-object p1, p0, Lcom/applovin/impl/bb;->b:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    iget v0, p0, Lcom/applovin/impl/bb;->a:I

    packed-switch v0, :pswitch_data_1e

    iget-object v0, p0, Lcom/applovin/impl/bb;->b:Ljava/lang/Object;

    check-cast v0, Lcom/applovin/impl/y1;

    invoke-static {v0}, Lcom/applovin/impl/y1;->l(Lcom/applovin/impl/y1;)V

    return-void

    :pswitch_d
    iget-object v0, p0, Lcom/applovin/impl/bb;->b:Ljava/lang/Object;

    check-cast v0, Lcom/applovin/impl/j0;

    invoke-static {v0}, Lcom/applovin/impl/j0;->k(Lcom/applovin/impl/j0;)V

    return-void

    :pswitch_15
    iget-object v0, p0, Lcom/applovin/impl/bb;->b:Ljava/lang/Object;

    check-cast v0, Lcom/applovin/impl/r5$c;

    invoke-static {v0}, Lcom/applovin/impl/r5$c;->a(Lcom/applovin/impl/r5$c;)V

    return-void

    nop

    :pswitch_data_1e
    .packed-switch 0x0
        :pswitch_15
        :pswitch_d
    .end packed-switch
.end method
