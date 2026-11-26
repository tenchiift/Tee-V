###### Class com.huawei.openalliance.ad.ppskit.tn (com.huawei.openalliance.ad.ppskit.tn)
.class public Lcom/huawei/openalliance/ad/ppskit/tn;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/vg;


# static fields
.field private static final a:Ljava/lang/String; = "KitConfigProcessor"


# instance fields
.field private b:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/tn;->b:Landroid/content/Context;

    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/tn;)Landroid/content/Context;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/tn;->b:Landroid/content/Context;

    return-object p0
.end method

.method private a(Lcom/huawei/openalliance/ad/ppskit/beans/server/KitConfigRsp;)V
    .registers 3

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/tn$4;

    invoke-direct {v0, p0, p1}, Lcom/huawei/openalliance/ad/ppskit/tn$4;-><init>(Lcom/huawei/openalliance/ad/ppskit/tn;Lcom/huawei/openalliance/ad/ppskit/beans/server/KitConfigRsp;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->a(Ljava/lang/Runnable;)V

    return-void
.end method

.method private a(Lcom/huawei/openalliance/ad/ppskit/jw;Lcom/huawei/openalliance/ad/ppskit/tn$a;)V
    .registers 7

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/tn;->b:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/handlers/w;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kd;

    move-result-object v0

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/ppskit/kd;->a()Lcom/huawei/openalliance/ad/ppskit/beans/server/KitConfigRsp;

    move-result-object v0

    const-string v1, "KitConfigProcessor"

    if-eqz v0, :cond_95

    const/16 v2, 0xc8

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/server/KitConfigRsp;->a()I

    move-result v3

    if-ne v2, v3, :cond_95

    const-string v2, "get kit config success"

    invoke-static {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {p1}, Lcom/huawei/openalliance/ad/ppskit/jw;->av()I

    move-result v2

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/server/KitConfigRsp;->D()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_4a

    const-string v3, "sleepLightAllowPkgList is null"

    invoke-static {v1, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {p1}, Lcom/huawei/openalliance/ad/ppskit/jw;->aC()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_45

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/tn;->b:Landroid/content/Context;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/n;->e(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v1}, Lcom/huawei/openalliance/ad/ppskit/jw;->q(Ljava/lang/String;)V

    :goto_41
    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/beans/server/KitConfigRsp;->n(Ljava/lang/String;)V

    goto :goto_4a

    :cond_45
    invoke-interface {p1}, Lcom/huawei/openalliance/ad/ppskit/jw;->aC()Ljava/lang/String;

    move-result-object v1

    goto :goto_41

    :cond_4a
    :goto_4a
    invoke-interface {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/jw;->a(Lcom/huawei/openalliance/ad/ppskit/beans/server/KitConfigRsp;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/tn;->b:Landroid/content/Context;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/server/KitConfigRsp;->y()Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {p1, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/rm;->a(Landroid/content/Context;Ljava/lang/Integer;Ljava/lang/Integer;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/tn;->b:Landroid/content/Context;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->z(Landroid/content/Context;)Z

    move-result p1

    if-eqz p1, :cond_8c

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/tn;->b:Landroid/content/Context;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/handlers/ap;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/handlers/u;

    move-result-object p1

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/server/KitConfigRsp;->G()Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {p1, v1}, Lcom/huawei/openalliance/ad/ppskit/handlers/u;->b(Ljava/lang/Integer;)V

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/server/KitConfigRsp;->F()Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {p1, v1}, Lcom/huawei/openalliance/ad/ppskit/handlers/u;->a(Ljava/lang/Integer;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/tn;->b:Landroid/content/Context;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/handlers/y;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/handlers/y;

    move-result-object p1

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/server/KitConfigRsp;->H()Ljava/util/List;

    move-result-object v1

    invoke-virtual {p1, v1}, Lcom/huawei/openalliance/ad/ppskit/handlers/y;->c(Ljava/util/List;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/tn;->b:Landroid/content/Context;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/rk;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/rk;

    move-result-object p1

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/rk;->a()V

    :cond_8c
    if-eqz p2, :cond_91

    invoke-interface {p2}, Lcom/huawei/openalliance/ad/ppskit/tn$a;->a()V

    :cond_91
    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/tn;->a(Lcom/huawei/openalliance/ad/ppskit/beans/server/KitConfigRsp;)V

    return-void

    :cond_95
    if-eqz v0, :cond_ac

    const/16 p2, 0xce

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/server/KitConfigRsp;->a()I

    move-result v0

    if-ne p2, v0, :cond_ac

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-interface {p1, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/jw;->p(J)V

    const-string p1, "git kit config is no change"

    :goto_a8
    invoke-static {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_ac
    const-string p1, "get kit config failed"

    goto :goto_a8
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/tn;Lcom/huawei/openalliance/ad/ppskit/jw;Lcom/huawei/openalliance/ad/ppskit/tn$a;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/tn;->a(Lcom/huawei/openalliance/ad/ppskit/jw;Lcom/huawei/openalliance/ad/ppskit/tn$a;)V

    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/tn;Lcom/huawei/openalliance/ad/ppskit/tn$a;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/tn;->c(Lcom/huawei/openalliance/ad/ppskit/tn$a;)V

    return-void
.end method

.method private c(Lcom/huawei/openalliance/ad/ppskit/tn$a;)V
    .registers 3

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/tn$3;

    invoke-direct {v0, p0, p1}, Lcom/huawei/openalliance/ad/ppskit/tn$3;-><init>(Lcom/huawei/openalliance/ad/ppskit/tn;Lcom/huawei/openalliance/ad/ppskit/tn$a;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->b(Ljava/lang/Runnable;)V

    return-void
.end method


# virtual methods
.method public a(Lcom/huawei/openalliance/ad/ppskit/tn$a;)V
    .registers 9

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/tn;->b:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/handlers/ConfigSpHandler;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/jw;

    move-result-object v0

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/ppskit/jw;->g()J

    move-result-wide v1

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/ppskit/jw;->f()I

    move-result v0

    const v3, 0xea60

    mul-int v0, v0, v3

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    sub-long/2addr v4, v1

    int-to-long v0, v0

    const-string v2, "KitConfigProcessor"

    cmp-long v6, v4, v0

    if-lez v6, :cond_4d

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/tn;->b:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/handlers/ConfigSpHandler;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/jw;

    move-result-object v0

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/ppskit/jw;->ai()I

    move-result v0

    new-instance v1, Ljava/security/SecureRandom;

    invoke-direct {v1}, Ljava/security/SecureRandom;-><init>()V

    mul-int v0, v0, v3

    invoke-virtual {v1, v0}, Ljava/util/Random;->nextInt(I)I

    move-result v0

    int-to-long v0, v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/Object;

    const/4 v5, 0x0

    aput-object v3, v4, v5

    const-string v3, "request kit config random : %s"

    invoke-static {v2, v3, v4}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    new-instance v2, Lcom/huawei/openalliance/ad/ppskit/tn$1;

    invoke-direct {v2, p0, p1}, Lcom/huawei/openalliance/ad/ppskit/tn$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/tn;Lcom/huawei/openalliance/ad/ppskit/tn$a;)V

    invoke-static {v2, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/by;->a(Ljava/lang/Runnable;J)V

    return-void

    :cond_4d
    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result p1

    if-eqz p1, :cond_58

    const-string p1, "request kit config too quickly"

    invoke-static {v2, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_58
    return-void
.end method

.method public b(Lcom/huawei/openalliance/ad/ppskit/tn$a;)V
    .registers 3

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/tn$2;

    invoke-direct {v0, p0, p1}, Lcom/huawei/openalliance/ad/ppskit/tn$2;-><init>(Lcom/huawei/openalliance/ad/ppskit/tn;Lcom/huawei/openalliance/ad/ppskit/tn$a;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->b(Ljava/lang/Runnable;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.tn.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.tn$1)
.class Lcom/huawei/openalliance/ad/ppskit/tn$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/tn$a;

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/tn;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/tn;Lcom/huawei/openalliance/ad/ppskit/tn$a;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/tn$1;->b:Lcom/huawei/openalliance/ad/ppskit/tn;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/tn$1;->a:Lcom/huawei/openalliance/ad/ppskit/tn$a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/tn$1;->b:Lcom/huawei/openalliance/ad/ppskit/tn;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/tn$1;->a:Lcom/huawei/openalliance/ad/ppskit/tn$a;

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/tn;->a(Lcom/huawei/openalliance/ad/ppskit/tn;Lcom/huawei/openalliance/ad/ppskit/tn$a;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.tn.AnonymousClass2 (com.huawei.openalliance.ad.ppskit.tn$2)
.class Lcom/huawei/openalliance/ad/ppskit/tn$2;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/tn$a;

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/tn;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/tn;Lcom/huawei/openalliance/ad/ppskit/tn$a;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/tn$2;->b:Lcom/huawei/openalliance/ad/ppskit/tn;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/tn$2;->a:Lcom/huawei/openalliance/ad/ppskit/tn$a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/tn$2;->b:Lcom/huawei/openalliance/ad/ppskit/tn;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/tn;->a(Lcom/huawei/openalliance/ad/ppskit/tn;)Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/handlers/ConfigSpHandler;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/jw;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/tn$2;->b:Lcom/huawei/openalliance/ad/ppskit/tn;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/tn$2;->a:Lcom/huawei/openalliance/ad/ppskit/tn$a;

    invoke-static {v1, v0, v2}, Lcom/huawei/openalliance/ad/ppskit/tn;->a(Lcom/huawei/openalliance/ad/ppskit/tn;Lcom/huawei/openalliance/ad/ppskit/jw;Lcom/huawei/openalliance/ad/ppskit/tn$a;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.tn.AnonymousClass3 (com.huawei.openalliance.ad.ppskit.tn$3)
.class Lcom/huawei/openalliance/ad/ppskit/tn$3;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/tn$a;

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/tn;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/tn;Lcom/huawei/openalliance/ad/ppskit/tn$a;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/tn$3;->b:Lcom/huawei/openalliance/ad/ppskit/tn;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/tn$3;->a:Lcom/huawei/openalliance/ad/ppskit/tn$a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 9

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/tn$3;->b:Lcom/huawei/openalliance/ad/ppskit/tn;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/tn;->a(Lcom/huawei/openalliance/ad/ppskit/tn;)Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/handlers/ConfigSpHandler;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/jw;

    move-result-object v0

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/ppskit/jw;->g()J

    move-result-wide v1

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/ppskit/jw;->f()I

    move-result v3

    const v4, 0xea60

    mul-int v3, v3, v4

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    sub-long v1, v4, v1

    int-to-long v6, v3

    cmp-long v3, v1, v6

    if-lez v3, :cond_2c

    invoke-interface {v0, v4, v5}, Lcom/huawei/openalliance/ad/ppskit/jw;->p(J)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/tn$3;->b:Lcom/huawei/openalliance/ad/ppskit/tn;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/tn$3;->a:Lcom/huawei/openalliance/ad/ppskit/tn$a;

    invoke-static {v1, v0, v2}, Lcom/huawei/openalliance/ad/ppskit/tn;->a(Lcom/huawei/openalliance/ad/ppskit/tn;Lcom/huawei/openalliance/ad/ppskit/jw;Lcom/huawei/openalliance/ad/ppskit/tn$a;)V

    :cond_2c
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.tn.AnonymousClass4 (com.huawei.openalliance.ad.ppskit.tn$4)
.class Lcom/huawei/openalliance/ad/ppskit/tn$4;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/beans/server/KitConfigRsp;

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/tn;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/tn;Lcom/huawei/openalliance/ad/ppskit/beans/server/KitConfigRsp;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/tn$4;->b:Lcom/huawei/openalliance/ad/ppskit/tn;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/tn$4;->a:Lcom/huawei/openalliance/ad/ppskit/beans/server/KitConfigRsp;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    const-string v0, "KitConfigProcessor"

    const-string v1, "save dpch"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/cr;->a()V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/tn$4;->a:Lcom/huawei/openalliance/ad/ppskit/beans/server/KitConfigRsp;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/server/KitConfigRsp;->M()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_17

    return-void

    :cond_17
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/tn$4;->b:Lcom/huawei/openalliance/ad/ppskit/tn;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/tn;->a(Lcom/huawei/openalliance/ad/ppskit/tn;)Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/cw$a;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/utils/cw$a;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/cw$a;->i(Ljava/lang/String;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.tn.a (com.huawei.openalliance.ad.ppskit.tn$a)
.class public interface abstract Lcom/huawei/openalliance/ad/ppskit/tn$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "a"
.end annotation


# virtual methods
.method public abstract a()V
.end method
