###### Class androidx.mediarouter.media.f (androidx.mediarouter.media.f)
.class public final synthetic Landroidx/mediarouter/media/f;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;I)V
    .registers 3

    iput p2, p0, Landroidx/mediarouter/media/f;->a:I

    iput-object p1, p0, Landroidx/mediarouter/media/f;->b:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 9

    iget v0, p0, Landroidx/mediarouter/media/f;->a:I

    packed-switch v0, :pswitch_data_54

    iget-object v0, p0, Landroidx/mediarouter/media/f;->b:Ljava/lang/Object;

    check-cast v0, Landroid/content/Context;

    new-instance v1, Ljava/util/concurrent/ThreadPoolExecutor;

    sget-object v6, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    new-instance v7, Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-direct {v7}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>()V

    const/4 v2, 0x0

    const/4 v3, 0x1

    const-wide/16 v4, 0x0

    invoke-direct/range {v1 .. v7}, Ljava/util/concurrent/ThreadPoolExecutor;-><init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;)V

    new-instance v2, Lcom/applovin/impl/adview/p;

    const/4 v3, 0x5

    invoke-direct {v2, v0, v3}, Lcom/applovin/impl/adview/p;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {v1, v2}, Ljava/util/concurrent/ThreadPoolExecutor;->execute(Ljava/lang/Runnable;)V

    return-void

    :pswitch_23
    iget-object v0, p0, Landroidx/mediarouter/media/f;->b:Ljava/lang/Object;

    check-cast v0, Lcom/unity3d/ads/IUnityAdsTokenListener;

    invoke-static {v0}, Lcom/unity3d/services/ads/UnityAdsImplementation;->a(Lcom/unity3d/ads/IUnityAdsTokenListener;)V

    return-void

    :pswitch_2b
    iget-object v0, p0, Landroidx/mediarouter/media/f;->b:Ljava/lang/Object;

    check-cast v0, Lcom/google/android/material/textfield/p;

    iget-object v1, v0, Lcom/google/android/material/textfield/p;->h:Landroid/widget/AutoCompleteTextView;

    invoke-virtual {v1}, Landroid/widget/AutoCompleteTextView;->isPopupShowing()Z

    move-result v1

    invoke-virtual {v0, v1}, Lcom/google/android/material/textfield/p;->s(Z)V

    iput-boolean v1, v0, Lcom/google/android/material/textfield/p;->m:Z

    return-void

    :pswitch_3b
    iget-object v0, p0, Landroidx/mediarouter/media/f;->b:Ljava/lang/Object;

    check-cast v0, Lcom/applovin/impl/r3;

    invoke-virtual {v0}, Lcom/applovin/impl/r3;->h()V

    return-void

    :pswitch_43
    iget-object v0, p0, Landroidx/mediarouter/media/f;->b:Ljava/lang/Object;

    check-cast v0, Lcom/applovin/impl/j0;

    invoke-static {v0}, Lcom/applovin/impl/j0;->j(Lcom/applovin/impl/j0;)V

    return-void

    :pswitch_4b
    iget-object v0, p0, Landroidx/mediarouter/media/f;->b:Ljava/lang/Object;

    check-cast v0, Landroidx/mediarouter/media/e$c;

    const/4 v1, -0x1

    iput v1, v0, Landroidx/mediarouter/media/e$c;->n:I

    return-void

    nop

    :pswitch_data_54
    .packed-switch 0x0
        :pswitch_4b
        :pswitch_43
        :pswitch_3b
        :pswitch_2b
        :pswitch_23
    .end packed-switch
.end method
