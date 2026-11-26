###### Class androidx.mediarouter.media.c0 (androidx.mediarouter.media.c0)
.class public final synthetic Landroidx/mediarouter/media/c0;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;I)V
    .registers 3

    iput p2, p0, Landroidx/mediarouter/media/c0;->a:I

    iput-object p1, p0, Landroidx/mediarouter/media/c0;->b:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    iget v0, p0, Landroidx/mediarouter/media/c0;->a:I

    packed-switch v0, :pswitch_data_36

    iget-object v0, p0, Landroidx/mediarouter/media/c0;->b:Ljava/lang/Object;

    check-cast v0, Lcom/applovin/adview/a;

    invoke-static {v0}, Ltf/h;->a(Ljava/lang/Runnable;)V

    return-void

    :pswitch_d
    iget-object v0, p0, Landroidx/mediarouter/media/c0;->b:Ljava/lang/Object;

    check-cast v0, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;

    invoke-virtual {v0}, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->z()V

    return-void

    :pswitch_15
    iget-object v0, p0, Landroidx/mediarouter/media/c0;->b:Ljava/lang/Object;

    check-cast v0, Lcom/applovin/impl/n4;

    invoke-static {v0}, Lcom/applovin/impl/n4;->n(Lcom/applovin/impl/n4;)V

    return-void

    :pswitch_1d
    iget-object v0, p0, Landroidx/mediarouter/media/c0;->b:Ljava/lang/Object;

    check-cast v0, Landroid/content/Context;

    invoke-static {v0}, Lcom/applovin/impl/i1;->c(Landroid/content/Context;)V

    return-void

    :pswitch_25
    iget-object v0, p0, Landroidx/mediarouter/media/c0;->b:Ljava/lang/Object;

    check-cast v0, Lcom/applovin/impl/communicator/CommunicatorMessageImpl;

    invoke-static {v0}, Lcom/applovin/impl/communicator/MessagingServiceImpl;->d(Lcom/applovin/impl/communicator/CommunicatorMessageImpl;)V

    return-void

    :pswitch_2d
    iget-object v0, p0, Landroidx/mediarouter/media/c0;->b:Ljava/lang/Object;

    check-cast v0, Landroidx/mediarouter/media/w$e;

    invoke-virtual {v0}, Landroidx/mediarouter/media/w$e;->b()V

    return-void

    nop

    :pswitch_data_36
    .packed-switch 0x0
        :pswitch_2d
        :pswitch_25
        :pswitch_1d
        :pswitch_15
        :pswitch_d
    .end packed-switch
.end method
