###### Class com.huawei.openalliance.ad.ppskit.utils.c (com.huawei.openalliance.ad.ppskit.utils.c)
.class public final synthetic Lcom/huawei/openalliance/ad/ppskit/utils/c;
.super Ljava/lang/Object;


# direct methods
.method public static synthetic a(Ljava/io/BufferedInputStream;Ljava/nio/charset/Charset;)Ljava/util/zip/ZipInputStream;
    .registers 3

    new-instance v0, Ljava/util/zip/ZipInputStream;

    invoke-direct {v0, p0, p1}, Ljava/util/zip/ZipInputStream;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V

    return-object v0
.end method
