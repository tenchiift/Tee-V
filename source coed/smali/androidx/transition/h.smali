###### Class androidx.transition.h (androidx.transition.h)
.class public final Landroidx/transition/h;
.super Landroid/animation/AnimatorListenerAdapter;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;

.field public final synthetic c:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Landroidx/transition/g;Lv/a;)V
    .registers 4

    const/4 v0, 0x0

    iput v0, p0, Landroidx/transition/h;->a:I

    iput-object p1, p0, Landroidx/transition/h;->c:Ljava/lang/Object;

    iput-object p2, p0, Landroidx/transition/h;->b:Ljava/lang/Object;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method

.method public constructor <init>(Lt0/q0;Landroid/view/View;)V
    .registers 4

    const/4 v0, 0x1

    iput v0, p0, Landroidx/transition/h;->a:I

    iput-object p1, p0, Landroidx/transition/h;->b:Ljava/lang/Object;

    iput-object p2, p0, Landroidx/transition/h;->c:Ljava/lang/Object;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationCancel(Landroid/animation/Animator;)V
    .registers 3

    iget v0, p0, Landroidx/transition/h;->a:I

    packed-switch v0, :pswitch_data_12

    invoke-super {p0, p1}, Landroid/animation/AnimatorListenerAdapter;->onAnimationCancel(Landroid/animation/Animator;)V

    return-void

    :pswitch_9
    iget-object p1, p0, Landroidx/transition/h;->b:Ljava/lang/Object;

    check-cast p1, Lt0/q0;

    invoke-interface {p1}, Lt0/q0;->c()V

    return-void

    nop

    :pswitch_data_12
    .packed-switch 0x1
        :pswitch_9
    .end packed-switch
.end method

.method public final onAnimationEnd(Landroid/animation/Animator;)V
    .registers 3

    iget v0, p0, Landroidx/transition/h;->a:I

    packed-switch v0, :pswitch_data_1e

    iget-object p1, p0, Landroidx/transition/h;->b:Ljava/lang/Object;

    check-cast p1, Lt0/q0;

    invoke-interface {p1}, Lt0/q0;->b()V

    return-void

    :pswitch_d
    iget-object v0, p0, Landroidx/transition/h;->b:Ljava/lang/Object;

    check-cast v0, Lv/a;

    invoke-virtual {v0, p1}, Lv/g;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v0, p0, Landroidx/transition/h;->c:Ljava/lang/Object;

    check-cast v0, Landroidx/transition/g;

    iget-object v0, v0, Landroidx/transition/g;->o:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    return-void

    :pswitch_data_1e
    .packed-switch 0x0
        :pswitch_d
    .end packed-switch
.end method

.method public final onAnimationStart(Landroid/animation/Animator;)V
    .registers 3

    iget v0, p0, Landroidx/transition/h;->a:I

    packed-switch v0, :pswitch_data_18

    iget-object p1, p0, Landroidx/transition/h;->b:Ljava/lang/Object;

    check-cast p1, Lt0/q0;

    invoke-interface {p1}, Lt0/q0;->a()V

    return-void

    :pswitch_d
    iget-object v0, p0, Landroidx/transition/h;->c:Ljava/lang/Object;

    check-cast v0, Landroidx/transition/g;

    iget-object v0, v0, Landroidx/transition/g;->o:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void

    nop

    :pswitch_data_18
    .packed-switch 0x0
        :pswitch_d
    .end packed-switch
.end method
