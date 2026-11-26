###### Class com.huawei.openalliance.ad.utils.ae (com.huawei.openalliance.ad.utils.ae)
.class public Lcom/huawei/openalliance/ad/utils/ae;
.super Ljava/lang/Object;


# static fields
.field private static final B:J = 0x1388L

.field private static final I:Ljava/lang/String; = "LocationUtils"

.field private static final Z:J = 0x7530L


# instance fields
.field private C:Lcom/huawei/hms/location/FusedLocationProviderClient;

.field Code:Lcom/huawei/hms/location/LocationCallback;

.field private volatile F:Z

.field private S:Lcom/huawei/openalliance/ad/utils/ae$a;

.field V:Lcom/huawei/hms/location/LocationRequest;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/utils/ae$a;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/utils/ae;->F:Z

    if-eqz p1, :cond_33

    if-nez p2, :cond_b

    goto :goto_33

    :cond_b
    iput-object p2, p0, Lcom/huawei/openalliance/ad/utils/ae;->S:Lcom/huawei/openalliance/ad/utils/ae$a;

    invoke-static {p1}, Lcom/huawei/hms/location/LocationServices;->getFusedLocationProviderClient(Landroid/content/Context;)Lcom/huawei/hms/location/FusedLocationProviderClient;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/utils/ae;->C:Lcom/huawei/hms/location/FusedLocationProviderClient;

    new-instance p1, Lcom/huawei/hms/location/LocationRequest;

    invoke-direct {p1}, Lcom/huawei/hms/location/LocationRequest;-><init>()V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/utils/ae;->V:Lcom/huawei/hms/location/LocationRequest;

    const/16 v0, 0x64

    invoke-virtual {p1, v0}, Lcom/huawei/hms/location/LocationRequest;->setPriority(I)Lcom/huawei/hms/location/LocationRequest;

    iget-object p1, p0, Lcom/huawei/openalliance/ad/utils/ae;->V:Lcom/huawei/hms/location/LocationRequest;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lcom/huawei/hms/location/LocationRequest;->setNumUpdates(I)Lcom/huawei/hms/location/LocationRequest;

    iget-object p1, p0, Lcom/huawei/openalliance/ad/utils/ae;->V:Lcom/huawei/hms/location/LocationRequest;

    const-wide/16 v0, 0x1388

    invoke-virtual {p1, v0, v1}, Lcom/huawei/hms/location/LocationRequest;->setInterval(J)Lcom/huawei/hms/location/LocationRequest;

    new-instance p1, Lcom/huawei/openalliance/ad/utils/ae$1;

    invoke-direct {p1, p0, p2}, Lcom/huawei/openalliance/ad/utils/ae$1;-><init>(Lcom/huawei/openalliance/ad/utils/ae;Lcom/huawei/openalliance/ad/utils/ae$a;)V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/utils/ae;->Code:Lcom/huawei/hms/location/LocationCallback;

    :cond_33
    :goto_33
    return-void
.end method

.method public static synthetic Code(Lcom/huawei/openalliance/ad/utils/ae;)Lcom/huawei/openalliance/ad/utils/ae$a;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/utils/ae;->S:Lcom/huawei/openalliance/ad/utils/ae$a;

    return-object p0
.end method

.method public static synthetic Code(Lcom/huawei/openalliance/ad/utils/ae;Z)Z
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/utils/ae;->F:Z

    return p1
.end method

.method public static synthetic I(Lcom/huawei/openalliance/ad/utils/ae;)V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/utils/ae;->V()V

    return-void
.end method

