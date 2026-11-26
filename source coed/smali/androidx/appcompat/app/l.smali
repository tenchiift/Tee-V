###### Class androidx.appcompat.app.l (androidx.appcompat.app.l)
.class public final synthetic Landroidx/appcompat/app/l;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;

.field public final synthetic c:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;Ljava/lang/Object;)V
    .registers 4

    iput p1, p0, Landroidx/appcompat/app/l;->a:I

    iput-object p2, p0, Landroidx/appcompat/app/l;->b:Ljava/lang/Object;

    iput-object p3, p0, Landroidx/appcompat/app/l;->c:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    iget v0, p0, Landroidx/appcompat/app/l;->a:I

    iget-object v1, p0, Landroidx/appcompat/app/l;->c:Ljava/lang/Object;

    iget-object v2, p0, Landroidx/appcompat/app/l;->b:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_58

    check-cast v2, Landroidx/fragment/app/h;

    check-cast v1, Landroidx/fragment/app/h$b;

    iget-object v0, v2, Landroidx/fragment/app/h;->b:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_20

    iget-object v0, v1, Landroidx/fragment/app/h$c;->a:Landroidx/fragment/app/h$c$b;

    iget-object v1, v1, Landroidx/fragment/app/h$c;->c:Landroidx/fragment/app/c;

    iget-object v1, v1, Landroidx/fragment/app/c;->G:Landroid/view/View;

    iget-object v2, v2, Landroidx/fragment/app/h;->a:Landroid/view/ViewGroup;

    invoke-virtual {v0, v2, v1}, Landroidx/fragment/app/h$c$b;->a(Landroid/view/ViewGroup;Landroid/view/View;)V

    :cond_20
    return-void

    :pswitch_21
    check-cast v2, Le5/l$a;

    check-cast v1, Lf5/e;

    iget-object v0, v2, Le5/l$a;->b:Le5/l;

    sget v2, Ld7/j0;->a:I

    invoke-interface {v0, v1}, Le5/l;->z(Lf5/e;)V

    return-void

    :pswitch_2d
    check-cast v2, Lcom/unity3d/ads/IUnityAdsLoadListener;

    check-cast v1, Ljava/lang/String;

    invoke-static {v2, v1}, Lcom/unity3d/services/ads/UnityAdsImplementation;->c(Lcom/unity3d/ads/IUnityAdsLoadListener;Ljava/lang/String;)V

    return-void

    :pswitch_35
    check-cast v2, Lcom/applovin/impl/p2;

    check-cast v1, Lcom/applovin/impl/sdk/ad/b;

    invoke-static {v2, v1}, Lcom/applovin/impl/p2;->e(Lcom/applovin/impl/p2;Lcom/applovin/impl/sdk/ad/b;)V

    return-void

    :pswitch_3d
    check-cast v2, Lcom/applovin/impl/mediation/ads/MaxFullscreenAdImpl;

    check-cast v1, Ljava/lang/Long;

    invoke-static {v2, v1}, Lcom/applovin/impl/mediation/ads/MaxFullscreenAdImpl;->o(Lcom/applovin/impl/mediation/ads/MaxFullscreenAdImpl;Ljava/lang/Long;)V

    return-void

    :pswitch_45
    check-cast v2, Landroidx/appcompat/app/k$c;

    check-cast v1, Ljava/lang/Runnable;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :try_start_4c
    invoke-interface {v1}, Ljava/lang/Runnable;->run()V
    :try_end_4f
    .catchall {:try_start_4c .. :try_end_4f} :catchall_53

    invoke-virtual {v2}, Landroidx/appcompat/app/k$c;->a()V

    return-void

    :catchall_53
    move-exception v0

    invoke-virtual {v2}, Landroidx/appcompat/app/k$c;->a()V

    throw v0

    :pswitch_data_58
    .packed-switch 0x0
        :pswitch_45
        :pswitch_3d
        :pswitch_35
        :pswitch_2d
        :pswitch_21
    .end packed-switch
.end method
