###### Class com.google.android.gms.internal.cast.a4 (com.google.android.gms.internal.cast.a4)
.class public final Lcom/google/android/gms/internal/cast/a4;
.super Ljava/lang/Object;


# static fields
.field public static final a:Lo7/b;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lo7/b;

    const-string v1, "CastDynamiteModule"

    invoke-direct {v0, v1}, Lo7/b;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/google/android/gms/internal/cast/a4;->a:Lo7/b;

    return-void
.end method

.method public static a(Landroid/content/Context;)Lcom/google/android/gms/internal/cast/e7;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lj7/x;
        }
    .end annotation

    const-string v0, "com.google.android.gms.cast.framework.internal.ICastDynamiteModule"

    :try_start_2
    sget-object v1, Lcom/google/android/gms/dynamite/DynamiteModule;->b:Lcom/google/android/gms/dynamite/b;

    const-string v2, "com.google.android.gms.cast.framework.dynamite"

    invoke-static {p0, v1, v2}, Lcom/google/android/gms/dynamite/DynamiteModule;->a(Landroid/content/Context;Lcom/google/android/gms/dynamite/DynamiteModule$b;Ljava/lang/String;)Lcom/google/android/gms/dynamite/DynamiteModule;

    move-result-object p0

    const-string v1, "com.google.android.gms.cast.framework.internal.CastDynamiteModuleImpl"
    :try_end_c
    .catch Lcom/google/android/gms/dynamite/DynamiteModule$a; {:try_start_2 .. :try_end_c} :catch_42

    :try_start_c
    iget-object p0, p0, Lcom/google/android/gms/dynamite/DynamiteModule;->a:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/ClassLoader;->loadClass(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->newInstance()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/os/IBinder;
    :try_end_1c
    .catch Ljava/lang/ClassNotFoundException; {:try_start_c .. :try_end_1c} :catch_35
    .catch Ljava/lang/InstantiationException; {:try_start_c .. :try_end_1c} :catch_33
    .catch Ljava/lang/IllegalAccessException; {:try_start_c .. :try_end_1c} :catch_31
    .catch Lcom/google/android/gms/dynamite/DynamiteModule$a; {:try_start_c .. :try_end_1c} :catch_42

    if-nez p0, :cond_20

    const/4 p0, 0x0

    return-object p0

    :cond_20
    :try_start_20
    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v1

    instance-of v2, v1, Lcom/google/android/gms/internal/cast/e7;

    if-eqz v2, :cond_2b

    check-cast v1, Lcom/google/android/gms/internal/cast/e7;

    return-object v1

    :cond_2b
    new-instance v1, Lcom/google/android/gms/internal/cast/k6;

    invoke-direct {v1, p0, v0}, Lcom/google/android/gms/internal/cast/a;-><init>(Landroid/os/IBinder;Ljava/lang/String;)V

    return-object v1

    :catch_31
    move-exception p0

    goto :goto_36

    :catch_33
    move-exception p0

    goto :goto_36

    :catch_35
    move-exception p0

    :goto_36
    new-instance v0, Lcom/google/android/gms/dynamite/DynamiteModule$a;

    const-string v2, "Failed to instantiate module class: "

    invoke-virtual {v2, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1, p0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0
    :try_end_42
    .catch Lcom/google/android/gms/dynamite/DynamiteModule$a; {:try_start_20 .. :try_end_42} :catch_42

    :catch_42
    move-exception p0

    new-instance v0, Lj7/x;

    invoke-direct {v0, p0}, Ljava/lang/Exception;-><init>(Ljava/lang/Throwable;)V

    throw v0
.end method
