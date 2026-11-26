###### Class com.huawei.openalliance.ad.ppskit.xo (com.huawei.openalliance.ad.ppskit.xo)
.class public Lcom/huawei/openalliance/ad/ppskit/xo;
.super Ljava/lang/Object;


# static fields
.field private static final a:Ljava/lang/String; = "MediaGroupIdUtils"

.field private static final b:Ljava/lang/String; = "content://com.huawei.hms.ads.brain.open/groupid/query"

.field private static final c:Ljava/lang/String; = "group_id"

.field private static final d:Ljava/lang/String; = "com.huawei.hms.permission.INNER_BROADCAST"

.field private static final e:Ljava/lang/String; = "code"

.field private static volatile f:Z


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a(Landroid/content/Context;)Landroid/util/Pair;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Landroid/util/Pair<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/xo;->e(Landroid/content/Context;)V

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/utils/cp;

    move-result-object p0

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->R()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->aa()I

    move-result p0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dp;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    new-array v3, v2, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object v1, v3, v4

    const-string v1, "MediaGroupIdUtils"

    const-string v5, "get groupId: %s"

    invoke-static {v1, v5, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    new-array v2, v2, [Ljava/lang/Object;

    aput-object v3, v2, v4

    const-string v3, "get grpIdStatusCode: %s"

    invoke-static {v1, v3, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    new-instance v1, Landroid/util/Pair;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-direct {v1, v0, p0}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object v1
.end method

.method public static b(Landroid/content/Context;)V
    .registers 4

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/xo$2;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/xo$2;-><init>(Landroid/content/Context;)V

    const-wide/16 v1, 0x3e8

    invoke-static {v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/utils/by;->a(Ljava/lang/Runnable;J)V

    return-void
.end method

.method public static c(Landroid/content/Context;)V
    .registers 3

    sget-boolean v0, Lcom/huawei/openalliance/ad/ppskit/xo;->f:Z

    if-eqz v0, :cond_5

    return-void

    :cond_5
    const-string v0, "MediaGroupIdUtils"

    const-string v1, "init"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x1

    sput-boolean v0, Lcom/huawei/openalliance/ad/ppskit/xo;->f:Z

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/xo;->f(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_18

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/xo;->g(Landroid/content/Context;)V

    :cond_18
    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/xo;->i(Landroid/content/Context;)V

    return-void
.end method

.method public static synthetic d(Landroid/content/Context;)V
    .registers 1

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/xo;->g(Landroid/content/Context;)V

    return-void
.end method

.method private static e(Landroid/content/Context;)V
    .registers 2

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/xo;->f(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    :cond_7
    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/xo$1;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/xo$1;-><init>(Landroid/content/Context;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->d(Ljava/lang/Runnable;)V

    return-void
.end method

.method private static f(Landroid/content/Context;)Z
    .registers 9

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/af;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kl;

    move-result-object v0

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    invoke-interface {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/kl;->bX(Ljava/lang/String;)J

    move-result-wide v1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    sub-long v1, v3, v1

    const-wide/32 v5, 0x2932e00

    cmp-long v7, v1, v5

    if-gez v7, :cond_22

    const-string p0, "MediaGroupIdUtils"

    const-string v0, "update groupId too quick"

    invoke-static {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p0, 0x1

    return p0

    :cond_22
    invoke-interface {v0, p0, v3, v4}, Lcom/huawei/openalliance/ad/ppskit/kl;->m(Ljava/lang/String;J)V

    const/4 p0, 0x0

    return p0
.end method

.method private static g(Landroid/content/Context;)V
    .registers 7

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/xo;->h(Landroid/content/Context;)Landroid/util/Pair;

    move-result-object v0

    iget-object v1, v0, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/dp;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    new-array v3, v2, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object v1, v3, v4

    const-string v1, "MediaGroupIdUtils"

    const-string v5, "update groupId: %s"

    invoke-static {v1, v5, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v3, v0, Landroid/util/Pair;->second:Ljava/lang/Object;

    new-array v2, v2, [Ljava/lang/Object;

    aput-object v3, v2, v4

    const-string v3, "update grpIdStatusCode: %s"

    invoke-static {v1, v3, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/utils/cp;

    move-result-object p0

    iget-object v1, v0, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->b(I)V

    iget-object v0, v0, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->H(Ljava/lang/String;)V

    return-void
.end method

.method private static h(Landroid/content/Context;)Landroid/util/Pair;
    .registers 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Landroid/util/Pair<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    const/4 v1, 0x1

    const-string v2, ""

    if-nez p0, :cond_f

    new-instance p0, Landroid/util/Pair;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-direct {p0, v2, v0}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object p0

    :cond_f
    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/s;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/aj;

    move-result-object v0

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/ppskit/aj;->c()Z

    move-result v0

    if-eqz v0, :cond_25

    new-instance p0, Landroid/util/Pair;

    const/16 v0, 0xc

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-direct {p0, v2, v0}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object p0

    :cond_25
    const-string v0, "content://com.huawei.hms.ads.brain.open/groupid/query"

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v4

    invoke-static {p0, v4}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->a(Landroid/content/Context;Landroid/net/Uri;)Z

    move-result v0

    const/16 v9, 0xb

    const-string v10, "MediaGroupIdUtils"

    if-nez v0, :cond_44

    const-string p0, "target provider not exists"

    invoke-static {v10, p0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    new-instance p0, Landroid/util/Pair;

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-direct {p0, v2, v0}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object p0

    :cond_44
    const/4 v11, 0x0

    :try_start_45
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-virtual/range {v3 .. v8}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v11

    if-eqz v11, :cond_71

    invoke-interface {v11}, Landroid/database/Cursor;->moveToFirst()Z

    move-result p0

    if-eqz p0, :cond_71

    const-string p0, "group_id"

    invoke-interface {v11, p0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result p0

    invoke-interface {v11, p0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    const-string p0, "code"

    invoke-interface {v11, p0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result p0

    invoke-interface {v11, p0}, Landroid/database/Cursor;->getInt(I)I

    move-result v9
    :try_end_6d
    .catchall {:try_start_45 .. :try_end_6d} :catchall_6e

    goto :goto_71

    :catchall_6e
    move-exception v0

    move-object p0, v0

    goto :goto_75

    :cond_71
    :goto_71
    invoke-static {v11}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    goto :goto_88

    :goto_75
    :try_start_75
    const-string v0, "getGroupId ex: %s"

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p0

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p0, v1, v3

    invoke-static {v10, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_87
    .catchall {:try_start_75 .. :try_end_87} :catchall_92

    goto :goto_71

    :goto_88
    new-instance p0, Landroid/util/Pair;

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-direct {p0, v2, v0}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object p0

    :catchall_92
    move-exception v0

    move-object p0, v0

    invoke-static {v11}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    throw p0
.end method

.method private static i(Landroid/content/Context;)V
    .registers 6

    const-string v0, "MediaGroupIdUtils"

    :try_start_2
    new-instance v1, Landroid/content/IntentFilter;

    invoke-direct {v1}, Landroid/content/IntentFilter;-><init>()V

    const-string v2, "com.huawei.hwid.loginSuccess.anonymous"

    invoke-virtual {v1, v2}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v2, "com.huawei.hwid.ACTION_REMOVE_ACCOUNT"

    invoke-virtual {v1, v2}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v2, "register hw account receiver"

    invoke-static {v0, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v2, Lcom/huawei/openalliance/ad/ppskit/wf;

    invoke-direct {v2}, Lcom/huawei/openalliance/ad/ppskit/wf;-><init>()V

    const-string v3, "com.huawei.hms.permission.INNER_BROADCAST"

    const/4 v4, 0x0

    invoke-virtual {p0, v2, v1, v3, v4}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;)Landroid/content/Intent;
    :try_end_21
    .catchall {:try_start_2 .. :try_end_21} :catchall_22

    return-void

    :catchall_22
    move-exception p0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p0, v1, v2

    const-string p0, "register hw account receiver ex: %s"

    invoke-static {v0, p0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.xo.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.xo$1)
.class final Lcom/huawei/openalliance/ad/ppskit/xo$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = null
.end annotation


# instance fields
.field final synthetic a:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/xo$1;->a:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/xo$1;->a:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/xo;->d(Landroid/content/Context;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.xo.AnonymousClass2 (com.huawei.openalliance.ad.ppskit.xo$2)
.class final Lcom/huawei/openalliance/ad/ppskit/xo$2;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = null
.end annotation


# instance fields
.field final synthetic a:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/xo$2;->a:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/xo$2$1;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/xo$2$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/xo$2;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->d(Ljava/lang/Runnable;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.xo.AnonymousClass2.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.xo$2$1)
.class Lcom/huawei/openalliance/ad/ppskit/xo$2$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/xo$2;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/xo$2;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/xo$2$1;->a:Lcom/huawei/openalliance/ad/ppskit/xo$2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/xo$2$1;->a:Lcom/huawei/openalliance/ad/ppskit/xo$2;

    iget-object v0, v0, Lcom/huawei/openalliance/ad/ppskit/xo$2;->a:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/xo;->d(Landroid/content/Context;)V

    return-void
.end method
