###### Class oa.l (oa.l)
.class public final Loa/l;
.super Loa/b;


# instance fields
.field public final a:Loa/d;

.field public final b:Loa/c;

.field public final c:Ljava/util/ArrayList;

.field public d:Lwa/a;

.field public e:Lsa/a;

.field public f:Z

.field public g:Z

.field public final h:Ljava/lang/String;

.field public i:Z

.field public j:Z


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const-string v0, "^[a-zA-Z0-9 ]+$"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    return-void
.end method

.method public constructor <init>(Loa/c;Loa/d;)V
    .registers 9

    invoke-direct {p0}, Loa/b;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Loa/l;->c:Ljava/util/ArrayList;

    const/4 v0, 0x0

    iput-boolean v0, p0, Loa/l;->f:Z

    iput-boolean v0, p0, Loa/l;->g:Z

    iput-object p1, p0, Loa/l;->b:Loa/c;

    iput-object p2, p0, Loa/l;->a:Loa/d;

    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Loa/l;->h:Ljava/lang/String;

    new-instance v2, Lwa/a;

    const/4 v3, 0x0

    invoke-direct {v2, v3}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v2, p0, Loa/l;->d:Lwa/a;

    iget-object v2, p2, Loa/d;->g:Loa/e;

    sget-object v3, Loa/e;->b:Loa/e;

    const/4 v4, 0x1

    if-eq v2, v3, :cond_3f

    sget-object v3, Loa/e;->c:Loa/e;

    if-ne v2, v3, :cond_31

    goto :goto_3f

    :cond_31
    new-instance v2, Lsa/d;

    iget-object p2, p2, Loa/d;->d:Ljava/util/HashMap;

    invoke-static {p2}, Lj$/util/DesugarCollections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object p2

    invoke-direct {v2, v1, p2}, Lsa/d;-><init>(Ljava/lang/String;Ljava/util/Map;)V

    :goto_3c
    iput-object v2, p0, Loa/l;->e:Lsa/a;

    goto :goto_61

    :cond_3f
    :goto_3f
    new-instance v2, Lsa/b;

    iget-object p2, p2, Loa/d;->b:Landroid/webkit/WebView;

    invoke-direct {v2, v1}, Lsa/a;-><init>(Ljava/lang/String;)V

    if-eqz p2, :cond_59

    invoke-virtual {p2}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v1

    invoke-virtual {v1}, Landroid/webkit/WebSettings;->getJavaScriptEnabled()Z

    move-result v1

    if-nez v1, :cond_59

    invoke-virtual {p2}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v1

    invoke-virtual {v1, v4}, Landroid/webkit/WebSettings;->setJavaScriptEnabled(Z)V

    :cond_59
    new-instance v1, Lwa/b;

    invoke-direct {v1, p2}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v1, v2, Lsa/a;->b:Lwa/b;

    goto :goto_3c

    :goto_61
    iget-object p2, p0, Loa/l;->e:Lsa/a;

    invoke-virtual {p2}, Lsa/a;->g()V

    sget-object p2, Lqa/c;->c:Lqa/c;

    iget-object p2, p2, Lqa/c;->a:Ljava/util/ArrayList;

    invoke-virtual {p2, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object p2, p0, Loa/l;->e:Lsa/a;

    invoke-virtual {p2}, Lsa/a;->f()Landroid/webkit/WebView;

    move-result-object v1

    iget-object p2, p2, Lsa/a;->a:Ljava/lang/String;

    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    iget-object v3, p1, Loa/c;->a:Loa/i;

    const-string v5, "impressionOwner"

    invoke-static {v2, v5, v3}, Lta/a;->b(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    iget-object v3, p1, Loa/c;->b:Loa/i;

    const-string v5, "mediaEventsOwner"

    invoke-static {v2, v5, v3}, Lta/a;->b(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    iget-object v3, p1, Loa/c;->d:Loa/f;

    const-string v5, "creativeType"

    invoke-static {v2, v5, v3}, Lta/a;->b(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    iget-object v3, p1, Loa/c;->e:Loa/g;

    const-string v5, "impressionType"

    invoke-static {v2, v5, v3}, Lta/a;->b(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    iget-boolean p1, p1, Loa/c;->c:Z

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    const-string v3, "isolateVerificationScripts"

    invoke-static {v2, v3, p1}, Lta/a;->b(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const/4 p1, 0x2

    new-array p1, p1, [Ljava/lang/Object;

    aput-object v2, p1, v0

    aput-object p2, p1, v4

    const-string p2, "init"

    sget-object v0, Lqa/g;->a:Lqa/g;

    invoke-virtual {v0, v1, p2, p1}, Lqa/g;->a(Landroid/webkit/WebView;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method


# virtual methods
.method public final a()V
    .registers 8

    iget-boolean v0, p0, Loa/l;->g:Z

    if-eqz v0, :cond_5

    return-void

    :cond_5
    iget-object v0, p0, Loa/l;->d:Lwa/a;

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->clear()V

    iget-boolean v0, p0, Loa/l;->g:Z

    if-eqz v0, :cond_f

    goto :goto_14

    :cond_f
    iget-object v0, p0, Loa/l;->c:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    :goto_14
    const/4 v0, 0x1

    iput-boolean v0, p0, Loa/l;->g:Z

    iget-object v1, p0, Loa/l;->e:Lsa/a;

    invoke-virtual {v1}, Lsa/a;->f()Landroid/webkit/WebView;

    move-result-object v2

    iget-object v1, v1, Lsa/a;->a:Ljava/lang/String;

    new-array v3, v0, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object v1, v3, v4

    const-string v1, "finishSession"

    sget-object v5, Lqa/g;->a:Lqa/g;

    invoke-virtual {v5, v2, v1, v3}, Lqa/g;->a(Landroid/webkit/WebView;Ljava/lang/String;[Ljava/lang/Object;)V

    sget-object v1, Lqa/c;->c:Lqa/c;

    iget-object v2, v1, Lqa/c;->b:Ljava/util/ArrayList;

    iget-object v3, v1, Lqa/c;->b:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-lez v2, :cond_38

    goto :goto_39

    :cond_38
    const/4 v0, 0x0

    :goto_39
    iget-object v1, v1, Lqa/c;->a:Ljava/util/ArrayList;

    invoke-virtual {v1, p0}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    invoke-virtual {v3, p0}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    const/4 v1, 0x0

    if-eqz v0, :cond_83

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lez v0, :cond_4b

    goto :goto_83

    :cond_4b
    invoke-static {}, Lqa/h;->b()Lqa/h;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v2, Lua/a;->h:Lua/a;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v3, Lua/a;->j:Landroid/os/Handler;

    if-eqz v3, :cond_62

    sget-object v5, Lua/a;->l:Lua/a$d;

    invoke-virtual {v3, v5}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    sput-object v1, Lua/a;->j:Landroid/os/Handler;

    :cond_62
    iget-object v3, v2, Lua/a;->a:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->clear()V

    sget-object v3, Lua/a;->i:Landroid/os/Handler;

    new-instance v5, Lha/w;

    const/4 v6, 0x2

    invoke-direct {v5, v2, v6}, Lha/w;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {v3, v5}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    sget-object v2, Lqa/b;->d:Lqa/b;

    iput-boolean v4, v2, Lqa/d;->a:Z

    iput-object v1, v2, Lqa/d;->c:Lqa/d$a;

    iget-object v0, v0, Lqa/h;->c:Lpa/a;

    iget-object v2, v0, Lpa/a;->a:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/content/ContentResolver;->unregisterContentObserver(Landroid/database/ContentObserver;)V

    :cond_83
    :goto_83
    iget-object v0, p0, Loa/l;->e:Lsa/a;

    invoke-virtual {v0}, Lsa/a;->e()V

    iput-object v1, p0, Loa/l;->e:Lsa/a;

    return-void
.end method

.method public final b(Landroid/view/View;)V
    .registers 5

    iget-boolean v0, p0, Loa/l;->g:Z

    if-eqz v0, :cond_5

    goto :goto_53

    :cond_5
    const-string v0, "AdView is null"

    invoke-static {p1, v0}, Lcd/f;->a(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Loa/l;->d:Lwa/a;

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    if-ne v0, p1, :cond_15

    goto :goto_53

    :cond_15
    new-instance v0, Lwa/a;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Loa/l;->d:Lwa/a;

    iget-object v0, p0, Loa/l;->e:Lsa/a;

    invoke-virtual {v0}, Lsa/a;->d()V

    sget-object v0, Lqa/c;->c:Lqa/c;

    iget-object v0, v0, Lqa/c;->a:Ljava/util/ArrayList;

    invoke-static {v0}, Lj$/util/DesugarCollections;->unmodifiableCollection(Ljava/util/Collection;)Ljava/util/Collection;

    move-result-object v0

    if-eqz v0, :cond_53

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_53

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_35
    :goto_35
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_53

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Loa/l;

    if-eq v1, p0, :cond_35

    iget-object v2, v1, Loa/l;->d:Lwa/a;

    invoke-virtual {v2}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/View;

    if-ne v2, p1, :cond_35

    iget-object v1, v1, Loa/l;->d:Lwa/a;

    invoke-virtual {v1}, Ljava/lang/ref/Reference;->clear()V

    goto :goto_35

    :cond_53
    :goto_53
    return-void
.end method

.method public final c()V
    .registers 7

    iget-boolean v0, p0, Loa/l;->f:Z

    if-eqz v0, :cond_5

    return-void

    :cond_5
    const/4 v0, 0x1

    iput-boolean v0, p0, Loa/l;->f:Z

    sget-object v1, Lqa/c;->c:Lqa/c;

    iget-object v2, v1, Lqa/c;->b:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v3, 0x0

    if-lez v2, :cond_15

    const/4 v2, 0x1

    goto :goto_16

    :cond_15
    const/4 v2, 0x0

    :goto_16
    iget-object v1, v1, Lqa/c;->b:Ljava/util/ArrayList;

    invoke-virtual {v1, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    if-nez v2, :cond_65

    invoke-static {}, Lqa/h;->b()Lqa/h;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v2, Lqa/b;->d:Lqa/b;

    iput-object v1, v2, Lqa/d;->c:Lqa/d$a;

    iput-boolean v0, v2, Lqa/d;->a:Z

    new-instance v4, Landroid/app/ActivityManager$RunningAppProcessInfo;

    invoke-direct {v4}, Landroid/app/ActivityManager$RunningAppProcessInfo;-><init>()V

    invoke-static {v4}, Landroid/app/ActivityManager;->getMyMemoryState(Landroid/app/ActivityManager$RunningAppProcessInfo;)V

    iget v4, v4, Landroid/app/ActivityManager$RunningAppProcessInfo;->importance:I

    const/16 v5, 0x64

    if-ne v4, v5, :cond_39

    goto :goto_3f

    :cond_39
    invoke-virtual {v2}, Lqa/b;->b()Z

    move-result v4

    if-eqz v4, :cond_41

    :goto_3f
    const/4 v4, 0x1

    goto :goto_42

    :cond_41
    const/4 v4, 0x0

    :goto_42
    iput-boolean v4, v2, Lqa/d;->b:Z

    invoke-virtual {v2, v4}, Lqa/b;->a(Z)V

    sget-object v2, Lua/a;->h:Lua/a;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lua/a;->b()V

    iget-object v1, v1, Lqa/h;->c:Lpa/a;

    invoke-virtual {v1}, Lpa/a;->a()F

    move-result v2

    iput v2, v1, Lpa/a;->e:F

    invoke-virtual {v1}, Lpa/a;->b()V

    iget-object v2, v1, Lpa/a;->a:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    sget-object v4, Landroid/provider/Settings$System;->CONTENT_URI:Landroid/net/Uri;

    invoke-virtual {v2, v4, v0, v1}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    :cond_65
    invoke-static {}, Lqa/h;->b()Lqa/h;

    move-result-object v1

    iget v1, v1, Lqa/h;->a:F

    iget-object v2, p0, Loa/l;->e:Lsa/a;

    invoke-virtual {v2}, Lsa/a;->f()Landroid/webkit/WebView;

    move-result-object v4

    iget-object v2, v2, Lsa/a;->a:Ljava/lang/String;

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    const/4 v5, 0x2

    new-array v5, v5, [Ljava/lang/Object;

    aput-object v1, v5, v3

    aput-object v2, v5, v0

    const-string v0, "setDeviceVolume"

    sget-object v1, Lqa/g;->a:Lqa/g;

    invoke-virtual {v1, v4, v0, v5}, Lqa/g;->a(Landroid/webkit/WebView;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v0, p0, Loa/l;->e:Lsa/a;

    sget-object v1, Lqa/a;->f:Lqa/a;

    iget-object v1, v1, Lqa/a;->b:Ljava/util/Date;

    if-eqz v1, :cond_94

    invoke-virtual {v1}, Ljava/util/Date;->clone()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Date;

    goto :goto_95

    :cond_94
    const/4 v1, 0x0

    :goto_95
    invoke-virtual {v0, v1}, Lsa/a;->a(Ljava/util/Date;)V

    iget-object v0, p0, Loa/l;->e:Lsa/a;

    iget-object v1, p0, Loa/l;->a:Loa/d;

    invoke-virtual {v0, p0, v1}, Lsa/a;->b(Loa/l;Loa/d;)V

    return-void
.end method
