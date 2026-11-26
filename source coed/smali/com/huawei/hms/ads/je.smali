###### Class com.huawei.hms.ads.je (com.huawei.hms.ads.je)
.class public Lcom/huawei/hms/ads/je;
.super Ljava/lang/Object;


# static fields
.field private static B:Ljava/util/Map; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final C:I = 0x0

.field private static final Code:Ljava/lang/String; = "ClctCtxProcessor"

.field private static final I:[B

.field private static final V:[B

.field private static Z:Lcom/huawei/hms/ads/je;


# instance fields
.field private D:I

.field private F:I

.field private L:I

.field private S:I

.field private a:I

.field private b:I

.field private c:I

.field private d:Landroid/content/Context;

.field private e:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 2

    const/4 v0, 0x0

    new-array v1, v0, [B

    sput-object v1, Lcom/huawei/hms/ads/je;->V:[B

    new-array v0, v0, [B

    sput-object v0, Lcom/huawei/hms/ads/je;->I:[B

    new-instance v0, Lj$/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Lj$/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v0, Lcom/huawei/hms/ads/je;->B:Ljava/util/Map;

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Lcom/huawei/hms/ads/je;->S:I

    iput v0, p0, Lcom/huawei/hms/ads/je;->F:I

    iput v0, p0, Lcom/huawei/hms/ads/je;->D:I

    iput v0, p0, Lcom/huawei/hms/ads/je;->L:I

    iput v0, p0, Lcom/huawei/hms/ads/je;->a:I

    iput v0, p0, Lcom/huawei/hms/ads/je;->b:I

    const/16 v0, 0x64

    iput v0, p0, Lcom/huawei/hms/ads/je;->c:I

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/hms/ads/je;->d:Landroid/content/Context;

    :try_start_1a
    const-class p1, Lcom/huawei/openalliance/ad/views/PPSNativeView;

    sget v0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->A:I

    iput-object p1, p0, Lcom/huawei/hms/ads/je;->e:Ljava/lang/Class;
    :try_end_20
    .catchall {:try_start_1a .. :try_end_20} :catchall_21

    return-void

    :catchall_21
    const-string p1, "ClctCtxProcessor"

    const-string v0, "init unClctViewClass error"

    invoke-static {p1, v0}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static Code(Landroid/content/Context;)Lcom/huawei/hms/ads/je;
    .registers 1

    invoke-static {p0}, Lcom/huawei/hms/ads/je;->I(Landroid/content/Context;)Lcom/huawei/hms/ads/je;

    move-result-object p0

    return-object p0
.end method

.method private Code(Landroid/view/View;II)Ljava/util/List;
    .registers 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/View;",
            "II)",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    if-nez p1, :cond_4

    const/4 p1, 0x0

    return-object p1

    :cond_4
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    instance-of v1, p1, Landroid/view/ViewGroup;

    if-eqz v1, :cond_bd

    const/4 v1, 0x1

    add-int/2addr p3, v1

    iget v2, p0, Lcom/huawei/hms/ads/je;->c:I

    const/4 v3, 0x0

    if-lt p3, v2, :cond_24

    const-string p1, "ClctCtxProcessor"

    const-string p2, "autoContentRur outer round %s "

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    new-array v1, v1, [Ljava/lang/Object;

    aput-object p3, v1, v3

    invoke-static {p1, p2, v1}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-object v0

    :cond_24
    check-cast p1, Landroid/view/ViewGroup;

    const/4 v2, 0x0

    :goto_27
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v4

    if-ge v2, v4, :cond_bd

    invoke-virtual {p1, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    invoke-direct {p0, v4}, Lcom/huawei/hms/ads/je;->Code(Landroid/view/View;)Z

    move-result v5

    if-eqz v5, :cond_39

    goto/16 :goto_b9

    :cond_39
    instance-of v5, v4, Landroid/widget/TextView;

    if-eqz v5, :cond_9e

    invoke-virtual {v4}, Landroid/view/View;->isShown()Z

    move-result v5

    if-eqz v5, :cond_9e

    sget-object v5, Lcom/huawei/hms/ads/je;->I:[B

    monitor-enter v5

    :try_start_46
    move-object v6, v4

    check-cast v6, Landroid/widget/TextView;

    invoke-virtual {v6}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v6

    invoke-interface {v6}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v6

    iget v7, p0, Lcom/huawei/hms/ads/je;->S:I

    if-ge v7, p2, :cond_88

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v8

    add-int/2addr v7, v8

    if-le v7, p2, :cond_88

    iget v7, p0, Lcom/huawei/hms/ads/je;->S:I

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v8

    add-int/2addr v7, v8

    iput v7, p0, Lcom/huawei/hms/ads/je;->S:I

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v7

    iget v8, p0, Lcom/huawei/hms/ads/je;->S:I

    sub-int/2addr v7, v8

    add-int/2addr v7, p2

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v8

    if-le v7, v8, :cond_7a

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v7

    goto :goto_7a

    :catchall_78
    move-exception p1

    goto :goto_9c

    :cond_7a
    :goto_7a
    invoke-virtual {v6, v3, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v7

    if-nez v7, :cond_9a

    :goto_84
    invoke-virtual {v0, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_9a

    :cond_88
    iget v7, p0, Lcom/huawei/hms/ads/je;->S:I

    if-ge v7, p2, :cond_9a

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v8

    add-int/2addr v7, v8

    iput v7, p0, Lcom/huawei/hms/ads/je;->S:I

    invoke-static {v6}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v7

    if-nez v7, :cond_9a

    goto :goto_84

    :cond_9a
    :goto_9a
    monitor-exit v5

    goto :goto_9e

    :goto_9c
    monitor-exit v5
    :try_end_9d
    .catchall {:try_start_46 .. :try_end_9d} :catchall_78

    throw p1

    :cond_9e
    :goto_9e
    iget v5, p0, Lcom/huawei/hms/ads/je;->S:I

    if-lt v5, p2, :cond_b2

    const-string p1, "ClctCtxProcessor"

    const-string p3, "autoContentSize maxSize %s"

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    new-array v1, v1, [Ljava/lang/Object;

    aput-object p2, v1, v3

    invoke-static {p1, p3, v1}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-object v0

    :cond_b2
    invoke-direct {p0, v4, p2, p3}, Lcom/huawei/hms/ads/je;->Code(Landroid/view/View;II)Ljava/util/List;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    :goto_b9
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_27

    :cond_bd
    return-object v0
.end method

.method private Code(Landroid/content/Context;Ljava/util/Map;)Ljava/util/Map;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    invoke-static {p2}, Lcom/huawei/openalliance/ad/utils/ai;->Code(Ljava/util/Map;)Z

    move-result v1

    if-nez v1, :cond_1f

    const-string v1, "title"

    invoke-direct {p0, p1, v1, p2, v0}, Lcom/huawei/hms/ads/je;->Code(Landroid/content/Context;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;)V

    const-string v1, "content"

    invoke-direct {p0, p1, v1, p2, v0}, Lcom/huawei/hms/ads/je;->Code(Landroid/content/Context;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;)V

    const-string v1, "category"

    invoke-direct {p0, p1, v1, p2, v0}, Lcom/huawei/hms/ads/je;->Code(Landroid/content/Context;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;)V

    const-string v1, "subcategory"

    invoke-direct {p0, p1, v1, p2, v0}, Lcom/huawei/hms/ads/je;->Code(Landroid/content/Context;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;)V

    :cond_1f
    return-object v0
.end method

.method public static synthetic Code(Lcom/huawei/hms/ads/je;Landroid/content/Context;Ljava/util/Map;)Ljava/util/Map;
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/huawei/hms/ads/je;->Code(Landroid/content/Context;Ljava/util/Map;)Ljava/util/Map;

    move-result-object p0

    return-object p0
.end method

.method private Code(Landroid/app/Activity;Ljava/util/Map;I)V
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/lang/String;",
            ">;I)V"
        }
    .end annotation

    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Lcom/huawei/hms/ads/je;->F:I

    iput v0, p0, Lcom/huawei/hms/ads/je;->L:I

    iput v0, p0, Lcom/huawei/hms/ads/je;->a:I

    iput v0, p0, Lcom/huawei/hms/ads/je;->D:I

    invoke-virtual {p1}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v1

    iget v5, p0, Lcom/huawei/hms/ads/je;->b:I

    move-object v0, p0

    move-object v2, p2

    move v4, p3

    invoke-direct/range {v0 .. v5}, Lcom/huawei/hms/ads/je;->Code(Landroid/view/View;Ljava/util/Map;Ljava/util/Map;II)V

    invoke-static {v3}, Lcom/huawei/openalliance/ad/utils/ai;->Code(Ljava/util/Map;)Z

    move-result p2

    const-string p3, "contentAuto"

    const-string v1, "ClctCtxProcessor"

    if-nez p2, :cond_5b

    const-string p2, "title"

    sget-object v2, Lcom/huawei/hms/ads/je;->B:Ljava/util/Map;

    invoke-direct {p0, v3, p2, v2}, Lcom/huawei/hms/ads/je;->Code(Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;)Z

    const-string p2, "content"

    sget-object v2, Lcom/huawei/hms/ads/je;->B:Ljava/util/Map;

    invoke-direct {p0, v3, p2, v2}, Lcom/huawei/hms/ads/je;->Code(Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;)Z

    move-result p2

    if-nez p2, :cond_4c

    const-string p2, "no get cfg content, getAutoContent"

    invoke-static {v1, p2}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0, p1, v4}, Lcom/huawei/hms/ads/je;->Code(Landroid/app/Activity;I)[Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_4c

    array-length p2, p1

    if-lez p2, :cond_4c

    sget-object p2, Lcom/huawei/hms/ads/je;->B:Ljava/util/Map;

    invoke-interface {p2, p3, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_4c
    const-string p1, "category"

    sget-object p2, Lcom/huawei/hms/ads/je;->B:Ljava/util/Map;

    invoke-direct {p0, v3, p1, p2}, Lcom/huawei/hms/ads/je;->Code(Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;)Z

    const-string p1, "subcategory"

    sget-object p2, Lcom/huawei/hms/ads/je;->B:Ljava/util/Map;

    invoke-direct {p0, v3, p1, p2}, Lcom/huawei/hms/ads/je;->Code(Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;)Z

    return-void

    :cond_5b
    const-string p2, "no get cfg, getAutoContent"

    invoke-static {v1, p2}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0, p1, v4}, Lcom/huawei/hms/ads/je;->Code(Landroid/app/Activity;I)[Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_6e

    array-length p2, p1

    if-lez p2, :cond_6e

    sget-object p2, Lcom/huawei/hms/ads/je;->B:Ljava/util/Map;

    invoke-interface {p2, p3, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_6e
    return-void
.end method

.method private Code(Landroid/content/Context;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;)V
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    invoke-interface {p3, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/lang/String;

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Class;

    const-class v1, Ljava/util/List;

    invoke-static {p3, v1, v0}, Lcom/huawei/openalliance/ad/utils/aa;->V(Ljava/lang/String;Ljava/lang/Class;[Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/util/List;

    invoke-static {p3}, Lcom/huawei/openalliance/ad/utils/ad;->Code(Ljava/util/Collection;)Z

    move-result v0

    if-nez v0, :cond_3f

    invoke-interface {p3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p3

    :cond_1b
    :goto_1b
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3f

    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const-string v2, "id"

    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v0, v2, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_1b

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p4, v0, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1b

    :cond_3f
    return-void
.end method

.method private Code(Landroid/view/View;Ljava/util/Map;Ljava/util/Map;II)V
    .registers 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/View;",
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;>;II)V"
        }
    .end annotation

    instance-of v0, p1, Landroid/view/ViewGroup;

    if-eqz v0, :cond_f8

    const/4 v0, 0x1

    add-int/lit8 v6, p5, 0x1

    iget p5, p0, Lcom/huawei/hms/ads/je;->c:I

    if-lt v6, p5, :cond_21

    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "clctCfgContentDepth outer round "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p2, p0, Lcom/huawei/hms/ads/je;->c:I

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "ClctCtxProcessor"

    invoke-static {p2, p1}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_21
    check-cast p1, Landroid/view/ViewGroup;

    const/4 p5, 0x0

    const/4 v7, 0x0

    :goto_25
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-ge v7, v1, :cond_f8

    invoke-virtual {p1, v7}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    instance-of v1, v2, Landroid/widget/TextView;

    if-eqz v1, :cond_ea

    invoke-virtual {v2}, Landroid/view/View;->getId()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {p2, v3}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_ea

    move-object v3, v2

    check-cast v3, Landroid/widget/TextView;

    invoke-virtual {v3}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v3

    invoke-interface {v3}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {p2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-interface {p3, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_67

    invoke-interface {p3, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    goto :goto_6c

    :cond_67
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    :goto_6c
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v8

    const/4 v9, -0x1

    sparse-switch v8, :sswitch_data_fa

    goto :goto_a3

    :sswitch_78
    const-string v8, "subcategory"

    invoke-virtual {v1, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_81

    goto :goto_a3

    :cond_81
    const/4 v9, 0x3

    goto :goto_a3

    :sswitch_83
    const-string v8, "content"

    invoke-virtual {v1, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_8c

    goto :goto_a3

    :cond_8c
    const/4 v9, 0x2

    goto :goto_a3

    :sswitch_8e
    const-string v8, "title"

    invoke-virtual {v1, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_97

    goto :goto_a3

    :cond_97
    const/4 v9, 0x1

    goto :goto_a3

    :sswitch_99
    const-string v8, "category"

    invoke-virtual {v1, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_a2

    goto :goto_a3

    :cond_a2
    const/4 v9, 0x0

    :goto_a3
    packed-switch v9, :pswitch_data_10c

    const/4 v4, 0x0

    const/4 v8, 0x0

    goto :goto_c0

    :pswitch_a9
    iget v8, p0, Lcom/huawei/hms/ads/je;->a:I

    add-int/2addr v4, v8

    iput v4, p0, Lcom/huawei/hms/ads/je;->a:I

    goto :goto_c0

    :pswitch_af
    iget v8, p0, Lcom/huawei/hms/ads/je;->F:I

    add-int/2addr v4, v8

    iput v4, p0, Lcom/huawei/hms/ads/je;->F:I

    goto :goto_c0

    :pswitch_b5
    iget v8, p0, Lcom/huawei/hms/ads/je;->D:I

    add-int/2addr v4, v8

    iput v4, p0, Lcom/huawei/hms/ads/je;->D:I

    goto :goto_c0

    :pswitch_bb
    iget v8, p0, Lcom/huawei/hms/ads/je;->L:I

    add-int/2addr v4, v8

    iput v4, p0, Lcom/huawei/hms/ads/je;->L:I

    :goto_c0
    if-ge v8, p4, :cond_ce

    if-ge v4, p4, :cond_ce

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_e7

    :goto_ca
    invoke-interface {v5, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_e7

    :cond_ce
    if-ge v8, p4, :cond_e7

    if-lt v4, p4, :cond_e7

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v8

    add-int/2addr v8, p4

    sub-int/2addr v8, v4

    invoke-virtual {v3, p5, v8}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_e7

    invoke-virtual {v3, p5, v8}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    goto :goto_ca

    :cond_e7
    :goto_e7
    invoke-interface {p3, v1, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_ea
    move-object v1, p0

    move-object v3, p2

    move-object v4, p3

    move v5, p4

    invoke-direct/range {v1 .. v6}, Lcom/huawei/hms/ads/je;->Code(Landroid/view/View;Ljava/util/Map;Ljava/util/Map;II)V

    add-int/lit8 v7, v7, 0x1

    move-object p2, v3

    move-object p3, v4

    move p4, v5

    goto/16 :goto_25

    :cond_f8
    return-void

    nop

    :sswitch_data_fa
    .sparse-switch
        0x302bcfe -> :sswitch_99
        0x6942258 -> :sswitch_8e
        0x38b73479 -> :sswitch_83
        0x4d823b3e -> :sswitch_78
    .end sparse-switch

    :pswitch_data_10c
    .packed-switch 0x0
        :pswitch_bb
        :pswitch_b5
        :pswitch_af
        :pswitch_a9
    .end packed-switch
.end method

.method public static synthetic Code(Lcom/huawei/hms/ads/je;Landroid/app/Activity;Ljava/util/Map;I)V
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Lcom/huawei/hms/ads/je;->Code(Landroid/app/Activity;Ljava/util/Map;I)V

    return-void
.end method

.method private Code(Landroid/view/View;)Z
    .registers 3

    iget-object v0, p0, Lcom/huawei/hms/ads/je;->e:Ljava/lang/Class;

    if-eqz v0, :cond_c

    invoke-virtual {v0, p1}, Ljava/lang/Class;->isInstance(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_c

    const/4 p1, 0x1

    return p1

    :cond_c
    const/4 p1, 0x0

    return p1
.end method

.method private Code(Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;)Z
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;>;",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/String;",
            ">;)Z"
        }
    .end annotation

    invoke-interface {p1, p2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_36

    invoke-interface {p1, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/utils/ad;->Code(Ljava/util/Collection;)Z

    move-result v0

    if-nez v0, :cond_23

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    new-array v0, v0, [Ljava/lang/String;

    invoke-interface {p1, v0}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Ljava/lang/String;

    invoke-interface {p3, p2, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 p1, 0x1

    return p1

    :cond_23
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "get %s is null "

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "ClctCtxProcessor"

    invoke-static {p2, p1}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;)V

    :cond_36
    const/4 p1, 0x0

    return p1
.end method

.method private Code(Landroid/app/Activity;I)[Ljava/lang/String;
    .registers 5

    const/4 v0, 0x0

    iput v0, p0, Lcom/huawei/hms/ads/je;->S:I

    new-array v0, v0, [Ljava/lang/String;

    invoke-virtual {p1}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p1

    iget v1, p0, Lcom/huawei/hms/ads/je;->b:I

    invoke-direct {p0, p1, p2, v1}, Lcom/huawei/hms/ads/je;->Code(Landroid/view/View;II)Ljava/util/List;

    move-result-object p1

    invoke-static {p1}, Lcom/huawei/openalliance/ad/utils/ad;->Code(Ljava/util/Collection;)Z

    move-result p2

    if-nez p2, :cond_26

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p2

    new-array p2, p2, [Ljava/lang/String;

    invoke-interface {p1, p2}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Ljava/lang/String;

    return-object p1

    :cond_26
    const-string p1, "ClctCtxProcessor"

    const-string p2, "get contentAuto is null"

    invoke-static {p1, p2}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method

.method public static synthetic Code(Lcom/huawei/hms/ads/je;Landroid/app/Activity;I)[Ljava/lang/String;
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/huawei/hms/ads/je;->Code(Landroid/app/Activity;I)[Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static I(Landroid/content/Context;)Lcom/huawei/hms/ads/je;
    .registers 3

    sget-object v0, Lcom/huawei/hms/ads/je;->V:[B

    monitor-enter v0

    :try_start_3
    sget-object v1, Lcom/huawei/hms/ads/je;->Z:Lcom/huawei/hms/ads/je;

    if-nez v1, :cond_11

    new-instance v1, Lcom/huawei/hms/ads/je;

    invoke-direct {v1, p0}, Lcom/huawei/hms/ads/je;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/huawei/hms/ads/je;->Z:Lcom/huawei/hms/ads/je;

    goto :goto_11

    :catchall_f
    move-exception p0

    goto :goto_15

    :cond_11
    :goto_11
    sget-object p0, Lcom/huawei/hms/ads/je;->Z:Lcom/huawei/hms/ads/je;

    monitor-exit v0

    return-object p0

    :goto_15
    monitor-exit v0
    :try_end_16
    .catchall {:try_start_3 .. :try_end_16} :catchall_f

    throw p0
.end method

.method public static synthetic V()Ljava/util/Map;
    .registers 1

    sget-object v0, Lcom/huawei/hms/ads/je;->B:Ljava/util/Map;

    return-object v0
.end method


# virtual methods
.method public Code()Ljava/lang/String;
    .registers 3

    iget-object v0, p0, Lcom/huawei/hms/ads/je;->d:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/hms/ads/ec;->Code(Landroid/content/Context;)Lcom/huawei/hms/ads/ec;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/hms/ads/ec;->ae()Z

    move-result v0

    const-string v1, "ClctCtxProcessor"

    if-eqz v0, :cond_1a

    const-string v0, "get AutoContentBundle"

    invoke-static {v1, v0}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;)V

    sget-object v0, Lcom/huawei/hms/ads/je;->B:Ljava/util/Map;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/aa;->V(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_1a
    const-string v0, "get AutoContentBundle off"

    invoke-static {v1, v0}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;)V

    sget-object v0, Lcom/huawei/hms/ads/je;->B:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    const/4 v0, 0x0

    return-object v0
.end method

.method public V(Landroid/content/Context;)V
    .registers 3

    new-instance v0, Lcom/huawei/hms/ads/je$1;

    invoke-direct {v0, p0, p1}, Lcom/huawei/hms/ads/je$1;-><init>(Lcom/huawei/hms/ads/je;Landroid/content/Context;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/g;->B(Ljava/lang/Runnable;)V

    return-void
.end method

###### Class com.huawei.hms.ads.je.AnonymousClass1 (com.huawei.hms.ads.je$1)
.class Lcom/huawei/hms/ads/je$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Landroid/content/Context;

.field final synthetic V:Lcom/huawei/hms/ads/je;


# direct methods
.method public constructor <init>(Lcom/huawei/hms/ads/je;Landroid/content/Context;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/hms/ads/je$1;->V:Lcom/huawei/hms/ads/je;

    iput-object p2, p0, Lcom/huawei/hms/ads/je$1;->Code:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 13

    const-string v0, "ClctCtxProcessor"

    const/4 v1, 0x0

    const/4 v2, 0x1

    :try_start_4
    iget-object v3, p0, Lcom/huawei/hms/ads/je$1;->Code:Landroid/content/Context;

    invoke-static {v3}, Lcom/huawei/hms/ads/ec;->Code(Landroid/content/Context;)Lcom/huawei/hms/ads/ec;

    move-result-object v3

    invoke-virtual {v3}, Lcom/huawei/hms/ads/ec;->ae()Z

    move-result v4

    if-eqz v4, :cond_b3

    invoke-virtual {v3}, Lcom/huawei/hms/ads/ec;->N()I

    move-result v4

    mul-int/lit16 v4, v4, 0x3e8

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    invoke-virtual {v3}, Lcom/huawei/hms/ads/ec;->af()J

    move-result-wide v7

    sub-long v7, v5, v7

    int-to-long v9, v4

    cmp-long v11, v7, v9

    if-gtz v11, :cond_39

    if-nez v4, :cond_28

    goto :goto_39

    :cond_28
    const-string v3, "collect AutoContentBundle is limited in %s "

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    new-array v5, v2, [Ljava/lang/Object;

    aput-object v4, v5, v1

    invoke-static {v0, v3, v5}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void

    :catchall_36
    move-exception v3

    goto/16 :goto_c0

    :cond_39
    :goto_39
    const-string v4, "collectAutoContentBundle"

    invoke-static {v0, v4}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v3, v5, v6}, Lcom/huawei/hms/ads/ec;->I(J)V

    iget-object v4, p0, Lcom/huawei/hms/ads/je$1;->Code:Landroid/content/Context;

    instance-of v5, v4, Landroid/app/Activity;

    if-eqz v5, :cond_b0

    check-cast v4, Landroid/app/Activity;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v5

    const-string v6, "getActivityInfo-name: %s"

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v7

    new-array v8, v2, [Ljava/lang/Object;

    aput-object v7, v8, v1

    invoke-static {v0, v6, v8}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-static {v5}, Lcom/huawei/openalliance/ad/utils/ax;->Code(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_7c

    filled-new-array {v5}, [Ljava/lang/String;

    move-result-object v5

    invoke-static {}, Lcom/huawei/hms/ads/je;->V()Ljava/util/Map;

    move-result-object v6

    invoke-interface {v6}, Ljava/util/Map;->clear()V

    invoke-static {}, Lcom/huawei/hms/ads/je;->V()Ljava/util/Map;

    move-result-object v6

    const-string v7, "activityName"

    invoke-interface {v6, v7, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_7c
    invoke-virtual {v3}, Lcom/huawei/hms/ads/ec;->P()Ljava/util/Map;

    move-result-object v5

    iget-object v6, p0, Lcom/huawei/hms/ads/je$1;->V:Lcom/huawei/hms/ads/je;

    invoke-static {v6, v4, v5}, Lcom/huawei/hms/ads/je;->Code(Lcom/huawei/hms/ads/je;Landroid/content/Context;Ljava/util/Map;)Ljava/util/Map;

    move-result-object v5

    invoke-virtual {v3}, Lcom/huawei/hms/ads/ec;->O()I

    move-result v3

    invoke-static {v5}, Lcom/huawei/openalliance/ad/utils/ai;->Code(Ljava/util/Map;)Z

    move-result v6

    if-eqz v6, :cond_aa

    const-string v5, "no id list, getAutoContent"

    invoke-static {v0, v5}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v5, p0, Lcom/huawei/hms/ads/je$1;->V:Lcom/huawei/hms/ads/je;

    invoke-static {v5, v4, v3}, Lcom/huawei/hms/ads/je;->Code(Lcom/huawei/hms/ads/je;Landroid/app/Activity;I)[Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_a9

    array-length v4, v3

    if-lez v4, :cond_a9

    invoke-static {}, Lcom/huawei/hms/ads/je;->V()Ljava/util/Map;

    move-result-object v4

    const-string v5, "contentAuto"

    invoke-interface {v4, v5, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_a9
    return-void

    :cond_aa
    iget-object v6, p0, Lcom/huawei/hms/ads/je$1;->V:Lcom/huawei/hms/ads/je;

    invoke-static {v6, v4, v5, v3}, Lcom/huawei/hms/ads/je;->Code(Lcom/huawei/hms/ads/je;Landroid/app/Activity;Ljava/util/Map;I)V

    return-void

    :cond_b0
    const-string v3, "getActivityInfo-name: not Activity"

    goto :goto_bc

    :cond_b3
    invoke-static {}, Lcom/huawei/hms/ads/je;->V()Ljava/util/Map;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Map;->clear()V

    const-string v3, "collectAutoContentBundle off"

    :goto_bc
    invoke-static {v0, v3}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_bf
    .catchall {:try_start_4 .. :try_end_bf} :catchall_36

    return-void

    :goto_c0
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v3

    new-array v2, v2, [Ljava/lang/Object;

    aput-object v3, v2, v1

    const-string v1, "collect AutoContentBundle error: %s"

    invoke-static {v0, v1, v2}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method