.method private V()V
    .registers 7

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/utils/ae;->F:Z

    if-eqz v0, :cond_5

    return-void

    :cond_5
    :try_start_5
    iget-object v0, p0, Lcom/huawei/openalliance/ad/utils/ae;->C:Lcom/huawei/hms/location/FusedLocationProviderClient;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/utils/ae;->Code:Lcom/huawei/hms/location/LocationCallback;

    invoke-virtual {v0, v1}, Lcom/huawei/hms/location/FusedLocationProviderClient;->removeLocationUpdates(Lcom/huawei/hms/location/LocationCallback;)Lcom/huawei/hmf/tasks/Task;

    move-result-object v0

    new-instance v1, Lcom/huawei/openalliance/ad/utils/ae$6;

    invoke-direct {v1, p0}, Lcom/huawei/openalliance/ad/utils/ae$6;-><init>(Lcom/huawei/openalliance/ad/utils/ae;)V

    move-object v2, v0

    check-cast v2, Lfa/f;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v3, Lea/e;->c:Lea/e;

    iget-object v4, v3, Lea/e;->b:Lfa/a$a;

    new-instance v5, Lfa/e;

    invoke-direct {v5, v4, v1}, Lfa/e;-><init>(Lfa/a$a;Lea/c;)V

    invoke-virtual {v2, v5}, Lfa/f;->e(Lea/a;)V

    new-instance v1, Lcom/huawei/openalliance/ad/utils/ae$5;

    invoke-direct {v1, p0}, Lcom/huawei/openalliance/ad/utils/ae$5;-><init>(Lcom/huawei/openalliance/ad/utils/ae;)V

    check-cast v0, Lfa/f;

    iget-object v2, v3, Lea/e;->b:Lfa/a$a;

    new-instance v3, Lfa/c;

    invoke-direct {v3, v2, v1}, Lfa/c;-><init>(Lfa/a$a;Lea/b;)V

    invoke-virtual {v0, v3}, Lfa/f;->e(Lea/a;)V
    :try_end_35
    .catchall {:try_start_5 .. :try_end_35} :catchall_36

    return-void

    :catchall_36
    move-exception v0

    const-string v1, "LocationUtils"

    const-string v2, "loc_tag removeLocationUpdates encounter exception:"

    invoke-static {v2, v1, v0}, Landroidx/appcompat/widget/x;->g(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public static synthetic V(Lcom/huawei/openalliance/ad/utils/ae;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/huawei/openalliance/ad/utils/ae;->F:Z

    return p0
.end method


# virtual methods
.method public Code()V
    .registers 7

    iget-object v0, p0, Lcom/huawei/openalliance/ad/utils/ae;->C:Lcom/huawei/hms/location/FusedLocationProviderClient;

    if-nez v0, :cond_5

    return-void

    :cond_5
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/utils/ae;->F:Z

    iget-object v0, p0, Lcom/huawei/openalliance/ad/utils/ae;->C:Lcom/huawei/hms/location/FusedLocationProviderClient;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/utils/ae;->V:Lcom/huawei/hms/location/LocationRequest;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/utils/ae;->Code:Lcom/huawei/hms/location/LocationCallback;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v3

    invoke-virtual {v0, v1, v2, v3}, Lcom/huawei/hms/location/FusedLocationProviderClient;->requestLocationUpdates(Lcom/huawei/hms/location/LocationRequest;Lcom/huawei/hms/location/LocationCallback;Landroid/os/Looper;)Lcom/huawei/hmf/tasks/Task;

    move-result-object v0

    new-instance v1, Lcom/huawei/openalliance/ad/utils/ae$3;

    invoke-direct {v1, p0}, Lcom/huawei/openalliance/ad/utils/ae$3;-><init>(Lcom/huawei/openalliance/ad/utils/ae;)V

    move-object v2, v0

    check-cast v2, Lfa/f;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v3, Lea/e;->c:Lea/e;

    iget-object v4, v3, Lea/e;->b:Lfa/a$a;

    new-instance v5, Lfa/e;

    invoke-direct {v5, v4, v1}, Lfa/e;-><init>(Lfa/a$a;Lea/c;)V

    invoke-virtual {v2, v5}, Lfa/f;->e(Lea/a;)V

    new-instance v1, Lcom/huawei/openalliance/ad/utils/ae$2;

    invoke-direct {v1, p0}, Lcom/huawei/openalliance/ad/utils/ae$2;-><init>(Lcom/huawei/openalliance/ad/utils/ae;)V

    check-cast v0, Lfa/f;

    iget-object v2, v3, Lea/e;->b:Lfa/a$a;

    new-instance v3, Lfa/c;

    invoke-direct {v3, v2, v1}, Lfa/c;-><init>(Lfa/a$a;Lea/b;)V

    invoke-virtual {v0, v3}, Lfa/f;->e(Lea/a;)V

    new-instance v0, Lcom/huawei/openalliance/ad/utils/ae$4;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/utils/ae$4;-><init>(Lcom/huawei/openalliance/ad/utils/ae;)V

    const-wide/16 v1, 0x7530

    invoke-static {v0, v1, v2}, Lcom/huawei/openalliance/ad/utils/bd;->Code(Ljava/lang/Runnable;J)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.utils.ae.AnonymousClass1 (com.huawei.openalliance.ad.utils.ae$1)
.class Lcom/huawei/openalliance/ad/utils/ae$1;
.super Lcom/huawei/hms/location/LocationCallback;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/utils/ae$a;

.field final synthetic V:Lcom/huawei/openalliance/ad/utils/ae;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/utils/ae;Lcom/huawei/openalliance/ad/utils/ae$a;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/utils/ae$1;->V:Lcom/huawei/openalliance/ad/utils/ae;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/utils/ae$1;->Code:Lcom/huawei/openalliance/ad/utils/ae$a;

    invoke-direct {p0}, Lcom/huawei/hms/location/LocationCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onLocationAvailability(Lcom/huawei/hms/location/LocationAvailability;)V
    .registers 4

    if-eqz p1, :cond_17

    invoke-virtual {p1}, Lcom/huawei/hms/location/LocationAvailability;->isLocationAvailable()Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    const-string p1, "LocationUtils"

    const-string v1, "loc_tag onLocationResult onLocationAvailability isLocationAvailable: %s"

    invoke-static {p1, v1, v0}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_17
    return-void
.end method

.method public onLocationResult(Lcom/huawei/hms/location/LocationResult;)V
    .registers 6

    const-string v0, "loc_tag getLocationByKit onLocationResult-callback"

    const-string v1, "LocationUtils"

    invoke-static {v1, v0}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz p1, :cond_65

    invoke-virtual {p1}, Lcom/huawei/hms/location/LocationResult;->getLocations()Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/ad;->Code(Ljava/util/Collection;)Z

    move-result v0

    if-nez v0, :cond_5a

    invoke-virtual {p1}, Lcom/huawei/hms/location/LocationResult;->getLocations()Ljava/util/List;

    move-result-object p1

    const/4 v0, 0x0

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/location/Location;

    if-eqz p1, :cond_57

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "loc_tag getLocationByKit onLocationResult-callback lat = "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/location/Location;->getLatitude()D

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/String;->valueOf(D)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/huawei/openalliance/ad/utils/bf;->Code(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", lon = "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Landroid/location/Location;->getLongitude()D

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/String;->valueOf(D)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/huawei/openalliance/ad/utils/bf;->Code(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/utils/ae$1;->Code:Lcom/huawei/openalliance/ad/utils/ae$a;

    invoke-interface {v0, p1}, Lcom/huawei/openalliance/ad/utils/ae$a;->Code(Landroid/location/Location;)V

    goto :goto_68

    :cond_57
    const-string p1, "loc_tag getLocationByKit onLocationResult-callback location is null"

    goto :goto_5c

    :cond_5a
    const-string p1, "loc_tag getLocationByKit onLocationResult-callback getLocations() is wrong"

    :goto_5c
    invoke-static {v1, p1}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/utils/ae$1;->Code:Lcom/huawei/openalliance/ad/utils/ae$a;

    invoke-interface {p1}, Lcom/huawei/openalliance/ad/utils/ae$a;->Code()V

    goto :goto_68

    :cond_65
    const-string p1, "loc_tag getLocationByKit onLocationResult-callback is null"

    goto :goto_5c

    :goto_68
    iget-object p1, p0, Lcom/huawei/openalliance/ad/utils/ae$1;->V:Lcom/huawei/openalliance/ad/utils/ae;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/utils/ae;->Code(Lcom/huawei/openalliance/ad/utils/ae;Z)Z

    return-void
.end method

###### Class com.huawei.openalliance.ad.utils.ae.AnonymousClass2 (com.huawei.openalliance.ad.utils.ae$2)
.class Lcom/huawei/openalliance/ad/utils/ae$2;
.super Ljava/lang/Object;

# interfaces
.implements Lea/b;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/utils/ae;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/utils/ae;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/utils/ae$2;->Code:Lcom/huawei/openalliance/ad/utils/ae;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFailure(Ljava/lang/Exception;)V
    .registers 3

    const-string p1, "LocationUtils"

    const-string v0, "loc_tag requestLocationUpdates onFailure"

    invoke-static {p1, v0}, Lcom/huawei/hms/ads/ex;->Z(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/utils/ae$2;->Code:Lcom/huawei/openalliance/ad/utils/ae;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/utils/ae;->Code(Lcom/huawei/openalliance/ad/utils/ae;)Lcom/huawei/openalliance/ad/utils/ae$a;

    move-result-object p1

    invoke-interface {p1}, Lcom/huawei/openalliance/ad/utils/ae$a;->Code()V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/utils/ae$2;->Code:Lcom/huawei/openalliance/ad/utils/ae;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/utils/ae;->Code(Lcom/huawei/openalliance/ad/utils/ae;Z)Z

    return-void
.end method

###### Class com.huawei.openalliance.ad.utils.ae.AnonymousClass3 (com.huawei.openalliance.ad.utils.ae$3)
.class Lcom/huawei/openalliance/ad/utils/ae$3;
.super Ljava/lang/Object;

# interfaces
.implements Lea/c;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lea/c<",
        "Ljava/lang/Void;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/utils/ae;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/utils/ae;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/utils/ae$3;->Code:Lcom/huawei/openalliance/ad/utils/ae;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public Code(Ljava/lang/Void;)V
    .registers 3

    const-string p1, "LocationUtils"

    const-string v0, "loc_tag requestLocationUpdates onSuccess"

    invoke-static {p1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public synthetic onSuccess(Ljava/lang/Object;)V
    .registers 2

    check-cast p1, Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/utils/ae$3;->Code(Ljava/lang/Void;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.utils.ae.AnonymousClass4 (com.huawei.openalliance.ad.utils.ae$4)
.class Lcom/huawei/openalliance/ad/utils/ae$4;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/utils/ae;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/utils/ae;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/utils/ae$4;->Code:Lcom/huawei/openalliance/ad/utils/ae;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/utils/ae$4;->Code:Lcom/huawei/openalliance/ad/utils/ae;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/ae;->V(Lcom/huawei/openalliance/ad/utils/ae;)Z

    move-result v0

    if-nez v0, :cond_d

    iget-object v0, p0, Lcom/huawei/openalliance/ad/utils/ae$4;->Code:Lcom/huawei/openalliance/ad/utils/ae;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/ae;->I(Lcom/huawei/openalliance/ad/utils/ae;)V

    :cond_d
    return-void
.end method

###### Class com.huawei.openalliance.ad.utils.ae.AnonymousClass5 (com.huawei.openalliance.ad.utils.ae$5)
.class Lcom/huawei/openalliance/ad/utils/ae$5;
.super Ljava/lang/Object;

# interfaces
.implements Lea/b;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/utils/ae;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/utils/ae;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/utils/ae$5;->Code:Lcom/huawei/openalliance/ad/utils/ae;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFailure(Ljava/lang/Exception;)V
    .registers 5

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    const-string p1, "LocationUtils"

    const-string v2, "loc_tag removeLocationUpdates onFailure:%s"

    invoke-static {p1, v2, v0}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/utils/ae$5;->Code:Lcom/huawei/openalliance/ad/utils/ae;

    invoke-static {p1, v1}, Lcom/huawei/openalliance/ad/utils/ae;->Code(Lcom/huawei/openalliance/ad/utils/ae;Z)Z

    return-void
.end method

###### Class com.huawei.openalliance.ad.utils.ae.AnonymousClass6 (com.huawei.openalliance.ad.utils.ae$6)
.class Lcom/huawei/openalliance/ad/utils/ae$6;
.super Ljava/lang/Object;

# interfaces
.implements Lea/c;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lea/c<",
        "Ljava/lang/Void;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/utils/ae;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/utils/ae;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/utils/ae$6;->Code:Lcom/huawei/openalliance/ad/utils/ae;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public Code(Ljava/lang/Void;)V
    .registers 3

    const-string p1, "LocationUtils"

    const-string v0, "loc_tag removeLocationUpdates onSuccess"

    invoke-static {p1, v0}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/utils/ae$6;->Code:Lcom/huawei/openalliance/ad/utils/ae;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/utils/ae;->Code(Lcom/huawei/openalliance/ad/utils/ae;Z)Z

    return-void
.end method

.method public synthetic onSuccess(Ljava/lang/Object;)V
    .registers 2

    check-cast p1, Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/utils/ae$6;->Code(Ljava/lang/Void;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.utils.ae.a (com.huawei.openalliance.ad.utils.ae$a)
.class public interface abstract Lcom/huawei/openalliance/ad/utils/ae$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "a"
.end annotation


# virtual methods
.method public abstract Code()V
.end method

.method public abstract Code(Landroid/location/Location;)V
.end method
