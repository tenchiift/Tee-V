###### Class com.huawei.openalliance.ad.ppskit.utils.s (com.huawei.openalliance.ad.ppskit.utils.s)
.class public Lcom/huawei/openalliance/ad/ppskit/utils/s;
.super Ljava/lang/Object;


# static fields
.field private static final a:Ljava/lang/String; = "AGSIJS"

.field private static final b:J = 0x1388L

.field private static final c:J = 0x3e8L

.field private static final d:J = 0x7d0L

.field private static e:Landroid/location/Location; = null

.field private static f:[Ljava/lang/String; = null

.field private static g:[Ljava/lang/String; = null

.field private static final h:Ljava/lang/String; = "resultCode"

.field private static final i:Ljava/lang/String; = "latitude"

.field private static final j:Ljava/lang/String; = "longitude"

.field private static final k:Ljava/lang/String; = "phoneNumber"

.field private static l:Landroid/location/LocationManager;

.field private static m:Ljava/lang/String;

.field private static n:Z

.field private static o:Z

.field private static s:Ljava/lang/String;


# instance fields
.field private p:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;",
            ">;"
        }
    .end annotation
.end field

.field private q:Ljava/lang/String;

.field private r:Ljava/lang/String;

.field private t:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/content/Context;",
            ">;"
        }
    .end annotation
.end field

.field private u:Z

