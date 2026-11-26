###### Class com.applovin.impl.sdk.z (com.applovin.impl.sdk.z)
.class public final synthetic Lcom/applovin/impl/sdk/z;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;I)V
    .registers 3

    iput p2, p0, Lcom/applovin/impl/sdk/z;->a:I

    iput-object p1, p0, Lcom/applovin/impl/sdk/z;->b:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 11

    iget v0, p0, Lcom/applovin/impl/sdk/z;->a:I

    iget-object v1, p0, Lcom/applovin/impl/sdk/z;->b:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_13e

    check-cast v1, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;

    sget v0, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->a1:I

    invoke-virtual {v1}, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->w0()V

    return-void

    :pswitch_f
    check-cast v1, Landroid/content/Context;

    sget-object v0, Ltf/c;->a:Ltf/c;

    sget-object v0, Lnf/d;->a:Lnf/d;

    const-string v0, "HEAP_DUMP_"

    sput-object v1, Lnf/d;->c:Landroid/content/Context;

    invoke-static {v1}, Ltf/e;->a(Landroid/content/Context;)Ljava/io/File;

    move-result-object v1

    sget-object v2, Lze/i;->a:Lze/i;

    invoke-static {}, Lze/i;->c()Ljava/util/Map;

    move-result-object v2

    sget-object v3, Lnf/a;->a:Ljb/a;

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    const-string v2, "dump-tmp.hprof"

    invoke-static {v1, v2}, Lnc/d;->B(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v2

    invoke-static {v2}, Lnf/d;->a(Ljava/io/File;)V

    const-string v2, "dump-tmp-meta.json"

    invoke-static {v1, v2}, Lnc/d;->B(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v1

    invoke-static {v1}, Lnf/d;->a(Ljava/io/File;)V

    new-instance v1, Lnf/c;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    invoke-static {v1}, Ltf/j;->a(Ljava/lang/Thread$UncaughtExceptionHandler;)V

    const-string v1, "Dump from different buildUuid. Current "

    sget-object v2, Lnf/d;->c:Landroid/content/Context;

    if-nez v2, :cond_4a

    goto/16 :goto_130

    :cond_4a
    invoke-static {v2}, Ltf/e;->a(Landroid/content/Context;)Ljava/io/File;

    move-result-object v3

    const-string v4, "dump.hprof"

    invoke-static {v3, v4}, Lnc/d;->B(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v4

    const-string v5, "dump-meta.json"

    invoke-static {v3, v5}, Lnc/d;->B(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v3

    invoke-virtual {v4}, Ljava/io/File;->exists()Z

    move-result v5

    if-nez v5, :cond_68

    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v5

    if-nez v5, :cond_68

    goto/16 :goto_130

    :cond_68
    :try_start_68
    invoke-static {v3}, Lnc/d;->A(Ljava/io/File;)Ljava/lang/String;

    move-result-object v5
    :try_end_6c
    .catch Ljava/lang/Exception; {:try_start_68 .. :try_end_6c} :catch_12a

    :try_start_6c
    new-instance v6, Lorg/json/JSONObject;

    invoke-direct {v6, v5}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v5, "buildUuid"

    invoke-virtual {v6, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lxc/n;->J(Ljava/lang/CharSequence;)Z

    move-result v7

    const/4 v8, 0x0

    if-nez v7, :cond_7f

    goto :goto_80

    :cond_7f
    move-object v5, v8

    :goto_80
    const-string v7, "tag"

    invoke-virtual {v6, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lxc/n;->J(Ljava/lang/CharSequence;)Z

    move-result v7
    :try_end_8a
    .catch Ljava/lang/Exception; {:try_start_6c .. :try_end_8a} :catch_123

    if-nez v7, :cond_8d

    goto :goto_8e

    :cond_8d
    move-object v6, v8

    :goto_8e
    :try_start_8e
    invoke-static {v3}, Lgf/a;->a(Ljava/io/File;)V

    sget-object v7, Lze/i;->c:Lze/k;

    if-eqz v7, :cond_96

    move-object v8, v7

    :cond_96
    iget-object v7, v8, Lze/k;->d:Ljava/lang/String;

    invoke-static {v5, v7}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_105

    const-string v1, ".bin"

    invoke-static {v2}, Ltf/e;->a(Landroid/content/Context;)Ljava/io/File;

    move-result-object v5

    invoke-static {v5}, Lgf/a;->b(Ljava/io/File;)V

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    invoke-virtual {v7, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v0}, Lnc/d;->B(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    invoke-static {v4, v0}, Lgf/a;->c(Ljava/io/File;Ljava/io/File;)V

    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    const-string v5, "param_dump_path"

    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v5, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v0, "param_tag"

    invoke-virtual {v1, v0, v6}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Landroidx/work/b;

    invoke-direct {v0, v1}, Landroidx/work/b;-><init>(Ljava/util/HashMap;)V

    invoke-static {v0}, Landroidx/work/b;->d(Landroidx/work/b;)[B

    new-instance v1, Lk2/m$a;

    const-class v5, Lru/ok/tracer/heap/dumps/exceptions/ShrinkDumpWorker;

    invoke-direct {v1, v5}, Lk2/m$a;-><init>(Ljava/lang/Class;)V

    iget-object v5, v1, Lk2/r$a;->b:Lt2/p;

    iput-object v0, v5, Lt2/p;->e:Landroidx/work/b;

    invoke-virtual {v1}, Lk2/r$a;->a()Lk2/m;

    move-result-object v0

    sget-object v1, Ltf/h;->a:Lcc/n;

    new-instance v1, Lcom/applovin/adview/a;

    const/4 v5, 0x5

    invoke-direct {v1, v5, v2, v0}, Lcom/applovin/adview/a;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v0, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v2, Landroidx/mediarouter/media/c0;

    invoke-direct {v2, v1, v5}, Landroidx/mediarouter/media/c0;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_130

    :cond_105
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " != "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/IllegalStateException;

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :catch_123
    move-exception v0

    new-instance v1, Ljava/lang/IllegalArgumentException;

    invoke-direct {v1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/Throwable;)V

    throw v1
    :try_end_12a
    .catch Ljava/lang/Exception; {:try_start_8e .. :try_end_12a} :catch_12a

    :catch_12a
    invoke-static {v4}, Lnf/d;->a(Ljava/io/File;)V

    invoke-static {v3}, Lnf/d;->a(Ljava/io/File;)V

    :goto_130
    return-void

    :pswitch_131
    check-cast v1, Lcom/unity3d/services/ads/operation/load/LoadOperationState;

    invoke-static {v1}, Lcom/unity3d/services/ads/operation/load/LoadOperationState;->a(Lcom/unity3d/services/ads/operation/load/LoadOperationState;)V

    return-void

    :pswitch_137
    check-cast v1, Lcom/applovin/impl/sdk/l;

    invoke-static {v1}, Lcom/applovin/impl/sdk/l;->i(Lcom/applovin/impl/sdk/l;)V

    return-void

    nop

    :pswitch_data_13e
    .packed-switch 0x0
        :pswitch_137
        :pswitch_131
        :pswitch_f
    .end packed-switch
.end method
