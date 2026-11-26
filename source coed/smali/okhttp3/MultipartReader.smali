###### Class okhttp3.MultipartReader (okhttp3.MultipartReader)
.class public final Lokhttp3/MultipartReader;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/io/Closeable;


# static fields
.field public static final Companion:Lokhttp3/MultipartReader$Companion;

.field private static final afterBoundaryOptions:Lvd/x;


# instance fields
.field private final boundary:Ljava/lang/String;

.field private closed:Z

.field private final crlfDashDashBoundary:Lvd/h;

.field private currentPart:Lokhttp3/MultipartReader$PartSource;

.field private final dashDashBoundary:Lvd/h;

.field private noMoreParts:Z

.field private partCount:I

.field private final source:Lvd/g;


# direct methods
.method static constructor <clinit>()V
    .registers 6

    new-instance v0, Lokhttp3/MultipartReader$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lokhttp3/MultipartReader$Companion;-><init>(Lkotlin/jvm/internal/g;)V

    sput-object v0, Lokhttp3/MultipartReader;->Companion:Lokhttp3/MultipartReader$Companion;

    new-instance v0, Lvd/h;

    sget-object v1, Lxc/a;->b:Ljava/nio/charset/Charset;

    const-string v2, "\r\n"

    invoke-virtual {v2, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v3

    invoke-direct {v0, v3}, Lvd/h;-><init>([B)V

    iput-object v2, v0, Lvd/h;->c:Ljava/lang/String;

    new-instance v2, Lvd/h;

    const-string v3, "--"

    invoke-virtual {v3, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v4

    invoke-direct {v2, v4}, Lvd/h;-><init>([B)V

    iput-object v3, v2, Lvd/h;->c:Ljava/lang/String;

    new-instance v3, Lvd/h;

    const-string v4, " "

    invoke-virtual {v4, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v5

    invoke-direct {v3, v5}, Lvd/h;-><init>([B)V

    iput-object v4, v3, Lvd/h;->c:Ljava/lang/String;

    new-instance v4, Lvd/h;

    const-string v5, "\t"

    invoke-virtual {v5, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v1

    invoke-direct {v4, v1}, Lvd/h;-><init>([B)V

    iput-object v5, v4, Lvd/h;->c:Ljava/lang/String;

    const/4 v1, 0x4

    new-array v1, v1, [Lvd/h;

    const/4 v5, 0x0

    aput-object v0, v1, v5

    const/4 v0, 0x1

    aput-object v2, v1, v0

    const/4 v0, 0x2

    aput-object v3, v1, v0

    const/4 v0, 0x3

    aput-object v4, v1, v0

    invoke-static {v1}, Lvd/x$a;->b([Lvd/h;)Lvd/x;

    move-result-object v0

    sput-object v0, Lokhttp3/MultipartReader;->afterBoundaryOptions:Lvd/x;

    return-void
.end method

.method public constructor <init>(Lokhttp3/ResponseBody;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p1}, Lokhttp3/ResponseBody;->source()Lvd/g;

    move-result-object v0

    invoke-virtual {p1}, Lokhttp3/ResponseBody;->contentType()Lokhttp3/MediaType;

    move-result-object p1

    if-eqz p1, :cond_16

    const-string v1, "boundary"

    invoke-virtual {p1, v1}, Lokhttp3/MediaType;->parameter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_16

    invoke-direct {p0, v0, p1}, Lokhttp3/MultipartReader;-><init>(Lvd/g;Ljava/lang/String;)V

    return-void

    :cond_16
    new-instance p1, Ljava/net/ProtocolException;

    const-string v0, "expected the Content-Type to have a boundary parameter"

    invoke-direct {p1, v0}, Ljava/net/ProtocolException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public constructor <init>(Lvd/g;Ljava/lang/String;)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lokhttp3/MultipartReader;->source:Lvd/g;

    iput-object p2, p0, Lokhttp3/MultipartReader;->boundary:Ljava/lang/String;

    new-instance p1, Lvd/e;

    invoke-direct {p1}, Lvd/e;-><init>()V

    const/4 v0, 0x2

    const/4 v1, 0x0

    const-string v2, "--"

    invoke-virtual {p1, v1, v0, v2}, Lvd/e;->D(IILjava/lang/String;)V

    invoke-virtual {p1, p2}, Lvd/e;->F(Ljava/lang/String;)V

    iget-wide v2, p1, Lvd/e;->b:J

    invoke-virtual {p1, v2, v3}, Lvd/e;->readByteString(J)Lvd/h;

    move-result-object p1

    iput-object p1, p0, Lokhttp3/MultipartReader;->dashDashBoundary:Lvd/h;

    new-instance p1, Lvd/e;

    invoke-direct {p1}, Lvd/e;-><init>()V

    const-string v0, "\r\n--"

    const/4 v2, 0x4

    invoke-virtual {p1, v1, v2, v0}, Lvd/e;->D(IILjava/lang/String;)V

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {p1, v1, v0, p2}, Lvd/e;->D(IILjava/lang/String;)V

    iget-wide v0, p1, Lvd/e;->b:J

    invoke-virtual {p1, v0, v1}, Lvd/e;->readByteString(J)Lvd/h;

    move-result-object p1

    iput-object p1, p0, Lokhttp3/MultipartReader;->crlfDashDashBoundary:Lvd/h;

    return-void
.end method

.method public static final synthetic access$currentPartBytesRemaining(Lokhttp3/MultipartReader;J)J
    .registers 3

    invoke-direct {p0, p1, p2}, Lokhttp3/MultipartReader;->currentPartBytesRemaining(J)J

    move-result-wide p0

    return-wide p0
.end method

.method public static final synthetic access$getAfterBoundaryOptions$cp()Lvd/x;
    .registers 1

    sget-object v0, Lokhttp3/MultipartReader;->afterBoundaryOptions:Lvd/x;

    return-object v0
.end method

.method public static final synthetic access$getCurrentPart$p(Lokhttp3/MultipartReader;)Lokhttp3/MultipartReader$PartSource;
    .registers 1

    iget-object p0, p0, Lokhttp3/MultipartReader;->currentPart:Lokhttp3/MultipartReader$PartSource;

    return-object p0
.end method

.method public static final synthetic access$getSource$p(Lokhttp3/MultipartReader;)Lvd/g;
    .registers 1

    iget-object p0, p0, Lokhttp3/MultipartReader;->source:Lvd/g;

    return-object p0
.end method

.method public static final synthetic access$setCurrentPart$p(Lokhttp3/MultipartReader;Lokhttp3/MultipartReader$PartSource;)V
    .registers 2

    iput-object p1, p0, Lokhttp3/MultipartReader;->currentPart:Lokhttp3/MultipartReader$PartSource;

    return-void
.end method

.method private final currentPartBytesRemaining(J)J
    .registers 27

    move-object/from16 v0, p0

    move-wide/from16 v1, p1

    iget-object v3, v0, Lokhttp3/MultipartReader;->source:Lvd/g;

    iget-object v4, v0, Lokhttp3/MultipartReader;->crlfDashDashBoundary:Lvd/h;

    invoke-virtual {v4}, Lvd/h;->p()I

    move-result v4

    int-to-long v4, v4

    invoke-interface {v3, v4, v5}, Lvd/g;->require(J)V

    iget-object v3, v0, Lokhttp3/MultipartReader;->source:Lvd/g;

    invoke-interface {v3}, Lvd/g;->getBuffer()Lvd/e;

    move-result-object v3

    iget-object v4, v0, Lokhttp3/MultipartReader;->crlfDashDashBoundary:Lvd/h;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v4}, Lvd/h;->p()I

    move-result v5

    if-lez v5, :cond_122

    iget-object v5, v3, Lvd/e;->a:Lvd/d0;

    if-nez v5, :cond_2b

    const-wide/16 v16, 0x1

    const-wide/16 v18, -0x1

    goto/16 :goto_100

    :cond_2b
    iget-wide v10, v3, Lvd/e;->b:J

    const-wide/16 v12, 0x0

    const/4 v14, 0x0

    cmp-long v15, v10, v12

    if-gez v15, :cond_9d

    :goto_34
    cmp-long v15, v10, v12

    if-lez v15, :cond_44

    iget-object v5, v5, Lvd/d0;->g:Lvd/d0;

    iget v15, v5, Lvd/d0;->c:I

    const-wide/16 v16, 0x1

    iget v6, v5, Lvd/d0;->b:I

    sub-int/2addr v15, v6

    int-to-long v6, v15

    sub-long/2addr v10, v6

    goto :goto_34

    :cond_44
    const-wide/16 v16, 0x1

    invoke-virtual {v4}, Lvd/h;->u()[B

    move-result-object v6

    aget-byte v7, v6, v14

    invoke-virtual {v4}, Lvd/h;->p()I

    move-result v4

    iget-wide v14, v3, Lvd/e;->b:J

    const-wide/16 v18, -0x1

    int-to-long v8, v4

    sub-long/2addr v14, v8

    add-long v14, v14, v16

    :goto_58
    cmp-long v3, v10, v14

    if-gez v3, :cond_100

    iget-object v3, v5, Lvd/d0;->a:[B

    iget v8, v5, Lvd/d0;->c:I

    iget v9, v5, Lvd/d0;->b:I

    move-wide/from16 v20, v10

    int-to-long v9, v9

    add-long/2addr v9, v14

    sub-long v9, v9, v20

    move-wide/from16 v22, v12

    int-to-long v11, v8

    invoke-static {v11, v12, v9, v10}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v8

    long-to-int v9, v8

    iget v8, v5, Lvd/d0;->b:I

    int-to-long v10, v8

    add-long v10, v10, v22

    sub-long v10, v10, v20

    long-to-int v8, v10

    :goto_78
    if-ge v8, v9, :cond_91

    aget-byte v10, v3, v8

    if-ne v10, v7, :cond_8e

    add-int/lit8 v10, v8, 0x1

    invoke-static {v5, v10, v6, v4}, Lwd/a;->a(Lvd/d0;I[BI)Z

    move-result v10

    if-eqz v10, :cond_8e

    iget v3, v5, Lvd/d0;->b:I

    sub-int/2addr v8, v3

    int-to-long v3, v8

    :goto_8a
    add-long v3, v3, v20

    goto/16 :goto_102

    :cond_8e
    add-int/lit8 v8, v8, 0x1

    goto :goto_78

    :cond_91
    iget v3, v5, Lvd/d0;->c:I

    iget v8, v5, Lvd/d0;->b:I

    sub-int/2addr v3, v8

    int-to-long v8, v3

    add-long v12, v20, v8

    iget-object v5, v5, Lvd/d0;->f:Lvd/d0;

    move-wide v10, v12

    goto :goto_58

    :cond_9d
    const-wide/16 v16, 0x1

    const-wide/16 v18, -0x1

    move-wide v6, v12

    :goto_a2
    iget v8, v5, Lvd/d0;->c:I

    iget v9, v5, Lvd/d0;->b:I

    sub-int/2addr v8, v9

    int-to-long v8, v8

    add-long/2addr v8, v6

    cmp-long v10, v8, v12

    if-gtz v10, :cond_b1

    iget-object v5, v5, Lvd/d0;->f:Lvd/d0;

    move-wide v6, v8

    goto :goto_a2

    :cond_b1
    invoke-virtual {v4}, Lvd/h;->u()[B

    move-result-object v8

    aget-byte v9, v8, v14

    invoke-virtual {v4}, Lvd/h;->p()I

    move-result v4

    iget-wide v10, v3, Lvd/e;->b:J

    int-to-long v14, v4

    sub-long/2addr v10, v14

    add-long v10, v10, v16

    :goto_c1
    cmp-long v3, v6, v10

    if-gez v3, :cond_100

    iget-object v3, v5, Lvd/d0;->a:[B

    iget v14, v5, Lvd/d0;->c:I

    iget v15, v5, Lvd/d0;->b:I

    move-wide/from16 v20, v6

    int-to-long v6, v15

    add-long/2addr v6, v10

    sub-long v6, v6, v20

    int-to-long v14, v14

    invoke-static {v14, v15, v6, v7}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v6

    long-to-int v7, v6

    iget v6, v5, Lvd/d0;->b:I

    int-to-long v14, v6

    add-long/2addr v14, v12

    sub-long v14, v14, v20

    long-to-int v6, v14

    :goto_de
    if-ge v6, v7, :cond_f4

    aget-byte v12, v3, v6

    if-ne v12, v9, :cond_f1

    add-int/lit8 v12, v6, 0x1

    invoke-static {v5, v12, v8, v4}, Lwd/a;->a(Lvd/d0;I[BI)Z

    move-result v12

    if-eqz v12, :cond_f1

    iget v3, v5, Lvd/d0;->b:I

    sub-int/2addr v6, v3

    int-to-long v3, v6

    goto :goto_8a

    :cond_f1
    add-int/lit8 v6, v6, 0x1

    goto :goto_de

    :cond_f4
    iget v3, v5, Lvd/d0;->c:I

    iget v6, v5, Lvd/d0;->b:I

    sub-int/2addr v3, v6

    int-to-long v6, v3

    add-long v12, v20, v6

    iget-object v5, v5, Lvd/d0;->f:Lvd/d0;

    move-wide v6, v12

    goto :goto_c1

    :cond_100
    :goto_100
    move-wide/from16 v3, v18

    :goto_102
    cmp-long v5, v3, v18

    if-nez v5, :cond_11d

    iget-object v3, v0, Lokhttp3/MultipartReader;->source:Lvd/g;

    invoke-interface {v3}, Lvd/g;->getBuffer()Lvd/e;

    move-result-object v3

    iget-wide v3, v3, Lvd/e;->b:J

    iget-object v5, v0, Lokhttp3/MultipartReader;->crlfDashDashBoundary:Lvd/h;

    invoke-virtual {v5}, Lvd/h;->p()I

    move-result v5

    int-to-long v5, v5

    sub-long/2addr v3, v5

    add-long v3, v3, v16

    invoke-static {v1, v2, v3, v4}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v1

    return-wide v1

    :cond_11d
    invoke-static {v1, v2, v3, v4}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v1

    return-wide v1

    :cond_122
    new-instance v1, Ljava/lang/IllegalArgumentException;

    const-string v2, "bytes is empty"

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1
.end method


# virtual methods
.method public final boundary()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lokhttp3/MultipartReader;->boundary:Ljava/lang/String;

    return-object v0
.end method

.method public close()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-boolean v0, p0, Lokhttp3/MultipartReader;->closed:Z

    if-eqz v0, :cond_5

    return-void

    :cond_5
    const/4 v0, 0x1

    iput-boolean v0, p0, Lokhttp3/MultipartReader;->closed:Z

    const/4 v0, 0x0

    iput-object v0, p0, Lokhttp3/MultipartReader;->currentPart:Lokhttp3/MultipartReader$PartSource;

    iget-object v0, p0, Lokhttp3/MultipartReader;->source:Lvd/g;

    invoke-interface {v0}, Ljava/io/Closeable;->close()V

    return-void
.end method

.method public final nextPart()Lokhttp3/MultipartReader$Part;
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-boolean v0, p0, Lokhttp3/MultipartReader;->closed:Z

    if-nez v0, :cond_9e

    iget-boolean v0, p0, Lokhttp3/MultipartReader;->noMoreParts:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_a

    return-object v1

    :cond_a
    iget v0, p0, Lokhttp3/MultipartReader;->partCount:I

    const-wide/16 v2, 0x0

    if-nez v0, :cond_27

    iget-object v0, p0, Lokhttp3/MultipartReader;->source:Lvd/g;

    iget-object v4, p0, Lokhttp3/MultipartReader;->dashDashBoundary:Lvd/h;

    invoke-interface {v0, v2, v3, v4}, Lvd/g;->M(JLvd/h;)Z

    move-result v0

    if-eqz v0, :cond_27

    iget-object v0, p0, Lokhttp3/MultipartReader;->source:Lvd/g;

    iget-object v2, p0, Lokhttp3/MultipartReader;->dashDashBoundary:Lvd/h;

    invoke-virtual {v2}, Lvd/h;->p()I

    move-result v2

    int-to-long v2, v2

    invoke-interface {v0, v2, v3}, Lvd/g;->skip(J)V

    goto :goto_43

    :cond_27
    :goto_27
    const-wide/16 v4, 0x2000

    invoke-direct {p0, v4, v5}, Lokhttp3/MultipartReader;->currentPartBytesRemaining(J)J

    move-result-wide v4

    cmp-long v0, v4, v2

    if-eqz v0, :cond_37

    iget-object v0, p0, Lokhttp3/MultipartReader;->source:Lvd/g;

    invoke-interface {v0, v4, v5}, Lvd/g;->skip(J)V

    goto :goto_27

    :cond_37
    iget-object v0, p0, Lokhttp3/MultipartReader;->source:Lvd/g;

    iget-object v2, p0, Lokhttp3/MultipartReader;->crlfDashDashBoundary:Lvd/h;

    invoke-virtual {v2}, Lvd/h;->p()I

    move-result v2

    int-to-long v2, v2

    invoke-interface {v0, v2, v3}, Lvd/g;->skip(J)V

    :goto_43
    const/4 v0, 0x0

    :goto_44
    iget-object v2, p0, Lokhttp3/MultipartReader;->source:Lvd/g;

    sget-object v3, Lokhttp3/MultipartReader;->afterBoundaryOptions:Lvd/x;

    invoke-interface {v2, v3}, Lvd/g;->z(Lvd/x;)I

    move-result v2

    const/4 v3, -0x1

    const-string v4, "unexpected characters after boundary"

    if-eq v2, v3, :cond_98

    const/4 v3, 0x1

    if-eqz v2, :cond_76

    if-eq v2, v3, :cond_5f

    const/4 v4, 0x2

    if-eq v2, v4, :cond_5d

    const/4 v4, 0x3

    if-eq v2, v4, :cond_5d

    goto :goto_44

    :cond_5d
    const/4 v0, 0x1

    goto :goto_44

    :cond_5f
    if-nez v0, :cond_70

    iget v0, p0, Lokhttp3/MultipartReader;->partCount:I

    if-eqz v0, :cond_68

    iput-boolean v3, p0, Lokhttp3/MultipartReader;->noMoreParts:Z

    return-object v1

    :cond_68
    new-instance v0, Ljava/net/ProtocolException;

    const-string v1, "expected at least 1 part"

    invoke-direct {v0, v1}, Ljava/net/ProtocolException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_70
    new-instance v0, Ljava/net/ProtocolException;

    invoke-direct {v0, v4}, Ljava/net/ProtocolException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_76
    iget v0, p0, Lokhttp3/MultipartReader;->partCount:I

    add-int/2addr v0, v3

    iput v0, p0, Lokhttp3/MultipartReader;->partCount:I

    new-instance v0, Lokhttp3/internal/http1/HeadersReader;

    iget-object v1, p0, Lokhttp3/MultipartReader;->source:Lvd/g;

    invoke-direct {v0, v1}, Lokhttp3/internal/http1/HeadersReader;-><init>(Lvd/g;)V

    invoke-virtual {v0}, Lokhttp3/internal/http1/HeadersReader;->readHeaders()Lokhttp3/Headers;

    move-result-object v0

    new-instance v1, Lokhttp3/MultipartReader$PartSource;

    invoke-direct {v1, p0}, Lokhttp3/MultipartReader$PartSource;-><init>(Lokhttp3/MultipartReader;)V

    iput-object v1, p0, Lokhttp3/MultipartReader;->currentPart:Lokhttp3/MultipartReader$PartSource;

    new-instance v2, Lokhttp3/MultipartReader$Part;

    new-instance v3, Lvd/c0;

    invoke-direct {v3, v1}, Lvd/c0;-><init>(Lvd/i0;)V

    invoke-direct {v2, v0, v3}, Lokhttp3/MultipartReader$Part;-><init>(Lokhttp3/Headers;Lvd/g;)V

    return-object v2

    :cond_98
    new-instance v0, Ljava/net/ProtocolException;

    invoke-direct {v0, v4}, Ljava/net/ProtocolException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_9e
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "closed"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

###### Class okhttp3.MultipartReader.Companion (okhttp3.MultipartReader$Companion)
.class public final Lokhttp3/MultipartReader$Companion;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Companion"
.end annotation


# direct methods
.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/g;)V
    .registers 2

    invoke-direct {p0}, Lokhttp3/MultipartReader$Companion;-><init>()V

    return-void
.end method


# virtual methods
.method public final getAfterBoundaryOptions()Lvd/x;
    .registers 2

    invoke-static {}, Lokhttp3/MultipartReader;->access$getAfterBoundaryOptions$cp()Lvd/x;

    move-result-object v0

    return-object v0
.end method

###### Class okhttp3.MultipartReader.Part (okhttp3.MultipartReader$Part)
.class public final Lokhttp3/MultipartReader$Part;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/io/Closeable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Part"
.end annotation


# instance fields
.field private final body:Lvd/g;

.field private final headers:Lokhttp3/Headers;


# direct methods
.method public constructor <init>(Lokhttp3/Headers;Lvd/g;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lokhttp3/MultipartReader$Part;->headers:Lokhttp3/Headers;

    iput-object p2, p0, Lokhttp3/MultipartReader$Part;->body:Lvd/g;

    return-void
.end method


# virtual methods
.method public final body()Lvd/g;
    .registers 2

    iget-object v0, p0, Lokhttp3/MultipartReader$Part;->body:Lvd/g;

    return-object v0
.end method

.method public close()V
    .registers 2

    iget-object v0, p0, Lokhttp3/MultipartReader$Part;->body:Lvd/g;

    invoke-interface {v0}, Ljava/io/Closeable;->close()V

    return-void
.end method

.method public final headers()Lokhttp3/Headers;
    .registers 2

    iget-object v0, p0, Lokhttp3/MultipartReader$Part;->headers:Lokhttp3/Headers;

    return-object v0
.end method

###### Class okhttp3.MultipartReader.PartSource (okhttp3.MultipartReader$PartSource)
.class final Lokhttp3/MultipartReader$PartSource;
.super Ljava/lang/Object;

# interfaces
.implements Lvd/i0;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "PartSource"
.end annotation


# instance fields
.field final synthetic this$0:Lokhttp3/MultipartReader;

.field private final timeout:Lvd/j0;


# direct methods
.method public constructor <init>(Lokhttp3/MultipartReader;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lokhttp3/MultipartReader$PartSource;->this$0:Lokhttp3/MultipartReader;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance p1, Lvd/j0;

    invoke-direct {p1}, Lvd/j0;-><init>()V

    iput-object p1, p0, Lokhttp3/MultipartReader$PartSource;->timeout:Lvd/j0;

    return-void
.end method


# virtual methods
.method public close()V
    .registers 3

    iget-object v0, p0, Lokhttp3/MultipartReader$PartSource;->this$0:Lokhttp3/MultipartReader;

    invoke-static {v0}, Lokhttp3/MultipartReader;->access$getCurrentPart$p(Lokhttp3/MultipartReader;)Lokhttp3/MultipartReader$PartSource;

    move-result-object v0

    invoke-static {v0, p0}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_12

    iget-object v0, p0, Lokhttp3/MultipartReader$PartSource;->this$0:Lokhttp3/MultipartReader;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lokhttp3/MultipartReader;->access$setCurrentPart$p(Lokhttp3/MultipartReader;Lokhttp3/MultipartReader$PartSource;)V

    :cond_12
    return-void
.end method

.method public read(Lvd/e;J)J
    .registers 23

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    move-wide/from16 v2, p2

    const-wide/16 v4, 0x0

    cmp-long v6, v2, v4

    if-ltz v6, :cond_eb

    iget-object v6, v1, Lokhttp3/MultipartReader$PartSource;->this$0:Lokhttp3/MultipartReader;

    invoke-static {v6}, Lokhttp3/MultipartReader;->access$getCurrentPart$p(Lokhttp3/MultipartReader;)Lokhttp3/MultipartReader$PartSource;

    move-result-object v6

    invoke-static {v6, v1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_e3

    iget-object v6, v1, Lokhttp3/MultipartReader$PartSource;->this$0:Lokhttp3/MultipartReader;

    invoke-static {v6}, Lokhttp3/MultipartReader;->access$getSource$p(Lokhttp3/MultipartReader;)Lvd/g;

    move-result-object v6

    invoke-interface {v6}, Lvd/i0;->timeout()Lvd/j0;

    move-result-object v6

    iget-object v7, v1, Lokhttp3/MultipartReader$PartSource;->timeout:Lvd/j0;

    iget-object v8, v1, Lokhttp3/MultipartReader$PartSource;->this$0:Lokhttp3/MultipartReader;

    invoke-virtual {v6}, Lvd/j0;->timeoutNanos()J

    move-result-wide v9

    sget-object v11, Lvd/j0;->Companion:Lvd/j0$b;

    invoke-virtual {v7}, Lvd/j0;->timeoutNanos()J

    move-result-wide v12

    invoke-virtual {v6}, Lvd/j0;->timeoutNanos()J

    move-result-wide v14

    invoke-virtual {v11}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    cmp-long v11, v12, v4

    if-nez v11, :cond_3c

    goto :goto_46

    :cond_3c
    cmp-long v11, v14, v4

    if-nez v11, :cond_41

    goto :goto_47

    :cond_41
    cmp-long v11, v12, v14

    if-gez v11, :cond_46

    goto :goto_47

    :cond_46
    :goto_46
    move-wide v12, v14

    :goto_47
    sget-object v11, Ljava/util/concurrent/TimeUnit;->NANOSECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v6, v12, v13, v11}, Lvd/j0;->timeout(JLjava/util/concurrent/TimeUnit;)Lvd/j0;

    invoke-virtual {v6}, Lvd/j0;->hasDeadline()Z

    move-result v12

    if-eqz v12, :cond_a5

    move-wide v15, v4

    invoke-virtual {v6}, Lvd/j0;->deadlineNanoTime()J

    move-result-wide v4

    invoke-virtual {v7}, Lvd/j0;->hasDeadline()Z

    move-result v12

    if-eqz v12, :cond_6f

    invoke-virtual {v6}, Lvd/j0;->deadlineNanoTime()J

    move-result-wide v13

    move-wide/from16 v17, v4

    invoke-virtual {v7}, Lvd/j0;->deadlineNanoTime()J

    move-result-wide v4

    invoke-static {v13, v14, v4, v5}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v4

    invoke-virtual {v6, v4, v5}, Lvd/j0;->deadlineNanoTime(J)Lvd/j0;

    goto :goto_71

    :cond_6f
    move-wide/from16 v17, v4

    :goto_71
    :try_start_71
    invoke-static {v8, v2, v3}, Lokhttp3/MultipartReader;->access$currentPartBytesRemaining(Lokhttp3/MultipartReader;J)J

    move-result-wide v2

    cmp-long v4, v2, v15

    if-nez v4, :cond_7c

    const-wide/16 v13, -0x1

    goto :goto_84

    :cond_7c
    invoke-static {v8}, Lokhttp3/MultipartReader;->access$getSource$p(Lokhttp3/MultipartReader;)Lvd/g;

    move-result-object v4

    invoke-interface {v4, v0, v2, v3}, Lvd/i0;->read(Lvd/e;J)J

    move-result-wide v13
    :try_end_84
    .catchall {:try_start_71 .. :try_end_84} :catchall_93

    :goto_84
    invoke-virtual {v6, v9, v10, v11}, Lvd/j0;->timeout(JLjava/util/concurrent/TimeUnit;)Lvd/j0;

    invoke-virtual {v7}, Lvd/j0;->hasDeadline()Z

    move-result v0

    if-eqz v0, :cond_92

    move-wide/from16 v2, v17

    invoke-virtual {v6, v2, v3}, Lvd/j0;->deadlineNanoTime(J)Lvd/j0;

    :cond_92
    return-wide v13

    :catchall_93
    move-exception v0

    move-wide/from16 v2, v17

    sget-object v4, Ljava/util/concurrent/TimeUnit;->NANOSECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v6, v9, v10, v4}, Lvd/j0;->timeout(JLjava/util/concurrent/TimeUnit;)Lvd/j0;

    invoke-virtual {v7}, Lvd/j0;->hasDeadline()Z

    move-result v4

    if-eqz v4, :cond_a4

    invoke-virtual {v6, v2, v3}, Lvd/j0;->deadlineNanoTime(J)Lvd/j0;

    :cond_a4
    throw v0

    :cond_a5
    move-wide v15, v4

    invoke-virtual {v7}, Lvd/j0;->hasDeadline()Z

    move-result v4

    if-eqz v4, :cond_b3

    invoke-virtual {v7}, Lvd/j0;->deadlineNanoTime()J

    move-result-wide v4

    invoke-virtual {v6, v4, v5}, Lvd/j0;->deadlineNanoTime(J)Lvd/j0;

    :cond_b3
    :try_start_b3
    invoke-static {v8, v2, v3}, Lokhttp3/MultipartReader;->access$currentPartBytesRemaining(Lokhttp3/MultipartReader;J)J

    move-result-wide v2

    cmp-long v4, v2, v15

    if-nez v4, :cond_be

    const-wide/16 v13, -0x1

    goto :goto_c6

    :cond_be
    invoke-static {v8}, Lokhttp3/MultipartReader;->access$getSource$p(Lokhttp3/MultipartReader;)Lvd/g;

    move-result-object v4

    invoke-interface {v4, v0, v2, v3}, Lvd/i0;->read(Lvd/e;J)J

    move-result-wide v13
    :try_end_c6
    .catchall {:try_start_b3 .. :try_end_c6} :catchall_d3

    :goto_c6
    invoke-virtual {v6, v9, v10, v11}, Lvd/j0;->timeout(JLjava/util/concurrent/TimeUnit;)Lvd/j0;

    invoke-virtual {v7}, Lvd/j0;->hasDeadline()Z

    move-result v0

    if-eqz v0, :cond_d2

    invoke-virtual {v6}, Lvd/j0;->clearDeadline()Lvd/j0;

    :cond_d2
    return-wide v13

    :catchall_d3
    move-exception v0

    sget-object v2, Ljava/util/concurrent/TimeUnit;->NANOSECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v6, v9, v10, v2}, Lvd/j0;->timeout(JLjava/util/concurrent/TimeUnit;)Lvd/j0;

    invoke-virtual {v7}, Lvd/j0;->hasDeadline()Z

    move-result v2

    if-eqz v2, :cond_e2

    invoke-virtual {v6}, Lvd/j0;->clearDeadline()Lvd/j0;

    :cond_e2
    throw v0

    :cond_e3
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "closed"

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_eb
    const-string v0, "byteCount < 0: "

    invoke-static {v2, v3, v0}, Landroidx/appcompat/view/menu/r;->g(JLjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/IllegalArgumentException;

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v2, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v2
.end method

.method public timeout()Lvd/j0;
    .registers 2

    iget-object v0, p0, Lokhttp3/MultipartReader$PartSource;->timeout:Lvd/j0;

    return-object v0
.end method
