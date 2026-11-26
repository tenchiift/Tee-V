###### Class com.applovin.impl.za (com.applovin.impl.za)
.class public final synthetic Lcom/applovin/impl/za;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;I)V
    .registers 3

    iput p2, p0, Lcom/applovin/impl/za;->a:I

    iput-object p1, p0, Lcom/applovin/impl/za;->b:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 5

    iget v0, p0, Lcom/applovin/impl/za;->a:I

    const/4 v1, 0x0

    iget-object v2, p0, Lcom/applovin/impl/za;->b:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_4c

    check-cast v2, Lth/m;

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    invoke-virtual {p1}, Lstudio/scillarium/ottnavigator/b;->l()Z

    move-result p1

    if-nez p1, :cond_21

    sget-boolean p1, Lvh/m1;->a:Z

    iget-object p1, v2, Lth/m;->a:Landroid/app/Activity;

    const v0, 0x7f1301de

    invoke-static {v0, p1, v1}, La3/c;->e(ILandroid/app/Activity;Ljava/lang/Number;)V

    goto :goto_24

    :cond_21
    invoke-virtual {v2}, Lth/m;->a()V

    :goto_24
    return-void

    :pswitch_25
    check-cast v2, Lsh/r2;

    const-string p1, "all"

    const/4 v0, 0x0

    invoke-virtual {v2, p1, v0}, Lsh/r2;->c(Ljava/lang/String;Z)V

    return-void

    :pswitch_2e
    check-cast v2, Lsh/i0;

    iget-object p1, v2, Lsh/i0;->a:Lnh/u;

    iget-object p1, p1, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object p1, p1, Lstudio/scillarium/ottnavigator/PlayerActivity;->H:Lnh/l;

    if-eqz p1, :cond_39

    goto :goto_3a

    :cond_39
    move-object p1, v1

    :goto_3a
    sget-object v0, Lkg/e3;->C:Lkg/e3;

    invoke-virtual {p1, v0, v1}, Lnh/l;->e(Lkg/e3;Ljava/lang/Integer;)Z

    return-void

    :pswitch_40
    check-cast v2, Lcom/google/android/material/textfield/p;

    invoke-virtual {v2}, Lcom/google/android/material/textfield/p;->t()V

    return-void

    :pswitch_46
    check-cast v2, Lcom/applovin/impl/r;

    invoke-static {v2, p1}, Lcom/applovin/impl/r;->a(Lcom/applovin/impl/r;Landroid/view/View;)V

    return-void

    :pswitch_data_4c
    .packed-switch 0x0
        :pswitch_46
        :pswitch_40
        :pswitch_2e
        :pswitch_25
    .end packed-switch
.end method
