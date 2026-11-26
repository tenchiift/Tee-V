###### Class com.huawei.openalliance.ad.ppskit.tb (com.huawei.openalliance.ad.ppskit.tb)
.class public abstract Lcom/huawei/openalliance/ad/ppskit/tb;
.super Ljava/lang/Object;


# instance fields
.field a:Lcom/huawei/openalliance/ad/ppskit/jx;

.field b:Landroid/content/Context;

.field c:Lcom/huawei/openalliance/ad/ppskit/vm;

.field protected d:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/vm;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/tb;->b:Landroid/content/Context;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/handlers/m;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/handlers/m;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/tb;->a:Lcom/huawei/openalliance/ad/ppskit/jx;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/tb;->c:Lcom/huawei/openalliance/ad/ppskit/vm;

    return-void
.end method

.method public static a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/vm;Z)Lcom/huawei/openalliance/ad/ppskit/tb;
    .registers 3

    if-eqz p2, :cond_8

    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/tv;

    invoke-direct {p2, p0, p1}, Lcom/huawei/openalliance/ad/ppskit/tv;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/vm;)V

    return-object p2

    :cond_8
    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/tu;

    invoke-direct {p2, p0, p1}, Lcom/huawei/openalliance/ad/ppskit/tu;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/vm;)V

    return-object p2
.end method

