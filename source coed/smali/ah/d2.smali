###### Class ah.d2 (ah.d2)
.class public final synthetic Lah/d2;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;

.field public final synthetic c:Ljava/util/List;

.field public final synthetic d:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;Ljava/util/List;Ljava/lang/Object;I)V
    .registers 5

    iput p4, p0, Lah/d2;->a:I

    iput-object p1, p0, Lah/d2;->b:Ljava/lang/Object;

    iput-object p2, p0, Lah/d2;->c:Ljava/util/List;

    iput-object p3, p0, Lah/d2;->d:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 6

    iget v0, p0, Lah/d2;->a:I

    packed-switch v0, :pswitch_data_48

    iget-object v0, p0, Lah/d2;->b:Ljava/lang/Object;

    check-cast v0, Lcom/applovin/impl/g1;

    iget-object v1, p0, Lah/d2;->d:Ljava/lang/Object;

    check-cast v1, Ls/i;

    iget-object v2, p0, Lah/d2;->c:Ljava/util/List;

    invoke-static {v0, v2, v1}, Lcom/applovin/impl/g1;->a(Lcom/applovin/impl/g1;Ljava/util/List;Ls/i;)V

    return-void

    :pswitch_13
    iget-object v0, p0, Lah/d2;->b:Ljava/lang/Object;

    check-cast v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    iget-object v1, p0, Lah/d2;->c:Ljava/util/List;

    check-cast v1, Ljava/util/LinkedList;

    iget-object v2, p0, Lah/d2;->d:Ljava/lang/Object;

    check-cast v2, Lpc/l;

    :cond_1f
    :goto_1f
    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v3

    if-nez v3, :cond_26

    goto :goto_2c

    :cond_26
    invoke-virtual {v1}, Ljava/util/LinkedList;->poll()Ljava/lang/Object;

    move-result-object v3

    if-nez v3, :cond_2d

    :goto_2c
    return-void

    :cond_2d
    :try_start_2d
    invoke-interface {v2, v3}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->intValue()I

    move-result v3

    const/4 v4, 0x2

    if-ne v3, v4, :cond_1f

    const/4 v3, 0x0

    invoke-virtual {v0, v3}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V
    :try_end_3e
    .catch Ljava/lang/InterruptedException; {:try_start_2d .. :try_end_3e} :catch_41
    .catch Ljava/lang/Exception; {:try_start_2d .. :try_end_3e} :catch_3f

    goto :goto_1f

    :catch_3f
    move-exception v3

    goto :goto_43

    :catch_41
    nop

    goto :goto_1f

    :goto_43
    const/4 v4, 0x0

    invoke-static {v3, v4}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    goto :goto_1f

    :pswitch_data_48
    .packed-switch 0x0
        :pswitch_13
    .end packed-switch
.end method
