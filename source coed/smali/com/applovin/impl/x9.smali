###### Class com.applovin.impl.x9 (com.applovin.impl.x9)
.class public final synthetic Lcom/applovin/impl/x9;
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

    iput p1, p0, Lcom/applovin/impl/x9;->a:I

    iput-object p2, p0, Lcom/applovin/impl/x9;->b:Ljava/lang/Object;

    iput-object p3, p0, Lcom/applovin/impl/x9;->c:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    iget v0, p0, Lcom/applovin/impl/x9;->a:I

    iget-object v1, p0, Lcom/applovin/impl/x9;->c:Ljava/lang/Object;

    iget-object v2, p0, Lcom/applovin/impl/x9;->b:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_26

    check-cast v2, Le5/l$a;

    check-cast v1, Ljava/lang/Exception;

    iget-object v0, v2, Le5/l$a;->b:Le5/l;

    sget v2, Ld7/j0;->a:I

    invoke-interface {v0, v1}, Le5/l;->U(Ljava/lang/Exception;)V

    return-void

    :pswitch_15
    check-cast v2, Lcom/applovin/impl/mediation/ads/MaxFullscreenAdImpl;

    check-cast v1, Ljava/lang/String;

    invoke-static {v2, v1}, Lcom/applovin/impl/mediation/ads/MaxFullscreenAdImpl;->s(Lcom/applovin/impl/mediation/ads/MaxFullscreenAdImpl;Ljava/lang/String;)V

    return-void

    :pswitch_1d
    check-cast v2, Lcom/applovin/impl/i8;

    check-cast v1, Ljava/lang/ref/WeakReference;

    invoke-static {v2, v1}, Lcom/applovin/impl/i8;->a(Lcom/applovin/impl/i8;Ljava/lang/ref/WeakReference;)V

    return-void

    nop

    :pswitch_data_26
    .packed-switch 0x0
        :pswitch_1d
        :pswitch_15
    .end packed-switch
.end method
