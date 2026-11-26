###### Class com.applovin.impl.mediation.debugger.ui.testmode.c (com.applovin.impl.mediation.debugger.ui.testmode.c)
.class public final synthetic Lcom/applovin/impl/mediation/debugger/ui/testmode/c;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;I)V
    .registers 3

    iput p2, p0, Lcom/applovin/impl/mediation/debugger/ui/testmode/c;->a:I

    iput-object p1, p0, Lcom/applovin/impl/mediation/debugger/ui/testmode/c;->b:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 4

    iget v0, p0, Lcom/applovin/impl/mediation/debugger/ui/testmode/c;->a:I

    packed-switch v0, :pswitch_data_5a

    iget-object p1, p0, Lcom/applovin/impl/mediation/debugger/ui/testmode/c;->b:Ljava/lang/Object;

    check-cast p1, Lsh/c4;

    iget-object p1, p1, Lsh/d;->b:Lsh/w4;

    if-eqz p1, :cond_e

    goto :goto_f

    :cond_e
    const/4 p1, 0x0

    :goto_f
    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    return-void

    :pswitch_13
    iget-object p1, p0, Lcom/applovin/impl/mediation/debugger/ui/testmode/c;->b:Ljava/lang/Object;

    check-cast p1, Lsh/r2;

    iget-object p1, p1, Lsh/r2;->g:Landroid/app/Dialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    return-void

    :pswitch_1d
    iget-object p1, p0, Lcom/applovin/impl/mediation/debugger/ui/testmode/c;->b:Ljava/lang/Object;

    check-cast p1, Lsh/n2;

    iget v0, p1, Lsh/n2;->h:I

    if-lez v0, :cond_2c

    add-int/lit8 v0, v0, -0x1

    iput v0, p1, Lsh/n2;->h:I

    invoke-virtual {p1}, Lsh/n2;->o()V

    :cond_2c
    return-void

    :pswitch_2d
    iget-object p1, p0, Lcom/applovin/impl/mediation/debugger/ui/testmode/c;->b:Ljava/lang/Object;

    check-cast p1, Lsh/q1;

    iget-object p1, p1, Lsh/d;->b:Lsh/w4;

    if-eqz p1, :cond_36

    goto :goto_37

    :cond_36
    const/4 p1, 0x0

    :goto_37
    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    return-void

    :pswitch_3b
    iget-object p1, p0, Lcom/applovin/impl/mediation/debugger/ui/testmode/c;->b:Ljava/lang/Object;

    check-cast p1, Landroid/app/Activity;

    new-instance v0, Lsh/q1;

    check-cast p1, Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object p1, p1, Lstudio/scillarium/ottnavigator/PlayerActivity;->o:Lnh/u;

    const/4 v1, 0x0

    if-eqz p1, :cond_49

    goto :goto_4a

    :cond_49
    move-object p1, v1

    :goto_4a
    invoke-direct {v0, p1}, Lsh/q1;-><init>(Lnh/u;)V

    invoke-virtual {v0, v1}, Lsh/q1;->D(Lpc/a;)V

    return-void

    :pswitch_51
    iget-object v0, p0, Lcom/applovin/impl/mediation/debugger/ui/testmode/c;->b:Ljava/lang/Object;

    check-cast v0, Lcom/applovin/impl/mediation/debugger/ui/testmode/a;

    invoke-static {v0, p1}, Lcom/applovin/impl/mediation/debugger/ui/testmode/a;->c(Lcom/applovin/impl/mediation/debugger/ui/testmode/a;Landroid/view/View;)V

    return-void

    nop

    :pswitch_data_5a
    .packed-switch 0x0
        :pswitch_51
        :pswitch_3b
        :pswitch_2d
        :pswitch_1d
        :pswitch_13
    .end packed-switch
.end method
