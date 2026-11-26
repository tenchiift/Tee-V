###### Class com.applovin.impl.mediation.debugger.ui.testmode.e (com.applovin.impl.mediation.debugger.ui.testmode.e)
.class public final synthetic Lcom/applovin/impl/mediation/debugger/ui/testmode/e;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;I)V
    .registers 3

    iput p2, p0, Lcom/applovin/impl/mediation/debugger/ui/testmode/e;->a:I

    iput-object p1, p0, Lcom/applovin/impl/mediation/debugger/ui/testmode/e;->b:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 5

    iget v0, p0, Lcom/applovin/impl/mediation/debugger/ui/testmode/e;->a:I

    packed-switch v0, :pswitch_data_60

    iget-object p1, p0, Lcom/applovin/impl/mediation/debugger/ui/testmode/e;->b:Ljava/lang/Object;

    check-cast p1, Lsh/k3;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lsh/k3;->b(Z)V

    return-void

    :pswitch_e
    iget-object p1, p0, Lcom/applovin/impl/mediation/debugger/ui/testmode/e;->b:Ljava/lang/Object;

    check-cast p1, Lsh/n2;

    iget v0, p1, Lsh/n2;->h:I

    iget-object v1, p1, Lsh/n2;->e:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v0, v2, :cond_25

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v0

    iput v0, p1, Lsh/n2;->h:I

    invoke-virtual {p1}, Lsh/n2;->o()V

    :cond_25
    return-void

    :pswitch_26
    iget-object p1, p0, Lcom/applovin/impl/mediation/debugger/ui/testmode/e;->b:Ljava/lang/Object;

    check-cast p1, Landroid/app/Dialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    return-void

    :pswitch_2e
    iget-object p1, p0, Lcom/applovin/impl/mediation/debugger/ui/testmode/e;->b:Ljava/lang/Object;

    check-cast p1, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;

    iget-object p1, p1, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;->j:Lnh/u;

    const/4 v0, 0x0

    if-nez p1, :cond_39

    move-object v1, v0

    goto :goto_3a

    :cond_39
    move-object v1, p1

    :goto_3a
    iget-object v1, v1, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    if-nez p1, :cond_3f

    move-object p1, v0

    :cond_3f
    iget-boolean p1, p1, Lnh/u;->r:Z

    xor-int/lit8 p1, p1, 0x1

    invoke-virtual {v1, p1}, Lstudio/scillarium/ottnavigator/PlayerActivity;->w(Z)V

    return-void

    :pswitch_47
    iget-object p1, p0, Lcom/applovin/impl/mediation/debugger/ui/testmode/e;->b:Ljava/lang/Object;

    check-cast p1, Lstudio/scillarium/ottnavigator/c;

    iget-object v0, p1, Lstudio/scillarium/ottnavigator/c;->a0:Ljg/v;

    if-eqz v0, :cond_56

    invoke-virtual {p1}, Landroidx/fragment/app/c;->K()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    invoke-static {p1}, Lkg/v0;->h(Landroidx/fragment/app/FragmentActivity;)V

    :cond_56
    return-void

    :pswitch_57
    iget-object v0, p0, Lcom/applovin/impl/mediation/debugger/ui/testmode/e;->b:Ljava/lang/Object;

    check-cast v0, Lcom/applovin/impl/mediation/debugger/ui/testmode/a;

    invoke-static {v0, p1}, Lcom/applovin/impl/mediation/debugger/ui/testmode/a;->a(Lcom/applovin/impl/mediation/debugger/ui/testmode/a;Landroid/view/View;)V

    return-void

    nop

    :pswitch_data_60
    .packed-switch 0x0
        :pswitch_57
        :pswitch_47
        :pswitch_2e
        :pswitch_26
        :pswitch_e
    .end packed-switch
.end method
