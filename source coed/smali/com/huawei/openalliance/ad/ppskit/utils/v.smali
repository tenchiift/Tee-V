###### Class com.huawei.openalliance.ad.ppskit.utils.v (com.huawei.openalliance.ad.ppskit.utils.v)
.class public Lcom/huawei/openalliance/ad/ppskit/utils/v;
.super Ljava/lang/Object;


# static fields
.field public static final a:I = 0x0

.field public static final b:I = 0x1

.field private static final c:I = 0x0

.field private static final d:I = 0x1

.field private static final e:I = 0x2

.field private static final f:I = 0x3

.field private static final g:I = 0x4

.field private static final h:I = 0x5

.field private static final i:Ljava/lang/String; = "BluetoothUtils"


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static a(Landroid/bluetooth/BluetoothAdapter;)I
    .registers 3

    const/4 v0, 0x2

    invoke-virtual {p0, v0}, Landroid/bluetooth/BluetoothAdapter;->getProfileConnectionState(I)I

    move-result v1

    if-ne v1, v0, :cond_8

    return v0

    :cond_8
    const/4 v1, 0x1

    invoke-virtual {p0, v1}, Landroid/bluetooth/BluetoothAdapter;->getProfileConnectionState(I)I

    move-result p0

    if-ne p0, v0, :cond_10

    return v1

    :cond_10
    const/4 p0, -0x1

    return p0
.end method