.field private v:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    const-string v0, "android.permission.ACCESS_FINE_LOCATION"

    const-string v1, "android.permission.ACCESS_COARSE_LOCATION"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/s;->f:[Ljava/lang/String;

    const-string v0, "android.permission.MODIFY_PHONE_STATE"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/s;->g:[Ljava/lang/String;

    const/4 v0, 0x1

    sput-boolean v0, Lcom/huawei/openalliance/ad/ppskit/utils/s;->n:Z

    sput-boolean v0, Lcom/huawei/openalliance/ad/ppskit/utils/s;->o:Z

    const-string v0, ""

    sput-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/s;->s:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;Ljava/lang/String;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/s;->r:Ljava/lang/String;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/s;->u:Z

    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/s;->t:Ljava/lang/ref/WeakReference;

    new-instance p1, Ljava/lang/ref/WeakReference;

    invoke-direct {p1, p2}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/s;->p:Ljava/lang/ref/WeakReference;

    iput-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/utils/s;->v:Ljava/lang/String;

    return-void
.end method

.method public static synthetic a(Landroid/location/Location;)Landroid/location/Location;
    .registers 1

    sput-object p0, Lcom/huawei/openalliance/ad/ppskit/utils/s;->e:Landroid/location/Location;

    return-object p0
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/utils/s;)Ljava/lang/String;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/s;->r:Ljava/lang/String;

    return-object p0
.end method

.method public static synthetic a(Ljava/lang/String;)Ljava/lang/String;
    .registers 1

    sput-object p0, Lcom/huawei/openalliance/ad/ppskit/utils/s;->s:Ljava/lang/String;

    return-object p0
.end method

.method private a(Landroid/content/Context;)V
    .registers 6

    const-string v0, "loc_tag getLocationByNative"

    const-string v1, "AGSIJS"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    const-string v0, "location"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/location/LocationManager;

    sput-object p1, Lcom/huawei/openalliance/ad/ppskit/utils/s;->l:Landroid/location/LocationManager;

    const/4 v0, 0x1

    if-nez p1, :cond_21

    const-string p1, "loc_tag getLocationByNative, nativeLocationManager is null, return"

    invoke-static {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/s;->b(I)V

    return-void

    :cond_21
    invoke-virtual {p1, v0}, Landroid/location/LocationManager;->getProviders(Z)Ljava/util/List;

    move-result-object p1

    const-string v2, "network"

    invoke-interface {p1, v2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_30

    :goto_2d
    iput-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/utils/s;->r:Ljava/lang/String;

    goto :goto_39

    :cond_30
    const-string v2, "gps"

    invoke-interface {p1, v2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_7c

    goto :goto_2d

    :goto_39
    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result p1

    if-eqz p1, :cond_4b

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/s;->r:Ljava/lang/String;

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v0, v2

    const-string p1, "loc_tag native location provider is: %s"

    invoke-static {v1, p1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_4b
    :try_start_4b
    const-string p1, "loc_tag getLocationByNative requestLocationUpdates"

    invoke-static {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    new-instance p1, Lcom/huawei/openalliance/ad/ppskit/utils/s$1;

    invoke-direct {p1, p0}, Lcom/huawei/openalliance/ad/ppskit/utils/s$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/utils/s;)V

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/s;->l:Landroid/location/LocationManager;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/utils/s;->r:Ljava/lang/String;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v3

    invoke-virtual {v0, v2, p1, v3}, Landroid/location/LocationManager;->requestSingleUpdate(Ljava/lang/String;Landroid/location/LocationListener;Landroid/os/Looper;)V

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/utils/s$2;

    invoke-direct {v0, p0, p1}, Lcom/huawei/openalliance/ad/ppskit/utils/s$2;-><init>(Lcom/huawei/openalliance/ad/ppskit/utils/s;Landroid/location/LocationListener;)V

    const-wide/16 v2, 0x3e8

    invoke-static {v0, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/utils/dn;->a(Ljava/lang/Runnable;J)V

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/utils/s$3;

    invoke-direct {v0, p0, p1}, Lcom/huawei/openalliance/ad/ppskit/utils/s$3;-><init>(Lcom/huawei/openalliance/ad/ppskit/utils/s;Landroid/location/LocationListener;)V

    const-wide/16 v2, 0x1388

    invoke-static {v0, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/utils/dn;->a(Ljava/lang/Runnable;J)V
    :try_end_74
    .catchall {:try_start_4b .. :try_end_74} :catchall_75

    return-void

    :catchall_75
    move-exception p1

    const-string v0, "loc_tag getLocationByNative, exception = "

    invoke-static {v0, v1, p1}, La9/b;->f(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void

    :cond_7c
    const-string p1, "loc_tag nativeLocationProvider wrong, return"

    invoke-static {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/s;->b(I)V

    return-void
.end method

.method private a(Landroid/location/LocationListener;)V
    .registers 4

    const-string v0, "AGSIJS"

    :try_start_2
    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/utils/s;->l:Landroid/location/LocationManager;

    if-eqz v1, :cond_12

    if-eqz p1, :cond_12

    const-string v1, "loc_tag remove native location updates"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/utils/s;->l:Landroid/location/LocationManager;

    invoke-virtual {v1, p1}, Landroid/location/LocationManager;->removeUpdates(Landroid/location/LocationListener;)V
    :try_end_12
    .catchall {:try_start_2 .. :try_end_12} :catchall_13

    :cond_12
    return-void

    :catchall_13
    const-string p1, "remv loc err"

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/utils/s;I)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/utils/s;->b(I)V

    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/utils/s;Landroid/content/Context;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/utils/s;->a(Landroid/content/Context;)V

    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/utils/s;Landroid/location/LocationListener;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/utils/s;->a(Landroid/location/LocationListener;)V

    return-void
.end method

.method public static a(Z)V
    .registers 1

    sput-boolean p0, Lcom/huawei/openalliance/ad/ppskit/utils/s;->n:Z

    return-void
.end method

.method public static a()Z
    .registers 1

    sget-boolean v0, Lcom/huawei/openalliance/ad/ppskit/utils/s;->n:Z

    return v0
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/utils/s;Ljava/lang/String;)Z
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/utils/s;->c(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static synthetic b(Lcom/huawei/openalliance/ad/ppskit/utils/s;)Ljava/lang/ref/WeakReference;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/s;->p:Ljava/lang/ref/WeakReference;

    return-object p0
.end method

.method private b(I)V
    .registers 7

    const-string v0, "AGSIJS"

    const-string v1, "loc code: "

    :try_start_4
    iget-boolean v2, p0, Lcom/huawei/openalliance/ad/ppskit/utils/s;->u:Z

    if-eqz v2, :cond_9

    return-void

    :cond_9
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/s;->u:Z

    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    if-nez p1, :cond_43

    sget-object v3, Lcom/huawei/openalliance/ad/ppskit/utils/s;->e:Landroid/location/Location;

    if-eqz v3, :cond_3d

    const-string v1, "longitude"

    invoke-virtual {v3}, Landroid/location/Location;->getLongitude()D

    move-result-wide v3

    invoke-virtual {v2, v1, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    const-string v1, "latitude"

    sget-object v3, Lcom/huawei/openalliance/ad/ppskit/utils/s;->e:Landroid/location/Location;

    invoke-virtual {v3}, Landroid/location/Location;->getLatitude()D

    move-result-wide v3

    invoke-virtual {v2, v1, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    goto :goto_43

    :catchall_3b
    move-exception p1

    goto :goto_51

    :cond_3d
    const-string p1, "get loc err"

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x1

    :cond_43
    :goto_43
    const-string v1, "resultCode"

    invoke-virtual {v2, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    new-instance p1, Lcom/huawei/openalliance/ad/ppskit/utils/s$5;

    invoke-direct {p1, p0, v2}, Lcom/huawei/openalliance/ad/ppskit/utils/s$5;-><init>(Lcom/huawei/openalliance/ad/ppskit/utils/s;Lorg/json/JSONObject;)V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/dn;->a(Ljava/lang/Runnable;)V
    :try_end_50
    .catchall {:try_start_4 .. :try_end_50} :catchall_3b

    return-void

    :goto_51
    const-string v1, "location callback err: "

    invoke-static {v1, v0, p1}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public static synthetic b(Lcom/huawei/openalliance/ad/ppskit/utils/s;I)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/utils/s;->c(I)V

    return-void
.end method

.method public static b(Z)V
    .registers 1

    sput-boolean p0, Lcom/huawei/openalliance/ad/ppskit/utils/s;->o:Z

    return-void
.end method

.method public static b()Z
    .registers 1

    sget-boolean v0, Lcom/huawei/openalliance/ad/ppskit/utils/s;->o:Z

    return v0
.end method

.method private b(Ljava/lang/String;)Z
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/s;->t:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/handlers/af;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kl;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/kl;->bY(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_1a

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/s;->b()Z

    move-result p1

    if-eqz p1, :cond_1a

    const/4 p1, 0x1

    return p1

    :cond_1a
    const/4 p1, 0x0

    return p1
.end method

.method public static synthetic c()Landroid/location/LocationManager;
    .registers 1

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/s;->l:Landroid/location/LocationManager;

    return-object v0
.end method

.method public static synthetic c(Lcom/huawei/openalliance/ad/ppskit/utils/s;)Ljava/lang/String;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/s;->q:Ljava/lang/String;

    return-object p0
.end method

.method private c(I)V
    .registers 6

    const-string v0, "AGSIJS"

    const-string v1, "pn code: "

    :try_start_4
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    if-nez p1, :cond_32

    sget-object v2, Lcom/huawei/openalliance/ad/ppskit/utils/s;->s:Ljava/lang/String;

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_2c

    const-string v2, "phoneNumber"

    sget-object v3, Lcom/huawei/openalliance/ad/ppskit/utils/s;->s:Ljava/lang/String;

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_32

    :catchall_2a
    move-exception p1

    goto :goto_40

    :cond_2c
    const-string p1, "get pn err"

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x1

    :cond_32
    :goto_32
    const-string v2, "resultCode"

    invoke-virtual {v1, v2, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    new-instance p1, Lcom/huawei/openalliance/ad/ppskit/utils/s$6;

    invoke-direct {p1, p0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/s$6;-><init>(Lcom/huawei/openalliance/ad/ppskit/utils/s;Lorg/json/JSONObject;)V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/dn;->a(Ljava/lang/Runnable;)V
    :try_end_3f
    .catchall {:try_start_4 .. :try_end_3f} :catchall_2a

    return-void

    :goto_40
    const-string v1, "num callback err: "

    invoke-static {v1, v0, p1}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method private c(Ljava/lang/String;)Z
    .registers 3

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_8

    const/4 p1, 0x0

    return p1

    :cond_8
    const-string v0, "^[0-9a-zA-Z_]+$"

    invoke-virtual {p1, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method public static synthetic d()Landroid/location/Location;
    .registers 1

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/s;->e:Landroid/location/Location;

    return-object v0
.end method

.method private static d(Ljava/lang/String;)V
    .registers 1

    sput-object p0, Lcom/huawei/openalliance/ad/ppskit/utils/s;->m:Ljava/lang/String;

    return-void
.end method

.method public static synthetic e()Ljava/lang/String;
    .registers 1

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/s;->m:Ljava/lang/String;

    return-object v0
.end method

.method private f()V
    .registers 8

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/s;->t:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Landroid/content/Context;

    const-string v0, "AGSIJS"

    if-nez v1, :cond_13

    const-string v1, "pn context null"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_13
    sget-object v2, Lcom/huawei/openalliance/ad/ppskit/utils/s;->g:[Ljava/lang/String;

    invoke-static {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/utils/cm;->a(Landroid/content/Context;[Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_25

    const-string v1, "no ph per"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x2

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/s;->c(I)V

    return-void

    :cond_25
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/s;->v:Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/s;->b(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_56

    const v0, 0x7f130290

    invoke-virtual {v1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    const v0, 0x7f13028f

    invoke-virtual {v1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    const v0, 0x7f130249

    invoke-virtual {v1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    const v0, 0x7f13024e

    invoke-virtual {v1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v5

    new-instance v6, Lcom/huawei/openalliance/ad/ppskit/utils/s$b;

    invoke-virtual {v1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {v6, v0, p0}, Lcom/huawei/openalliance/ad/ppskit/utils/s$b;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/s;)V

    invoke-static/range {v1 .. v6}, Lcom/huawei/openalliance/ad/ppskit/utils/ai;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/utils/ai$d;)Landroid/app/Dialog;

    goto :goto_6b

    :cond_56
    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/utils/s$4;

    invoke-direct {v0, p0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/s$4;-><init>(Lcom/huawei/openalliance/ad/ppskit/utils/s;Landroid/content/Context;)V

    const-wide/16 v1, 0x7d0

    const-string v3, ""

    invoke-static {v0, v1, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/utils/dg;->a(Ljava/util/concurrent/Callable;JLjava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    sput-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/s;->s:Ljava/lang/String;

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/s;->c(I)V

    :goto_6b
    const/4 v0, 0x1

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/s;->b(Z)V

    return-void
.end method

.method private g()V
    .registers 8

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/s;->u:Z

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/s;->t:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Landroid/content/Context;

    if-eqz v1, :cond_5d

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/s;->f:[Ljava/lang/String;

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/cm;->a(Landroid/content/Context;[Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_27

    const-string v0, "AGSIJS"

    const-string v2, "request loc permissions"

    invoke-static {v0, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    check-cast v1, Landroid/app/Activity;

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/s;->f:[Ljava/lang/String;

    const/16 v2, 0x15

    invoke-static {v1, v0, v2}, Lcom/huawei/openalliance/ad/ppskit/utils/cm;->a(Landroid/app/Activity;[Ljava/lang/String;I)V

    goto :goto_59

    :cond_27
    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/s;->a()Z

    move-result v0

    if-eqz v0, :cond_56

    const v0, 0x7f13027d

    invoke-virtual {v1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    const v0, 0x7f13027c

    invoke-virtual {v1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    const v0, 0x7f13024a

    invoke-virtual {v1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    const v0, 0x7f13024e

    invoke-virtual {v1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v5

    new-instance v6, Lcom/huawei/openalliance/ad/ppskit/utils/s$a;

    invoke-virtual {v1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {v6, v0, p0}, Lcom/huawei/openalliance/ad/ppskit/utils/s$a;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/s;)V

    invoke-static/range {v1 .. v6}, Lcom/huawei/openalliance/ad/ppskit/utils/ai;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/utils/ai$d;)Landroid/app/Dialog;

    goto :goto_59

    :cond_56
    invoke-direct {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/s;->a(Landroid/content/Context;)V

    :goto_59
    const/4 v0, 0x1

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/s;->a(Z)V

    :cond_5d
    return-void
.end method


# virtual methods
.method public a(I)V
    .registers 4

    const-string v0, "AGSIJS"

    :try_start_2
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/s;->t:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/content/Context;

    if-nez p1, :cond_12

    if-eqz v1, :cond_12

    invoke-direct {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/s;->a(Landroid/content/Context;)V

    return-void

    :cond_12
    const/4 v1, 0x2

    if-ne p1, v1, :cond_19

    invoke-direct {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/s;->b(I)V

    goto :goto_1d

    :cond_19
    const/4 p1, 0x3

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/utils/s;->b(I)V

    :goto_1d
    const-string p1, "loc per denied"

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_22
    .catchall {:try_start_2 .. :try_end_22} :catchall_23

    return-void

    :catchall_23
    const-string p1, "loc result del err"

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public getGeolocation(Ljava/lang/String;)V
    .registers 7
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    const-string v0, "AGSIJS"

    :try_start_2
    const-string v1, "get loc"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "loc switch: %s"

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/s;->a()Z

    move-result v2

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object v2, v3, v4

    invoke-static {v0, v1, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_25

    const-string v1, "location recall funcName is empty."

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_25
    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/s;->d(Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/s;->g()V
    :try_end_2b
    .catchall {:try_start_2 .. :try_end_2b} :catchall_2c

    return-void

    :catchall_2c
    const-string p1, "get geo err"

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public getGeolocationV2(Ljava/lang/String;Z)V
    .registers 3
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/utils/s;->a(Z)V

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/utils/s;->getGeolocation(Ljava/lang/String;)V

    return-void
.end method

.method public getPhoneNumber(Ljava/lang/String;)V
    .registers 7
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    const-string v0, "AGSIJS"

    :try_start_2
    const-string v1, "get nu"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "phn switch: %s"

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/s;->b()Z

    move-result v2

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object v2, v3, v4

    invoke-static {v0, v1, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_25

    const-string v1, "pn recall funcName is empty."

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_25
    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/s;->q:Ljava/lang/String;

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/s;->f()V
    :try_end_2a
    .catchall {:try_start_2 .. :try_end_2a} :catchall_2b

    return-void

    :catchall_2b
    const-string p1, "get num err"

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public getPhoneNumberV2(Ljava/lang/String;Z)V
    .registers 3
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/utils/s;->b(Z)V

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/utils/s;->getPhoneNumber(Ljava/lang/String;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.utils.s.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.utils.s$1)
.class Lcom/huawei/openalliance/ad/ppskit/utils/s$1;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/location/LocationListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/utils/s;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/utils/s;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/s$1;->a:Lcom/huawei/openalliance/ad/ppskit/utils/s;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLocationChanged(Landroid/location/Location;)V
    .registers 8

    const/4 v0, 0x1

    const-string v1, "AGSIJS"

    if-eqz p1, :cond_38

    const-string v2, "loc not null"

    invoke-static {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/location/Location;->getLatitude()D

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/String;->valueOf(D)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/utils/dp;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1}, Landroid/location/Location;->getLongitude()D

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/String;->valueOf(D)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/huawei/openalliance/ad/ppskit/utils/dp;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x2

    new-array v4, v4, [Ljava/lang/Object;

    const/4 v5, 0x0

    aput-object v2, v4, v5

    aput-object v3, v4, v0

    const-string v0, "loc_tag getLocationByNative Listener lat = %s, lon = %s"

    invoke-static {v1, v0, v4}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/s;->a(Landroid/location/Location;)Landroid/location/Location;

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/s$1;->a:Lcom/huawei/openalliance/ad/ppskit/utils/s;

    invoke-static {p1, v5}, Lcom/huawei/openalliance/ad/ppskit/utils/s;->a(Lcom/huawei/openalliance/ad/ppskit/utils/s;I)V

    goto :goto_42

    :cond_38
    const-string p1, "loc_tag getLocationByNative Listener, but location is null"

    invoke-static {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/s$1;->a:Lcom/huawei/openalliance/ad/ppskit/utils/s;

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/s;->a(Lcom/huawei/openalliance/ad/ppskit/utils/s;I)V

    :goto_42
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/s$1;->a:Lcom/huawei/openalliance/ad/ppskit/utils/s;

    invoke-static {p1, p0}, Lcom/huawei/openalliance/ad/ppskit/utils/s;->a(Lcom/huawei/openalliance/ad/ppskit/utils/s;Landroid/location/LocationListener;)V

    return-void
.end method

.method public onProviderDisabled(Ljava/lang/String;)V
    .registers 3

    const-string p1, "AGSIJS"

    const-string v0, "loc_tag getLocationByNative onProviderDisabled"

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/s$1;->a:Lcom/huawei/openalliance/ad/ppskit/utils/s;

    invoke-static {p1, p0}, Lcom/huawei/openalliance/ad/ppskit/utils/s;->a(Lcom/huawei/openalliance/ad/ppskit/utils/s;Landroid/location/LocationListener;)V

    return-void
.end method

.method public onProviderEnabled(Ljava/lang/String;)V
    .registers 3

    const-string p1, "AGSIJS"

    const-string v0, "loc_tag getLocationByNative onProviderEnabled"

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/s$1;->a:Lcom/huawei/openalliance/ad/ppskit/utils/s;

    invoke-static {p1, p0}, Lcom/huawei/openalliance/ad/ppskit/utils/s;->a(Lcom/huawei/openalliance/ad/ppskit/utils/s;Landroid/location/LocationListener;)V

    return-void
.end method

.method public onStatusChanged(Ljava/lang/String;ILandroid/os/Bundle;)V
    .registers 4

    const-string p1, "AGSIJS"

    const-string p2, "loc_tag getLocationByNative onStatusChanged"

    invoke-static {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/s$1;->a:Lcom/huawei/openalliance/ad/ppskit/utils/s;

    invoke-static {p1, p0}, Lcom/huawei/openalliance/ad/ppskit/utils/s;->a(Lcom/huawei/openalliance/ad/ppskit/utils/s;Landroid/location/LocationListener;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.utils.s.AnonymousClass2 (com.huawei.openalliance.ad.ppskit.utils.s$2)
.class Lcom/huawei/openalliance/ad/ppskit/utils/s$2;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Landroid/location/LocationListener;

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/utils/s;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/utils/s;Landroid/location/LocationListener;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/s$2;->b:Lcom/huawei/openalliance/ad/ppskit/utils/s;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/utils/s$2;->a:Landroid/location/LocationListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    const-string v0, "AGSIJS"

    :try_start_2
    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/s;->c()Landroid/location/LocationManager;

    move-result-object v1

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/utils/s$2;->b:Lcom/huawei/openalliance/ad/ppskit/utils/s;

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/utils/s;->a(Lcom/huawei/openalliance/ad/ppskit/utils/s;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/location/LocationManager;->getLastKnownLocation(Ljava/lang/String;)Landroid/location/Location;

    move-result-object v1

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/s;->a(Landroid/location/Location;)Landroid/location/Location;

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/s;->d()Landroid/location/Location;

    move-result-object v1

    if-eqz v1, :cond_2e

    const-string v1, "last loc not null"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/s$2;->b:Lcom/huawei/openalliance/ad/ppskit/utils/s;

    const/4 v2, 0x0

    invoke-static {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/utils/s;->a(Lcom/huawei/openalliance/ad/ppskit/utils/s;I)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/s$2;->b:Lcom/huawei/openalliance/ad/ppskit/utils/s;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/utils/s$2;->a:Landroid/location/LocationListener;

    invoke-static {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/utils/s;->a(Lcom/huawei/openalliance/ad/ppskit/utils/s;Landroid/location/LocationListener;)V
    :try_end_2b
    .catchall {:try_start_2 .. :try_end_2b} :catchall_2c

    return-void

    :catchall_2c
    move-exception v1

    goto :goto_2f

    :cond_2e
    return-void

    :goto_2f
    const-string v2, "get last loc err, "

    invoke-static {v2, v0, v1}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.utils.s.AnonymousClass3 (com.huawei.openalliance.ad.ppskit.utils.s$3)
.class Lcom/huawei/openalliance/ad/ppskit/utils/s$3;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Landroid/location/LocationListener;

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/utils/s;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/utils/s;Landroid/location/LocationListener;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/s$3;->b:Lcom/huawei/openalliance/ad/ppskit/utils/s;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/utils/s$3;->a:Landroid/location/LocationListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    const-string v0, "AGSIJS"

    :try_start_2
    const-string v1, "remove loc list finally"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/s$3;->b:Lcom/huawei/openalliance/ad/ppskit/utils/s;

    const/4 v2, 0x1

    invoke-static {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/utils/s;->a(Lcom/huawei/openalliance/ad/ppskit/utils/s;I)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/s$3;->b:Lcom/huawei/openalliance/ad/ppskit/utils/s;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/utils/s$3;->a:Landroid/location/LocationListener;

    invoke-static {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/utils/s;->a(Lcom/huawei/openalliance/ad/ppskit/utils/s;Landroid/location/LocationListener;)V
    :try_end_14
    .catchall {:try_start_2 .. :try_end_14} :catchall_15

    return-void

    :catchall_15
    move-exception v1

    const-string v2, "get last loc err, "

    invoke-static {v2, v0, v1}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.utils.s.AnonymousClass4 (com.huawei.openalliance.ad.ppskit.utils.s$4)
.class Lcom/huawei/openalliance/ad/ppskit/utils/s$4;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/util/concurrent/Callable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/concurrent/Callable<",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic a:Landroid/content/Context;

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/utils/s;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/utils/s;Landroid/content/Context;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/s$4;->b:Lcom/huawei/openalliance/ad/ppskit/utils/s;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/utils/s$4;->a:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/s$4;->a:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/cn;->a(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public synthetic call()Ljava/lang/Object;
    .registers 2

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/s$4;->a()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class com.huawei.openalliance.ad.ppskit.utils.s.AnonymousClass5 (com.huawei.openalliance.ad.ppskit.utils.s$5)
.class Lcom/huawei/openalliance/ad/ppskit/utils/s$5;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lorg/json/JSONObject;

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/utils/s;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/utils/s;Lorg/json/JSONObject;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/s$5;->b:Lcom/huawei/openalliance/ad/ppskit/utils/s;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/utils/s$5;->a:Lorg/json/JSONObject;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    const-string v0, "javascript:"

    :try_start_2
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/s$5;->b:Lcom/huawei/openalliance/ad/ppskit/utils/s;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/s;->b(Lcom/huawei/openalliance/ad/ppskit/utils/s;)Ljava/lang/ref/WeakReference;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;

    if-eqz v1, :cond_49

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/utils/s$5;->b:Lcom/huawei/openalliance/ad/ppskit/utils/s;

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/s;->e()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/huawei/openalliance/ad/ppskit/utils/s;->a(Lcom/huawei/openalliance/ad/ppskit/utils/s;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_49

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->getWebView()Landroid/webkit/WebView;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/s;->e()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "("

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/s$5;->a:Lorg/json/JSONObject;

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ")"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V
    :try_end_46
    .catchall {:try_start_2 .. :try_end_46} :catchall_47

    return-void

    :catchall_47
    move-exception v0

    goto :goto_4a

    :cond_49
    return-void

    :goto_4a
    const-string v1, "AGSIJS"

    const-string v2, "call wenus err, "

    invoke-static {v2, v1, v0}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.utils.s.AnonymousClass6 (com.huawei.openalliance.ad.ppskit.utils.s$6)
.class Lcom/huawei/openalliance/ad/ppskit/utils/s$6;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lorg/json/JSONObject;

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/utils/s;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/utils/s;Lorg/json/JSONObject;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/s$6;->b:Lcom/huawei/openalliance/ad/ppskit/utils/s;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/utils/s$6;->a:Lorg/json/JSONObject;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    const-string v0, "javascript:"

    :try_start_2
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/s$6;->b:Lcom/huawei/openalliance/ad/ppskit/utils/s;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/s;->b(Lcom/huawei/openalliance/ad/ppskit/utils/s;)Ljava/lang/ref/WeakReference;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;

    if-eqz v1, :cond_4b

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/utils/s$6;->b:Lcom/huawei/openalliance/ad/ppskit/utils/s;

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/utils/s;->c(Lcom/huawei/openalliance/ad/ppskit/utils/s;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/huawei/openalliance/ad/ppskit/utils/s;->a(Lcom/huawei/openalliance/ad/ppskit/utils/s;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_4b

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->getWebView()Landroid/webkit/WebView;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/s$6;->b:Lcom/huawei/openalliance/ad/ppskit/utils/s;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/s;->c(Lcom/huawei/openalliance/ad/ppskit/utils/s;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "("

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/s$6;->a:Lorg/json/JSONObject;

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ")"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V
    :try_end_48
    .catchall {:try_start_2 .. :try_end_48} :catchall_49

    return-void

    :catchall_49
    move-exception v0

    goto :goto_4c

    :cond_4b
    return-void

    :goto_4c
    const-string v1, "AGSIJS"

    const-string v2, "call wenus err, "

    invoke-static {v2, v1, v0}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.utils.s.a (com.huawei.openalliance.ad.ppskit.utils.s$a)
.class Lcom/huawei/openalliance/ad/ppskit/utils/s$a;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/utils/ai$d;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# instance fields
.field private final a:Landroid/content/Context;

.field private b:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lcom/huawei/openalliance/ad/ppskit/utils/s;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/s;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/s$a;->a:Landroid/content/Context;

    new-instance p1, Ljava/lang/ref/WeakReference;

    invoke-direct {p1, p2}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/s$a;->b:Ljava/lang/ref/WeakReference;

    return-void
.end method


# virtual methods
.method public a()V
    .registers 4

    const-string v0, "accept loc auth"

    const-string v1, "AGSIJS"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    :try_start_7
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/s$a;->b:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/huawei/openalliance/ad/ppskit/utils/s;

    if-nez v0, :cond_17

    const-string v0, "object is null"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_17
    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/utils/s$a;->a:Landroid/content/Context;

    invoke-static {v0, v2}, Lcom/huawei/openalliance/ad/ppskit/utils/s;->a(Lcom/huawei/openalliance/ad/ppskit/utils/s;Landroid/content/Context;)V
    :try_end_1c
    .catchall {:try_start_7 .. :try_end_1c} :catchall_1d

    return-void

    :catchall_1d
    const-string v0, "loc diag err"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public b()V
    .registers 4

    const-string v0, "refuse loc auth"

    const-string v1, "AGSIJS"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    :try_start_7
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/s$a;->b:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/huawei/openalliance/ad/ppskit/utils/s;

    if-nez v0, :cond_17

    const-string v0, "object is null"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_17
    const/4 v2, 0x2

    invoke-static {v0, v2}, Lcom/huawei/openalliance/ad/ppskit/utils/s;->a(Lcom/huawei/openalliance/ad/ppskit/utils/s;I)V
    :try_end_1b
    .catchall {:try_start_7 .. :try_end_1b} :catchall_1c

    return-void

    :catchall_1c
    const-string v0, "loc diag err"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.utils.s.b (com.huawei.openalliance.ad.ppskit.utils.s$b)
.class Lcom/huawei/openalliance/ad/ppskit/utils/s$b;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/utils/ai$d;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "b"
.end annotation


# instance fields
.field private final a:Landroid/content/Context;

.field private b:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lcom/huawei/openalliance/ad/ppskit/utils/s;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/s;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/s$b;->a:Landroid/content/Context;

    new-instance p1, Ljava/lang/ref/WeakReference;

    invoke-direct {p1, p2}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/s$b;->b:Ljava/lang/ref/WeakReference;

    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/utils/s$b;)Landroid/content/Context;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/s$b;->a:Landroid/content/Context;

    return-object p0
.end method


# virtual methods
.method public a()V
    .registers 9

    const-string v0, "accept pn auth"

    const-string v1, "AGSIJS"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    const/4 v2, 0x1

    new-array v3, v2, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object v0, v3, v4

    const-string v0, "get num, start time:%s"

    invoke-static {v1, v0, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :try_start_1a
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/s$b;->b:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/huawei/openalliance/ad/ppskit/utils/s;

    if-nez v0, :cond_2a

    const-string v0, "object is null"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_2a
    new-instance v3, Lcom/huawei/openalliance/ad/ppskit/utils/s$b$1;

    invoke-direct {v3, p0}, Lcom/huawei/openalliance/ad/ppskit/utils/s$b$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/utils/s$b;)V

    const-string v5, ""

    const-wide/16 v6, 0x7d0

    invoke-static {v3, v6, v7, v5}, Lcom/huawei/openalliance/ad/ppskit/utils/dg;->a(Ljava/util/concurrent/Callable;JLjava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-static {v3}, Lcom/huawei/openalliance/ad/ppskit/utils/s;->a(Ljava/lang/String;)Ljava/lang/String;

    const-string v3, "get num, end time:%s"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    new-array v2, v2, [Ljava/lang/Object;

    aput-object v5, v2, v4

    invoke-static {v1, v3, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-static {v0, v4}, Lcom/huawei/openalliance/ad/ppskit/utils/s;->b(Lcom/huawei/openalliance/ad/ppskit/utils/s;I)V
    :try_end_50
    .catchall {:try_start_1a .. :try_end_50} :catchall_51

    return-void

    :catchall_51
    const-string v0, "pn diag err"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public b()V
    .registers 4

    const-string v0, "refuse num auth"

    const-string v1, "AGSIJS"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    :try_start_7
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/s$b;->b:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/huawei/openalliance/ad/ppskit/utils/s;

    if-nez v0, :cond_17

    const-string v0, "object is null"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_17
    const/4 v2, 0x2

    invoke-static {v0, v2}, Lcom/huawei/openalliance/ad/ppskit/utils/s;->b(Lcom/huawei/openalliance/ad/ppskit/utils/s;I)V
    :try_end_1b
    .catchall {:try_start_7 .. :try_end_1b} :catchall_1c

    return-void

    :catchall_1c
    const-string v0, "pn diag err"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.utils.s.b.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.utils.s$b$1)
.class Lcom/huawei/openalliance/ad/ppskit/utils/s$b$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/util/concurrent/Callable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/concurrent/Callable<",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/utils/s$b;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/utils/s$b;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/s$b$1;->a:Lcom/huawei/openalliance/ad/ppskit/utils/s$b;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/s$b$1;->a:Lcom/huawei/openalliance/ad/ppskit/utils/s$b;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/s$b;->a(Lcom/huawei/openalliance/ad/ppskit/utils/s$b;)Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/cn;->a(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public synthetic call()Ljava/lang/Object;
    .registers 2

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/s$b$1;->a()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
