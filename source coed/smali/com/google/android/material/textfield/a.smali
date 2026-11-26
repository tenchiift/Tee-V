###### Class com.google.android.material.textfield.a (com.google.android.material.textfield.a)
.class public final synthetic Lcom/google/android/material/textfield/a;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;I)V
    .registers 3

    iput p2, p0, Lcom/google/android/material/textfield/a;->a:I

    iput-object p1, p0, Lcom/google/android/material/textfield/a;->b:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 5

    iget p1, p0, Lcom/google/android/material/textfield/a;->a:I

    packed-switch p1, :pswitch_data_60

    iget-object p1, p0, Lcom/google/android/material/textfield/a;->b:Ljava/lang/Object;

    check-cast p1, Luh/g;

    invoke-virtual {p1}, Luh/g;->l()V

    return-void

    :pswitch_d
    iget-object p1, p0, Lcom/google/android/material/textfield/a;->b:Ljava/lang/Object;

    check-cast p1, Lsh/i4;

    invoke-virtual {p1}, Lsh/d;->d()V

    return-void

    :pswitch_15
    iget-object p1, p0, Lcom/google/android/material/textfield/a;->b:Ljava/lang/Object;

    check-cast p1, Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;

    iget-object v0, p1, Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;->s:Lstudio/scillarium/ottnavigator/PlayerActivity;

    const/4 v1, 0x0

    if-nez v0, :cond_1f

    move-object v0, v1

    :cond_1f
    iget-object v0, v0, Lstudio/scillarium/ottnavigator/PlayerActivity;->H:Lnh/l;

    if-eqz v0, :cond_24

    goto :goto_25

    :cond_24
    move-object v0, v1

    :goto_25
    sget-object v2, Lkg/g3;->a1:Lkg/g3;

    invoke-virtual {v2}, Lkg/g3;->u()Lkg/e3;

    move-result-object v2

    invoke-virtual {v0, v2, v1}, Lnh/l;->e(Lkg/e3;Ljava/lang/Integer;)Z

    iget-object p1, p1, Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;->s:Lstudio/scillarium/ottnavigator/PlayerActivity;

    if-nez p1, :cond_33

    goto :goto_34

    :cond_33
    move-object v1, p1

    :goto_34
    const/4 p1, 0x0

    invoke-virtual {v1, p1}, Lstudio/scillarium/ottnavigator/PlayerActivity;->w(Z)V

    return-void

    :pswitch_39
    iget-object p1, p0, Lcom/google/android/material/textfield/a;->b:Ljava/lang/Object;

    check-cast p1, Loh/d4;

    invoke-virtual {p1}, Loh/d4;->T()Z

    return-void

    :pswitch_41
    iget-object p1, p0, Lcom/google/android/material/textfield/a;->b:Ljava/lang/Object;

    check-cast p1, Loh/b0;

    invoke-virtual {p1}, Lsh/d;->d()V

    return-void

    :pswitch_49
    iget-object p1, p0, Lcom/google/android/material/textfield/a;->b:Ljava/lang/Object;

    check-cast p1, Lcom/google/android/material/textfield/g;

    iget-object v0, p1, Lcom/google/android/material/textfield/g;->i:Landroid/widget/EditText;

    if-nez v0, :cond_52

    goto :goto_5e

    :cond_52
    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    if-eqz v0, :cond_5b

    invoke-interface {v0}, Landroid/text/Editable;->clear()V

    :cond_5b
    invoke-virtual {p1}, Lcom/google/android/material/textfield/q;->p()V

    :goto_5e
    return-void

    nop

    :pswitch_data_60
    .packed-switch 0x0
        :pswitch_49
        :pswitch_41
        :pswitch_39
        :pswitch_15
        :pswitch_d
    .end packed-switch
.end method
