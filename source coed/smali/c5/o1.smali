###### Class c5.o1 (c5.o1)
.class public final synthetic Lc5/o1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;I)V
    .registers 3

    iput p2, p0, Lc5/o1;->a:I

    iput-object p1, p0, Lc5/o1;->b:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    iget v0, p0, Lc5/o1;->a:I

    packed-switch v0, :pswitch_data_3e

    iget-object v0, p0, Lc5/o1;->b:Ljava/lang/Object;

    check-cast v0, Lcom/google/android/material/button/MaterialButton;

    invoke-static {v0}, Lcom/google/android/material/button/MaterialButton;->a(Lcom/google/android/material/button/MaterialButton;)V

    return-void

    :pswitch_d
    iget-object v0, p0, Lc5/o1;->b:Ljava/lang/Object;

    check-cast v0, Ll6/j;

    invoke-virtual {v0}, Ll6/j;->m()V

    return-void

    :pswitch_15
    iget-object v0, p0, Lc5/o1;->b:Ljava/lang/Object;

    check-cast v0, Lcom/unity3d/ads/IUnityAdsTokenListener;

    invoke-static {v0}, Lcom/unity3d/ads/UnityAds;->b(Lcom/unity3d/ads/IUnityAdsTokenListener;)V

    return-void

    :pswitch_1d
    iget-object v0, p0, Lc5/o1;->b:Ljava/lang/Object;

    check-cast v0, Lcom/applovin/impl/y1;

    invoke-static {v0}, Lcom/applovin/impl/y1;->h(Lcom/applovin/impl/y1;)V

    return-void

    :pswitch_25
    iget-object v0, p0, Lc5/o1;->b:Ljava/lang/Object;

    check-cast v0, Lcom/applovin/impl/r3;

    invoke-static {v0}, Lcom/applovin/impl/r3;->d(Lcom/applovin/impl/r3;)V

    return-void

    :pswitch_2d
    iget-object v0, p0, Lc5/o1;->b:Ljava/lang/Object;

    check-cast v0, Lcom/applovin/impl/e6;

    invoke-static {v0}, Lcom/applovin/impl/e6;->f(Lcom/applovin/impl/e6;)V

    return-void

    :pswitch_35
    iget-object v0, p0, Lc5/o1;->b:Ljava/lang/Object;

    check-cast v0, Lc5/p1;

    invoke-virtual {v0}, Lc5/p1;->d()V

    return-void

    nop

    :pswitch_data_3e
    .packed-switch 0x0
        :pswitch_35
        :pswitch_2d
        :pswitch_25
        :pswitch_1d
        :pswitch_15
        :pswitch_d
    .end packed-switch
.end method
