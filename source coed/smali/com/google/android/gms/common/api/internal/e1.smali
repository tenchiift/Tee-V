###### Class com.google.android.gms.common.api.internal.e1 (com.google.android.gms.common.api.internal.e1)
.class public final Lcom/google/android/gms/common/api/internal/e1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Lcom/google/android/gms/common/api/internal/LifecycleCallback;

.field public final synthetic b:Ljava/lang/String;

.field public final synthetic c:Lcom/google/android/gms/common/api/internal/f1;


# direct methods
.method public constructor <init>(Lcom/google/android/gms/common/api/internal/f1;Lcom/google/android/gms/common/api/internal/LifecycleCallback;Ljava/lang/String;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/google/android/gms/common/api/internal/e1;->c:Lcom/google/android/gms/common/api/internal/f1;

    iput-object p2, p0, Lcom/google/android/gms/common/api/internal/e1;->a:Lcom/google/android/gms/common/api/internal/LifecycleCallback;

    iput-object p3, p0, Lcom/google/android/gms/common/api/internal/e1;->b:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 5

    iget-object v0, p0, Lcom/google/android/gms/common/api/internal/e1;->c:Lcom/google/android/gms/common/api/internal/f1;

    iget v1, v0, Lcom/google/android/gms/common/api/internal/f1;->b:I

    iget-object v2, p0, Lcom/google/android/gms/common/api/internal/e1;->a:Lcom/google/android/gms/common/api/internal/LifecycleCallback;

    if-lez v1, :cond_17

    iget-object v1, v0, Lcom/google/android/gms/common/api/internal/f1;->c:Landroid/os/Bundle;

    if-eqz v1, :cond_13

    iget-object v3, p0, Lcom/google/android/gms/common/api/internal/e1;->b:Ljava/lang/String;

    invoke-virtual {v1, v3}, Landroid/os/Bundle;->getBundle(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object v1

    goto :goto_14

    :cond_13
    const/4 v1, 0x0

    :goto_14
    invoke-virtual {v2, v1}, Lcom/google/android/gms/common/api/internal/LifecycleCallback;->onCreate(Landroid/os/Bundle;)V

    :cond_17
    iget v1, v0, Lcom/google/android/gms/common/api/internal/f1;->b:I

    const/4 v3, 0x2

    if-lt v1, v3, :cond_1f

    invoke-virtual {v2}, Lcom/google/android/gms/common/api/internal/LifecycleCallback;->onStart()V

    :cond_1f
    iget v1, v0, Lcom/google/android/gms/common/api/internal/f1;->b:I

    const/4 v3, 0x3

    if-lt v1, v3, :cond_27

    invoke-virtual {v2}, Lcom/google/android/gms/common/api/internal/LifecycleCallback;->onResume()V

    :cond_27
    iget v1, v0, Lcom/google/android/gms/common/api/internal/f1;->b:I

    const/4 v3, 0x4

    if-lt v1, v3, :cond_2f

    invoke-virtual {v2}, Lcom/google/android/gms/common/api/internal/LifecycleCallback;->onStop()V

    :cond_2f
    iget v0, v0, Lcom/google/android/gms/common/api/internal/f1;->b:I

    const/4 v1, 0x5

    if-lt v0, v1, :cond_37

    invoke-virtual {v2}, Lcom/google/android/gms/common/api/internal/LifecycleCallback;->onDestroy()V

    :cond_37
    return-void
.end method
