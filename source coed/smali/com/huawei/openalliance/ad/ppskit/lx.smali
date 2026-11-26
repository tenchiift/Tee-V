###### Class com.huawei.openalliance.ad.ppskit.lx (com.huawei.openalliance.ad.ppskit.lx)
.class public Lcom/huawei/openalliance/ad/ppskit/lx;
.super Ljava/lang/Object;


# static fields
.field private static volatile a:Lcom/huawei/openalliance/ad/ppskit/lx; = null

.field private static final b:[B

.field private static c:Z = false

.field private static final d:Ljava/lang/String; = "com.huawei.hms.support.log.KitLog"


# instance fields
.field private e:Lcom/huawei/hms/support/log/KitLog;

.field private f:Z

.field private g:I


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/4 v0, 0x0

    new-array v0, v0, [B

    sput-object v0, Lcom/huawei/openalliance/ad/ppskit/lx;->b:[B

    return-void
.end method

.method private constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/lx;->f:Z

    const/4 v0, 0x4

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/lx;->g:I

    const-string v0, "com.huawei.hms.support.log.KitLog"

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/cs;->c(Ljava/lang/String;)Z

    move-result v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/lx;->a(Z)V

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lx;->b()Z

    move-result v0

    if-eqz v0, :cond_1f

    new-instance v0, Lcom/huawei/hms/support/log/KitLog;

    invoke-direct {v0}, Lcom/huawei/hms/support/log/KitLog;-><init>()V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/lx;->e:Lcom/huawei/hms/support/log/KitLog;

    :cond_1f
    return-void
.end method

.method public static a()Lcom/huawei/openalliance/ad/ppskit/lx;
    .registers 2

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/lx;->a:Lcom/huawei/openalliance/ad/ppskit/lx;

    if-nez v0, :cond_19

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/lx;->b:[B

    monitor-enter v0

    :try_start_7
    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/lx;->a:Lcom/huawei/openalliance/ad/ppskit/lx;

    if-nez v1, :cond_15

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/lx;

    invoke-direct {v1}, Lcom/huawei/openalliance/ad/ppskit/lx;-><init>()V

    sput-object v1, Lcom/huawei/openalliance/ad/ppskit/lx;->a:Lcom/huawei/openalliance/ad/ppskit/lx;

    goto :goto_15

    :catchall_13
    move-exception v1

    goto :goto_17

    :cond_15
    :goto_15
    monitor-exit v0

    goto :goto_19

    :goto_17
    monitor-exit v0
    :try_end_18
    .catchall {:try_start_7 .. :try_end_18} :catchall_13

    throw v1

    :cond_19
    :goto_19
    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/lx;->a:Lcom/huawei/openalliance/ad/ppskit/lx;

    return-object v0
.end method

.method private static a(Z)V
    .registers 1

    sput-boolean p0, Lcom/huawei/openalliance/ad/ppskit/lx;->c:Z

    return-void
.end method

.method private static b()Z
    .registers 1

    sget-boolean v0, Lcom/huawei/openalliance/ad/ppskit/lx;->c:Z

    return v0
.end method


# virtual methods
.method public a(Landroid/content/Context;ILjava/lang/String;)V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/lx;->e:Lcom/huawei/hms/support/log/KitLog;

    if-eqz v0, :cond_b

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {v0, p1, p2, p3}, Lcom/huawei/hms/support/log/KitLog;->init(Landroid/content/Context;ILjava/lang/String;)V

    :cond_b
    iput p2, p0, Lcom/huawei/openalliance/ad/ppskit/lx;->g:I

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/lx;->f:Z

    return-void
.end method

.method public a(Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/lx;->e:Lcom/huawei/hms/support/log/KitLog;

    if-eqz v0, :cond_7

    invoke-virtual {v0, p1, p2}, Lcom/huawei/hms/support/log/KitLog;->i(Ljava/lang/String;Ljava/lang/String;)V

    :cond_7
    return-void
.end method

.method public varargs a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/lx;->e:Lcom/huawei/hms/support/log/KitLog;

    if-eqz v0, :cond_d

    sget-object v0, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    invoke-static {v0, p2, p3}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/lx;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_d
    return-void
.end method

.method public a(I)Z
    .registers 3

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/lx;->f:Z

    if-eqz v0, :cond_a

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/lx;->g:I

    if-lt p1, v0, :cond_a

    const/4 p1, 0x1

    return p1

    :cond_a
    const/4 p1, 0x0

    return p1
.end method

.method public b(Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/lx;->e:Lcom/huawei/hms/support/log/KitLog;

    if-eqz v0, :cond_7

    invoke-virtual {v0, p1, p2}, Lcom/huawei/hms/support/log/KitLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_7
    return-void
.end method

.method public varargs b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/lx;->e:Lcom/huawei/hms/support/log/KitLog;

    if-eqz v0, :cond_d

    sget-object v0, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    invoke-static {v0, p2, p3}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/lx;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_d
    return-void
.end method

.method public c(Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/lx;->e:Lcom/huawei/hms/support/log/KitLog;

    if-eqz v0, :cond_7

    invoke-virtual {v0, p1, p2}, Lcom/huawei/hms/support/log/KitLog;->w(Ljava/lang/String;Ljava/lang/String;)V

    :cond_7
    return-void
.end method

.method public varargs c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/lx;->e:Lcom/huawei/hms/support/log/KitLog;

    if-eqz v0, :cond_d

    sget-object v0, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    invoke-static {v0, p2, p3}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/lx;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_d
    return-void
.end method

.method public d(Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/lx;->e:Lcom/huawei/hms/support/log/KitLog;

    if-eqz v0, :cond_7

    invoke-virtual {v0, p1, p2}, Lcom/huawei/hms/support/log/KitLog;->e(Ljava/lang/String;Ljava/lang/String;)V

    :cond_7
    return-void
.end method

.method public varargs d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/lx;->e:Lcom/huawei/hms/support/log/KitLog;

    if-eqz v0, :cond_d

    sget-object v0, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    invoke-static {v0, p2, p3}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/lx;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_d
    return-void
.end method
