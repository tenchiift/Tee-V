###### Class n9.a (n9.a)
.class public final Ln9/a;
.super Landroid/animation/AnimatorListenerAdapter;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Lcom/google/android/material/bottomappbar/BottomAppBar;)V
    .registers 3

    const/4 v0, 0x1

    iput v0, p0, Ln9/a;->a:I

    iput-object p1, p0, Ln9/a;->b:Ljava/lang/Object;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method

.method public constructor <init>(Lcom/google/android/material/snackbar/BaseTransientBottomBar;I)V
    .registers 3

    const/4 p2, 0x0

    iput p2, p0, Ln9/a;->a:I

    iput-object p1, p0, Ln9/a;->b:Ljava/lang/Object;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public final onAnimationEnd(Landroid/animation/Animator;)V
    .registers 3

    iget p1, p0, Ln9/a;->a:I

    iget-object v0, p0, Ln9/a;->b:Ljava/lang/Object;

    packed-switch p1, :pswitch_data_16

    check-cast v0, Lcom/google/android/material/bottomappbar/BottomAppBar;

    sget p1, Lcom/google/android/material/bottomappbar/BottomAppBar;->i0:I

    const/4 p1, 0x0

    iput-object p1, v0, Lcom/google/android/material/bottomappbar/BottomAppBar;->W:Landroid/animation/AnimatorSet;

    return-void

    :pswitch_f
    check-cast v0, Lcom/google/android/material/snackbar/BaseTransientBottomBar;

    invoke-virtual {v0}, Lcom/google/android/material/snackbar/BaseTransientBottomBar;->d()V

    return-void

    nop

    :pswitch_data_16
    .packed-switch 0x0
        :pswitch_f
    .end packed-switch
.end method

.method public onAnimationStart(Landroid/animation/Animator;)V
    .registers 3

    iget v0, p0, Ln9/a;->a:I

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
