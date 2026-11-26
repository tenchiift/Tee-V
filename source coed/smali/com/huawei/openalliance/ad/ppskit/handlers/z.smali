###### Class com.huawei.openalliance.ad.ppskit.handlers.z (com.huawei.openalliance.ad.ppskit.handlers.z)
.class public Lcom/huawei/openalliance/ad/ppskit/handlers/z;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/kg;


# static fields
.field static final a:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field static final b:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private static final c:Ljava/lang/String; = "z"

.field private static d:Lcom/huawei/openalliance/ad/ppskit/kg; = null

.field private static final e:[B

.field private static final f:I = 0x1

.field private static final g:I = 0x0

.field private static final h:I = 0x0

.field private static final i:I = 0x1

.field private static final j:I = 0x2


# instance fields
.field private k:Landroid/content/Context;

.field private l:Lcom/huawei/openalliance/ad/ppskit/kl;

.field private m:Lcom/huawei/openalliance/ad/ppskit/kj;

.field private n:Lcom/huawei/openalliance/ad/ppskit/od;

.field private o:Lcom/huawei/openalliance/ad/ppskit/of;

.field private p:I

.field private q:I

.field private r:Z

.field private final s:[B

.field private final t:[B


# direct methods
.method static constructor <clinit>()V
    .registers 5

    const/4 v0, 0x0

    new-array v0, v0, [B

    sput-object v0, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->e:[B

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->a:Ljava/util/Map;

    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    sput-object v1, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->b:Ljava/util/Map;

    const/4 v2, 0x3

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const v3, 0x1d0c1bc

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v0, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/16 v3, 0x9

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const v4, 0x1d0c4dc

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v0, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const v0, 0x7c6a2c1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {v1, v2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const v0, 0x7c6a5dc

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {v1, v3, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    new-array v1, v0, [B

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->s:[B

    new-array v0, v0, [B

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->t:[B

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->k:Landroid/content/Context;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/handlers/af;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kl;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->l:Lcom/huawei/openalliance/ad/ppskit/kl;

    new-instance p1, Lcom/huawei/openalliance/ad/ppskit/handlers/z$1;

    invoke-direct {p1, p0, v0}, Lcom/huawei/openalliance/ad/ppskit/handlers/z$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/handlers/z;Landroid/content/Context;)V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->d(Ljava/lang/Runnable;)V

    return-void
.end method

.method private a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;Ljava/lang/String;)I
    .registers 3

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->b(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;)Z

    move-result p1

    if-nez p1, :cond_9

    const/16 p1, 0x9

    return p1

    :cond_9
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->l:Lcom/huawei/openalliance/ad/ppskit/kl;

    invoke-interface {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/kl;->bU(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_13

    const/4 p1, 0x7

    return p1

    :cond_13
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->k:Landroid/content/Context;

    const/4 p2, 0x1

    invoke-static {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/utils/f;->b(Landroid/content/Context;Z)I

    move-result p1

    if-ne p2, p1, :cond_1e

    const/4 p1, 0x6

    return p1

    :cond_1e
    const/4 p1, 0x0

    return p1
.end method

.method private a(ILcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdSlot30;
    .registers 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ImpEXs;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdSlot30;"
        }
    .end annotation

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdSlot30;

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->e()I

    move-result v2

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->f()I

    move-result v3

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->c()Z

    move-result v5

    move v4, p1

    move-object v1, p4

    invoke-direct/range {v0 .. v5}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdSlot30;-><init>(Ljava/lang/String;IIIZ)V

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->r()I

    move-result p1

    if-lez p1, :cond_20

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdSlot30;->a(Ljava/lang/Integer;)V

    :cond_20
    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->A()I

    move-result p1

    const/4 p4, 0x1

    if-lez p1, :cond_2f

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdSlot30;->f(Ljava/lang/Integer;)V

    goto :goto_43

    :cond_2f
    const/16 p1, 0x3c

    if-ne p1, v4, :cond_43

    const/16 p1, 0x12c

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdSlot30;->f(Ljava/lang/Integer;)V

    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdSlot30;->a(Ljava/lang/Integer;)V

    :cond_43
    :goto_43
    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->K()Ljava/util/List;

    move-result-object p1

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result v2

    if-nez v2, :cond_50

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdSlot30;->b(Ljava/util/List;)V

    :cond_50
    if-eq p4, v4, :cond_56

    const/16 p1, 0x12

    if-ne p1, v4, :cond_77

    :cond_56
    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->D()Ljava/lang/Integer;

    move-result-object p1

    if-eqz p1, :cond_5f

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdSlot30;->i(Ljava/lang/Integer;)V

    :cond_5f
    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->C()Ljava/lang/Integer;

    move-result-object p1

    if-eqz p1, :cond_68

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdSlot30;->h(Ljava/lang/Integer;)V

    :cond_68
    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->b()I

    move-result p1

    if-eq p1, p4, :cond_70

    if-nez p1, :cond_77

    :cond_70
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdSlot30;->j(Ljava/lang/Integer;)V

    :cond_77
    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->t()Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdSlot30;->b(Ljava/lang/Integer;)V

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->w()Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdSlot30;->c(Ljava/lang/Integer;)V

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->x()Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdSlot30;->d(Ljava/lang/Integer;)V

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->y()Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdSlot30;->e(Ljava/lang/Integer;)V

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->B()Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdSlot30;->g(Ljava/lang/Integer;)V

    invoke-static {p3}, Lcom/huawei/openalliance/ad/ppskit/utils/bv;->a(Ljava/util/Map;)Z

    move-result p1

    if-nez p1, :cond_b3

    invoke-interface {p3, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    if-eqz p1, :cond_b3

    invoke-interface {p3, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ImpEXs;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ImpEXs;->a()Ljava/util/List;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdSlot30;->a(Ljava/util/List;)V

    :cond_b3
    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->I()Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdSlot30;->k(Ljava/lang/Integer;)V

    invoke-static {p6}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->f(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->L()Ljava/lang/Integer;

    move-result-object p1

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/bp;->a(Ljava/lang/Integer;)Z

    move-result p1

    if-eqz p1, :cond_cc

    invoke-direct {p0, v1, p2, v0, v4}, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdSlot30;I)V

    return-object v0

    :cond_cc
    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->Q()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_de

    move-object v2, p2

    move-object v5, p5

    move-object v3, v0

    move-object v0, p0

    invoke-direct/range {v0 .. v6}, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdSlot30;ILjava/lang/String;Ljava/lang/Integer;)V

    move-object v0, v3

    :cond_de
    return-object v0
.end method

.method private a(Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions;)Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Options;
    .registers 4

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Options;

    invoke-direct {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Options;-><init>()V

    if-eqz p1, :cond_1c

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions;->c()Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Options;->a(Ljava/lang/Integer;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions;->d()Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Options;->b(Ljava/lang/Integer;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions;->t()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Options;->a(Ljava/lang/String;)V

    :cond_1c
    return-object v0
.end method

.method private a(Ljava/lang/String;ILcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/lang/String;I)Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;
    .registers 26
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "I",
            "Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            "I)",
            "Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;"
        }
    .end annotation

    move-object/from16 v2, p3

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->c:Ljava/lang/String;

    const-string v1, "prep req info"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct/range {p0 .. p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->d()Z

    move-result v0

    const/4 v11, 0x0

    if-eqz v0, :cond_17

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v2, v0}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->c(Ljava/lang/Integer;)V

    :cond_17
    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->q()Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions;

    move-result-object v12

    if-eqz v12, :cond_36

    invoke-virtual {v12}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions;->n()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v12}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions;->h()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v12}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions;->i()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v12}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions;->m()Ljava/util/Map;

    move-result-object v4

    invoke-virtual {v12}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions;->q()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/SearchInfo;

    move-result-object v5

    move-object v13, v0

    move-object v14, v1

    move-object v15, v3

    move-object v7, v5

    goto :goto_3c

    :cond_36
    const/4 v0, 0x0

    move-object v4, v0

    move-object v7, v4

    move-object v13, v7

    move-object v14, v13

    move-object v15, v14

    :goto_3c
    new-instance v3, Ljava/util/ArrayList;

    const/4 v0, 0x4

    invoke-direct {v3, v0}, Ljava/util/ArrayList;-><init>(I)V

    move-object/from16 v0, p0

    move-object/from16 v5, p1

    move/from16 v1, p2

    move-object/from16 v6, p7

    invoke-direct/range {v0 .. v6}, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->a(ILcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;Ljava/util/List;Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)V

    move-object v2, v3

    new-instance v5, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;

    iget-object v1, v0, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->k:Landroid/content/Context;

    invoke-virtual/range {p3 .. p3}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->e()I

    move-result v6

    move-object v3, v7

    invoke-virtual/range {p3 .. p3}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->f()I

    move-result v7

    invoke-virtual/range {p3 .. p3}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->d()I

    move-result v8

    iget-object v4, v0, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->l:Lcom/huawei/openalliance/ad/ppskit/kl;

    invoke-interface {v4}, Lcom/huawei/openalliance/ad/ppskit/kl;->c()Z

    move-result v9

    move-object/from16 v10, p1

    move-object/from16 v4, p5

    move-object v11, v0

    move-object v0, v5

    move-object/from16 v16, v14

    move-object/from16 v5, p6

    move-object v14, v3

    move-object/from16 v3, p4

    invoke-direct/range {v0 .. v10}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;-><init>(Landroid/content/Context;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;IIIZLjava/lang/String;)V

    if-eqz v14, :cond_7a

    invoke-virtual {v0, v14}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;->a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/SearchInfo;)V

    :cond_7a
    invoke-direct {v11, v12, v0}, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->a(Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions;Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;)V

    invoke-virtual {v0, v13}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;->f(Ljava/lang/String;)V

    move-object/from16 v2, p3

    move-object/from16 v1, v16

    invoke-direct {v11, v2, v1, v15, v0}, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->a(Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;)V

    invoke-direct {v11, v12}, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->a(Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions;)Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Options;

    move-result-object v1

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Options;->d()Z

    move-result v3

    if-eqz v3, :cond_94

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;->a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Options;)V

    :cond_94
    invoke-direct {v11, v10, v12, v0}, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions;Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;)Ljava/lang/Integer;

    move-result-object v3

    const/4 v6, 0x1

    if-eqz v12, :cond_b0

    invoke-virtual {v12}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions;->d()Ljava/lang/Integer;

    move-result-object v1

    if-eqz v1, :cond_b0

    invoke-virtual {v12}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions;->d()Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-ne v1, v6, :cond_b0

    const/4 v4, 0x1

    :goto_ac
    move-object v5, v0

    move-object v1, v10

    move-object v0, v11

    goto :goto_b2

    :cond_b0
    const/4 v4, 0x0

    goto :goto_ac

    :goto_b2
    invoke-direct/range {v0 .. v5}, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;Ljava/lang/Integer;ZLcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;)V

    move-object v10, v1

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->m()Z

    move-result v1

    xor-int/2addr v1, v6

    invoke-virtual {v5, v1}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;->d(I)V

    iget-object v1, v0, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->l:Lcom/huawei/openalliance/ad/ppskit/kl;

    invoke-interface {v1, v10}, Lcom/huawei/openalliance/ad/ppskit/kl;->h(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v5, v1}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;->c(Ljava/lang/String;)V

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->k()Z

    move-result v1

    if-eqz v1, :cond_dd

    const/4 v1, 0x2

    invoke-virtual {v5, v1}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;->c(I)V

    invoke-static/range {p8 .. p8}, Lcom/huawei/openalliance/ad/ppskit/utils/f;->b(I)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v5, v1}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;->e(Ljava/lang/Integer;)V

    goto :goto_e0

    :cond_dd
    invoke-virtual {v5, v6}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;->c(I)V

    :goto_e0
    invoke-direct {v0, v10, v2, v5}, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->b(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;)Ljava/util/Map;

    move-result-object v1

    invoke-virtual {v5, v1}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;->a(Ljava/util/Map;)V

    invoke-direct {v0, v10, v5}, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;)V

    invoke-direct {v0, v10, v2, v5}, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;)V

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->L()Ljava/lang/Integer;

    move-result-object v1

    if-eqz v1, :cond_fa

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->L()Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v5, v1}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;->f(Ljava/lang/Integer;)V

    :cond_fa
    return-object v5
.end method

.method public static a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kg;
    .registers 1

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->b(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kg;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/handlers/z;)Lcom/huawei/openalliance/ad/ppskit/kl;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->l:Lcom/huawei/openalliance/ad/ppskit/kl;

    return-object p0
.end method

.method private a(Ljava/lang/String;ILjava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;)Lcom/huawei/openalliance/ad/ppskit/net/http/Response;
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "I",
            "Ljava/lang/String;",
            "Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;",
            ")",
            "Lcom/huawei/openalliance/ad/ppskit/net/http/Response<",
            "Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x0

    if-nez p4, :cond_4

    return-object v0

    :cond_4
    invoke-virtual {p4}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;->k()Ljava/util/List;

    move-result-object v1

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result v2

    if-eqz v2, :cond_16

    sget-object p1, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->c:Ljava/lang/String;

    const-string p2, "slots is empty"

    invoke-static {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-object v0

    :cond_16
    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->a(Ljava/util/List;)Ljava/util/List;

    move-result-object v1

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result v2

    if-eqz v2, :cond_21

    return-object v0

    :cond_21
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->k:Landroid/content/Context;

    invoke-virtual {p4}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;->p()I

    move-result v2

    invoke-static {v0, p1, p2, v2, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/cr;->a(Landroid/content/Context;Ljava/lang/String;IILjava/util/List;)Z

    move-result p2

    if-eqz p2, :cond_3b

    sget-object p2, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->c:Ljava/lang/String;

    const-string v0, "request from ad rec engine"

    invoke-static {p2, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->k:Landroid/content/Context;

    invoke-static {p2, p1, p3, p4}, Lcom/huawei/openalliance/ad/ppskit/handlers/b;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;)Lcom/huawei/openalliance/ad/ppskit/net/http/Response;

    move-result-object p1

    return-object p1

    :cond_3b
    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->a(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/od;

    move-result-object p2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->l:Lcom/huawei/openalliance/ad/ppskit/kl;

    invoke-interface {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/kl;->aG(Ljava/lang/String;)Z

    move-result v0

    const-string v1, "3.4.66.300"

    invoke-direct {p0, p4, v1, p1, p3}, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->a(Lcom/huawei/openalliance/ad/ppskit/beans/base/ReqBean;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object p3

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/g;->a(Ljava/lang/String;)Ljava/util/Map;

    move-result-object p1

    invoke-interface {p2, v0, p4, p3, p1}, Lcom/huawei/openalliance/ad/ppskit/od;->a(ZLcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;Ljava/util/Map;Ljava/util/Map;)Lcom/huawei/openalliance/ad/ppskit/net/http/Response;

    move-result-object p1

    return-object p1
.end method

.method private a(Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;ILjava/lang/String;JLcom/huawei/openalliance/ad/ppskit/beans/metadata/AdTimeStatistics;Z)Lcom/huawei/openalliance/ad/ppskit/net/http/Response;
    .registers 32
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;",
            "I",
            "Ljava/lang/String;",
            "J",
            "Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdTimeStatistics;",
            "Z)",
            "Lcom/huawei/openalliance/ad/ppskit/net/http/Response<",
            "Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;",
            ">;"
        }
    .end annotation

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v13, p8

    const-string v15, "IllegalArgumentException:"

    const/4 v3, 0x2

    const/16 v16, 0x0

    const/16 v17, 0x1

    const/4 v4, 0x0

    move-object/from16 v5, p2

    move-object/from16 v6, p3

    move-object v7, v4

    move/from16 v4, p4

    :try_start_15
    invoke-direct {v1, v2, v4, v5, v6}, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->a(Ljava/lang/String;ILjava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;)Lcom/huawei/openalliance/ad/ppskit/net/http/Response;

    move-result-object v12
    :try_end_19
    .catch Ljava/lang/IllegalArgumentException; {:try_start_15 .. :try_end_19} :catch_19d
    .catch Ljava/lang/Exception; {:try_start_15 .. :try_end_19} :catch_14c
    .catchall {:try_start_15 .. :try_end_19} :catchall_49

    :try_start_19
    invoke-virtual {v6}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;->p()I

    move-result v0

    if-ne v0, v3, :cond_21

    const/4 v11, 0x1

    goto :goto_22

    :cond_21
    const/4 v11, 0x0

    :goto_22
    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->d()J

    move-result-wide v8

    sub-long v18, v8, p6

    invoke-virtual {v13, v8, v9}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdTimeStatistics;->e(J)V
    :try_end_2b
    .catch Ljava/lang/IllegalArgumentException; {:try_start_19 .. :try_end_2b} :catch_145
    .catch Ljava/lang/Exception; {:try_start_19 .. :try_end_2b} :catch_142
    .catchall {:try_start_19 .. :try_end_2b} :catchall_49

    if-eqz v12, :cond_59

    :try_start_2d
    invoke-virtual {v13}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdTimeStatistics;->c()J

    move-result-wide v8

    invoke-virtual {v13}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdTimeStatistics;->d()J

    move-result-wide v20

    sub-long v8, v8, v20

    invoke-virtual {v12, v8, v9}, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->d(J)V

    invoke-virtual {v12}, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->o()J

    move-result-wide v8

    invoke-virtual {v13, v8, v9}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdTimeStatistics;->f(J)V

    invoke-virtual {v12}, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->p()J

    move-result-wide v8

    invoke-virtual {v13, v8, v9}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdTimeStatistics;->g(J)V
    :try_end_48
    .catch Ljava/lang/IllegalArgumentException; {:try_start_2d .. :try_end_48} :catch_52
    .catch Ljava/lang/Exception; {:try_start_2d .. :try_end_48} :catch_4d
    .catchall {:try_start_2d .. :try_end_48} :catchall_49

    goto :goto_59

    :catchall_49
    move-exception v0

    move-object v15, v7

    goto/16 :goto_1eb

    :catch_4d
    move-exception v0

    :goto_4e
    move-object v15, v7

    :goto_4f
    move-object v4, v12

    goto/16 :goto_14f

    :catch_52
    move-exception v0

    move-object v4, v12

    move-object/from16 v20, v15

    :goto_56
    move-object v15, v7

    goto/16 :goto_1a2

    :cond_59
    :goto_59
    if-eqz v12, :cond_f0

    :try_start_5b
    invoke-virtual {v12}, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->b()Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_f0

    invoke-virtual {v12}, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->b()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;

    iget-object v8, v1, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->k:Landroid/content/Context;

    invoke-static {v8, v2, v0}, Lcom/huawei/openalliance/ad/ppskit/uw;->a(Landroid/content/Context;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;)V

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;->b()I

    move-result v6
    :try_end_70
    .catch Ljava/lang/IllegalArgumentException; {:try_start_5b .. :try_end_70} :catch_eb
    .catch Ljava/lang/Exception; {:try_start_5b .. :try_end_70} :catch_4d
    .catchall {:try_start_5b .. :try_end_70} :catchall_49

    const/16 v8, 0xc8

    if-eq v8, v6, :cond_9d

    :try_start_74
    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;->c()Ljava/lang/String;

    move-result-object v9

    sget-object v10, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->c:Ljava/lang/String;

    const-string v14, "ad failed, retcode: %s, reason: %s, requestId: %s."

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v20
    :try_end_80
    .catch Ljava/lang/IllegalArgumentException; {:try_start_74 .. :try_end_80} :catch_99
    .catch Ljava/lang/Exception; {:try_start_74 .. :try_end_80} :catch_95
    .catchall {:try_start_74 .. :try_end_80} :catchall_49

    const/16 v21, 0x2

    const/4 v3, 0x3

    :try_start_83
    new-array v3, v3, [Ljava/lang/Object;

    aput-object v20, v3, v16

    aput-object v9, v3, v17

    aput-object p5, v3, v21

    invoke-static {v10, v14, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_8e
    .catch Ljava/lang/IllegalArgumentException; {:try_start_83 .. :try_end_8e} :catch_8f
    .catch Ljava/lang/Exception; {:try_start_83 .. :try_end_8e} :catch_4d
    .catchall {:try_start_83 .. :try_end_8e} :catchall_49

    goto :goto_9f

    :catch_8f
    move-exception v0

    :goto_90
    move-object v4, v12

    move-object/from16 v20, v15

    const/4 v3, 0x2

    goto :goto_56

    :catch_95
    move-exception v0

    const/16 v21, 0x2

    goto :goto_4e

    :catch_99
    move-exception v0

    const/16 v21, 0x2

    goto :goto_90

    :cond_9d
    const/16 v21, 0x2

    :goto_9f
    :try_start_9f
    iget-object v3, v1, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->l:Lcom/huawei/openalliance/ad/ppskit/kl;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;->i()Ljava/lang/String;

    move-result-object v9

    invoke-interface {v3, v2, v9}, Lcom/huawei/openalliance/ad/ppskit/kl;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v12}, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->a()I

    move-result v3

    if-ne v3, v8, :cond_b0

    const/4 v3, 0x0

    goto :goto_b1

    :cond_b0
    const/4 v3, 0x1

    :goto_b1
    iput v3, v0, Lcom/huawei/openalliance/ad/ppskit/beans/base/RspBean;->responseCode:I
    :try_end_b3
    .catch Ljava/lang/IllegalArgumentException; {:try_start_9f .. :try_end_b3} :catch_eb
    .catch Ljava/lang/Exception; {:try_start_9f .. :try_end_b3} :catch_4d
    .catchall {:try_start_9f .. :try_end_b3} :catchall_49

    move-object v3, v7

    :try_start_b4
    invoke-virtual {v12}, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->a()I

    move-result v7

    invoke-virtual {v12}, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->d()Ljava/lang/String;

    move-result-object v8
    :try_end_bc
    .catch Ljava/lang/IllegalArgumentException; {:try_start_b4 .. :try_end_bc} :catch_e6
    .catch Ljava/lang/Exception; {:try_start_b4 .. :try_end_bc} :catch_e2
    .catchall {:try_start_b4 .. :try_end_bc} :catchall_de

    move/from16 v14, p9

    move-object/from16 v20, v15

    move-wide/from16 v9, v18

    move-object v15, v3

    move-object v3, v5

    move-object/from16 v5, p5

    :try_start_c6
    invoke-direct/range {v1 .. v14}, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->a(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;IILjava/lang/String;JZLcom/huawei/openalliance/ad/ppskit/net/http/Response;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdTimeStatistics;Z)V
    :try_end_c9
    .catch Ljava/lang/IllegalArgumentException; {:try_start_c6 .. :try_end_c9} :catch_d9
    .catch Ljava/lang/Exception; {:try_start_c6 .. :try_end_c9} :catch_d6
    .catchall {:try_start_c6 .. :try_end_c9} :catchall_d3

    iget-object v0, v1, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->k:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/handlers/a;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/handlers/a;

    move-result-object v0

    invoke-virtual {v0, v15}, Lcom/huawei/openalliance/ad/ppskit/handlers/a;->a(Landroid/util/Pair;)V

    return-object v12

    :catchall_d3
    move-exception v0

    goto/16 :goto_1eb

    :catch_d6
    move-exception v0

    goto/16 :goto_4f

    :catch_d9
    move-exception v0

    :goto_da
    move-object v4, v12

    :goto_db
    const/4 v3, 0x2

    goto/16 :goto_1a2

    :catchall_de
    move-exception v0

    move-object v15, v3

    goto/16 :goto_1eb

    :catch_e2
    move-exception v0

    move-object v15, v3

    goto/16 :goto_4f

    :catch_e6
    move-exception v0

    move-object/from16 v20, v15

    move-object v15, v3

    goto :goto_da

    :catch_eb
    move-exception v0

    move-object/from16 v20, v15

    move-object v15, v7

    goto :goto_da

    :cond_f0
    move-object/from16 v20, v15

    move-wide/from16 v9, v18

    move-object v15, v7

    if-eqz v12, :cond_127

    :try_start_f7
    invoke-virtual {v12}, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->a()I

    move-result v7

    invoke-virtual {v12}, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->d()Ljava/lang/String;

    move-result-object v8

    const/4 v6, -0x1

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move/from16 v4, p4

    move-object/from16 v5, p5

    move-object/from16 v13, p8

    move/from16 v14, p9

    invoke-direct/range {v1 .. v14}, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->a(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;IILjava/lang/String;JZLcom/huawei/openalliance/ad/ppskit/net/http/Response;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdTimeStatistics;Z)V
    :try_end_10f
    .catch Ljava/lang/IllegalArgumentException; {:try_start_f7 .. :try_end_10f} :catch_121
    .catch Ljava/lang/Exception; {:try_start_f7 .. :try_end_10f} :catch_11b
    .catchall {:try_start_f7 .. :try_end_10f} :catchall_d3

    move-object/from16 v18, v12

    :goto_111
    iget-object v0, v1, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->k:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/handlers/a;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/handlers/a;

    move-result-object v0

    invoke-virtual {v0, v15}, Lcom/huawei/openalliance/ad/ppskit/handlers/a;->a(Landroid/util/Pair;)V

    return-object v18

    :catch_11b
    move-exception v0

    :goto_11c
    move-object/from16 v18, v12

    :goto_11e
    move-object/from16 v4, v18

    goto :goto_14f

    :catch_121
    move-exception v0

    move-object/from16 v18, v12

    :goto_124
    move-object/from16 v4, v18

    goto :goto_db

    :cond_127
    move-object/from16 v18, v12

    :try_start_129
    const-string v8, "unknown"

    const/4 v12, 0x0

    const/4 v6, -0x1

    const/4 v7, -0x1

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move/from16 v4, p4

    move-object/from16 v5, p5

    move-object/from16 v13, p8

    move/from16 v14, p9

    invoke-direct/range {v1 .. v14}, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->a(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;IILjava/lang/String;JZLcom/huawei/openalliance/ad/ppskit/net/http/Response;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdTimeStatistics;Z)V
    :try_end_13d
    .catch Ljava/lang/IllegalArgumentException; {:try_start_129 .. :try_end_13d} :catch_140
    .catch Ljava/lang/Exception; {:try_start_129 .. :try_end_13d} :catch_13e
    .catchall {:try_start_129 .. :try_end_13d} :catchall_d3

    goto :goto_111

    :catch_13e
    move-exception v0

    goto :goto_11e

    :catch_140
    move-exception v0

    goto :goto_124

    :catch_142
    move-exception v0

    move-object v15, v7

    goto :goto_11c

    :catch_145
    move-exception v0

    move-object/from16 v18, v12

    move-object/from16 v20, v15

    move-object v15, v7

    goto :goto_124

    :catch_14c
    move-exception v0

    move-object v15, v7

    move-object v4, v15

    :goto_14f
    :try_start_14f
    sget-object v2, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->c:Ljava/lang/String;

    const-string v3, "requestAdContent Exception"

    invoke-static {v2, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    if-nez v4, :cond_15d

    new-instance v4, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;

    invoke-direct {v4}, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;-><init>()V

    :cond_15d
    move-object v2, v4

    invoke-virtual {v2, v0}, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->a(Ljava/lang/Throwable;)V

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ":"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->d()J

    move-result-wide v3

    sub-long v9, v3, p6

    invoke-virtual/range {p3 .. p3}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;->p()I

    move-result v0
    :try_end_18b
    .catchall {:try_start_14f .. :try_end_18b} :catchall_d3

    const/4 v3, 0x2

    if-ne v0, v3, :cond_190

    const/4 v11, 0x1

    goto :goto_1d6

    :cond_190
    const/4 v11, 0x0

    goto :goto_1d6

    :goto_192
    iget-object v2, v1, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->k:Landroid/content/Context;

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/handlers/a;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/handlers/a;

    move-result-object v2

    invoke-virtual {v2, v15}, Lcom/huawei/openalliance/ad/ppskit/handlers/a;->a(Landroid/util/Pair;)V

    move-object v2, v0

    goto :goto_1ea

    :catch_19d
    move-exception v0

    move-object/from16 v20, v15

    move-object v15, v7

    move-object v4, v15

    :goto_1a2
    :try_start_1a2
    sget-object v2, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->c:Ljava/lang/String;

    const-string v5, "requestAdContent IllegalArgumentException"

    invoke-static {v2, v5}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    if-nez v4, :cond_1b1

    new-instance v2, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;

    invoke-direct {v2}, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;-><init>()V

    goto :goto_1b2

    :cond_1b1
    move-object v2, v4

    :goto_1b2
    invoke-virtual {v2, v0}, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->a(Ljava/lang/Throwable;)V

    new-instance v4, Ljava/lang/StringBuilder;

    move-object/from16 v5, v20

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->d()J

    move-result-wide v4

    sub-long v9, v4, p6

    invoke-virtual/range {p3 .. p3}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;->p()I

    move-result v0

    if-ne v0, v3, :cond_1d5

    const/4 v11, 0x1

    goto :goto_1d6

    :cond_1d5
    const/4 v11, 0x0

    :goto_1d6
    const/4 v12, 0x0

    const/4 v6, -0x1

    const/4 v7, -0x1

    move-object/from16 v3, p2

    move/from16 v4, p4

    move-object/from16 v5, p5

    move-object/from16 v13, p8

    move/from16 v14, p9

    move-object v0, v2

    move-object/from16 v2, p1

    invoke-direct/range {v1 .. v14}, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->a(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;IILjava/lang/String;JZLcom/huawei/openalliance/ad/ppskit/net/http/Response;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdTimeStatistics;Z)V
    :try_end_1e9
    .catchall {:try_start_1a2 .. :try_end_1e9} :catchall_d3

    goto :goto_192

    :goto_1ea
    return-object v2

    :goto_1eb
    iget-object v2, v1, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->k:Landroid/content/Context;

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/handlers/a;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/handlers/a;

    move-result-object v2

    invoke-virtual {v2, v15}, Lcom/huawei/openalliance/ad/ppskit/handlers/a;->a(Landroid/util/Pair;)V

    throw v0
.end method

.method private a(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/od;
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->s:[B

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->k:Landroid/content/Context;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/og;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/og;

    move-result-object v1

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/og;->a()Z

    move-result v1

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->n:Lcom/huawei/openalliance/ad/ppskit/od;

    if-eqz v2, :cond_22

    iget-boolean v2, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->r:Z

    if-ne v1, v2, :cond_22

    iget v1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->p:I

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->l:Lcom/huawei/openalliance/ad/ppskit/kl;

    invoke-interface {v2, p1}, Lcom/huawei/openalliance/ad/ppskit/kl;->n(Ljava/lang/String;)I

    move-result v2

    if-eq v1, v2, :cond_2d

    goto :goto_22

    :catchall_20
    move-exception p1

    goto :goto_31

    :cond_22
    :goto_22
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->l:Lcom/huawei/openalliance/ad/ppskit/kl;

    invoke-interface {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/kl;->n(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->p:I

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->c()V

    :cond_2d
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->n:Lcom/huawei/openalliance/ad/ppskit/od;

    monitor-exit v0

    return-object p1

    :goto_31
    monitor-exit v0
    :try_end_32
    .catchall {:try_start_3 .. :try_end_32} :catchall_20

    throw p1
.end method

.method private a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions;Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;)Ljava/lang/Integer;
    .registers 6

    if-eqz p2, :cond_23

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions;->e()Ljava/lang/Integer;

    move-result-object v0

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->c(Ljava/lang/String;)I

    move-result p1

    const/4 v1, -0x1

    if-eq v1, p1, :cond_11

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    :cond_11
    invoke-virtual {p3, v0}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;->a(Ljava/lang/Integer;)V

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions;->f()Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p3, p1}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;->b(Ljava/lang/Integer;)V

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions;->g()Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p3, p1}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;->c(Ljava/lang/Integer;)V

    return-object v0

    :cond_23
    const/4 p1, 0x0

    return-object p1
.end method

.method public static synthetic a()Ljava/lang/String;
    .registers 1

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->c:Ljava/lang/String;

    return-object v0
.end method

.method private static a(Ljava/util/List;)Ljava/util/List;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdSlot30;",
            ">;)",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    new-instance v0, Ljava/util/ArrayList;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_d
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_21

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdSlot30;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdSlot30;->a()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_d

    :cond_21
    return-object v0
.end method

.method private a(Ljava/util/List;Ljava/util/List;)Ljava/util/List;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/CachedContentTplate;",
            ">;",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/CachedContentTplate;",
            ">;)",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/CachedContentTplate;",
            ">;"
        }
    .end annotation

    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result v0

    if-eqz v0, :cond_7

    goto :goto_15

    :cond_7
    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->b(Ljava/util/List;)Ljava/util/Map;

    move-result-object v0

    invoke-direct {p0, p2}, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->b(Ljava/util/List;)Ljava/util/Map;

    move-result-object p2

    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/utils/bv;->a(Ljava/util/Map;)Z

    move-result v1

    if-eqz v1, :cond_16

    :goto_15
    return-object p1

    :cond_16
    invoke-interface {p2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1e
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_5d

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/util/Map$Entry;

    if-nez p2, :cond_2d

    goto :goto_1e

    :cond_2d
    invoke-interface {p2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-interface {p2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_59

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    if-nez v2, :cond_4c

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    :cond_4c
    new-instance v3, Ljava/util/HashSet;

    invoke-direct {v3, v2}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v3, p2}, Ljava/util/AbstractCollection;->addAll(Ljava/util/Collection;)Z

    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2, v3}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    :cond_59
    invoke-interface {v0, v1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1e

    :cond_5d
    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->a(Ljava/util/Map;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method private a(Ljava/util/Map;)Ljava/util/List;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;>;)",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/CachedContentTplate;",
            ">;"
        }
    .end annotation

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/bv;->a(Ljava/util/Map;)Z

    move-result v0

    if-eqz v0, :cond_8

    const/4 p1, 0x0

    return-object p1

    :cond_8
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_15
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_39

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    if-nez v1, :cond_24

    goto :goto_15

    :cond_24
    new-instance v2, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/CachedContentTplate;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    invoke-direct {v2, v3, v1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/CachedContentTplate;-><init>(Ljava/lang/String;Ljava/util/List;)V

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_15

    :cond_39
    return-object v0
.end method

.method private a(Lcom/huawei/openalliance/ad/ppskit/beans/base/ReqBean;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/huawei/openalliance/ad/ppskit/beans/base/ReqBean;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/oh;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->k:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/oh;-><init>(Landroid/content/Context;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->l:Lcom/huawei/openalliance/ad/ppskit/kl;

    invoke-interface {v1}, Lcom/huawei/openalliance/ad/ppskit/kl;->c()Z

    move-result v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/oh;->a(Z)V

    invoke-virtual {v0, p1, p2, p3, p4}, Lcom/huawei/openalliance/ad/ppskit/oh;->a(Lcom/huawei/openalliance/ad/ppskit/beans/base/ReqBean;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/net/http/c;->a()Ljava/util/Map;

    move-result-object p1

    return-object p1
.end method

.method private a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/base/ReqBean;)Ljava/util/Map;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lcom/huawei/openalliance/ad/ppskit/beans/base/ReqBean;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/oh;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->k:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/oh;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/oh;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/base/ReqBean;)V

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/net/http/c;->a()Ljava/util/Map;

    move-result-object p1

    return-object p1
.end method

.method private a(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;Ljava/util/List;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/net/http/Response;J)Ljava/util/Map;
    .registers 27
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;",
            ">;",
            "Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            "Lcom/huawei/openalliance/ad/ppskit/net/http/Response;",
            "J)",
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;",
            ">;"
        }
    .end annotation

    move-object/from16 v0, p3

    move-object/from16 v1, p5

    move-object/from16 v5, p6

    invoke-virtual/range {p4 .. p4}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;->b()I

    move-result v6

    const/4 v2, 0x2

    const/4 v3, 0x0

    const/4 v15, 0x1

    const/16 v4, 0xc8

    if-eq v4, v6, :cond_29

    invoke-virtual/range {p4 .. p4}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;->c()Ljava/lang/String;

    move-result-object v7

    sget-object v8, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->c:Ljava/lang/String;

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    const/4 v10, 0x3

    new-array v10, v10, [Ljava/lang/Object;

    aput-object v9, v10, v3

    aput-object v7, v10, v15

    aput-object v5, v10, v2

    const-string v7, "ad failed, retcode: %s, reason: %s, requestId: %s."

    invoke-static {v8, v7, v10}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_29
    invoke-virtual/range {p4 .. p4}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;->d()Ljava/util/List;

    move-result-object v7

    if-eqz v7, :cond_e5

    invoke-interface {v7}, Ljava/util/List;->isEmpty()Z

    move-result v8

    if-eqz v8, :cond_37

    goto/16 :goto_e5

    :cond_37
    new-instance v8, Ljava/util/HashMap;

    invoke-direct {v8}, Ljava/util/HashMap;-><init>()V

    invoke-interface {v7}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_40
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_95

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Ad30;

    if-nez v9, :cond_4f

    goto :goto_40

    :cond_4f
    invoke-virtual {v9}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Ad30;->f()I

    move-result v10

    invoke-virtual {v9}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Ad30;->a()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v9}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Ad30;->b()I

    move-result v12

    if-eq v4, v12, :cond_6e

    sget-object v13, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->c:Ljava/lang/String;

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    new-array v14, v2, [Ljava/lang/Object;

    aput-object v12, v14, v3

    aput-object v1, v14, v15

    const-string v12, "ad failed, retcode30: %s, slotId: %s."

    invoke-static {v13, v12, v14}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_6e
    invoke-interface {v1, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-virtual {v8, v11}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_87

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    new-instance v12, Ljava/util/ArrayList;

    invoke-direct {v12}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v8, v11, v12}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_87
    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-virtual {v8, v10}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/util/List;

    invoke-interface {v10, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_40

    :cond_95
    invoke-virtual {v8}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v16

    :goto_9d
    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_e4

    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v4

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    invoke-virtual/range {p4 .. p4}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;->a()Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;

    move-result-object v3

    invoke-virtual {v3, v5}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;->c(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;->a(Ljava/util/List;)V

    invoke-virtual {v3, v15}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;->f(I)V

    invoke-interface {v0, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual/range {p7 .. p7}, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->a()I

    move-result v7

    invoke-virtual/range {p7 .. p7}, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->d()Ljava/lang/String;

    move-result-object v8

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v11, 0x0

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move-object/from16 v12, p7

    move-wide/from16 v9, p8

    invoke-direct/range {v1 .. v14}, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->a(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;IILjava/lang/String;JZLcom/huawei/openalliance/ad/ppskit/net/http/Response;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdTimeStatistics;Z)V

    move-object/from16 v5, p6

    goto :goto_9d

    :cond_e4
    return-object v0

    :cond_e5
    :goto_e5
    const/4 v1, -0x1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    move-object/from16 v2, p4

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual/range {p7 .. p7}, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->a()I

    move-result v7

    invoke-virtual/range {p7 .. p7}, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->d()Ljava/lang/String;

    move-result-object v8

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v4, -0x1

    const/4 v11, 0x0

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move-object/from16 v5, p6

    move-object/from16 v12, p7

    move-wide/from16 v9, p8

    invoke-direct/range {v1 .. v14}, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->a(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;IILjava/lang/String;JZLcom/huawei/openalliance/ad/ppskit/net/http/Response;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdTimeStatistics;Z)V

    return-object v0
.end method

.method private a(ILcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;Ljava/util/List;Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)V
    .registers 17
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdSlot30;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ImpEXs;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->a()Ljava/util/List;

    move-result-object v0

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->T()Ljava/util/Map;

    move-result-object v1

    if-eqz v0, :cond_43

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    if-gtz v2, :cond_11

    goto :goto_43

    :cond_11
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_15
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_43

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v7, v2

    check-cast v7, Ljava/lang/String;

    move-object v3, p0

    move v4, p1

    move-object v5, p2

    move-object v6, p4

    move-object v8, p5

    move-object/from16 v9, p6

    invoke-direct/range {v3 .. v9}, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->a(ILcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdSlot30;

    move-result-object v2

    invoke-interface {v1, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    if-eqz v3, :cond_3f

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    const/4 v4, 0x1

    if-ne v4, v3, :cond_3f

    invoke-virtual {v2, v4}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdSlot30;->e(I)V

    :cond_3f
    invoke-interface {p3, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_15

    :cond_43
    :goto_43
    return-void
.end method

.method private a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;)V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->k:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/ap;->b(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_2d

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->l:Lcom/huawei/openalliance/ad/ppskit/kl;

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/ppskit/kl;->c()Z

    move-result v0

    if-eqz v0, :cond_2d

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->k:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/ap;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/utils/ap$a;

    move-result-object v0

    if-eqz v0, :cond_2d

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/ap$a;->a()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->v(Ljava/lang/String;)V

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/ap$a;->b()Z

    move-result v0

    if-eqz v0, :cond_28

    const-string v0, "0"

    goto :goto_2a

    :cond_28
    const-string v0, "1"

    :goto_2a
    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->w(Ljava/lang/String;)V

    :cond_2d
    return-void
.end method

.method private a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;)V
    .registers 8

    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_43

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->k:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/xj;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/xm;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->k:Landroid/content/Context;

    invoke-interface {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/xm;->a(Landroid/content/Context;)Landroid/util/Pair;

    move-result-object v0

    iget-object v1, v0, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    iget-object v0, v0, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_45

    const/4 v2, 0x0

    invoke-virtual {p1, v2}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->k(Ljava/lang/String;)V

    invoke-virtual {p1, v2}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->v(Ljava/lang/String;)V

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->l:Lcom/huawei/openalliance/ad/ppskit/kl;

    invoke-interface {v3, p2}, Lcom/huawei/openalliance/ad/ppskit/kl;->bV(Ljava/lang/String;)Z

    move-result p2

    if-nez p2, :cond_45

    invoke-virtual {p1, v2}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->f(Ljava/lang/String;)V

    invoke-virtual {p1, v2}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->x(Ljava/lang/String;)V

    invoke-virtual {p1, v2}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->j(Ljava/lang/String;)V

    invoke-virtual {p1, v2}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->E(Ljava/lang/String;)V

    invoke-virtual {p1, v2}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->K(Ljava/lang/String;)V

    goto :goto_45

    :cond_43
    const-string v1, ""

    :cond_45
    :goto_45
    invoke-virtual {p1, v1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->L(Ljava/lang/String;)V

    invoke-virtual {p3, v0}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->g(I)V

    return-void
.end method

.method private a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;Ljava/util/List;Ljava/lang/Integer;Ljava/lang/String;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/Integer;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->b(Ljava/util/List;)V

    invoke-virtual {p1, p3}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->e(Ljava/lang/Integer;)V

    sget-object p1, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->c:Ljava/lang/String;

    invoke-static {p1, p4}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private a(Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;)V
    .registers 6

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->j()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/App;

    move-result-object v0

    if-eqz v0, :cond_9

    invoke-virtual {p4, v0}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;->a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/App;)V

    :cond_9
    invoke-virtual {p4}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;->h()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/App;

    move-result-object p4

    if-eqz p4, :cond_5a

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_18

    invoke-virtual {p4, p2}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/App;->f(Ljava/lang/String;)V

    :cond_18
    invoke-static {p3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p2

    if-nez p2, :cond_21

    invoke-virtual {p4, p3}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/App;->g(Ljava/lang/String;)V

    :cond_21
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->H()Ljava/lang/Integer;

    move-result-object p2

    if-eqz p2, :cond_2e

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->H()Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {p4, p2}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/App;->a(Ljava/lang/Integer;)V

    :cond_2e
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->M()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p4}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/App;->d()Ljava/lang/String;

    move-result-object p3

    invoke-static {p3}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/String;)Z

    move-result p3

    if-eqz p3, :cond_3f

    invoke-virtual {p4, p2}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/App;->d(Ljava/lang/String;)V

    :cond_3f
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->G()Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {p4, p2}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/App;->b(Ljava/lang/Integer;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->q()Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions;

    move-result-object p1

    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AppExt;

    invoke-direct {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AppExt;-><init>()V

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->b(Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions;)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p2, p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AppExt;->a(Ljava/lang/Integer;)V

    invoke-virtual {p4, p2}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/App;->a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AppExt;)V

    return-void

    :cond_5a
    sget-object p1, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->c:Ljava/lang/String;

    const-string p2, "req.getApp__() is null and can\'t set lang or country"

    invoke-static {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private a(Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions;Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;)V
    .registers 4

    if-eqz p1, :cond_b

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions;->a()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions;->b()Ljava/lang/String;

    move-result-object p1

    goto :goto_d

    :cond_b
    const/4 v0, 0x0

    move-object p1, v0

    :goto_d
    invoke-virtual {p2, v0}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;->g(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;->h(Ljava/lang/String;)V

    return-void
.end method

.method private a(Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;)V
    .registers 6

    if-nez p1, :cond_3

    goto :goto_36

    :cond_3
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;->h()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/App;

    move-result-object p1

    if-nez p1, :cond_a

    goto :goto_36

    :cond_a
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/App;->d()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_36

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ImpEX;

    const-string v2, "contentAuto"

    const-string v3, "-"

    invoke-direct {v1, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ImpEX;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    const-string v2, "contentBundle"

    invoke-virtual {v1, v2, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/bq;->b(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/App;->d(Ljava/lang/String;)V

    :cond_36
    :goto_36
    return-void
.end method

.method private a(Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;Ljava/lang/String;ZZ)V
    .registers 11

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->k:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->b(Landroid/content/Context;)Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz p4, :cond_37

    if-eqz v0, :cond_11

    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/utils/z;->b(Ljava/lang/String;)Ljava/util/List;

    move-result-object p4

    goto :goto_1b

    :cond_11
    iget-object p4, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->k:Landroid/content/Context;

    invoke-static {p4}, Lcom/huawei/openalliance/ad/ppskit/handlers/g;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/ju;

    move-result-object p4

    invoke-interface {p4}, Lcom/huawei/openalliance/ad/ppskit/ju;->b()Ljava/util/List;

    move-result-object p4

    :goto_1b
    invoke-static {p4}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result v3

    if-eqz v3, :cond_29

    sget-object p4, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->c:Ljava/lang/String;

    const-string v3, "audid is null or empty"

    invoke-static {p4, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_37

    :cond_29
    sget-object v3, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->c:Ljava/lang/String;

    new-array v4, v2, [Ljava/lang/Object;

    aput-object p4, v4, v1

    const-string v5, "audid: %s"

    invoke-static {v3, v5, v4}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-virtual {p1, p4}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;->h(Ljava/util/List;)V

    :cond_37
    :goto_37
    if-eqz p3, :cond_73

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;->F()Ljava/util/Map;

    move-result-object p3

    new-instance p4, Ljava/util/HashMap;

    invoke-direct {p4}, Ljava/util/HashMap;-><init>()V

    if-eqz v0, :cond_49

    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/utils/z;->a(Ljava/lang/String;)Ljava/util/Map;

    move-result-object p2

    goto :goto_53

    :cond_49
    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->k:Landroid/content/Context;

    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/handlers/an;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kr;

    move-result-object p2

    invoke-interface {p2}, Lcom/huawei/openalliance/ad/ppskit/kr;->b()Ljava/util/Map;

    move-result-object p2

    :goto_53
    sget-object p4, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->c:Ljava/lang/String;

    new-array v0, v2, [Ljava/lang/Object;

    aput-object p2, v0, v1

    const-string v1, "userTag: %s"

    invoke-static {p4, v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/utils/bv;->a(Ljava/util/Map;)Z

    move-result p4

    if-nez p4, :cond_73

    invoke-static {p3}, Lcom/huawei/openalliance/ad/ppskit/utils/bv;->a(Ljava/util/Map;)Z

    move-result p4

    if-nez p4, :cond_6d

    invoke-interface {p2, p3}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    :cond_6d
    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;->a(Ljava/util/Map;)V

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->a(Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;)V

    :cond_73
    return-void
.end method

.method private a(Lcom/huawei/openalliance/ad/ppskit/beans/server/AppConfigReq;)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->k:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/ap;->b(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_1f

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->l:Lcom/huawei/openalliance/ad/ppskit/kl;

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/ppskit/kl;->c()Z

    move-result v0

    if-eqz v0, :cond_1f

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->k:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/ap;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/utils/ap$a;

    move-result-object v0

    if-eqz v0, :cond_1f

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/ap$a;->a()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AppConfigReq;->k(Ljava/lang/String;)V

    :cond_1f
    return-void
.end method

.method private a(Lcom/huawei/openalliance/ad/ppskit/beans/server/EventReportRsp;Lcom/huawei/openalliance/ad/ppskit/beans/server/EventReportRsp;)V
    .registers 6

    if-eqz p1, :cond_37

    iget v0, p1, Lcom/huawei/openalliance/ad/ppskit/beans/base/RspBean;->responseCode:I

    if-nez v0, :cond_9

    const/4 v0, 0x0

    iput v0, p2, Lcom/huawei/openalliance/ad/ppskit/beans/base/RspBean;->responseCode:I

    :cond_9
    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/server/EventReportRsp;->c()Ljava/util/List;

    move-result-object v0

    if-nez v0, :cond_14

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    :cond_14
    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/server/EventReportRsp;->a()Ljava/util/List;

    move-result-object v1

    if-nez v1, :cond_1f

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    :cond_1f
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/server/EventReportRsp;->a()Ljava/util/List;

    move-result-object v2

    if-eqz v2, :cond_28

    invoke-interface {v1, v2}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    :cond_28
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/server/EventReportRsp;->c()Ljava/util/List;

    move-result-object p1

    if-eqz p1, :cond_31

    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    :cond_31
    invoke-virtual {p2, v1}, Lcom/huawei/openalliance/ad/ppskit/beans/server/EventReportRsp;->a(Ljava/util/List;)V

    invoke-virtual {p2, v0}, Lcom/huawei/openalliance/ad/ppskit/beans/server/EventReportRsp;->b(Ljava/util/List;)V

    :cond_37
    return-void
.end method

.method private a(Ljava/lang/Integer;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;Ljava/lang/String;Ljava/lang/Boolean;Ljava/lang/String;)V
    .registers 9

    if-eqz p4, :cond_10

    invoke-virtual {p4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p4

    if-eqz p4, :cond_b

    const-string p4, "0"

    goto :goto_d

    :cond_b
    const-string p4, "1"

    :goto_d
    invoke-virtual {p2, p4}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->l(Ljava/lang/String;)V

    :cond_10
    sget-object p4, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->c:Ljava/lang/String;

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const-string v2, "configOaid npa: %s"

    invoke-static {p4, v2, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object p4, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->l:Lcom/huawei/openalliance/ad/ppskit/kl;

    invoke-interface {p4, p5}, Lcom/huawei/openalliance/ad/ppskit/kl;->bF(Ljava/lang/String;)I

    move-result p4

    if-eq p4, v0, :cond_32

    if-eqz p1, :cond_32

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    if-ne v0, p1, :cond_32

    const/4 p1, 0x0

    invoke-virtual {p2, p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->k(Ljava/lang/String;)V

    return-void

    :cond_32
    invoke-virtual {p2, p3}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->k(Ljava/lang/String;)V

    return-void
.end method

.method private a(Ljava/lang/Integer;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;Ljava/lang/String;Ljava/lang/Boolean;ZLjava/lang/String;)V
    .registers 11

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->k:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/handlers/af;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kl;

    move-result-object v0

    invoke-interface {v0, p6}, Lcom/huawei/openalliance/ad/ppskit/kl;->ba(Ljava/lang/String;)I

    move-result v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->l:Lcom/huawei/openalliance/ad/ppskit/kl;

    const/4 v2, 0x0

    invoke-interface {v1, p6, v2}, Lcom/huawei/openalliance/ad/ppskit/kl;->h(Ljava/lang/String;I)Z

    move-result v1

    const/4 v3, 0x0

    if-nez v1, :cond_1a

    const-string p1, "mediaColInsAppSwitch is off"

    invoke-direct {p0, p2, v3, v3, p1}, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;Ljava/util/List;Ljava/lang/Integer;Ljava/lang/String;)V

    return-void

    :cond_1a
    if-nez v0, :cond_22

    const-string p1, "INSAPPS CLOSE"

    invoke-direct {p0, p2, v3, v3, p1}, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;Ljava/util/List;Ljava/lang/Integer;Ljava/lang/String;)V

    return-void

    :cond_22
    const/4 v1, 0x2

    if-ne v0, v1, :cond_3b

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->k:Landroid/content/Context;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/f;->s(Landroid/content/Context;)Ljava/util/List;

    move-result-object p1

    iget-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->k:Landroid/content/Context;

    invoke-static {p3}, Lcom/huawei/openalliance/ad/ppskit/utils/f;->t(Landroid/content/Context;)I

    move-result p3

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    const-string p4, "INSAPPS OPEN"

    invoke-direct {p0, p2, p1, p3, p4}, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;Ljava/util/List;Ljava/lang/Integer;Ljava/lang/String;)V

    return-void

    :cond_3b
    const/4 v1, 0x1

    if-ne v0, v1, :cond_97

    invoke-static {p3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p3

    if-nez p3, :cond_82

    if-eqz p4, :cond_4c

    invoke-virtual {p4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p3

    if-nez p3, :cond_82

    :cond_4c
    iget-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->k:Landroid/content/Context;

    invoke-static {p3}, Lcom/huawei/openalliance/ad/ppskit/handlers/af;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kl;

    move-result-object p3

    invoke-interface {p3, p6}, Lcom/huawei/openalliance/ad/ppskit/kl;->aX(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    const-string p4, "1"

    invoke-virtual {p4, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-nez p3, :cond_82

    if-eqz p1, :cond_66

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    if-eq v1, p1, :cond_82

    :cond_66
    if-nez p5, :cond_82

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->k:Landroid/content/Context;

    invoke-static {p1, v2}, Lcom/huawei/openalliance/ad/ppskit/utils/f;->b(Landroid/content/Context;Z)I

    move-result p1

    if-eq p1, v1, :cond_82

    const-string p1, "0"

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->C()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_82

    const-string p1, "INSAPPS PERSONALIZED"

    invoke-direct {p0, p2, v3, v3, p1}, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;Ljava/util/List;Ljava/lang/Integer;Ljava/lang/String;)V

    return-void

    :cond_82
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->k:Landroid/content/Context;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/f;->s(Landroid/content/Context;)Ljava/util/List;

    move-result-object p1

    iget-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->k:Landroid/content/Context;

    invoke-static {p3}, Lcom/huawei/openalliance/ad/ppskit/utils/f;->t(Landroid/content/Context;)I

    move-result p3

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    const-string p4, "INSAPPS NON PERSONALIZED"

    invoke-direct {p0, p2, p1, p3, p4}, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;Ljava/util/List;Ljava/lang/Integer;Ljava/lang/String;)V

    :cond_97
    return-void
.end method

.method private a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdSlot30;I)V
    .registers 5

    invoke-static {p4}, Lcom/huawei/openalliance/ad/ppskit/utils/bp;->b(I)Z

    move-result p4

    if-eqz p4, :cond_21

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->S()Ljava/lang/Boolean;

    move-result-object p4

    invoke-virtual {p4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p4

    if-eqz p4, :cond_21

    iget-object p4, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->k:Landroid/content/Context;

    invoke-static {p4}, Lcom/huawei/openalliance/ad/ppskit/handlers/ak;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/ko;

    move-result-object p4

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->R()Ljava/util/Map;

    move-result-object p2

    invoke-interface {p4, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/ko;->b(Ljava/lang/String;Ljava/util/Map;)Ljava/util/List;

    move-result-object p1

    invoke-virtual {p3, p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdSlot30;->c(Ljava/util/List;)V

    :cond_21
    return-void
.end method

.method private a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdSlot30;ILjava/lang/String;Ljava/lang/Integer;)V
    .registers 11

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->Q()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    if-ne p4, v1, :cond_29

    iget-object p4, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->k:Landroid/content/Context;

    invoke-static {p4}, Lcom/huawei/openalliance/ad/ppskit/handlers/ak;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/ko;

    move-result-object p4

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->R()Ljava/util/Map;

    move-result-object p2

    invoke-interface {p4, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/ko;->a(Ljava/lang/String;Ljava/util/Map;)Ljava/util/List;

    move-result-object p2

    invoke-virtual {p3, p2}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdSlot30;->c(Ljava/util/List;)V

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->k:Landroid/content/Context;

    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/handlers/n;->b(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/handlers/n;

    move-result-object p2

    invoke-virtual {p2, p5, p1}, Lcom/huawei/openalliance/ad/ppskit/handlers/m;->e(Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    invoke-virtual {p3, p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdSlot30;->d(Ljava/util/List;)V

    :goto_25
    invoke-virtual {p3, v0}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdSlot30;->b(Ljava/lang/String;)V

    return-void

    :cond_29
    sget-object p5, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->a:Ljava/util/Map;

    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {p5, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_8f

    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->b:Ljava/util/Map;

    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_8f

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {p5, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p5

    check-cast p5, Ljava/lang/Integer;

    invoke-virtual {p5}, Ljava/lang/Integer;->intValue()I

    move-result p5

    if-lt v2, p5, :cond_8f

    if-eqz p6, :cond_8f

    invoke-virtual {p6}, Ljava/lang/Integer;->intValue()I

    move-result p5

    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p6

    invoke-interface {v1, p6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p6

    check-cast p6, Ljava/lang/Integer;

    invoke-virtual {p6}, Ljava/lang/Integer;->intValue()I

    move-result p6

    if-lt p5, p6, :cond_8f

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->S()Ljava/lang/Boolean;

    move-result-object p5

    const/4 p6, 0x3

    if-eq p6, p4, :cond_76

    const/16 p6, 0x9

    if-ne p6, p4, :cond_7d

    :cond_76
    invoke-direct {p0, p5}, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->a(Ljava/lang/Boolean;)Z

    move-result p4

    if-eqz p4, :cond_7d

    return-void

    :cond_7d
    iget-object p4, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->k:Landroid/content/Context;

    invoke-static {p4}, Lcom/huawei/openalliance/ad/ppskit/handlers/ak;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/ko;

    move-result-object p4

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->R()Ljava/util/Map;

    move-result-object p2

    invoke-interface {p4, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/ko;->a(Ljava/lang/String;Ljava/util/Map;)Ljava/util/List;

    move-result-object p1

    invoke-virtual {p3, p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdSlot30;->c(Ljava/util/List;)V

    goto :goto_25

    :cond_8f
    return-void
.end method

.method private a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;)V
    .registers 6

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->p()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Location;

    move-result-object p2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->l:Lcom/huawei/openalliance/ad/ppskit/kl;

    const/4 v1, 0x2

    invoke-interface {v0, p1, v1}, Lcom/huawei/openalliance/ad/ppskit/kl;->h(Ljava/lang/String;I)Z

    move-result p1

    if-eqz p1, :cond_1f

    if-eqz p2, :cond_1f

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Location;->h()Z

    move-result p1

    if-eqz p1, :cond_1f

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-virtual {p2, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Location;->a(J)V

    invoke-virtual {p3, p2}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;->a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Location;)V

    :cond_1f
    return-void
.end method

.method private a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;Ljava/lang/Integer;ZLcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;)V
    .registers 13

    invoke-virtual {p5}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;->i()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;

    move-result-object v2

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->h()Ljava/lang/String;

    move-result-object p5

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->i()Ljava/lang/Boolean;

    move-result-object v0

    invoke-static {p5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_14

    if-nez v0, :cond_24

    :cond_14
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->k:Landroid/content/Context;

    invoke-static {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/xt;->a(Landroid/content/Context;Ljava/lang/String;)Landroid/util/Pair;

    move-result-object v1

    if-eqz v1, :cond_24

    iget-object p5, v1, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast p5, Ljava/lang/String;

    iget-object v0, v1, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Boolean;

    :cond_24
    move-object v5, p1

    move-object v1, p3

    move-object v3, p5

    move-object v4, v0

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->a(Ljava/lang/Integer;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;Ljava/lang/String;Ljava/lang/Boolean;Ljava/lang/String;)V

    invoke-direct {p0, v2}, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;)V

    move-object v6, v5

    move v5, p4

    invoke-direct/range {v0 .. v6}, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->a(Ljava/lang/Integer;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;Ljava/lang/String;Ljava/lang/Boolean;ZLjava/lang/String;)V

    move-object v5, v6

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->s()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->r(Ljava/lang/String;)V

    iget-object p1, v0, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->k:Landroid/content/Context;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/f;->g(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->C(Ljava/lang/String;)V

    iget-object p1, v0, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->k:Landroid/content/Context;

    invoke-static {p1, v5}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->a(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->A(Ljava/lang/String;)V

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->P()Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v2, p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->i(Ljava/lang/Integer;)V

    const/4 p1, 0x1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v2, p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->j(Ljava/lang/Integer;)V

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->E()Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->F()Ljava/lang/Integer;

    move-result-object p3

    if-nez p1, :cond_84

    if-nez p3, :cond_84

    iget-object p1, v0, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->k:Landroid/content/Context;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->h(Landroid/content/Context;)Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v2, p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->b(Ljava/lang/Integer;)V

    iget-object p1, v0, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->k:Landroid/content/Context;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->x(Landroid/content/Context;)Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v2, p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->a(Ljava/lang/Integer;)V

    goto :goto_8a

    :cond_84
    invoke-virtual {v2, p3}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->a(Ljava/lang/Integer;)V

    invoke-virtual {v2, p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->b(Ljava/lang/Integer;)V

    :goto_8a
    iget-object p1, v0, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->k:Landroid/content/Context;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/s;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/aj;

    move-result-object p1

    invoke-interface {p1}, Lcom/huawei/openalliance/ad/ppskit/aj;->c()Z

    move-result p1

    if-eqz p1, :cond_9d

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->N()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->K(Ljava/lang/String;)V

    :cond_9d
    invoke-direct {p0, v2, v5, p2}, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;)V

    return-void
.end method

.method private a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;)V
    .registers 12

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->k:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->z(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_9

    goto :goto_5a

    :cond_9
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->l:Lcom/huawei/openalliance/ad/ppskit/kl;

    invoke-interface {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/kl;->cg(Ljava/lang/String;)I

    move-result v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->l:Lcom/huawei/openalliance/ad/ppskit/kl;

    invoke-interface {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/kl;->ce(Ljava/lang/String;)Z

    move-result v1

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->l:Lcom/huawei/openalliance/ad/ppskit/kl;

    invoke-interface {v2, p1}, Lcom/huawei/openalliance/ad/ppskit/kl;->cf(Ljava/lang/String;)Z

    move-result v2

    sget-object v3, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->c:Ljava/lang/String;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v5

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v6

    const/4 v7, 0x3

    new-array v7, v7, [Ljava/lang/Object;

    const/4 v8, 0x0

    aput-object v4, v7, v8

    const/4 v4, 0x1

    aput-object v5, v7, v4

    const/4 v5, 0x2

    aput-object v6, v7, v5

    const-string v6, "report allowed: %s, tag allowed: %s, audId allowed: %s"

    invoke-static {v3, v6, v7}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    if-ne v5, v0, :cond_3d

    goto :goto_5a

    :cond_3d
    if-ne v4, v0, :cond_43

    invoke-direct {p0, p2, p1, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->a(Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;Ljava/lang/String;ZZ)V

    return-void

    :cond_43
    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;->i()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->q()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_5b

    const-string v3, "00000000-0000-0000-0000-000000000000"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5a

    goto :goto_5b

    :cond_5a
    :goto_5a
    return-void

    :cond_5b
    :goto_5b
    invoke-direct {p0, p2, p1, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->a(Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;Ljava/lang/String;ZZ)V

    return-void
.end method

.method private a(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;IILjava/lang/String;JZLcom/huawei/openalliance/ad/ppskit/net/http/Response;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdTimeStatistics;Z)V
    .registers 29

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/handlers/z$3;

    move-object v1, p0

    move-object/from16 v5, p1

    move-object/from16 v2, p2

    move/from16 v7, p3

    move-object/from16 v6, p4

    move/from16 v4, p5

    move/from16 v13, p6

    move-object/from16 v14, p7

    move-wide/from16 v8, p8

    move/from16 v10, p10

    move-object/from16 v11, p11

    move-object/from16 v3, p12

    move/from16 v12, p13

    invoke-direct/range {v0 .. v14}, Lcom/huawei/openalliance/ad/ppskit/handlers/z$3;-><init>(Lcom/huawei/openalliance/ad/ppskit/handlers/z;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdTimeStatistics;ILjava/lang/String;Ljava/lang/String;IJZLcom/huawei/openalliance/ad/ppskit/net/http/Response;ZILjava/lang/String;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->d(Ljava/lang/Runnable;)V

    return-void
.end method

.method private a(I)Z
    .registers 3

    const/16 v0, 0xc8

    if-lt p1, v0, :cond_e

    const/16 v0, 0x12c

    if-ge p1, v0, :cond_e

    const/16 v0, 0xcc

    if-eq p1, v0, :cond_e

    const/4 p1, 0x1

    return p1

    :cond_e
    const/4 p1, 0x0

    return p1
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/handlers/z;I)Z
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->a(I)Z

    move-result p0

    return p0
.end method

.method private a(Ljava/lang/Boolean;)Z
    .registers 2

    if-eqz p1, :cond_b

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-nez p1, :cond_9

    goto :goto_b

    :cond_9
    const/4 p1, 0x0

    return p1

    :cond_b
    :goto_b
    const/4 p1, 0x1

    return p1
.end method

.method public static synthetic b(Lcom/huawei/openalliance/ad/ppskit/handlers/z;)Landroid/content/Context;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->k:Landroid/content/Context;

    return-object p0
.end method

.method private b(Ljava/lang/String;ILcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;)Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;
    .registers 13

    const/4 v7, 0x0

    const/4 v8, 0x1

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move-object v3, p3

    invoke-direct/range {v0 .. v8}, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->a(Ljava/lang/String;ILcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/lang/String;I)Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;

    move-result-object p1

    return-object p1
.end method

.method private b(Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/fe;)Lcom/huawei/openalliance/ad/ppskit/beans/server/AppConfigReq;
    .registers 9

    if-nez p3, :cond_b

    sget-object p1, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->c:Ljava/lang/String;

    const-string p2, "SDK parameter is null"

    invoke-static {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x0

    return-object p1

    :cond_b
    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/beans/server/AppConfigReq;

    invoke-virtual {p3}, Lcom/huawei/openalliance/ad/ppskit/fe;->a()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AppConfigReq;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->l:Lcom/huawei/openalliance/ad/ppskit/kl;

    invoke-interface {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/kl;->g(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AppConfigReq;->d(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->k:Landroid/content/Context;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->b(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AppConfigReq;->f(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AppConfigReq;->g(Ljava/lang/String;)V

    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->o(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AppConfigReq;->j(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->k:Landroid/content/Context;

    invoke-static {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->a(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AppConfigReq;->h(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->k:Landroid/content/Context;

    invoke-static {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/xt;->a(Landroid/content/Context;Ljava/lang/String;)Landroid/util/Pair;

    move-result-object v1

    if-eqz v1, :cond_48

    iget-object v1, v1, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AppConfigReq;->e(Ljava/lang/String;)V

    :cond_48
    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->a(Lcom/huawei/openalliance/ad/ppskit/beans/server/AppConfigReq;)V

    const v1, 0x1d0e0fc

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AppConfigReq;->i(Ljava/lang/String;)V

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/App;

    invoke-direct {v1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/App;-><init>()V

    invoke-virtual {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/App;->c(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->k:Landroid/content/Context;

    invoke-static {v2, p1}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->b(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/App;->h(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AppConfigReq;->a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/App;)V

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;

    invoke-direct {v1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;-><init>()V

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->k:Landroid/content/Context;

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->a(Landroid/content/Context;)V

    invoke-virtual {p3}, Lcom/huawei/openalliance/ad/ppskit/fe;->d()Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->i(Ljava/lang/Integer;)V

    const/4 v2, 0x1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->j(Ljava/lang/Integer;)V

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AppConfigReq;->a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;)V

    invoke-static {p2}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v1

    const-wide/32 v3, 0x7c6a190

    cmp-long p2, v1, v3

    if-ltz p2, :cond_a4

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->l:Lcom/huawei/openalliance/ad/ppskit/kl;

    invoke-interface {p2, p1}, Lcom/huawei/openalliance/ad/ppskit/kl;->bI(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p2

    if-nez p2, :cond_a4

    invoke-virtual {p3}, Lcom/huawei/openalliance/ad/ppskit/fe;->c()Ljava/lang/String;

    move-result-object p2

    :goto_a0
    invoke-virtual {v0, p2}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AppConfigReq;->l(Ljava/lang/String;)V

    goto :goto_ab

    :cond_a4
    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->l:Lcom/huawei/openalliance/ad/ppskit/kl;

    invoke-interface {p2, p1}, Lcom/huawei/openalliance/ad/ppskit/kl;->bI(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    goto :goto_a0

    :goto_ab
    invoke-virtual {p3}, Lcom/huawei/openalliance/ad/ppskit/fe;->b()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/String;)Z

    move-result p2

    if-nez p2, :cond_c9

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->k:Landroid/content/Context;

    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/handlers/ak;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/ko;

    move-result-object p2

    invoke-interface {p2, p1}, Lcom/huawei/openalliance/ad/ppskit/ko;->d(Ljava/lang/String;)Ljava/util/List;

    move-result-object p2

    invoke-virtual {v0, p2}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AppConfigReq;->a(Ljava/util/List;)V

    invoke-virtual {p3}, Lcom/huawei/openalliance/ad/ppskit/fe;->b()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AppConfigReq;->m(Ljava/lang/String;)V

    :cond_c9
    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->k:Landroid/content/Context;

    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/handlers/ak;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/ko;

    move-result-object p2

    invoke-interface {p2, p1}, Lcom/huawei/openalliance/ad/ppskit/ko;->e(Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AppConfigReq;->b(Ljava/util/List;)V

    return-object v0
.end method

.method private static b(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kg;
    .registers 3

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->e:[B

    monitor-enter v0

    :try_start_3
    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->d:Lcom/huawei/openalliance/ad/ppskit/kg;

    if-nez v1, :cond_11

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/handlers/z;

    invoke-direct {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/z;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->d:Lcom/huawei/openalliance/ad/ppskit/kg;

    goto :goto_11

    :catchall_f
    move-exception p0

    goto :goto_15

    :cond_11
    :goto_11
    sget-object p0, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->d:Lcom/huawei/openalliance/ad/ppskit/kg;

    monitor-exit v0

    return-object p0

    :goto_15
    monitor-exit v0
    :try_end_16
    .catchall {:try_start_3 .. :try_end_16} :catchall_f

    throw p0
.end method

.method private b(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/of;
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->t:[B

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->o:Lcom/huawei/openalliance/ad/ppskit/of;

    if-eqz v1, :cond_14

    iget v1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->q:I

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->l:Lcom/huawei/openalliance/ad/ppskit/kl;

    invoke-interface {v2, p1}, Lcom/huawei/openalliance/ad/ppskit/kl;->o(Ljava/lang/String;)I

    move-result v2

    if-eq v1, v2, :cond_1f

    goto :goto_14

    :catchall_12
    move-exception p1

    goto :goto_23

    :cond_14
    :goto_14
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->l:Lcom/huawei/openalliance/ad/ppskit/kl;

    invoke-interface {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/kl;->o(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->q:I

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->b()V

    :cond_1f
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->o:Lcom/huawei/openalliance/ad/ppskit/of;

    monitor-exit v0

    return-object p1

    :goto_23
    monitor-exit v0
    :try_end_24
    .catchall {:try_start_3 .. :try_end_24} :catchall_12

    throw p1
.end method

.method private b(Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions;)Ljava/lang/Integer;
    .registers 2

    if-eqz p1, :cond_7

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions;->r()Ljava/lang/Boolean;

    move-result-object p1

    goto :goto_8

    :cond_7
    const/4 p1, 0x0

    :goto_8
    if-eqz p1, :cond_13

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    :goto_e
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1

    :cond_13
    const/4 p1, 0x0

    goto :goto_e
.end method

.method private b(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;)Ljava/util/Map;
    .registers 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;",
            "Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->k:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->z(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_a

    const/4 p1, 0x0

    return-object p1

    :cond_a
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->k:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/utils/cp;

    move-result-object v6

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/handlers/z$2;

    move-object v2, p0

    move-object v3, p1

    move-object v5, p2

    move-object v4, p3

    invoke-direct/range {v1 .. v6}, Lcom/huawei/openalliance/ad/ppskit/handlers/z$2;-><init>(Lcom/huawei/openalliance/ad/ppskit/handlers/z;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;Lcom/huawei/openalliance/ad/ppskit/utils/cp;)V

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->a(Ljava/lang/Runnable;)V

    invoke-virtual {v6}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->am()Ljava/util/Map;

    move-result-object p1

    return-object p1
.end method

.method private b(Ljava/util/List;)Ljava/util/Map;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/CachedContentTplate;",
            ">;)",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result v1

    if-eqz v1, :cond_c

    goto :goto_2b

    :cond_c
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_10
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2b

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/CachedContentTplate;

    if-nez v1, :cond_1f

    goto :goto_10

    :cond_1f
    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/CachedContentTplate;->a()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/CachedContentTplate;->b()Ljava/util/List;

    move-result-object v1

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_10

    :cond_2b
    :goto_2b
    return-object v0
.end method

.method private b()V
    .registers 6

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->c:Ljava/lang/String;

    iget v1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->q:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x1

    new-array v3, v2, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object v1, v3, v4

    const-string v1, "createThirdRequester lib switch: %d"

    invoke-static {v0, v1, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/net/http/d$a;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->k:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/net/http/d$a;-><init>(Landroid/content/Context;)V

    iget v1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->q:I

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/net/http/d$a;->c(I)Lcom/huawei/openalliance/ad/ppskit/net/http/d$a;

    move-result-object v0

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/oc;

    invoke-direct {v1}, Lcom/huawei/openalliance/ad/ppskit/oc;-><init>()V

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/net/http/d$a;->b(Lcom/huawei/openalliance/ad/ppskit/ow;)Lcom/huawei/openalliance/ad/ppskit/net/http/d$a;

    move-result-object v0

    invoke-virtual {v0, v2}, Lcom/huawei/openalliance/ad/ppskit/net/http/d$a;->a(Z)Lcom/huawei/openalliance/ad/ppskit/net/http/d$a;

    move-result-object v0

    invoke-virtual {v0, v4}, Lcom/huawei/openalliance/ad/ppskit/net/http/d$a;->b(Z)Lcom/huawei/openalliance/ad/ppskit/net/http/d$a;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/net/http/d$a;->h()Lcom/huawei/openalliance/ad/ppskit/net/http/d;

    move-result-object v0

    const-class v1, Lcom/huawei/openalliance/ad/ppskit/of;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/net/http/d;->a(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/huawei/openalliance/ad/ppskit/of;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->o:Lcom/huawei/openalliance/ad/ppskit/of;

    return-void
.end method

.method private b(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;)Z
    .registers 4

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->r()Ljava/lang/String;

    move-result-object v0

    const-string v1, "1"

    invoke-static {v1, v0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_16

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->q()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_2b

    :cond_16
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->C()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_2d

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->B()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_2b

    goto :goto_2d

    :cond_2b
    const/4 p1, 0x0

    return p1

    :cond_2d
    :goto_2d
    const/4 p1, 0x1

    return p1
.end method

.method private c(Ljava/lang/String;)I
    .registers 7

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->k:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->b(Landroid/content/Context;)Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    const/4 v3, -0x1

    if-nez v0, :cond_35

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->h()Z

    move-result v0

    if-eqz v0, :cond_35

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->k:Landroid/content/Context;

    invoke-static {p1}, Lcom/huawei/hms/ads/consent/inter/Consent;->getInstance(Landroid/content/Context;)Lcom/huawei/hms/ads/consent/inter/Consent;

    move-result-object p1

    invoke-virtual {p1}, Lcom/huawei/hms/ads/consent/inter/Consent;->getNpaAccordingToServerConsent()Ljava/lang/Integer;

    move-result-object p1

    if-eqz p1, :cond_2d

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->c:Ljava/lang/String;

    new-array v2, v2, [Ljava/lang/Object;

    aput-object p1, v2, v1

    const-string v1, "fat sdk, got npa according to server consent: %s"

    invoke-static {v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    return p1

    :cond_2d
    sget-object p1, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->c:Ljava/lang/String;

    const-string v0, "fat sdk, no cached consent status."

    :goto_31
    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return v3

    :cond_35
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->l:Lcom/huawei/openalliance/ad/ppskit/kl;

    invoke-interface {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/kl;->bG(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_42

    sget-object p1, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->c:Ljava/lang/String;

    const-string v0, "need consent: false"

    goto :goto_31

    :cond_42
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->l:Lcom/huawei/openalliance/ad/ppskit/kl;

    invoke-interface {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/kl;->an(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/4 v4, 0x2

    if-ne v4, v0, :cond_50

    return v3

    :cond_50
    sget-object v3, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->c:Ljava/lang/String;

    new-array v2, v2, [Ljava/lang/Object;

    aput-object p1, v2, v1

    const-string p1, "got npa according to consent result status: %s"

    invoke-static {v3, p1, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return v0
.end method

.method private c(Ljava/lang/String;Ljava/util/List;)Lcom/huawei/openalliance/ad/ppskit/beans/server/EventReportRsp;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;",
            ">;)",
            "Lcom/huawei/openalliance/ad/ppskit/beans/server/EventReportRsp;"
        }
    .end annotation

    const/4 v0, 0x0

    if-eqz p2, :cond_47

    invoke-interface {p2}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_a

    goto :goto_47

    :cond_a
    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/beans/server/AnalysisReportReq;

    invoke-direct {v1, p2}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AnalysisReportReq;-><init>(Ljava/util/List;)V

    :try_start_f
    const-string p2, "3.4.66.300"

    invoke-direct {p0, v1, p2, p1, v0}, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->a(Lcom/huawei/openalliance/ad/ppskit/beans/base/ReqBean;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object p2

    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/oh;->a(Ljava/util/Map;)V

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->a(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/od;

    move-result-object v2

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/g;->a(Ljava/lang/String;)Ljava/util/Map;

    move-result-object p1

    invoke-interface {v2, v1, p2, p1}, Lcom/huawei/openalliance/ad/ppskit/od;->a(Lcom/huawei/openalliance/ad/ppskit/beans/server/AnalysisReportReq;Ljava/util/Map;Ljava/util/Map;)Lcom/huawei/openalliance/ad/ppskit/net/http/Response;

    move-result-object p1

    if-eqz p1, :cond_46

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->b()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/huawei/openalliance/ad/ppskit/beans/server/EventReportRsp;

    if-eqz p2, :cond_3e

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->a()I

    move-result p1

    const/16 v1, 0xc8

    if-ne p1, v1, :cond_38

    const/4 p1, 0x0

    goto :goto_39

    :cond_38
    const/4 p1, 0x1

    :goto_39
    iput p1, p2, Lcom/huawei/openalliance/ad/ppskit/beans/base/RspBean;->responseCode:I
    :try_end_3b
    .catchall {:try_start_f .. :try_end_3b} :catchall_3c

    return-object p2

    :catchall_3c
    move-exception p1

    goto :goto_3f

    :cond_3e
    return-object p2

    :goto_3f
    sget-object p2, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->c:Ljava/lang/String;

    const-string v1, "uploadEvents:"

    invoke-static {v1, p2, p1}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_46
    return-object v0

    :cond_47
    :goto_47
    sget-object p1, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->c:Ljava/lang/String;

    const-string p2, "fail to upload cache events, events is empty"

    invoke-static {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method

.method private c(Ljava/util/List;)Ljava/util/List;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;",
            ">;)",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;",
            ">;"
        }
    .end annotation

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_9
    :goto_9
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_28

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;

    const-string v2, "exception"

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;->i()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_9

    invoke-interface {p1}, Ljava/util/Iterator;->remove()V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_9

    :cond_28
    return-object v0
.end method

.method private c()V
    .registers 10

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->k:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/og;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/og;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/og;->a()Z

    move-result v1

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/og;->b()Z

    move-result v0

    const/4 v2, 0x2

    if-eqz v1, :cond_13

    const/4 v3, 0x2

    goto :goto_15

    :cond_13
    iget v3, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->p:I

    :goto_15
    iput-boolean v1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->r:Z

    sget-object v4, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->c:Ljava/lang/String;

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v5

    iget v6, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->p:I

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    const/4 v7, 0x3

    new-array v7, v7, [Ljava/lang/Object;

    const/4 v8, 0x0

    aput-object v1, v7, v8

    const/4 v1, 0x1

    aput-object v5, v7, v1

    aput-object v6, v7, v2

    const-string v1, "isNetworkKitEnable: %s, isQuicEnable: %s, lib switch: %s"

    invoke-static {v4, v1, v7}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/net/http/d$a;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->k:Landroid/content/Context;

    invoke-direct {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/net/http/d$a;-><init>(Landroid/content/Context;)V

    invoke-virtual {v1, v3}, Lcom/huawei/openalliance/ad/ppskit/net/http/d$a;->c(I)Lcom/huawei/openalliance/ad/ppskit/net/http/d$a;

    move-result-object v1

    new-instance v2, Lcom/huawei/openalliance/ad/ppskit/ob;

    invoke-direct {v2}, Lcom/huawei/openalliance/ad/ppskit/ob;-><init>()V

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/net/http/d$a;->a(Lcom/huawei/openalliance/ad/ppskit/ow;)Lcom/huawei/openalliance/ad/ppskit/net/http/d$a;

    move-result-object v1

    new-instance v2, Lcom/huawei/openalliance/ad/ppskit/oc;

    invoke-direct {v2}, Lcom/huawei/openalliance/ad/ppskit/oc;-><init>()V

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/net/http/d$a;->b(Lcom/huawei/openalliance/ad/ppskit/ow;)Lcom/huawei/openalliance/ad/ppskit/net/http/d$a;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/net/http/d$a;->c(Z)Lcom/huawei/openalliance/ad/ppskit/net/http/d$a;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/net/http/d$a;->h()Lcom/huawei/openalliance/ad/ppskit/net/http/d;

    move-result-object v0

    const-class v1, Lcom/huawei/openalliance/ad/ppskit/od;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/net/http/d;->a(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/huawei/openalliance/ad/ppskit/od;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->n:Lcom/huawei/openalliance/ad/ppskit/od;

    return-void
.end method

.method private d(Ljava/lang/String;)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->m:Lcom/huawei/openalliance/ad/ppskit/kj;

    if-nez v0, :cond_c

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->k:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/handlers/ad;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/handlers/ad;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->m:Lcom/huawei/openalliance/ad/ppskit/kj;

    :cond_c
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->m:Lcom/huawei/openalliance/ad/ppskit/kj;

    if-eqz v0, :cond_13

    invoke-interface {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/kj;->b(Ljava/lang/String;)V

    :cond_13
    return-void
.end method

.method private d()Z
    .registers 3

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    if-lt v0, v1, :cond_29

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->k:Landroid/content/Context;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/s;->b(Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_20

    const/16 v1, 0x1c

    if-ge v0, v1, :cond_20

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->k:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/s;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/aj;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->k:Landroid/content/Context;

    invoke-interface {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/aj;->a(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_29

    :cond_20
    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/s;->a()Z

    move-result v0

    if-eqz v0, :cond_27

    goto :goto_29

    :cond_27
    const/4 v0, 0x0

    return v0

    :cond_29
    :goto_29
    const/4 v0, 0x1

    return v0
.end method

.method private e(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/net/http/Response;
    .registers 13

    const-string v1, "end request"

    new-instance v2, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;

    invoke-direct {v2}, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;-><init>()V

    const/4 v3, 0x0

    :try_start_8
    const-class v0, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/pj$a;->a(Ljava/lang/Class;)Lcom/huawei/openalliance/ad/ppskit/pj;

    move-result-object v4

    if-nez p1, :cond_17

    const-string v0, ""

    goto :goto_18

    :catchall_13
    move-exception v0

    move-object p1, v0

    move-object v6, v3

    goto :goto_5b

    :cond_17
    move-object v0, p1

    :goto_18
    new-instance v10, Ljava/io/ByteArrayInputStream;

    invoke-static {}, Ljava/nio/charset/Charset;->defaultCharset()Ljava/nio/charset/Charset;

    move-result-object v5

    invoke-virtual {v0, v5}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    invoke-direct {v10, v0}, Ljava/io/ByteArrayInputStream;-><init>([B)V
    :try_end_25
    .catchall {:try_start_8 .. :try_end_25} :catchall_13

    :try_start_25
    new-instance v6, Ljava/io/BufferedInputStream;

    invoke-direct {v6, v10}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V
    :try_end_2a
    .catchall {:try_start_25 .. :try_end_2a} :catchall_57

    if-nez p1, :cond_2f

    const/4 p1, -0x1

    const/4 v5, -0x1

    goto :goto_33

    :cond_2f
    const/16 p1, 0xc8

    const/16 v5, 0xc8

    :goto_33
    :try_start_33
    invoke-virtual {v6}, Ljava/io/InputStream;->available()I

    move-result p1

    invoke-virtual {v2, v5}, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->a(I)V

    int-to-long v7, p1

    new-instance v9, Lcom/huawei/openalliance/ad/ppskit/oc;

    invoke-direct {v9}, Lcom/huawei/openalliance/ad/ppskit/oc;-><init>()V

    invoke-interface/range {v4 .. v9}, Lcom/huawei/openalliance/ad/ppskit/pj;->a(ILjava/io/InputStream;JLcom/huawei/openalliance/ad/ppskit/ow;)Landroid/util/Pair;

    move-result-object p1

    invoke-virtual {v2, p1}, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->a(Landroid/util/Pair;)V
    :try_end_47
    .catchall {:try_start_33 .. :try_end_47} :catchall_53

    invoke-static {v10}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    invoke-static {v6}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    sget-object p1, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->c:Ljava/lang/String;

    invoke-static {p1, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-object v2

    :catchall_53
    move-exception v0

    move-object p1, v0

    :goto_55
    move-object v3, v10

    goto :goto_5b

    :catchall_57
    move-exception v0

    move-object p1, v0

    move-object v6, v3

    goto :goto_55

    :goto_5b
    :try_start_5b
    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->c:Ljava/lang/String;

    const-string v4, "fillResponseData error"

    invoke-static {v0, v4}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->a(Ljava/lang/Throwable;)V
    :try_end_65
    .catchall {:try_start_5b .. :try_end_65} :catchall_6f

    invoke-static {v3}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    invoke-static {v6}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-object v2

    :catchall_6f
    move-exception v0

    move-object p1, v0

    invoke-static {v3}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    invoke-static {v6}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->c:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    throw p1
.end method


# virtual methods
.method public a(Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/fe;)Landroid/util/Pair;
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Lcom/huawei/openalliance/ad/ppskit/fe;",
            ")",
            "Landroid/util/Pair<",
            "Lcom/huawei/openalliance/ad/ppskit/beans/server/AppConfigRsp;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x0

    :try_start_1
    invoke-direct {p0, p1, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->b(Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/fe;)Lcom/huawei/openalliance/ad/ppskit/beans/server/AppConfigReq;

    move-result-object p2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->a(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/od;

    move-result-object p3

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->l:Lcom/huawei/openalliance/ad/ppskit/kl;

    invoke-interface {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/kl;->bK(Ljava/lang/String;)Z

    move-result v1

    const-string v2, "3.4.66.300"

    invoke-direct {p0, p2, v2, p1, v0}, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->a(Lcom/huawei/openalliance/ad/ppskit/beans/base/ReqBean;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v2

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/g;->a(Ljava/lang/String;)Ljava/util/Map;

    move-result-object v3

    invoke-interface {p3, v1, p2, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/od;->a(ZLcom/huawei/openalliance/ad/ppskit/beans/server/AppConfigReq;Ljava/util/Map;Ljava/util/Map;)Lcom/huawei/openalliance/ad/ppskit/net/http/Response;

    move-result-object p2

    if-eqz p2, :cond_59

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->b()Ljava/lang/Object;

    move-result-object p3

    if-eqz p3, :cond_59

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->b()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/huawei/openalliance/ad/ppskit/beans/server/AppConfigRsp;

    invoke-virtual {p3}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AppConfigRsp;->W()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->d(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->l:Lcom/huawei/openalliance/ad/ppskit/kl;

    invoke-virtual {p3}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AppConfigRsp;->l()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, p1, v2}, Lcom/huawei/openalliance/ad/ppskit/kl;->a(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->a()I

    move-result p1

    const/16 v1, 0xc8

    if-ne p1, v1, :cond_45

    const/4 p1, 0x0

    goto :goto_46

    :cond_45
    const/4 p1, 0x1

    :goto_46
    iput p1, p3, Lcom/huawei/openalliance/ad/ppskit/beans/base/RspBean;->responseCode:I

    new-instance p1, Landroid/util/Pair;

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->r()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p3, p2}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_51
    .catchall {:try_start_1 .. :try_end_51} :catchall_52

    return-object p1

    :catchall_52
    sget-object p1, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->c:Ljava/lang/String;

    const-string p2, "requestAppConfig Exception"

    invoke-static {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_59
    return-object v0
.end method

.method public a(Ljava/lang/String;ILcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;)Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->b(Ljava/lang/String;ILcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;)Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;

    move-result-object p1

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;->i()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;

    move-result-object p2

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->a()V

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;->a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;)V

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;->a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Location;)V

    return-object p1
.end method

.method public a(Ljava/lang/String;Ljava/util/List;)Lcom/huawei/openalliance/ad/ppskit/beans/server/EventReportRsp;
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdEvent;",
            ">;)",
            "Lcom/huawei/openalliance/ad/ppskit/beans/server/EventReportRsp;"
        }
    .end annotation

    const/4 v0, 0x0

    if-eqz p2, :cond_c1

    invoke-interface {p2}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_b

    goto/16 :goto_c1

    :cond_b
    invoke-direct {p0, p2}, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->c(Ljava/util/List;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_1a

    invoke-direct {p0, p1, v1}, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->c(Ljava/lang/String;Ljava/util/List;)Lcom/huawei/openalliance/ad/ppskit/beans/server/EventReportRsp;

    move-result-object v1

    goto :goto_1b

    :cond_1a
    move-object v1, v0

    :goto_1b
    invoke-interface {p2}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_22

    return-object v1

    :cond_22
    new-instance v2, Lcom/huawei/openalliance/ad/ppskit/beans/server/EventReportReq;

    invoke-direct {v2, p2}, Lcom/huawei/openalliance/ad/ppskit/beans/server/EventReportReq;-><init>(Ljava/util/List;)V

    const/4 p2, 0x1

    :try_start_28
    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->a(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/od;

    move-result-object v3

    const-string v4, "3.4.66.300"

    invoke-direct {p0, v2, v4, p1, v0}, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->a(Lcom/huawei/openalliance/ad/ppskit/beans/base/ReqBean;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v4

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/g;->a(Ljava/lang/String;)Ljava/util/Map;

    move-result-object p1

    invoke-interface {v3, v2, v4, p1}, Lcom/huawei/openalliance/ad/ppskit/od;->a(Lcom/huawei/openalliance/ad/ppskit/beans/server/EventReportReq;Ljava/util/Map;Ljava/util/Map;)Lcom/huawei/openalliance/ad/ppskit/net/http/Response;

    move-result-object p1

    if-eqz p1, :cond_86

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->b()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/huawei/openalliance/ad/ppskit/beans/server/EventReportRsp;
    :try_end_42
    .catch Ljava/lang/IllegalArgumentException; {:try_start_28 .. :try_end_42} :catch_7a
    .catch Ljava/lang/Exception; {:try_start_28 .. :try_end_42} :catch_78

    :try_start_42
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->d()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_57

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->a()I

    move-result v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_57

    :catch_51
    move-exception p1

    move-object v0, v2

    goto :goto_87

    :catch_54
    move-exception p1

    move-object v0, v2

    goto :goto_a5

    :cond_57
    :goto_57
    if-eqz v2, :cond_6a

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->a()I

    move-result p1

    const/16 v3, 0xc8

    if-ne p1, v3, :cond_63

    const/4 p1, 0x0

    goto :goto_64

    :cond_63
    const/4 p1, 0x1

    :goto_64
    iput p1, v2, Lcom/huawei/openalliance/ad/ppskit/beans/base/RspBean;->responseCode:I

    iput-object v0, v2, Lcom/huawei/openalliance/ad/ppskit/beans/base/RspBean;->errorReason:Ljava/lang/String;

    move-object v0, v2

    goto :goto_74

    :cond_6a
    new-instance p1, Lcom/huawei/openalliance/ad/ppskit/beans/server/EventReportRsp;

    invoke-direct {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/server/EventReportRsp;-><init>()V
    :try_end_6f
    .catch Ljava/lang/IllegalArgumentException; {:try_start_42 .. :try_end_6f} :catch_54
    .catch Ljava/lang/Exception; {:try_start_42 .. :try_end_6f} :catch_51

    :try_start_6f
    iput p2, p1, Lcom/huawei/openalliance/ad/ppskit/beans/base/RspBean;->responseCode:I

    iput-object v0, p1, Lcom/huawei/openalliance/ad/ppskit/beans/base/RspBean;->errorReason:Ljava/lang/String;
    :try_end_73
    .catch Ljava/lang/IllegalArgumentException; {:try_start_6f .. :try_end_73} :catch_81
    .catch Ljava/lang/Exception; {:try_start_6f .. :try_end_73} :catch_7c

    move-object v0, p1

    :goto_74
    :try_start_74
    invoke-direct {p0, v1, v0}, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->a(Lcom/huawei/openalliance/ad/ppskit/beans/server/EventReportRsp;Lcom/huawei/openalliance/ad/ppskit/beans/server/EventReportRsp;)V
    :try_end_77
    .catch Ljava/lang/IllegalArgumentException; {:try_start_74 .. :try_end_77} :catch_7a
    .catch Ljava/lang/Exception; {:try_start_74 .. :try_end_77} :catch_78

    return-object v0

    :catch_78
    move-exception p1

    goto :goto_87

    :catch_7a
    move-exception p1

    goto :goto_a5

    :catch_7c
    move-exception v0

    move-object v5, v0

    move-object v0, p1

    move-object p1, v5

    goto :goto_87

    :catch_81
    move-exception v0

    move-object v5, v0

    move-object v0, p1

    move-object p1, v5

    goto :goto_a5

    :cond_86
    return-object v0

    :goto_87
    sget-object v2, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->c:Ljava/lang/String;

    const-string v3, "uploadEvents Exception"

    invoke-static {v2, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    if-nez v0, :cond_c0

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/beans/server/EventReportRsp;

    invoke-direct {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/server/EventReportRsp;-><init>()V

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    iput-object p1, v0, Lcom/huawei/openalliance/ad/ppskit/beans/base/RspBean;->errorReason:Ljava/lang/String;

    iput p2, v0, Lcom/huawei/openalliance/ad/ppskit/beans/base/RspBean;->responseCode:I

    :goto_a1
    invoke-direct {p0, v1, v0}, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->a(Lcom/huawei/openalliance/ad/ppskit/beans/server/EventReportRsp;Lcom/huawei/openalliance/ad/ppskit/beans/server/EventReportRsp;)V

    goto :goto_c0

    :goto_a5
    sget-object v2, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->c:Ljava/lang/String;

    const-string v3, "uploadEvents IllegalArgumentException"

    invoke-static {v2, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    if-nez v0, :cond_c0

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/beans/server/EventReportRsp;

    invoke-direct {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/server/EventReportRsp;-><init>()V

    iput p2, v0, Lcom/huawei/openalliance/ad/ppskit/beans/base/RspBean;->responseCode:I

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    iput-object p1, v0, Lcom/huawei/openalliance/ad/ppskit/beans/base/RspBean;->errorReason:Ljava/lang/String;

    goto :goto_a1

    :cond_c0
    :goto_c0
    return-object v0

    :cond_c1
    :goto_c1
    sget-object p1, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->c:Ljava/lang/String;

    const-string p2, "fail to upload cache events, events is empty"

    invoke-static {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/beans/server/InstallAuthReq;)Lcom/huawei/openalliance/ad/ppskit/beans/server/InstallAuthRsp;
    .registers 6

    const/4 v0, 0x0

    if-eqz p1, :cond_5e

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/server/InstallAuthReq;->g()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_5e

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/server/InstallAuthReq;->h()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_5e

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/server/InstallAuthReq;->k()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_5e

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/server/InstallAuthReq;->o()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_2c

    goto :goto_5e

    :cond_2c
    :try_start_2c
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/server/InstallAuthReq;->g()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->a(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/od;

    move-result-object v1

    const-string v2, "3.4.66.300"

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->k:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, p1, v2, v3, v0}, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->a(Lcom/huawei/openalliance/ad/ppskit/beans/base/ReqBean;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v2

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/server/InstallAuthReq;->g()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/huawei/openalliance/ad/ppskit/utils/g;->a(Ljava/lang/String;)Ljava/util/Map;

    move-result-object v3

    invoke-interface {v1, p1, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/od;->a(Lcom/huawei/openalliance/ad/ppskit/beans/server/InstallAuthReq;Ljava/util/Map;Ljava/util/Map;)Lcom/huawei/openalliance/ad/ppskit/net/http/Response;

    move-result-object p1

    if-eqz p1, :cond_5d

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->b()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/huawei/openalliance/ad/ppskit/beans/server/InstallAuthRsp;
    :try_end_54
    .catchall {:try_start_2c .. :try_end_54} :catchall_55

    return-object p1

    :catchall_55
    move-exception p1

    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->c:Ljava/lang/String;

    const-string v2, "installAuth:"

    invoke-static {v2, v1, p1}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_5d
    return-object v0

    :cond_5e
    :goto_5e
    sget-object p1, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->c:Ljava/lang/String;

    const-string v1, "fail to auth, parameter is null"

    invoke-static {p1, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method

.method public a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;II)Lcom/huawei/openalliance/ad/ppskit/beans/server/PermissionRsp;
    .registers 14

    :try_start_0
    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/beans/server/PermissionReq;

    move-object v1, p3

    move-object v2, p4

    move-object v3, p5

    move v4, p6

    move v5, p7

    invoke-direct/range {v0 .. v5}, Lcom/huawei/openalliance/ad/ppskit/beans/server/PermissionReq;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;II)V

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->a(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/od;

    move-result-object p3

    const-string p4, "3.4.66.300"

    invoke-direct {p0, v0, p4, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->a(Lcom/huawei/openalliance/ad/ppskit/beans/base/ReqBean;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object p2

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/g;->a(Ljava/lang/String;)Ljava/util/Map;

    move-result-object p1

    invoke-interface {p3, v0, p2, p1}, Lcom/huawei/openalliance/ad/ppskit/od;->a(Lcom/huawei/openalliance/ad/ppskit/beans/server/PermissionReq;Ljava/util/Map;Ljava/util/Map;)Lcom/huawei/openalliance/ad/ppskit/net/http/Response;

    move-result-object p1

    if-eqz p1, :cond_32

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->b()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/huawei/openalliance/ad/ppskit/beans/server/PermissionRsp;
    :try_end_24
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_24} :catch_2d
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_24} :catch_25

    return-object p1

    :catch_25
    sget-object p1, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->c:Ljava/lang/String;

    const-string p2, "requestPermission Exception"

    :goto_29
    invoke-static {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_32

    :catch_2d
    sget-object p1, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->c:Ljava/lang/String;

    const-string p2, "requestPermission IllegalArgumentException"

    goto :goto_29

    :cond_32
    :goto_32
    const/4 p1, 0x0

    return-object p1
.end method

.method public a(Ljava/lang/String;Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/beans/server/ThirdReportRsp;
    .registers 6

    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_f

    sget-object p1, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->c:Ljava/lang/String;

    const-string p2, "fail to report to thirdParty event, thirdParty url is empty"

    invoke-static {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-object v1

    :cond_f
    :try_start_f
    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->b(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/of;

    move-result-object v0

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->l:Lcom/huawei/openalliance/ad/ppskit/kl;

    invoke-interface {v2, p1}, Lcom/huawei/openalliance/ad/ppskit/kl;->p(Ljava/lang/String;)I

    move-result p1

    invoke-interface {v0, p2, p1}, Lcom/huawei/openalliance/ad/ppskit/of;->a(Ljava/lang/String;I)Lcom/huawei/openalliance/ad/ppskit/net/http/Response;

    move-result-object p1

    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/beans/server/ThirdReportRsp;

    invoke-direct {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/server/ThirdReportRsp;-><init>()V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->a()I

    move-result v0

    invoke-virtual {p2, v0}, Lcom/huawei/openalliance/ad/ppskit/beans/server/ThirdReportRsp;->a(I)V

    const/16 v2, 0xc8

    if-lt v0, v2, :cond_31

    const/16 v2, 0x12c

    if-lt v0, v2, :cond_35

    :cond_31
    const/16 v2, 0x12e

    if-ne v0, v2, :cond_37

    :cond_35
    const/4 v0, 0x0

    goto :goto_38

    :cond_37
    const/4 v0, 0x1

    :goto_38
    iput v0, p2, Lcom/huawei/openalliance/ad/ppskit/beans/base/RspBean;->responseCode:I

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->d()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p2, Lcom/huawei/openalliance/ad/ppskit/beans/base/RspBean;->errorReason:Ljava/lang/String;
    :try_end_40
    .catch Ljava/lang/IllegalArgumentException; {:try_start_f .. :try_end_40} :catch_49
    .catch Ljava/lang/Exception; {:try_start_f .. :try_end_40} :catch_41

    return-object p2

    :catch_41
    sget-object p1, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->c:Ljava/lang/String;

    const-string p2, "reportThirdPartyEvent exception"

    :goto_45
    invoke-static {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_4e

    :catch_49
    sget-object p1, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->c:Ljava/lang/String;

    const-string p2, "reportThirdPartyEvent IllegalArgumentException"

    goto :goto_45

    :goto_4e
    return-object v1
.end method

.method public a(Ljava/lang/String;Ljava/lang/String;ILcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/lang/String;JLjava/util/List;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdTimeStatistics;ZI)Lcom/huawei/openalliance/ad/ppskit/net/http/Response;
    .registers 27
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "I",
            "Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            "J",
            "Ljava/util/List<",
            "Ljava/lang/Long;",
            ">;",
            "Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdTimeStatistics;",
            "ZI)",
            "Lcom/huawei/openalliance/ad/ppskit/net/http/Response<",
            "Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;",
            ">;"
        }
    .end annotation

    move-object/from16 v9, p12

    move-wide/from16 v10, p9

    invoke-virtual {v9, v10, v11}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdTimeStatistics;->d(J)V

    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->o(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    move-object v0, p0

    move-object v1, p1

    move v2, p3

    move-object/from16 v3, p4

    move-object/from16 v4, p5

    move-object/from16 v5, p6

    move-object/from16 v6, p7

    move/from16 v8, p14

    invoke-direct/range {v0 .. v8}, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->a(Ljava/lang/String;ILcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/lang/String;I)Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;

    move-result-object v4

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-virtual {v9, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdTimeStatistics;->c(J)V

    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->c:Ljava/lang/String;

    const-string v2, "do ad req"

    invoke-static {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    move-object/from16 v5, p8

    invoke-virtual {v4, v5}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;->d(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->k:Landroid/content/Context;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->b(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_3a

    invoke-virtual {v4, p2}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;->e(Ljava/lang/String;)V

    :cond_3a
    invoke-static/range {p11 .. p11}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result v1

    if-nez v1, :cond_45

    move-object/from16 v1, p11

    invoke-virtual {v4, v1}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;->f(Ljava/util/List;)V

    :cond_45
    invoke-virtual/range {p4 .. p4}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->k()Z

    move-result v1

    if-nez v1, :cond_55

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/tc;

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->k:Landroid/content/Context;

    invoke-direct {v1, v3}, Lcom/huawei/openalliance/ad/ppskit/tc;-><init>(Landroid/content/Context;)V

    invoke-virtual {v1, v4}, Lcom/huawei/openalliance/ad/ppskit/tc;->a(Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;)V

    :cond_55
    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, v4

    move-object v8, v9

    move-wide v6, v10

    move v4, p3

    move/from16 v9, p13

    invoke-direct/range {v0 .. v9}, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->a(Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;ILjava/lang/String;JLcom/huawei/openalliance/ad/ppskit/beans/metadata/AdTimeStatistics;Z)Lcom/huawei/openalliance/ad/ppskit/net/http/Response;

    move-result-object v1

    return-object v1
.end method

.method public a(Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;)Lcom/huawei/openalliance/ad/ppskit/net/http/Response;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;",
            ")",
            "Lcom/huawei/openalliance/ad/ppskit/net/http/Response<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->a(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/od;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->l:Lcom/huawei/openalliance/ad/ppskit/kl;

    invoke-interface {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/kl;->aG(Ljava/lang/String;)Z

    move-result v1

    const-string v2, "3.4.66.300"

    invoke-direct {p0, p3, v2, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->a(Lcom/huawei/openalliance/ad/ppskit/beans/base/ReqBean;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object p2

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/g;->a(Ljava/lang/String;)Ljava/util/Map;

    move-result-object p1

    invoke-interface {v0, v1, p3, p2, p1}, Lcom/huawei/openalliance/ad/ppskit/od;->b(ZLcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;Ljava/util/Map;Ljava/util/Map;)Lcom/huawei/openalliance/ad/ppskit/net/http/Response;

    move-result-object p1

    return-object p1
.end method

.method public a(Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;Ljava/util/List;I)Lcom/huawei/openalliance/ad/ppskit/net/http/Response;
    .registers 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;I)",
            "Lcom/huawei/openalliance/ad/ppskit/net/http/Response<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    if-nez p3, :cond_4

    const/4 p1, 0x0

    return-object p1

    :cond_4
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->k:Landroid/content/Context;

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/handlers/b;->a(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1f

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->c:Ljava/lang/String;

    const-string v1, "request from ad rec engine for fat"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->k:Landroid/content/Context;

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    move-object v6, p4

    move v7, p5

    invoke-static/range {v2 .. v7}, Lcom/huawei/openalliance/ad/ppskit/handlers/b;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;Ljava/util/List;I)Lcom/huawei/openalliance/ad/ppskit/net/http/Response;

    move-result-object p1

    return-object p1

    :cond_1f
    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    invoke-virtual {p0, v3, v4, v5}, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->a(Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;)Lcom/huawei/openalliance/ad/ppskit/net/http/Response;

    move-result-object p1

    return-object p1
.end method

.method public a(Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;Ljava/util/List;ILjava/util/List;)Lcom/huawei/openalliance/ad/ppskit/net/http/Response;
    .registers 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;I",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Lcom/huawei/openalliance/ad/ppskit/net/http/Response<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->k:Landroid/content/Context;

    invoke-static {p2, p1}, Lcom/huawei/openalliance/ad/ppskit/handlers/b;->a(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_1b

    sget-object p2, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->c:Ljava/lang/String;

    const-string v0, "api request from ad rec engine for fat"

    invoke-static {p2, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->k:Landroid/content/Context;

    move-object v2, p1

    move-object v3, p3

    move-object v4, p4

    move v5, p5

    move-object v6, p6

    invoke-static/range {v1 .. v6}, Lcom/huawei/openalliance/ad/ppskit/handlers/b;->a(Landroid/content/Context;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;Ljava/util/List;ILjava/util/List;)Lcom/huawei/openalliance/ad/ppskit/net/http/Response;

    move-result-object p1

    return-object p1

    :cond_1b
    move-object v3, p3

    new-instance p1, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;

    invoke-direct {p1}, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;-><init>()V

    const/16 p2, 0xc8

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->a(I)V

    invoke-static {v3}, Lcom/huawei/openalliance/ad/ppskit/utils/bq;->b(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->a(Ljava/lang/Object;)V

    return-object p1
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;)Lcom/huawei/openalliance/ad/ppskit/sourcefetch/d;
    .registers 4

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->k:Landroid/content/Context;

    invoke-direct {v0, v1, p1}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;)V

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;->a()Lcom/huawei/openalliance/ad/ppskit/sourcefetch/d;

    move-result-object p1

    return-object p1
.end method

.method public a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JLjava/util/List;)Ljava/util/Map;
    .registers 22
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "J",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;",
            ">;"
        }
    .end annotation

    new-instance v14, Ljava/util/HashMap;

    const/4 v1, 0x4

    invoke-direct {v14, v1}, Ljava/util/HashMap;-><init>(I)V

    move-object/from16 v1, p3

    invoke-direct {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->e(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/net/http/Response;

    move-result-object v11

    const/4 v1, 0x1

    invoke-virtual {v11, v1}, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->c(I)V

    invoke-virtual {v11}, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->b()Ljava/lang/Object;

    move-result-object v2

    move-object v4, v2

    check-cast v4, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->d()J

    move-result-wide v2

    sub-long v8, v2, p4

    if-nez v4, :cond_37

    invoke-virtual {v11}, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->a()I

    move-result v6

    invoke-virtual {v11}, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->d()Ljava/lang/String;

    move-result-object v7

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v3, -0x1

    const-string v4, ""

    const/4 v5, -0x1

    const/4 v10, 0x0

    move-object v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    invoke-direct/range {v0 .. v13}, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->a(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;IILjava/lang/String;JZLcom/huawei/openalliance/ad/ppskit/net/http/Response;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdTimeStatistics;Z)V

    return-object v14

    :cond_37
    invoke-virtual {v11}, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->a()I

    move-result v2

    const/16 v3, 0xc8

    if-ne v2, v3, :cond_40

    const/4 v1, 0x0

    :cond_40
    iput v1, v4, Lcom/huawei/openalliance/ad/ppskit/beans/base/RspBean;->responseCode:I

    invoke-virtual {v4}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;->n()Ljava/lang/String;

    move-result-object v6

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->l:Lcom/huawei/openalliance/ad/ppskit/kl;

    invoke-virtual {v4}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;->i()Ljava/lang/String;

    move-result-object v2

    move-object/from16 v3, p1

    invoke-interface {v1, v3, v2}, Lcom/huawei/openalliance/ad/ppskit/kl;->b(Ljava/lang/String;Ljava/lang/String;)V

    move-object v0, p0

    move-object/from16 v2, p2

    move-object/from16 v5, p6

    move-object v1, v3

    move-object v7, v11

    move-object v3, v14

    invoke-direct/range {v0 .. v9}, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->a(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;Ljava/util/List;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/net/http/Response;J)Ljava/util/Map;

    move-result-object v1

    return-object v1
.end method

.method public a(Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/server/AdPreReq;)V
    .registers 7

    :try_start_0
    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->a(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/od;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->l:Lcom/huawei/openalliance/ad/ppskit/kl;

    invoke-interface {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/kl;->aG(Ljava/lang/String;)Z

    move-result v1

    const-string v2, "3.4.66.300"

    invoke-direct {p0, p3, v2, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->a(Lcom/huawei/openalliance/ad/ppskit/beans/base/ReqBean;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object p2

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/g;->a(Ljava/lang/String;)Ljava/util/Map;

    move-result-object p1

    invoke-interface {v0, v1, p3, p2, p1}, Lcom/huawei/openalliance/ad/ppskit/od;->a(ZLcom/huawei/openalliance/ad/ppskit/beans/server/AdPreReq;Ljava/util/Map;Ljava/util/Map;)Lcom/huawei/openalliance/ad/ppskit/net/http/Response;

    move-result-object p1

    sget-object p2, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->c:Ljava/lang/String;

    const-string p3, "pre request response: %s"

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->a()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    invoke-static {p2, p3, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_2d
    .catchall {:try_start_0 .. :try_end_2d} :catchall_2e

    return-void

    :catchall_2e
    sget-object p1, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->c:Ljava/lang/String;

    const-string p2, "preReq error."

    invoke-static {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public b(Ljava/lang/String;Ljava/util/List;)Lcom/huawei/openalliance/ad/ppskit/beans/server/AppDataCollectionRsp;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AppCollection;",
            ">;)",
            "Lcom/huawei/openalliance/ad/ppskit/beans/server/AppDataCollectionRsp;"
        }
    .end annotation

    const/4 v0, 0x0

    if-eqz p2, :cond_3e

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v1

    if-nez v1, :cond_a

    goto :goto_3e

    :cond_a
    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/beans/server/AppDataCollectionReq;

    invoke-direct {v1}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AppDataCollectionReq;-><init>()V

    invoke-virtual {v1, p2}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AppDataCollectionReq;->a(Ljava/util/List;)V

    :try_start_12
    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->a(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/od;

    move-result-object p2

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->l:Lcom/huawei/openalliance/ad/ppskit/kl;

    invoke-interface {v2, p1}, Lcom/huawei/openalliance/ad/ppskit/kl;->aG(Ljava/lang/String;)Z

    move-result v2

    invoke-direct {p0, p1, v1}, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/base/ReqBean;)Ljava/util/Map;

    move-result-object v3

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/g;->a(Ljava/lang/String;)Ljava/util/Map;

    move-result-object p1

    invoke-interface {p2, v2, v1, v3, p1}, Lcom/huawei/openalliance/ad/ppskit/od;->a(ZLcom/huawei/openalliance/ad/ppskit/beans/server/AppDataCollectionReq;Ljava/util/Map;Ljava/util/Map;)Lcom/huawei/openalliance/ad/ppskit/net/http/Response;

    move-result-object p1

    if-eqz p1, :cond_3e

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->b()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/huawei/openalliance/ad/ppskit/beans/server/AppDataCollectionRsp;
    :try_end_30
    .catch Ljava/lang/IllegalArgumentException; {:try_start_12 .. :try_end_30} :catch_39
    .catch Ljava/lang/Exception; {:try_start_12 .. :try_end_30} :catch_31

    return-object p1

    :catch_31
    sget-object p1, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->c:Ljava/lang/String;

    const-string p2, "reportAppDataCollection Exception"

    :goto_35
    invoke-static {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_3e

    :catch_39
    sget-object p1, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->c:Ljava/lang/String;

    const-string p2, "reportAppDataCollection IllegalArgumentException"

    goto :goto_35

    :cond_3e
    :goto_3e
    return-object v0
.end method

###### Class com.huawei.openalliance.ad.ppskit.handlers.z.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.handlers.z$1)
.class Lcom/huawei/openalliance/ad/ppskit/handlers/z$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Landroid/content/Context;

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/handlers/z;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/handlers/z;Landroid/content/Context;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/z$1;->b:Lcom/huawei/openalliance/ad/ppskit/handlers/z;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/z$1;->a:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/z$1;->a:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/cy;->a(Landroid/content/Context;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.handlers.z.AnonymousClass2 (com.huawei.openalliance.ad.ppskit.handlers.z$2)
.class Lcom/huawei/openalliance/ad/ppskit/handlers/z$2;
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

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;

.field final synthetic c:Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;

.field final synthetic d:Lcom/huawei/openalliance/ad/ppskit/utils/cp;

.field final synthetic e:Lcom/huawei/openalliance/ad/ppskit/handlers/z;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/handlers/z;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;Lcom/huawei/openalliance/ad/ppskit/utils/cp;)V
    .registers 6

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/z$2;->e:Lcom/huawei/openalliance/ad/ppskit/handlers/z;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/z$2;->a:Ljava/lang/String;

    iput-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/z$2;->b:Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;

    iput-object p4, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/z$2;->c:Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;

    iput-object p5, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/z$2;->d:Lcom/huawei/openalliance/ad/ppskit/utils/cp;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 9

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/z$2;->e:Lcom/huawei/openalliance/ad/ppskit/handlers/z;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->a(Lcom/huawei/openalliance/ad/ppskit/handlers/z;)Lcom/huawei/openalliance/ad/ppskit/kl;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/z$2;->a:Ljava/lang/String;

    invoke-interface {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/kl;->ax(Ljava/lang/String;)J

    move-result-wide v0

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/z$2;->b:Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;->i()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;

    move-result-object v2

    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    :try_start_17
    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/z$2;->e:Lcom/huawei/openalliance/ad/ppskit/handlers/z;

    invoke-static {v4}, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->b(Lcom/huawei/openalliance/ad/ppskit/handlers/z;)Landroid/content/Context;

    move-result-object v4

    invoke-static {v4, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->k(Landroid/content/Context;J)Ljava/lang/Integer;

    move-result-object v4

    if-eqz v4, :cond_34

    const-string v5, "hw_d005"

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v5, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_34

    :catchall_31
    move-exception v0

    goto/16 :goto_165

    :cond_34
    :goto_34
    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/z$2;->e:Lcom/huawei/openalliance/ad/ppskit/handlers/z;

    invoke-static {v4}, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->b(Lcom/huawei/openalliance/ad/ppskit/handlers/z;)Landroid/content/Context;

    move-result-object v4

    invoke-static {v4, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->l(Landroid/content/Context;J)Ljava/lang/Integer;

    move-result-object v4

    if-eqz v4, :cond_4d

    const-string v5, "hw_d006"

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v5, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_4d
    const-string v4, "hw_d007"

    iget-object v5, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/z$2;->e:Lcom/huawei/openalliance/ad/ppskit/handlers/z;

    invoke-static {v5}, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->b(Lcom/huawei/openalliance/ad/ppskit/handlers/z;)Landroid/content/Context;

    move-result-object v5

    invoke-static {v5, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->h(Landroid/content/Context;J)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v4, "hw_u002"

    iget-object v5, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/z$2;->e:Lcom/huawei/openalliance/ad/ppskit/handlers/z;

    invoke-static {v5}, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->b(Lcom/huawei/openalliance/ad/ppskit/handlers/z;)Landroid/content/Context;

    move-result-object v5

    invoke-static {v5}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->x(Landroid/content/Context;)Z

    move-result v5

    if-eqz v5, :cond_6d

    const-string v5, "1"

    goto :goto_6f

    :cond_6d
    const-string v5, "0"

    :goto_6f
    invoke-virtual {v3, v4, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v4, "hw_d001"

    iget-object v5, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/z$2;->e:Lcom/huawei/openalliance/ad/ppskit/handlers/z;

    invoke-static {v5}, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->b(Lcom/huawei/openalliance/ad/ppskit/handlers/z;)Landroid/content/Context;

    move-result-object v5

    invoke-static {v5}, Lcom/huawei/openalliance/ad/ppskit/utils/f;->x(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v4, "hw_d002"

    iget-object v5, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/z$2;->e:Lcom/huawei/openalliance/ad/ppskit/handlers/z;

    invoke-static {v5}, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->b(Lcom/huawei/openalliance/ad/ppskit/handlers/z;)Landroid/content/Context;

    move-result-object v5

    invoke-static {v5}, Lcom/huawei/openalliance/ad/ppskit/utils/f;->w(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    if-eqz v2, :cond_9b

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->J()Ljava/lang/Long;

    move-result-object v4

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->M()Ljava/lang/Long;

    move-result-object v2

    goto :goto_af

    :cond_9b
    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/z$2;->e:Lcom/huawei/openalliance/ad/ppskit/handlers/z;

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->b(Lcom/huawei/openalliance/ad/ppskit/handlers/z;)Landroid/content/Context;

    move-result-object v2

    invoke-static {v2, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->e(Landroid/content/Context;J)Ljava/lang/Long;

    move-result-object v4

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/z$2;->e:Lcom/huawei/openalliance/ad/ppskit/handlers/z;

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->b(Lcom/huawei/openalliance/ad/ppskit/handlers/z;)Landroid/content/Context;

    move-result-object v2

    invoke-static {v2, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->f(Landroid/content/Context;J)Ljava/lang/Long;

    move-result-object v2

    :goto_af
    if-eqz v4, :cond_be

    const-string v5, "hw_d003"

    invoke-virtual {v4}, Ljava/lang/Long;->longValue()J

    move-result-wide v6

    invoke-static {v6, v7}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v5, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_be
    if-eqz v2, :cond_cd

    const-string v4, "hw_d004"

    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v5

    invoke-static {v5, v6}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v4, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_cd
    const-string v2, "hw_u001"

    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/z$2;->e:Lcom/huawei/openalliance/ad/ppskit/handlers/z;

    invoke-static {v4}, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->b(Lcom/huawei/openalliance/ad/ppskit/handlers/z;)Landroid/content/Context;

    move-result-object v4

    invoke-static {v4}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/utils/cp;

    move-result-object v4

    invoke-virtual {v4}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->ad()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v2, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/z$2;->e:Lcom/huawei/openalliance/ad/ppskit/handlers/z;

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->b(Lcom/huawei/openalliance/ad/ppskit/handlers/z;)Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->b(Landroid/content/Context;)Z

    move-result v2

    if-eqz v2, :cond_13e

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/z$2;->e:Lcom/huawei/openalliance/ad/ppskit/handlers/z;

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->b(Lcom/huawei/openalliance/ad/ppskit/handlers/z;)Landroid/content/Context;

    move-result-object v2

    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/z$2;->a:Ljava/lang/String;

    invoke-static {v2, v4}, Lcom/huawei/openalliance/ad/ppskit/utils/bs;->b(Landroid/content/Context;Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/beans/inner/LocationSwitches;

    move-result-object v2

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/LocationSwitches;->c()Z

    move-result v2

    if-eqz v2, :cond_13e

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/z$2;->e:Lcom/huawei/openalliance/ad/ppskit/handlers/z;

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->a(Lcom/huawei/openalliance/ad/ppskit/handlers/z;)Lcom/huawei/openalliance/ad/ppskit/kl;

    move-result-object v2

    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/z$2;->a:Ljava/lang/String;

    invoke-interface {v2, v4}, Lcom/huawei/openalliance/ad/ppskit/kl;->aq(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_13e

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/z$2;->e:Lcom/huawei/openalliance/ad/ppskit/handlers/z;

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->b(Lcom/huawei/openalliance/ad/ppskit/handlers/z;)Landroid/content/Context;

    move-result-object v2

    invoke-static {v2, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->a(Landroid/content/Context;J)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_12f

    const-string v4, "hw_d008"

    const-string v5, "UTF-8"

    invoke-virtual {v2, v5}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v2

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/utils/t;->a([B)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v4, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_12f
    const-string v2, "hw_d009"

    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/z$2;->e:Lcom/huawei/openalliance/ad/ppskit/handlers/z;

    invoke-static {v4}, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->b(Lcom/huawei/openalliance/ad/ppskit/handlers/z;)Landroid/content/Context;

    move-result-object v4

    invoke-static {v4, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->b(Landroid/content/Context;J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v2, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_13e
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/z$2;->c:Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->G()Ljava/lang/Integer;

    move-result-object v0

    if-eqz v0, :cond_153

    const-string v1, "hw_m001"

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_153
    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/xd;->a()Lcom/huawei/openalliance/ad/ppskit/xc;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/xc;->b()Ljava/util/Map;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/bv;->a(Ljava/util/Map;)Z

    move-result v1

    if-nez v1, :cond_17c

    invoke-virtual {v3, v0}, Ljava/util/HashMap;->putAll(Ljava/util/Map;)V
    :try_end_164
    .catchall {:try_start_17 .. :try_end_164} :catchall_31

    goto :goto_17c

    :goto_165
    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->a()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object v0, v2, v4

    const-string v0, "config tag error:%s"

    invoke-static {v1, v0, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_17c
    :goto_17c
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/z$2;->d:Lcom/huawei/openalliance/ad/ppskit/utils/cp;

    invoke-virtual {v0, v3}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->a(Ljava/util/Map;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.handlers.z.AnonymousClass3 (com.huawei.openalliance.ad.ppskit.handlers.z$3)
.class Lcom/huawei/openalliance/ad/ppskit/handlers/z$3;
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

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdTimeStatistics;

.field final synthetic c:I

.field final synthetic d:Ljava/lang/String;

.field final synthetic e:Ljava/lang/String;

.field final synthetic f:I

.field final synthetic g:J

.field final synthetic h:Z

.field final synthetic i:Lcom/huawei/openalliance/ad/ppskit/net/http/Response;

.field final synthetic j:Z

.field final synthetic k:I

.field final synthetic l:Ljava/lang/String;

.field final synthetic m:Lcom/huawei/openalliance/ad/ppskit/handlers/z;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/handlers/z;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdTimeStatistics;ILjava/lang/String;Ljava/lang/String;IJZLcom/huawei/openalliance/ad/ppskit/net/http/Response;ZILjava/lang/String;)V
    .registers 15

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/z$3;->m:Lcom/huawei/openalliance/ad/ppskit/handlers/z;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/z$3;->a:Ljava/lang/String;

    iput-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/z$3;->b:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdTimeStatistics;

    iput p4, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/z$3;->c:I

    iput-object p5, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/z$3;->d:Ljava/lang/String;

    iput-object p6, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/z$3;->e:Ljava/lang/String;

    iput p7, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/z$3;->f:I

    iput-wide p8, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/z$3;->g:J

    iput-boolean p10, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/z$3;->h:Z

    iput-object p11, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/z$3;->i:Lcom/huawei/openalliance/ad/ppskit/net/http/Response;

    iput-boolean p12, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/z$3;->j:Z

    iput p13, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/z$3;->k:I

    iput-object p14, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/z$3;->l:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 12

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/av;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/z$3;->m:Lcom/huawei/openalliance/ad/ppskit/handlers/z;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->b(Lcom/huawei/openalliance/ad/ppskit/handlers/z;)Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/av;-><init>(Landroid/content/Context;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/z$3;->a:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/aq;->b(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/z$3;->b:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdTimeStatistics;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/bq;->b(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v9

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/z$3;->m:Lcom/huawei/openalliance/ad/ppskit/handlers/z;

    iget v2, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/z$3;->c:I

    invoke-static {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->a(Lcom/huawei/openalliance/ad/ppskit/handlers/z;I)Z

    move-result v1

    if-eqz v1, :cond_34

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/z$3;->d:Ljava/lang/String;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/z$3;->e:Ljava/lang/String;

    iget v3, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/z$3;->f:I

    iget v4, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/z$3;->c:I

    iget-wide v5, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/z$3;->g:J

    iget-boolean v7, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/z$3;->h:Z

    iget-object v8, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/z$3;->i:Lcom/huawei/openalliance/ad/ppskit/net/http/Response;

    iget-boolean v10, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/z$3;->j:Z

    invoke-virtual/range {v0 .. v10}, Lcom/huawei/openalliance/ad/ppskit/av;->a(Ljava/lang/String;Ljava/lang/String;IIJZLcom/huawei/openalliance/ad/ppskit/net/http/Response;Ljava/lang/String;Z)V

    return-void

    :cond_34
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/z$3;->d:Ljava/lang/String;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/z$3;->e:Ljava/lang/String;

    iget v3, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/z$3;->f:I

    iget v4, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/z$3;->k:I

    iget-object v5, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/z$3;->l:Ljava/lang/String;

    iget v6, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/z$3;->c:I

    iget-wide v7, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/z$3;->g:J

    iget-boolean v9, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/z$3;->h:Z

    iget-object v10, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/z$3;->i:Lcom/huawei/openalliance/ad/ppskit/net/http/Response;

    invoke-virtual/range {v0 .. v10}, Lcom/huawei/openalliance/ad/ppskit/av;->a(Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;IJZLcom/huawei/openalliance/ad/ppskit/net/http/Response;)V

    return-void
.end method
