###### Class com.huawei.openalliance.ad.ppskit.kv (com.huawei.openalliance.ad.ppskit.kv)
.class public Lcom/huawei/openalliance/ad/ppskit/kv;
.super Lcom/huawei/openalliance/ad/ppskit/kt;


# static fields
.field private static final a:Ljava/lang/String; = "FatCodeInjector"


# instance fields
.field private final b:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/kt;-><init>()V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/kv;->b:Landroid/content/Context;

    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/kv;)Landroid/content/Context;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/kv;->b:Landroid/content/Context;

    return-object p0
.end method


# virtual methods
.method public a(Landroid/content/Context;Ljava/lang/String;)Ljava/util/List;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lcom/huawei/ads/adsrec/bean/RelationScore;",
            ">;"
        }
    .end annotation

    const/4 p1, 0x0

    return-object p1
.end method

.method public a()V
    .registers 1

    return-void
.end method

.method public a(Ljava/lang/String;)V
    .registers 3

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/kv$1;

    invoke-direct {v0, p0, p1}, Lcom/huawei/openalliance/ad/ppskit/kv$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/kv;Ljava/lang/String;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->d(Ljava/lang/Runnable;)V

    return-void
.end method

.method public a(J)Z
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/kv;->b:Landroid/content/Context;

    invoke-static {v0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->q(Landroid/content/Context;J)Z

    move-result p1

    return p1
.end method

.method public b()V
    .registers 1

    return-void
.end method

.method public b(Ljava/lang/String;)V
    .registers 3

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/kv$2;

    invoke-direct {v0, p0, p1}, Lcom/huawei/openalliance/ad/ppskit/kv$2;-><init>(Lcom/huawei/openalliance/ad/ppskit/kv;Ljava/lang/String;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->d(Ljava/lang/Runnable;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.kv.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.kv$1)
.class Lcom/huawei/openalliance/ad/ppskit/kv$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljava/lang/String;

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/kv;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/kv;Ljava/lang/String;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/kv$1;->b:Lcom/huawei/openalliance/ad/ppskit/kv;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/kv$1;->a:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 7

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/kv$1;->b:Lcom/huawei/openalliance/ad/ppskit/kv;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/kv;->a(Lcom/huawei/openalliance/ad/ppskit/kv;)Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/handlers/af;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kl;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/kv$1;->a:Ljava/lang/String;

    invoke-interface {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/kl;->ce(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_13

    goto :goto_2d

    :cond_13
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/kv$1;->b:Lcom/huawei/openalliance/ad/ppskit/kv;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/kv;->a(Lcom/huawei/openalliance/ad/ppskit/kv;)Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/handlers/an;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kr;

    move-result-object v0

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->d()J

    move-result-wide v1

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/ppskit/kr;->a()J

    move-result-wide v3

    sub-long/2addr v1, v3

    const-wide/32 v3, 0x2932e00

    cmp-long v5, v1, v3

    if-gtz v5, :cond_2e

    :goto_2d
    return-void

    :cond_2e
    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->d()J

    move-result-wide v1

    invoke-interface {v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/kr;->a(J)V

    const-string v0, "asyn query user tag"

    const-string v1, "FatCodeInjector"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    :try_start_3c
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/kv$1;->b:Lcom/huawei/openalliance/ad/ppskit/kv;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/kv;->a(Lcom/huawei/openalliance/ad/ppskit/kv;)Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/lc;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/lc;

    move-result-object v0

    const-string v2, "queryUserTag"

    new-instance v3, Lcom/huawei/openalliance/ad/ppskit/kv$1$1;

    invoke-direct {v3, p0}, Lcom/huawei/openalliance/ad/ppskit/kv$1$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/kv$1;)V

    const-class v4, Ljava/lang/String;

    const/4 v5, 0x0

    invoke-virtual {v0, v2, v5, v3, v4}, Lcom/huawei/openalliance/ad/ppskit/le;->a(Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/lf;Ljava/lang/Class;)V
    :try_end_53
    .catchall {:try_start_3c .. :try_end_53} :catchall_54

    return-void

    :catchall_54
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v0, v2, v3

    const-string v0, "asyn query user tag failed: %s"

    invoke-static {v1, v0, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.kv.AnonymousClass1.C01561 (com.huawei.openalliance.ad.ppskit.kv$1$1)
.class Lcom/huawei/openalliance/ad/ppskit/kv$1$1;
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
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/kv$1;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/kv$1;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/kv$1$1;->a:Lcom/huawei/openalliance/ad/ppskit/kv$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/lb;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lcom/huawei/openalliance/ad/ppskit/lb<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    if-eqz p2, :cond_26

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/lb;->b()I

    move-result p1

    const/16 v0, 0xc8

    if-ne p1, v0, :cond_26

    const-string p1, "FatCodeInjector"

    const-string v0, "asyn query user tag success"

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/kv$1$1;->a:Lcom/huawei/openalliance/ad/ppskit/kv$1;

    iget-object p1, p1, Lcom/huawei/openalliance/ad/ppskit/kv$1;->b:Lcom/huawei/openalliance/ad/ppskit/kv;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/kv;->a(Lcom/huawei/openalliance/ad/ppskit/kv;)Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/handlers/an;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kr;

    move-result-object p1

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/lb;->a()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    invoke-interface {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/kr;->a(Ljava/lang/String;)V

    :cond_26
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.kv.AnonymousClass2 (com.huawei.openalliance.ad.ppskit.kv$2)
.class Lcom/huawei/openalliance/ad/ppskit/kv$2;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljava/lang/String;

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/kv;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/kv;Ljava/lang/String;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/kv$2;->b:Lcom/huawei/openalliance/ad/ppskit/kv;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/kv$2;->a:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 7

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/kv$2;->b:Lcom/huawei/openalliance/ad/ppskit/kv;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/kv;->a(Lcom/huawei/openalliance/ad/ppskit/kv;)Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/handlers/af;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kl;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/kv$2;->a:Ljava/lang/String;

    invoke-interface {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/kl;->cf(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_13

    goto :goto_2d

    :cond_13
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/kv$2;->b:Lcom/huawei/openalliance/ad/ppskit/kv;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/kv;->a(Lcom/huawei/openalliance/ad/ppskit/kv;)Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/handlers/g;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/ju;

    move-result-object v0

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->d()J

    move-result-wide v1

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/ppskit/ju;->a()J

    move-result-wide v3

    sub-long/2addr v1, v3

    const-wide/32 v3, 0x2932e00

    cmp-long v5, v1, v3

    if-gtz v5, :cond_2e

    :goto_2d
    return-void

    :cond_2e
    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->d()J

    move-result-wide v1

    invoke-interface {v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/ju;->a(J)V

    const-string v0, "asyn query aud id"

    const-string v1, "FatCodeInjector"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    :try_start_3c
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/kv$2;->b:Lcom/huawei/openalliance/ad/ppskit/kv;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/kv;->a(Lcom/huawei/openalliance/ad/ppskit/kv;)Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/lc;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/lc;

    move-result-object v0

    const-string v2, "queryAudId"

    new-instance v3, Lcom/huawei/openalliance/ad/ppskit/kv$2$1;

    invoke-direct {v3, p0}, Lcom/huawei/openalliance/ad/ppskit/kv$2$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/kv$2;)V

    const-class v4, Ljava/lang/String;

    const/4 v5, 0x0

    invoke-virtual {v0, v2, v5, v3, v4}, Lcom/huawei/openalliance/ad/ppskit/le;->a(Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/lf;Ljava/lang/Class;)V
    :try_end_53
    .catchall {:try_start_3c .. :try_end_53} :catchall_54

    return-void

    :catchall_54
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v0, v2, v3

    const-string v0, "asyn query aud id failed: %s"

    invoke-static {v1, v0, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.kv.AnonymousClass2.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.kv$2$1)
.class Lcom/huawei/openalliance/ad/ppskit/kv$2$1;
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
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/kv$2;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/kv$2;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/kv$2$1;->a:Lcom/huawei/openalliance/ad/ppskit/kv$2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/lb;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lcom/huawei/openalliance/ad/ppskit/lb<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    if-eqz p2, :cond_26

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/lb;->b()I

    move-result p1

    const/16 v0, 0xc8

    if-ne p1, v0, :cond_26

    const-string p1, "FatCodeInjector"

    const-string v0, "asyn query aud id success"

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/kv$2$1;->a:Lcom/huawei/openalliance/ad/ppskit/kv$2;

    iget-object p1, p1, Lcom/huawei/openalliance/ad/ppskit/kv$2;->b:Lcom/huawei/openalliance/ad/ppskit/kv;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/kv;->a(Lcom/huawei/openalliance/ad/ppskit/kv;)Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/handlers/g;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/ju;

    move-result-object p1

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/lb;->a()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    invoke-interface {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/ju;->a(Ljava/lang/String;)V

    :cond_26
    return-void
.end method
