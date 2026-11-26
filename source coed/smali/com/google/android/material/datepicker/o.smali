###### Class com.google.android.material.datepicker.o (com.google.android.material.datepicker.o)
.class public final synthetic Lcom/google/android/material/datepicker/o;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;I)V
    .registers 3

    iput p2, p0, Lcom/google/android/material/datepicker/o;->a:I

    iput-object p1, p0, Lcom/google/android/material/datepicker/o;->b:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 5

    iget v0, p0, Lcom/google/android/material/datepicker/o;->a:I

    packed-switch v0, :pswitch_data_8a

    iget-object p1, p0, Lcom/google/android/material/datepicker/o;->b:Ljava/lang/Object;

    check-cast p1, Lsh/r2;

    const-string v0, "archive"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Lsh/r2;->c(Ljava/lang/String;Z)V

    return-void

    :pswitch_10
    iget-object p1, p0, Lcom/google/android/material/datepicker/o;->b:Ljava/lang/Object;

    check-cast p1, Lsh/h2;

    invoke-virtual {p1}, Lsh/d;->d()V

    return-void

    :pswitch_18
    iget-object p1, p0, Lcom/google/android/material/datepicker/o;->b:Ljava/lang/Object;

    check-cast p1, Lsh/b0;

    iget v0, p1, Lsh/b0;->b:I

    iget v1, p1, Lsh/b0;->d:I

    add-int/2addr v0, v1

    iput v0, p1, Lsh/b0;->b:I

    invoke-virtual {p1}, Lsh/b0;->d()V

    return-void

    :pswitch_27
    iget-object v0, p0, Lcom/google/android/material/datepicker/o;->b:Ljava/lang/Object;

    check-cast v0, Lah/m3;

    invoke-virtual {v0, p1}, Lah/m3;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    :pswitch_2f
    iget-object p1, p0, Lcom/google/android/material/datepicker/o;->b:Ljava/lang/Object;

    check-cast p1, Lcom/google/android/material/textfield/w;

    iget-object v0, p1, Lcom/google/android/material/textfield/w;->f:Landroid/widget/EditText;

    if-nez v0, :cond_38

    goto :goto_62

    :cond_38
    invoke-virtual {v0}, Landroid/widget/TextView;->getSelectionEnd()I

    move-result v0

    iget-object v1, p1, Lcom/google/android/material/textfield/w;->f:Landroid/widget/EditText;

    if-eqz v1, :cond_4f

    invoke-virtual {v1}, Landroid/widget/TextView;->getTransformationMethod()Landroid/text/method/TransformationMethod;

    move-result-object v1

    instance-of v1, v1, Landroid/text/method/PasswordTransformationMethod;

    if-eqz v1, :cond_4f

    iget-object v1, p1, Lcom/google/android/material/textfield/w;->f:Landroid/widget/EditText;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTransformationMethod(Landroid/text/method/TransformationMethod;)V

    goto :goto_58

    :cond_4f
    iget-object v1, p1, Lcom/google/android/material/textfield/w;->f:Landroid/widget/EditText;

    invoke-static {}, Landroid/text/method/PasswordTransformationMethod;->getInstance()Landroid/text/method/PasswordTransformationMethod;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTransformationMethod(Landroid/text/method/TransformationMethod;)V

    :goto_58
    if-ltz v0, :cond_5f

    iget-object v1, p1, Lcom/google/android/material/textfield/w;->f:Landroid/widget/EditText;

    invoke-virtual {v1, v0}, Landroid/widget/EditText;->setSelection(I)V

    :cond_5f
    invoke-virtual {p1}, Lcom/google/android/material/textfield/q;->p()V

    :goto_62
    return-void

    :pswitch_63
    iget-object p1, p0, Lcom/google/android/material/datepicker/o;->b:Ljava/lang/Object;

    check-cast p1, Lcom/google/android/material/datepicker/s;

    iget-object v0, p1, Lcom/google/android/material/datepicker/s;->l0:Ljava/util/LinkedHashSet;

    invoke-virtual {v0}, Ljava/util/AbstractCollection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6d
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_84

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/google/android/material/datepicker/t;

    invoke-virtual {p1}, Lcom/google/android/material/datepicker/s;->R()Lcom/google/android/material/datepicker/DateSelector;

    move-result-object v2

    invoke-interface {v2}, Lcom/google/android/material/datepicker/DateSelector;->E()Ljava/lang/Object;

    invoke-interface {v1}, Lcom/google/android/material/datepicker/t;->a()V

    goto :goto_6d

    :cond_84
    const/4 v0, 0x0

    invoke-virtual {p1, v0, v0}, Lj1/a;->P(ZZ)V

    return-void

    nop

    :pswitch_data_8a
    .packed-switch 0x0
        :pswitch_63
        :pswitch_2f
        :pswitch_27
        :pswitch_18
        :pswitch_10
    .end packed-switch
.end method
