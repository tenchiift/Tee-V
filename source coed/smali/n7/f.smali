###### Class n7.f (n7.f)
.class public final Ln7/f;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic a:Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;


# direct methods
.method public constructor <init>(Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ln7/f;->a:Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 3

    iget-object p1, p0, Ln7/f;->a:Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;

    iget-object v0, p1, Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;->M:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/view/View;->isClickable()Z

    move-result v0

    if-eqz v0, :cond_27

    invoke-virtual {p1}, Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;->k()Lk7/d;

    move-result-object p1

    if-eqz p1, :cond_27

    const-string v0, "Must be called from the main thread."

    invoke-static {v0}, Lt7/g;->b(Ljava/lang/String;)V

    invoke-virtual {p1}, Lk7/d;->A()Z

    move-result v0

    if-nez v0, :cond_1f

    invoke-static {}, Lk7/d;->u()Lk7/a0;

    return-void

    :cond_1f
    new-instance v0, Lk7/h;

    invoke-direct {v0, p1}, Lk7/h;-><init>(Lk7/d;)V

    invoke-static {v0}, Lk7/d;->B(Lk7/d0;)V

    :cond_27
    return-void
.end method
