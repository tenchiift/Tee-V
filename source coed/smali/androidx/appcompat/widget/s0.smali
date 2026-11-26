###### Class androidx.appcompat.widget.s0 (androidx.appcompat.widget.s0)
.class public final synthetic Landroidx/appcompat/widget/s0;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;I)V
    .registers 3

    iput p2, p0, Landroidx/appcompat/widget/s0;->a:I

    iput-object p1, p0, Landroidx/appcompat/widget/s0;->b:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 7

    iget v0, p0, Landroidx/appcompat/widget/s0;->a:I

    iget-object v1, p0, Landroidx/appcompat/widget/s0;->b:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_5e

    check-cast v1, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;

    sget v0, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->a1:I

    invoke-virtual {v1}, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->requestLayout()V

    return-void

    :pswitch_f
    check-cast v1, Lwf/b;

    sget-object v0, Lag/g0;->c:Lcc/n;

    new-instance v0, Ljava/util/LinkedList;

    iget-object v2, v1, Lwf/b;->b:Ljava/util/LinkedList;

    invoke-direct {v0, v2}, Ljava/util/LinkedList;-><init>(Ljava/util/Collection;)V

    iput-object v0, v1, Lwf/b;->e:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->poll()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lwf/c;

    if-nez v0, :cond_25

    goto :goto_2a

    :cond_25
    iput-object v1, v0, Lwf/c;->a:Lwf/b;

    invoke-virtual {v0}, Lwf/c;->c()V

    :goto_2a
    iget-object v0, v1, Lwf/b;->d:Landroidx/appcompat/widget/s0;

    if-eqz v0, :cond_45

    iget-object v1, v1, Lwf/b;->c:Landroid/os/Handler;

    if-eqz v1, :cond_45

    const/16 v2, 0x1e

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v2

    const-wide/16 v4, 0x3e8

    long-to-double v4, v4

    mul-double v2, v2, v4

    double-to-long v2, v2

    invoke-virtual {v1, v0, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_45
    return-void

    :pswitch_46
    check-cast v1, Lg6/w;

    invoke-virtual {v1}, Lg6/w;->y()V

    return-void

    :pswitch_4c
    check-cast v1, Lcom/unity3d/services/ads/gmascar/managers/BiddingBaseManager;

    invoke-static {v1}, Lcom/unity3d/services/ads/gmascar/managers/BiddingBaseManager;->c(Lcom/unity3d/services/ads/gmascar/managers/BiddingBaseManager;)V

    return-void

    :pswitch_52
    check-cast v1, Lcom/applovin/impl/sdk/l;

    invoke-static {v1}, Lcom/applovin/impl/sdk/l;->j(Lcom/applovin/impl/sdk/l;)V

    return-void

    :pswitch_58
    check-cast v1, Landroidx/appcompat/widget/Toolbar;

    invoke-virtual {v1}, Landroidx/appcompat/widget/Toolbar;->n()V

    return-void

    :pswitch_data_5e
    .packed-switch 0x0
        :pswitch_58
        :pswitch_52
        :pswitch_4c
        :pswitch_46
        :pswitch_f
    .end packed-switch
.end method
