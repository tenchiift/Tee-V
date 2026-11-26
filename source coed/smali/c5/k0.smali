###### Class c5.k0 (c5.k0)
.class public final synthetic Lc5/k0;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Lc5/m0;Lc5/h1;)V
    .registers 3

    const/4 p1, 0x0

    iput p1, p0, Lc5/k0;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lc5/k0;->b:Ljava/lang/Object;

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/Object;I)V
    .registers 3

    iput p2, p0, Lc5/k0;->a:I

    iput-object p1, p0, Lc5/k0;->b:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 6

    iget v0, p0, Lc5/k0;->a:I

    packed-switch v0, :pswitch_data_4c

    iget-object v0, p0, Lc5/k0;->b:Ljava/lang/Object;

    check-cast v0, Lcom/unity3d/services/banners/BannerView;

    invoke-static {v0}, Lcom/unity3d/services/banners/BannerView;->a(Lcom/unity3d/services/banners/BannerView;)V

    return-void

    :pswitch_d
    iget-object v0, p0, Lc5/k0;->b:Ljava/lang/Object;

    check-cast v0, Lcom/applovin/impl/q3;

    invoke-virtual {v0}, Lcom/applovin/impl/u2;->notifyDataSetChanged()V

    return-void

    :pswitch_15
    iget-object v0, p0, Lc5/k0;->b:Ljava/lang/Object;

    check-cast v0, Lcom/applovin/impl/n4;

    invoke-static {v0}, Lcom/applovin/impl/n4;->i(Lcom/applovin/impl/n4;)V

    return-void

    :pswitch_1d
    iget-object v0, p0, Lc5/k0;->b:Ljava/lang/Object;

    check-cast v0, Lcom/applovin/impl/i6;

    invoke-static {v0}, Lcom/applovin/impl/i6;->p(Lcom/applovin/impl/i6;)V

    return-void

    :pswitch_25
    iget-object v0, p0, Lc5/k0;->b:Ljava/lang/Object;

    check-cast v0, Lc5/h1;

    :try_start_29
    monitor-enter v0

    monitor-exit v0
    :try_end_2b
    .catch Lc5/m; {:try_start_29 .. :try_end_2b} :catch_3e

    const/4 v1, 0x1

    :try_start_2c
    iget-object v2, v0, Lc5/h1;->a:Lc5/h1$b;

    iget v3, v0, Lc5/h1;->d:I

    iget-object v4, v0, Lc5/h1;->e:Ljava/lang/Object;

    invoke-interface {v2, v3, v4}, Lc5/h1$b;->handleMessage(ILjava/lang/Object;)V
    :try_end_35
    .catchall {:try_start_2c .. :try_end_35} :catchall_39

    :try_start_35
    invoke-virtual {v0, v1}, Lc5/h1;->b(Z)V

    return-void

    :catchall_39
    move-exception v2

    invoke-virtual {v0, v1}, Lc5/h1;->b(Z)V

    throw v2
    :try_end_3e
    .catch Lc5/m; {:try_start_35 .. :try_end_3e} :catch_3e

    :catch_3e
    move-exception v0

    const-string v1, "ExoPlayerImplInternal"

    const-string v2, "Unexpected error delivering message on external thread."

    invoke-static {v1, v2, v0}, Ld7/p;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    new-instance v1, Ljava/lang/RuntimeException;

    invoke-direct {v1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v1

    :pswitch_data_4c
    .packed-switch 0x0
        :pswitch_25
        :pswitch_1d
        :pswitch_15
        :pswitch_d
    .end packed-switch
.end method
