###### Class fa.d (fa.d)
.class public final Lfa/d;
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

    iput p1, p0, Lfa/d;->a:I

    iput-object p2, p0, Lfa/d;->c:Ljava/lang/Object;

    iput-object p3, p0, Lfa/d;->b:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    iget v0, p0, Lfa/d;->a:I

    packed-switch v0, :pswitch_data_36

    iget-object v0, p0, Lfa/d;->c:Ljava/lang/Object;

    check-cast v0, Lha/l;

    iget-object v1, p0, Lfa/d;->b:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-virtual {v0, v1}, Lha/l;->f(Ljava/util/List;)V

    return-void

    :pswitch_19
    iget-object v0, p0, Lfa/d;->c:Ljava/lang/Object;

    check-cast v0, Lfa/e;

    iget-object v0, v0, Lfa/e;->c:Ljava/lang/Object;

    monitor-enter v0

    :try_start_20
    iget-object v1, p0, Lfa/d;->c:Ljava/lang/Object;

    check-cast v1, Lfa/e;

    iget-object v1, v1, Lfa/e;->a:Lea/c;

    iget-object v2, p0, Lfa/d;->b:Ljava/lang/Object;

    check-cast v2, Lfa/f;

    invoke-virtual {v2}, Lfa/f;->b()Ljava/lang/Object;

    move-result-object v2

    invoke-interface {v1, v2}, Lea/c;->onSuccess(Ljava/lang/Object;)V

    monitor-exit v0

    return-void

    :catchall_33
    move-exception v1

    monitor-exit v0
    :try_end_35
    .catchall {:try_start_20 .. :try_end_35} :catchall_33

    throw v1

    :pswitch_data_36
    .packed-switch 0x0
        :pswitch_19
    .end packed-switch
.end method
