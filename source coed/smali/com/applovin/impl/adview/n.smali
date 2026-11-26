###### Class com.applovin.impl.adview.n (com.applovin.impl.adview.n)
.class public final synthetic Lcom/applovin/impl/adview/n;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;I)V
    .registers 3

    iput p2, p0, Lcom/applovin/impl/adview/n;->a:I

    iput-object p1, p0, Lcom/applovin/impl/adview/n;->b:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 5

    iget v0, p0, Lcom/applovin/impl/adview/n;->a:I

    packed-switch v0, :pswitch_data_5a

    iget-object v0, p0, Lcom/applovin/impl/adview/n;->b:Ljava/lang/Object;

    check-cast v0, Lcom/google/android/material/sidesheet/SideSheetBehavior$b;

    const/4 v1, 0x0

    iput-boolean v1, v0, Lcom/google/android/material/sidesheet/SideSheetBehavior$b;->b:Z

    iget-object v1, v0, Lcom/google/android/material/sidesheet/SideSheetBehavior$b;->d:Lcom/google/android/material/sidesheet/SideSheetBehavior;

    iget-object v2, v1, Lcom/google/android/material/sidesheet/SideSheetBehavior;->i:Lz0/c;

    if-eqz v2, :cond_1e

    invoke-virtual {v2}, Lz0/c;->g()Z

    move-result v2

    if-eqz v2, :cond_1e

    iget v1, v0, Lcom/google/android/material/sidesheet/SideSheetBehavior$b;->a:I

    invoke-virtual {v0, v1}, Lcom/google/android/material/sidesheet/SideSheetBehavior$b;->a(I)V

    goto :goto_28

    :cond_1e
    iget v2, v1, Lcom/google/android/material/sidesheet/SideSheetBehavior;->h:I

    const/4 v3, 0x2

    if-ne v2, v3, :cond_28

    iget v0, v0, Lcom/google/android/material/sidesheet/SideSheetBehavior$b;->a:I

    invoke-virtual {v1, v0}, Lcom/google/android/material/sidesheet/SideSheetBehavior;->s(I)V

    :cond_28
    :goto_28
    return-void

    :pswitch_29
    iget-object v0, p0, Lcom/applovin/impl/adview/n;->b:Ljava/lang/Object;

    check-cast v0, Landroidx/activity/ComponentActivity;

    invoke-static {v0}, Landroidx/activity/ComponentActivity;->c(Landroidx/activity/ComponentActivity;)V

    return-void

    :pswitch_31
    iget-object v0, p0, Lcom/applovin/impl/adview/n;->b:Ljava/lang/Object;

    check-cast v0, Lcom/unity3d/ads/core/domain/InternalLoadListener;

    invoke-static {v0}, Lcom/unity3d/services/ads/UnityAdsImplementation;->b(Lcom/unity3d/ads/core/domain/InternalLoadListener;)V

    return-void

    :pswitch_39
    iget-object v0, p0, Lcom/applovin/impl/adview/n;->b:Ljava/lang/Object;

    check-cast v0, Lcom/applovin/impl/mediation/h;

    invoke-static {v0}, Lcom/applovin/impl/mediation/h;->k(Lcom/applovin/impl/mediation/h;)V

    return-void

    :pswitch_41
    iget-object v0, p0, Lcom/applovin/impl/adview/n;->b:Ljava/lang/Object;

    check-cast v0, Lcom/applovin/impl/mediation/ads/MaxFullscreenAdImpl;

    invoke-static {v0}, Lcom/applovin/impl/mediation/ads/MaxFullscreenAdImpl;->l(Lcom/applovin/impl/mediation/ads/MaxFullscreenAdImpl;)V

    return-void

    :pswitch_49
    iget-object v0, p0, Lcom/applovin/impl/adview/n;->b:Ljava/lang/Object;

    check-cast v0, Lcom/applovin/impl/j0;

    invoke-static {v0}, Lcom/applovin/impl/j0;->l(Lcom/applovin/impl/j0;)V

    return-void

    :pswitch_51
    iget-object v0, p0, Lcom/applovin/impl/adview/n;->b:Ljava/lang/Object;

    check-cast v0, Landroid/webkit/WebView;

    invoke-static {v0}, Lcom/applovin/impl/adview/a;->d(Landroid/webkit/WebView;)V

    return-void

    nop

    :pswitch_data_5a
    .packed-switch 0x0
        :pswitch_51
        :pswitch_49
        :pswitch_41
        :pswitch_39
        :pswitch_31
        :pswitch_29
    .end packed-switch
.end method
