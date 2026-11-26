###### Class com.huawei.openalliance.ad.ppskit.s (com.huawei.openalliance.ad.ppskit.s)
.class public Lcom/huawei/openalliance/ad/ppskit/s;
.super Ljava/lang/Object;


# static fields
.field private static final a:Ljava/lang/String; = "DeviceManager"

.field private static final b:Ljava/lang/String; = "02"

.field private static volatile c:Lcom/huawei/openalliance/ad/ppskit/aj;

.field private static final d:[B


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/4 v0, 0x0

    new-array v0, v0, [B

    sput-object v0, Lcom/huawei/openalliance/ad/ppskit/s;->d:[B

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/aj;
    .registers 3

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/s;->c:Lcom/huawei/openalliance/ad/ppskit/aj;

    if-nez v0, :cond_39

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/s;->d:[B

    monitor-enter v0

    :try_start_7
    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/s;->c:Lcom/huawei/openalliance/ad/ppskit/aj;

    if-nez v1, :cond_35

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/s;->d(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_1a

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/ae;->b(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/aj;

    move-result-object p0

    :goto_15
    sput-object p0, Lcom/huawei/openalliance/ad/ppskit/s;->c:Lcom/huawei/openalliance/ad/ppskit/aj;

    goto :goto_35

    :catchall_18
    move-exception p0

    goto :goto_37

    :cond_1a
    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/s;->e(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_25

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/ab;->b(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/aj;

    move-result-object p0

    goto :goto_15

    :cond_25
    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/s;->a()Z

    move-result v1

    if-eqz v1, :cond_30

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/aa;->b(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/aj;

    move-result-object p0

    goto :goto_15

    :cond_30
    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/ai;->b(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/aj;

    move-result-object p0

    goto :goto_15

    :cond_35
    :goto_35
    monitor-exit v0

    goto :goto_39

    :goto_37
    monitor-exit v0
    :try_end_38
    .catchall {:try_start_7 .. :try_end_38} :catchall_18

    throw p0

    :cond_39
    :goto_39
    sget-object p0, Lcom/huawei/openalliance/ad/ppskit/s;->c:Lcom/huawei/openalliance/ad/ppskit/aj;

    return-object p0
.end method

.method public static a()Z
    .registers 6

    const-string v0, "ro.build.2b2c.partner.ext_channel"

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-nez v1, :cond_18

    const-string v1, "02"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_18

    const/4 v1, 0x1

    goto :goto_19

    :cond_18
    const/4 v1, 0x0

    :goto_19
    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result v4

    const-string v5, "DeviceManager"

    if-eqz v4, :cond_2a

    new-array v4, v3, [Ljava/lang/Object;

    aput-object v0, v4, v2

    const-string v0, "channel:%s"

    invoke-static {v5, v0, v4}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_2a
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    new-array v3, v3, [Ljava/lang/Object;

    aput-object v0, v3, v2

    const-string v0, "isDroi:%s"

    invoke-static {v5, v0, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return v1
.end method

.method public static b()Z
    .registers 2

    const-string v0, "msc.config.package_name_ver"

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_16

    const/4 v1, -0x1

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->c(Ljava/lang/String;I)I

    move-result v0

    const/4 v1, 0x2

    if-lt v0, v1, :cond_16

    const/4 v0, 0x1

    return v0

    :cond_16
    const/4 v0, 0x0

    return v0
.end method

.method public static b(Landroid/content/Context;)Z
    .registers 2

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/s;->c(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_15

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/s;->a()Z

    move-result v0

    if-nez v0, :cond_15

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/s;->h(Landroid/content/Context;)Z

    move-result p0

    if-eqz p0, :cond_13

    goto :goto_15

    :cond_13
    const/4 p0, 0x0

    return p0

    :cond_15
    :goto_15
    const/4 p0, 0x1

    return p0
.end method

.method public static c(Landroid/content/Context;)Z
    .registers 6

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/utils/cp;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->c()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    const/4 v3, 0x1

    if-nez v2, :cond_18

    invoke-static {v3}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p0

    return p0

    :cond_18
    const/4 v1, 0x0

    :try_start_19
    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/s;->g(Landroid/content/Context;)Z

    move-result v2

    if-nez v2, :cond_30

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/s;->f(Landroid/content/Context;)Z

    move-result v2

    if-nez v2, :cond_30

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/s;->h(Landroid/content/Context;)Z

    move-result v2
    :try_end_29
    .catchall {:try_start_19 .. :try_end_29} :catchall_2e

    if-eqz v2, :cond_2c

    goto :goto_30

    :cond_2c
    const/4 v2, 0x0

    goto :goto_31

    :catchall_2e
    move-exception p0

    goto :goto_58

    :cond_30
    :goto_30
    const/4 v2, 0x1

    :goto_31
    if-nez v2, :cond_60

    :try_start_33
    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/u;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/al;

    move-result-object p0

    invoke-interface {p0}, Lcom/huawei/openalliance/ad/ppskit/al;->f()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p0

    const-string v4, "EMUI_SDK_INT"

    invoke-virtual {p0, v4}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p0

    const/4 v4, 0x0

    invoke-virtual {p0, v4}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0
    :try_end_50
    .catchall {:try_start_33 .. :try_end_50} :catchall_56

    if-lez p0, :cond_53

    goto :goto_54

    :cond_53
    const/4 v3, 0x0

    :goto_54
    move v2, v3

    goto :goto_60

    :catchall_56
    move-exception p0

    move v1, v2

    :goto_58
    const-string v2, "DeviceManager"

    const-string v3, "isHuaweiPhone Error:"

    invoke-static {v3, v2, p0}, La9/b;->f(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    move v2, v1

    :cond_60
    :goto_60
    invoke-virtual {v0, v2}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->a(Z)V

    return v2
.end method

.method public static d(Landroid/content/Context;)Z
    .registers 5

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/utils/cp;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->ab()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    const/4 v3, 0x1

    if-nez v2, :cond_18

    invoke-static {v3}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p0

    return p0

    :cond_18
    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/s;->c(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_25

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/s;->e(Landroid/content/Context;)Z

    move-result p0

    if-nez p0, :cond_25

    goto :goto_26

    :cond_25
    const/4 v3, 0x0

    :goto_26
    invoke-virtual {v0, v3}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->g(Z)V

    return v3
.end method

.method public static e(Landroid/content/Context;)Z
    .registers 5

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/utils/cp;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->ac()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    const/4 v3, 0x1

    if-nez v2, :cond_18

    invoke-static {v3}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p0

    return p0

    :cond_18
    const/4 v1, 0x0

    :try_start_19
    const-string v2, "HONOR"

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->F(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_34

    sget p0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1f

    if-lt p0, v2, :cond_34

    sget p0, Lcom/hihonor/android/os/Build$VERSION;->MAGIC_SDK_INT:I
    :try_end_2d
    .catchall {:try_start_19 .. :try_end_2d} :catchall_32

    const/16 v2, 0x21

    if-lt p0, v2, :cond_34

    goto :goto_35

    :catchall_32
    move-exception p0

    goto :goto_37

    :cond_34
    const/4 v3, 0x0

    :goto_35
    move v1, v3

    goto :goto_3e

    :goto_37
    const-string v2, "DeviceManager"

    const-string v3, "isHonor6UpPhone Error:"

    invoke-static {v3, v2, p0}, La9/b;->f(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :goto_3e
    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->h(Z)V

    return v1
.end method

.method public static f(Landroid/content/Context;)Z
    .registers 3

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->F(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->G(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    const-string v1, "HONOR"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_18

    invoke-virtual {v1, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_18

    const/4 p0, 0x1

    return p0

    :cond_18
    const/4 p0, 0x0

    return p0
.end method

.method public static g(Landroid/content/Context;)Z
    .registers 3

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->F(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->G(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    const-string v1, "HUAWEI"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_19

    invoke-virtual {v1, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_17

    goto :goto_19

    :cond_17
    const/4 p0, 0x0

    return p0

    :cond_19
    :goto_19
    const/4 p0, 0x1

    return p0
.end method

.method public static h(Landroid/content/Context;)Z
    .registers 3

    const-string v0, "Huanglong"

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->F(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_27

    const-string v0, "Minrray"

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->F(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_27

    const-string v0, "Hivendor"

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->F(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_25

    goto :goto_27

    :cond_25
    const/4 p0, 0x0

    return p0

    :cond_27
    :goto_27
    const/4 p0, 0x1

    return p0
.end method
