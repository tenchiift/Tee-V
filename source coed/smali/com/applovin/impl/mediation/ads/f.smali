###### Class com.applovin.impl.mediation.ads.f (com.applovin.impl.mediation.ads.f)
.class public final synthetic Lcom/applovin/impl/mediation/ads/f;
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

    iput p1, p0, Lcom/applovin/impl/mediation/ads/f;->a:I

    iput-object p2, p0, Lcom/applovin/impl/mediation/ads/f;->b:Ljava/lang/Object;

    iput-object p3, p0, Lcom/applovin/impl/mediation/ads/f;->c:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 5

    iget v0, p0, Lcom/applovin/impl/mediation/ads/f;->a:I

    iget-object v1, p0, Lcom/applovin/impl/mediation/ads/f;->c:Ljava/lang/Object;

    iget-object v2, p0, Lcom/applovin/impl/mediation/ads/f;->b:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_34

    check-cast v2, Lk0/h$d;

    check-cast v1, Landroid/graphics/Typeface;

    invoke-virtual {v2, v1}, Lk0/h$d;->c(Landroid/graphics/Typeface;)V

    return-void

    :pswitch_11
    check-cast v2, Le7/p;

    check-cast v1, Lf5/e;

    iget-object v0, v2, Le7/p;->b:Lc5/n1$b;

    sget v2, Ld7/j0;->a:I

    iget-object v0, v0, Lc5/n1$b;->a:Lc5/n1;

    iget-object v0, v0, Lc5/n1;->l:Ld5/a;

    invoke-virtual {v0}, Ld5/a;->e0()Ld5/b$a;

    move-result-object v2

    new-instance v3, Landroidx/appcompat/widget/x;

    invoke-direct {v3, v2, v1}, Landroidx/appcompat/widget/x;-><init>(Ld5/b$a;Lf5/e;)V

    const/16 v1, 0x3fc

    invoke-virtual {v0, v2, v1, v3}, Ld5/a;->f0(Ld5/b$a;ILd7/o$a;)V

    return-void

    :pswitch_2c
    check-cast v2, Lcom/applovin/impl/mediation/ads/MaxFullscreenAdImpl;

    check-cast v1, Lcom/applovin/impl/e3;

    invoke-static {v2, v1}, Lcom/applovin/impl/mediation/ads/MaxFullscreenAdImpl;->u(Lcom/applovin/impl/mediation/ads/MaxFullscreenAdImpl;Lcom/applovin/impl/e3;)V

    return-void

    :pswitch_data_34
    .packed-switch 0x0
        :pswitch_2c
        :pswitch_11
    .end packed-switch
.end method
