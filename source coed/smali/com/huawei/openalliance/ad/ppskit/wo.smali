###### Class com.huawei.openalliance.ad.ppskit.wo (com.huawei.openalliance.ad.ppskit.wo)
.class public Lcom/huawei/openalliance/ad/ppskit/wo;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/wy;


# instance fields
.field private a:Lcom/huawei/openalliance/ad/ppskit/kq;

.field private b:Lcom/huawei/openalliance/ad/ppskit/kl;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/wo;->b:Lcom/huawei/openalliance/ad/ppskit/kl;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/handlers/af;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kl;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/wo;->b:Lcom/huawei/openalliance/ad/ppskit/kl;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/handlers/am;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/handlers/am;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/wo;->a:Lcom/huawei/openalliance/ad/ppskit/kq;

    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/wo;)Lcom/huawei/openalliance/ad/ppskit/kq;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/wo;->a:Lcom/huawei/openalliance/ad/ppskit/kq;

    return-object p0
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/wo;Ljava/lang/String;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/wo;->c(Ljava/lang/String;)V

    return-void
.end method

.method private a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Rule;)Z
    .registers 8

    const/4 v0, 0x0

    if-nez p2, :cond_4

    return v0

    :cond_4
    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Rule;->a()I

    move-result v1

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/wo;->b:Lcom/huawei/openalliance/ad/ppskit/kl;

    invoke-interface {v2, p1}, Lcom/huawei/openalliance/ad/ppskit/kl;->r(Ljava/lang/String;)I

    move-result p1

    if-gt v1, p1, :cond_31

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Rule;->a()I

    move-result p1

    const/4 v1, 0x1

    if-ge p1, v1, :cond_18

    goto :goto_31

    :cond_18
    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Rule;->b()I

    move-result p1

    if-gtz p1, :cond_1f

    return v0

    :cond_1f
    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Rule;->c()I

    move-result p1

    if-gtz p1, :cond_26

    return v0

    :cond_26
    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Rule;->d()J

    move-result-wide p1

    const-wide/16 v2, 0x0

    cmp-long v4, p1, v2

    if-lez v4, :cond_31

    return v1

    :cond_31
    :goto_31
    return v0
.end method

.method public static synthetic b(Lcom/huawei/openalliance/ad/ppskit/wo;)Lcom/huawei/openalliance/ad/ppskit/kl;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/wo;->b:Lcom/huawei/openalliance/ad/ppskit/kl;

    return-object p0
.end method

