###### Class com.applovin.impl.mediation.debugger.ui.testmode.b (com.applovin.impl.mediation.debugger.ui.testmode.b)
.class public final synthetic Lcom/applovin/impl/mediation/debugger/ui/testmode/b;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;I)V
    .registers 3

    iput p2, p0, Lcom/applovin/impl/mediation/debugger/ui/testmode/b;->a:I

    iput-object p1, p0, Lcom/applovin/impl/mediation/debugger/ui/testmode/b;->b:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 5

    iget v0, p0, Lcom/applovin/impl/mediation/debugger/ui/testmode/b;->a:I

    const/4 v1, 0x0

    iget-object v2, p0, Lcom/applovin/impl/mediation/debugger/ui/testmode/b;->b:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_42

    check-cast v2, Lsh/e0;

    iget-object p1, v2, Lsh/d;->b:Lsh/w4;

    if-eqz p1, :cond_f

    move-object v1, p1

    :cond_f
    invoke-virtual {v1}, Landroid/app/Dialog;->dismiss()V

    return-void

    :pswitch_13
    check-cast v2, Landroid/app/Activity;

    new-instance p1, Lsh/q1;

    check-cast v2, Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object v0, v2, Lstudio/scillarium/ottnavigator/PlayerActivity;->o:Lnh/u;

    if-eqz v0, :cond_1e

    goto :goto_1f

    :cond_1e
    move-object v0, v1

    :goto_1f
    invoke-direct {p1, v0}, Lsh/q1;-><init>(Lnh/u;)V

    invoke-virtual {p1, v1}, Lsh/q1;->E(Lpc/a;)V

    return-void

    :pswitch_26
    check-cast v2, Loh/s2;

    sget-boolean p1, Lvh/m1;->a:Z

    invoke-virtual {v2}, Landroidx/fragment/app/c;->K()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    const-wide v0, 0x7bbd00000000L

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-static {p1}, Lvh/m1;->A(Landroid/app/Activity;)V

    return-void

    :pswitch_3c
    check-cast v2, Lcom/applovin/impl/mediation/debugger/ui/testmode/a;

    invoke-static {v2, p1}, Lcom/applovin/impl/mediation/debugger/ui/testmode/a;->d(Lcom/applovin/impl/mediation/debugger/ui/testmode/a;Landroid/view/View;)V

    return-void

    :pswitch_data_42
    .packed-switch 0x0
        :pswitch_3c
        :pswitch_26
        :pswitch_13
    .end packed-switch
.end method
