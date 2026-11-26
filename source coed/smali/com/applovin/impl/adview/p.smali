###### Class com.applovin.impl.adview.p (com.applovin.impl.adview.p)
.class public final synthetic Lcom/applovin/impl/adview/p;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;I)V
    .registers 3

    iput p2, p0, Lcom/applovin/impl/adview/p;->a:I

    iput-object p1, p0, Lcom/applovin/impl/adview/p;->b:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 7

    iget v0, p0, Lcom/applovin/impl/adview/p;->a:I

    const/4 v1, 0x0

    packed-switch v0, :pswitch_data_100

    iget-object v0, p0, Lcom/applovin/impl/adview/p;->b:Ljava/lang/Object;

    check-cast v0, Landroid/content/Context;

    new-instance v2, Lt1/e;

    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    sget-object v3, Landroidx/profileinstaller/c;->a:Landroidx/profileinstaller/c$a;

    invoke-static {v0, v2, v3, v1}, Landroidx/profileinstaller/c;->b(Landroid/content/Context;Ljava/util/concurrent/Executor;Landroidx/profileinstaller/c$c;Z)V

    return-void

    :pswitch_15
    iget-object v0, p0, Lcom/applovin/impl/adview/p;->b:Ljava/lang/Object;

    check-cast v0, Lcom/google/android/exoplayer2/source/smoothstreaming/SsMediaSource;

    invoke-virtual {v0}, Lcom/google/android/exoplayer2/source/smoothstreaming/SsMediaSource;->w()V

    return-void

    :pswitch_1d
    iget-object v0, p0, Lcom/applovin/impl/adview/p;->b:Ljava/lang/Object;

    check-cast v0, Landroidx/emoji2/text/g$b;

    const-string v2, "fetchFonts result is not OK. ("

    iget-object v3, v0, Landroidx/emoji2/text/g$b;->d:Ljava/lang/Object;

    monitor-enter v3

    :try_start_26
    iget-object v4, v0, Landroidx/emoji2/text/g$b;->h:Landroidx/emoji2/text/d$i;

    if-nez v4, :cond_30

    monitor-exit v3

    goto/16 :goto_e2

    :catchall_2d
    move-exception v0

    goto/16 :goto_e5

    :cond_30
    monitor-exit v3
    :try_end_31
    .catchall {:try_start_26 .. :try_end_31} :catchall_2d

    :try_start_31
    invoke-virtual {v0}, Landroidx/emoji2/text/g$b;->d()Lq0/j;

    move-result-object v3

    iget v4, v3, Lq0/j;->f:I

    const/4 v5, 0x2

    if-ne v4, v5, :cond_45

    iget-object v5, v0, Landroidx/emoji2/text/g$b;->d:Ljava/lang/Object;

    monitor-enter v5
    :try_end_3d
    .catchall {:try_start_31 .. :try_end_3d} :catchall_42

    :try_start_3d
    monitor-exit v5

    goto :goto_45

    :catchall_3f
    move-exception v1

    monitor-exit v5
    :try_end_41
    .catchall {:try_start_3d .. :try_end_41} :catchall_3f

    :try_start_41
    throw v1
    :try_end_42
    .catchall {:try_start_41 .. :try_end_42} :catchall_42

    :catchall_42
    move-exception v1

    goto/16 :goto_d1

    :cond_45
    :goto_45
    if-nez v4, :cond_ba

    :try_start_47
    const-string v2, "EmojiCompat.FontRequestEmojiCompatConfig.buildTypeface"

    sget-object v4, Lp0/j;->b:Ljava/lang/reflect/Method;

    invoke-static {v2}, Landroid/os/Trace;->beginSection(Ljava/lang/String;)V

    iget-object v2, v0, Landroidx/emoji2/text/g$b;->c:Landroidx/emoji2/text/g$a;

    iget-object v4, v0, Landroidx/emoji2/text/g$b;->a:Landroid/content/Context;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v2, 0x1

    new-array v2, v2, [Lq0/j;

    aput-object v3, v2, v1

    sget-object v5, Ll0/f;->a:Ll0/m;

    const-string v5, "TypefaceCompat.createFromFontInfo"

    invoke-static {v5}, Lc2/a;->a(Ljava/lang/String;)V
    :try_end_61
    .catchall {:try_start_47 .. :try_end_61} :catchall_ad

    :try_start_61
    sget-object v5, Ll0/f;->a:Ll0/m;

    invoke-virtual {v5, v4, v2, v1}, Ll0/m;->b(Landroid/content/Context;[Lq0/j;I)Landroid/graphics/Typeface;

    move-result-object v1
    :try_end_67
    .catchall {:try_start_61 .. :try_end_67} :catchall_af

    :try_start_67
    invoke-static {}, Landroid/os/Trace;->endSection()V

    iget-object v2, v0, Landroidx/emoji2/text/g$b;->a:Landroid/content/Context;

    iget-object v3, v3, Lq0/j;->a:Landroid/net/Uri;

    invoke-static {v2, v3}, Ll0/n;->e(Landroid/content/Context;Landroid/net/Uri;)Ljava/nio/MappedByteBuffer;

    move-result-object v2
    :try_end_72
    .catchall {:try_start_67 .. :try_end_72} :catchall_ad

    if-eqz v2, :cond_a5

    if-eqz v1, :cond_a5

    :try_start_76
    const-string v3, "EmojiCompat.MetadataRepo.create"

    invoke-static {v3}, Landroid/os/Trace;->beginSection(Ljava/lang/String;)V

    new-instance v3, Landroidx/emoji2/text/h;

    invoke-static {v2}, Le1/f;->a(Ljava/nio/MappedByteBuffer;)Lf1/b;

    move-result-object v2

    invoke-direct {v3, v1, v2}, Landroidx/emoji2/text/h;-><init>(Landroid/graphics/Typeface;Lf1/b;)V
    :try_end_84
    .catchall {:try_start_76 .. :try_end_84} :catchall_9e

    :try_start_84
    invoke-static {}, Landroid/os/Trace;->endSection()V
    :try_end_87
    .catchall {:try_start_84 .. :try_end_87} :catchall_ad

    :try_start_87
    invoke-static {}, Landroid/os/Trace;->endSection()V

    iget-object v1, v0, Landroidx/emoji2/text/g$b;->d:Ljava/lang/Object;

    monitor-enter v1
    :try_end_8d
    .catchall {:try_start_87 .. :try_end_8d} :catchall_42

    :try_start_8d
    iget-object v2, v0, Landroidx/emoji2/text/g$b;->h:Landroidx/emoji2/text/d$i;

    if-eqz v2, :cond_97

    invoke-virtual {v2, v3}, Landroidx/emoji2/text/d$i;->b(Landroidx/emoji2/text/h;)V

    goto :goto_97

    :catchall_95
    move-exception v2

    goto :goto_9c

    :cond_97
    :goto_97
    monitor-exit v1
    :try_end_98
    .catchall {:try_start_8d .. :try_end_98} :catchall_95

    :try_start_98
    invoke-virtual {v0}, Landroidx/emoji2/text/g$b;->b()V
    :try_end_9b
    .catchall {:try_start_98 .. :try_end_9b} :catchall_42

    goto :goto_e2

    :goto_9c
    :try_start_9c
    monitor-exit v1
    :try_end_9d
    .catchall {:try_start_9c .. :try_end_9d} :catchall_95

    :try_start_9d
    throw v2
    :try_end_9e
    .catchall {:try_start_9d .. :try_end_9e} :catchall_42

    :catchall_9e
    move-exception v1

    :try_start_9f
    sget-object v2, Lp0/j;->b:Ljava/lang/reflect/Method;

    invoke-static {}, Landroid/os/Trace;->endSection()V

    throw v1

    :cond_a5
    new-instance v1, Ljava/lang/RuntimeException;

    const-string v2, "Unable to open file."

    invoke-direct {v1, v2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v1

    :catchall_ad
    move-exception v1

    goto :goto_b4

    :catchall_af
    move-exception v1

    invoke-static {}, Landroid/os/Trace;->endSection()V

    throw v1
    :try_end_b4
    .catchall {:try_start_9f .. :try_end_b4} :catchall_ad

    :goto_b4
    :try_start_b4
    sget-object v2, Lp0/j;->b:Ljava/lang/reflect/Method;

    invoke-static {}, Landroid/os/Trace;->endSection()V

    throw v1

    :cond_ba
    new-instance v1, Ljava/lang/RuntimeException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v1
    :try_end_d1
    .catchall {:try_start_b4 .. :try_end_d1} :catchall_42

    :goto_d1
    iget-object v2, v0, Landroidx/emoji2/text/g$b;->d:Ljava/lang/Object;

    monitor-enter v2

    :try_start_d4
    iget-object v3, v0, Landroidx/emoji2/text/g$b;->h:Landroidx/emoji2/text/d$i;

    if-eqz v3, :cond_de

    invoke-virtual {v3, v1}, Landroidx/emoji2/text/d$i;->a(Ljava/lang/Throwable;)V

    goto :goto_de

    :catchall_dc
    move-exception v0

    goto :goto_e3

    :cond_de
    :goto_de
    monitor-exit v2
    :try_end_df
    .catchall {:try_start_d4 .. :try_end_df} :catchall_dc

    invoke-virtual {v0}, Landroidx/emoji2/text/g$b;->b()V

    :goto_e2
    return-void

    :goto_e3
    :try_start_e3
    monitor-exit v2
    :try_end_e4
    .catchall {:try_start_e3 .. :try_end_e4} :catchall_dc

    throw v0

    :goto_e5
    :try_start_e5
    monitor-exit v3
    :try_end_e6
    .catchall {:try_start_e5 .. :try_end_e6} :catchall_2d

    throw v0

    :pswitch_e7
    iget-object v0, p0, Lcom/applovin/impl/adview/p;->b:Ljava/lang/Object;

    check-cast v0, Lcom/unity3d/ads/IUnityAdsTokenListener;

    invoke-static {v0}, Lcom/unity3d/ads/UnityAds;->f(Lcom/unity3d/ads/IUnityAdsTokenListener;)V

    return-void

    :pswitch_ef
    iget-object v0, p0, Lcom/applovin/impl/adview/p;->b:Ljava/lang/Object;

    check-cast v0, Lcom/applovin/impl/j0;

    invoke-static {v0}, Lcom/applovin/impl/j0;->m(Lcom/applovin/impl/j0;)V

    return-void

    :pswitch_f7
    iget-object v0, p0, Lcom/applovin/impl/adview/p;->b:Ljava/lang/Object;

    check-cast v0, Lcom/applovin/impl/adview/a;

    invoke-static {v0}, Lcom/applovin/impl/adview/a;->p(Lcom/applovin/impl/adview/a;)V

    return-void

    nop

    :pswitch_data_100
    .packed-switch 0x0
        :pswitch_f7
        :pswitch_ef
        :pswitch_e7
        :pswitch_1d
        :pswitch_15
    .end packed-switch
.end method
