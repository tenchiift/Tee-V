###### Class sa.a (sa.a)
.class public abstract Lsa/a;
.super Ljava/lang/Object;


# instance fields
.field public final a:Ljava/lang/String;

.field public b:Lwa/b;

.field public c:Loa/a;

.field public d:Lsa/a$a;

.field public e:J


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p0}, Lsa/a;->d()V

    iput-object p1, p0, Lsa/a;->a:Ljava/lang/String;

    new-instance p1, Lwa/b;

    const/4 v0, 0x0

    invoke-direct {p1, v0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object p1, p0, Lsa/a;->b:Lwa/b;

    return-void
.end method


# virtual methods
.method public final a(Ljava/util/Date;)V
    .registers 5

    if-nez p1, :cond_3

    return-void

    :cond_3
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    invoke-virtual {p1}, Ljava/util/Date;->getTime()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    const-string v1, "timestamp"

    invoke-static {v0, v1, p1}, Lta/a;->b(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {p0}, Lsa/a;->f()Landroid/webkit/WebView;

    move-result-object p1

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    const-string v0, "setLastActivity"

    sget-object v2, Lqa/g;->a:Lqa/g;

    invoke-virtual {v2, p1, v0, v1}, Lqa/g;->a(Landroid/webkit/WebView;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method public b(Loa/l;Loa/d;)V
    .registers 4

    const/4 v0, 0x0

    invoke-virtual {p0, p1, p2, v0}, Lsa/a;->c(Loa/l;Loa/d;Lorg/json/JSONObject;)V

    return-void
.end method

.method public final c(Loa/l;Loa/d;Lorg/json/JSONObject;)V
    .registers 14

    iget-object p1, p1, Loa/l;->h:Ljava/lang/String;

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "environment"

    const-string v2, "app"

    invoke-static {v0, v1, v2}, Lta/a;->b(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    iget-object v1, p2, Loa/d;->g:Loa/e;

    const-string v3, "adSessionType"

    invoke-static {v0, v3, v1}, Lta/a;->b(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v4, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "; "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v4, Landroid/os/Build;->MODEL:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "deviceType"

    invoke-static {v1, v4, v3}, Lta/a;->b(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    invoke-static {v3}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v3

    const-string v4, "osVersion"

    invoke-static {v1, v4, v3}, Lta/a;->b(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const-string v3, "Android"

    const-string v4, "os"

    invoke-static {v1, v4, v3}, Lta/a;->b(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const-string v3, "deviceInfo"

    invoke-static {v0, v3, v1}, Lta/a;->b(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    sget-object v1, Lb5/i;->b:Landroid/app/UiModeManager;

    const/4 v3, 0x4

    const/4 v4, 0x2

    const/4 v5, 0x1

    const/4 v6, 0x3

    if-eqz v1, :cond_63

    invoke-virtual {v1}, Landroid/app/UiModeManager;->getCurrentModeType()I

    move-result v1

    if-eq v1, v5, :cond_61

    if-eq v1, v3, :cond_5f

    goto :goto_63

    :cond_5f
    const/4 v1, 0x1

    goto :goto_64

    :cond_61
    const/4 v1, 0x2

    goto :goto_64

    :cond_63
    :goto_63
    const/4 v1, 0x3

    :goto_64
    const/4 v7, 0x0

    if-eq v1, v5, :cond_72

    if-eq v1, v4, :cond_6f

    if-ne v1, v6, :cond_6e

    const-string v1, "other"

    goto :goto_74

    :cond_6e
    throw v7

    :cond_6f
    const-string v1, "mobile"

    goto :goto_74

    :cond_72
    const-string v1, "ctv"

    :goto_74
    const-string v8, "deviceCategory"

    invoke-static {v0, v8, v1}, Lta/a;->b(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1}, Lorg/json/JSONArray;-><init>()V

    const-string v8, "clid"

    invoke-virtual {v1, v8}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    const-string v8, "vlid"

    invoke-virtual {v1, v8}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    const-string v8, "supports"

    invoke-static {v0, v8, v1}, Lta/a;->b(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    iget-object v8, p2, Loa/d;->a:Loa/j;

    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v8, "Unity3d"

    const-string v9, "partnerName"

    invoke-static {v1, v9, v8}, Lta/a;->b(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const-string v8, "4.17.0"

    const-string v9, "partnerVersion"

    invoke-static {v1, v9, v8}, Lta/a;->b(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const-string v8, "omidNativeInfo"

    invoke-static {v0, v8, v1}, Lta/a;->b(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    const-string v8, "libraryVersion"

    const-string v9, "1.4.9-Unity3d"

    invoke-static {v1, v8, v9}, Lta/a;->b(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    sget-object v8, Lqa/f;->b:Lqa/f;

    iget-object v8, v8, Lqa/f;->a:Landroid/content/Context;

    invoke-virtual {v8}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v8

    invoke-virtual {v8}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v8

    const-string v9, "appId"

    invoke-static {v1, v9, v8}, Lta/a;->b(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {v0, v2, v1}, Lta/a;->b(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    iget-object v1, p2, Loa/d;->f:Ljava/lang/String;

    if-eqz v1, :cond_d3

    const-string v2, "contentUrl"

    invoke-static {v0, v2, v1}, Lta/a;->b(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    :cond_d3
    iget-object v1, p2, Loa/d;->e:Ljava/lang/String;

    if-eqz v1, :cond_dc

    const-string v2, "customReferenceData"

    invoke-static {v0, v2, v1}, Lta/a;->b(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    :cond_dc
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    iget-object p2, p2, Loa/d;->c:Ljava/util/ArrayList;

    invoke-static {p2}, Lj$/util/DesugarCollections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_eb
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_fe

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Loa/k;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v1, v7, v7}, Lta/a;->b(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    goto :goto_eb

    :cond_fe
    invoke-virtual {p0}, Lsa/a;->f()Landroid/webkit/WebView;

    move-result-object p2

    new-array v2, v3, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p1, v2, v3

    aput-object v0, v2, v5

    aput-object v1, v2, v4

    aput-object p3, v2, v6

    const-string p1, "startSession"

    sget-object p3, Lqa/g;->a:Lqa/g;

    invoke-virtual {p3, p2, p1, v2}, Lqa/g;->a(Landroid/webkit/WebView;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method public final d()V
    .registers 3

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    iput-wide v0, p0, Lsa/a;->e:J

    sget-object v0, Lsa/a$a;->a:Lsa/a$a;

    iput-object v0, p0, Lsa/a;->d:Lsa/a$a;

    return-void
.end method

.method public e()V
    .registers 2

    iget-object v0, p0, Lsa/a;->b:Lwa/b;

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->clear()V

    return-void
.end method

.method public final f()Landroid/webkit/WebView;
    .registers 2

    iget-object v0, p0, Lsa/a;->b:Lwa/b;

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/webkit/WebView;

    return-object v0
.end method

.method public g()V
    .registers 1

    return-void
.end method

###### Class sa.a.EnumC0342a (sa.a$a)
.class public final enum Lsa/a$a;
.super Ljava/lang/Enum;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lsa/a$a;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum a:Lsa/a$a;

.field public static final enum b:Lsa/a$a;

.field public static final enum c:Lsa/a$a;

.field public static final synthetic d:[Lsa/a$a;


# direct methods
.method static constructor <clinit>()V
    .registers 7

    new-instance v0, Lsa/a$a;

    const-string v1, "AD_STATE_IDLE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lsa/a$a;->a:Lsa/a$a;

    new-instance v1, Lsa/a$a;

    const-string v3, "AD_STATE_VISIBLE"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lsa/a$a;->b:Lsa/a$a;

    new-instance v3, Lsa/a$a;

    const-string v5, "AD_STATE_NOTVISIBLE"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lsa/a$a;->c:Lsa/a$a;

    const/4 v5, 0x3

    new-array v5, v5, [Lsa/a$a;

    aput-object v0, v5, v2

    aput-object v1, v5, v4

    aput-object v3, v5, v6

    sput-object v5, Lsa/a$a;->d:[Lsa/a$a;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    const/4 p0, 0x0

    throw p0
.end method

.method public static valueOf(Ljava/lang/String;)Lsa/a$a;
    .registers 2

    const-class v0, Lsa/a$a;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lsa/a$a;

    return-object p0
.end method

.method public static values()[Lsa/a$a;
    .registers 1

    sget-object v0, Lsa/a$a;->d:[Lsa/a$a;

    invoke-virtual {v0}, [Lsa/a$a;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lsa/a$a;

    return-object v0
.end method
