###### Class com.huawei.openalliance.ad.ppskit.br (com.huawei.openalliance.ad.ppskit.br)
.class public abstract Lcom/huawei/openalliance/ad/ppskit/br;
.super Lcom/huawei/openalliance/ad/ppskit/bp;


# static fields
.field protected static final c:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;",
            ">;>;"
        }
    .end annotation
.end field

.field protected static final d:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;",
            ">;>;"
        }
    .end annotation
.end field

.field protected static volatile e:Z = false

.field private static final f:Ljava/lang/String; = "CmdBasePlacementReq"


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lj$/util/concurrent/ConcurrentHashMap;

    const/4 v1, 0x4

    invoke-direct {v0, v1}, Lj$/util/concurrent/ConcurrentHashMap;-><init>(I)V

    sput-object v0, Lcom/huawei/openalliance/ad/ppskit/br;->c:Ljava/util/Map;

    new-instance v0, Lj$/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0, v1}, Lj$/util/concurrent/ConcurrentHashMap;-><init>(I)V

    sput-object v0, Lcom/huawei/openalliance/ad/ppskit/br;->d:Ljava/util/Map;

    const/4 v0, 0x0

    sput-boolean v0, Lcom/huawei/openalliance/ad/ppskit/br;->e:Z

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/bp;-><init>(Ljava/lang/String;)V

    return-void
.end method

