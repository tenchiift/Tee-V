###### Class com.google.android.gms.internal.cast.n0 (com.google.android.gms.internal.cast.n0)
.class public final Lcom/google/android/gms/internal/cast/n0;
.super Ljava/lang/Object;


# static fields
.field public static final a:Ljava/lang/Object;
    .annotation runtime Ljavax/annotation/CheckForNull;
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 9

    const/4 v0, 0x0

    const/4 v1, 0x0

    :try_start_2
    const-string v2, "sun.misc.SharedSecrets"

    invoke-static {v2, v0, v1}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v2

    const-string v3, "getJavaLangAccess"

    invoke-virtual {v2, v3, v1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    invoke-virtual {v2, v1, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2
    :try_end_12
    .catch Ljava/lang/ThreadDeath; {:try_start_2 .. :try_end_12} :catch_5b
    .catchall {:try_start_2 .. :try_end_12} :catchall_13

    goto :goto_15

    :catchall_13
    nop

    move-object v2, v1

    :goto_15
    sput-object v2, Lcom/google/android/gms/internal/cast/n0;->a:Ljava/lang/Object;

    const/4 v3, 0x1

    const-string v4, "sun.misc.JavaLangAccess"

    const-class v5, Ljava/lang/Throwable;

    if-nez v2, :cond_1f

    goto :goto_33

    :cond_1f
    const/4 v6, 0x2

    new-array v6, v6, [Ljava/lang/Class;

    aput-object v5, v6, v0

    sget-object v7, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v7, v6, v3

    const-string v7, "getStackTraceElement"

    :try_start_2a
    invoke-static {v4, v0, v1}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v8

    invoke-virtual {v8, v7, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    :try_end_31
    .catch Ljava/lang/ThreadDeath; {:try_start_2a .. :try_end_31} :catch_59
    .catchall {:try_start_2a .. :try_end_31} :catchall_32

    goto :goto_33

    :catchall_32
    nop

    :goto_33
    if-nez v2, :cond_36

    goto :goto_58

    :cond_36
    :try_start_36
    new-array v6, v3, [Ljava/lang/Class;

    aput-object v5, v6, v0

    const-string v5, "getStackTraceDepth"
    :try_end_3c
    .catch Ljava/lang/UnsupportedOperationException; {:try_start_36 .. :try_end_3c} :catch_58
    .catch Ljava/lang/IllegalAccessException; {:try_start_36 .. :try_end_3c} :catch_58
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_36 .. :try_end_3c} :catch_58

    :try_start_3c
    invoke-static {v4, v0, v1}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v4, v5, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1
    :try_end_44
    .catch Ljava/lang/ThreadDeath; {:try_start_3c .. :try_end_44} :catch_56
    .catchall {:try_start_3c .. :try_end_44} :catchall_45

    goto :goto_46

    :catchall_45
    nop

    :goto_46
    if-nez v1, :cond_49

    goto :goto_58

    :cond_49
    :try_start_49
    new-instance v4, Ljava/lang/Throwable;

    invoke-direct {v4}, Ljava/lang/Throwable;-><init>()V

    new-array v3, v3, [Ljava/lang/Object;

    aput-object v4, v3, v0

    invoke-virtual {v1, v2, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_58

    :catch_56
    move-exception v0

    throw v0
    :try_end_58
    .catch Ljava/lang/UnsupportedOperationException; {:try_start_49 .. :try_end_58} :catch_58
    .catch Ljava/lang/IllegalAccessException; {:try_start_49 .. :try_end_58} :catch_58
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_49 .. :try_end_58} :catch_58

    :catch_58
    :goto_58
    return-void

    :catch_59
    move-exception v0

    throw v0

    :catch_5b
    move-exception v0

    throw v0
.end method
