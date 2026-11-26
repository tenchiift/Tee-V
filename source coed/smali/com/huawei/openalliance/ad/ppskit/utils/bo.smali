###### Class com.huawei.openalliance.ad.ppskit.utils.bo (com.huawei.openalliance.ad.ppskit.utils.bo)
.class public Lcom/huawei/openalliance/ad/ppskit/utils/bo;
.super Ljava/lang/Object;


# static fields
.field private static final a:Ljava/lang/String; = "InvalidContentsUtil"


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static synthetic a(Landroid/content/Context;ILjava/lang/String;J)V
    .registers 5

    invoke-static {p0, p1, p2, p3, p4}, Lcom/huawei/openalliance/ad/ppskit/utils/bo;->b(Landroid/content/Context;ILjava/lang/String;J)V

    return-void
.end method

.method public static a(Landroid/content/Context;ILjava/util/List;Ljava/lang/String;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "I",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/utils/bo$1;

    invoke-direct {v0, p0, p1, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/utils/bo$1;-><init>(Landroid/content/Context;ILjava/util/List;Ljava/lang/String;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->a(Ljava/lang/Runnable;)V

    return-void
.end method

.method public static a(Landroid/content/Context;ILjava/util/List;Ljava/lang/String;J)V
    .registers 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "I",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            "J)V"
        }
    .end annotation

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/utils/bo$2;

    move-object v1, p0

    move v2, p1

    move-object v3, p2

    move-object v4, p3

    move-wide v5, p4

    invoke-direct/range {v0 .. v6}, Lcom/huawei/openalliance/ad/ppskit/utils/bo$2;-><init>(Landroid/content/Context;ILjava/util/List;Ljava/lang/String;J)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->a(Ljava/lang/Runnable;)V

    return-void
.end method

.method private static b(Landroid/content/Context;ILjava/lang/String;J)V
    .registers 12

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/m;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/handlers/m;

    move-result-object v0

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/af;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kl;

    move-result-object p0

    invoke-interface {p0, p2}, Lcom/huawei/openalliance/ad/ppskit/kl;->ay(Ljava/lang/String;)J

    move-result-wide v1

    invoke-interface {v0, p2, p1, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/jx;->a(Ljava/lang/String;IJ)Ljava/util/List;

    move-result-object p0

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    const-string p2, "invalidtime"

    invoke-virtual {p1, p2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result p2

    if-nez p2, :cond_51

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_24
    :goto_24
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_51

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    if-eqz p2, :cond_24

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->h()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    const/4 v5, 0x2

    new-array v5, v5, [Ljava/lang/Object;

    const/4 v6, 0x0

    aput-object v3, v5, v6

    const/4 v3, 0x1

    aput-object v4, v5, v3

    const-string v3, "InvalidContentsUtil"

    const-string v4, "set invalidTime to overdue content: %s, period: %s"

    invoke-static {v3, v4, v5}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-virtual {p2, p3, p4}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->d(J)V

    invoke-interface {v0, p2, p1}, Lcom/huawei/openalliance/ad/ppskit/jx;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/util/List;)V

    goto :goto_24

    :cond_51
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.utils.bo.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.utils.bo$1)
.class final Lcom/huawei/openalliance/ad/ppskit/utils/bo$1;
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

.field final synthetic b:I

.field final synthetic c:Ljava/util/List;

.field final synthetic d:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/content/Context;ILjava/util/List;Ljava/lang/String;)V
    .registers 5

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bo$1;->a:Landroid/content/Context;

    iput p2, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bo$1;->b:I

    iput-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bo$1;->c:Ljava/util/List;

    iput-object p4, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bo$1;->d:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/te;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bo$1;->a:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/te;-><init>(Landroid/content/Context;)V

    iget v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bo$1;->b:I

    invoke-interface {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/vd;->a(I)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bo$1;->c:Ljava/util/List;

    invoke-interface {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/vd;->a(Ljava/util/List;)V

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/ppskit/vd;->b()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bo$1;->a:Landroid/content/Context;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/handlers/af;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kl;

    move-result-object v1

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bo$1;->d:Ljava/lang/String;

    invoke-interface {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/kl;->k(Ljava/lang/String;)I

    move-result v1

    int-to-long v1, v1

    invoke-interface {v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/vd;->a(J)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.utils.bo.AnonymousClass2 (com.huawei.openalliance.ad.ppskit.utils.bo$2)
.class final Lcom/huawei/openalliance/ad/ppskit/utils/bo$2;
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

.field final synthetic b:I

.field final synthetic c:Ljava/util/List;

.field final synthetic d:Ljava/lang/String;

.field final synthetic e:J


# direct methods
.method public constructor <init>(Landroid/content/Context;ILjava/util/List;Ljava/lang/String;J)V
    .registers 7

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bo$2;->a:Landroid/content/Context;

    iput p2, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bo$2;->b:I

    iput-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bo$2;->c:Ljava/util/List;

    iput-object p4, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bo$2;->d:Ljava/lang/String;

    iput-wide p5, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bo$2;->e:J

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/te;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bo$2;->a:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/te;-><init>(Landroid/content/Context;)V

    iget v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bo$2;->b:I

    invoke-interface {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/vd;->a(I)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bo$2;->c:Ljava/util/List;

    invoke-interface {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/vd;->a(Ljava/util/List;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bo$2;->d:Ljava/lang/String;

    iget-wide v2, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bo$2;->e:J

    invoke-interface {v0, v1, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/vd;->a(Ljava/lang/String;J)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bo$2;->a:Landroid/content/Context;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/handlers/af;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kl;

    move-result-object v1

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bo$2;->d:Ljava/lang/String;

    invoke-interface {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/kl;->k(Ljava/lang/String;)I

    move-result v1

    int-to-long v1, v1

    invoke-interface {v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/vd;->c(J)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bo$2;->a:Landroid/content/Context;

    iget v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bo$2;->b:I

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bo$2;->d:Ljava/lang/String;

    iget-wide v3, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bo$2;->e:J

    invoke-static {v0, v1, v2, v3, v4}, Lcom/huawei/openalliance/ad/ppskit/utils/bo;->a(Landroid/content/Context;ILjava/lang/String;J)V

    return-void
.end method