.method public static a(Landroid/content/Context;Ljava/lang/String;I)V
    .registers 5

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/br;->c:Ljava/util/Map;

    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/br;->d:Ljava/util/Map;

    invoke-static {p0, p1, p2, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/br;->a(Landroid/content/Context;Ljava/lang/String;ILjava/util/Map;Ljava/util/Map;)V

    return-void
.end method

.method public static a(Landroid/content/Context;Ljava/lang/String;ILjava/util/Map;Ljava/util/Map;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/String;",
            "I",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;",
            ">;>;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;",
            ">;>;)V"
        }
    .end annotation

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "startCache:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CmdBasePlacementReq"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/iz;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/iz;

    move-result-object v0

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/download/e;->a(Ljava/lang/Integer;)V

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/iz;->i()V

    const/4 v0, 0x1

    if-eqz p3, :cond_2a

    invoke-interface {p3}, Ljava/util/Map;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_33

    :cond_2a
    if-eqz p4, :cond_3b

    invoke-interface {p4}, Ljava/util/Map;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_33

    goto :goto_3b

    :cond_33
    const/4 v1, 0x0

    invoke-static {p0, p1, p3, p2, v1}, Lcom/huawei/openalliance/ad/ppskit/br;->a(Landroid/content/Context;Ljava/lang/String;Ljava/util/Map;IZ)V

    invoke-static {p0, p1, p4, p2, v0}, Lcom/huawei/openalliance/ad/ppskit/br;->a(Landroid/content/Context;Ljava/lang/String;Ljava/util/Map;IZ)V

    return-void

    :cond_3b
    :goto_3b
    sput-boolean v0, Lcom/huawei/openalliance/ad/ppskit/br;->e:Z

    return-void
.end method

.method public static a(Landroid/content/Context;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MediaFile;IZLjava/lang/String;Ljava/lang/String;Ljava/lang/Integer;)V
    .registers 18

    if-eqz p2, :cond_68

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MediaFile;->e()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_68

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MediaFile;->d()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-lez v4, :cond_68

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MediaFile;->e()Ljava/lang/String;

    move-result-object v0

    const-string v1, "content://"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    const-string v1, "CmdBasePlacementReq"

    if-eqz v0, :cond_2a

    const-string p0, "don\'t download local file path"

    invoke-static {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_2a
    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/af;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kl;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/kl;->c(Ljava/lang/String;)I

    move-result p1

    int-to-long v2, p1

    const-wide/16 v4, 0x400

    mul-long v2, v2, v4

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MediaFile;->j()Z

    move-result p1

    if-eqz p1, :cond_57

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MediaFile;->d()J

    move-result-wide v4

    cmp-long p1, v4, v2

    if-lez p1, :cond_57

    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "don\'t download image file size bigger than:"

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_57
    new-instance v2, Lcom/huawei/openalliance/ad/ppskit/br$1;

    move-object v9, p0

    move-object v3, p2

    move v5, p3

    move v4, p4

    move-object v6, p5

    move-object/from16 v7, p6

    move-object/from16 v8, p7

    invoke-direct/range {v2 .. v9}, Lcom/huawei/openalliance/ad/ppskit/br$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MediaFile;ZILjava/lang/String;Ljava/lang/String;Ljava/lang/Integer;Landroid/content/Context;)V

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->d(Ljava/lang/Runnable;)V

    :cond_68
    return-void
.end method

.method public static a(Landroid/content/Context;Ljava/lang/String;Ljava/util/Map;IZ)V
    .registers 22
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;",
            ">;>;IZ)V"
        }
    .end annotation

    if-eqz p2, :cond_a7

    invoke-interface/range {p2 .. p2}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_a

    goto/16 :goto_a7

    :cond_a
    invoke-interface/range {p2 .. p2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_12
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_a7

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    new-instance v2, Ljava/util/ArrayList;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Collection;

    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    move-object v9, v1

    check-cast v9, Ljava/lang/String;

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result v1

    if-nez v1, :cond_12

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v11, 0x0

    const/4 v12, 0x0

    :goto_3c
    if-ge v12, v1, :cond_12

    invoke-virtual {v2, v12}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    move-object v13, v3

    check-cast v13, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;

    if-nez v13, :cond_48

    goto :goto_a4

    :cond_48
    invoke-virtual {v13}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;->i()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v13}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;->e()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;

    move-result-object v3

    if-eqz v3, :cond_a4

    if-eqz p4, :cond_91

    invoke-virtual {v3}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;->v()Ljava/util/List;

    move-result-object v4

    if-nez v4, :cond_68

    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v3}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;->s()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MediaFile;

    move-result-object v3

    if-eqz v3, :cond_68

    invoke-virtual {v4, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_68
    move-object v14, v4

    invoke-static {v14}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result v3

    if-nez v3, :cond_a4

    invoke-interface {v14}, Ljava/util/List;->size()I

    move-result v15

    const/4 v3, 0x0

    :goto_74
    if-ge v3, v15, :cond_a4

    invoke-interface {v14, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    move-object v5, v4

    check-cast v5, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MediaFile;

    invoke-virtual {v13}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;->ai()Ljava/lang/Integer;

    move-result-object v10

    move-object/from16 v4, p1

    move/from16 v6, p3

    move/from16 v7, p4

    move/from16 v16, v3

    move-object/from16 v3, p0

    invoke-static/range {v3 .. v10}, Lcom/huawei/openalliance/ad/ppskit/br;->a(Landroid/content/Context;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MediaFile;IZLjava/lang/String;Ljava/lang/String;Ljava/lang/Integer;)V

    add-int/lit8 v3, v16, 0x1

    goto :goto_74

    :cond_91
    invoke-virtual {v3}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;->s()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MediaFile;

    move-result-object v5

    invoke-virtual {v13}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;->ai()Ljava/lang/Integer;

    move-result-object v10

    move-object/from16 v3, p0

    move-object/from16 v4, p1

    move/from16 v6, p3

    move/from16 v7, p4

    invoke-static/range {v3 .. v10}, Lcom/huawei/openalliance/ad/ppskit/br;->a(Landroid/content/Context;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MediaFile;IZLjava/lang/String;Ljava/lang/String;Ljava/lang/Integer;)V

    :cond_a4
    :goto_a4
    add-int/lit8 v12, v12, 0x1

    goto :goto_3c

    :cond_a7
    :goto_a7
    return-void
.end method

.method public static c()V
    .registers 1

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/br;->c:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/br;->d:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.br.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.br$1)
.class final Lcom/huawei/openalliance/ad/ppskit/br$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MediaFile;

.field final synthetic b:Z

.field final synthetic c:I

.field final synthetic d:Ljava/lang/String;

.field final synthetic e:Ljava/lang/String;

.field final synthetic f:Ljava/lang/Integer;

.field final synthetic g:Landroid/content/Context;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MediaFile;ZILjava/lang/String;Ljava/lang/String;Ljava/lang/Integer;Landroid/content/Context;)V
    .registers 8

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/br$1;->a:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MediaFile;

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/ppskit/br$1;->b:Z

    iput p3, p0, Lcom/huawei/openalliance/ad/ppskit/br$1;->c:I

    iput-object p4, p0, Lcom/huawei/openalliance/ad/ppskit/br$1;->d:Ljava/lang/String;

    iput-object p5, p0, Lcom/huawei/openalliance/ad/ppskit/br$1;->e:Ljava/lang/String;

    iput-object p6, p0, Lcom/huawei/openalliance/ad/ppskit/br$1;->f:Ljava/lang/Integer;

    iput-object p7, p0, Lcom/huawei/openalliance/ad/ppskit/br$1;->g:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 18

    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/huawei/openalliance/ad/ppskit/br$1;->a:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MediaFile;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MediaFile;->e()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/dp;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    new-array v3, v2, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object v1, v3, v4

    const-string v1, "CmdBasePlacementReq"

    const-string v5, "download media:%s"

    invoke-static {v1, v5, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-boolean v1, v0, Lcom/huawei/openalliance/ad/ppskit/br$1;->b:Z

    if-eqz v1, :cond_28

    iget-object v1, v0, Lcom/huawei/openalliance/ad/ppskit/br$1;->a:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MediaFile;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MediaFile;->h()I

    move-result v1

    if-ne v2, v1, :cond_26

    goto :goto_28

    :cond_26
    const/4 v11, 0x0

    goto :goto_29

    :cond_28
    :goto_28
    const/4 v11, 0x1

    :goto_29
    new-instance v5, Lcom/huawei/openalliance/ad/ppskit/ix;

    iget-object v1, v0, Lcom/huawei/openalliance/ad/ppskit/br$1;->a:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MediaFile;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MediaFile;->e()Ljava/lang/String;

    move-result-object v6

    iget-object v1, v0, Lcom/huawei/openalliance/ad/ppskit/br$1;->a:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MediaFile;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MediaFile;->d()J

    move-result-wide v7

    long-to-int v7, v7

    iget-object v1, v0, Lcom/huawei/openalliance/ad/ppskit/br$1;->a:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MediaFile;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MediaFile;->g()I

    move-result v1

    if-nez v1, :cond_42

    const/4 v8, 0x1

    goto :goto_43

    :cond_42
    const/4 v8, 0x0

    :goto_43
    iget-object v1, v0, Lcom/huawei/openalliance/ad/ppskit/br$1;->a:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MediaFile;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MediaFile;->f()Ljava/lang/String;

    move-result-object v9

    iget v1, v0, Lcom/huawei/openalliance/ad/ppskit/br$1;->c:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    iget-object v13, v0, Lcom/huawei/openalliance/ad/ppskit/br$1;->d:Ljava/lang/String;

    iget-object v14, v0, Lcom/huawei/openalliance/ad/ppskit/br$1;->e:Ljava/lang/String;

    const/16 v15, 0x3c

    iget-boolean v1, v0, Lcom/huawei/openalliance/ad/ppskit/br$1;->b:Z

    const/4 v12, 0x0

    move/from16 v16, v1

    invoke-direct/range {v5 .. v16}, Lcom/huawei/openalliance/ad/ppskit/ix;-><init>(Ljava/lang/String;IZLjava/lang/String;Ljava/lang/Integer;ZILjava/lang/String;Ljava/lang/String;IZ)V

    iget-object v1, v0, Lcom/huawei/openalliance/ad/ppskit/br$1;->f:Ljava/lang/Integer;

    invoke-virtual {v5, v1}, Lcom/huawei/openalliance/ad/ppskit/ix;->a(Ljava/lang/Integer;)V

    iget-object v1, v0, Lcom/huawei/openalliance/ad/ppskit/br$1;->g:Landroid/content/Context;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/iz;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/iz;

    move-result-object v1

    invoke-virtual {v1, v5}, Lcom/huawei/openalliance/ad/ppskit/iz;->a(Lcom/huawei/openalliance/ad/ppskit/ix;)Lcom/huawei/openalliance/ad/ppskit/ja;

    return-void
.end method
