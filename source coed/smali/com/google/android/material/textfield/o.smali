###### Class com.google.android.material.textfield.o (com.google.android.material.textfield.o)
.class public final Lcom/google/android/material/textfield/o;
.super Landroid/animation/AnimatorListenerAdapter;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;I)V
    .registers 3

    iput p2, p0, Lcom/google/android/material/textfield/o;->a:I

    iput-object p1, p0, Lcom/google/android/material/textfield/o;->b:Ljava/lang/Object;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public final onAnimationEnd(Landroid/animation/Animator;)V
    .registers 3

    iget p1, p0, Lcom/google/android/material/textfield/o;->a:I

    iget-object v0, p0, Lcom/google/android/material/textfield/o;->b:Ljava/lang/Object;

    packed-switch p1, :pswitch_data_1a

    check-cast v0, Lcom/google/android/material/bottomappbar/BottomAppBar;

    sget p1, Lcom/google/android/material/bottomappbar/BottomAppBar;->i0:I

    const/4 p1, 0x0

    iput-object p1, v0, Lcom/google/android/material/bottomappbar/BottomAppBar;->V:Landroid/animation/AnimatorSet;

    return-void

    :pswitch_f
    check-cast v0, Lcom/google/android/material/textfield/p;

    invoke-virtual {v0}, Lcom/google/android/material/textfield/q;->p()V

    iget-object p1, v0, Lcom/google/android/material/textfield/p;->r:Landroid/animation/ValueAnimator;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->start()V

    return-void

    :pswitch_data_1a
    .packed-switch 0x0
        :pswitch_f
    .end packed-switch
.end method

.method public onAnimationStart(Landroid/animation/Animator;)V
    .registers 3

    iget v0, p0, Lcom/google/android/material/textfield/o;->a:I

    packed-switch v0, :pswitch_data_c

    invoke-super {p0, p1}, Landroid/animation/AnimatorListenerAdapter;->onAnimationStart(Landroid/animation/Animator;)V

    return-void

    :pswitch_9
    sget p1, Lcom/google/android/material/bottomappbar/BottomAppBar;->i0:I

    return-void

    :pswitch_data_c
    .packed-switch 0x1
        :pswitch_9
    .end packed-switch
.end method
