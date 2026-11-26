###### Class com.huawei.openalliance.ad.ppskit.xq (com.huawei.openalliance.ad.ppskit.xq)
.class public Lcom/huawei/openalliance/ad/ppskit/xq;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/utils/be;


# static fields
.field private static final a:Ljava/lang/String; = "NonHmsOaidAccessor"

.field private static final b:I = 0x2

.field private static final c:I = 0x2


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static a(Lcom/huawei/openalliance/ad/ppskit/utils/cp;Landroid/content/Context;)V
    .registers 3

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/xq$1;

    invoke-direct {v0, p1, p0}, Lcom/huawei/openalliance/ad/ppskit/xq$1;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cp;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->d(Ljava/lang/Runnable;)V

    return-void
.end method

.method public static synthetic a(Ljava/util/concurrent/atomic/AtomicInteger;Lcom/huawei/openalliance/ad/ppskit/utils/cp;Landroid/content/Context;)V
    .registers 3

    invoke-static {p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/xq;->b(Ljava/util/concurrent/atomic/AtomicInteger;Lcom/huawei/openalliance/ad/ppskit/utils/cp;Landroid/content/Context;)V

    return-void
.end method

.method private static a(Landroid/content/Context;)Z
    .registers 9

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/af;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kl;

    move-result-object p0

    invoke-interface {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/kl;->bo(Ljava/lang/String;)J

    move-result-wide v1

    invoke-interface {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/kl;->bd(Ljava/lang/String;)I

    move-result v3

    int-to-long v3, v3

    const-wide/32 v5, 0xea60

    mul-long v3, v3, v5

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    sub-long/2addr v5, v1

    cmp-long v7, v5, v3

    if-gez v7, :cond_3d

    const-string p0, "request QAID time limit, timeInter="

    const-string v5, ", lastTime="

    invoke-static {p0, v3, v4, v5}, Lcom/applovin/impl/mediation/ads/d;->d(Ljava/lang/String;JLjava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, " callerPkg: "

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "NonHmsOaidAccessor"

    invoke-static {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p0, 0x1

    return p0

    :cond_3d
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-interface {p0, v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/kl;->i(Ljava/lang/String;J)V

    const/4 p0, 0x0

    return p0
.end method

.method private static b(Landroid/content/Context;)Landroid/util/Pair;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Landroid/util/Pair<",
            "Ljava/lang/String;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/utils/cp;

    move-result-object v0

    const-string v1, "thirdDevice, get oaid."

    const-string v2, "NonHmsOaidAccessor"

    invoke-static {v2, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->l()Landroid/util/Pair;

    move-result-object v1

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/xq;->a(Landroid/content/Context;)Z

    move-result v3

    if-nez v3, :cond_31

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/dk;->a(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_2f

    const-string v1, "oaid acquired."

    invoke-static {v2, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {v0, p0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->a(Ljava/lang/String;Ljava/lang/Boolean;)V

    new-instance v0, Landroid/util/Pair;

    invoke-direct {v0, p0, v1}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object v0

    :cond_2f
    const/4 p0, 0x0

    return-object p0

    :cond_31
    return-object v1
.end method

.method private static b(Lcom/huawei/openalliance/ad/ppskit/utils/cp;Landroid/content/Context;)V
    .registers 3

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/xq$2;

    invoke-direct {v0, p1, p0}, Lcom/huawei/openalliance/ad/ppskit/xq$2;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cp;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->d(Ljava/lang/Runnable;)V

    return-void
.end method

.method private static b(Ljava/util/concurrent/atomic/AtomicInteger;Lcom/huawei/openalliance/ad/ppskit/utils/cp;Landroid/content/Context;)V
    .registers 4

    invoke-virtual {p0}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result p0

    const/4 v0, 0x2

    if-lt p0, v0, :cond_e

    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->i(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->i(Ljava/lang/String;)V

    :cond_e
    return-void
.end method


# virtual methods
.method public a(Landroid/content/Context;Ljava/lang/String;)Landroid/util/Pair;
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/String;",
            ")",
            "Landroid/util/Pair<",
            "Ljava/lang/String;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation

    const/4 p2, 0x0

    if-nez p1, :cond_4

    return-object p2

    :cond_4
    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/handlers/af;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kl;

    move-result-object v0

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/ppskit/kl;->c()Z

    move-result v0

    const-string v1, "NonHmsOaidAccessor"

    if-nez v0, :cond_16

    const-string p1, "not enable user info, skip oaid."

    invoke-static {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-object p2

    :cond_16
    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/utils/cp;

    move-result-object v0

    const-string v2, "query oaid"

    invoke-static {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/s;->b(Landroid/content/Context;)Z

    move-result v2

    if-eqz v2, :cond_4d

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/xv;->a(Landroid/content/Context;)Landroid/util/Pair;

    move-result-object v2

    if-eqz v2, :cond_4a

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/xq;->a(Landroid/content/Context;)Z

    move-result v3

    if-nez v3, :cond_4a

    const-string v3, "read from setting"

    invoke-static {v1, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/s;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/aj;

    move-result-object v3

    invoke-interface {v3}, Lcom/huawei/openalliance/ad/ppskit/aj;->c()Z

    move-result v3

    if-eqz v3, :cond_42

    move-object v3, v0

    goto :goto_43

    :cond_42
    move-object v3, p2

    :goto_43
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/huawei/openalliance/ad/ppskit/xq;->a(Lcom/huawei/openalliance/ad/ppskit/utils/cp;Landroid/content/Context;)V

    :cond_4a
    if-eqz v2, :cond_54

    return-object v2

    :cond_4d
    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/xq;->b(Landroid/content/Context;)Landroid/util/Pair;

    move-result-object v2

    if-eqz v2, :cond_54

    return-object v2

    :cond_54
    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/s;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/aj;

    move-result-object v2

    invoke-interface {v2}, Lcom/huawei/openalliance/ad/ppskit/aj;->c()Z

    move-result v2

    if-nez v2, :cond_5f

    return-object p2

    :cond_5f
    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->i(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->m()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_70

    invoke-virtual {v0, v2}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->i(Ljava/lang/String;)V

    :cond_70
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_88

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->m()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_88

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/xq;->b(Lcom/huawei/openalliance/ad/ppskit/utils/cp;Landroid/content/Context;)V

    return-object p2

    :cond_88
    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/s;->b(Landroid/content/Context;)Z

    move-result p2

    if-eqz p2, :cond_b6

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/handlers/af;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kl;

    move-result-object p2

    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x2

    const-string v4, "dirOaid"

    invoke-interface {p2, v2, v4, v3}, Lcom/huawei/openalliance/ad/ppskit/kl;->c(Ljava/lang/String;Ljava/lang/String;I)Z

    move-result p2

    if-nez p2, :cond_b6

    const-string p2, "start to request oaid"

    invoke-static {v1, p2}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/handlers/af;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kl;

    move-result-object p2

    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-interface {p2, v2, v4}, Lcom/huawei/openalliance/ad/ppskit/kl;->z(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/xq;->a(Lcom/huawei/openalliance/ad/ppskit/utils/cp;Landroid/content/Context;)V

    :cond_b6
    const-string p1, "read from cache"

    invoke-static {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->l()Landroid/util/Pair;

    move-result-object p1

    return-object p1
.end method

###### Class com.huawei.openalliance.ad.ppskit.xq.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.xq$1)
.class final Lcom/huawei/openalliance/ad/ppskit/xq$1;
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

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/utils/cp;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cp;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/xq$1;->a:Landroid/content/Context;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/xq$1;->b:Lcom/huawei/openalliance/ad/ppskit/utils/cp;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/xq$1;->a:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/xr;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/xr;

    move-result-object v0

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/xq$1$1;

    invoke-direct {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/xq$1$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/xq$1;)V

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/xr;->a(Lcom/huawei/openalliance/ad/ppskit/xr$b;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.xq.AnonymousClass1.C01781 (com.huawei.openalliance.ad.ppskit.xq$1$1)
.class Lcom/huawei/openalliance/ad/ppskit/xq$1$1;
.super Lcom/huawei/openalliance/ad/ppskit/xr$b;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/xq$1;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/xq$1;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/xq$1$1;->a:Lcom/huawei/openalliance/ad/ppskit/xq$1;

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/xr$b;-><init>()V

    return-void
.end method


# virtual methods
.method public a()V
    .registers 3

    const-string v0, "NonHmsOaidAccessor"

    const-string v1, "onOaidAcquireFailed"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/xq$1$1;->a:Lcom/huawei/openalliance/ad/ppskit/xq$1;

    iget-object v0, v0, Lcom/huawei/openalliance/ad/ppskit/xq$1;->b:Lcom/huawei/openalliance/ad/ppskit/utils/cp;

    if-eqz v0, :cond_11

    const/4 v1, 0x0

    invoke-virtual {v0, v1, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->a(Ljava/lang/String;Ljava/lang/Boolean;)V

    :cond_11
    return-void
.end method

.method public a(Ljava/lang/String;Z)V
    .registers 5

    const-string v0, "NonHmsOaidAccessor"

    const-string v1, "onOaidAcquired"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/xq$1$1;->a:Lcom/huawei/openalliance/ad/ppskit/xq$1;

    iget-object v0, v0, Lcom/huawei/openalliance/ad/ppskit/xq$1;->b:Lcom/huawei/openalliance/ad/ppskit/utils/cp;

    if-eqz v0, :cond_14

    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p2

    invoke-virtual {v0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->a(Ljava/lang/String;Ljava/lang/Boolean;)V

    :cond_14
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.xq.AnonymousClass2 (com.huawei.openalliance.ad.ppskit.xq$2)
.class final Lcom/huawei/openalliance/ad/ppskit/xq$2;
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

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/utils/cp;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cp;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/xq$2;->a:Landroid/content/Context;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/xq$2;->b:Lcom/huawei/openalliance/ad/ppskit/utils/cp;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 7

    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/xq$2;->a:Landroid/content/Context;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/le;->b(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/le;

    move-result-object v1

    new-instance v2, Lcom/huawei/openalliance/ad/ppskit/xq$2$1;

    invoke-direct {v2, p0, v0}, Lcom/huawei/openalliance/ad/ppskit/xq$2$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/xq$2;Ljava/util/concurrent/atomic/AtomicInteger;)V

    const-class v3, Ljava/lang/String;

    const-string v4, "queryUUID"

    const-string v5, ""

    invoke-virtual {v1, v4, v5, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/le;->a(Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/lf;Ljava/lang/Class;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/xq$2;->a:Landroid/content/Context;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/s;->b(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_31

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/xq$2;->a:Landroid/content/Context;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/xr;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/xr;

    move-result-object v1

    new-instance v2, Lcom/huawei/openalliance/ad/ppskit/xq$2$2;

    invoke-direct {v2, p0, v0}, Lcom/huawei/openalliance/ad/ppskit/xq$2$2;-><init>(Lcom/huawei/openalliance/ad/ppskit/xq$2;Ljava/util/concurrent/atomic/AtomicInteger;)V

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/xr;->a(Lcom/huawei/openalliance/ad/ppskit/xr$b;)V

    return-void

    :cond_31
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/xq$2;->a:Landroid/content/Context;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/dk;->a(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    const-string v3, "NonHmsOaidAccessor"

    if-nez v2, :cond_56

    const-string v2, "resetCloneId, oaid acquired."

    invoke-static {v3, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/xq$2;->b:Lcom/huawei/openalliance/ad/ppskit/utils/cp;

    sget-object v3, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {v2, v1, v3}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->a(Ljava/lang/String;Ljava/lang/Boolean;)V

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/xq$2;->b:Lcom/huawei/openalliance/ad/ppskit/utils/cp;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/xq$2;->a:Landroid/content/Context;

    invoke-static {v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/xq;->a(Ljava/util/concurrent/atomic/AtomicInteger;Lcom/huawei/openalliance/ad/ppskit/utils/cp;Landroid/content/Context;)V

    return-void

    :cond_56
    const-string v0, "resetCloneId, oaid acquire failed."

    invoke-static {v3, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/xq$2;->b:Lcom/huawei/openalliance/ad/ppskit/utils/cp;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->a(Ljava/lang/String;Ljava/lang/Boolean;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.xq.AnonymousClass2.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.xq$2$1)
.class Lcom/huawei/openalliance/ad/ppskit/xq$2$1;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/lf;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/huawei/openalliance/ad/ppskit/lf<",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic a:Ljava/util/concurrent/atomic/AtomicInteger;

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/xq$2;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/xq$2;Ljava/util/concurrent/atomic/AtomicInteger;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/xq$2$1;->b:Lcom/huawei/openalliance/ad/ppskit/xq$2;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/xq$2$1;->a:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/lb;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lcom/huawei/openalliance/ad/ppskit/lb<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/xq$2$1;->a:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/lb;->b()I

    move-result p1

    const/16 v0, 0xc8

    const-string v1, "NonHmsOaidAccessor"

    if-ne p1, v0, :cond_2d

    const-string p1, "requestUuid success"

    invoke-static {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/xq$2$1;->b:Lcom/huawei/openalliance/ad/ppskit/xq$2;

    iget-object p1, p1, Lcom/huawei/openalliance/ad/ppskit/xq$2;->b:Lcom/huawei/openalliance/ad/ppskit/utils/cp;

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/lb;->a()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->j(Ljava/lang/String;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/xq$2$1;->a:Ljava/util/concurrent/atomic/AtomicInteger;

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/xq$2$1;->b:Lcom/huawei/openalliance/ad/ppskit/xq$2;

    iget-object v0, p2, Lcom/huawei/openalliance/ad/ppskit/xq$2;->b:Lcom/huawei/openalliance/ad/ppskit/utils/cp;

    iget-object p2, p2, Lcom/huawei/openalliance/ad/ppskit/xq$2;->a:Landroid/content/Context;

    invoke-static {p1, v0, p2}, Lcom/huawei/openalliance/ad/ppskit/xq;->a(Ljava/util/concurrent/atomic/AtomicInteger;Lcom/huawei/openalliance/ad/ppskit/utils/cp;Landroid/content/Context;)V

    return-void

    :cond_2d
    const-string p1, "requestUuid failed"

    invoke-static {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.xq.AnonymousClass2.C01792 (com.huawei.openalliance.ad.ppskit.xq$2$2)
.class Lcom/huawei/openalliance/ad/ppskit/xq$2$2;
.super Lcom/huawei/openalliance/ad/ppskit/xr$b;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljava/util/concurrent/atomic/AtomicInteger;

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/xq$2;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/xq$2;Ljava/util/concurrent/atomic/AtomicInteger;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/xq$2$2;->b:Lcom/huawei/openalliance/ad/ppskit/xq$2;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/xq$2$2;->a:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/xr$b;-><init>()V

    return-void
.end method


# virtual methods
.method public a()V
    .registers 3

    const-string v0, "NonHmsOaidAccessor"

    const-string v1, "onOaidAcquireFailed"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/xq$2$2;->b:Lcom/huawei/openalliance/ad/ppskit/xq$2;

    iget-object v0, v0, Lcom/huawei/openalliance/ad/ppskit/xq$2;->b:Lcom/huawei/openalliance/ad/ppskit/utils/cp;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->a(Ljava/lang/String;Ljava/lang/Boolean;)V

    return-void
.end method

.method public a(Ljava/lang/String;Z)V
    .registers 5

    const-string v0, "NonHmsOaidAccessor"

    const-string v1, "onOaidAcquired"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/xq$2$2;->b:Lcom/huawei/openalliance/ad/ppskit/xq$2;

    iget-object v0, v0, Lcom/huawei/openalliance/ad/ppskit/xq$2;->b:Lcom/huawei/openalliance/ad/ppskit/utils/cp;

    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p2

    invoke-virtual {v0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->a(Ljava/lang/String;Ljava/lang/Boolean;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/xq$2$2;->a:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/xq$2$2;->a:Ljava/util/concurrent/atomic/AtomicInteger;

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/xq$2$2;->b:Lcom/huawei/openalliance/ad/ppskit/xq$2;

    iget-object v0, p2, Lcom/huawei/openalliance/ad/ppskit/xq$2;->b:Lcom/huawei/openalliance/ad/ppskit/utils/cp;

    iget-object p2, p2, Lcom/huawei/openalliance/ad/ppskit/xq$2;->a:Landroid/content/Context;

    invoke-static {p1, v0, p2}, Lcom/huawei/openalliance/ad/ppskit/xq;->a(Ljava/util/concurrent/atomic/AtomicInteger;Lcom/huawei/openalliance/ad/ppskit/utils/cp;Landroid/content/Context;)V

    return-void
.end method
