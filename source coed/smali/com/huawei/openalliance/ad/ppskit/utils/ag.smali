###### Class com.huawei.openalliance.ad.ppskit.utils.ag (com.huawei.openalliance.ad.ppskit.utils.ag)
.class public Lcom/huawei/openalliance/ad/ppskit/utils/ag;
.super Ljava/lang/Object;


# static fields
.field private static final a:Ljava/lang/String; = "DeviceTypeUtil"

.field private static final b:Ljava/lang/String; = "com.huawei.software.features.handset"

.field private static final c:Ljava/lang/String; = "com.huawei.software.features.pad"

.field private static final d:Ljava/lang/String; = "com.huawei.software.features.tv"

.field private static final e:Ljava/lang/String; = "com.huawei.software.features.mobiletv"

.field private static final f:Ljava/lang/String; = "com.huawei.software.features.watch"

.field private static final g:Ljava/lang/String; = "com.huawei.software.features.kidwatch"

.field private static final h:Ljava/lang/String; = "com.hihonor.software.features.handset"

.field private static final i:Ljava/lang/String; = "com.hihonor.software.features.pad"

.field private static final j:Ljava/lang/String; = "com.hihonor.software.features.tv"

.field private static final k:Ljava/lang/String; = "com.hihonor.software.features.mobiletv"

.field private static final l:Ljava/lang/String; = "com.hihonor.software.features.watch"

.field private static final m:Ljava/lang/String; = "com.hihonor.software.features.kidwatch"

.field private static final n:Ljava/lang/String; = "default"

.field private static final o:Ljava/lang/String; = "tablet"

.field private static final p:Ljava/lang/String; = "tv"

.field private static q:Lcom/huawei/openalliance/ad/ppskit/utils/ag;

