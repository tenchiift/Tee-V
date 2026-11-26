###### Class com.applovin.impl.a9 (com.applovin.impl.a9)
.class public final synthetic Lcom/applovin/impl/a9;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;I)V
    .registers 3

    iput p2, p0, Lcom/applovin/impl/a9;->a:I

    iput-object p1, p0, Lcom/applovin/impl/a9;->b:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    iget v0, p0, Lcom/applovin/impl/a9;->a:I

    packed-switch v0, :pswitch_data_36

    iget-object v0, p0, Lcom/applovin/impl/a9;->b:Ljava/lang/Object;

    check-cast v0, Ll6/l;

    invoke-virtual {v0}, Ll6/l;->B()V

    return-void

    :pswitch_d
    iget-object v0, p0, Lcom/applovin/impl/a9;->b:Ljava/lang/Object;

    check-cast v0, Lcom/google/android/exoplayer2/drm/a;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/google/android/exoplayer2/drm/a;->b(Lcom/google/android/exoplayer2/drm/d$a;)V

    return-void

    :pswitch_16
    iget-object v0, p0, Lcom/applovin/impl/a9;->b:Ljava/lang/Object;

    check-cast v0, Lcom/applovin/impl/sdk/network/b;

    invoke-static {v0}, Lcom/applovin/impl/sdk/network/b;->d(Lcom/applovin/impl/sdk/network/b;)V

    return-void

    :pswitch_1e
    iget-object v0, p0, Lcom/applovin/impl/a9;->b:Ljava/lang/Object;

    check-cast v0, Lcom/applovin/impl/sdk/e;

    invoke-static {v0}, Lcom/applovin/impl/sdk/e;->c(Lcom/applovin/impl/sdk/e;)V

    return-void

    :pswitch_26
    iget-object v0, p0, Lcom/applovin/impl/a9;->b:Ljava/lang/Object;

    check-cast v0, Lcom/applovin/impl/n4;

    invoke-static {v0}, Lcom/applovin/impl/n4;->l(Lcom/applovin/impl/n4;)V

    return-void

    :pswitch_2e
    iget-object v0, p0, Lcom/applovin/impl/a9;->b:Ljava/lang/Object;

    check-cast v0, Lcom/applovin/impl/e1;

    invoke-virtual {v0}, Lcom/applovin/impl/u2;->notifyDataSetChanged()V

    return-void

    :pswitch_data_36
    .packed-switch 0x0
        :pswitch_2e
        :pswitch_26
        :pswitch_1e
        :pswitch_16
        :pswitch_d
    .end packed-switch
.end method
