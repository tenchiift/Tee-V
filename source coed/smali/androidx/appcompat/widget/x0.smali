###### Class androidx.appcompat.widget.x0 (androidx.appcompat.widget.x0)
.class public final synthetic Landroidx/appcompat/widget/x0;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;I)V
    .registers 3

    iput p2, p0, Landroidx/appcompat/widget/x0;->a:I

    iput-object p1, p0, Landroidx/appcompat/widget/x0;->b:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 6

    iget v0, p0, Landroidx/appcompat/widget/x0;->a:I

    iget-object v1, p0, Landroidx/appcompat/widget/x0;->b:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_5a

    check-cast v1, Lmf/e;

    iget-object v0, v1, Lmf/e;->g:Ljava/util/concurrent/atomic/AtomicInteger;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicInteger;->getAndSet(I)I

    move-result v0

    sub-int/2addr v0, v1

    sget-object v1, Lze/i;->a:Lze/i;

    invoke-static {}, Lze/i;->b()Lef/a;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v2, Lef/b;

    const-string v3, "non_fatal"

    const-string v4, "max_non_fatals_per_session_reached"

    invoke-direct {v2, v3, v4, v0}, Lef/b;-><init>(Ljava/lang/String;Ljava/lang/String;I)V

    invoke-static {v2}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/util/Collection;

    invoke-virtual {v1, v0}, Lef/a;->a(Ljava/util/Collection;)V

    return-void

    :pswitch_2e
    check-cast v1, Landroidx/activity/ComponentActivity$f;

    iget-object v0, v1, Landroidx/activity/ComponentActivity$f;->b:Ljava/lang/Runnable;

    if-eqz v0, :cond_3a

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    const/4 v0, 0x0

    iput-object v0, v1, Landroidx/activity/ComponentActivity$f;->b:Ljava/lang/Runnable;

    :cond_3a
    return-void

    :pswitch_3b
    check-cast v1, Lcom/applovin/impl/z1;

    invoke-static {v1}, Lcom/applovin/impl/z1;->D(Lcom/applovin/impl/z1;)V

    return-void

    :pswitch_41
    check-cast v1, Lcom/applovin/impl/sdk/l;

    invoke-static {v1}, Lcom/applovin/impl/sdk/l;->k(Lcom/applovin/impl/sdk/l;)V

    return-void

    :pswitch_47
    check-cast v1, Landroid/webkit/WebView;

    invoke-virtual {v1}, Landroid/webkit/WebView;->destroy()V

    return-void

    :pswitch_4d
    check-cast v1, Lcom/applovin/impl/c2;

    invoke-static {v1}, Lcom/applovin/impl/c2;->C(Lcom/applovin/impl/c2;)V

    return-void

    :pswitch_53
    check-cast v1, Landroidx/appcompat/widget/z0;

    const/4 v0, 0x0

    invoke-virtual {v1, v0}, Landroidx/appcompat/widget/z0;->c(Z)V

    return-void

    :pswitch_data_5a
    .packed-switch 0x0
        :pswitch_53
        :pswitch_4d
        :pswitch_47
        :pswitch_41
        :pswitch_3b
        :pswitch_2e
    .end packed-switch
.end method