.field private static final r:[B


# instance fields
.field private s:Landroid/content/Context;

.field private t:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/4 v0, 0x0

    new-array v0, v0, [B

    sput-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/ag;->r:[B

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "0"

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/ag;->t:Ljava/lang/String;

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/ag;->s:Landroid/content/Context;

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/ag;->d()V

    return-void
.end method

.method public static a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/utils/ag;
    .registers 1

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/ag;->b(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/utils/ag;

    move-result-object p0

    return-object p0
.end method

.method private static b(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/utils/ag;
    .registers 3

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/ag;->r:[B

    monitor-enter v0

    :try_start_3
    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/utils/ag;->q:Lcom/huawei/openalliance/ad/ppskit/utils/ag;

    if-nez v1, :cond_11

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/utils/ag;

    invoke-direct {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/utils/ag;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/huawei/openalliance/ad/ppskit/utils/ag;->q:Lcom/huawei/openalliance/ad/ppskit/utils/ag;

    goto :goto_11

    :catchall_f
    move-exception p0

    goto :goto_15

    :cond_11
    :goto_11
    sget-object p0, Lcom/huawei/openalliance/ad/ppskit/utils/ag;->q:Lcom/huawei/openalliance/ad/ppskit/utils/ag;

    monitor-exit v0

    return-object p0

    :goto_15
    monitor-exit v0
    :try_end_16
    .catchall {:try_start_3 .. :try_end_16} :catchall_f

    throw p0
.end method

.method private d()V
    .registers 9

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/ag;->s:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    const-string v1, "DeviceTypeUtil"

    if-nez v0, :cond_10

    const-string v0, "packageManager is null."

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_10
    :try_start_10
    invoke-virtual {v0}, Landroid/content/pm/PackageManager;->getSystemAvailableFeatures()[Landroid/content/pm/FeatureInfo;

    move-result-object v0

    new-instance v2, Ljava/util/HashSet;

    invoke-direct {v2}, Ljava/util/HashSet;-><init>()V

    array-length v3, v0

    const/4 v4, 0x0

    :goto_1b
    if-ge v4, v3, :cond_49

    aget-object v5, v0, v4

    iget-object v6, v5, Landroid/content/pm/FeatureInfo;->name:Ljava/lang/String;

    invoke-static {v6}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_46

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "add feature:"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v7, v5, Landroid/content/pm/FeatureInfo;->name:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v1, v6}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v5, v5, Landroid/content/pm/FeatureInfo;->name:Ljava/lang/String;

    invoke-virtual {v2, v5}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    goto :goto_46

    :catchall_43
    move-exception v0

    goto/16 :goto_fe

    :cond_46
    :goto_46
    add-int/lit8 v4, v4, 0x1

    goto :goto_1b

    :cond_49
    const-string v0, "com.huawei.software.features.handset"

    invoke-virtual {v2, v0}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v0
    :try_end_4f
    .catchall {:try_start_10 .. :try_end_4f} :catchall_43

    const-string v3, "0"

    if-nez v0, :cond_da

    :try_start_53
    const-string v0, "com.hihonor.software.features.handset"

    invoke-virtual {v2, v0}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5d

    goto/16 :goto_da

    :cond_5d
    const-string v0, "com.huawei.software.features.pad"

    invoke-virtual {v2, v0}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v0
    :try_end_63
    .catchall {:try_start_53 .. :try_end_63} :catchall_43

    const-string v4, "1"

    if-nez v0, :cond_e5

    :try_start_67
    const-string v0, "com.hihonor.software.features.pad"

    invoke-virtual {v2, v0}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_71

    goto/16 :goto_e5

    :cond_71
    const-string v0, "com.huawei.software.features.mobiletv"

    invoke-virtual {v2, v0}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_fb

    const-string v0, "com.hihonor.software.features.mobiletv"

    invoke-virtual {v2, v0}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_83

    goto/16 :goto_fb

    :cond_83
    const-string v0, "com.huawei.software.features.tv"

    invoke-virtual {v2, v0}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v0
    :try_end_89
    .catchall {:try_start_67 .. :try_end_89} :catchall_43

    const-string v5, "4"

    if-nez v0, :cond_f0

    :try_start_8d
    const-string v0, "com.hihonor.software.features.tv"

    invoke-virtual {v2, v0}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_96

    goto :goto_f0

    :cond_96
    const-string v0, "com.huawei.software.features.kidwatch"

    invoke-virtual {v2, v0}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_f8

    const-string v0, "com.hihonor.software.features.kidwatch"

    invoke-virtual {v2, v0}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_a7

    goto :goto_f8

    :cond_a7
    const-string v0, "com.huawei.software.features.watch"

    invoke-virtual {v2, v0}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_f3

    const-string v0, "com.hihonor.software.features.watch"

    invoke-virtual {v2, v0}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b8

    goto :goto_f3

    :cond_b8
    const-string v0, "ro.build.characteristics"

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "characteristics:"

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    const-string v2, "default"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_dd

    :cond_da
    :goto_da
    iput-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/utils/ag;->t:Ljava/lang/String;

    goto :goto_103

    :cond_dd
    const-string v2, "tablet"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_e8

    :cond_e5
    :goto_e5
    iput-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/utils/ag;->t:Ljava/lang/String;

    goto :goto_103

    :cond_e8
    const-string v2, "tv"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_103

    :cond_f0
    :goto_f0
    iput-object v5, p0, Lcom/huawei/openalliance/ad/ppskit/utils/ag;->t:Ljava/lang/String;

    goto :goto_103

    :cond_f3
    :goto_f3
    const-string v0, "2"

    :goto_f5
    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/ag;->t:Ljava/lang/String;

    goto :goto_103

    :cond_f8
    :goto_f8
    const-string v0, "3"

    goto :goto_f5

    :cond_fb
    :goto_fb
    const-string v0, "5"
    :try_end_fd
    .catchall {:try_start_8d .. :try_end_fd} :catchall_43

    goto :goto_f5

    :goto_fe
    const-string v2, "get device type error:"

    invoke-static {v2, v1, v0}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_103
    :goto_103
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "type is:"

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/utils/ag;->t:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public a()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/ag;->t:Ljava/lang/String;

    return-object v0
.end method

.method public b()Z
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/ag;->s:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/ag;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/utils/ag;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/ag;->a()Ljava/lang/String;

    move-result-object v0

    const-string v1, "4"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method public c()I
    .registers 3

    const-string v0, "4"

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/ag;->t:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_d

    const/16 v0, 0x8

    return v0

    :cond_d
    const-string v0, "1"

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/ag;->t:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_19

    const/4 v0, 0x5

    return v0

    :cond_19
    const/4 v0, 0x4

    return v0
.end method
