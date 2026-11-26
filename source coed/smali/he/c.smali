###### Class he.c (he.c)
.class public final Lhe/c;
.super Lhe/a;


# static fields
.field public static final e:Lhe/c;


# instance fields
.field public final d:Ljava/lang/reflect/Method;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lhe/c;

    invoke-direct {v0}, Lhe/c;-><init>()V

    sput-object v0, Lhe/c;->e:Lhe/c;

    return-void
.end method

.method public constructor <init>()V
    .registers 6

    const-class v0, Lhe/c;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x3e8

    invoke-direct {p0, v0, v1}, Lhe/a;-><init>(Ljava/lang/String;I)V

    invoke-static {}, Lzc/g0;->c()Z

    move-result v0

    if-eqz v0, :cond_34

    :try_start_11
    const-string v0, "android.os.SystemProperties"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v1, "get"

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Class;

    const-class v3, Ljava/lang/String;

    const/4 v4, 0x0

    aput-object v3, v2, v4

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0
    :try_end_25
    .catch Ljava/lang/ClassNotFoundException; {:try_start_11 .. :try_end_25} :catch_2a
    .catch Ljava/lang/NoSuchMethodException; {:try_start_11 .. :try_end_25} :catch_28
    .catch Ljava/lang/SecurityException; {:try_start_11 .. :try_end_25} :catch_26

    goto :goto_35

    :catch_26
    move-exception v0

    goto :goto_2b

    :catch_28
    move-exception v0

    goto :goto_2b

    :catch_2a
    move-exception v0

    :goto_2b
    sget-object v1, Ljava/util/logging/Level;->FINE:Ljava/util/logging/Level;

    const-string v2, "Can not get method handle for android.os.SystemProperties.get(String)."

    sget-object v3, Lhe/a;->c:Ljava/util/logging/Logger;

    invoke-virtual {v3, v1, v2, v0}, Ljava/util/logging/Logger;->log(Ljava/util/logging/Level;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_34
    const/4 v0, 0x0

    :goto_35
    iput-object v0, p0, Lhe/c;->d:Ljava/lang/reflect/Method;

    return-void
.end method


# virtual methods
.method public final c0()Ljava/util/List;
    .registers 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    const-string v0, "Exception in findDNSByReflection"

    sget-object v1, Lhe/a;->c:Ljava/util/logging/Logger;

    new-instance v2, Ljava/util/ArrayList;

    const/4 v3, 0x5

    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(I)V

    const-string v3, "net.dns3"

    const-string v4, "net.dns4"

    const-string v5, "net.dns1"

    const-string v6, "net.dns2"

    filled-new-array {v5, v6, v3, v4}, [Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    const/4 v5, 0x0

    :goto_18
    const/4 v6, 0x0

    const/4 v7, 0x4

    if-ge v5, v7, :cond_70

    aget-object v7, v3, v5

    :try_start_1e
    iget-object v8, p0, Lhe/c;->d:Ljava/lang/reflect/Method;

    const/4 v9, 0x1

    new-array v9, v9, [Ljava/lang/Object;

    aput-object v7, v9, v4

    invoke-virtual {v8, v6, v9}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;
    :try_end_2b
    .catch Ljava/lang/IllegalAccessException; {:try_start_1e .. :try_end_2b} :catch_69
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1e .. :try_end_2b} :catch_67
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_1e .. :try_end_2b} :catch_65

    if-nez v7, :cond_2e

    goto :goto_62

    :cond_2e
    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v6

    if-nez v6, :cond_35

    goto :goto_62

    :cond_35
    invoke-virtual {v2, v7}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_3c

    goto :goto_62

    :cond_3c
    :try_start_3c
    invoke-static {v7}, Ljava/net/InetAddress;->getByName(Ljava/lang/String;)Ljava/net/InetAddress;

    move-result-object v6
    :try_end_40
    .catch Ljava/net/UnknownHostException; {:try_start_3c .. :try_end_40} :catch_5c

    if-nez v6, :cond_43

    goto :goto_62

    :cond_43
    invoke-virtual {v6}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object v6

    if-nez v6, :cond_4a

    goto :goto_62

    :cond_4a
    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v7

    if-nez v7, :cond_51

    goto :goto_62

    :cond_51
    invoke-virtual {v2, v6}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_58

    goto :goto_62

    :cond_58
    invoke-virtual {v2, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_62

    :catch_5c
    move-exception v6

    sget-object v7, Ljava/util/logging/Level;->WARNING:Ljava/util/logging/Level;

    invoke-virtual {v1, v7, v0, v6}, Ljava/util/logging/Logger;->log(Ljava/util/logging/Level;Ljava/lang/String;Ljava/lang/Throwable;)V

    :goto_62
    add-int/lit8 v5, v5, 0x1

    goto :goto_18

    :catch_65
    move-exception v2

    goto :goto_6a

    :catch_67
    move-exception v2

    goto :goto_6a

    :catch_69
    move-exception v2

    :goto_6a
    sget-object v3, Ljava/util/logging/Level;->WARNING:Ljava/util/logging/Level;

    invoke-virtual {v1, v3, v0, v2}, Ljava/util/logging/Logger;->log(Ljava/util/logging/Level;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-object v6

    :cond_70
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lez v0, :cond_77

    return-object v2

    :cond_77
    return-object v6
.end method

.method public final d0()Z
    .registers 2

    iget-object v0, p0, Lhe/c;->d:Ljava/lang/reflect/Method;

    if-eqz v0, :cond_6

    const/4 v0, 0x1

    return v0

    :cond_6
    const/4 v0, 0x0

    return v0
.end method
