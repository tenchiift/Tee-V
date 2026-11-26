###### Class com.applovin.impl.ia (com.applovin.impl.ia)
.class public final synthetic Lcom/applovin/impl/ia;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;I)V
    .registers 3

    iput p2, p0, Lcom/applovin/impl/ia;->a:I

    iput-object p1, p0, Lcom/applovin/impl/ia;->b:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    iget v0, p0, Lcom/applovin/impl/ia;->a:I

    packed-switch v0, :pswitch_data_60

    iget-object v0, p0, Lcom/applovin/impl/ia;->b:Ljava/lang/Object;

    check-cast v0, Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->quit()Z

    return-void

    :pswitch_d
    iget-object v0, p0, Lcom/applovin/impl/ia;->b:Ljava/lang/Object;

    check-cast v0, Lcom/google/android/exoplayer2/drm/b$d;

    iget-boolean v1, v0, Lcom/google/android/exoplayer2/drm/b$d;->c:Z

    if-eqz v1, :cond_16

    goto :goto_29

    :cond_16
    iget-object v1, v0, Lcom/google/android/exoplayer2/drm/b$d;->b:Lcom/google/android/exoplayer2/drm/c;

    if-eqz v1, :cond_1f

    iget-object v2, v0, Lcom/google/android/exoplayer2/drm/b$d;->a:Lcom/google/android/exoplayer2/drm/d$a;

    invoke-interface {v1, v2}, Lcom/google/android/exoplayer2/drm/c;->b(Lcom/google/android/exoplayer2/drm/d$a;)V

    :cond_1f
    iget-object v1, v0, Lcom/google/android/exoplayer2/drm/b$d;->d:Lcom/google/android/exoplayer2/drm/b;

    iget-object v1, v1, Lcom/google/android/exoplayer2/drm/b;->n:Ljava/util/Set;

    invoke-interface {v1, v0}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    const/4 v1, 0x1

    iput-boolean v1, v0, Lcom/google/android/exoplayer2/drm/b$d;->c:Z

    :goto_29
    return-void

    :pswitch_2a
    iget-object v0, p0, Lcom/applovin/impl/ia;->b:Ljava/lang/Object;

    check-cast v0, Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    const-class v2, Landroid/view/inputmethod/InputMethodManager;

    invoke-static {v1, v2}, Lj0/a;->e(Landroid/content/Context;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/inputmethod/InputMethodManager;

    const/4 v2, 0x1

    invoke-virtual {v1, v0, v2}, Landroid/view/inputmethod/InputMethodManager;->showSoftInput(Landroid/view/View;I)Z

    return-void

    :pswitch_3f
    iget-object v0, p0, Lcom/applovin/impl/ia;->b:Ljava/lang/Object;

    check-cast v0, Lcom/unity3d/services/banners/view/ScarBannerContainer;

    invoke-static {v0}, Lcom/unity3d/services/banners/view/ScarBannerContainer;->a(Lcom/unity3d/services/banners/view/ScarBannerContainer;)V

    return-void

    :pswitch_47
    iget-object v0, p0, Lcom/applovin/impl/ia;->b:Ljava/lang/Object;

    check-cast v0, Lcom/applovin/impl/sdk/m;

    invoke-static {v0}, Lcom/applovin/impl/sdk/m;->e(Lcom/applovin/impl/sdk/m;)V

    return-void

    :pswitch_4f
    iget-object v0, p0, Lcom/applovin/impl/ia;->b:Ljava/lang/Object;

    check-cast v0, Lcom/applovin/impl/sdk/e;

    invoke-static {v0}, Lcom/applovin/impl/sdk/e;->b(Lcom/applovin/impl/sdk/e;)V

    return-void

    :pswitch_57
    iget-object v0, p0, Lcom/applovin/impl/ia;->b:Ljava/lang/Object;

    check-cast v0, Lcom/applovin/impl/n4;

    invoke-static {v0}, Lcom/applovin/impl/n4;->s(Lcom/applovin/impl/n4;)V

    return-void

    nop

    :pswitch_data_60
    .packed-switch 0x0
        :pswitch_57
        :pswitch_4f
        :pswitch_47
        :pswitch_3f
        :pswitch_2a
        :pswitch_d
    .end packed-switch
.end method
