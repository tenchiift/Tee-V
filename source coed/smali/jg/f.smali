###### Class jg.f (jg.f)
.class public final synthetic Ljg/f;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/l;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;I)V
    .registers 3

    iput p2, p0, Ljg/f;->a:I

    iput-object p1, p0, Ljg/f;->b:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/String;Lcg/w;)V
    .registers 3

    const/16 p1, 0x8

    iput p1, p0, Ljg/f;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Ljg/f;->b:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 14

    iget v0, p0, Ljg/f;->a:I

    const/4 v1, 0x0

    const/4 v2, 0x0

    packed-switch v0, :pswitch_data_26c

    iget-object v0, p0, Ljg/f;->b:Ljava/lang/Object;

    check-cast v0, Lcg/w;

    check-cast p1, Lah/d1$a;

    sget-object v1, Lxa/k;->a:[Ljava/lang/String;

    const-wide v2, 0xb9900000000L

    invoke-static {v2, v3, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    iget-object v0, v0, Lcg/w;->c:Ljava/util/Map;

    const-wide v2, 0xb9c00000000L

    invoke-static {v2, v3, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Lvh/y0;->e(Ljava/lang/String;)Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_31
    iget-object v0, p0, Ljg/f;->b:Ljava/lang/Object;

    check-cast v0, Ltg/f;

    check-cast p1, Lorg/videolan/libvlc/LibVLC;

    iput-object p1, v0, Ltg/f;->h:Lorg/videolan/libvlc/LibVLC;

    iget-object p1, v0, Ltg/f;->i:Lorg/videolan/libvlc/MediaPlayer;

    if-nez p1, :cond_4e

    new-instance p1, Lorg/videolan/libvlc/MediaPlayer;

    iget-object v1, v0, Ltg/f;->h:Lorg/videolan/libvlc/LibVLC;

    invoke-direct {p1, v1}, Lorg/videolan/libvlc/MediaPlayer;-><init>(Lorg/videolan/libvlc/interfaces/ILibVLC;)V

    new-instance v1, Lc5/v;

    invoke-direct {v1, v0}, Lc5/v;-><init>(Ljava/lang/Object;)V

    invoke-virtual {p1, v1}, Lorg/videolan/libvlc/MediaPlayer;->setEventListener(Lorg/videolan/libvlc/MediaPlayer$EventListener;)V

    iput-object p1, v0, Ltg/f;->i:Lorg/videolan/libvlc/MediaPlayer;

    :cond_4e
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_51
    iget-object v0, p0, Ljg/f;->b:Ljava/lang/Object;

    check-cast v0, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;

    check-cast p1, Lkg/e3;

    iget-object v3, v0, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;->j:Lnh/u;

    if-nez v3, :cond_5c

    move-object v3, v2

    :cond_5c
    iget-object v3, v3, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    invoke-virtual {v3, v1}, Lstudio/scillarium/ottnavigator/PlayerActivity;->w(Z)V

    iget-object v0, v0, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;->j:Lnh/u;

    if-nez v0, :cond_66

    goto :goto_67

    :cond_66
    move-object v2, v0

    :goto_67
    invoke-virtual {v2, p1}, Lnh/u;->j(Lkg/e3;)Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    :pswitch_70
    iget-object v0, p0, Ljg/f;->b:Ljava/lang/Object;

    check-cast v0, Lng/e;

    check-cast p1, Lsh/h$c;

    invoke-virtual {v0}, Lng/e;->q()Lah/m1;

    move-result-object v0

    iget-object v0, v0, Lah/m1;->g:Ljava/lang/Boolean;

    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {v0, v1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    invoke-virtual {p1, v0}, Lsh/h$c;->a(Z)V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_88
    iget-object v0, p0, Ljg/f;->b:Ljava/lang/Object;

    check-cast v0, Ljava/util/ArrayList;

    check-cast p1, Lng/e;

    invoke-virtual {p1}, Lng/e;->q()Lah/m1;

    move-result-object v1

    iget-object v1, v1, Lah/m1;->j:Ljava/lang/Boolean;

    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {v1, v2}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_9f

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_9f
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_a2
    iget-object v0, p0, Ljg/f;->b:Ljava/lang/Object;

    check-cast v0, Lpc/l;

    check-cast p1, Ljava/io/OutputStream;

    sget-object v1, Loe/g;->b:Loe/g$b;

    new-instance v2, Lorg/msgpack/core/buffer/OutputStreamBufferOutput;

    iget v3, v1, Loe/g$b;->c:I

    invoke-direct {v2, p1, v3}, Lorg/msgpack/core/buffer/OutputStreamBufferOutput;-><init>(Ljava/io/OutputStream;I)V

    new-instance p1, Loe/i;

    invoke-direct {p1, v2, v1}, Loe/i;-><init>(Lorg/msgpack/core/buffer/MessageBufferOutput;Loe/g$b;)V

    :try_start_b6
    new-instance v1, Lag/n;

    invoke-direct {v1, p1}, Lag/n;-><init>(Loe/i;)V

    invoke-interface {v0, v1}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcc/r;->a:Lcc/r;
    :try_end_c0
    .catchall {:try_start_b6 .. :try_end_c0} :catchall_c6

    invoke-virtual {p1}, Loe/i;->close()V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :catchall_c6
    move-exception v0

    move-object v1, v0

    :try_start_c8
    throw v1
    :try_end_c9
    .catchall {:try_start_c8 .. :try_end_c9} :catchall_c9

    :catchall_c9
    move-exception v0

    invoke-static {p1, v1}, Ljd/a;->c(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v0

    :pswitch_ce
    iget-object v0, p0, Ljg/f;->b:Ljava/lang/Object;

    check-cast v0, Lstudio/scillarium/ottnavigator/f;

    check-cast p1, Lah/d1$a;

    iget-object v0, v0, Lstudio/scillarium/ottnavigator/f;->a:Lstudio/scillarium/ottnavigator/VodPlayActivity;

    invoke-interface {p1, v0}, Lah/d1$a;->b(Landroid/app/Activity;)V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_dc
    iget-object v0, p0, Ljg/f;->b:Ljava/lang/Object;

    check-cast v0, Lstudio/scillarium/ottnavigator/c;

    check-cast p1, Landroid/app/Activity;

    sget-object p1, Lstudio/scillarium/ottnavigator/c;->o0:Lcc/j;

    invoke-virtual {v0}, Lstudio/scillarium/ottnavigator/c;->W()V

    const-string p1, "menu"

    const-string v1, "tv_guide"

    invoke-static {p1, v1}, Log/b0;->k(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v2, v2}, Lstudio/scillarium/ottnavigator/c;->f0(Lng/c;Lng/e;)V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_f4
    iget-object v0, p0, Ljg/f;->b:Ljava/lang/Object;

    check-cast v0, Lstudio/scillarium/ottnavigator/b;

    check-cast p1, Landroid/app/Activity;

    sget-object v3, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    const-wide v3, 0x192f00000000L

    sget-object v5, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v3, v4, v5}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    iget-boolean v3, v0, Lstudio/scillarium/ottnavigator/b;->b:Z

    if-nez v3, :cond_23e

    const/4 v3, 0x1

    iput-boolean v3, v0, Lstudio/scillarium/ottnavigator/b;->b:Z

    new-instance v3, Lokhttp3/OkHttpClient$Builder;

    invoke-direct {v3}, Lokhttp3/OkHttpClient$Builder;-><init>()V

    new-instance v4, Ljg/g;

    invoke-direct {v4}, Ljava/lang/Object;-><init>()V

    invoke-virtual {v3, v4}, Lokhttp3/OkHttpClient$Builder;->addInterceptor(Lokhttp3/Interceptor;)Lokhttp3/OkHttpClient$Builder;

    move-result-object v3

    sget-object v4, Lbg/f;->i:Ljava/net/Proxy;

    if-eqz v4, :cond_122

    invoke-virtual {v3, v4}, Lokhttp3/OkHttpClient$Builder;->proxy(Ljava/net/Proxy;)Lokhttp3/OkHttpClient$Builder;

    :cond_122
    invoke-virtual {v3}, Lokhttp3/OkHttpClient$Builder;->build()Lokhttp3/OkHttpClient;

    move-result-object v3

    new-instance v4, Ly2/d$a;

    invoke-direct {v4, v0}, Ly2/d$a;-><init>(Landroid/content/Context;)V

    new-instance v5, Lcc/b;

    invoke-direct {v5, v3}, Lcc/b;-><init>(Lokhttp3/OkHttpClient;)V

    iput-object v5, v4, Ly2/d$a;->e:Lcc/b;

    sget-object v3, Lzc/r0;->b:Lgd/b;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v3, Lgd/j;->a:Lgd/j;

    const/16 v5, 0x14

    invoke-virtual {v3, v5}, Lgd/j;->S(I)Lzc/y;

    move-result-object v6

    iget-object v7, v4, Ly2/d$a;->b:Lh3/b;

    const/16 v8, 0x7ffd

    invoke-static {v7, v6, v2, v2, v8}, Lh3/b;->a(Lh3/b;Lzc/y;Lzc/y;Llh/y;I)Lh3/b;

    move-result-object v6

    iput-object v6, v4, Ly2/d$a;->b:Lh3/b;

    invoke-virtual {v3, v5}, Lgd/j;->S(I)Lzc/y;

    move-result-object v3

    iget-object v5, v4, Ly2/d$a;->b:Lh3/b;

    const/16 v6, 0x7ffb

    invoke-static {v5, v2, v3, v2, v6}, Lh3/b;->a(Lh3/b;Lzc/y;Lzc/y;Llh/y;I)Lh3/b;

    move-result-object v3

    iput-object v3, v4, Ly2/d$a;->b:Lh3/b;

    new-instance v3, Ly2/b$a;

    invoke-direct {v3}, Ly2/b$a;-><init>()V

    new-instance v5, Lz2/v$a;

    invoke-direct {v5, v1}, Lz2/v$a;-><init>(I)V

    iget-object v6, v3, Ly2/b$a;->e:Ljava/util/ArrayList;

    invoke-virtual {v6, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    sget v5, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v6, 0x1c

    if-lt v5, v6, :cond_177

    new-instance v5, Lz2/p$a;

    invoke-direct {v5}, Ljava/lang/Object;-><init>()V

    iget-object v6, v3, Ly2/b$a;->e:Ljava/util/ArrayList;

    invoke-virtual {v6, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_181

    :cond_177
    new-instance v5, Lz2/o$a;

    invoke-direct {v5}, Ljava/lang/Object;-><init>()V

    iget-object v6, v3, Ly2/b$a;->e:Ljava/util/ArrayList;

    invoke-virtual {v6, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :goto_181
    new-instance v5, Lhh/h;

    invoke-direct {v5}, Ljava/lang/Object;-><init>()V

    iget-object v6, v3, Ly2/b$a;->a:Ljava/util/ArrayList;

    invoke-virtual {v6, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance v5, Llh/a0;

    invoke-direct {v5}, Ljava/lang/Object;-><init>()V

    iget-object v6, v3, Ly2/b$a;->a:Ljava/util/ArrayList;

    invoke-virtual {v6, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v3}, Ly2/b$a;->c()Ly2/b;

    move-result-object v3

    iput-object v3, v4, Ly2/d$a;->f:Ly2/b;

    new-instance v3, Lah/c1;

    const/4 v5, 0x2

    invoke-direct {v3, v0, v5}, Lah/c1;-><init>(Ljava/lang/Object;I)V

    new-instance v6, Lcc/n;

    invoke-direct {v6, v3}, Lcc/n;-><init>(Lpc/a;)V

    iput-object v6, v4, Ly2/d$a;->c:Lcc/n;

    new-instance v3, Lah/d0;

    const/4 v6, 0x3

    invoke-direct {v3, v0, v6}, Lah/d0;-><init>(Ljava/lang/Object;I)V

    new-instance v6, Lcc/n;

    invoke-direct {v6, v3}, Lcc/n;-><init>(Lpc/a;)V

    iput-object v6, v4, Ly2/d$a;->d:Lcc/n;

    iget-object v3, v4, Ly2/d$a;->g:Lm3/o;

    iget-boolean v7, v3, Lm3/o;->a:Z

    iget-boolean v8, v3, Lm3/o;->b:Z

    iget v10, v3, Lm3/o;->d:I

    iget-object v11, v3, Lm3/o;->e:Lz2/i;

    new-instance v6, Lm3/o;

    const/4 v9, 0x0

    invoke-direct/range {v6 .. v11}, Lm3/o;-><init>(ZZZILz2/i;)V

    iput-object v6, v4, Ly2/d$a;->g:Lm3/o;

    new-instance v3, Llh/y;

    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    iget-object v6, v4, Ly2/d$a;->b:Lh3/b;

    const/16 v7, 0x7fef

    invoke-static {v6, v2, v2, v3, v7}, Lh3/b;->a(Lh3/b;Lzc/y;Lzc/y;Llh/y;I)Lh3/b;

    move-result-object v2

    iput-object v2, v4, Ly2/d$a;->b:Lh3/b;

    invoke-virtual {v4}, Ly2/d$a;->a()Ly2/f;

    move-result-object v2

    const-class v3, Ly2/a;

    monitor-enter v3

    :try_start_1dd
    sput-object v2, Ly2/a;->b:Ly2/d;
    :try_end_1df
    .catchall {:try_start_1dd .. :try_end_1df} :catchall_23a

    monitor-exit v3

    sget-object v2, Lah/e2;->a:Lah/e2;

    new-instance v7, Lag/e0;

    invoke-direct {v7, v0}, Lag/e0;-><init>(Lstudio/scillarium/ottnavigator/b;)V

    new-instance v9, Lah/l5;

    invoke-direct {v9, v0, v5}, Lah/l5;-><init>(Ljava/lang/Object;I)V

    new-instance v10, Lah/a1;

    invoke-direct {v10, v0, v5}, Lah/a1;-><init>(Ljava/lang/Object;I)V

    sget-object v8, Lah/e2;->j:Ljava/util/concurrent/ScheduledThreadPoolExecutor;

    if-nez v8, :cond_1f9

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    goto :goto_20c

    :cond_1f9
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v8}, Lah/e2;->a(Ljava/util/concurrent/ScheduledThreadPoolExecutor;)V

    new-instance v6, Lah/y1;

    const/4 v11, 0x0

    invoke-direct/range {v6 .. v11}, Lah/y1;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    const-wide/16 v2, 0xa

    sget-object v4, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v8, v6, v2, v3, v4}, Ljava/util/concurrent/ScheduledThreadPoolExecutor;->schedule(Ljava/lang/Runnable;JLjava/util/concurrent/TimeUnit;)Ljava/util/concurrent/ScheduledFuture;

    :goto_20c
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    const-class v2, Lstudio/scillarium/ottnavigator/MainActivity;

    invoke-virtual {p1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_21a

    const/4 v1, -0x1

    goto :goto_237

    :cond_21a
    const-class v2, Lstudio/scillarium/ottnavigator/PlayerActivity;

    invoke-virtual {p1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_224

    const/4 v1, -0x2

    goto :goto_237

    :cond_224
    const-class v2, Lstudio/scillarium/ottnavigator/StudioActivity;

    invoke-virtual {p1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_22e

    const/4 v1, -0x3

    goto :goto_237

    :cond_22e
    const-class v2, Lstudio/scillarium/ottnavigator/VodPlayActivity;

    invoke-virtual {p1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_237

    const/4 v1, -0x4

    :cond_237
    :goto_237
    iput v1, v0, Lstudio/scillarium/ottnavigator/b;->f:I

    goto :goto_268

    :catchall_23a
    move-exception v0

    move-object p1, v0

    :try_start_23c
    monitor-exit v3
    :try_end_23d
    .catchall {:try_start_23c .. :try_end_23d} :catchall_23a

    throw p1

    :cond_23e
    iget-boolean p1, v0, Lstudio/scillarium/ottnavigator/b;->c:Z

    if-nez p1, :cond_252

    sget-object p1, Lah/e2;->a:Lah/e2;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object p1, Lah/e2;->j:Ljava/util/concurrent/ScheduledThreadPoolExecutor;

    if-eqz p1, :cond_252

    invoke-interface {p1}, Ljava/util/concurrent/ExecutorService;->isShutdown()Z

    move-result p1

    if-nez p1, :cond_252

    goto :goto_268

    :cond_252
    iput-boolean v1, v0, Lstudio/scillarium/ottnavigator/b;->c:Z

    sget-object p1, Lah/e2;->a:Lah/e2;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lah/e2;->c()Ljava/util/concurrent/ScheduledThreadPoolExecutor;

    move-result-object v0

    invoke-static {v0}, Lah/e2;->a(Ljava/util/concurrent/ScheduledThreadPoolExecutor;)V

    new-instance v0, Lah/x1;

    invoke-direct {v0, v1}, Lah/x1;-><init>(I)V

    invoke-static {p1, v0}, Lah/e2;->f(Lah/e2;Lpc/a;)V

    :goto_268
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    nop

    :pswitch_data_26c
    .packed-switch 0x0
        :pswitch_f4
        :pswitch_dc
        :pswitch_ce
        :pswitch_a2
        :pswitch_88
        :pswitch_70
        :pswitch_51
        :pswitch_31
    .end packed-switch
.end method