.method private a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MediaFile;)V
    .registers 4

    if-nez p1, :cond_3

    return-void

    :cond_3
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/tb;->b:Landroid/content/Context;

    const-string v1, "normal"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/im;->a(Landroid/content/Context;Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/ip;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/tb;->b:Landroid/content/Context;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MediaFile;->e()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/ip;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Lcom/huawei/openalliance/ad/ppskit/ip;->j(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/tb;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MediaFile;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/tb;->a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MediaFile;)V

    return-void
.end method


# virtual methods
.method public a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/tb;->b:Landroid/content/Context;

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;

    move-result-object p1

    return-object p1
.end method

.method public a(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/tb;->d:Ljava/lang/String;

    return-void
.end method

.method public a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;)V
    .registers 4

    if-nez p2, :cond_a

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/tb;->c:Lcom/huawei/openalliance/ad/ppskit/vm;

    const/16 p2, 0x320

    invoke-interface {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/vm;->a(I)V

    return-void

    :cond_a
    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;->e()Ljava/util/List;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lcom/huawei/openalliance/ad/ppskit/tb;->a(Ljava/lang/String;Ljava/util/List;)V

    invoke-virtual {p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/tb;->b(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;)V

    return-void
.end method

.method public a(Ljava/lang/String;Ljava/util/List;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result v0

    if-nez v0, :cond_f

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/tb$1;

    invoke-direct {v0, p0, p2, p1}, Lcom/huawei/openalliance/ad/ppskit/tb$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/tb;Ljava/util/List;Ljava/lang/String;)V

    const/4 p1, 0x0

    invoke-static {v0, p1, p1}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->a(Ljava/lang/Runnable;IZ)V

    :cond_f
    return-void
.end method

.method public b(Ljava/lang/String;Ljava/util/List;)Ljava/util/Map;
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Precontent;",
            ">;)",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;",
            ">;>;"
        }
    .end annotation

    new-instance v0, Ljava/util/HashMap;

    const/4 v1, 0x4

    invoke-direct {v0, v1}, Ljava/util/HashMap;-><init>(I)V

    if-nez p2, :cond_9

    goto :goto_64

    :cond_9
    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/tb;->b:Landroid/content/Context;

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/utils/cw;->c(Landroid/content/Context;)[B

    move-result-object v2

    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_13
    :goto_13
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_64

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Precontent;

    if-eqz v3, :cond_13

    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/tb;->d:Ljava/lang/String;

    invoke-virtual {v3}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Precontent;->a()Ljava/lang/String;

    move-result-object v5

    const/16 v6, 0x3c

    invoke-static {p1, v4, v5, v3, v6}, Lcom/huawei/openalliance/ad/ppskit/tr;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Precontent;I)Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    move-result-object v4

    invoke-virtual {v4, v2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/a;->a([B)V

    new-instance v5, Lcom/huawei/openalliance/ad/ppskit/tb$2;

    invoke-direct {v5, p0, v4}, Lcom/huawei/openalliance/ad/ppskit/tb$2;-><init>(Lcom/huawei/openalliance/ad/ppskit/tb;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    invoke-static {v5}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->a(Ljava/lang/Runnable;)V

    invoke-virtual {v3}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Precontent;->a()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_4a

    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6, v1}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {v0, v5, v6}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_4a
    invoke-virtual {v0, v5}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    new-instance v6, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;

    invoke-direct {v6, v3}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;-><init>(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Precontent;)V

    invoke-virtual {v6}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;->c()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;

    move-result-object v3

    if-nez v3, :cond_5c

    goto :goto_13

    :cond_5c
    invoke-virtual {p0, v4}, Lcom/huawei/openalliance/ad/ppskit/tb;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;

    move-result-object v3

    invoke-interface {v5, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_13

    :cond_64
    :goto_64
    return-object v0
.end method

.method public abstract b(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;)V
.end method

###### Class com.huawei.openalliance.ad.ppskit.tb.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.tb$1)
.class Lcom/huawei/openalliance/ad/ppskit/tb$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljava/util/List;

.field final synthetic b:Ljava/lang/String;

.field final synthetic c:Lcom/huawei/openalliance/ad/ppskit/tb;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/tb;Ljava/util/List;Ljava/lang/String;)V
    .registers 4

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/tb$1;->c:Lcom/huawei/openalliance/ad/ppskit/tb;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/tb$1;->a:Ljava/util/List;

    iput-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/tb$1;->b:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 7

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/tb$1;->a:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_70

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/tb$1;->c:Lcom/huawei/openalliance/ad/ppskit/tb;

    iget-object v2, v2, Lcom/huawei/openalliance/ad/ppskit/tb;->a:Lcom/huawei/openalliance/ad/ppskit/jx;

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/tb$1;->b:Ljava/lang/String;

    invoke-interface {v2, v3, v1}, Lcom/huawei/openalliance/ad/ppskit/jx;->b(Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;

    move-result-object v2

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result v3

    if-eqz v3, :cond_23

    goto :goto_70

    :cond_23
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_27
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_64

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    if-eqz v3, :cond_27

    invoke-virtual {v3}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->d()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;

    move-result-object v3

    if-eqz v3, :cond_27

    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/tb$1;->c:Lcom/huawei/openalliance/ad/ppskit/tb;

    invoke-virtual {v3}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;->s()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MediaFile;

    move-result-object v5

    invoke-static {v4, v5}, Lcom/huawei/openalliance/ad/ppskit/tb;->a(Lcom/huawei/openalliance/ad/ppskit/tb;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MediaFile;)V

    invoke-virtual {v3}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;->v()Ljava/util/List;

    move-result-object v3

    invoke-static {v3}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result v4

    if-nez v4, :cond_27

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_52
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_27

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MediaFile;

    iget-object v5, p0, Lcom/huawei/openalliance/ad/ppskit/tb$1;->c:Lcom/huawei/openalliance/ad/ppskit/tb;

    invoke-static {v5, v4}, Lcom/huawei/openalliance/ad/ppskit/tb;->a(Lcom/huawei/openalliance/ad/ppskit/tb;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MediaFile;)V

    goto :goto_52

    :cond_64
    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/tb$1;->c:Lcom/huawei/openalliance/ad/ppskit/tb;

    iget-object v2, v2, Lcom/huawei/openalliance/ad/ppskit/tb;->a:Lcom/huawei/openalliance/ad/ppskit/jx;

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/tb$1;->b:Ljava/lang/String;

    const-string v4, "deleteInValidContent"

    invoke-interface {v2, v3, v1, v4}, Lcom/huawei/openalliance/ad/ppskit/jx;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_6

    :cond_70
    :goto_70
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.tb.AnonymousClass2 (com.huawei.openalliance.ad.ppskit.tb$2)
.class Lcom/huawei/openalliance/ad/ppskit/tb$2;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/tb;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/tb;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/tb$2;->b:Lcom/huawei/openalliance/ad/ppskit/tb;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/tb$2;->a:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/tb$2;->b:Lcom/huawei/openalliance/ad/ppskit/tb;

    iget-object v0, v0, Lcom/huawei/openalliance/ad/ppskit/tb;->a:Lcom/huawei/openalliance/ad/ppskit/jx;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/tb$2;->a:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-interface {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/jx;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.tb.a (com.huawei.openalliance.ad.ppskit.tb$a)
.class Lcom/huawei/openalliance/ad/ppskit/tb$a;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/io/Serializable;
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/io/Serializable;",
        "Ljava/util/Comparator<",
        "Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;",
        ">;"
    }
.end annotation


# static fields
.field private static final a:J = 0x134159cL


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;)I
    .registers 4

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;->x()I

    move-result v0

    if-lez v0, :cond_13

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;->x()I

    move-result p1

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;->x()I

    move-result p2

    if-le p1, p2, :cond_11

    goto :goto_13

    :cond_11
    const/4 p1, 0x1

    return p1

    :cond_13
    :goto_13
    const/4 p1, -0x1

    return p1
.end method

.method public synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 3

    check-cast p1, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;

    check-cast p2, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;

    invoke-virtual {p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/tb$a;->a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;)I

    move-result p1

    return p1
.end method
