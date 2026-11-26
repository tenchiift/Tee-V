###### Class com.applovin.impl.ec (com.applovin.impl.ec)
.class public final synthetic Lcom/applovin/impl/ec;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;I)V
    .registers 3

    iput p2, p0, Lcom/applovin/impl/ec;->a:I

    iput-object p1, p0, Lcom/applovin/impl/ec;->b:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    iget v0, p0, Lcom/applovin/impl/ec;->a:I

    packed-switch v0, :pswitch_data_26

    iget-object v0, p0, Lcom/applovin/impl/ec;->b:Ljava/lang/Object;

    check-cast v0, Lcom/applovin/impl/n8;

    invoke-static {v0}, Lcom/applovin/impl/n8;->c(Lcom/applovin/impl/n8;)V

    return-void

    :pswitch_d
    iget-object v0, p0, Lcom/applovin/impl/ec;->b:Ljava/lang/Object;

    check-cast v0, Lcom/applovin/impl/f1;

    invoke-static {v0}, Lcom/applovin/impl/f1;->i(Lcom/applovin/impl/f1;)V

    return-void

    :pswitch_15
    iget-object v0, p0, Lcom/applovin/impl/ec;->b:Ljava/lang/Object;

    check-cast v0, Lcom/applovin/impl/c2;

    invoke-static {v0}, Lcom/applovin/impl/c2;->H(Lcom/applovin/impl/c2;)V

    return-void

    :pswitch_1d
    iget-object v0, p0, Lcom/applovin/impl/ec;->b:Ljava/lang/Object;

    check-cast v0, Lcom/applovin/impl/y1$h;

    invoke-static {v0}, Lcom/applovin/impl/y1$h;->a(Lcom/applovin/impl/y1$h;)V

    return-void

    nop

    :pswitch_data_26
    .packed-switch 0x0
        :pswitch_1d
        :pswitch_15
        :pswitch_d
    .end packed-switch
.end method
