###### Class androidx.appcompat.app.c (androidx.appcompat.app.c)
.class public final Landroidx/appcompat/app/c;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;

.field public final synthetic c:Ljava/lang/Object;

.field public final synthetic d:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V
    .registers 5

    iput p4, p0, Landroidx/appcompat/app/c;->a:I

    iput-object p1, p0, Landroidx/appcompat/app/c;->d:Ljava/lang/Object;

    iput-object p2, p0, Landroidx/appcompat/app/c;->b:Ljava/lang/Object;

    iput-object p3, p0, Landroidx/appcompat/app/c;->c:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 5

    iget v0, p0, Landroidx/appcompat/app/c;->a:I

    packed-switch v0, :pswitch_data_56

    iget-object v0, p0, Landroidx/appcompat/app/c;->b:Ljava/lang/Object;

    check-cast v0, Lcom/google/android/gms/common/api/internal/LifecycleCallback;

    iget-object v1, p0, Landroidx/appcompat/app/c;->d:Ljava/lang/Object;

    check-cast v1, Lcom/google/android/gms/common/api/internal/g1;

    iget v2, v1, Lcom/google/android/gms/common/api/internal/g1;->W:I

    if-lez v2, :cond_22

    iget-object v2, v1, Lcom/google/android/gms/common/api/internal/g1;->X:Landroid/os/Bundle;

    if-eqz v2, :cond_1e

    iget-object v3, p0, Landroidx/appcompat/app/c;->c:Ljava/lang/Object;

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v2, v3}, Landroid/os/Bundle;->getBundle(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object v2

    goto :goto_1f

    :cond_1e
    const/4 v2, 0x0

    :goto_1f
    invoke-virtual {v0, v2}, Lcom/google/android/gms/common/api/internal/LifecycleCallback;->onCreate(Landroid/os/Bundle;)V

    :cond_22
    iget v2, v1, Lcom/google/android/gms/common/api/internal/g1;->W:I

    const/4 v3, 0x2

    if-lt v2, v3, :cond_2a

    invoke-virtual {v0}, Lcom/google/android/gms/common/api/internal/LifecycleCallback;->onStart()V

    :cond_2a
    iget v2, v1, Lcom/google/android/gms/common/api/internal/g1;->W:I

    const/4 v3, 0x3

    if-lt v2, v3, :cond_32

    invoke-virtual {v0}, Lcom/google/android/gms/common/api/internal/LifecycleCallback;->onResume()V

    :cond_32
    iget v2, v1, Lcom/google/android/gms/common/api/internal/g1;->W:I

    const/4 v3, 0x4

    if-lt v2, v3, :cond_3a

    invoke-virtual {v0}, Lcom/google/android/gms/common/api/internal/LifecycleCallback;->onStop()V

    :cond_3a
    iget v1, v1, Lcom/google/android/gms/common/api/internal/g1;->W:I

    const/4 v2, 0x5

    if-lt v1, v2, :cond_42

    invoke-virtual {v0}, Lcom/google/android/gms/common/api/internal/LifecycleCallback;->onDestroy()V

    :cond_42
    return-void

    :pswitch_43
    iget-object v0, p0, Landroidx/appcompat/app/c;->d:Ljava/lang/Object;

    check-cast v0, Landroidx/appcompat/app/AlertController;

    iget-object v0, v0, Landroidx/appcompat/app/AlertController;->r:Landroidx/core/widget/NestedScrollView;

    iget-object v1, p0, Landroidx/appcompat/app/c;->b:Ljava/lang/Object;

    check-cast v1, Landroid/view/View;

    iget-object v2, p0, Landroidx/appcompat/app/c;->c:Ljava/lang/Object;

    check-cast v2, Landroid/view/View;

    invoke-static {v0, v1, v2}, Landroidx/appcompat/app/AlertController;->b(Landroid/view/View;Landroid/view/View;Landroid/view/View;)V

    return-void

    nop

    :pswitch_data_56
    .packed-switch 0x0
        :pswitch_43
    .end packed-switch
.end method
