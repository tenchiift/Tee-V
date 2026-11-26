###### Class mf.n (mf.n)
.class public final Lmf/n;
.super Ljava/lang/Object;


# instance fields
.field public volatile a:Landroid/os/ConditionVariable;


# virtual methods
.method public final a(Lze/h;Ljava/util/List;Lqf/b;)V
    .registers 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lze/h;",
            "Ljava/util/List<",
            "Lqf/a;",
            ">;",
            "Lqf/b;",
            ")V"
        }
    .end annotation

    sget-object v0, Ltf/c;->a:Ltf/c;

    sget-object v0, Lze/i;->a:Lze/i;

    invoke-static {}, Lze/i;->a()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_b

    return-void

    :cond_b
    invoke-static {}, Lze/i;->b()Lef/a;

    move-result-object v1

    invoke-virtual {v1}, Lef/a;->d()Ljava/util/Collection;

    move-result-object v5

    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    const-string v2, "buildUuid"

    iget-object v3, p1, Lze/h;->e:Ljava/lang/String;

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "deviceId"

    iget-object p1, p1, Lze/h;->h:Ljava/lang/String;

    invoke-virtual {v1, v2, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    check-cast p2, Ljava/lang/Iterable;

    invoke-static {p2}, Lag/h0;->D(Ljava/lang/Iterable;)Lorg/json/JSONArray;

    move-result-object p1

    const-string p2, "sessions"

    invoke-virtual {v1, p2, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-interface {v5}, Ljava/util/Collection;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_6f

    new-instance p1, Lorg/json/JSONArray;

    invoke-direct {p1}, Lorg/json/JSONArray;-><init>()V

    invoke-interface {v5}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_40
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_6a

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lef/b;

    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    const-string v4, "event"

    iget-object v6, v2, Lef/b;->a:Ljava/lang/String;

    invoke-virtual {v3, v4, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v4, "reason"

    iget-object v6, v2, Lef/b;->b:Ljava/lang/String;

    invoke-virtual {v3, v4, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v4, "count"

    iget v2, v2, Lef/b;->c:I

    invoke-virtual {v3, v4, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    invoke-virtual {p1, v3}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_40

    :cond_6a
    const-string p2, "drops"

    invoke-virtual {v1, p2, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_6f
    sget-object p1, Lze/i;->a:Lze/i;

    invoke-static {}, Lze/i;->c()Ljava/util/Map;

    move-result-object p1

    sget-object p2, Lze/b;->a:Ljb/a;

    invoke-interface {p1, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    instance-of p2, p1, Lze/a;

    if-eqz p2, :cond_82

    check-cast p1, Lze/a;

    goto :goto_83

    :cond_82
    const/4 p1, 0x0

    :goto_83
    if-nez p1, :cond_8d

    new-instance p1, Lze/a$a;

    invoke-direct {p1}, Lze/a$a;-><init>()V

    invoke-virtual {p1}, Lze/a$a;->a()Lze/a;

    :cond_8d
    const-string p1, "https://sdk-api.apptracer.ru"

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    invoke-virtual {p1}, Landroid/net/Uri;->buildUpon()Landroid/net/Uri$Builder;

    move-result-object p1

    const-string p2, "api/crash/trackSession"

    invoke-virtual {p1, p2}, Landroid/net/Uri$Builder;->appendEncodedPath(Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object p1

    const-string p2, "crashToken"

    invoke-virtual {p1, p2, v0}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/net/Uri$Builder;->toString()Ljava/lang/String;

    move-result-object p1

    new-instance v3, Lff/h;

    const-string p2, "application/json; charset=utf-8"

    invoke-virtual {v1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p2, v0}, Lff/i$a;->a(Ljava/lang/String;Ljava/lang/String;)Lff/a;

    move-result-object p2

    invoke-direct {v3, p1, p2}, Lff/h;-><init>(Ljava/lang/String;Lff/i;)V

    new-instance v6, Landroid/os/ConditionVariable;

    invoke-direct {v6}, Landroid/os/ConditionVariable;-><init>()V

    iput-object v6, p0, Lmf/n;->a:Landroid/os/ConditionVariable;

    new-instance v2, Lmf/m;

    move-object v4, p0

    move-object v7, p3

    invoke-direct/range {v2 .. v7}, Lmf/m;-><init>(Lff/h;Lmf/n;Ljava/util/Collection;Landroid/os/ConditionVariable;Lqf/b;)V

    invoke-static {v2}, Ltf/h;->b(Ljava/lang/Runnable;)V

    return-void
.end method

###### Class mf.m (mf.m)
.class public final synthetic Lmf/m;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Lff/h;

.field public final synthetic b:Ljava/util/Collection;

.field public final synthetic c:Landroid/os/ConditionVariable;

.field public final synthetic d:Lqf/b;


# direct methods
.method public synthetic constructor <init>(Lff/h;Lmf/n;Ljava/util/Collection;Landroid/os/ConditionVariable;Lqf/b;)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmf/m;->a:Lff/h;

    iput-object p3, p0, Lmf/m;->b:Ljava/util/Collection;

    iput-object p4, p0, Lmf/m;->c:Landroid/os/ConditionVariable;

    iput-object p5, p0, Lmf/m;->d:Lqf/b;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 12

    iget-object v0, p0, Lmf/m;->a:Lff/h;

    iget-object v1, p0, Lmf/m;->b:Ljava/util/Collection;

    iget-object v2, p0, Lmf/m;->c:Landroid/os/ConditionVariable;

    iget-object v3, p0, Lmf/m;->d:Lqf/b;

    const-string v4, "HTTP "

    :try_start_a
    sget-object v5, Lze/i;->a:Lze/i;

    sget-object v5, Lze/i;->h:Lcc/n;

    invoke-virtual {v5}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lff/b;

    invoke-interface {v5, v0}, Lff/b;->a(Lff/h;)Lff/j;

    move-result-object v0
    :try_end_18
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_18} :catch_78
    .catchall {:try_start_a .. :try_end_18} :catchall_76

    :try_start_18
    iget v5, v0, Lff/j;->a:I

    iget-object v6, v0, Lff/j;->c:Lff/a;

    iget-object v6, v6, Lff/a;->b:[B

    const/4 v7, 0x0

    if-eqz v6, :cond_29

    new-instance v8, Ljava/lang/String;

    sget-object v9, Lxc/a;->b:Ljava/nio/charset/Charset;

    invoke-direct {v8, v6, v9}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    goto :goto_2a

    :cond_29
    move-object v8, v7

    :goto_2a
    const-string v6, "CRASH_FREE"

    if-nez v8, :cond_31

    sget-object v6, Ltf/c;->a:Ltf/c;

    goto :goto_47

    :cond_31
    const-string v9, "{"

    const/4 v10, 0x0

    invoke-static {v8, v9, v10}, Lxc/l;->w(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v9
    :try_end_38
    .catchall {:try_start_18 .. :try_end_38} :catchall_65

    if-eqz v9, :cond_45

    :try_start_3a
    new-instance v9, Lorg/json/JSONObject;

    invoke-direct {v9, v8}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_3f
    .catch Lorg/json/JSONException; {:try_start_3a .. :try_end_3f} :catch_43
    .catchall {:try_start_3a .. :try_end_3f} :catchall_65

    :try_start_3f
    invoke-static {v9, v6, v7}, Lsf/a;->a(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_47

    :catch_43
    nop

    goto :goto_47

    :cond_45
    sget-object v6, Ltf/c;->a:Ltf/c;

    :goto_47
    const/16 v6, 0xc8

    if-eq v5, v6, :cond_67

    const-string v3, "Tracer"

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, ", "

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_6c

    :catchall_65
    move-exception v3

    goto :goto_70

    :cond_67
    invoke-virtual {v3}, Lqf/b;->a()V

    sget-object v0, Lcc/r;->a:Lcc/r;
    :try_end_6c
    .catchall {:try_start_3f .. :try_end_6c} :catchall_65

    :goto_6c
    invoke-virtual {v2}, Landroid/os/ConditionVariable;->open()V

    return-void

    :goto_70
    :try_start_70
    throw v3
    :try_end_71
    .catchall {:try_start_70 .. :try_end_71} :catchall_71

    :catchall_71
    move-exception v4

    :try_start_72
    invoke-static {v0, v3}, Ljd/a;->c(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v4
    :try_end_76
    .catch Ljava/lang/Exception; {:try_start_72 .. :try_end_76} :catch_78
    .catchall {:try_start_72 .. :try_end_76} :catchall_76

    :catchall_76
    move-exception v0

    goto :goto_85

    :catch_78
    :try_start_78
    sget-object v0, Lze/i;->a:Lze/i;

    invoke-static {}, Lze/i;->b()Lef/a;

    move-result-object v0

    invoke-virtual {v0, v1}, Lef/a;->a(Ljava/util/Collection;)V
    :try_end_81
    .catchall {:try_start_78 .. :try_end_81} :catchall_76

    invoke-virtual {v2}, Landroid/os/ConditionVariable;->open()V

    return-void

    :goto_85
    invoke-virtual {v2}, Landroid/os/ConditionVariable;->open()V

    throw v0
.end method
