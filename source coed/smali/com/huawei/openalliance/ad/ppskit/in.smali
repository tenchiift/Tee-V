###### Class com.huawei.openalliance.ad.ppskit.in (com.huawei.openalliance.ad.ppskit.in)
.class public Lcom/huawei/openalliance/ad/ppskit/in;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/is;


# static fields
.field private static final a:Ljava/lang/String; = "DiskCacheFileOperation"


# instance fields
.field private b:Landroid/content/Context;

.field private c:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/in;->b:Landroid/content/Context;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/in;->c:Ljava/lang/String;

    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/in;)Ljava/lang/String;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/in;->c:Ljava/lang/String;

    return-object p0
.end method

.method public static synthetic b(Lcom/huawei/openalliance/ad/ppskit/in;)Landroid/content/Context;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/in;->b:Landroid/content/Context;

    return-object p0
.end method

.method private c(Ljava/lang/String;)V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/in;->b:Landroid/content/Context;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/in;->c:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/ip;->a(Landroid/content/Context;Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    :try_start_8
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v0, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "arzip"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/ao;->h(Ljava/lang/String;)V
    :try_end_28
    .catchall {:try_start_8 .. :try_end_28} :catchall_29

    return-void

    :catchall_29
    move-exception p1

    const-string v0, "DiskCacheFileOperation"

    const-string v1, "Exception delete ar unzip dir:"

    invoke-static {v1, v0, p1}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method


# virtual methods
.method public a(Ljava/lang/String;)I
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/in;->b:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/handlers/o;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/handlers/o;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/in;->c:Ljava/lang/String;

    invoke-interface {v0, p1, v1}, Lcom/huawei/openalliance/ad/ppskit/jy;->b(Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result v0

    if-nez v0, :cond_27

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_27

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentResource;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentResource;->j()I

    move-result p1

    return p1

    :cond_27
    const/4 p1, 0x0

    return p1
.end method

.method public a(Ljava/lang/String;I)V
    .registers 4

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/in$3;

    invoke-direct {v0, p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/in$3;-><init>(Lcom/huawei/openalliance/ad/ppskit/in;Ljava/lang/String;I)V

    const/16 p1, 0xa

    const/4 p2, 0x0

    invoke-static {v0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->a(Ljava/lang/Runnable;IZ)V

    return-void
.end method

.method public a(Ljava/lang/String;J)V
    .registers 5

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/in$2;

    invoke-direct {v0, p0, p1, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/in$2;-><init>(Lcom/huawei/openalliance/ad/ppskit/in;Ljava/lang/String;J)V

    const/16 p1, 0xa

    const/4 p2, 0x0

    invoke-static {v0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->a(Ljava/lang/Runnable;IZ)V

    return-void
.end method

.method public a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentResource;)V
    .registers 4

    if-eqz p2, :cond_d

    new-instance p1, Lcom/huawei/openalliance/ad/ppskit/in$1;

    invoke-direct {p1, p0, p2}, Lcom/huawei/openalliance/ad/ppskit/in$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/in;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentResource;)V

    const/16 p2, 0xa

    const/4 v0, 0x0

    invoke-static {p1, p2, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->a(Ljava/lang/Runnable;IZ)V

    :cond_d
    return-void
.end method

.method public a(Ljava/lang/String;ZLjava/lang/String;)V
    .registers 9

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const-string v1, "DiskCacheFileOperation"

    if-eqz v0, :cond_e

    const-string p1, "fileName is empty"

    :goto_a
    invoke-static {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_e
    const/4 v0, 0x1

    new-array v2, v0, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p1, v2, v3

    const-string v3, "onFileRemoved: %s"

    invoke-static {v1, v3, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/in;->b:Landroid/content/Context;

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/handlers/o;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/handlers/o;

    move-result-object v2

    invoke-virtual {v2, p1, p3}, Lcom/huawei/openalliance/ad/ppskit/handlers/o;->b(Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;

    move-result-object v2

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result v3

    if-nez v3, :cond_8f

    const-string v3, "contentResources is not empty"

    invoke-static {v1, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz p2, :cond_3a

    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/av;

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/in;->b:Landroid/content/Context;

    invoke-direct {p2, v3}, Lcom/huawei/openalliance/ad/ppskit/av;-><init>(Landroid/content/Context;)V

    invoke-virtual {p2, v2}, Lcom/huawei/openalliance/ad/ppskit/av;->a(Ljava/util/List;)V

    :cond_3a
    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/in;->b:Landroid/content/Context;

    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/handlers/o;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/handlers/o;

    move-result-object p2

    invoke-virtual {p2, p1, p3}, Lcom/huawei/openalliance/ad/ppskit/handlers/o;->a(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_47
    :goto_47
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_8e

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentResource;

    const-string v3, "arzip"

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentResource;->i()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_68

    const-string v2, "AR deleteUnzipDir"

    invoke-static {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/in;->c(Ljava/lang/String;)V

    goto :goto_47

    :cond_68
    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentResource;->d()I

    move-result v3

    if-eq v3, v0, :cond_76

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentResource;->d()I

    move-result v3

    const/16 v4, 0x12

    if-ne v3, v4, :cond_47

    :cond_76
    const-string v3, "normal"

    invoke-static {p3, v3}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_47

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/in;->b:Landroid/content/Context;

    invoke-static {v3}, Lcom/huawei/openalliance/ad/ppskit/handlers/m;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/handlers/m;

    move-result-object v3

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentResource;->c()Ljava/lang/String;

    move-result-object v2

    const-string v4, "fileRemoved"

    invoke-virtual {v3, v2, v4}, Lcom/huawei/openalliance/ad/ppskit/handlers/m;->c(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_47

    :cond_8e
    return-void

    :cond_8f
    const-string p1, "contentResources is empty"

    goto/16 :goto_a
.end method

.method public b(Ljava/lang/String;)Ljava/util/List;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentResource;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/in;->b:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/handlers/o;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/handlers/o;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/in;->b:Landroid/content/Context;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/handlers/ConfigSpHandler;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/jw;

    move-result-object v1

    invoke-interface {v1}, Lcom/huawei/openalliance/ad/ppskit/jw;->S()I

    move-result v1

    const/4 v2, 0x1

    if-ne v2, v1, :cond_18

    invoke-interface {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/jy;->c(Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    return-object p1

    :cond_18
    invoke-interface {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/jy;->a(Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public b(Ljava/lang/String;I)V
    .registers 4

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/in$4;

    invoke-direct {v0, p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/in$4;-><init>(Lcom/huawei/openalliance/ad/ppskit/in;Ljava/lang/String;I)V

    const/16 p1, 0xa

    const/4 p2, 0x0

    invoke-static {v0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->a(Ljava/lang/Runnable;IZ)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.in.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.in$1)
.class Lcom/huawei/openalliance/ad/ppskit/in$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentResource;

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/in;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/in;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentResource;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/in$1;->b:Lcom/huawei/openalliance/ad/ppskit/in;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/in$1;->a:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentResource;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/in$1;->b:Lcom/huawei/openalliance/ad/ppskit/in;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/in;->b(Lcom/huawei/openalliance/ad/ppskit/in;)Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/handlers/o;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/handlers/o;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/in$1;->a:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentResource;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/in$1;->b:Lcom/huawei/openalliance/ad/ppskit/in;

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/in;->a(Lcom/huawei/openalliance/ad/ppskit/in;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/handlers/o;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentResource;Ljava/lang/String;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.in.AnonymousClass2 (com.huawei.openalliance.ad.ppskit.in$2)
.class Lcom/huawei/openalliance/ad/ppskit/in$2;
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

.field final synthetic b:J

.field final synthetic c:Lcom/huawei/openalliance/ad/ppskit/in;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/in;Ljava/lang/String;J)V
    .registers 5

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/in$2;->c:Lcom/huawei/openalliance/ad/ppskit/in;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/in$2;->a:Ljava/lang/String;

    iput-wide p3, p0, Lcom/huawei/openalliance/ad/ppskit/in$2;->b:J

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 7

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/in$2;->c:Lcom/huawei/openalliance/ad/ppskit/in;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/in;->b(Lcom/huawei/openalliance/ad/ppskit/in;)Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/handlers/o;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/handlers/o;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/in$2;->a:Ljava/lang/String;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/in$2;->c:Lcom/huawei/openalliance/ad/ppskit/in;

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/in;->a(Lcom/huawei/openalliance/ad/ppskit/in;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/jy;->b(Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;

    move-result-object v1

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result v2

    if-nez v2, :cond_35

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_20
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_32

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentResource;

    iget-wide v4, p0, Lcom/huawei/openalliance/ad/ppskit/in$2;->b:J

    invoke-virtual {v3, v4, v5}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentResource;->a(J)V

    goto :goto_20

    :cond_32
    invoke-interface {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/jy;->c(Ljava/util/List;)V

    :cond_35
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.in.AnonymousClass3 (com.huawei.openalliance.ad.ppskit.in$3)
.class Lcom/huawei/openalliance/ad/ppskit/in$3;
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

.field final synthetic b:I

.field final synthetic c:Lcom/huawei/openalliance/ad/ppskit/in;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/in;Ljava/lang/String;I)V
    .registers 4

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/in$3;->c:Lcom/huawei/openalliance/ad/ppskit/in;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/in$3;->a:Ljava/lang/String;

    iput p3, p0, Lcom/huawei/openalliance/ad/ppskit/in$3;->b:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/in$3;->c:Lcom/huawei/openalliance/ad/ppskit/in;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/in;->b(Lcom/huawei/openalliance/ad/ppskit/in;)Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/handlers/o;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/handlers/o;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/in$3;->a:Ljava/lang/String;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/in$3;->c:Lcom/huawei/openalliance/ad/ppskit/in;

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/in;->a(Lcom/huawei/openalliance/ad/ppskit/in;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/jy;->b(Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;

    move-result-object v1

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result v2

    if-nez v2, :cond_35

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_20
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_32

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentResource;

    iget v4, p0, Lcom/huawei/openalliance/ad/ppskit/in$3;->b:I

    invoke-virtual {v3, v4}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentResource;->b(I)V

    goto :goto_20

    :cond_32
    invoke-interface {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/jy;->c(Ljava/util/List;)V

    :cond_35
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.in.AnonymousClass4 (com.huawei.openalliance.ad.ppskit.in$4)
.class Lcom/huawei/openalliance/ad/ppskit/in$4;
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

.field final synthetic b:I

.field final synthetic c:Lcom/huawei/openalliance/ad/ppskit/in;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/in;Ljava/lang/String;I)V
    .registers 4

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/in$4;->c:Lcom/huawei/openalliance/ad/ppskit/in;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/in$4;->a:Ljava/lang/String;

    iput p3, p0, Lcom/huawei/openalliance/ad/ppskit/in$4;->b:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/in$4;->c:Lcom/huawei/openalliance/ad/ppskit/in;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/in;->b(Lcom/huawei/openalliance/ad/ppskit/in;)Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/handlers/o;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/handlers/o;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/in$4;->a:Ljava/lang/String;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/in$4;->c:Lcom/huawei/openalliance/ad/ppskit/in;

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/in;->a(Lcom/huawei/openalliance/ad/ppskit/in;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/jy;->b(Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;

    move-result-object v1

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result v2

    if-nez v2, :cond_35

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_20
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_32

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentResource;

    iget v4, p0, Lcom/huawei/openalliance/ad/ppskit/in$4;->b:I

    invoke-virtual {v3, v4}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentResource;->e(I)V

    goto :goto_20

    :cond_32
    invoke-interface {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/jy;->c(Ljava/util/List;)V

    :cond_35
    return-void
.end method
