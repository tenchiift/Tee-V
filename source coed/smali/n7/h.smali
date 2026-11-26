###### Class n7.h (n7.h)
.class public final Ln7/h;
.super Ljava/lang/Object;

# interfaces
.implements Lk7/d$b;


# instance fields
.field public final synthetic a:Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ln7/h;->a:Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;

    return-void
.end method


# virtual methods
.method public final a()V
    .registers 2

    sget v0, Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;->V:I

    iget-object v0, p0, Ln7/h;->a:Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;

    invoke-virtual {v0}, Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;->p()V

    return-void
.end method

.method public final b()V
    .registers 2

    sget v0, Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;->V:I

    iget-object v0, p0, Ln7/h;->a:Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;

    invoke-virtual {v0}, Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;->o()V

    return-void
.end method

.method public final d()V
    .registers 1

    return-void
.end method

.method public final e()V
    .registers 4

    iget-object v0, p0, Ln7/h;->a:Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;

    iget-object v1, v0, Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;->B:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v2, 0x7f13008a

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public final l()V
    .registers 1

    return-void
.end method

.method public final n()V
    .registers 3

    sget v0, Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;->V:I

    iget-object v0, p0, Ln7/h;->a:Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;

    invoke-virtual {v0}, Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;->k()Lk7/d;

    move-result-object v1

    if-eqz v1, :cond_1b

    invoke-virtual {v1}, Lk7/d;->j()Z

    move-result v1

    if-nez v1, :cond_11

    goto :goto_1b

    :cond_11
    const/4 v1, 0x0

    iput-boolean v1, v0, Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;->R:Z

    invoke-virtual {v0}, Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;->n()V

    invoke-virtual {v0}, Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;->p()V

    return-void

    :cond_1b
    :goto_1b
    iget-boolean v1, v0, Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;->R:Z

    if-nez v1, :cond_22

    invoke-virtual {v0}, Landroid/app/Activity;->finish()V

    :cond_22
    return-void
.end method
