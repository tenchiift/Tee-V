###### Class com.huawei.openalliance.ad.ppskit.ws (com.huawei.openalliance.ad.ppskit.ws)
.class public Lcom/huawei/openalliance/ad/ppskit/ws;
.super Ljava/lang/Object;


# static fields
.field private static a:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private static b:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Ljava/lang/ref/SoftReference<",
            "Lcom/huawei/openalliance/ad/ppskit/wz;",
            ">;>;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/huawei/openalliance/ad/ppskit/ws;->a:Ljava/util/List;

    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    sput-object v0, Lcom/huawei/openalliance/ad/ppskit/ws;->b:Landroid/util/SparseArray;

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/ws;->a:Ljava/util/List;

    const/4 v1, 0x1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/ws;->a:Ljava/util/List;

    const/16 v1, 0x10

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/ws;->a:Ljava/util/List;

    const/4 v1, -0x1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/ws;->a:Ljava/util/List;

    const/16 v1, 0x3c

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/ws;->a:Ljava/util/List;

    const/4 v1, 0x7

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/ws;->a:Ljava/util/List;

    const/4 v1, 0x3

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/ws;->a:Ljava/util/List;

    const/16 v1, 0x9

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/ws;->a:Ljava/util/List;

    const/16 v1, 0xc

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/ws;->a:Ljava/util/List;

    const/16 v1, 0x8

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/ws;->a:Ljava/util/List;

    const/16 v1, 0xd

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/ws;->a:Ljava/util/List;

    const/16 v1, 0x12

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a(Landroid/content/Context;I)Lcom/huawei/openalliance/ad/ppskit/wz;
    .registers 4

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/ws;->b:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/ref/SoftReference;

    if-eqz v0, :cond_11

    invoke-virtual {v0}, Ljava/lang/ref/SoftReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/huawei/openalliance/ad/ppskit/wz;

    goto :goto_12

    :cond_11
    const/4 v0, 0x0

    :goto_12
    if-nez v0, :cond_23

    invoke-static {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/ws;->b(Landroid/content/Context;I)Lcom/huawei/openalliance/ad/ppskit/wz;

    move-result-object p0

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/ws;->b:Landroid/util/SparseArray;

    new-instance v1, Ljava/lang/ref/SoftReference;

    invoke-direct {v1, p0}, Ljava/lang/ref/SoftReference;-><init>(Ljava/lang/Object;)V

    invoke-virtual {v0, p1, v1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    return-object p0

    :cond_23
    return-object v0
.end method

.method public static a(Ljava/lang/String;Landroid/content/Context;)V
    .registers 4

    if-nez p1, :cond_3

    goto :goto_21

    :cond_3
    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/ws;->a:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_9
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_21

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-static {p1, v1}, Lcom/huawei/openalliance/ad/ppskit/ws;->a(Landroid/content/Context;I)Lcom/huawei/openalliance/ad/ppskit/wz;

    move-result-object v1

    invoke-interface {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/wz;->d(Ljava/lang/String;)V

    goto :goto_9

    :cond_21
    :goto_21
    return-void
.end method

.method private static b(Landroid/content/Context;I)Lcom/huawei/openalliance/ad/ppskit/wz;
    .registers 3

    const/4 v0, -0x1

    if-eq p1, v0, :cond_37

    const/4 v0, 0x1

    if-eq p1, v0, :cond_31

    const/4 v0, 0x7

    if-eq p1, v0, :cond_2b

    const/16 v0, 0xc

    if-eq p1, v0, :cond_25

    const/16 v0, 0x10

    if-eq p1, v0, :cond_31

    const/16 v0, 0x12

    if-eq p1, v0, :cond_31

    const/16 v0, 0x3c

    if-eq p1, v0, :cond_1f

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/wu;

    invoke-direct {v0, p0, p1}, Lcom/huawei/openalliance/ad/ppskit/wu;-><init>(Landroid/content/Context;I)V

    return-object v0

    :cond_1f
    new-instance p1, Lcom/huawei/openalliance/ad/ppskit/wv;

    invoke-direct {p1, p0}, Lcom/huawei/openalliance/ad/ppskit/wv;-><init>(Landroid/content/Context;)V

    return-object p1

    :cond_25
    new-instance p1, Lcom/huawei/openalliance/ad/ppskit/wt;

    invoke-direct {p1, p0}, Lcom/huawei/openalliance/ad/ppskit/wt;-><init>(Landroid/content/Context;)V

    return-object p1

    :cond_2b
    new-instance p1, Lcom/huawei/openalliance/ad/ppskit/ww;

    invoke-direct {p1, p0}, Lcom/huawei/openalliance/ad/ppskit/ww;-><init>(Landroid/content/Context;)V

    return-object p1

    :cond_31
    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/wx;

    invoke-direct {v0, p0, p1}, Lcom/huawei/openalliance/ad/ppskit/wx;-><init>(Landroid/content/Context;I)V

    return-object v0

    :cond_37
    new-instance p1, Lcom/huawei/openalliance/ad/ppskit/wn;

    invoke-direct {p1, p0}, Lcom/huawei/openalliance/ad/ppskit/wn;-><init>(Landroid/content/Context;)V

    return-object p1
.end method