.method public static a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/v$a;)V
    .registers 12

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    if-nez p0, :cond_c

    const/4 p0, 0x4

    invoke-static {p1, v0, p0}, Lcom/huawei/openalliance/ad/ppskit/utils/v;->a(Lcom/huawei/openalliance/ad/ppskit/utils/v$a;Ljava/util/List;I)V

    return-void

    :cond_c
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    const-string v1, "android.permission.BLUETOOTH"

    invoke-static {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/cm;->a(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x1

    const-string v3, "BluetoothUtils"

    if-nez v1, :cond_24

    const-string p0, "missing permissions"

    invoke-static {v3, p0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {p1, v0, v2}, Lcom/huawei/openalliance/ad/ppskit/utils/v;->a(Lcom/huawei/openalliance/ad/ppskit/utils/v$a;Ljava/util/List;I)V

    return-void

    :cond_24
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    const/4 v4, 0x0

    :try_start_2a
    invoke-static {}, Landroid/bluetooth/BluetoothAdapter;->getDefaultAdapter()Landroid/bluetooth/BluetoothAdapter;

    move-result-object v5

    if-eqz v5, :cond_99

    invoke-virtual {v5}, Landroid/bluetooth/BluetoothAdapter;->isEnabled()Z

    move-result v6

    if-nez v6, :cond_37

    goto :goto_99

    :cond_37
    invoke-virtual {v5}, Landroid/bluetooth/BluetoothAdapter;->getBondedDevices()Ljava/util/Set;

    move-result-object v6

    invoke-static {v6}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result v7

    if-eqz v7, :cond_48

    const/4 p0, 0x3

    invoke-static {p1, v0, p0}, Lcom/huawei/openalliance/ad/ppskit/utils/v;->a(Lcom/huawei/openalliance/ad/ppskit/utils/v$a;Ljava/util/List;I)V

    return-void

    :catchall_46
    move-exception p0

    goto :goto_a3

    :cond_48
    invoke-interface {v6}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_4c
    :goto_4c
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_78

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/bluetooth/BluetoothDevice;

    if-eqz v7, :cond_4c

    new-instance v8, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/BluetoothInfo;

    invoke-direct {v8}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/BluetoothInfo;-><init>()V

    invoke-virtual {v7}, Landroid/bluetooth/BluetoothDevice;->getName()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/BluetoothInfo;->a(Ljava/lang/String;)V

    invoke-virtual {v7}, Landroid/bluetooth/BluetoothDevice;->getAddress()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v8, v7}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/BluetoothInfo;->b(Ljava/lang/String;)V

    invoke-virtual {v0, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v8}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/BluetoothInfo;->b()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v1, v7, v8}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_4c

    :cond_78
    invoke-static {v5}, Lcom/huawei/openalliance/ad/ppskit/utils/v;->a(Landroid/bluetooth/BluetoothAdapter;)I

    move-result v6

    const-string v7, "BluetoothProfile: %s"

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    new-array v9, v2, [Ljava/lang/Object;

    aput-object v8, v9, v4

    invoke-static {v3, v7, v9}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    const/4 v7, -0x1

    if-ne v6, v7, :cond_90

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/v;->b(Lcom/huawei/openalliance/ad/ppskit/utils/v$a;Ljava/util/List;)V

    return-void

    :cond_90
    new-instance v7, Lcom/huawei/openalliance/ad/ppskit/utils/v$1;

    invoke-direct {v7, p1, v0, v1, v5}, Lcom/huawei/openalliance/ad/ppskit/utils/v$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/utils/v$a;Ljava/util/List;Ljava/util/Map;Landroid/bluetooth/BluetoothAdapter;)V

    invoke-virtual {v5, p0, v7, v6}, Landroid/bluetooth/BluetoothAdapter;->getProfileProxy(Landroid/content/Context;Landroid/bluetooth/BluetoothProfile$ServiceListener;I)Z

    return-void

    :cond_99
    :goto_99
    const-string p0, "bluetooth service is unavailable"

    invoke-static {v3, p0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p0, 0x2

    invoke-static {p1, v0, p0}, Lcom/huawei/openalliance/ad/ppskit/utils/v;->a(Lcom/huawei/openalliance/ad/ppskit/utils/v$a;Ljava/util/List;I)V
    :try_end_a2
    .catchall {:try_start_2a .. :try_end_a2} :catchall_46

    return-void

    :goto_a3
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p0

    new-array v1, v2, [Ljava/lang/Object;

    aput-object p0, v1, v4

    const-string p0, "getBondedBluetoothDevices exception: %s"

    invoke-static {v3, p0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    const/4 p0, 0x5

    invoke-static {p1, v0, p0}, Lcom/huawei/openalliance/ad/ppskit/utils/v;->a(Lcom/huawei/openalliance/ad/ppskit/utils/v$a;Ljava/util/List;I)V

    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/utils/v$a;Ljava/util/List;)V
    .registers 2

    invoke-static {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/utils/v;->b(Lcom/huawei/openalliance/ad/ppskit/utils/v$a;Ljava/util/List;)V

    return-void
.end method

.method private static a(Lcom/huawei/openalliance/ad/ppskit/utils/v$a;Ljava/util/List;I)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/huawei/openalliance/ad/ppskit/utils/v$a;",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/ppskit/beans/metadata/BluetoothInfo;",
            ">;I)V"
        }
    .end annotation

    if-eqz p0, :cond_1f

    :try_start_2
    invoke-static {p1}, Ljava/util/Collections;->sort(Ljava/util/List;)V
    :try_end_5
    .catchall {:try_start_2 .. :try_end_5} :catchall_6

    goto :goto_1c

    :catchall_6
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    const-string v0, "BluetoothUtils"

    const-string v2, "sort bluetoothInfos exception: %s"

    invoke-static {v0, v2, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :goto_1c
    invoke-interface {p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/utils/v$a;->a(Ljava/util/List;I)V

    :cond_1f
    return-void
.end method

.method private static b(Lcom/huawei/openalliance/ad/ppskit/utils/v$a;Ljava/util/List;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/huawei/openalliance/ad/ppskit/utils/v$a;",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/ppskit/beans/metadata/BluetoothInfo;",
            ">;)V"
        }
    .end annotation

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result v0

    if-eqz v0, :cond_8

    const/4 v0, 0x3

    goto :goto_9

    :cond_8
    const/4 v0, 0x0

    :goto_9
    invoke-static {p0, p1, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/v;->a(Lcom/huawei/openalliance/ad/ppskit/utils/v$a;Ljava/util/List;I)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.utils.v.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.utils.v$1)
.class final Lcom/huawei/openalliance/ad/ppskit/utils/v$1;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/bluetooth/BluetoothProfile$ServiceListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/utils/v$a;

.field final synthetic b:Ljava/util/List;

.field final synthetic c:Ljava/util/Map;

.field final synthetic d:Landroid/bluetooth/BluetoothAdapter;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/utils/v$a;Ljava/util/List;Ljava/util/Map;Landroid/bluetooth/BluetoothAdapter;)V
    .registers 5

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/v$1;->a:Lcom/huawei/openalliance/ad/ppskit/utils/v$a;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/utils/v$1;->b:Ljava/util/List;

    iput-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/utils/v$1;->c:Ljava/util/Map;

    iput-object p4, p0, Lcom/huawei/openalliance/ad/ppskit/utils/v$1;->d:Landroid/bluetooth/BluetoothAdapter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onServiceConnected(ILandroid/bluetooth/BluetoothProfile;)V
    .registers 8

    const-string v0, "BluetoothUtils"

    const/4 v1, 0x1

    :try_start_3
    const-string v2, "onServiceConnected"

    invoke-static {v0, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {p2}, Landroid/bluetooth/BluetoothProfile;->getConnectedDevices()Ljava/util/List;

    move-result-object v2

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result v3

    if-nez v3, :cond_54

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_16
    :goto_16
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_54

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/bluetooth/BluetoothDevice;

    if-eqz v3, :cond_16

    invoke-virtual {v3}, Landroid/bluetooth/BluetoothDevice;->getAddress()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_2f

    goto :goto_16

    :cond_2f
    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/utils/v$1;->c:Ljava/util/Map;

    invoke-interface {v4, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/BluetoothInfo;

    if-eqz v3, :cond_16

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/BluetoothInfo;->a(Ljava/lang/Integer;)V
    :try_end_40
    .catchall {:try_start_3 .. :try_end_40} :catchall_41

    goto :goto_16

    :catchall_41
    move-exception v2

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const-string v2, "onServiceConnected exception: %s"

    invoke-static {v0, v2, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_54
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/v$1;->d:Landroid/bluetooth/BluetoothAdapter;

    invoke-virtual {v0, p1, p2}, Landroid/bluetooth/BluetoothAdapter;->closeProfileProxy(ILandroid/bluetooth/BluetoothProfile;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/v$1;->a:Lcom/huawei/openalliance/ad/ppskit/utils/v$a;

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/utils/v$1;->b:Ljava/util/List;

    invoke-static {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/utils/v;->a(Lcom/huawei/openalliance/ad/ppskit/utils/v$a;Ljava/util/List;)V

    return-void
.end method

.method public onServiceDisconnected(I)V
    .registers 3

    const-string p1, "BluetoothUtils"

    const-string v0, "onServiceDisconnected"

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/v$1;->a:Lcom/huawei/openalliance/ad/ppskit/utils/v$a;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/v$1;->b:Ljava/util/List;

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/v;->a(Lcom/huawei/openalliance/ad/ppskit/utils/v$a;Ljava/util/List;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.utils.v.a (com.huawei.openalliance.ad.ppskit.utils.v$a)
.class public interface abstract Lcom/huawei/openalliance/ad/ppskit/utils/v$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "a"
.end annotation


# virtual methods
.method public abstract a(Ljava/util/List;I)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/ppskit/beans/metadata/BluetoothInfo;",
            ">;I)V"
        }
    .end annotation
.end method
