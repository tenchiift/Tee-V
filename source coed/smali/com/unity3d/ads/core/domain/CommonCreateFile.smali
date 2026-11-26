###### Class com.unity3d.ads.core.domain.CommonCreateFile (com.unity3d.ads.core.domain.CommonCreateFile)
.class public final Lcom/unity3d/ads/core/domain/CommonCreateFile;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/unity3d/ads/core/domain/CreateFile;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public invoke(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;
    .registers 4

    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1, p2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method public invoke(Ljava/lang/String;)Ljava/io/File;
    .registers 3

    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    return-object v0
.end method
