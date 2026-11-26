###### Class com.google.android.material.datepicker.q (com.google.android.material.datepicker.q)
.class public final synthetic Lcom/google/android/material/datepicker/q;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;I)V
    .registers 3

    iput p2, p0, Lcom/google/android/material/datepicker/q;->a:I

    iput-object p1, p0, Lcom/google/android/material/datepicker/q;->b:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 24

    move-object/from16 v0, p0

    iget v1, v0, Lcom/google/android/material/datepicker/q;->a:I

    packed-switch v1, :pswitch_data_104

    iget-object v1, v0, Lcom/google/android/material/datepicker/q;->b:Ljava/lang/Object;

    check-cast v1, Luh/g;

    invoke-virtual {v1}, Luh/g;->e()V

    return-void

    :pswitch_f
    iget-object v1, v0, Lcom/google/android/material/datepicker/q;->b:Ljava/lang/Object;

    check-cast v1, Lsh/r2;

    const-string v2, "vod"

    const/4 v3, 0x1

    invoke-virtual {v1, v2, v3}, Lsh/r2;->c(Ljava/lang/String;Z)V

    return-void

    :pswitch_1a
    iget-object v1, v0, Lcom/google/android/material/datepicker/q;->b:Ljava/lang/Object;

    check-cast v1, Lsh/h2;

    invoke-virtual {v1}, Lsh/h2;->o()V

    return-void

    :pswitch_22
    iget-object v1, v0, Lcom/google/android/material/datepicker/q;->b:Ljava/lang/Object;

    check-cast v1, Lsh/v;

    iget-object v2, v1, Lsh/v;->f:Landroid/widget/TextView;

    const/4 v3, 0x0

    if-nez v2, :cond_2c

    move-object v2, v3

    :cond_2c
    invoke-virtual {v2}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v2

    invoke-interface {v2}, Ljava/lang/CharSequence;->length()I

    move-result v4

    if-lez v4, :cond_4d

    iget-object v4, v1, Lsh/v;->f:Landroid/widget/TextView;

    if-nez v4, :cond_3b

    goto :goto_3c

    :cond_3b
    move-object v3, v4

    :goto_3c
    invoke-interface {v2}, Ljava/lang/CharSequence;->length()I

    move-result v4

    add-int/lit8 v4, v4, -0x1

    invoke-static {v2, v4}, Lxc/o;->q0(Ljava/lang/CharSequence;I)Ljava/lang/CharSequence;

    move-result-object v2

    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lsh/v;->a(Z)V

    :cond_4d
    return-void

    :pswitch_4e
    iget-object v1, v0, Lcom/google/android/material/datepicker/q;->b:Ljava/lang/Object;

    check-cast v1, Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;

    iget-object v1, v1, Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;->s:Lstudio/scillarium/ottnavigator/PlayerActivity;

    const/4 v2, 0x0

    if-nez v1, :cond_58

    move-object v1, v2

    :cond_58
    iget-object v1, v1, Lstudio/scillarium/ottnavigator/PlayerActivity;->H:Lnh/l;

    if-eqz v1, :cond_5d

    goto :goto_5e

    :cond_5d
    move-object v1, v2

    :goto_5e
    sget-object v3, Lkg/e3;->M:Lkg/e3;

    invoke-virtual {v1, v3, v2}, Lnh/l;->e(Lkg/e3;Ljava/lang/Integer;)Z

    return-void

    :pswitch_64
    iget-object v1, v0, Lcom/google/android/material/datepicker/q;->b:Ljava/lang/Object;

    check-cast v1, Loh/p3;

    new-instance v2, Lsh/h;

    iget-object v3, v1, Loh/p3;->b:Landroid/widget/TextView;

    invoke-virtual {v3}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x6

    const/4 v5, 0x0

    invoke-direct {v2, v3, v5, v4}, Lsh/h;-><init>(Ljava/lang/String;Lpc/a;I)V

    sget-object v3, Lah/e2;->a:Lah/e2;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v3, Lah/e2;->e:Lah/i0;

    const/4 v4, 0x7

    invoke-static {v3, v4}, Lah/i0;->j(Lah/i0;I)Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v20

    :goto_89
    invoke-interface/range {v20 .. v20}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_d7

    invoke-interface/range {v20 .. v20}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lng/c;

    iget-object v4, v3, Lng/c;->b:Ljava/lang/String;

    iget-object v6, v3, Lng/c;->c:Ljava/lang/String;

    iget-object v7, v1, Loh/p3;->j:Lng/c;

    if-nez v7, :cond_9e

    move-object v7, v5

    :cond_9e
    iget-object v7, v7, Lng/c;->c:Ljava/lang/String;

    invoke-static {v6, v7}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    invoke-static {v6}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v13

    new-instance v6, Llh/r;

    const/4 v7, 0x4

    invoke-direct {v6, v7, v1, v3}, Llh/r;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    const v19, 0xfbfe

    move-object v3, v4

    const/4 v4, 0x0

    move-object v7, v5

    const/4 v5, 0x0

    move-object/from16 v18, v6

    const/4 v6, 0x0

    move-object v8, v7

    const/4 v7, 0x0

    move-object v9, v8

    const/4 v8, 0x0

    move-object v10, v9

    const/4 v9, 0x0

    move-object v11, v10

    const/4 v10, 0x0

    move-object v12, v11

    const/4 v11, 0x0

    move-object v14, v12

    const/4 v12, 0x0

    move-object v15, v14

    const/4 v14, 0x0

    move-object/from16 v16, v15

    const/4 v15, 0x0

    move-object/from16 v17, v16

    const/16 v16, 0x0

    move-object/from16 v21, v17

    const/16 v17, 0x0

    invoke-static/range {v2 .. v19}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    move-object/from16 v5, v21

    goto :goto_89

    :cond_d7
    iget-object v1, v1, Loh/p3;->a:Landroid/app/Activity;

    invoke-virtual {v2, v1}, Lsh/h;->g(Landroid/app/Activity;)V

    return-void

    :pswitch_dd
    iget-object v1, v0, Lcom/google/android/material/datepicker/q;->b:Ljava/lang/Object;

    check-cast v1, Lcom/google/android/material/datepicker/s;

    iget-object v2, v1, Lcom/google/android/material/datepicker/s;->L0:Landroid/widget/Button;

    invoke-virtual {v1}, Lcom/google/android/material/datepicker/s;->R()Lcom/google/android/material/datepicker/DateSelector;

    move-result-object v3

    invoke-interface {v3}, Lcom/google/android/material/datepicker/DateSelector;->A()Z

    move-result v3

    invoke-virtual {v2, v3}, Landroid/view/View;->setEnabled(Z)V

    iget-object v2, v1, Lcom/google/android/material/datepicker/s;->J0:Lcom/google/android/material/internal/CheckableImageButton;

    invoke-virtual {v2}, Lcom/google/android/material/internal/CheckableImageButton;->toggle()V

    iget v2, v1, Lcom/google/android/material/datepicker/s;->y0:I

    const/4 v3, 0x1

    if-ne v2, v3, :cond_f9

    const/4 v3, 0x0

    :cond_f9
    iput v3, v1, Lcom/google/android/material/datepicker/s;->y0:I

    iget-object v2, v1, Lcom/google/android/material/datepicker/s;->J0:Lcom/google/android/material/internal/CheckableImageButton;

    invoke-virtual {v1, v2}, Lcom/google/android/material/datepicker/s;->V(Lcom/google/android/material/internal/CheckableImageButton;)V

    invoke-virtual {v1}, Lcom/google/android/material/datepicker/s;->U()V

    return-void

    :pswitch_data_104
    .packed-switch 0x0
        :pswitch_dd
        :pswitch_64
        :pswitch_4e
        :pswitch_22
        :pswitch_1a
        :pswitch_f
    .end packed-switch
.end method
