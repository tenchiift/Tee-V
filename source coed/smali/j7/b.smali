###### Class j7.b (j7.b)
.class public final Lj7/b;
.super Ljava/lang/Object;


# static fields
.field public static final h:Lo7/b;

.field public static final i:Ljava/lang/Object;

.field public static j:Lj7/b;


# instance fields
.field public final a:Landroid/content/Context;

.field public final b:Lj7/l0;

.field public final c:Lj7/g;

.field public final d:Lj7/h0;

.field public final e:Lcom/google/android/gms/cast/framework/CastOptions;

.field public final f:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lj7/i;",
            ">;"
        }
    .end annotation
.end field

.field public final g:Lcom/google/android/gms/internal/cast/s5;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lo7/b;

    const-string v1, "CastContext"

    invoke-direct {v0, v1}, Lo7/b;-><init>(Ljava/lang/String;)V

    sput-object v0, Lj7/b;->h:Lo7/b;

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lj7/b;->i:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/google/android/gms/cast/framework/CastOptions;Ljava/util/List;Lcom/google/android/gms/internal/cast/g;)V
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lcom/google/android/gms/cast/framework/CastOptions;",
            "Ljava/util/List<",
            "Lj7/i;",
            ">;",
            "Lcom/google/android/gms/internal/cast/g;",
            ")V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lj7/x;
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lj7/b;->a:Landroid/content/Context;

    iput-object p2, p0, Lj7/b;->e:Lcom/google/android/gms/cast/framework/CastOptions;

    iput-object p3, p0, Lj7/b;->f:Ljava/util/List;

    iget-object v0, p2, Lcom/google/android/gms/cast/framework/CastOptions;->a:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1d

    new-instance v0, Lcom/google/android/gms/internal/cast/s5;

    invoke-direct {v0, p1, p2, p4}, Lcom/google/android/gms/internal/cast/s5;-><init>(Landroid/content/Context;Lcom/google/android/gms/cast/framework/CastOptions;Lcom/google/android/gms/internal/cast/g;)V

    iput-object v0, p0, Lj7/b;->g:Lcom/google/android/gms/internal/cast/s5;

    goto :goto_20

    :cond_1d
    const/4 p1, 0x0

    iput-object p1, p0, Lj7/b;->g:Lcom/google/android/gms/internal/cast/s5;

    :goto_20
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iget-object v0, p0, Lj7/b;->g:Lcom/google/android/gms/internal/cast/s5;

    if-eqz v0, :cond_30

    iget-object v1, v0, Lj7/i;->b:Ljava/lang/String;

    iget-object v0, v0, Lj7/i;->c:Lj7/a0;

    invoke-virtual {p1, v1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_30
    if-eqz p3, :cond_6c

    invoke-interface {p3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p3

    :goto_36
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_6c

    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lj7/i;

    const-string v1, "Additional SessionProvider must not be null."

    invoke-static {v0, v1}, Lt7/g;->g(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v1, v0, Lj7/i;->b:Ljava/lang/String;

    const-string v2, "Category for SessionProvider must not be null or empty string."

    invoke-static {v1, v2}, Lt7/g;->d(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p1, v1}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    const-string v3, "SessionProvider for category "

    const-string v4, " already added"

    invoke-static {v3, v1, v4}, La0/a;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-nez v2, :cond_62

    iget-object v0, v0, Lj7/i;->c:Lj7/a0;

    invoke-virtual {p1, v1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_36

    :cond_62
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_6c
    :try_start_6c
    iget-object p3, p0, Lj7/b;->a:Landroid/content/Context;

    invoke-static {p3}, Lcom/google/android/gms/internal/cast/a4;->a(Landroid/content/Context;)Lcom/google/android/gms/internal/cast/e7;

    move-result-object v0

    invoke-virtual {p3}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p3

    new-instance v1, Lz7/b;

    invoke-direct {v1, p3}, Lz7/b;-><init>(Ljava/lang/Object;)V

    invoke-interface {v0, v1, p2, p4, p1}, Lcom/google/android/gms/internal/cast/e7;->D(Lz7/b;Lcom/google/android/gms/cast/framework/CastOptions;Lcom/google/android/gms/internal/cast/g;Ljava/util/HashMap;)Lj7/l0;

    move-result-object p1
    :try_end_7f
    .catch Landroid/os/RemoteException; {:try_start_6c .. :try_end_7f} :catch_130

    iput-object p1, p0, Lj7/b;->b:Lj7/l0;

    :try_start_81
    invoke-interface {p1}, Lj7/l0;->i()Lj7/m;

    move-result-object p2
    :try_end_85
    .catch Landroid/os/RemoteException; {:try_start_81 .. :try_end_85} :catch_127

    new-instance p3, Lj7/h0;

    invoke-direct {p3, p2}, Lj7/h0;-><init>(Lj7/m;)V

    iput-object p3, p0, Lj7/b;->d:Lj7/h0;

    :try_start_8c
    invoke-interface {p1}, Lj7/l0;->g()Lj7/u;

    move-result-object p1
    :try_end_90
    .catch Landroid/os/RemoteException; {:try_start_8c .. :try_end_90} :catch_11e

    new-instance p2, Lj7/g;

    iget-object p3, p0, Lj7/b;->a:Landroid/content/Context;

    invoke-direct {p2, p1, p3}, Lj7/g;-><init>(Lj7/u;Landroid/content/Context;)V

    iput-object p2, p0, Lj7/b;->c:Lj7/g;

    new-instance p1, Lo7/z;

    invoke-direct {p1, p3}, Lo7/z;-><init>(Landroid/content/Context;)V

    const-string p1, "PrecacheManager"

    const-string p3, "The log tag cannot be null or empty."

    invoke-static {p1, p3}, Lt7/g;->d(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p4, Lcom/google/android/gms/internal/cast/g;->c:Lcom/google/android/gms/internal/cast/i;

    if-eqz p1, :cond_ab

    iput-object p2, p1, Lcom/google/android/gms/internal/cast/i;->c:Lj7/g;

    :cond_ab
    iget-object p1, p0, Lj7/b;->a:Landroid/content/Context;

    new-instance p2, Lo7/z;

    invoke-direct {p2, p1}, Lo7/z;-><init>(Landroid/content/Context;)V

    const-string p1, "com.google.android.gms.cast.FLAG_FIRELOG_UPLOAD_MODE"

    const-string p3, "com.google.android.gms.cast.FLAG_CLIENT_FEATURE_USAGE_ANALYTICS_ENABLED"

    const-string p4, "com.google.android.gms.cast.FLAG_CLIENT_SESSION_ANALYTICS_ENABLED"

    filled-new-array {p4, p1, p3}, [Ljava/lang/String;

    move-result-object p1

    invoke-static {}, Lcom/google/android/gms/common/api/internal/m;->a()Lcom/google/android/gms/common/api/internal/m$a;

    move-result-object p3

    new-instance p4, Lo7/t;

    invoke-direct {p4, p2, p1}, Lo7/t;-><init>(Lo7/z;[Ljava/lang/String;)V

    iput-object p4, p3, Lcom/google/android/gms/common/api/internal/m$a;->a:Lcom/google/android/gms/common/api/internal/l;

    const/4 p1, 0x1

    new-array p4, p1, [Lcom/google/android/gms/common/Feature;

    sget-object v0, Li7/m;->b:Lcom/google/android/gms/common/Feature;

    const/4 v1, 0x0

    aput-object v0, p4, v1

    iput-object p4, p3, Lcom/google/android/gms/common/api/internal/m$a;->c:[Lcom/google/android/gms/common/Feature;

    iput-boolean v1, p3, Lcom/google/android/gms/common/api/internal/m$a;->b:Z

    const/16 p4, 0x20e9

    iput p4, p3, Lcom/google/android/gms/common/api/internal/m$a;->d:I

    invoke-virtual {p3}, Lcom/google/android/gms/common/api/internal/m$a;->a()Lcom/google/android/gms/common/api/internal/r0;

    move-result-object p3

    invoke-virtual {p2, v1, p3}, Lr7/c;->c(ILcom/google/android/gms/common/api/internal/r0;)Lcom/google/android/gms/tasks/Task;

    move-result-object p2

    new-instance p3, Landroidx/appcompat/app/m;

    invoke-direct {p3, p0}, Landroidx/appcompat/app/m;-><init>(Ljava/lang/Object;)V

    invoke-virtual {p2, p3}, Lcom/google/android/gms/tasks/Task;->addOnSuccessListener(Lcom/google/android/gms/tasks/OnSuccessListener;)Lcom/google/android/gms/tasks/Task;

    iget-object p2, p0, Lj7/b;->a:Landroid/content/Context;

    new-instance p3, Lo7/z;

    invoke-direct {p3, p2}, Lo7/z;-><init>(Landroid/content/Context;)V

    const-string p2, "com.google.android.gms.cast.MAP_CAST_STATUS_CODES_TO_CAST_REASON_CODES"

    filled-new-array {p2}, [Ljava/lang/String;

    move-result-object p2

    invoke-static {}, Lcom/google/android/gms/common/api/internal/m;->a()Lcom/google/android/gms/common/api/internal/m$a;

    move-result-object p4

    new-instance v0, Lo7/u;

    invoke-direct {v0, p3, p2}, Lo7/u;-><init>(Lo7/z;[Ljava/lang/String;)V

    iput-object v0, p4, Lcom/google/android/gms/common/api/internal/m$a;->a:Lcom/google/android/gms/common/api/internal/l;

    new-array p2, p1, [Lcom/google/android/gms/common/Feature;

    sget-object v0, Li7/m;->d:Lcom/google/android/gms/common/Feature;

    aput-object v0, p2, v1

    iput-object p2, p4, Lcom/google/android/gms/common/api/internal/m$a;->c:[Lcom/google/android/gms/common/Feature;

    iput-boolean v1, p4, Lcom/google/android/gms/common/api/internal/m$a;->b:Z

    const/16 p2, 0x20eb

    iput p2, p4, Lcom/google/android/gms/common/api/internal/m$a;->d:I

    invoke-virtual {p4}, Lcom/google/android/gms/common/api/internal/m$a;->a()Lcom/google/android/gms/common/api/internal/r0;

    move-result-object p2

    invoke-virtual {p3, v1, p2}, Lr7/c;->c(ILcom/google/android/gms/common/api/internal/r0;)Lcom/google/android/gms/tasks/Task;

    move-result-object p2

    new-instance p3, Led/z;

    invoke-direct {p3, p0, p1}, Led/z;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {p2, p3}, Lcom/google/android/gms/tasks/Task;->addOnSuccessListener(Lcom/google/android/gms/tasks/OnSuccessListener;)Lcom/google/android/gms/tasks/Task;

    return-void

    :catch_11e
    move-exception p1

    new-instance p2, Ljava/lang/IllegalStateException;

    const-string p3, "Failed to call getSessionManagerImpl"

    invoke-direct {p2, p3, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p2

    :catch_127
    move-exception p1

    new-instance p2, Ljava/lang/IllegalStateException;

    const-string p3, "Failed to call getDiscoveryManagerImpl"

    invoke-direct {p2, p3, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p2

    :catch_130
    move-exception p1

    new-instance p2, Ljava/lang/IllegalStateException;

    const-string p3, "Failed to call newCastContextImpl"

    invoke-direct {p2, p3, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p2
.end method

.method public static c(Landroid/content/Context;)Lj7/b;
    .registers 7
    .param p0    # Landroid/content/Context;
        .annotation build Landroidx/annotation/RecentlyNonNull;
        .end annotation
    .end param
    .annotation build Landroidx/annotation/RecentlyNonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalStateException;
        }
    .end annotation

    const-string v0, "Must be called from the main thread."

    invoke-static {v0}, Lt7/g;->b(Ljava/lang/String;)V

    sget-object v0, Lj7/b;->j:Lj7/b;

    if-nez v0, :cond_46

    sget-object v0, Lj7/b;->i:Ljava/lang/Object;

    monitor-enter v0

    :try_start_c
    sget-object v1, Lj7/b;->j:Lj7/b;

    if-nez v1, :cond_42

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lj7/b;->e(Landroid/content/Context;)Lj7/d;

    move-result-object v1

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    invoke-interface {v1, v2}, Lj7/d;->getCastOptions(Landroid/content/Context;)Lcom/google/android/gms/cast/framework/CastOptions;

    move-result-object v2

    new-instance v3, Lcom/google/android/gms/internal/cast/g;

    invoke-static {p0}, Landroidx/mediarouter/media/w;->c(Landroid/content/Context;)Landroidx/mediarouter/media/w;

    move-result-object v4

    invoke-direct {v3, v4, v2}, Lcom/google/android/gms/internal/cast/g;-><init>(Landroidx/mediarouter/media/w;Lcom/google/android/gms/cast/framework/CastOptions;)V
    :try_end_29
    .catchall {:try_start_c .. :try_end_29} :catchall_39

    :try_start_29
    new-instance v4, Lj7/b;

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v5

    invoke-interface {v1, v5}, Lj7/d;->getAdditionalSessionProviders(Landroid/content/Context;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v4, p0, v2, v1, v3}, Lj7/b;-><init>(Landroid/content/Context;Lcom/google/android/gms/cast/framework/CastOptions;Ljava/util/List;Lcom/google/android/gms/internal/cast/g;)V

    sput-object v4, Lj7/b;->j:Lj7/b;
    :try_end_38
    .catch Lj7/x; {:try_start_29 .. :try_end_38} :catch_3b
    .catchall {:try_start_29 .. :try_end_38} :catchall_39

    goto :goto_42

    :catchall_39
    move-exception p0

    goto :goto_44

    :catch_3b
    move-exception p0

    :try_start_3c
    new-instance v1, Ljava/lang/RuntimeException;

    invoke-direct {v1, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v1

    :cond_42
    :goto_42
    monitor-exit v0

    goto :goto_46

    :goto_44
    monitor-exit v0
    :try_end_45
    .catchall {:try_start_3c .. :try_end_45} :catchall_39

    throw p0

    :cond_46
    :goto_46
    sget-object p0, Lj7/b;->j:Lj7/b;

    return-object p0
.end method

.method public static d(Landroid/content/Context;)Lj7/b;
    .registers 4
    .param p0    # Landroid/content/Context;
        .annotation build Landroidx/annotation/RecentlyNonNull;
        .end annotation
    .end param
    .annotation build Landroidx/annotation/RecentlyNullable;
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalStateException;
        }
    .end annotation

    const-string v0, "Must be called from the main thread."

    invoke-static {v0}, Lt7/g;->b(Ljava/lang/String;)V

    :try_start_5
    invoke-static {p0}, Lj7/b;->c(Landroid/content/Context;)Lj7/b;

    move-result-object p0
    :try_end_9
    .catch Ljava/lang/RuntimeException; {:try_start_5 .. :try_end_9} :catch_a

    return-object p0

    :catch_a
    move-exception p0

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p0, v0, v1

    sget-object p0, Lj7/b;->h:Lo7/b;

    iget-object v1, p0, Lo7/b;->a:Ljava/lang/String;

    const-string v2, "Failed to load module from Google Play services. Cast will not work properly. Might due to outdated Google Play services. Ignoring this failure silently."

    invoke-virtual {p0, v2, v0}, Lo7/b;->d(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return-object p0
.end method

.method public static e(Landroid/content/Context;)Lj7/d;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalStateException;
        }
    .end annotation

    :try_start_0
    invoke-static {p0}, Ly7/c;->a(Landroid/content/Context;)Ly7/b;

    move-result-object v0

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0
    :try_end_8
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_8} :catch_52
    .catch Ljava/lang/ClassNotFoundException; {:try_start_0 .. :try_end_8} :catch_52
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_8} :catch_52
    .catch Ljava/lang/InstantiationException; {:try_start_0 .. :try_end_8} :catch_52
    .catch Ljava/lang/IllegalAccessException; {:try_start_0 .. :try_end_8} :catch_52
    .catch Ljava/lang/NoSuchMethodException; {:try_start_0 .. :try_end_8} :catch_52
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_0 .. :try_end_8} :catch_52

    :try_start_8
    iget-object v0, v0, Ly7/b;->a:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    const/16 v1, 0x80

    invoke-virtual {v0, p0, v1}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object p0
    :try_end_14
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_8 .. :try_end_14} :catch_52
    .catch Ljava/lang/ClassNotFoundException; {:try_start_8 .. :try_end_14} :catch_50
    .catch Ljava/lang/NullPointerException; {:try_start_8 .. :try_end_14} :catch_4e
    .catch Ljava/lang/InstantiationException; {:try_start_8 .. :try_end_14} :catch_4c
    .catch Ljava/lang/IllegalAccessException; {:try_start_8 .. :try_end_14} :catch_4a
    .catch Ljava/lang/NoSuchMethodException; {:try_start_8 .. :try_end_14} :catch_48
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_8 .. :try_end_14} :catch_46

    :try_start_14
    iget-object p0, p0, Landroid/content/pm/ApplicationInfo;->metaData:Landroid/os/Bundle;

    if-nez p0, :cond_20

    sget-object v0, Lj7/b;->h:Lo7/b;

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {v0, v1}, Lo7/b;->c([Ljava/lang/Object;)V

    :cond_20
    const-string v0, "com.google.android.gms.cast.framework.OPTIONS_PROVIDER_CLASS_NAME"

    invoke-virtual {p0, v0}, Landroid/os/BaseBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_3e

    invoke-static {p0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p0

    const-class v0, Lj7/d;

    invoke-virtual {p0, v0}, Ljava/lang/Class;->asSubclass(Ljava/lang/Class;)Ljava/lang/Class;

    move-result-object p0

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Ljava/lang/Class;->getDeclaredConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lj7/d;

    return-object p0

    :cond_3e
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "The fully qualified name of the implementation of OptionsProvider must be provided as a metadata in the AndroidManifest.xml with key com.google.android.gms.cast.framework.OPTIONS_PROVIDER_CLASS_NAME."

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_46
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_14 .. :try_end_46} :catch_52
    .catch Ljava/lang/ClassNotFoundException; {:try_start_14 .. :try_end_46} :catch_52
    .catch Ljava/lang/NullPointerException; {:try_start_14 .. :try_end_46} :catch_52
    .catch Ljava/lang/InstantiationException; {:try_start_14 .. :try_end_46} :catch_52
    .catch Ljava/lang/IllegalAccessException; {:try_start_14 .. :try_end_46} :catch_52
    .catch Ljava/lang/NoSuchMethodException; {:try_start_14 .. :try_end_46} :catch_52
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_14 .. :try_end_46} :catch_52

    :catch_46
    move-exception p0

    goto :goto_53

    :catch_48
    move-exception p0

    goto :goto_53

    :catch_4a
    move-exception p0

    goto :goto_53

    :catch_4c
    move-exception p0

    goto :goto_53

    :catch_4e
    move-exception p0

    goto :goto_53

    :catch_50
    move-exception p0

    goto :goto_53

    :catch_52
    move-exception p0

    :goto_53
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Failed to initialize CastContext."

    invoke-direct {v0, v1, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0
.end method


# virtual methods
.method public final a(Lc5/o;)V
    .registers 6
    .param p1    # Lc5/o;
        .annotation build Landroidx/annotation/RecentlyNonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalStateException;,
            Ljava/lang/NullPointerException;
        }
    .end annotation

    const-string v0, "Must be called from the main thread."

    invoke-static {v0}, Lt7/g;->b(Ljava/lang/String;)V

    iget-object v0, p0, Lj7/b;->c:Lj7/g;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :try_start_a
    iget-object v0, v0, Lj7/g;->a:Lj7/u;

    new-instance v1, Lj7/g0;

    invoke-direct {v1, p1}, Lj7/g0;-><init>(Lc5/o;)V

    invoke-interface {v0, v1}, Lj7/u;->v0(Lj7/g0;)V
    :try_end_14
    .catch Landroid/os/RemoteException; {:try_start_a .. :try_end_14} :catch_15

    return-void

    :catch_15
    sget-object p1, Lj7/g;->c:Lo7/b;

    const-class v0, Lj7/u;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/Object;

    const-string v2, "addCastStateListener"

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const/4 v2, 0x1

    aput-object v0, v1, v2

    const-string v0, "Unable to call %s on %s."

    invoke-virtual {p1, v0, v1}, Lo7/b;->b(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method public final b()Lj7/g;
    .registers 2
    .annotation build Landroidx/annotation/RecentlyNonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalStateException;
        }
    .end annotation

    const-string v0, "Must be called from the main thread."

    invoke-static {v0}, Lt7/g;->b(Ljava/lang/String;)V

    iget-object v0, p0, Lj7/b;->c:Lj7/g;

    return-object v0
.end method
