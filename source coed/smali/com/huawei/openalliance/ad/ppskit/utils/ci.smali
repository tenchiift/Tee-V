###### Class com.huawei.openalliance.ad.ppskit.utils.ci (com.huawei.openalliance.ad.ppskit.utils.ci)
.class public Lcom/huawei/openalliance/ad/ppskit/utils/ci;
.super Ljava/lang/Object;


# static fields
.field public static final a:I = 0x1

.field public static final b:I = 0x2

.field private static final c:Ljava/lang/String; = "HwAnimationReflection"

.field private static final d:Ljava/lang/String; = "com.huawei.hwanimation.AnimUtil"


# instance fields
.field private e:Ljava/lang/Object;

.field private f:Ljava/lang/reflect/Method;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/ci;->e:Ljava/lang/Object;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/ci;->f:Ljava/lang/reflect/Method;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/s;->c(Landroid/content/Context;)Z

    move-result v0

    const-string v1, "HwAnimationReflection"

    if-eqz v0, :cond_1b

    :try_start_10
    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/utils/ci;->a(Landroid/content/Context;)V
    :try_end_13
    .catchall {:try_start_10 .. :try_end_13} :catchall_14

    return-void

    :catchall_14
    move-exception p1

    const-string v0, "init anim error:"

    invoke-static {v0, v1, p1}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void

    :cond_1b
    const-string p1, "not support Huawei Animation"

    invoke-static {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private a(Landroid/content/Context;)V
    .registers 7

    const-string v0, "HwAnimationReflection"

    :try_start_2
    const-string v1, "com.huawei.hwanimation.AnimUtil"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1
    :try_end_8
    .catch Ljava/lang/ClassNotFoundException; {:try_start_2 .. :try_end_8} :catch_9

    goto :goto_f

    :catch_9
    const-string v1, "initAnimUtilObjectAndMethods ClassNotFoundException"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v1, 0x0

    :goto_f
    if-nez v1, :cond_17

    const-string p1, "initAnimUtilObjectAndMethods : cann\'t construct of AniUtil class object"

    :goto_13
    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_17
    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Class;

    sget-object v3, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    aput-object v3, v2, v4

    :try_start_1f
    const-string v3, "overrideTransition"

    invoke-virtual {v1, v3, v2}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    iput-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/utils/ci;->f:Ljava/lang/reflect/Method;
    :try_end_27
    .catch Ljava/lang/NoSuchMethodException; {:try_start_1f .. :try_end_27} :catch_28

    goto :goto_2d

    :catch_28
    const-string v2, "initAnimUtilObjectAndMethods NoSuchMethodException"

    invoke-static {v0, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;)V

    :goto_2d
    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/utils/ci;->f:Ljava/lang/reflect/Method;

    if-nez v2, :cond_34

    const-string p1, "initAnimUtilObjectAndMethods : cann\'t get the method of overrideTransiton defined in AnimUtil"

    goto :goto_13

    :cond_34
    invoke-direct {p0, p1, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/ci;->a(Landroid/content/Context;Ljava/lang/Class;)V

    return-void
.end method

.method private a(Landroid/content/Context;Ljava/lang/Class;)V
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/Class<",
            "*>;)V"
        }
    .end annotation

    const-string v0, "HwAnimationReflection"

    const/4 v1, 0x1

    new-array v2, v1, [Ljava/lang/Class;

    const/4 v3, 0x0

    const-class v4, Landroid/content/Context;

    aput-object v4, v2, v3

    :try_start_a
    invoke-virtual {p2, v2}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object p2
    :try_end_e
    .catch Ljava/lang/NoSuchMethodException; {:try_start_a .. :try_end_e} :catch_f

    goto :goto_15

    :catch_f
    const-string p2, "initAnimUtilObjectAndMethods NoSuchMethodException"

    invoke-static {v0, p2}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p2, 0x0

    :goto_15
    if-nez p2, :cond_1d

    const-string p1, "initAnimUtilObjectAndMethods : cann\'t get constructor method of AnimUtil"

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_1d
    :try_start_1d
    new-array v1, v1, [Ljava/lang/Object;

    aput-object p1, v1, v3

    invoke-virtual {p2, v1}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/ci;->e:Ljava/lang/Object;
    :try_end_27
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1d .. :try_end_27} :catch_34
    .catch Ljava/lang/InstantiationException; {:try_start_1d .. :try_end_27} :catch_31
    .catch Ljava/lang/IllegalAccessException; {:try_start_1d .. :try_end_27} :catch_2e
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_1d .. :try_end_27} :catch_28

    goto :goto_37

    :catch_28
    const-string p1, "initAnimUtilObjectAndMethods InvocationTargetException"

    :goto_2a
    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_37

    :catch_2e
    const-string p1, "initAnimUtilObjectAndMethods IllegalAccessException"

    goto :goto_2a

    :catch_31
    const-string p1, "initAnimUtilObjectAndMethods InstantiationException"

    goto :goto_2a

    :catch_34
    const-string p1, "initAnimUtilObjectAndMethods IllegalArgumentException"

    goto :goto_2a

    :goto_37
    return-void
.end method


# virtual methods
.method public a(I)V
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/ci;->f:Ljava/lang/reflect/Method;

    if-eqz v0, :cond_1e

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/ci;->e:Ljava/lang/Object;

    if-eqz v1, :cond_1e

    :try_start_8
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p1, v2, v3

    invoke-virtual {v0, v1, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_15
    .catchall {:try_start_8 .. :try_end_15} :catchall_16

    return-void

    :catchall_16
    move-exception p1

    const-string v0, "HwAnimationReflection"

    const-string v1, "init anim error:"

    invoke-static {v1, v0, p1}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_1e
    return-void
.end method
