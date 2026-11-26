###### Class com.unity3d.ads.core.extensions.ContextExtensionsKt (com.unity3d.ads.core.extensions.ContextExtensionsKt)
.class public final Lcom/unity3d/ads/core/extensions/ContextExtensionsKt;
.super Ljava/lang/Object;


# direct methods
.method public static final unityAdsDataStoreFile(Landroid/content/Context;Ljava/lang/String;)Ljava/io/File;
    .registers 4

    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object p0

    const-string v1, "unityAdsDatastore/"

    invoke-static {v1, p1}, Landroidx/appcompat/widget/y;->e(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p0, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method
