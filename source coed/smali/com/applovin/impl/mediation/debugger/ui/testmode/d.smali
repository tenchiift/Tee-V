###### Class com.applovin.impl.mediation.debugger.ui.testmode.d (com.applovin.impl.mediation.debugger.ui.testmode.d)
.class public final synthetic Lcom/applovin/impl/mediation/debugger/ui/testmode/d;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;I)V
    .registers 3

    iput p2, p0, Lcom/applovin/impl/mediation/debugger/ui/testmode/d;->a:I

    iput-object p1, p0, Lcom/applovin/impl/mediation/debugger/ui/testmode/d;->b:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 4

    iget v0, p0, Lcom/applovin/impl/mediation/debugger/ui/testmode/d;->a:I

    iget-object v1, p0, Lcom/applovin/impl/mediation/debugger/ui/testmode/d;->b:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_5a

    check-cast v1, Lsh/k3;

    const/4 p1, 0x1

    invoke-virtual {v1, p1}, Lsh/k3;->b(Z)V

    return-void

    :pswitch_e
    check-cast v1, Lsh/n2;

    iget p1, v1, Lsh/n2;->h:I

    if-lez p1, :cond_1a

    const/4 p1, 0x0

    iput p1, v1, Lsh/n2;->h:I

    invoke-virtual {v1}, Lsh/n2;->o()V

    :cond_1a
    return-void

    :pswitch_1b
    check-cast v1, Landroid/app/Activity;

    new-instance p1, Lsh/q1;

    check-cast v1, Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object v0, v1, Lstudio/scillarium/ottnavigator/PlayerActivity;->o:Lnh/u;

    const/4 v1, 0x0

    if-eqz v0, :cond_27

    goto :goto_28

    :cond_27
    move-object v0, v1

    :goto_28
    invoke-direct {p1, v0}, Lsh/q1;-><init>(Lnh/u;)V

    invoke-virtual {p1, v1}, Lsh/q1;->u(Lpc/a;)V

    return-void

    :pswitch_2f
    check-cast v1, Loh/s2;

    invoke-virtual {v1}, Landroidx/fragment/app/c;->h()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    if-eqz p1, :cond_3b

    const/4 v0, -0x1

    invoke-virtual {p1, v0}, Landroid/app/Activity;->setResult(I)V

    :cond_3b
    invoke-virtual {v1}, Landroidx/fragment/app/c;->h()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    if-eqz p1, :cond_44

    invoke-virtual {p1}, Landroid/app/Activity;->finish()V

    :cond_44
    return-void

    :pswitch_45
    check-cast v1, Lstudio/scillarium/ottnavigator/StudioActivity;

    sget p1, Lstudio/scillarium/ottnavigator/StudioActivity;->u:I

    invoke-virtual {v1}, Lstudio/scillarium/ottnavigator/StudioActivity;->x()V

    return-void

    :pswitch_4d
    check-cast v1, Lcom/applovin/mediation/nativeAds/MaxNativeAd;

    invoke-static {v1, p1}, Lcom/applovin/mediation/nativeAds/MaxNativeAdView;->b(Lcom/applovin/mediation/nativeAds/MaxNativeAd;Landroid/view/View;)V

    return-void

    :pswitch_53
    check-cast v1, Lcom/applovin/impl/mediation/debugger/ui/testmode/a;

    invoke-static {v1, p1}, Lcom/applovin/impl/mediation/debugger/ui/testmode/a;->b(Lcom/applovin/impl/mediation/debugger/ui/testmode/a;Landroid/view/View;)V

    return-void

    nop

    :pswitch_data_5a
    .packed-switch 0x0
        :pswitch_53
        :pswitch_4d
        :pswitch_45
        :pswitch_2f
        :pswitch_1b
        :pswitch_e
    .end packed-switch
.end method
