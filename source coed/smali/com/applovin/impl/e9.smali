###### Class com.applovin.impl.e9 (com.applovin.impl.e9)
.class public final synthetic Lcom/applovin/impl/e9;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;I)V
    .registers 3

    iput p2, p0, Lcom/applovin/impl/e9;->a:I

    iput-object p1, p0, Lcom/applovin/impl/e9;->b:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 5

    iget v0, p0, Lcom/applovin/impl/e9;->a:I

    const/4 v1, 0x0

    iget-object v2, p0, Lcom/applovin/impl/e9;->b:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_72

    check-cast v2, Luh/g;

    invoke-virtual {v2}, Luh/g;->f()V

    return-void

    :pswitch_e
    check-cast v2, Lsh/r2;

    const-string p1, "dirs"

    const/4 v0, 0x1

    invoke-virtual {v2, p1, v0}, Lsh/r2;->c(Ljava/lang/String;Z)V

    return-void

    :pswitch_17
    check-cast v2, Lsh/v;

    iget-object p1, v2, Lsh/v;->f:Landroid/widget/TextView;

    if-nez p1, :cond_1e

    move-object p1, v1

    :cond_1e
    invoke-virtual {p1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result p1

    if-lez p1, :cond_37

    iget-object p1, v2, Lsh/v;->f:Landroid/widget/TextView;

    if-nez p1, :cond_2d

    goto :goto_2e

    :cond_2d
    move-object v1, p1

    :goto_2e
    const-string p1, ""

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 p1, 0x0

    invoke-virtual {v2, p1}, Lsh/v;->a(Z)V

    :cond_37
    return-void

    :pswitch_38
    check-cast v2, Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;

    iget-object p1, v2, Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;->t:Lnh/u;

    if-nez p1, :cond_40

    move-object v0, v1

    goto :goto_41

    :cond_40
    move-object v0, p1

    :goto_41
    iget-boolean v0, v0, Lnh/u;->r:Z

    if-eqz v0, :cond_5d

    sget-boolean p1, Lvh/m1;->a:Z

    iget-object p1, v2, Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;->s:Lstudio/scillarium/ottnavigator/PlayerActivity;

    if-nez p1, :cond_4c

    move-object p1, v1

    :cond_4c
    sget-object v0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    const v2, 0x7f13046e

    invoke-virtual {v0, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0, v1}, Lvh/m1;->B(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Number;)V

    goto :goto_6b

    :cond_5d
    sget-object v0, Lvh/h0;->a:Ljava/util/concurrent/Semaphore;

    if-nez p1, :cond_62

    move-object p1, v1

    :cond_62
    iget-object v0, v2, Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;->s:Lstudio/scillarium/ottnavigator/PlayerActivity;

    if-nez v0, :cond_67

    goto :goto_68

    :cond_67
    move-object v1, v0

    :goto_68
    invoke-static {p1, v1}, Lvh/h0;->n(Lnh/u;Lstudio/scillarium/ottnavigator/PlayerActivity;)V

    :goto_6b
    return-void

    :pswitch_6c
    check-cast v2, Lcom/applovin/impl/f1;

    invoke-static {v2, p1}, Lcom/applovin/impl/f1;->f(Lcom/applovin/impl/f1;Landroid/view/View;)V

    return-void

    :pswitch_data_72
    .packed-switch 0x0
        :pswitch_6c
        :pswitch_38
        :pswitch_17
        :pswitch_e
    .end packed-switch
.end method
