###### Class com.huawei.openalliance.ad.ppskit.utils.cp (com.huawei.openalliance.ad.ppskit.utils.cp)
.class public Lcom/huawei/openalliance/ad/ppskit/utils/cp;
.super Ljava/lang/Object;


# static fields
.field private static final a:Ljava/lang/String; = "hiad_sp_properties_cache"

.field private static final b:Ljava/lang/String; = "hiad_sp_sec_properties_cache"

.field private static final c:Ljava/lang/String; = "hiad_sp_nor_properties_cache"

.field private static final d:Ljava/lang/String; = "hiad_sp_tag_cache"

.field private static final e:Ljava/lang/String; = "cache_data"

.field private static final f:Ljava/lang/String; = "PropertiesCache"

.field private static final g:[B

.field private static final h:[B

.field private static final i:[B

.field private static final j:[B

.field private static final k:[B

.field private static l:Lcom/huawei/openalliance/ad/ppskit/utils/cp;


# instance fields
.field private m:Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;

.field private n:Lcom/huawei/openalliance/ad/ppskit/utils/cp$d;

.field private o:Lcom/huawei/openalliance/ad/ppskit/utils/cp$c;

.field private p:Lcom/huawei/openalliance/ad/ppskit/utils/cp$e;

.field private q:Landroid/content/Context;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    const/4 v0, 0x0

    new-array v1, v0, [B

    sput-object v1, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->g:[B

    new-array v1, v0, [B

    sput-object v1, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->h:[B

    new-array v1, v0, [B

    sput-object v1, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->i:[B

    new-array v1, v0, [B

    sput-object v1, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->j:[B

    new-array v0, v0, [B

    sput-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->k:[B

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->f(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->q:Landroid/content/Context;

    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/utils/cp;)Landroid/content/Context;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->q:Landroid/content/Context;

    return-object p0
.end method

.method public static a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/utils/cp;
    .registers 3

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->j:[B

    monitor-enter v0

    :try_start_3
    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->l:Lcom/huawei/openalliance/ad/ppskit/utils/cp;

    if-nez v1, :cond_11

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/utils/cp;

    invoke-direct {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->l:Lcom/huawei/openalliance/ad/ppskit/utils/cp;

    goto :goto_11

    :catchall_f
    move-exception p0

    goto :goto_15

    :cond_11
    :goto_11
    sget-object p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->l:Lcom/huawei/openalliance/ad/ppskit/utils/cp;

    monitor-exit v0

    return-object p0

    :goto_15
    monitor-exit v0
    :try_end_16
    .catchall {:try_start_3 .. :try_end_16} :catchall_f

    throw p0
.end method

.method private a(Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;)V
    .registers 3

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->an()Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->a(Lcom/huawei/openalliance/ad/ppskit/utils/cp$b;Landroid/content/SharedPreferences$Editor;)V

    return-void
.end method

.method private a(Lcom/huawei/openalliance/ad/ppskit/utils/cp$b;Landroid/content/SharedPreferences$Editor;)V
    .registers 4

    if-nez p1, :cond_3

    return-void

    :cond_3
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/cp$b;->b()Lcom/huawei/openalliance/ad/ppskit/utils/cp$b;

    move-result-object p1

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp$1;

    invoke-direct {v0, p0, p2, p1}, Lcom/huawei/openalliance/ad/ppskit/utils/cp$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/utils/cp;Landroid/content/SharedPreferences$Editor;Lcom/huawei/openalliance/ad/ppskit/utils/cp$b;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->d(Ljava/lang/Runnable;)V

    return-void
.end method

.method private a(Lcom/huawei/openalliance/ad/ppskit/utils/cp$c;)V
    .registers 3

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->ap()Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->a(Lcom/huawei/openalliance/ad/ppskit/utils/cp$b;Landroid/content/SharedPreferences$Editor;)V

    return-void
.end method

.method private a(Lcom/huawei/openalliance/ad/ppskit/utils/cp$d;)V
    .registers 3

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->ao()Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->a(Lcom/huawei/openalliance/ad/ppskit/utils/cp$b;Landroid/content/SharedPreferences$Editor;)V

    return-void
.end method

.method private a(Lcom/huawei/openalliance/ad/ppskit/utils/cp$e;)V
    .registers 3

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->aq()Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->a(Lcom/huawei/openalliance/ad/ppskit/utils/cp$b;Landroid/content/SharedPreferences$Editor;)V

    return-void
.end method

.method private an()Landroid/content/SharedPreferences;
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->q:Landroid/content/Context;

    const-string v1, "hiad_sp_properties_cache"

    const/4 v2, 0x4

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    return-object v0
.end method

.method private ao()Landroid/content/SharedPreferences;
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->q:Landroid/content/Context;

    const-string v1, "hiad_sp_sec_properties_cache"

    const/4 v2, 0x4

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    return-object v0
.end method

.method private ap()Landroid/content/SharedPreferences;
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->q:Landroid/content/Context;

    const-string v1, "hiad_sp_nor_properties_cache"

    const/4 v2, 0x4

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    return-object v0
.end method

.method private aq()Landroid/content/SharedPreferences;
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->q:Landroid/content/Context;

    const-string v1, "hiad_sp_tag_cache"

    const/4 v2, 0x4

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    return-object v0
.end method

.method private ar()V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->p:Lcom/huawei/openalliance/ad/ppskit/utils/cp$e;

    if-nez v0, :cond_2c

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->aq()Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "cache_data"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_23

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->q:Landroid/content/Context;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Class;

    const-class v3, Lcom/huawei/openalliance/ad/ppskit/utils/cp$e;

    invoke-static {v1, v0, v3, v2}, Lcom/huawei/openalliance/ad/ppskit/utils/bq;->b(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Class;[Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Lcom/huawei/openalliance/ad/ppskit/utils/cp$e;

    :cond_23
    if-nez v2, :cond_2a

    new-instance v2, Lcom/huawei/openalliance/ad/ppskit/utils/cp$e;

    invoke-direct {v2}, Lcom/huawei/openalliance/ad/ppskit/utils/cp$e;-><init>()V

    :cond_2a
    iput-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->p:Lcom/huawei/openalliance/ad/ppskit/utils/cp$e;

    :cond_2c
    return-void
.end method

.method private as()V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->m:Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;

    if-nez v0, :cond_2e

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->an()Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "cache_data"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_25

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_25

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->q:Landroid/content/Context;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Class;

    const-class v3, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;

    invoke-static {v1, v0, v3, v2}, Lcom/huawei/openalliance/ad/ppskit/utils/bq;->b(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Class;[Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;

    :cond_25
    if-nez v2, :cond_2c

    new-instance v2, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;

    invoke-direct {v2}, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;-><init>()V

    :cond_2c
    iput-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->m:Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;

    :cond_2e
    return-void
.end method

.method private at()V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->n:Lcom/huawei/openalliance/ad/ppskit/utils/cp$d;

    if-nez v0, :cond_2e

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->ao()Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "cache_data"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_25

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_25

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->q:Landroid/content/Context;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Class;

    const-class v3, Lcom/huawei/openalliance/ad/ppskit/utils/cp$d;

    invoke-static {v1, v0, v3, v2}, Lcom/huawei/openalliance/ad/ppskit/utils/bq;->b(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Class;[Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Lcom/huawei/openalliance/ad/ppskit/utils/cp$d;

    :cond_25
    if-nez v2, :cond_2c

    new-instance v2, Lcom/huawei/openalliance/ad/ppskit/utils/cp$d;

    invoke-direct {v2}, Lcom/huawei/openalliance/ad/ppskit/utils/cp$d;-><init>()V

    :cond_2c
    iput-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->n:Lcom/huawei/openalliance/ad/ppskit/utils/cp$d;

    :cond_2e
    return-void
.end method

.method private au()V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->o:Lcom/huawei/openalliance/ad/ppskit/utils/cp$c;

    if-nez v0, :cond_2e

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->ap()Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "cache_data"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_25

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_25

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->q:Landroid/content/Context;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Class;

    const-class v3, Lcom/huawei/openalliance/ad/ppskit/utils/cp$c;

    invoke-static {v1, v0, v3, v2}, Lcom/huawei/openalliance/ad/ppskit/utils/bq;->b(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Class;[Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Lcom/huawei/openalliance/ad/ppskit/utils/cp$c;

    :cond_25
    if-nez v2, :cond_2c

    new-instance v2, Lcom/huawei/openalliance/ad/ppskit/utils/cp$c;

    invoke-direct {v2}, Lcom/huawei/openalliance/ad/ppskit/utils/cp$c;-><init>()V

    :cond_2c
    iput-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->o:Lcom/huawei/openalliance/ad/ppskit/utils/cp$c;

    :cond_2e
    return-void
.end method


# virtual methods
.method public A()Ljava/lang/String;
    .registers 3

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->h:[B

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->as()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->m:Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;

    iget-object v1, v1, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->gyro:Ljava/lang/String;

    monitor-exit v0

    return-object v1

    :catchall_c
    move-exception v1

    monitor-exit v0
    :try_end_e
    .catchall {:try_start_3 .. :try_end_e} :catchall_c

    throw v1
.end method

.method public A(Ljava/lang/String;)V
    .registers 4

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->h:[B

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->as()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->m:Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;

    iput-object p1, v1, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->battery:Ljava/lang/String;

    invoke-direct {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->a(Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;)V

    monitor-exit v0

    return-void

    :catchall_f
    move-exception p1

    monitor-exit v0
    :try_end_11
    .catchall {:try_start_3 .. :try_end_11} :catchall_f

    throw p1
.end method

.method public B()Ljava/lang/String;
    .registers 3

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->h:[B

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->as()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->m:Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;

    iget-object v1, v1, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->acceler:Ljava/lang/String;

    monitor-exit v0

    return-object v1

    :catchall_c
    move-exception v1

    monitor-exit v0
    :try_end_e
    .catchall {:try_start_3 .. :try_end_e} :catchall_c

    throw v1
.end method

.method public B(Ljava/lang/String;)V
    .registers 4

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->h:[B

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->as()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->m:Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;

    iput-object p1, v1, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->charging:Ljava/lang/String;

    invoke-direct {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->a(Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;)V

    monitor-exit v0

    return-void

    :catchall_f
    move-exception p1

    monitor-exit v0
    :try_end_11
    .catchall {:try_start_3 .. :try_end_11} :catchall_f

    throw p1
.end method

.method public C()Ljava/lang/String;
    .registers 3

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->h:[B

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->as()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->m:Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;

    iget-object v1, v1, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->magnet:Ljava/lang/String;

    monitor-exit v0

    return-object v1

    :catchall_c
    move-exception v1

    monitor-exit v0
    :try_end_e
    .catchall {:try_start_3 .. :try_end_e} :catchall_c

    throw v1
.end method

.method public C(Ljava/lang/String;)V
    .registers 4

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->h:[B

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->as()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->m:Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;

    iput-object p1, v1, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->arEngineVersion:Ljava/lang/String;

    invoke-direct {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->a(Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;)V

    monitor-exit v0

    return-void

    :catchall_f
    move-exception p1

    monitor-exit v0
    :try_end_11
    .catchall {:try_start_3 .. :try_end_11} :catchall_f

    throw p1
.end method

.method public D()Ljava/lang/String;
    .registers 3

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->h:[B

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->as()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->m:Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;

    iget-object v1, v1, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->baro:Ljava/lang/String;

    monitor-exit v0

    return-object v1

    :catchall_c
    move-exception v1

    monitor-exit v0
    :try_end_e
    .catchall {:try_start_3 .. :try_end_e} :catchall_c

    throw v1
.end method

.method public D(Ljava/lang/String;)V
    .registers 4

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->h:[B

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->as()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->m:Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;

    iput-object p1, v1, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->xrKitAppVersion:Ljava/lang/String;

    invoke-direct {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->a(Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;)V

    monitor-exit v0

    return-void

    :catchall_f
    move-exception p1

    monitor-exit v0
    :try_end_11
    .catchall {:try_start_3 .. :try_end_11} :catchall_f

    throw p1
.end method

.method public E()Ljava/lang/String;
    .registers 3

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->h:[B

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->as()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->m:Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;

    iget-object v1, v1, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->battery:Ljava/lang/String;

    monitor-exit v0

    return-object v1

    :catchall_c
    move-exception v1

    monitor-exit v0
    :try_end_e
    .catchall {:try_start_3 .. :try_end_e} :catchall_c

    throw v1
.end method

.method public E(Ljava/lang/String;)V
    .registers 4

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->h:[B

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->as()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->m:Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;

    iput-object p1, v1, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->b:Ljava/lang/String;

    invoke-direct {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->a(Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;)V

    monitor-exit v0

    return-void

    :catchall_f
    move-exception p1

    monitor-exit v0
    :try_end_11
    .catchall {:try_start_3 .. :try_end_11} :catchall_f

    throw p1
.end method

.method public F()Ljava/lang/String;
    .registers 3

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->h:[B

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->as()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->m:Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;

    iget-object v1, v1, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->charging:Ljava/lang/String;

    monitor-exit v0

    return-object v1

    :catchall_c
    move-exception v1

    monitor-exit v0
    :try_end_e
    .catchall {:try_start_3 .. :try_end_e} :catchall_c

    throw v1
.end method

.method public F(Ljava/lang/String;)V
    .registers 4

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->i:[B

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->at()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->n:Lcom/huawei/openalliance/ad/ppskit/utils/cp$d;

    if-nez v1, :cond_e

    :goto_a
    monitor-exit v0

    return-void

    :catchall_c
    move-exception p1

    goto :goto_14

    :cond_e
    iput-object p1, v1, Lcom/huawei/openalliance/ad/ppskit/utils/cp$d;->androidTag:Ljava/lang/String;

    invoke-direct {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->a(Lcom/huawei/openalliance/ad/ppskit/utils/cp$d;)V

    goto :goto_a

    :goto_14
    monitor-exit v0
    :try_end_15
    .catchall {:try_start_3 .. :try_end_15} :catchall_c

    throw p1
.end method

.method public G(Ljava/lang/String;)V
    .registers 4

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->i:[B

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->at()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->n:Lcom/huawei/openalliance/ad/ppskit/utils/cp$d;

    if-nez v1, :cond_e

    :goto_a
    monitor-exit v0

    return-void

    :catchall_c
    move-exception p1

    goto :goto_14

    :cond_e
    iput-object p1, v1, Lcom/huawei/openalliance/ad/ppskit/utils/cp$d;->hiadUTag:Ljava/lang/String;

    invoke-direct {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->a(Lcom/huawei/openalliance/ad/ppskit/utils/cp$d;)V

    goto :goto_a

    :goto_14
    monitor-exit v0
    :try_end_15
    .catchall {:try_start_3 .. :try_end_15} :catchall_c

    throw p1
.end method

.method public G()Z
    .registers 3

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->h:[B

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->as()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->m:Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;

    iget-object v1, v1, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->baseLocationSwitch:Ljava/lang/Boolean;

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

.method public H()Ljava/lang/String;
    .registers 3

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->h:[B

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->as()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->m:Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;

    iget-object v1, v1, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->arEngineVersion:Ljava/lang/String;

    monitor-exit v0

    return-object v1

    :catchall_c
    move-exception v1

    monitor-exit v0
    :try_end_e
    .catchall {:try_start_3 .. :try_end_e} :catchall_c

    throw v1
.end method

.method public H(Ljava/lang/String;)V
    .registers 4

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->i:[B

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->at()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->n:Lcom/huawei/openalliance/ad/ppskit/utils/cp$d;

    if-nez v1, :cond_e

    :goto_a
    monitor-exit v0

    return-void

    :catchall_c
    move-exception p1

    goto :goto_14

    :cond_e
    iput-object p1, v1, Lcom/huawei/openalliance/ad/ppskit/utils/cp$d;->groupId:Ljava/lang/String;

    invoke-direct {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->a(Lcom/huawei/openalliance/ad/ppskit/utils/cp$d;)V

    goto :goto_a

    :goto_14
    monitor-exit v0
    :try_end_15
    .catchall {:try_start_3 .. :try_end_15} :catchall_c

    throw p1
.end method

.method public I()Ljava/lang/String;
    .registers 3

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->h:[B

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->as()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->m:Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;

    iget-object v1, v1, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->xrKitAppVersion:Ljava/lang/String;

    monitor-exit v0

    return-object v1

    :catchall_c
    move-exception v1

    monitor-exit v0
    :try_end_e
    .catchall {:try_start_3 .. :try_end_e} :catchall_c

    throw v1
.end method

.method public I(Ljava/lang/String;)V
    .registers 4

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->h:[B

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->as()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->m:Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;

    if-nez v1, :cond_e

    :goto_a
    monitor-exit v0

    return-void

    :catchall_c
    move-exception p1

    goto :goto_14

    :cond_e
    iput-object p1, v1, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->gaid:Ljava/lang/String;

    invoke-direct {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->a(Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;)V

    goto :goto_a

    :goto_14
    monitor-exit v0
    :try_end_15
    .catchall {:try_start_3 .. :try_end_15} :catchall_c

    throw p1
.end method

.method public J()Ljava/lang/Integer;
    .registers 3

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->h:[B

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->as()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->m:Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;

    iget-object v1, v1, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->a:Ljava/lang/Integer;

    monitor-exit v0

    return-object v1

    :catchall_c
    move-exception v1

    monitor-exit v0
    :try_end_e
    .catchall {:try_start_3 .. :try_end_e} :catchall_c

    throw v1
.end method

.method public J(Ljava/lang/String;)V
    .registers 4

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->h:[B

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->as()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->m:Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;

    if-nez v1, :cond_e

    :goto_a
    monitor-exit v0

    return-void

    :catchall_c
    move-exception p1

    goto :goto_14

    :cond_e
    iput-object p1, v1, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->memorySize:Ljava/lang/String;

    invoke-direct {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->a(Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;)V

    goto :goto_a

    :goto_14
    monitor-exit v0
    :try_end_15
    .catchall {:try_start_3 .. :try_end_15} :catchall_c

    throw p1
.end method

.method public K()Ljava/lang/String;
    .registers 3

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->h:[B

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->as()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->m:Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;

    iget-object v1, v1, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->b:Ljava/lang/String;

    monitor-exit v0

    return-object v1

    :catchall_c
    move-exception v1

    monitor-exit v0
    :try_end_e
    .catchall {:try_start_3 .. :try_end_e} :catchall_c

    throw v1
.end method

.method public K(Ljava/lang/String;)V
    .registers 4

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->h:[B

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->as()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->m:Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;

    if-nez v1, :cond_e

    :goto_a
    monitor-exit v0

    return-void

    :catchall_c
    move-exception p1

    goto :goto_14

    :cond_e
    iput-object p1, v1, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->storageSize:Ljava/lang/String;

    invoke-direct {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->a(Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;)V

    goto :goto_a

    :goto_14
    monitor-exit v0
    :try_end_15
    .catchall {:try_start_3 .. :try_end_15} :catchall_c

    throw p1
.end method

.method public L()Ljava/lang/Boolean;
    .registers 3

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->h:[B

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->as()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->m:Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;

    iget-object v1, v1, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->isTv:Ljava/lang/Boolean;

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

.method public L(Ljava/lang/String;)V
    .registers 4

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->k:[B

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->au()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->o:Lcom/huawei/openalliance/ad/ppskit/utils/cp$c;

    if-nez v1, :cond_e

    :goto_a
    monitor-exit v0

    return-void

    :catchall_c
    move-exception p1

    goto :goto_14

    :cond_e
    iput-object p1, v1, Lcom/huawei/openalliance/ad/ppskit/utils/cp$c;->brand:Ljava/lang/String;

    invoke-direct {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->a(Lcom/huawei/openalliance/ad/ppskit/utils/cp$c;)V

    goto :goto_a

    :goto_14
    monitor-exit v0
    :try_end_15
    .catchall {:try_start_3 .. :try_end_15} :catchall_c

    throw p1
.end method

.method public M()Ljava/lang/Boolean;
    .registers 3

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->k:[B

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->au()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->o:Lcom/huawei/openalliance/ad/ppskit/utils/cp$c;

    if-nez v1, :cond_f

    const/4 v1, 0x0

    monitor-exit v0

    return-object v1

    :catchall_d
    move-exception v1

    goto :goto_13

    :cond_f
    iget-object v1, v1, Lcom/huawei/openalliance/ad/ppskit/utils/cp$c;->isWelinkUser:Ljava/lang/Boolean;

    monitor-exit v0

    return-object v1

    :goto_13
    monitor-exit v0
    :try_end_14
    .catchall {:try_start_3 .. :try_end_14} :catchall_d

    throw v1
.end method

.method public M(Ljava/lang/String;)V
    .registers 4

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->k:[B

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->au()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->o:Lcom/huawei/openalliance/ad/ppskit/utils/cp$c;

    if-nez v1, :cond_e

    :goto_a
    monitor-exit v0

    return-void

    :catchall_c
    move-exception p1

    goto :goto_14

    :cond_e
    iput-object p1, v1, Lcom/huawei/openalliance/ad/ppskit/utils/cp$c;->wifiLevel:Ljava/lang/String;

    invoke-direct {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->a(Lcom/huawei/openalliance/ad/ppskit/utils/cp$c;)V

    goto :goto_a

    :goto_14
    monitor-exit v0
    :try_end_15
    .catchall {:try_start_3 .. :try_end_15} :catchall_c

    throw p1
.end method

.method public N()Ljava/lang/Boolean;
    .registers 3

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->k:[B

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->au()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->o:Lcom/huawei/openalliance/ad/ppskit/utils/cp$c;

    if-nez v1, :cond_f

    const/4 v1, 0x0

    monitor-exit v0

    return-object v1

    :catchall_d
    move-exception v1

    goto :goto_13

    :cond_f
    iget-object v1, v1, Lcom/huawei/openalliance/ad/ppskit/utils/cp$c;->isChildMode:Ljava/lang/Boolean;

    monitor-exit v0

    return-object v1

    :goto_13
    monitor-exit v0
    :try_end_14
    .catchall {:try_start_3 .. :try_end_14} :catchall_d

    throw v1
.end method

.method public N(Ljava/lang/String;)V
    .registers 4

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->k:[B

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->au()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->o:Lcom/huawei/openalliance/ad/ppskit/utils/cp$c;

    if-nez v1, :cond_e

    :goto_a
    monitor-exit v0

    return-void

    :catchall_c
    move-exception p1

    goto :goto_14

    :cond_e
    iput-object p1, v1, Lcom/huawei/openalliance/ad/ppskit/utils/cp$c;->freeSdcard:Ljava/lang/String;

    invoke-direct {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->a(Lcom/huawei/openalliance/ad/ppskit/utils/cp$c;)V

    goto :goto_a

    :goto_14
    monitor-exit v0
    :try_end_15
    .catchall {:try_start_3 .. :try_end_15} :catchall_c

    throw p1
.end method

.method public O()Ljava/lang/Integer;
    .registers 3

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->h:[B

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->as()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->m:Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;

    iget-object v1, v1, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->type:Ljava/lang/Integer;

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

.method public O(Ljava/lang/String;)V
    .registers 4

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->k:[B

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->au()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->o:Lcom/huawei/openalliance/ad/ppskit/utils/cp$c;

    if-nez v1, :cond_e

    :goto_a
    monitor-exit v0

    return-void

    :catchall_c
    move-exception p1

    goto :goto_14

    :cond_e
    iput-object p1, v1, Lcom/huawei/openalliance/ad/ppskit/utils/cp$c;->model:Ljava/lang/String;

    invoke-direct {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->a(Lcom/huawei/openalliance/ad/ppskit/utils/cp$c;)V

    goto :goto_a

    :goto_14
    monitor-exit v0
    :try_end_15
    .catchall {:try_start_3 .. :try_end_15} :catchall_c

    throw p1
.end method

.method public P()Ljava/lang/String;
    .registers 3

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->i:[B

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->at()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->n:Lcom/huawei/openalliance/ad/ppskit/utils/cp$d;

    if-nez v1, :cond_10

    const-string v1, ""

    :goto_c
    monitor-exit v0

    return-object v1

    :catchall_e
    move-exception v1

    goto :goto_13

    :cond_10
    iget-object v1, v1, Lcom/huawei/openalliance/ad/ppskit/utils/cp$d;->androidTag:Ljava/lang/String;

    goto :goto_c

    :goto_13
    monitor-exit v0
    :try_end_14
    .catchall {:try_start_3 .. :try_end_14} :catchall_e

    throw v1
.end method

.method public P(Ljava/lang/String;)V
    .registers 4

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->k:[B

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->au()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->o:Lcom/huawei/openalliance/ad/ppskit/utils/cp$c;

    if-nez v1, :cond_e

    :goto_a
    monitor-exit v0

    return-void

    :catchall_c
    move-exception p1

    goto :goto_14

    :cond_e
    iput-object p1, v1, Lcom/huawei/openalliance/ad/ppskit/utils/cp$c;->maker:Ljava/lang/String;

    invoke-direct {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->a(Lcom/huawei/openalliance/ad/ppskit/utils/cp$c;)V

    goto :goto_a

    :goto_14
    monitor-exit v0
    :try_end_15
    .catchall {:try_start_3 .. :try_end_15} :catchall_c

    throw p1
.end method

.method public Q()Ljava/lang/String;
    .registers 3

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->i:[B

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->at()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->n:Lcom/huawei/openalliance/ad/ppskit/utils/cp$d;

    if-nez v1, :cond_c

    const/4 v1, 0x0

    goto :goto_e

    :cond_c
    iget-object v1, v1, Lcom/huawei/openalliance/ad/ppskit/utils/cp$d;->hiadUTag:Ljava/lang/String;

    :goto_e
    monitor-exit v0

    return-object v1

    :catchall_10
    move-exception v1

    monitor-exit v0
    :try_end_12
    .catchall {:try_start_3 .. :try_end_12} :catchall_10

    throw v1
.end method

.method public R()Ljava/lang/String;
    .registers 3

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->i:[B

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->at()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->n:Lcom/huawei/openalliance/ad/ppskit/utils/cp$d;

    if-nez v1, :cond_10

    const-string v1, ""

    :goto_c
    monitor-exit v0

    return-object v1

    :catchall_e
    move-exception v1

    goto :goto_13

    :cond_10
    iget-object v1, v1, Lcom/huawei/openalliance/ad/ppskit/utils/cp$d;->groupId:Ljava/lang/String;

    goto :goto_c

    :goto_13
    monitor-exit v0
    :try_end_14
    .catchall {:try_start_3 .. :try_end_14} :catchall_e

    throw v1
.end method

.method public S()Ljava/lang/String;
    .registers 3

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->h:[B

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->as()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->m:Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;

    if-nez v1, :cond_10

    const-string v1, ""

    :goto_c
    monitor-exit v0

    return-object v1

    :catchall_e
    move-exception v1

    goto :goto_13

    :cond_10
    iget-object v1, v1, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->gaid:Ljava/lang/String;

    goto :goto_c

    :goto_13
    monitor-exit v0
    :try_end_14
    .catchall {:try_start_3 .. :try_end_14} :catchall_e

    throw v1
.end method

.method public T()Ljava/lang/Boolean;
    .registers 3

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->h:[B

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->as()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->m:Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;

    if-nez v1, :cond_f

    const/4 v1, 0x0

    monitor-exit v0

    return-object v1

    :catchall_d
    move-exception v1

    goto :goto_13

    :cond_f
    iget-object v1, v1, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->gaidLimit:Ljava/lang/Boolean;

    monitor-exit v0

    return-object v1

    :goto_13
    monitor-exit v0
    :try_end_14
    .catchall {:try_start_3 .. :try_end_14} :catchall_d

    throw v1
.end method

.method public U()Ljava/lang/Boolean;
    .registers 3

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->h:[B

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->as()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->m:Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;

    if-nez v1, :cond_f

    const/4 v1, 0x0

    monitor-exit v0

    return-object v1

    :catchall_d
    move-exception v1

    goto :goto_13

    :cond_f
    iget-object v1, v1, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->hasAccAndRotate:Ljava/lang/Boolean;

    monitor-exit v0

    return-object v1

    :goto_13
    monitor-exit v0
    :try_end_14
    .catchall {:try_start_3 .. :try_end_14} :catchall_d

    throw v1
.end method

.method public V()Ljava/util/List;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->h:[B

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->as()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->m:Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;

    if-nez v1, :cond_f

    const/4 v1, 0x0

    monitor-exit v0

    return-object v1

    :catchall_d
    move-exception v1

    goto :goto_13

    :cond_f
    iget-object v1, v1, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->aVideoCodec:Ljava/util/List;

    monitor-exit v0

    return-object v1

    :goto_13
    monitor-exit v0
    :try_end_14
    .catchall {:try_start_3 .. :try_end_14} :catchall_d

    throw v1
.end method

.method public W()Ljava/lang/Boolean;
    .registers 3

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->h:[B

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->as()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->m:Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;

    if-nez v1, :cond_f

    const/4 v1, 0x0

    monitor-exit v0

    return-object v1

    :catchall_d
    move-exception v1

    goto :goto_13

    :cond_f
    iget-object v1, v1, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->isProxy:Ljava/lang/Boolean;

    monitor-exit v0

    return-object v1

    :goto_13
    monitor-exit v0
    :try_end_14
    .catchall {:try_start_3 .. :try_end_14} :catchall_d

    throw v1
.end method

.method public X()Ljava/lang/Boolean;
    .registers 3

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->h:[B

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->as()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->m:Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;

    if-nez v1, :cond_f

    const/4 v1, 0x0

    monitor-exit v0

    return-object v1

    :catchall_d
    move-exception v1

    goto :goto_13

    :cond_f
    iget-object v1, v1, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->isDebug:Ljava/lang/Boolean;

    monitor-exit v0

    return-object v1

    :goto_13
    monitor-exit v0
    :try_end_14
    .catchall {:try_start_3 .. :try_end_14} :catchall_d

    throw v1
.end method

.method public Y()Ljava/lang/Boolean;
    .registers 3

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->h:[B

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->as()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->m:Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;

    if-nez v1, :cond_f

    const/4 v1, 0x0

    monitor-exit v0

    return-object v1

    :catchall_d
    move-exception v1

    goto :goto_13

    :cond_f
    iget-object v1, v1, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->usb:Ljava/lang/Boolean;

    monitor-exit v0

    return-object v1

    :goto_13
    monitor-exit v0
    :try_end_14
    .catchall {:try_start_3 .. :try_end_14} :catchall_d

    throw v1
.end method

.method public Z()Ljava/lang/Boolean;
    .registers 4

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->h:[B

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->as()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->m:Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;

    const/4 v2, 0x0

    if-nez v1, :cond_f

    :cond_b
    monitor-exit v0

    return-object v2

    :catchall_d
    move-exception v1

    goto :goto_15

    :cond_f
    iget-object v1, v1, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->isEmulator:Ljava/lang/Boolean;

    if-eqz v1, :cond_b

    monitor-exit v0

    return-object v1

    :goto_15
    monitor-exit v0
    :try_end_16
    .catchall {:try_start_3 .. :try_end_16} :catchall_d

    throw v1
.end method

.method public a()V
    .registers 3

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->h:[B

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->as()V

    monitor-exit v0
    :try_end_7
    .catchall {:try_start_3 .. :try_end_7} :catchall_1f

    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->i:[B

    monitor-enter v1

    :try_start_a
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->at()V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->au()V

    monitor-exit v1
    :try_end_11
    .catchall {:try_start_a .. :try_end_11} :catchall_1c

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->g:[B

    monitor-enter v0

    :try_start_14
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->ar()V

    monitor-exit v0

    return-void

    :catchall_19
    move-exception v1

    monitor-exit v0
    :try_end_1b
    .catchall {:try_start_14 .. :try_end_1b} :catchall_19

    throw v1

    :catchall_1c
    move-exception v0

    :try_start_1d
    monitor-exit v1
    :try_end_1e
    .catchall {:try_start_1d .. :try_end_1e} :catchall_1c

    throw v0

    :catchall_1f
    move-exception v1

    :try_start_20
    monitor-exit v0
    :try_end_21
    .catchall {:try_start_20 .. :try_end_21} :catchall_1f

    throw v1
.end method

.method public a(I)V
    .registers 4

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->h:[B

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->as()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->m:Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iput-object p1, v1, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->type:Ljava/lang/Integer;

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->m:Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->a(Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;)V

    monitor-exit v0

    return-void

    :catchall_15
    move-exception p1

    monitor-exit v0
    :try_end_17
    .catchall {:try_start_3 .. :try_end_17} :catchall_15

    throw p1
.end method

.method public a(Ljava/lang/Boolean;)V
    .registers 4

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->h:[B

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->as()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->m:Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;

    if-nez v1, :cond_e

    :goto_a
    monitor-exit v0

    return-void

    :catchall_c
    move-exception p1

    goto :goto_14

    :cond_e
    iput-object p1, v1, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->gaidLimit:Ljava/lang/Boolean;

    invoke-direct {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->a(Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;)V

    goto :goto_a

    :goto_14
    monitor-exit v0
    :try_end_15
    .catchall {:try_start_3 .. :try_end_15} :catchall_c

    throw p1
.end method

.method public a(Ljava/lang/Integer;)V
    .registers 4

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->h:[B

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->as()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->m:Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;

    iput-object p1, v1, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->a:Ljava/lang/Integer;

    invoke-direct {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->a(Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;)V

    monitor-exit v0

    return-void

    :catchall_f
    move-exception p1

    monitor-exit v0
    :try_end_11
    .catchall {:try_start_3 .. :try_end_11} :catchall_f

    throw p1
.end method

.method public a(Ljava/lang/String;)V
    .registers 4

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->h:[B

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->as()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->m:Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;

    iput-object p1, v1, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->useragent:Ljava/lang/String;

    invoke-direct {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->a(Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;)V

    monitor-exit v0

    return-void

    :catchall_f
    move-exception p1

    monitor-exit v0
    :try_end_11
    .catchall {:try_start_3 .. :try_end_11} :catchall_f

    throw p1
.end method

.method public a(Ljava/lang/String;Ljava/lang/Boolean;)V
    .registers 5

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->h:[B

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->as()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->m:Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;

    iput-object p1, v1, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->oaid:Ljava/lang/String;

    iput-object p2, v1, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->isLimitTracking:Ljava/lang/Boolean;

    invoke-direct {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->a(Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;)V

    monitor-exit v0

    return-void

    :catchall_11
    move-exception p1

    monitor-exit v0
    :try_end_13
    .catchall {:try_start_3 .. :try_end_13} :catchall_11

    throw p1
.end method

.method public a(Ljava/util/List;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->h:[B

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->as()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->m:Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;

    if-nez v1, :cond_e

    :goto_a
    monitor-exit v0

    return-void

    :catchall_c
    move-exception p1

    goto :goto_14

    :cond_e
    iput-object p1, v1, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->aVideoCodec:Ljava/util/List;

    invoke-direct {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->a(Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;)V

    goto :goto_a

    :goto_14
    monitor-exit v0
    :try_end_15
    .catchall {:try_start_3 .. :try_end_15} :catchall_c

    throw p1
.end method

.method public a(Ljava/util/Map;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->g:[B

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->ar()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->p:Lcom/huawei/openalliance/ad/ppskit/utils/cp$e;

    if-nez v1, :cond_e

    :goto_a
    monitor-exit v0

    return-void

    :catchall_c
    move-exception p1

    goto :goto_1a

    :cond_e
    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/bq;->b(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, v1, Lcom/huawei/openalliance/ad/ppskit/utils/cp$e;->tag:Ljava/lang/String;

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->p:Lcom/huawei/openalliance/ad/ppskit/utils/cp$e;

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->a(Lcom/huawei/openalliance/ad/ppskit/utils/cp$e;)V

    goto :goto_a

    :goto_1a
    monitor-exit v0
    :try_end_1b
    .catchall {:try_start_3 .. :try_end_1b} :catchall_c

    throw p1
.end method

.method public a(Z)V
    .registers 4

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->h:[B

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->as()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->m:Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;

    invoke-static {p1}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object p1

    iput-object p1, v1, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->isHuaweiPhone:Ljava/lang/String;

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->m:Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->a(Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;)V

    monitor-exit v0

    return-void

    :catchall_15
    move-exception p1

    monitor-exit v0
    :try_end_17
    .catchall {:try_start_3 .. :try_end_17} :catchall_15

    throw p1
.end method

.method public aa()I
    .registers 4

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->h:[B

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->as()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->m:Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;

    const/16 v2, 0x8

    if-nez v1, :cond_10

    :cond_c
    monitor-exit v0

    return v2

    :catchall_e
    move-exception v1

    goto :goto_1a

    :cond_10
    iget-object v1, v1, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->grpIdCode:Ljava/lang/Integer;

    if-eqz v1, :cond_c

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    monitor-exit v0

    return v1

    :goto_1a
    monitor-exit v0
    :try_end_1b
    .catchall {:try_start_3 .. :try_end_1b} :catchall_e

    throw v1
.end method

.method public ab()Ljava/lang/String;
    .registers 4

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->k:[B

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->au()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->o:Lcom/huawei/openalliance/ad/ppskit/utils/cp$c;

    const/4 v2, 0x0

    if-nez v1, :cond_f

    :cond_b
    monitor-exit v0

    return-object v2

    :catchall_d
    move-exception v1

    goto :goto_15

    :cond_f
    iget-object v1, v1, Lcom/huawei/openalliance/ad/ppskit/utils/cp$c;->isHuaweiPhoneNew:Ljava/lang/String;

    if-eqz v1, :cond_b

    monitor-exit v0

    return-object v1

    :goto_15
    monitor-exit v0
    :try_end_16
    .catchall {:try_start_3 .. :try_end_16} :catchall_d

    throw v1
.end method

.method public ac()Ljava/lang/String;
    .registers 4

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->k:[B

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->au()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->o:Lcom/huawei/openalliance/ad/ppskit/utils/cp$c;

    const/4 v2, 0x0

    if-nez v1, :cond_f

    :cond_b
    monitor-exit v0

    return-object v2

    :catchall_d
    move-exception v1

    goto :goto_15

    :cond_f
    iget-object v1, v1, Lcom/huawei/openalliance/ad/ppskit/utils/cp$c;->isHonor6UpPhone:Ljava/lang/String;

    if-eqz v1, :cond_b

    monitor-exit v0

    return-object v1

    :goto_15
    monitor-exit v0
    :try_end_16
    .catchall {:try_start_3 .. :try_end_16} :catchall_d

    throw v1
.end method

.method public ad()Ljava/lang/String;
    .registers 3

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->h:[B

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->as()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->m:Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;

    if-nez v1, :cond_10

    const-string v1, ""

    :goto_c
    monitor-exit v0

    return-object v1

    :catchall_e
    move-exception v1

    goto :goto_13

    :cond_10
    iget-object v1, v1, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->insAppTypes:Ljava/lang/String;

    goto :goto_c

    :goto_13
    monitor-exit v0
    :try_end_14
    .catchall {:try_start_3 .. :try_end_14} :catchall_e

    throw v1
.end method

.method public ae()Ljava/lang/String;
    .registers 3

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->h:[B

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->as()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->m:Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;

    if-nez v1, :cond_10

    const-string v1, ""

    :goto_c
    monitor-exit v0

    return-object v1

    :catchall_e
    move-exception v1

    goto :goto_13

    :cond_10
    iget-object v1, v1, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->memorySize:Ljava/lang/String;

    goto :goto_c

    :goto_13
    monitor-exit v0
    :try_end_14
    .catchall {:try_start_3 .. :try_end_14} :catchall_e

    throw v1
.end method

.method public af()Ljava/lang/String;
    .registers 3

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->h:[B

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->as()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->m:Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;

    if-nez v1, :cond_10

    const-string v1, ""

    :goto_c
    monitor-exit v0

    return-object v1

    :catchall_e
    move-exception v1

    goto :goto_13

    :cond_10
    iget-object v1, v1, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->storageSize:Ljava/lang/String;

    goto :goto_c

    :goto_13
    monitor-exit v0
    :try_end_14
    .catchall {:try_start_3 .. :try_end_14} :catchall_e

    throw v1
.end method

.method public ag()Ljava/lang/Integer;
    .registers 3

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->k:[B

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->au()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->o:Lcom/huawei/openalliance/ad/ppskit/utils/cp$c;

    if-nez v1, :cond_f

    const/4 v1, 0x0

    monitor-exit v0

    return-object v1

    :catchall_d
    move-exception v1

    goto :goto_13

    :cond_f
    iget-object v1, v1, Lcom/huawei/openalliance/ad/ppskit/utils/cp$c;->sdkType:Ljava/lang/Integer;

    monitor-exit v0

    return-object v1

    :goto_13
    monitor-exit v0
    :try_end_14
    .catchall {:try_start_3 .. :try_end_14} :catchall_d

    throw v1
.end method

.method public ah()Ljava/lang/String;
    .registers 3

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->k:[B

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->au()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->o:Lcom/huawei/openalliance/ad/ppskit/utils/cp$c;

    if-nez v1, :cond_f

    const/4 v1, 0x0

    monitor-exit v0

    return-object v1

    :catchall_d
    move-exception v1

    goto :goto_13

    :cond_f
    iget-object v1, v1, Lcom/huawei/openalliance/ad/ppskit/utils/cp$c;->brand:Ljava/lang/String;

    monitor-exit v0

    return-object v1

    :goto_13
    monitor-exit v0
    :try_end_14
    .catchall {:try_start_3 .. :try_end_14} :catchall_d

    throw v1
.end method

.method public ai()Ljava/lang/String;
    .registers 3

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->k:[B

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->au()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->o:Lcom/huawei/openalliance/ad/ppskit/utils/cp$c;

    if-nez v1, :cond_f

    const/4 v1, 0x0

    monitor-exit v0

    return-object v1

    :catchall_d
    move-exception v1

    goto :goto_13

    :cond_f
    iget-object v1, v1, Lcom/huawei/openalliance/ad/ppskit/utils/cp$c;->wifiLevel:Ljava/lang/String;

    monitor-exit v0

    return-object v1

    :goto_13
    monitor-exit v0
    :try_end_14
    .catchall {:try_start_3 .. :try_end_14} :catchall_d

    throw v1
.end method

.method public aj()Ljava/lang/String;
    .registers 3

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->k:[B

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->au()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->o:Lcom/huawei/openalliance/ad/ppskit/utils/cp$c;

    if-nez v1, :cond_f

    const/4 v1, 0x0

    monitor-exit v0

    return-object v1

    :catchall_d
    move-exception v1

    goto :goto_13

    :cond_f
    iget-object v1, v1, Lcom/huawei/openalliance/ad/ppskit/utils/cp$c;->freeSdcard:Ljava/lang/String;

    monitor-exit v0

    return-object v1

    :goto_13
    monitor-exit v0
    :try_end_14
    .catchall {:try_start_3 .. :try_end_14} :catchall_d

    throw v1
.end method

.method public ak()Ljava/lang/String;
    .registers 3

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->k:[B

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->au()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->o:Lcom/huawei/openalliance/ad/ppskit/utils/cp$c;

    if-nez v1, :cond_f

    const/4 v1, 0x0

    monitor-exit v0

    return-object v1

    :catchall_d
    move-exception v1

    goto :goto_13

    :cond_f
    iget-object v1, v1, Lcom/huawei/openalliance/ad/ppskit/utils/cp$c;->model:Ljava/lang/String;

    monitor-exit v0

    return-object v1

    :goto_13
    monitor-exit v0
    :try_end_14
    .catchall {:try_start_3 .. :try_end_14} :catchall_d

    throw v1
.end method

.method public al()Ljava/lang/String;
    .registers 3

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->k:[B

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->au()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->o:Lcom/huawei/openalliance/ad/ppskit/utils/cp$c;

    if-nez v1, :cond_f

    const/4 v1, 0x0

    monitor-exit v0

    return-object v1

    :catchall_d
    move-exception v1

    goto :goto_13

    :cond_f
    iget-object v1, v1, Lcom/huawei/openalliance/ad/ppskit/utils/cp$c;->maker:Ljava/lang/String;

    monitor-exit v0

    return-object v1

    :goto_13
    monitor-exit v0
    :try_end_14
    .catchall {:try_start_3 .. :try_end_14} :catchall_d

    throw v1
.end method

.method public am()Ljava/util/Map;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->g:[B

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->ar()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->p:Lcom/huawei/openalliance/ad/ppskit/utils/cp$e;

    const/4 v2, 0x0

    if-nez v1, :cond_f

    :goto_b
    monitor-exit v0

    return-object v2

    :catchall_d
    move-exception v1

    goto :goto_25

    :cond_f
    iget-object v1, v1, Lcom/huawei/openalliance/ad/ppskit/utils/cp$e;->tag:Ljava/lang/String;

    const-class v3, Ljava/util/Map;

    const/4 v4, 0x0

    new-array v4, v4, [Ljava/lang/Class;

    invoke-static {v1, v3, v4}, Lcom/huawei/openalliance/ad/ppskit/utils/bq;->b(Ljava/lang/String;Ljava/lang/Class;[Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/bv;->a(Ljava/util/Map;)Z

    move-result v3

    if-eqz v3, :cond_23

    goto :goto_b

    :cond_23
    move-object v2, v1

    goto :goto_b

    :goto_25
    monitor-exit v0
    :try_end_26
    .catchall {:try_start_3 .. :try_end_26} :catchall_d

    throw v1
.end method

.method public b()Ljava/lang/String;
    .registers 3

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->h:[B

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->as()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->m:Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;

    iget-object v1, v1, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->useragent:Ljava/lang/String;

    monitor-exit v0

    return-object v1

    :catchall_c
    move-exception v1

    monitor-exit v0
    :try_end_e
    .catchall {:try_start_3 .. :try_end_e} :catchall_c

    throw v1
.end method

.method public b(I)V
    .registers 4

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->h:[B

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->as()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->m:Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;

    if-nez v1, :cond_e

    :goto_a
    monitor-exit v0

    return-void

    :catchall_c
    move-exception p1

    goto :goto_1a

    :cond_e
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iput-object p1, v1, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->grpIdCode:Ljava/lang/Integer;

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->m:Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->a(Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;)V

    goto :goto_a

    :goto_1a
    monitor-exit v0
    :try_end_1b
    .catchall {:try_start_3 .. :try_end_1b} :catchall_c

    throw p1
.end method

.method public b(Ljava/lang/Boolean;)V
    .registers 4

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->h:[B

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->as()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->m:Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;

    if-nez v1, :cond_e

    :goto_a
    monitor-exit v0

    return-void

    :catchall_c
    move-exception p1

    goto :goto_14

    :cond_e
    iput-object p1, v1, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->hasAccAndRotate:Ljava/lang/Boolean;

    invoke-direct {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->a(Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;)V

    goto :goto_a

    :goto_14
    monitor-exit v0
    :try_end_15
    .catchall {:try_start_3 .. :try_end_15} :catchall_c

    throw p1
.end method

.method public b(Ljava/lang/Integer;)V
    .registers 4

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->k:[B

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->au()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->o:Lcom/huawei/openalliance/ad/ppskit/utils/cp$c;

    if-nez v1, :cond_e

    :goto_a
    monitor-exit v0

    return-void

    :catchall_c
    move-exception p1

    goto :goto_14

    :cond_e
    iput-object p1, v1, Lcom/huawei/openalliance/ad/ppskit/utils/cp$c;->sdkType:Ljava/lang/Integer;

    invoke-direct {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->a(Lcom/huawei/openalliance/ad/ppskit/utils/cp$c;)V

    goto :goto_a

    :goto_14
    monitor-exit v0
    :try_end_15
    .catchall {:try_start_3 .. :try_end_15} :catchall_c

    throw p1
.end method

.method public b(Ljava/lang/String;)V
    .registers 4

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->h:[B

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->as()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->m:Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;

    iput-object p1, v1, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->hsfVersion:Ljava/lang/String;

    invoke-direct {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->a(Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;)V

    monitor-exit v0

    return-void

    :catchall_f
    move-exception p1

    monitor-exit v0
    :try_end_11
    .catchall {:try_start_3 .. :try_end_11} :catchall_f

    throw p1
.end method

.method public b(Ljava/util/List;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->h:[B

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->as()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->m:Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;

    if-nez v1, :cond_e

    :cond_a
    :goto_a
    monitor-exit v0

    return-void

    :catchall_c
    move-exception p1

    goto :goto_27

    :cond_e
    if-eqz p1, :cond_a

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_17

    goto :goto_a

    :cond_17
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->m:Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;

    const-string v2, ","

    invoke-static {p1, v2}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/util/List;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, v1, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->insAppTypes:Ljava/lang/String;

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->m:Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->a(Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;)V

    goto :goto_a

    :goto_27
    monitor-exit v0
    :try_end_28
    .catchall {:try_start_3 .. :try_end_28} :catchall_c

    throw p1
.end method

.method public b(Z)V
    .registers 4

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->h:[B

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->as()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->m:Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;

    invoke-static {p1}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object p1

    iput-object p1, v1, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->isHonorPhone:Ljava/lang/String;

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->m:Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->a(Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;)V

    monitor-exit v0

    return-void

    :catchall_15
    move-exception p1

    monitor-exit v0
    :try_end_17
    .catchall {:try_start_3 .. :try_end_17} :catchall_15

    throw p1
.end method

.method public c()Ljava/lang/String;
    .registers 3

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->h:[B

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->as()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->m:Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;

    iget-object v1, v1, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->isHuaweiPhone:Ljava/lang/String;

    monitor-exit v0

    return-object v1

    :catchall_c
    move-exception v1

    monitor-exit v0
    :try_end_e
    .catchall {:try_start_3 .. :try_end_e} :catchall_c

    throw v1
.end method

.method public c(Ljava/lang/Boolean;)V
    .registers 4

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->h:[B

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->as()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->m:Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;

    if-nez v1, :cond_e

    :goto_a
    monitor-exit v0

    return-void

    :catchall_c
    move-exception p1

    goto :goto_14

    :cond_e
    iput-object p1, v1, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->isProxy:Ljava/lang/Boolean;

    invoke-direct {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->a(Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;)V

    goto :goto_a

    :goto_14
    monitor-exit v0
    :try_end_15
    .catchall {:try_start_3 .. :try_end_15} :catchall_c

    throw p1
.end method

.method public c(Ljava/lang/String;)V
    .registers 4

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->h:[B

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->as()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->m:Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;

    iput-object p1, v1, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->hmsVersion:Ljava/lang/String;

    invoke-direct {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->a(Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;)V

    monitor-exit v0

    return-void

    :catchall_f
    move-exception p1

    monitor-exit v0
    :try_end_11
    .catchall {:try_start_3 .. :try_end_11} :catchall_f

    throw p1
.end method

.method public c(Z)V
    .registers 4

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->h:[B

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->as()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->m:Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    iput-object p1, v1, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->baseLocationSwitch:Ljava/lang/Boolean;

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->m:Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->a(Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;)V

    monitor-exit v0

    return-void

    :catchall_15
    move-exception p1

    monitor-exit v0
    :try_end_17
    .catchall {:try_start_3 .. :try_end_17} :catchall_15

    throw p1
.end method

.method public d()Ljava/lang/String;
    .registers 3

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->h:[B

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->as()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->m:Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;

    iget-object v1, v1, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->isHonorPhone:Ljava/lang/String;

    monitor-exit v0

    return-object v1

    :catchall_c
    move-exception v1

    monitor-exit v0
    :try_end_e
    .catchall {:try_start_3 .. :try_end_e} :catchall_c

    throw v1
.end method

.method public d(Ljava/lang/Boolean;)V
    .registers 4

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->h:[B

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->as()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->m:Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;

    if-nez v1, :cond_e

    :goto_a
    monitor-exit v0

    return-void

    :catchall_c
    move-exception p1

    goto :goto_14

    :cond_e
    iput-object p1, v1, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->isDebug:Ljava/lang/Boolean;

    invoke-direct {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->a(Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;)V

    goto :goto_a

    :goto_14
    monitor-exit v0
    :try_end_15
    .catchall {:try_start_3 .. :try_end_15} :catchall_c

    throw p1
.end method

.method public d(Ljava/lang/String;)V
    .registers 4

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->h:[B

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->as()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->m:Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;

    iput-object p1, v1, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->agVersion:Ljava/lang/String;

    invoke-direct {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->a(Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;)V

    monitor-exit v0

    return-void

    :catchall_f
    move-exception p1

    monitor-exit v0
    :try_end_11
    .catchall {:try_start_3 .. :try_end_11} :catchall_f

    throw p1
.end method

.method public d(Z)V
    .registers 4

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->h:[B

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->as()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->m:Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    iput-object p1, v1, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->isTv:Ljava/lang/Boolean;

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->m:Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->a(Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;)V

    monitor-exit v0

    return-void

    :catchall_15
    move-exception p1

    monitor-exit v0
    :try_end_17
    .catchall {:try_start_3 .. :try_end_17} :catchall_15

    throw p1
.end method

.method public e()Ljava/lang/String;
    .registers 3

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->h:[B

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->as()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->m:Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;

    iget-object v1, v1, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->hsfVersion:Ljava/lang/String;

    monitor-exit v0

    return-object v1

    :catchall_c
    move-exception v1

    monitor-exit v0
    :try_end_e
    .catchall {:try_start_3 .. :try_end_e} :catchall_c

    throw v1
.end method

.method public e(Ljava/lang/Boolean;)V
    .registers 4

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->h:[B

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->as()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->m:Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;

    if-nez v1, :cond_e

    :goto_a
    monitor-exit v0

    return-void

    :catchall_c
    move-exception p1

    goto :goto_14

    :cond_e
    iput-object p1, v1, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->usb:Ljava/lang/Boolean;

    invoke-direct {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->a(Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;)V

    goto :goto_a

    :goto_14
    monitor-exit v0
    :try_end_15
    .catchall {:try_start_3 .. :try_end_15} :catchall_c

    throw p1
.end method

.method public e(Ljava/lang/String;)V
    .registers 4

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->h:[B

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->as()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->m:Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;

    iput-object p1, v1, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->agCountryCode:Ljava/lang/String;

    invoke-direct {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->a(Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;)V

    monitor-exit v0

    return-void

    :catchall_f
    move-exception p1

    monitor-exit v0
    :try_end_11
    .catchall {:try_start_3 .. :try_end_11} :catchall_f

    throw p1
.end method

.method public e(Z)V
    .registers 4

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->k:[B

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->au()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->o:Lcom/huawei/openalliance/ad/ppskit/utils/cp$c;

    if-nez v1, :cond_e

    :goto_a
    monitor-exit v0

    return-void

    :catchall_c
    move-exception p1

    goto :goto_1a

    :cond_e
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    iput-object p1, v1, Lcom/huawei/openalliance/ad/ppskit/utils/cp$c;->isWelinkUser:Ljava/lang/Boolean;

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->o:Lcom/huawei/openalliance/ad/ppskit/utils/cp$c;

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->a(Lcom/huawei/openalliance/ad/ppskit/utils/cp$c;)V

    goto :goto_a

    :goto_1a
    monitor-exit v0
    :try_end_1b
    .catchall {:try_start_3 .. :try_end_1b} :catchall_c

    throw p1
.end method

.method public f()Ljava/lang/String;
    .registers 3

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->h:[B

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->as()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->m:Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;

    iget-object v1, v1, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->hmsVersion:Ljava/lang/String;

    monitor-exit v0

    return-object v1

    :catchall_c
    move-exception v1

    monitor-exit v0
    :try_end_e
    .catchall {:try_start_3 .. :try_end_e} :catchall_c

    throw v1
.end method

.method public f(Ljava/lang/Boolean;)V
    .registers 4

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->h:[B

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->as()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->m:Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;

    if-nez v1, :cond_e

    :goto_a
    monitor-exit v0

    return-void

    :catchall_c
    move-exception p1

    goto :goto_14

    :cond_e
    iput-object p1, v1, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->isEmulator:Ljava/lang/Boolean;

    invoke-direct {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->a(Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;)V

    goto :goto_a

    :goto_14
    monitor-exit v0
    :try_end_15
    .catchall {:try_start_3 .. :try_end_15} :catchall_c

    throw p1
.end method

.method public f(Ljava/lang/String;)V
    .registers 4

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->h:[B

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->as()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->m:Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;

    iput-object p1, v1, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->emuiVersionName:Ljava/lang/String;

    invoke-direct {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->a(Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;)V

    monitor-exit v0

    return-void

    :catchall_f
    move-exception p1

    monitor-exit v0
    :try_end_11
    .catchall {:try_start_3 .. :try_end_11} :catchall_f

    throw p1
.end method

.method public f(Z)V
    .registers 4

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->k:[B

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->au()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->o:Lcom/huawei/openalliance/ad/ppskit/utils/cp$c;

    if-nez v1, :cond_e

    :goto_a
    monitor-exit v0

    return-void

    :catchall_c
    move-exception p1

    goto :goto_1a

    :cond_e
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    iput-object p1, v1, Lcom/huawei/openalliance/ad/ppskit/utils/cp$c;->isChildMode:Ljava/lang/Boolean;

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->o:Lcom/huawei/openalliance/ad/ppskit/utils/cp$c;

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->a(Lcom/huawei/openalliance/ad/ppskit/utils/cp$c;)V

    goto :goto_a

    :goto_1a
    monitor-exit v0
    :try_end_1b
    .catchall {:try_start_3 .. :try_end_1b} :catchall_c

    throw p1
.end method

.method public g()Ljava/lang/String;
    .registers 3

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->h:[B

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->as()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->m:Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;

    iget-object v1, v1, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->agVersion:Ljava/lang/String;

    monitor-exit v0

    return-object v1

    :catchall_c
    move-exception v1

    monitor-exit v0
    :try_end_e
    .catchall {:try_start_3 .. :try_end_e} :catchall_c

    throw v1
.end method

.method public g(Ljava/lang/String;)V
    .registers 4

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->h:[B

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->as()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->m:Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;

    iput-object p1, v1, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->magicuiVersionName:Ljava/lang/String;

    invoke-direct {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->a(Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;)V

    monitor-exit v0

    return-void

    :catchall_f
    move-exception p1

    monitor-exit v0
    :try_end_11
    .catchall {:try_start_3 .. :try_end_11} :catchall_f

    throw p1
.end method

.method public g(Z)V
    .registers 4

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->k:[B

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->au()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->o:Lcom/huawei/openalliance/ad/ppskit/utils/cp$c;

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

    iput-object p1, v1, Lcom/huawei/openalliance/ad/ppskit/utils/cp$c;->isHuaweiPhoneNew:Ljava/lang/String;

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->o:Lcom/huawei/openalliance/ad/ppskit/utils/cp$c;

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->a(Lcom/huawei/openalliance/ad/ppskit/utils/cp$c;)V

    goto :goto_a

    :goto_1a
    monitor-exit v0
    :try_end_1b
    .catchall {:try_start_3 .. :try_end_1b} :catchall_c

    throw p1
.end method

.method public h()Ljava/lang/String;
    .registers 3

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->h:[B

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->as()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->m:Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;

    iget-object v1, v1, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->agCountryCode:Ljava/lang/String;

    monitor-exit v0

    return-object v1

    :catchall_c
    move-exception v1

    monitor-exit v0
    :try_end_e
    .catchall {:try_start_3 .. :try_end_e} :catchall_c

    throw v1
.end method

.method public h(Ljava/lang/String;)V
    .registers 4

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->h:[B

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->as()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->m:Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;

    iput-object p1, v1, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->hosVersionName:Ljava/lang/String;

    invoke-direct {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->a(Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;)V

    monitor-exit v0

    return-void

    :catchall_f
    move-exception p1

    monitor-exit v0
    :try_end_11
    .catchall {:try_start_3 .. :try_end_11} :catchall_f

    throw p1
.end method

.method public h(Z)V
    .registers 4

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->k:[B

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->au()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->o:Lcom/huawei/openalliance/ad/ppskit/utils/cp$c;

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

    iput-object p1, v1, Lcom/huawei/openalliance/ad/ppskit/utils/cp$c;->isHonor6UpPhone:Ljava/lang/String;

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->o:Lcom/huawei/openalliance/ad/ppskit/utils/cp$c;

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->a(Lcom/huawei/openalliance/ad/ppskit/utils/cp$c;)V

    goto :goto_a

    :goto_1a
    monitor-exit v0
    :try_end_1b
    .catchall {:try_start_3 .. :try_end_1b} :catchall_c

    throw p1
.end method

.method public i()Ljava/lang/String;
    .registers 3

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->h:[B

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->as()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->m:Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;

    iget-object v1, v1, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->emuiVersionName:Ljava/lang/String;

    monitor-exit v0

    return-object v1

    :catchall_c
    move-exception v1

    monitor-exit v0
    :try_end_e
    .catchall {:try_start_3 .. :try_end_e} :catchall_c

    throw v1
.end method

.method public i(Ljava/lang/String;)V
    .registers 4

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->h:[B

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->as()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->m:Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;

    iput-object p1, v1, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->deviceMark:Ljava/lang/String;

    invoke-direct {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->a(Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;)V

    monitor-exit v0

    return-void

    :catchall_f
    move-exception p1

    monitor-exit v0
    :try_end_11
    .catchall {:try_start_3 .. :try_end_11} :catchall_f

    throw p1
.end method

.method public j()Ljava/lang/String;
    .registers 3

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->h:[B

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->as()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->m:Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;

    iget-object v1, v1, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->magicuiVersionName:Ljava/lang/String;

    monitor-exit v0

    return-object v1

    :catchall_c
    move-exception v1

    monitor-exit v0
    :try_end_e
    .catchall {:try_start_3 .. :try_end_e} :catchall_c

    throw v1
.end method

.method public j(Ljava/lang/String;)V
    .registers 4

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->h:[B

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->as()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->m:Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;

    iput-object p1, v1, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->uuid:Ljava/lang/String;

    invoke-direct {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->a(Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;)V

    monitor-exit v0

    return-void

    :catchall_f
    move-exception p1

    monitor-exit v0
    :try_end_11
    .catchall {:try_start_3 .. :try_end_11} :catchall_f

    throw p1
.end method

.method public k()Ljava/lang/String;
    .registers 3

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->h:[B

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->as()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->m:Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;

    iget-object v1, v1, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->hosVersionName:Ljava/lang/String;

    monitor-exit v0

    return-object v1

    :catchall_c
    move-exception v1

    monitor-exit v0
    :try_end_e
    .catchall {:try_start_3 .. :try_end_e} :catchall_c

    throw v1
.end method

.method public k(Ljava/lang/String;)V
    .registers 4

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->h:[B

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->as()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->m:Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;

    iput-object p1, v1, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->countryCode:Ljava/lang/String;

    invoke-direct {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->a(Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;)V

    monitor-exit v0

    return-void

    :catchall_f
    move-exception p1

    monitor-exit v0
    :try_end_11
    .catchall {:try_start_3 .. :try_end_11} :catchall_f

    throw p1
.end method

.method public l()Landroid/util/Pair;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Landroid/util/Pair<",
            "Ljava/lang/String;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->h:[B

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->as()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->m:Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;

    iget-object v1, v1, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->oaid:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_25

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->m:Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;

    iget-object v1, v1, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->isLimitTracking:Ljava/lang/Boolean;

    if-eqz v1, :cond_25

    new-instance v1, Landroid/util/Pair;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->m:Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;

    iget-object v3, v2, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->oaid:Ljava/lang/String;

    iget-object v2, v2, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->isLimitTracking:Ljava/lang/Boolean;

    invoke-direct {v1, v3, v2}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    monitor-exit v0

    return-object v1

    :catchall_23
    move-exception v1

    goto :goto_28

    :cond_25
    const/4 v1, 0x0

    monitor-exit v0

    return-object v1

    :goto_28
    monitor-exit v0
    :try_end_29
    .catchall {:try_start_3 .. :try_end_29} :catchall_23

    throw v1
.end method

.method public l(Ljava/lang/String;)V
    .registers 4

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->h:[B

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->as()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->m:Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;

    iput-object p1, v1, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->sysIntegrity:Ljava/lang/String;

    invoke-direct {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->a(Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;)V

    monitor-exit v0

    return-void

    :catchall_f
    move-exception p1

    monitor-exit v0
    :try_end_11
    .catchall {:try_start_3 .. :try_end_11} :catchall_f

    throw p1
.end method

.method public m()Ljava/lang/String;
    .registers 3

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->h:[B

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->as()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->m:Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;

    iget-object v1, v1, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->deviceMark:Ljava/lang/String;

    monitor-exit v0

    return-object v1

    :catchall_c
    move-exception v1

    monitor-exit v0
    :try_end_e
    .catchall {:try_start_3 .. :try_end_e} :catchall_c

    throw v1
.end method

.method public m(Ljava/lang/String;)V
    .registers 4

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->h:[B

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->as()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->m:Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;

    iput-object p1, v1, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->wifiName:Ljava/lang/String;

    invoke-direct {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->a(Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;)V

    monitor-exit v0

    return-void

    :catchall_f
    move-exception p1

    monitor-exit v0
    :try_end_11
    .catchall {:try_start_3 .. :try_end_11} :catchall_f

    throw p1
.end method

.method public n()Ljava/lang/String;
    .registers 3

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->h:[B

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->as()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->m:Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;

    iget-object v1, v1, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->uuid:Ljava/lang/String;

    monitor-exit v0

    return-object v1

    :catchall_c
    move-exception v1

    monitor-exit v0
    :try_end_e
    .catchall {:try_start_3 .. :try_end_e} :catchall_c

    throw v1
.end method

.method public n(Ljava/lang/String;)V
    .registers 4

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->h:[B

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->as()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->m:Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;

    iput-object p1, v1, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->pdtName:Ljava/lang/String;

    invoke-direct {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->a(Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;)V

    monitor-exit v0

    return-void

    :catchall_f
    move-exception p1

    monitor-exit v0
    :try_end_11
    .catchall {:try_start_3 .. :try_end_11} :catchall_f

    throw p1
.end method

.method public o()Ljava/lang/String;
    .registers 3

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->h:[B

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->as()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->m:Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;

    iget-object v1, v1, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->countryCode:Ljava/lang/String;

    monitor-exit v0

    return-object v1

    :catchall_c
    move-exception v1

    monitor-exit v0
    :try_end_e
    .catchall {:try_start_3 .. :try_end_e} :catchall_c

    throw v1
.end method

.method public o(Ljava/lang/String;)V
    .registers 4

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->h:[B

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->as()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->m:Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;

    iput-object p1, v1, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->cpuModel:Ljava/lang/String;

    invoke-direct {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->a(Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;)V

    monitor-exit v0

    return-void

    :catchall_f
    move-exception p1

    monitor-exit v0
    :try_end_11
    .catchall {:try_start_3 .. :try_end_11} :catchall_f

    throw p1
.end method

.method public p()Ljava/lang/String;
    .registers 3

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->h:[B

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->as()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->m:Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;

    iget-object v1, v1, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->sysIntegrity:Ljava/lang/String;

    monitor-exit v0

    return-object v1

    :catchall_c
    move-exception v1

    monitor-exit v0
    :try_end_e
    .catchall {:try_start_3 .. :try_end_e} :catchall_c

    throw v1
.end method

.method public p(Ljava/lang/String;)V
    .registers 4

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->h:[B

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->as()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->m:Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;

    iput-object p1, v1, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->cpuCoreCnt:Ljava/lang/String;

    invoke-direct {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->a(Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;)V

    monitor-exit v0

    return-void

    :catchall_f
    move-exception p1

    monitor-exit v0
    :try_end_11
    .catchall {:try_start_3 .. :try_end_11} :catchall_f

    throw p1
.end method

.method public q()Ljava/lang/String;
    .registers 3

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->h:[B

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->as()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->m:Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;

    iget-object v1, v1, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->wifiName:Ljava/lang/String;

    monitor-exit v0

    return-object v1

    :catchall_c
    move-exception v1

    monitor-exit v0
    :try_end_e
    .catchall {:try_start_3 .. :try_end_e} :catchall_c

    throw v1
.end method

.method public q(Ljava/lang/String;)V
    .registers 4

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->h:[B

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->as()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->m:Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;

    iput-object p1, v1, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->cpuSpeed:Ljava/lang/String;

    invoke-direct {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->a(Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;)V

    monitor-exit v0

    return-void

    :catchall_f
    move-exception p1

    monitor-exit v0
    :try_end_11
    .catchall {:try_start_3 .. :try_end_11} :catchall_f

    throw p1
.end method

.method public r()Ljava/lang/String;
    .registers 3

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->h:[B

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->as()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->m:Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;

    iget-object v1, v1, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->pdtName:Ljava/lang/String;

    monitor-exit v0

    return-object v1

    :catchall_c
    move-exception v1

    monitor-exit v0
    :try_end_e
    .catchall {:try_start_3 .. :try_end_e} :catchall_c

    throw v1
.end method

.method public r(Ljava/lang/String;)V
    .registers 4

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->h:[B

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->as()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->m:Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;

    iput-object p1, v1, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->totalMem:Ljava/lang/String;

    invoke-direct {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->a(Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;)V

    monitor-exit v0

    return-void

    :catchall_f
    move-exception p1

    monitor-exit v0
    :try_end_11
    .catchall {:try_start_3 .. :try_end_11} :catchall_f

    throw p1
.end method

.method public s()Ljava/lang/String;
    .registers 3

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->h:[B

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->as()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->m:Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;

    iget-object v1, v1, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->cpuModel:Ljava/lang/String;

    monitor-exit v0

    return-object v1

    :catchall_c
    move-exception v1

    monitor-exit v0
    :try_end_e
    .catchall {:try_start_3 .. :try_end_e} :catchall_c

    throw v1
.end method

.method public s(Ljava/lang/String;)V
    .registers 4

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->h:[B

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->as()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->m:Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;

    iput-object p1, v1, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->totalSto:Ljava/lang/String;

    invoke-direct {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->a(Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;)V

    monitor-exit v0

    return-void

    :catchall_f
    move-exception p1

    monitor-exit v0
    :try_end_11
    .catchall {:try_start_3 .. :try_end_11} :catchall_f

    throw p1
.end method

.method public t()Ljava/lang/String;
    .registers 3

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->h:[B

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->as()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->m:Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;

    iget-object v1, v1, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->cpuCoreCnt:Ljava/lang/String;

    monitor-exit v0

    return-object v1

    :catchall_c
    move-exception v1

    monitor-exit v0
    :try_end_e
    .catchall {:try_start_3 .. :try_end_e} :catchall_c

    throw v1
.end method

.method public t(Ljava/lang/String;)V
    .registers 4

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->h:[B

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->as()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->m:Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;

    iput-object p1, v1, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->freeSto:Ljava/lang/String;

    invoke-direct {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->a(Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;)V

    monitor-exit v0

    return-void

    :catchall_f
    move-exception p1

    monitor-exit v0
    :try_end_11
    .catchall {:try_start_3 .. :try_end_11} :catchall_f

    throw p1
.end method

.method public u()Ljava/lang/String;
    .registers 3

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->h:[B

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->as()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->m:Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;

    iget-object v1, v1, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->cpuSpeed:Ljava/lang/String;

    monitor-exit v0

    return-object v1

    :catchall_c
    move-exception v1

    monitor-exit v0
    :try_end_e
    .catchall {:try_start_3 .. :try_end_e} :catchall_c

    throw v1
.end method

.method public u(Ljava/lang/String;)V
    .registers 4

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->h:[B

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->as()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->m:Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;

    iput-object p1, v1, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->vendor:Ljava/lang/String;

    invoke-direct {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->a(Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;)V

    monitor-exit v0

    return-void

    :catchall_f
    move-exception p1

    monitor-exit v0
    :try_end_11
    .catchall {:try_start_3 .. :try_end_11} :catchall_f

    throw p1
.end method

.method public v()Ljava/lang/String;
    .registers 3

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->h:[B

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->as()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->m:Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;

    iget-object v1, v1, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->totalMem:Ljava/lang/String;

    monitor-exit v0

    return-object v1

    :catchall_c
    move-exception v1

    monitor-exit v0
    :try_end_e
    .catchall {:try_start_3 .. :try_end_e} :catchall_c

    throw v1
.end method

.method public v(Ljava/lang/String;)V
    .registers 4

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->h:[B

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->as()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->m:Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;

    iput-object p1, v1, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->vendCountry:Ljava/lang/String;

    invoke-direct {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->a(Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;)V

    monitor-exit v0

    return-void

    :catchall_f
    move-exception p1

    monitor-exit v0
    :try_end_11
    .catchall {:try_start_3 .. :try_end_11} :catchall_f

    throw p1
.end method

.method public w()Ljava/lang/String;
    .registers 3

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->h:[B

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->as()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->m:Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;

    iget-object v1, v1, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->freeSto:Ljava/lang/String;

    monitor-exit v0

    return-object v1

    :catchall_c
    move-exception v1

    monitor-exit v0
    :try_end_e
    .catchall {:try_start_3 .. :try_end_e} :catchall_c

    throw v1
.end method

.method public w(Ljava/lang/String;)V
    .registers 4

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->h:[B

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->as()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->m:Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;

    iput-object p1, v1, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->gyro:Ljava/lang/String;

    invoke-direct {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->a(Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;)V

    monitor-exit v0

    return-void

    :catchall_f
    move-exception p1

    monitor-exit v0
    :try_end_11
    .catchall {:try_start_3 .. :try_end_11} :catchall_f

    throw p1
.end method

.method public x()Ljava/lang/String;
    .registers 3

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->h:[B

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->as()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->m:Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;

    iget-object v1, v1, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->totalSto:Ljava/lang/String;

    monitor-exit v0

    return-object v1

    :catchall_c
    move-exception v1

    monitor-exit v0
    :try_end_e
    .catchall {:try_start_3 .. :try_end_e} :catchall_c

    throw v1
.end method

.method public x(Ljava/lang/String;)V
    .registers 4

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->h:[B

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->as()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->m:Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;

    iput-object p1, v1, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->acceler:Ljava/lang/String;

    invoke-direct {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->a(Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;)V

    monitor-exit v0

    return-void

    :catchall_f
    move-exception p1

    monitor-exit v0
    :try_end_11
    .catchall {:try_start_3 .. :try_end_11} :catchall_f

    throw p1
.end method

.method public y()Ljava/lang/String;
    .registers 3

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->h:[B

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->as()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->m:Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;

    iget-object v1, v1, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->vendor:Ljava/lang/String;

    monitor-exit v0

    return-object v1

    :catchall_c
    move-exception v1

    monitor-exit v0
    :try_end_e
    .catchall {:try_start_3 .. :try_end_e} :catchall_c

    throw v1
.end method

.method public y(Ljava/lang/String;)V
    .registers 4

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->h:[B

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->as()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->m:Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;

    iput-object p1, v1, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->magnet:Ljava/lang/String;

    invoke-direct {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->a(Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;)V

    monitor-exit v0

    return-void

    :catchall_f
    move-exception p1

    monitor-exit v0
    :try_end_11
    .catchall {:try_start_3 .. :try_end_11} :catchall_f

    throw p1
.end method

.method public z()Ljava/lang/String;
    .registers 3

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->h:[B

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->as()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->m:Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;

    iget-object v1, v1, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->vendCountry:Ljava/lang/String;

    monitor-exit v0

    return-object v1

    :catchall_c
    move-exception v1

    monitor-exit v0
    :try_end_e
    .catchall {:try_start_3 .. :try_end_e} :catchall_c

    throw v1
.end method

.method public z(Ljava/lang/String;)V
    .registers 4

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->h:[B

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->as()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->m:Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;

    iput-object p1, v1, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->baro:Ljava/lang/String;

    invoke-direct {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->a(Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;)V

    monitor-exit v0

    return-void

    :catchall_f
    move-exception p1

    monitor-exit v0
    :try_end_11
    .catchall {:try_start_3 .. :try_end_11} :catchall_f

    throw p1
.end method

###### Class com.huawei.openalliance.ad.ppskit.utils.cp.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.utils.cp$1)
.class Lcom/huawei/openalliance/ad/ppskit/utils/cp$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Landroid/content/SharedPreferences$Editor;

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/utils/cp$b;

.field final synthetic c:Lcom/huawei/openalliance/ad/ppskit/utils/cp;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/utils/cp;Landroid/content/SharedPreferences$Editor;Lcom/huawei/openalliance/ad/ppskit/utils/cp$b;)V
    .registers 4

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp$1;->c:Lcom/huawei/openalliance/ad/ppskit/utils/cp;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp$1;->a:Landroid/content/SharedPreferences$Editor;

    iput-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp$1;->b:Lcom/huawei/openalliance/ad/ppskit/utils/cp$b;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp$1;->a:Landroid/content/SharedPreferences$Editor;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp$1;->c:Lcom/huawei/openalliance/ad/ppskit/utils/cp;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->a(Lcom/huawei/openalliance/ad/ppskit/utils/cp;)Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp$1;->b:Lcom/huawei/openalliance/ad/ppskit/utils/cp$b;

    invoke-static {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/utils/bq;->b(Landroid/content/Context;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "cache_data"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp$1;->a:Landroid/content/SharedPreferences$Editor;

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.utils.cp.a (com.huawei.openalliance.ad.ppskit.utils.cp$a)
.class public final Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;
.super Lcom/huawei/openalliance/ad/ppskit/utils/cp$b;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field a:Ljava/lang/Integer;

.field aVideoCodec:Ljava/util/List;
    .annotation build Lcom/huawei/openalliance/ad/ppskit/annotations/OuterVisible;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field acceler:Ljava/lang/String;
    .annotation build Lcom/huawei/openalliance/ad/ppskit/annotations/OuterVisible;
    .end annotation
.end field

.field agCountryCode:Ljava/lang/String;
    .annotation build Lcom/huawei/openalliance/ad/ppskit/annotations/OuterVisible;
    .end annotation
.end field

.field agVersion:Ljava/lang/String;
    .annotation build Lcom/huawei/openalliance/ad/ppskit/annotations/OuterVisible;
    .end annotation
.end field

.field arEngineVersion:Ljava/lang/String;
    .annotation build Lcom/huawei/openalliance/ad/ppskit/annotations/OuterVisible;
    .end annotation
.end field

.field b:Ljava/lang/String;

.field baro:Ljava/lang/String;
    .annotation build Lcom/huawei/openalliance/ad/ppskit/annotations/OuterVisible;
    .end annotation
.end field

.field baseLocationSwitch:Ljava/lang/Boolean;
    .annotation build Lcom/huawei/openalliance/ad/ppskit/annotations/OuterVisible;
    .end annotation
.end field

.field battery:Ljava/lang/String;
    .annotation build Lcom/huawei/openalliance/ad/ppskit/annotations/OuterVisible;
    .end annotation
.end field

.field charging:Ljava/lang/String;
    .annotation build Lcom/huawei/openalliance/ad/ppskit/annotations/OuterVisible;
    .end annotation
.end field

.field countryCode:Ljava/lang/String;
    .annotation build Lcom/huawei/openalliance/ad/ppskit/annotations/OuterVisible;
    .end annotation
.end field

.field cpuCoreCnt:Ljava/lang/String;
    .annotation build Lcom/huawei/openalliance/ad/ppskit/annotations/OuterVisible;
    .end annotation
.end field

.field cpuModel:Ljava/lang/String;
    .annotation build Lcom/huawei/openalliance/ad/ppskit/annotations/OuterVisible;
    .end annotation
.end field

.field cpuSpeed:Ljava/lang/String;
    .annotation build Lcom/huawei/openalliance/ad/ppskit/annotations/OuterVisible;
    .end annotation
.end field

.field deviceMark:Ljava/lang/String;
    .annotation build Lcom/huawei/openalliance/ad/ppskit/annotations/OuterVisible;
    .end annotation
.end field

.field emuiVersionName:Ljava/lang/String;
    .annotation build Lcom/huawei/openalliance/ad/ppskit/annotations/OuterVisible;
    .end annotation
.end field

.field freeSto:Ljava/lang/String;
    .annotation build Lcom/huawei/openalliance/ad/ppskit/annotations/OuterVisible;
    .end annotation
.end field

.field gaid:Ljava/lang/String;
    .annotation build Lcom/huawei/openalliance/ad/ppskit/annotations/OuterVisible;
    .end annotation
.end field

.field gaidLimit:Ljava/lang/Boolean;
    .annotation build Lcom/huawei/openalliance/ad/ppskit/annotations/OuterVisible;
    .end annotation
.end field

.field grpIdCode:Ljava/lang/Integer;
    .annotation build Lcom/huawei/openalliance/ad/ppskit/annotations/OuterVisible;
    .end annotation
.end field

.field gyro:Ljava/lang/String;
    .annotation build Lcom/huawei/openalliance/ad/ppskit/annotations/OuterVisible;
    .end annotation
.end field

.field hasAccAndRotate:Ljava/lang/Boolean;
    .annotation build Lcom/huawei/openalliance/ad/ppskit/annotations/OuterVisible;
    .end annotation
.end field

.field hmsVersion:Ljava/lang/String;
    .annotation build Lcom/huawei/openalliance/ad/ppskit/annotations/OuterVisible;
    .end annotation
.end field

.field hosVersionName:Ljava/lang/String;
    .annotation build Lcom/huawei/openalliance/ad/ppskit/annotations/OuterVisible;
    .end annotation
.end field

.field hsfVersion:Ljava/lang/String;
    .annotation build Lcom/huawei/openalliance/ad/ppskit/annotations/OuterVisible;
    .end annotation
.end field

.field insAppTypes:Ljava/lang/String;
    .annotation build Lcom/huawei/openalliance/ad/ppskit/annotations/OuterVisible;
    .end annotation
.end field

.field isDebug:Ljava/lang/Boolean;
    .annotation build Lcom/huawei/openalliance/ad/ppskit/annotations/OuterVisible;
    .end annotation
.end field

.field isEmulator:Ljava/lang/Boolean;
    .annotation build Lcom/huawei/openalliance/ad/ppskit/annotations/OuterVisible;
    .end annotation
.end field

.field isHonorPhone:Ljava/lang/String;
    .annotation build Lcom/huawei/openalliance/ad/ppskit/annotations/OuterVisible;
    .end annotation
.end field

.field isHuaweiPhone:Ljava/lang/String;
    .annotation build Lcom/huawei/openalliance/ad/ppskit/annotations/OuterVisible;
    .end annotation
.end field

.field isLimitTracking:Ljava/lang/Boolean;
    .annotation build Lcom/huawei/openalliance/ad/ppskit/annotations/OuterVisible;
    .end annotation
.end field

.field isProxy:Ljava/lang/Boolean;
    .annotation build Lcom/huawei/openalliance/ad/ppskit/annotations/OuterVisible;
    .end annotation
.end field

.field isTv:Ljava/lang/Boolean;
    .annotation build Lcom/huawei/openalliance/ad/ppskit/annotations/OuterVisible;
    .end annotation
.end field

.field magicuiVersionName:Ljava/lang/String;
    .annotation build Lcom/huawei/openalliance/ad/ppskit/annotations/OuterVisible;
    .end annotation
.end field

.field magnet:Ljava/lang/String;
    .annotation build Lcom/huawei/openalliance/ad/ppskit/annotations/OuterVisible;
    .end annotation
.end field

.field memorySize:Ljava/lang/String;
    .annotation build Lcom/huawei/openalliance/ad/ppskit/annotations/OuterVisible;
    .end annotation
.end field

.field oaid:Ljava/lang/String;
    .annotation build Lcom/huawei/openalliance/ad/ppskit/annotations/OuterVisible;
    .end annotation
.end field

.field pdtName:Ljava/lang/String;
    .annotation build Lcom/huawei/openalliance/ad/ppskit/annotations/OuterVisible;
    .end annotation
.end field

.field routerCountry:Ljava/lang/String;
    .annotation build Lcom/huawei/openalliance/ad/ppskit/annotations/OuterVisible;
    .end annotation
.end field

.field storageSize:Ljava/lang/String;
    .annotation build Lcom/huawei/openalliance/ad/ppskit/annotations/OuterVisible;
    .end annotation
.end field

.field sysIntegrity:Ljava/lang/String;
    .annotation build Lcom/huawei/openalliance/ad/ppskit/annotations/OuterVisible;
    .end annotation
.end field

.field totalMem:Ljava/lang/String;
    .annotation build Lcom/huawei/openalliance/ad/ppskit/annotations/OuterVisible;
    .end annotation
.end field

.field totalSto:Ljava/lang/String;
    .annotation build Lcom/huawei/openalliance/ad/ppskit/annotations/OuterVisible;
    .end annotation
.end field

.field type:Ljava/lang/Integer;
    .annotation build Lcom/huawei/openalliance/ad/ppskit/annotations/OuterVisible;
    .end annotation
.end field

.field usb:Ljava/lang/Boolean;
    .annotation build Lcom/huawei/openalliance/ad/ppskit/annotations/OuterVisible;
    .end annotation
.end field

.field useragent:Ljava/lang/String;
    .annotation build Lcom/huawei/openalliance/ad/ppskit/annotations/OuterVisible;
    .end annotation
.end field

.field uuid:Ljava/lang/String;
    .annotation build Lcom/huawei/openalliance/ad/ppskit/annotations/OuterVisible;
    .end annotation
.end field

.field vendCountry:Ljava/lang/String;
    .annotation build Lcom/huawei/openalliance/ad/ppskit/annotations/OuterVisible;
    .end annotation
.end field

.field vendor:Ljava/lang/String;
    .annotation build Lcom/huawei/openalliance/ad/ppskit/annotations/OuterVisible;
    .end annotation
.end field

.field wifiName:Ljava/lang/String;
    .annotation build Lcom/huawei/openalliance/ad/ppskit/annotations/OuterVisible;
    .end annotation
.end field

.field xrKitAppVersion:Ljava/lang/String;
    .annotation build Lcom/huawei/openalliance/ad/ppskit/annotations/OuterVisible;
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .registers 2
    .annotation build Lcom/huawei/openalliance/ad/ppskit/annotations/OuterVisible;
    .end annotation

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp$b;-><init>(Lcom/huawei/openalliance/ad/ppskit/utils/cp$1;)V

    return-void
.end method


# virtual methods
.method public a()Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;
    .registers 3

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;

    invoke-direct {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;-><init>()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->useragent:Ljava/lang/String;

    iput-object v1, v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->useragent:Ljava/lang/String;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->isHuaweiPhone:Ljava/lang/String;

    iput-object v1, v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->isHuaweiPhone:Ljava/lang/String;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->isHonorPhone:Ljava/lang/String;

    iput-object v1, v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->isHonorPhone:Ljava/lang/String;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->hsfVersion:Ljava/lang/String;

    iput-object v1, v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->hsfVersion:Ljava/lang/String;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->emuiVersionName:Ljava/lang/String;

    iput-object v1, v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->emuiVersionName:Ljava/lang/String;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->magicuiVersionName:Ljava/lang/String;

    iput-object v1, v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->magicuiVersionName:Ljava/lang/String;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->hosVersionName:Ljava/lang/String;

    iput-object v1, v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->hosVersionName:Ljava/lang/String;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->hmsVersion:Ljava/lang/String;

    iput-object v1, v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->hmsVersion:Ljava/lang/String;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->countryCode:Ljava/lang/String;

    iput-object v1, v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->countryCode:Ljava/lang/String;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->agVersion:Ljava/lang/String;

    iput-object v1, v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->agVersion:Ljava/lang/String;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->agCountryCode:Ljava/lang/String;

    iput-object v1, v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->agCountryCode:Ljava/lang/String;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->sysIntegrity:Ljava/lang/String;

    iput-object v1, v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->sysIntegrity:Ljava/lang/String;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->oaid:Ljava/lang/String;

    iput-object v1, v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->oaid:Ljava/lang/String;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->isLimitTracking:Ljava/lang/Boolean;

    iput-object v1, v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->isLimitTracking:Ljava/lang/Boolean;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->deviceMark:Ljava/lang/String;

    iput-object v1, v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->deviceMark:Ljava/lang/String;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->wifiName:Ljava/lang/String;

    iput-object v1, v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->wifiName:Ljava/lang/String;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->pdtName:Ljava/lang/String;

    iput-object v1, v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->pdtName:Ljava/lang/String;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->cpuModel:Ljava/lang/String;

    iput-object v1, v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->cpuModel:Ljava/lang/String;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->cpuCoreCnt:Ljava/lang/String;

    iput-object v1, v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->cpuCoreCnt:Ljava/lang/String;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->cpuSpeed:Ljava/lang/String;

    iput-object v1, v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->cpuSpeed:Ljava/lang/String;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->totalMem:Ljava/lang/String;

    iput-object v1, v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->totalMem:Ljava/lang/String;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->totalSto:Ljava/lang/String;

    iput-object v1, v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->totalSto:Ljava/lang/String;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->freeSto:Ljava/lang/String;

    iput-object v1, v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->freeSto:Ljava/lang/String;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->vendor:Ljava/lang/String;

    iput-object v1, v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->vendor:Ljava/lang/String;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->vendCountry:Ljava/lang/String;

    iput-object v1, v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->vendCountry:Ljava/lang/String;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->routerCountry:Ljava/lang/String;

    iput-object v1, v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->routerCountry:Ljava/lang/String;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->gyro:Ljava/lang/String;

    iput-object v1, v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->gyro:Ljava/lang/String;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->acceler:Ljava/lang/String;

    iput-object v1, v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->acceler:Ljava/lang/String;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->magnet:Ljava/lang/String;

    iput-object v1, v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->magnet:Ljava/lang/String;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->baro:Ljava/lang/String;

    iput-object v1, v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->baro:Ljava/lang/String;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->battery:Ljava/lang/String;

    iput-object v1, v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->battery:Ljava/lang/String;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->charging:Ljava/lang/String;

    iput-object v1, v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->charging:Ljava/lang/String;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->baseLocationSwitch:Ljava/lang/Boolean;

    iput-object v1, v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->baseLocationSwitch:Ljava/lang/Boolean;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->arEngineVersion:Ljava/lang/String;

    iput-object v1, v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->arEngineVersion:Ljava/lang/String;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->xrKitAppVersion:Ljava/lang/String;

    iput-object v1, v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->xrKitAppVersion:Ljava/lang/String;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->a:Ljava/lang/Integer;

    iput-object v1, v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->a:Ljava/lang/Integer;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->b:Ljava/lang/String;

    iput-object v1, v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->b:Ljava/lang/String;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->isTv:Ljava/lang/Boolean;

    iput-object v1, v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->isTv:Ljava/lang/Boolean;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->type:Ljava/lang/Integer;

    iput-object v1, v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->type:Ljava/lang/Integer;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->gaid:Ljava/lang/String;

    iput-object v1, v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->gaid:Ljava/lang/String;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->gaidLimit:Ljava/lang/Boolean;

    iput-object v1, v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->gaidLimit:Ljava/lang/Boolean;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->hasAccAndRotate:Ljava/lang/Boolean;

    iput-object v1, v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->hasAccAndRotate:Ljava/lang/Boolean;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->aVideoCodec:Ljava/util/List;

    iput-object v1, v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->aVideoCodec:Ljava/util/List;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->isProxy:Ljava/lang/Boolean;

    iput-object v1, v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->isProxy:Ljava/lang/Boolean;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->isDebug:Ljava/lang/Boolean;

    iput-object v1, v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->isDebug:Ljava/lang/Boolean;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->usb:Ljava/lang/Boolean;

    iput-object v1, v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->usb:Ljava/lang/Boolean;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->isEmulator:Ljava/lang/Boolean;

    iput-object v1, v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->isEmulator:Ljava/lang/Boolean;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->grpIdCode:Ljava/lang/Integer;

    iput-object v1, v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->grpIdCode:Ljava/lang/Integer;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->insAppTypes:Ljava/lang/String;

    iput-object v1, v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->insAppTypes:Ljava/lang/String;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->storageSize:Ljava/lang/String;

    iput-object v1, v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->storageSize:Ljava/lang/String;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->memorySize:Ljava/lang/String;

    iput-object v1, v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->memorySize:Ljava/lang/String;

    return-object v0
.end method

.method public synthetic b()Lcom/huawei/openalliance/ad/ppskit/utils/cp$b;
    .registers 2

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->a()Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;

    move-result-object v0

    return-object v0
.end method

.method public synthetic clone()Ljava/lang/Object;
    .registers 2

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;->a()Lcom/huawei/openalliance/ad/ppskit/utils/cp$a;

    move-result-object v0

    return-object v0
.end method

###### Class com.huawei.openalliance.ad.ppskit.utils.cp.b (com.huawei.openalliance.ad.ppskit.utils.cp$b)
.class Lcom/huawei/openalliance/ad/ppskit/utils/cp$b;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Cloneable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "b"
.end annotation


# direct methods
.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lcom/huawei/openalliance/ad/ppskit/utils/cp$1;)V
    .registers 2

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp$b;-><init>()V

    return-void
.end method


# virtual methods
.method public b()Lcom/huawei/openalliance/ad/ppskit/utils/cp$b;
    .registers 2

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp$b;

    invoke-direct {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp$b;-><init>()V

    return-object v0
.end method

.method public synthetic clone()Ljava/lang/Object;
    .registers 2

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp$b;->b()Lcom/huawei/openalliance/ad/ppskit/utils/cp$b;

    move-result-object v0

    return-object v0
.end method

###### Class com.huawei.openalliance.ad.ppskit.utils.cp.c (com.huawei.openalliance.ad.ppskit.utils.cp$c)
.class public final Lcom/huawei/openalliance/ad/ppskit/utils/cp$c;
.super Lcom/huawei/openalliance/ad/ppskit/utils/cp$b;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "c"
.end annotation


# instance fields
.field brand:Ljava/lang/String;
    .annotation build Lcom/huawei/openalliance/ad/ppskit/annotations/OuterVisible;
    .end annotation
.end field

.field freeSdcard:Ljava/lang/String;
    .annotation build Lcom/huawei/openalliance/ad/ppskit/annotations/OuterVisible;
    .end annotation
.end field

.field isChildMode:Ljava/lang/Boolean;
    .annotation build Lcom/huawei/openalliance/ad/ppskit/annotations/OuterVisible;
    .end annotation
.end field

.field isHonor6UpPhone:Ljava/lang/String;
    .annotation build Lcom/huawei/openalliance/ad/ppskit/annotations/OuterVisible;
    .end annotation
.end field

.field isHuaweiPhoneNew:Ljava/lang/String;
    .annotation build Lcom/huawei/openalliance/ad/ppskit/annotations/OuterVisible;
    .end annotation
.end field

.field isWelinkUser:Ljava/lang/Boolean;
    .annotation build Lcom/huawei/openalliance/ad/ppskit/annotations/OuterVisible;
    .end annotation
.end field

.field maker:Ljava/lang/String;
    .annotation build Lcom/huawei/openalliance/ad/ppskit/annotations/OuterVisible;
    .end annotation
.end field

.field model:Ljava/lang/String;
    .annotation build Lcom/huawei/openalliance/ad/ppskit/annotations/OuterVisible;
    .end annotation
.end field

.field sdkType:Ljava/lang/Integer;
    .annotation build Lcom/huawei/openalliance/ad/ppskit/annotations/OuterVisible;
    .end annotation
.end field

.field wifiLevel:Ljava/lang/String;
    .annotation build Lcom/huawei/openalliance/ad/ppskit/annotations/OuterVisible;
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .registers 2
    .annotation build Lcom/huawei/openalliance/ad/ppskit/annotations/OuterVisible;
    .end annotation

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp$b;-><init>(Lcom/huawei/openalliance/ad/ppskit/utils/cp$1;)V

    return-void
.end method


# virtual methods
.method public a()Lcom/huawei/openalliance/ad/ppskit/utils/cp$c;
    .registers 3

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp$c;

    invoke-direct {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp$c;-><init>()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp$c;->isHuaweiPhoneNew:Ljava/lang/String;

    iput-object v1, v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp$c;->isHuaweiPhoneNew:Ljava/lang/String;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp$c;->isHonor6UpPhone:Ljava/lang/String;

    iput-object v1, v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp$c;->isHonor6UpPhone:Ljava/lang/String;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp$c;->sdkType:Ljava/lang/Integer;

    iput-object v1, v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp$c;->sdkType:Ljava/lang/Integer;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp$c;->brand:Ljava/lang/String;

    iput-object v1, v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp$c;->brand:Ljava/lang/String;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp$c;->maker:Ljava/lang/String;

    iput-object v1, v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp$c;->maker:Ljava/lang/String;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp$c;->model:Ljava/lang/String;

    iput-object v1, v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp$c;->model:Ljava/lang/String;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp$c;->wifiLevel:Ljava/lang/String;

    iput-object v1, v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp$c;->wifiLevel:Ljava/lang/String;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp$c;->freeSdcard:Ljava/lang/String;

    iput-object v1, v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp$c;->freeSdcard:Ljava/lang/String;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp$c;->isWelinkUser:Ljava/lang/Boolean;

    iput-object v1, v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp$c;->isWelinkUser:Ljava/lang/Boolean;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp$c;->isChildMode:Ljava/lang/Boolean;

    iput-object v1, v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp$c;->isChildMode:Ljava/lang/Boolean;

    return-object v0
.end method

.method public synthetic b()Lcom/huawei/openalliance/ad/ppskit/utils/cp$b;
    .registers 2

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp$c;->a()Lcom/huawei/openalliance/ad/ppskit/utils/cp$c;

    move-result-object v0

    return-object v0
.end method

.method public synthetic clone()Ljava/lang/Object;
    .registers 2

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp$c;->a()Lcom/huawei/openalliance/ad/ppskit/utils/cp$c;

    move-result-object v0

    return-object v0
.end method

###### Class com.huawei.openalliance.ad.ppskit.utils.cp.d (com.huawei.openalliance.ad.ppskit.utils.cp$d)
.class public final Lcom/huawei/openalliance/ad/ppskit/utils/cp$d;
.super Lcom/huawei/openalliance/ad/ppskit/utils/cp$b;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "d"
.end annotation


# instance fields
.field androidTag:Ljava/lang/String;
    .annotation runtime Lcom/huawei/openalliance/ad/ppskit/annotations/SecretField;
    .end annotation
.end field

.field deviceTag:Ljava/lang/String;
    .annotation runtime Lcom/huawei/openalliance/ad/ppskit/annotations/SecretField;
    .end annotation
.end field

.field groupId:Ljava/lang/String;
    .annotation runtime Lcom/huawei/openalliance/ad/ppskit/annotations/SecretField;
    .end annotation
.end field

.field hiadUTag:Ljava/lang/String;
    .annotation runtime Lcom/huawei/openalliance/ad/ppskit/annotations/SecretField;
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .registers 2
    .annotation build Lcom/huawei/openalliance/ad/ppskit/annotations/OuterVisible;
    .end annotation

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp$b;-><init>(Lcom/huawei/openalliance/ad/ppskit/utils/cp$1;)V

    return-void
.end method


# virtual methods
.method public a()Lcom/huawei/openalliance/ad/ppskit/utils/cp$d;
    .registers 3

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp$d;

    invoke-direct {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp$d;-><init>()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp$d;->deviceTag:Ljava/lang/String;

    iput-object v1, v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp$d;->deviceTag:Ljava/lang/String;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp$d;->androidTag:Ljava/lang/String;

    iput-object v1, v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp$d;->androidTag:Ljava/lang/String;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp$d;->groupId:Ljava/lang/String;

    iput-object v1, v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp$d;->groupId:Ljava/lang/String;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp$d;->hiadUTag:Ljava/lang/String;

    iput-object v1, v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp$d;->hiadUTag:Ljava/lang/String;

    return-object v0
.end method

.method public synthetic b()Lcom/huawei/openalliance/ad/ppskit/utils/cp$b;
    .registers 2

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp$d;->a()Lcom/huawei/openalliance/ad/ppskit/utils/cp$d;

    move-result-object v0

    return-object v0
.end method

.method public synthetic clone()Ljava/lang/Object;
    .registers 2

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp$d;->a()Lcom/huawei/openalliance/ad/ppskit/utils/cp$d;

    move-result-object v0

    return-object v0
.end method

###### Class com.huawei.openalliance.ad.ppskit.utils.cp.e (com.huawei.openalliance.ad.ppskit.utils.cp$e)
.class public final Lcom/huawei/openalliance/ad/ppskit/utils/cp$e;
.super Lcom/huawei/openalliance/ad/ppskit/utils/cp$b;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "e"
.end annotation


# instance fields
.field tag:Ljava/lang/String;
    .annotation build Lcom/huawei/openalliance/ad/ppskit/annotations/OuterVisible;
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .registers 2
    .annotation build Lcom/huawei/openalliance/ad/ppskit/annotations/OuterVisible;
    .end annotation

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp$b;-><init>(Lcom/huawei/openalliance/ad/ppskit/utils/cp$1;)V

    return-void
.end method


# virtual methods
.method public b()Lcom/huawei/openalliance/ad/ppskit/utils/cp$b;
    .registers 3

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp$e;

    invoke-direct {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp$e;-><init>()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cp$e;->tag:Ljava/lang/String;

    iput-object v1, v0, Lcom/huawei/openalliance/ad/ppskit/utils/cp$e;->tag:Ljava/lang/String;

    return-object v0
.end method

.method public synthetic clone()Ljava/lang/Object;
    .registers 2

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp$e;->b()Lcom/huawei/openalliance/ad/ppskit/utils/cp$b;

    move-result-object v0

    return-object v0
.end method
