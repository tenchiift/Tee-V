###### Class com.unity3d.ads.core.data.datasource.AndroidUnityBootConfigDataSource (com.unity3d.ads.core.data.datasource.AndroidUnityBootConfigDataSource)
.class public final Lcom/unity3d/ads/core/data/datasource/AndroidUnityBootConfigDataSource;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/unity3d/ads/core/data/datasource/UnityBootConfigDataSource;


# instance fields
.field private final context:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/unity3d/ads/core/data/datasource/AndroidUnityBootConfigDataSource;->context:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public getValue(Ljava/lang/String;)Ljava/lang/String;
    .registers 8

    const/4 v0, 0x0

    :try_start_1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 p1, 0x3d

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    new-instance v1, Lkotlin/jvm/internal/a0;

    invoke-direct {v1}, Lkotlin/jvm/internal/a0;-><init>()V

    iget-object v2, p0, Lcom/unity3d/ads/core/data/datasource/AndroidUnityBootConfigDataSource;->context:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v2

    const-string v3, "bin/Data/boot.config"

    invoke-virtual {v2, v3}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v2
    :try_end_23
    .catchall {:try_start_1 .. :try_end_23} :catchall_43

    :try_start_23
    sget-object v3, Lxc/a;->b:Ljava/nio/charset/Charset;

    new-instance v4, Ljava/io/InputStreamReader;

    invoke-direct {v4, v2, v3}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V

    new-instance v3, Ljava/io/BufferedReader;

    const/16 v5, 0x2000

    invoke-direct {v3, v4, v5}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;I)V

    new-instance v4, Lcom/unity3d/ads/core/data/datasource/AndroidUnityBootConfigDataSource$getValue$1$1$1;

    invoke-direct {v4, p1, v1}, Lcom/unity3d/ads/core/data/datasource/AndroidUnityBootConfigDataSource$getValue$1$1$1;-><init>(Ljava/lang/String;Lkotlin/jvm/internal/a0;)V

    invoke-static {v3, v4}, Lnc/f;->a(Ljava/io/Reader;Lpc/l;)V

    sget-object p1, Lcc/r;->a:Lcc/r;
    :try_end_3b
    .catchall {:try_start_23 .. :try_end_3b} :catchall_45

    :try_start_3b
    invoke-static {v2, v0}, Ljd/a;->c(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    iget-object p1, v1, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    check-cast p1, Ljava/lang/String;
    :try_end_42
    .catchall {:try_start_3b .. :try_end_42} :catchall_43

    goto :goto_52

    :catchall_43
    move-exception p1

    goto :goto_4c

    :catchall_45
    move-exception p1

    :try_start_46
    throw p1
    :try_end_47
    .catchall {:try_start_46 .. :try_end_47} :catchall_47

    :catchall_47
    move-exception v1

    :try_start_48
    invoke-static {v2, p1}, Ljd/a;->c(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v1
    :try_end_4c
    .catchall {:try_start_48 .. :try_end_4c} :catchall_43

    :goto_4c
    new-instance v1, Lcc/k$a;

    invoke-direct {v1, p1}, Lcc/k$a;-><init>(Ljava/lang/Throwable;)V

    move-object p1, v1

    :goto_52
    nop

    instance-of v1, p1, Lcc/k$a;

    if-eqz v1, :cond_58

    goto :goto_59

    :cond_58
    move-object v0, p1

    :goto_59
    check-cast v0, Ljava/lang/String;

    return-object v0
.end method
