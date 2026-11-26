###### Class ha.s (ha.s)
.class public final Lha/s;
.super Ljava/lang/Object;


# static fields
.field public static volatile a:Landroidx/appcompat/view/menu/c;

.field public static final b:[B


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/4 v0, 0x0

    new-array v0, v0, [B

    sput-object v0, Lha/s;->b:[B

    return-void
.end method

.method public static a(Landroid/content/Context;)Lcom/huawei/opendevice/open/IOaidManager;
    .registers 10

    sget-object v0, Lha/s;->a:Landroidx/appcompat/view/menu/c;

    if-nez v0, :cond_45

    sget-object v0, Lha/s;->b:[B

    monitor-enter v0

    :try_start_7
    sget-object v1, Lha/s;->a:Landroidx/appcompat/view/menu/c;

    if-nez v1, :cond_41

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/s;->b(Landroid/content/Context;)Z

    move-result v1

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/s;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/aj;

    move-result-object v2

    invoke-interface {v2}, Lcom/huawei/openalliance/ad/ppskit/aj;->c()Z

    move-result v2

    const-string v3, "OaidManager"

    const-string v4, "inner device: %s, chinaRom: %s"

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v5

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v6

    const/4 v7, 0x2

    new-array v7, v7, [Ljava/lang/Object;

    const/4 v8, 0x0

    aput-object v5, v7, v8

    const/4 v5, 0x1

    aput-object v6, v7, v5

    invoke-static {v3, v4, v7}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    if-eqz v1, :cond_3c

    if-eqz v2, :cond_3c

    invoke-static {p0}, Lha/l;->e(Landroid/content/Context;)Lha/l;

    move-result-object p0

    :goto_37
    sput-object p0, Lha/s;->a:Landroidx/appcompat/view/menu/c;

    goto :goto_41

    :catchall_3a
    move-exception p0

    goto :goto_43

    :cond_3c
    invoke-static {p0}, Lcom/huawei/opendevice/open/PpsOaidManager;->getInstance(Landroid/content/Context;)Lcom/huawei/opendevice/open/PpsOaidManager;

    move-result-object p0

    goto :goto_37

    :cond_41
    :goto_41
    monitor-exit v0

    goto :goto_45

    :goto_43
    monitor-exit v0
    :try_end_44
    .catchall {:try_start_7 .. :try_end_44} :catchall_3a

    throw p0

    :cond_45
    :goto_45
    sget-object p0, Lha/s;->a:Landroidx/appcompat/view/menu/c;

    return-object p0
.end method
