###### Class androidx.mediarouter.media.b0 (androidx.mediarouter.media.b0)
.class public final synthetic Landroidx/mediarouter/media/b0;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;I)V
    .registers 3

    iput p2, p0, Landroidx/mediarouter/media/b0;->a:I

    iput-object p1, p0, Landroidx/mediarouter/media/b0;->b:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 14

    iget v0, p0, Landroidx/mediarouter/media/b0;->a:I

    packed-switch v0, :pswitch_data_f8

    iget-object v0, p0, Landroidx/mediarouter/media/b0;->b:Ljava/lang/Object;

    check-cast v0, Lwb/m;

    monitor-enter v0

    :try_start_a
    iget-object v1, v0, Lwb/m;->g:Ljava/util/HashMap;

    monitor-enter v1
    :try_end_d
    .catchall {:try_start_a .. :try_end_d} :catchall_27

    const/4 v2, 0x1

    :try_start_e
    iput-boolean v2, v0, Lwb/m;->h:Z

    iget-object v2, v0, Lwb/m;->g:Ljava/util/HashMap;

    invoke-virtual {v2}, Ljava/lang/Object;->notify()V

    monitor-exit v1
    :try_end_16
    .catchall {:try_start_e .. :try_end_16} :catchall_4c

    :try_start_16
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    invoke-static {v0}, Lwb/o;->i(Lwb/m;)Z

    move-result v1

    if-nez v1, :cond_29

    iget v1, v0, Lwb/m;->x:I

    if-nez v1, :cond_29

    invoke-static {v0}, Lwb/o;->h(Lwb/m;)V

    goto :goto_29

    :catchall_27
    move-exception v1

    goto :goto_4f

    :cond_29
    :goto_29
    iget-object v1, v0, Lwb/m;->i:Lwb/l;

    if-nez v1, :cond_36

    new-instance v1, Lwb/l;

    sget v2, Lwb/m;->B:I

    invoke-direct {v1, v2}, Lwb/l;-><init>(I)V

    iput-object v1, v0, Lwb/m;->i:Lwb/l;

    :cond_36
    iget v1, v0, Lwb/m;->e:I

    if-nez v1, :cond_3e

    const/16 v1, 0xc

    iput v1, v0, Lwb/m;->e:I

    :cond_3e
    iget-boolean v1, v0, Lwb/m;->m:Z

    if-eqz v1, :cond_4a

    invoke-static {v0}, Lwb/o;->o(Lwb/m;)V

    const-string v1, "rewrite data"

    invoke-static {v0, v1}, Ld7/j;->i(Lwb/m;Ljava/lang/String;)V
    :try_end_4a
    .catchall {:try_start_16 .. :try_end_4a} :catchall_27

    :cond_4a
    monitor-exit v0

    return-void

    :catchall_4c
    move-exception v2

    :try_start_4d
    monitor-exit v1
    :try_end_4e
    .catchall {:try_start_4d .. :try_end_4e} :catchall_4c

    :try_start_4e
    throw v2

    :goto_4f
    monitor-exit v0
    :try_end_50
    .catchall {:try_start_4e .. :try_end_50} :catchall_27

    throw v1

    :pswitch_51
    iget-object v0, p0, Landroidx/mediarouter/media/b0;->b:Ljava/lang/Object;

    check-cast v0, Lcom/google/android/exoplayer2/source/rtsp/f;

    invoke-static {v0}, Lcom/google/android/exoplayer2/source/rtsp/f;->a(Lcom/google/android/exoplayer2/source/rtsp/f;)V

    return-void

    :pswitch_59
    iget-object v0, p0, Landroidx/mediarouter/media/b0;->b:Ljava/lang/Object;

    check-cast v0, Ld1/a;

    iget-object v0, v0, Ld1/a;->c:Ld1/a$a;

    iget-object v0, v0, Ld1/a$a;->a:Ld1/a;

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    iget-object v3, v0, Ld1/a;->b:Ljava/util/ArrayList;

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v4

    const/4 v6, 0x0

    const/4 v7, 0x0

    :goto_6d
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v8

    if-ge v7, v8, :cond_98

    invoke-virtual {v3, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ld1/a$b;

    if-nez v8, :cond_7c

    goto :goto_95

    :cond_7c
    iget-object v9, v0, Ld1/a;->a:Lv/g;

    invoke-virtual {v9, v8}, Lv/g;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/Long;

    if-nez v10, :cond_87

    goto :goto_92

    :cond_87
    invoke-virtual {v10}, Ljava/lang/Long;->longValue()J

    move-result-wide v10

    cmp-long v12, v10, v4

    if-gez v12, :cond_95

    invoke-virtual {v9, v8}, Lv/g;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    :goto_92
    invoke-interface {v8, v1, v2}, Ld1/a$b;->a(J)Z

    :cond_95
    :goto_95
    add-int/lit8 v7, v7, 0x1

    goto :goto_6d

    :cond_98
    iget-boolean v1, v0, Ld1/a;->f:Z

    if-eqz v1, :cond_c3

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    :goto_a2
    if-ltz v1, :cond_b0

    invoke-virtual {v3, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    if-nez v2, :cond_ad

    invoke-virtual {v3, v1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    :cond_ad
    add-int/lit8 v1, v1, -0x1

    goto :goto_a2

    :cond_b0
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-nez v1, :cond_c1

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x21

    if-lt v1, v2, :cond_c1

    iget-object v1, v0, Ld1/a;->h:Ld1/a$c;

    invoke-virtual {v1}, Ld1/a$c;->a()Z

    :cond_c1
    iput-boolean v6, v0, Ld1/a;->f:Z

    :cond_c3
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-lez v1, :cond_d7

    iget-object v1, v0, Ld1/a;->e:Ld1/a$d;

    iget-object v0, v0, Ld1/a;->d:Landroidx/mediarouter/media/b0;

    iget-object v1, v1, Ld1/a$d;->a:Landroid/view/Choreographer;

    new-instance v2, Ld1/c;

    invoke-direct {v2, v0}, Ld1/c;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v1, v2}, Landroid/view/Choreographer;->postFrameCallback(Landroid/view/Choreographer$FrameCallback;)V

    :cond_d7
    return-void

    :pswitch_d8
    iget-object v0, p0, Landroidx/mediarouter/media/b0;->b:Ljava/lang/Object;

    check-cast v0, Lcom/applovin/impl/sdk/m;

    invoke-static {v0}, Lcom/applovin/impl/sdk/m;->c(Lcom/applovin/impl/sdk/m;)V

    return-void

    :pswitch_e0
    iget-object v0, p0, Landroidx/mediarouter/media/b0;->b:Ljava/lang/Object;

    check-cast v0, Lcom/applovin/impl/n4;

    invoke-static {v0}, Lcom/applovin/impl/n4;->m(Lcom/applovin/impl/n4;)V

    return-void

    :pswitch_e8
    iget-object v0, p0, Landroidx/mediarouter/media/b0;->b:Ljava/lang/Object;

    check-cast v0, Lcom/applovin/impl/sdk/l;

    invoke-static {v0}, Lcom/applovin/impl/m2;->c(Lcom/applovin/impl/sdk/l;)V

    return-void

    :pswitch_f0
    iget-object v0, p0, Landroidx/mediarouter/media/b0;->b:Ljava/lang/Object;

    check-cast v0, Landroidx/mediarouter/media/w$e;

    invoke-virtual {v0}, Landroidx/mediarouter/media/w$e;->b()V

    return-void

    :pswitch_data_f8
    .packed-switch 0x0
        :pswitch_f0
        :pswitch_e8
        :pswitch_e0
        :pswitch_d8
        :pswitch_59
        :pswitch_51
    .end packed-switch
.end method
