###### Class com.applovin.shadow.okio.GzipSourceExtensions (com.applovin.shadow.okio.-GzipSourceExtensions)
.class public final Lcom/applovin/shadow/okio/-GzipSourceExtensions;
.super Ljava/lang/Object;


# static fields
.field private static final FCOMMENT:I = 0x4

.field private static final FEXTRA:I = 0x2

.field private static final FHCRC:I = 0x1

.field private static final FNAME:I = 0x3

.field private static final SECTION_BODY:B = 0x1t

.field private static final SECTION_DONE:B = 0x3t

.field private static final SECTION_HEADER:B = 0x0t

.field private static final SECTION_TRAILER:B = 0x2t


# direct methods
.method private static final getBit(II)Z
    .registers 2

    shr-int/2addr p0, p1

    const/4 p1, 0x1

    and-int/2addr p0, p1

    if-ne p0, p1, :cond_6

    return p1

    :cond_6
    const/4 p0, 0x0

    return p0
.end method

.method public static final gzip(Lcom/applovin/shadow/okio/Source;)Lcom/applovin/shadow/okio/GzipSource;
    .registers 2

    new-instance v0, Lcom/applovin/shadow/okio/GzipSource;

    invoke-direct {v0, p0}, Lcom/applovin/shadow/okio/GzipSource;-><init>(Lcom/applovin/shadow/okio/Source;)V

    return-object v0
.end method
