###### Class com.huawei.openalliance.ad.utils.ap (com.huawei.openalliance.ad.utils.ap)
.class public Lcom/huawei/openalliance/ad/utils/ap;
.super Ljava/lang/Object;


# static fields
.field private static B:Lcom/huawei/openalliance/ad/utils/ap; = null

.field private static final Code:Ljava/lang/String; = "hiad_sp_properties_cache_sdk"

.field private static final I:Ljava/lang/String; = "PropertiesCache"

.field private static final V:Ljava/lang/String; = "cache_data"

.field private static final Z:[B


# instance fields
.field private C:Landroid/content/SharedPreferences;

.field private F:Lcom/huawei/openalliance/ad/utils/ap$a;

.field private final S:[B


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/4 v0, 0x0

    new-array v0, v0, [B

    sput-object v0, Lcom/huawei/openalliance/ad/utils/ap;->Z:[B

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    new-array v1, v0, [B

    iput-object v1, p0, Lcom/huawei/openalliance/ad/utils/ap;->S:[B

    const-string v1, "hiad_sp_properties_cache_sdk"

    invoke-virtual {p1, v1, v0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/utils/ap;->C:Landroid/content/SharedPreferences;

    return-void
.end method

.method public static synthetic Code(Lcom/huawei/openalliance/ad/utils/ap;)Landroid/content/SharedPreferences;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/utils/ap;->C:Landroid/content/SharedPreferences;

    return-object p0
.end method

.method public static Code(Landroid/content/Context;)Lcom/huawei/openalliance/ad/utils/ap;
    .registers 3

    sget-object v0, Lcom/huawei/openalliance/ad/utils/ap;->Z:[B

    monitor-enter v0

    :try_start_3
    sget-object v1, Lcom/huawei/openalliance/ad/utils/ap;->B:Lcom/huawei/openalliance/ad/utils/ap;

    if-nez v1, :cond_11

    new-instance v1, Lcom/huawei/openalliance/ad/utils/ap;

    invoke-direct {v1, p0}, Lcom/huawei/openalliance/ad/utils/ap;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/huawei/openalliance/ad/utils/ap;->B:Lcom/huawei/openalliance/ad/utils/ap;

    goto :goto_11

    :catchall_f
    move-exception p0

    goto :goto_15

    :cond_11
    :goto_11
    sget-object p0, Lcom/huawei/openalliance/ad/utils/ap;->B:Lcom/huawei/openalliance/ad/utils/ap;

    monitor-exit v0

    return-object p0

    :goto_15
    monitor-exit v0
    :try_end_16
    .catchall {:try_start_3 .. :try_end_16} :catchall_f

    throw p0
.end method

.method private Code(Lcom/huawei/openalliance/ad/utils/ap$a;)V
    .registers 3

    if-nez p1, :cond_3

    return-void

    :cond_3
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/utils/ap$a;->Code()Lcom/huawei/openalliance/ad/utils/ap$a;

    move-result-object p1

    new-instance v0, Lcom/huawei/openalliance/ad/utils/ap$1;

    invoke-direct {v0, p0, p1}, Lcom/huawei/openalliance/ad/utils/ap$1;-><init>(Lcom/huawei/openalliance/ad/utils/ap;Lcom/huawei/openalliance/ad/utils/ap$a;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/g;->I(Ljava/lang/Runnable;)V

    return-void
.end method

.method private d()V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/utils/ap;->F:Lcom/huawei/openalliance/ad/utils/ap$a;

    if-nez v0, :cond_2a

    iget-object v0, p0, Lcom/huawei/openalliance/ad/utils/ap;->C:Landroid/content/SharedPreferences;

    const-string v1, "cache_data"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_21

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_21

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Class;

    const-class v2, Lcom/huawei/openalliance/ad/utils/ap$a;

    invoke-static {v0, v2, v1}, Lcom/huawei/openalliance/ad/utils/aa;->V(Ljava/lang/String;Ljava/lang/Class;[Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Lcom/huawei/openalliance/ad/utils/ap$a;

    :cond_21
    if-nez v2, :cond_28

    new-instance v2, Lcom/huawei/openalliance/ad/utils/ap$a;

    invoke-direct {v2}, Lcom/huawei/openalliance/ad/utils/ap$a;-><init>()V

    :cond_28
    iput-object v2, p0, Lcom/huawei/openalliance/ad/utils/ap;->F:Lcom/huawei/openalliance/ad/utils/ap$a;

    :cond_2a
    return-void
.end method


# virtual methods
.method public B()Ljava/lang/Boolean;
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/utils/ap;->S:[B

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/utils/ap;->d()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/utils/ap;->F:Lcom/huawei/openalliance/ad/utils/ap$a;

    iget-object v1, v1, Lcom/huawei/openalliance/ad/utils/ap$a;->Z:Ljava/lang/Boolean;

    if-eqz v1, :cond_10

    monitor-exit v0

    return-object v1

    :catchall_e
    move-exception v1

    goto :goto_13

    :cond_10
    const/4 v1, 0x0

    monitor-exit v0

    return-object v1

    :goto_13
    monitor-exit v0
    :try_end_14
    .catchall {:try_start_3 .. :try_end_14} :catchall_e

    throw v1
.end method

.method public B(Z)V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/utils/ap;->S:[B

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/utils/ap;->d()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/utils/ap;->F:Lcom/huawei/openalliance/ad/utils/ap$a;

    if-nez v1, :cond_e

    :goto_a
    monitor-exit v0

    return-void

    :catchall_c
    move-exception p1

    goto :goto_1a

    :cond_e
    invoke-static {p1}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object p1

    iput-object p1, v1, Lcom/huawei/openalliance/ad/utils/ap$a;->L:Ljava/lang/String;

    iget-object p1, p0, Lcom/huawei/openalliance/ad/utils/ap;->F:Lcom/huawei/openalliance/ad/utils/ap$a;

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/utils/ap;->Code(Lcom/huawei/openalliance/ad/utils/ap$a;)V

    goto :goto_a

    :goto_1a
    monitor-exit v0
    :try_end_1b
    .catchall {:try_start_3 .. :try_end_1b} :catchall_c

    throw p1
.end method

.method public C()Ljava/lang/String;
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/utils/ap;->S:[B

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/utils/ap;->d()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/utils/ap;->F:Lcom/huawei/openalliance/ad/utils/ap$a;

    iget-object v1, v1, Lcom/huawei/openalliance/ad/utils/ap$a;->B:Ljava/lang/String;

    monitor-exit v0

    return-object v1

    :catchall_c
    move-exception v1

    monitor-exit v0
    :try_end_e
    .catchall {:try_start_3 .. :try_end_e} :catchall_c

    throw v1
.end method

.method public Code()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/utils/ap;->S:[B

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/utils/ap;->d()V

    monitor-exit v0

    return-void

    :catchall_8
    move-exception v1

    monitor-exit v0
    :try_end_a
    .catchall {:try_start_3 .. :try_end_a} :catchall_8

    throw v1
.end method

.method public Code(I)V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/utils/ap;->S:[B

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/utils/ap;->d()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/utils/ap;->F:Lcom/huawei/openalliance/ad/utils/ap$a;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iput-object p1, v1, Lcom/huawei/openalliance/ad/utils/ap$a;->C:Ljava/lang/Integer;

    iget-object p1, p0, Lcom/huawei/openalliance/ad/utils/ap;->F:Lcom/huawei/openalliance/ad/utils/ap$a;

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/utils/ap;->Code(Lcom/huawei/openalliance/ad/utils/ap$a;)V

    monitor-exit v0

    return-void

    :catchall_15
    move-exception p1

    monitor-exit v0
    :try_end_17
    .catchall {:try_start_3 .. :try_end_17} :catchall_15

    throw p1
.end method

.method public Code(Ljava/lang/Boolean;)V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/utils/ap;->S:[B

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/utils/ap;->d()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/utils/ap;->F:Lcom/huawei/openalliance/ad/utils/ap$a;

    if-nez v1, :cond_e

    :goto_a
    monitor-exit v0

    return-void

    :catchall_c
    move-exception p1

    goto :goto_14

    :cond_e
    iput-object p1, v1, Lcom/huawei/openalliance/ad/utils/ap$a;->S:Ljava/lang/Boolean;

    invoke-direct {p0, v1}, Lcom/huawei/openalliance/ad/utils/ap;->Code(Lcom/huawei/openalliance/ad/utils/ap$a;)V

    goto :goto_a

    :goto_14
    monitor-exit v0
    :try_end_15
    .catchall {:try_start_3 .. :try_end_15} :catchall_c

    throw p1
.end method

.method public Code(Ljava/lang/Integer;)V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/utils/ap;->S:[B

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/utils/ap;->d()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/utils/ap;->F:Lcom/huawei/openalliance/ad/utils/ap$a;

    if-nez v1, :cond_e

    :goto_a
    monitor-exit v0

    return-void

    :catchall_c
    move-exception p1

    goto :goto_14

    :cond_e
    iput-object p1, v1, Lcom/huawei/openalliance/ad/utils/ap$a;->a:Ljava/lang/Integer;

    invoke-direct {p0, v1}, Lcom/huawei/openalliance/ad/utils/ap;->Code(Lcom/huawei/openalliance/ad/utils/ap$a;)V

    goto :goto_a

    :goto_14
    monitor-exit v0
    :try_end_15
    .catchall {:try_start_3 .. :try_end_15} :catchall_c

    throw p1
.end method

.method public Code(Ljava/lang/String;)V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/utils/ap;->S:[B

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/utils/ap;->d()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/utils/ap;->F:Lcom/huawei/openalliance/ad/utils/ap$a;

    iput-object p1, v1, Lcom/huawei/openalliance/ad/utils/ap$a;->I:Ljava/lang/String;

    invoke-direct {p0, v1}, Lcom/huawei/openalliance/ad/utils/ap;->Code(Lcom/huawei/openalliance/ad/utils/ap$a;)V

    monitor-exit v0

    return-void

    :catchall_f
    move-exception p1

    monitor-exit v0
    :try_end_11
    .catchall {:try_start_3 .. :try_end_11} :catchall_f

    throw p1
.end method

.method public Code(Z)V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/utils/ap;->S:[B

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/utils/ap;->d()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/utils/ap;->F:Lcom/huawei/openalliance/ad/utils/ap$a;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    iput-object p1, v1, Lcom/huawei/openalliance/ad/utils/ap$a;->V:Ljava/lang/Boolean;

    iget-object p1, p0, Lcom/huawei/openalliance/ad/utils/ap;->F:Lcom/huawei/openalliance/ad/utils/ap$a;

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/utils/ap;->Code(Lcom/huawei/openalliance/ad/utils/ap$a;)V

    monitor-exit v0

    return-void

    :catchall_15
    move-exception p1

    monitor-exit v0
    :try_end_17
    .catchall {:try_start_3 .. :try_end_17} :catchall_15

    throw p1
.end method

.method public D()Ljava/lang/String;
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/utils/ap;->S:[B

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/utils/ap;->d()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/utils/ap;->F:Lcom/huawei/openalliance/ad/utils/ap$a;

    if-nez v1, :cond_10

    const-string v1, ""

    :goto_c
    monitor-exit v0

    return-object v1

    :catchall_e
    move-exception v1

    goto :goto_13

    :cond_10
    iget-object v1, v1, Lcom/huawei/openalliance/ad/utils/ap$a;->F:Ljava/lang/String;

    goto :goto_c

    :goto_13
    monitor-exit v0
    :try_end_14
    .catchall {:try_start_3 .. :try_end_14} :catchall_e

    throw v1
.end method

.method public F()Ljava/lang/Boolean;
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/utils/ap;->S:[B

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/utils/ap;->d()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/utils/ap;->F:Lcom/huawei/openalliance/ad/utils/ap$a;

    if-nez v1, :cond_f

    const/4 v1, 0x0

    monitor-exit v0

    return-object v1

    :catchall_d
    move-exception v1

    goto :goto_13

    :cond_f
    iget-object v1, v1, Lcom/huawei/openalliance/ad/utils/ap$a;->S:Ljava/lang/Boolean;

    monitor-exit v0

    return-object v1

    :goto_13
    monitor-exit v0
    :try_end_14
    .catchall {:try_start_3 .. :try_end_14} :catchall_d

    throw v1
.end method

.method public I()Ljava/lang/String;
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/utils/ap;->S:[B

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/utils/ap;->d()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/utils/ap;->F:Lcom/huawei/openalliance/ad/utils/ap$a;

    iget-object v1, v1, Lcom/huawei/openalliance/ad/utils/ap$a;->I:Ljava/lang/String;

    if-eqz v1, :cond_10

    monitor-exit v0

    return-object v1

    :catchall_e
    move-exception v1

    goto :goto_13

    :cond_10
    const/4 v1, 0x0

    monitor-exit v0

    return-object v1

    :goto_13
    monitor-exit v0
    :try_end_14
    .catchall {:try_start_3 .. :try_end_14} :catchall_e

    throw v1
.end method

.method public I(Ljava/lang/String;)V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/utils/ap;->S:[B

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/utils/ap;->d()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/utils/ap;->F:Lcom/huawei/openalliance/ad/utils/ap$a;

    if-nez v1, :cond_e

    :goto_a
    monitor-exit v0

    return-void

    :catchall_c
    move-exception p1

    goto :goto_14

    :cond_e
    iput-object p1, v1, Lcom/huawei/openalliance/ad/utils/ap$a;->F:Ljava/lang/String;

    invoke-direct {p0, v1}, Lcom/huawei/openalliance/ad/utils/ap;->Code(Lcom/huawei/openalliance/ad/utils/ap$a;)V

    goto :goto_a

    :goto_14
    monitor-exit v0
    :try_end_15
    .catchall {:try_start_3 .. :try_end_15} :catchall_c

    throw p1
.end method

.method public I(Z)V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/utils/ap;->S:[B

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/utils/ap;->d()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/utils/ap;->F:Lcom/huawei/openalliance/ad/utils/ap$a;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    iput-object p1, v1, Lcom/huawei/openalliance/ad/utils/ap$a;->Z:Ljava/lang/Boolean;

    iget-object p1, p0, Lcom/huawei/openalliance/ad/utils/ap;->F:Lcom/huawei/openalliance/ad/utils/ap$a;

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/utils/ap;->Code(Lcom/huawei/openalliance/ad/utils/ap$a;)V

    monitor-exit v0

    return-void

    :catchall_15
    move-exception p1

    monitor-exit v0
    :try_end_17
    .catchall {:try_start_3 .. :try_end_17} :catchall_15

    throw p1
.end method

.method public L()Ljava/lang/String;
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/utils/ap;->S:[B

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/utils/ap;->d()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/utils/ap;->F:Lcom/huawei/openalliance/ad/utils/ap$a;

    const/4 v2, 0x0

    if-nez v1, :cond_f

    :cond_b
    monitor-exit v0

    return-object v2

    :catchall_d
    move-exception v1

    goto :goto_15

    :cond_f
    iget-object v1, v1, Lcom/huawei/openalliance/ad/utils/ap$a;->D:Ljava/lang/String;

    if-eqz v1, :cond_b

    monitor-exit v0

    return-object v1

    :goto_15
    monitor-exit v0
    :try_end_16
    .catchall {:try_start_3 .. :try_end_16} :catchall_d

    throw v1
.end method

.method public S()Ljava/lang/Integer;
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/utils/ap;->S:[B

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/utils/ap;->d()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/utils/ap;->F:Lcom/huawei/openalliance/ad/utils/ap$a;

    iget-object v1, v1, Lcom/huawei/openalliance/ad/utils/ap$a;->C:Ljava/lang/Integer;

    if-eqz v1, :cond_10

    monitor-exit v0

    return-object v1

    :catchall_e
    move-exception v1

    goto :goto_13

    :cond_10
    const/4 v1, 0x0

    monitor-exit v0

    return-object v1

    :goto_13
    monitor-exit v0
    :try_end_14
    .catchall {:try_start_3 .. :try_end_14} :catchall_e

    throw v1
.end method

.method public V(Ljava/lang/Integer;)V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/utils/ap;->S:[B

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/utils/ap;->d()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/utils/ap;->F:Lcom/huawei/openalliance/ad/utils/ap$a;

    if-nez v1, :cond_e

    :goto_a
    monitor-exit v0

    return-void

    :catchall_c
    move-exception p1

    goto :goto_14

    :cond_e
    iput-object p1, v1, Lcom/huawei/openalliance/ad/utils/ap$a;->b:Ljava/lang/Integer;

    invoke-direct {p0, v1}, Lcom/huawei/openalliance/ad/utils/ap;->Code(Lcom/huawei/openalliance/ad/utils/ap$a;)V

    goto :goto_a

    :goto_14
    monitor-exit v0
    :try_end_15
    .catchall {:try_start_3 .. :try_end_15} :catchall_c

    throw p1
.end method

.method public V(Ljava/lang/String;)V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/utils/ap;->S:[B

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/utils/ap;->d()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/utils/ap;->F:Lcom/huawei/openalliance/ad/utils/ap$a;

    iput-object p1, v1, Lcom/huawei/openalliance/ad/utils/ap$a;->B:Ljava/lang/String;

    invoke-direct {p0, v1}, Lcom/huawei/openalliance/ad/utils/ap;->Code(Lcom/huawei/openalliance/ad/utils/ap$a;)V

    monitor-exit v0

    return-void

    :catchall_f
    move-exception p1

    monitor-exit v0
    :try_end_11
    .catchall {:try_start_3 .. :try_end_11} :catchall_f

    throw p1
.end method

.method public V(Z)V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/utils/ap;->S:[B

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/utils/ap;->d()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/utils/ap;->F:Lcom/huawei/openalliance/ad/utils/ap$a;

    invoke-static {p1}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object p1

    iput-object p1, v1, Lcom/huawei/openalliance/ad/utils/ap$a;->Code:Ljava/lang/String;

    iget-object p1, p0, Lcom/huawei/openalliance/ad/utils/ap;->F:Lcom/huawei/openalliance/ad/utils/ap$a;

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/utils/ap;->Code(Lcom/huawei/openalliance/ad/utils/ap$a;)V

    monitor-exit v0

    return-void

    :catchall_15
    move-exception p1

    monitor-exit v0
    :try_end_17
    .catchall {:try_start_3 .. :try_end_17} :catchall_15

    throw p1
.end method

.method public V()Z
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/utils/ap;->S:[B

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/utils/ap;->d()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/utils/ap;->F:Lcom/huawei/openalliance/ad/utils/ap$a;

    iget-object v1, v1, Lcom/huawei/openalliance/ad/utils/ap$a;->V:Ljava/lang/Boolean;

    if-eqz v1, :cond_14

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    monitor-exit v0

    return v1

    :catchall_12
    move-exception v1

    goto :goto_17

    :cond_14
    const/4 v1, 0x0

    monitor-exit v0

    return v1

    :goto_17
    monitor-exit v0
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_12

    throw v1
.end method

.method public Z()Ljava/lang/String;
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/utils/ap;->S:[B

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/utils/ap;->d()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/utils/ap;->F:Lcom/huawei/openalliance/ad/utils/ap$a;

    iget-object v1, v1, Lcom/huawei/openalliance/ad/utils/ap$a;->Code:Ljava/lang/String;

    monitor-exit v0

    return-object v1

    :catchall_c
    move-exception v1

    monitor-exit v0
    :try_end_e
    .catchall {:try_start_3 .. :try_end_e} :catchall_c

    throw v1
.end method

.method public Z(Z)V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/utils/ap;->S:[B

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/utils/ap;->d()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/utils/ap;->F:Lcom/huawei/openalliance/ad/utils/ap$a;

    if-nez v1, :cond_e

    :goto_a
    monitor-exit v0

    return-void

    :catchall_c
    move-exception p1

    goto :goto_1a

    :cond_e
    invoke-static {p1}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object p1

    iput-object p1, v1, Lcom/huawei/openalliance/ad/utils/ap$a;->D:Ljava/lang/String;

    iget-object p1, p0, Lcom/huawei/openalliance/ad/utils/ap;->F:Lcom/huawei/openalliance/ad/utils/ap$a;

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/utils/ap;->Code(Lcom/huawei/openalliance/ad/utils/ap$a;)V

    goto :goto_a

    :goto_1a
    monitor-exit v0
    :try_end_1b
    .catchall {:try_start_3 .. :try_end_1b} :catchall_c

    throw p1
.end method

.method public a()Ljava/lang/String;
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/utils/ap;->S:[B

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/utils/ap;->d()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/utils/ap;->F:Lcom/huawei/openalliance/ad/utils/ap$a;

    const/4 v2, 0x0

    if-nez v1, :cond_f

    :cond_b
    monitor-exit v0

    return-object v2

    :catchall_d
    move-exception v1

    goto :goto_15

    :cond_f
    iget-object v1, v1, Lcom/huawei/openalliance/ad/utils/ap$a;->L:Ljava/lang/String;

    if-eqz v1, :cond_b

    monitor-exit v0

    return-object v1

    :goto_15
    monitor-exit v0
    :try_end_16
    .catchall {:try_start_3 .. :try_end_16} :catchall_d

    throw v1
.end method

.method public b()Ljava/lang/Integer;
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/utils/ap;->S:[B

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/utils/ap;->d()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/utils/ap;->F:Lcom/huawei/openalliance/ad/utils/ap$a;

    if-nez v1, :cond_f

    const/4 v1, 0x0

    monitor-exit v0

    return-object v1

    :catchall_d
    move-exception v1

    goto :goto_13

    :cond_f
    iget-object v1, v1, Lcom/huawei/openalliance/ad/utils/ap$a;->a:Ljava/lang/Integer;

    monitor-exit v0

    return-object v1

    :goto_13
    monitor-exit v0
    :try_end_14
    .catchall {:try_start_3 .. :try_end_14} :catchall_d

    throw v1
.end method

.method public c()Ljava/lang/Integer;
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/utils/ap;->S:[B

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/utils/ap;->d()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/utils/ap;->F:Lcom/huawei/openalliance/ad/utils/ap$a;

    const/4 v2, 0x0

    if-nez v1, :cond_f

    :cond_b
    monitor-exit v0

    return-object v2

    :catchall_d
    move-exception v1

    goto :goto_15

    :cond_f
    iget-object v1, v1, Lcom/huawei/openalliance/ad/utils/ap$a;->b:Ljava/lang/Integer;

    if-eqz v1, :cond_b

    monitor-exit v0

    return-object v1

    :goto_15
    monitor-exit v0
    :try_end_16
    .catchall {:try_start_3 .. :try_end_16} :catchall_d

    throw v1
.end method

###### Class com.huawei.openalliance.ad.utils.ap.AnonymousClass1 (com.huawei.openalliance.ad.utils.ap$1)
.class Lcom/huawei/openalliance/ad/utils/ap$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/utils/ap$a;

.field final synthetic V:Lcom/huawei/openalliance/ad/utils/ap;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/utils/ap;Lcom/huawei/openalliance/ad/utils/ap$a;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/utils/ap$1;->V:Lcom/huawei/openalliance/ad/utils/ap;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/utils/ap$1;->Code:Lcom/huawei/openalliance/ad/utils/ap$a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/utils/ap$1;->V:Lcom/huawei/openalliance/ad/utils/ap;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/ap;->Code(Lcom/huawei/openalliance/ad/utils/ap;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/utils/ap$1;->Code:Lcom/huawei/openalliance/ad/utils/ap$a;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/utils/aa;->V(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "cache_data"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

###### Class com.huawei.openalliance.ad.utils.ap.a (com.huawei.openalliance.ad.utils.ap$a)
.class public final Lcom/huawei/openalliance/ad/utils/ap$a;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Cloneable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field B:Ljava/lang/String;
    .annotation build Lcom/huawei/openalliance/ad/annotations/b;
    .end annotation
.end field

.field C:Ljava/lang/Integer;
    .annotation build Lcom/huawei/openalliance/ad/annotations/b;
    .end annotation
.end field

.field Code:Ljava/lang/String;
    .annotation build Lcom/huawei/openalliance/ad/annotations/b;
    .end annotation
.end field

.field D:Ljava/lang/String;
    .annotation build Lcom/huawei/openalliance/ad/annotations/b;
    .end annotation
.end field

.field F:Ljava/lang/String;
    .annotation build Lcom/huawei/openalliance/ad/annotations/b;
    .end annotation
.end field

.field I:Ljava/lang/String;
    .annotation build Lcom/huawei/openalliance/ad/annotations/b;
    .end annotation
.end field

.field L:Ljava/lang/String;
    .annotation build Lcom/huawei/openalliance/ad/annotations/b;
    .end annotation
.end field

.field S:Ljava/lang/Boolean;
    .annotation build Lcom/huawei/openalliance/ad/annotations/b;
    .end annotation
.end field

.field V:Ljava/lang/Boolean;
    .annotation build Lcom/huawei/openalliance/ad/annotations/b;
    .end annotation
.end field

.field Z:Ljava/lang/Boolean;
    .annotation build Lcom/huawei/openalliance/ad/annotations/b;
    .end annotation
.end field

.field a:Ljava/lang/Integer;
    .annotation build Lcom/huawei/openalliance/ad/annotations/b;
    .end annotation
.end field

.field b:Ljava/lang/Integer;
    .annotation build Lcom/huawei/openalliance/ad/annotations/b;
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .registers 1
    .annotation build Lcom/huawei/openalliance/ad/annotations/b;
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public Code()Lcom/huawei/openalliance/ad/utils/ap$a;
    .registers 3

    new-instance v0, Lcom/huawei/openalliance/ad/utils/ap$a;

    invoke-direct {v0}, Lcom/huawei/openalliance/ad/utils/ap$a;-><init>()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/utils/ap$a;->Code:Ljava/lang/String;

    iput-object v1, v0, Lcom/huawei/openalliance/ad/utils/ap$a;->Code:Ljava/lang/String;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/utils/ap$a;->V:Ljava/lang/Boolean;

    iput-object v1, v0, Lcom/huawei/openalliance/ad/utils/ap$a;->V:Ljava/lang/Boolean;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/utils/ap$a;->I:Ljava/lang/String;

    iput-object v1, v0, Lcom/huawei/openalliance/ad/utils/ap$a;->I:Ljava/lang/String;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/utils/ap$a;->Z:Ljava/lang/Boolean;

    iput-object v1, v0, Lcom/huawei/openalliance/ad/utils/ap$a;->Z:Ljava/lang/Boolean;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/utils/ap$a;->B:Ljava/lang/String;

    iput-object v1, v0, Lcom/huawei/openalliance/ad/utils/ap$a;->B:Ljava/lang/String;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/utils/ap$a;->C:Ljava/lang/Integer;

    iput-object v1, v0, Lcom/huawei/openalliance/ad/utils/ap$a;->C:Ljava/lang/Integer;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/utils/ap$a;->S:Ljava/lang/Boolean;

    iput-object v1, v0, Lcom/huawei/openalliance/ad/utils/ap$a;->S:Ljava/lang/Boolean;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/utils/ap$a;->F:Ljava/lang/String;

    iput-object v1, v0, Lcom/huawei/openalliance/ad/utils/ap$a;->F:Ljava/lang/String;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/utils/ap$a;->D:Ljava/lang/String;

    iput-object v1, v0, Lcom/huawei/openalliance/ad/utils/ap$a;->D:Ljava/lang/String;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/utils/ap$a;->L:Ljava/lang/String;

    iput-object v1, v0, Lcom/huawei/openalliance/ad/utils/ap$a;->L:Ljava/lang/String;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/utils/ap$a;->a:Ljava/lang/Integer;

    iput-object v1, v0, Lcom/huawei/openalliance/ad/utils/ap$a;->a:Ljava/lang/Integer;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/utils/ap$a;->b:Ljava/lang/Integer;

    iput-object v1, v0, Lcom/huawei/openalliance/ad/utils/ap$a;->b:Ljava/lang/Integer;

    return-object v0
.end method

.method public synthetic clone()Ljava/lang/Object;
    .registers 2

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/utils/ap$a;->Code()Lcom/huawei/openalliance/ad/utils/ap$a;

    move-result-object v0

    return-object v0
.end method