.method private c(Ljava/lang/String;)V
    .registers 12

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/wo;->b:Lcom/huawei/openalliance/ad/ppskit/kl;

    invoke-interface {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/kl;->d(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_7e

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Class;

    const-class v2, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ReduceDisturbRule;

    invoke-static {v0, v2, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/bq;->b(Ljava/lang/String;Ljava/lang/Class;[Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ReduceDisturbRule;

    if-nez v0, :cond_1a

    goto :goto_7e

    :cond_1a
    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ReduceDisturbRule;->b()Ljava/util/List;

    move-result-object v0

    if-nez v0, :cond_21

    goto :goto_7e

    :cond_21
    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->d()J

    move-result-wide v5

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const-wide/16 v1, 0x0

    move-wide v7, v1

    :goto_2c
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_77

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v9, v1

    check-cast v9, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Rule;

    invoke-direct {p0, p1, v9}, Lcom/huawei/openalliance/ad/ppskit/wo;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Rule;)Z

    move-result v1

    if-nez v1, :cond_40

    goto :goto_2c

    :cond_40
    new-instance v1, Ljava/util/Date;

    invoke-direct {v1}, Ljava/util/Date;-><init>()V

    invoke-virtual {v9}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Rule;->a()I

    move-result v2

    invoke-static {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->a(Ljava/util/Date;I)Ljava/util/Date;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/Date;->getTime()J

    move-result-wide v3

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/wo;->a:Lcom/huawei/openalliance/ad/ppskit/kq;

    move-object v2, p1

    invoke-interface/range {v1 .. v6}, Lcom/huawei/openalliance/ad/ppskit/kq;->a(Ljava/lang/String;JJ)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    invoke-virtual {v9}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Rule;->b()I

    move-result v1

    if-lt p1, v1, :cond_75

    invoke-virtual {v9}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Rule;->c()I

    move-result v1

    if-gt p1, v1, :cond_75

    invoke-virtual {v9}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Rule;->d()J

    move-result-wide v3

    cmp-long p1, v7, v3

    if-lez p1, :cond_71

    goto :goto_75

    :cond_71
    invoke-virtual {v9}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Rule;->d()J

    move-result-wide v7

    :cond_75
    :goto_75
    move-object p1, v2

    goto :goto_2c

    :cond_77
    move-object v2, p1

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/wo;->b:Lcom/huawei/openalliance/ad/ppskit/kl;

    add-long/2addr v7, v5

    invoke-interface {p1, v2, v7, v8}, Lcom/huawei/openalliance/ad/ppskit/kl;->a(Ljava/lang/String;J)V

    :cond_7e
    :goto_7e
    return-void
.end method


# virtual methods
.method public a(Ljava/lang/String;)V
    .registers 8

    new-instance v2, Lcom/huawei/openalliance/ad/ppskit/db/bean/UserCloseRecord;

    invoke-direct {v2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/UserCloseRecord;-><init>()V

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->d()J

    move-result-wide v0

    invoke-virtual {v2, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/UserCloseRecord;->a(J)V

    const-string v0, "yyyy-MM-dd HH:mm:ss"

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/UserCloseRecord;->a(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/UserCloseRecord;->b(Ljava/lang/String;)V

    new-instance v0, Ljava/util/Date;

    invoke-direct {v0}, Ljava/util/Date;-><init>()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/wo;->b:Lcom/huawei/openalliance/ad/ppskit/kl;

    invoke-interface {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/kl;->r(Ljava/lang/String;)I

    move-result v1

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->a(Ljava/util/Date;I)Ljava/util/Date;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Date;->getTime()J

    move-result-wide v3

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/wo$1;

    move-object v1, p0

    move-object v5, p1

    invoke-direct/range {v0 .. v5}, Lcom/huawei/openalliance/ad/ppskit/wo$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/wo;Lcom/huawei/openalliance/ad/ppskit/db/bean/UserCloseRecord;JLjava/lang/String;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->a(Ljava/lang/Runnable;)V

    return-void
.end method

.method public b(Ljava/lang/String;)V
    .registers 3

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/wo$2;

    invoke-direct {v0, p0, p1}, Lcom/huawei/openalliance/ad/ppskit/wo$2;-><init>(Lcom/huawei/openalliance/ad/ppskit/wo;Ljava/lang/String;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->a(Ljava/lang/Runnable;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.wo.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.wo$1)
.class Lcom/huawei/openalliance/ad/ppskit/wo$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/db/bean/UserCloseRecord;

.field final synthetic b:J

.field final synthetic c:Ljava/lang/String;

.field final synthetic d:Lcom/huawei/openalliance/ad/ppskit/wo;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/wo;Lcom/huawei/openalliance/ad/ppskit/db/bean/UserCloseRecord;JLjava/lang/String;)V
    .registers 6

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/wo$1;->d:Lcom/huawei/openalliance/ad/ppskit/wo;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/wo$1;->a:Lcom/huawei/openalliance/ad/ppskit/db/bean/UserCloseRecord;

    iput-wide p3, p0, Lcom/huawei/openalliance/ad/ppskit/wo$1;->b:J

    iput-object p5, p0, Lcom/huawei/openalliance/ad/ppskit/wo$1;->c:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/wo$1;->d:Lcom/huawei/openalliance/ad/ppskit/wo;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/wo;->a(Lcom/huawei/openalliance/ad/ppskit/wo;)Lcom/huawei/openalliance/ad/ppskit/kq;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/wo$1;->a:Lcom/huawei/openalliance/ad/ppskit/db/bean/UserCloseRecord;

    invoke-interface {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/kq;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/UserCloseRecord;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/wo$1;->d:Lcom/huawei/openalliance/ad/ppskit/wo;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/wo;->a(Lcom/huawei/openalliance/ad/ppskit/wo;)Lcom/huawei/openalliance/ad/ppskit/kq;

    move-result-object v0

    iget-wide v1, p0, Lcom/huawei/openalliance/ad/ppskit/wo$1;->b:J

    invoke-interface {v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/kq;->a(J)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/wo$1;->d:Lcom/huawei/openalliance/ad/ppskit/wo;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/wo$1;->c:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/wo;->a(Lcom/huawei/openalliance/ad/ppskit/wo;Ljava/lang/String;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.wo.AnonymousClass2 (com.huawei.openalliance.ad.ppskit.wo$2)
.class Lcom/huawei/openalliance/ad/ppskit/wo$2;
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

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/wo;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/wo;Ljava/lang/String;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/wo$2;->b:Lcom/huawei/openalliance/ad/ppskit/wo;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/wo$2;->a:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    const-string v0, "yyyy-MM-dd"

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/wo$2;->b:Lcom/huawei/openalliance/ad/ppskit/wo;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/wo;->b(Lcom/huawei/openalliance/ad/ppskit/wo;)Lcom/huawei/openalliance/ad/ppskit/kl;

    move-result-object v1

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/wo$2;->a:Ljava/lang/String;

    invoke-interface {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/kl;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2f

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/wo$2;->b:Lcom/huawei/openalliance/ad/ppskit/wo;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/wo;->b(Lcom/huawei/openalliance/ad/ppskit/wo;)Lcom/huawei/openalliance/ad/ppskit/kl;

    move-result-object v1

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/wo$2;->a:Ljava/lang/String;

    invoke-interface {v1, v2, v0}, Lcom/huawei/openalliance/ad/ppskit/kl;->d(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/wo$2;->b:Lcom/huawei/openalliance/ad/ppskit/wo;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/wo;->b(Lcom/huawei/openalliance/ad/ppskit/wo;)Lcom/huawei/openalliance/ad/ppskit/kl;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/wo$2;->a:Ljava/lang/String;

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/kl;->b(Ljava/lang/String;I)V

    :cond_2f
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/wo$2;->b:Lcom/huawei/openalliance/ad/ppskit/wo;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/wo;->b(Lcom/huawei/openalliance/ad/ppskit/wo;)Lcom/huawei/openalliance/ad/ppskit/kl;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/wo$2;->a:Ljava/lang/String;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/wo$2;->b:Lcom/huawei/openalliance/ad/ppskit/wo;

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/wo;->b(Lcom/huawei/openalliance/ad/ppskit/wo;)Lcom/huawei/openalliance/ad/ppskit/kl;

    move-result-object v2

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/wo$2;->a:Ljava/lang/String;

    invoke-interface {v2, v3}, Lcom/huawei/openalliance/ad/ppskit/kl;->u(Ljava/lang/String;)I

    move-result v2

    add-int/lit8 v2, v2, 0x1

    invoke-interface {v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/kl;->b(Ljava/lang/String;I)V

    return-void
.end method
