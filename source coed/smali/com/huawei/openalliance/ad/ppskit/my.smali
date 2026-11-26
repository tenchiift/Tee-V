###### Class com.huawei.openalliance.ad.ppskit.my (com.huawei.openalliance.ad.ppskit.my)
.class public Lcom/huawei/openalliance/ad/ppskit/my;
.super Ljava/lang/Object;


# static fields
.field public static final a:I = 0xea60

.field private static final b:Ljava/lang/String; = "ProxyRequestProcessor"

.field private static final c:Ljava/lang/String; = "\n"

.field private static final m:Ljava/util/regex/Pattern;

.field private static final n:Ljava/util/regex/Pattern;

.field private static final o:Ljava/util/regex/Pattern;


# instance fields
.field private final d:Lcom/huawei/openalliance/ad/ppskit/mr;

.field private final e:Lcom/huawei/openalliance/ad/ppskit/nd;

.field private final f:Lcom/huawei/openalliance/ad/ppskit/ml;

.field private g:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field private h:Lcom/huawei/openalliance/ad/ppskit/mz;

.field private i:Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView$b;

.field private j:Lcom/huawei/openalliance/ad/ppskit/mp;

.field private k:J

.field private l:Lcom/huawei/openalliance/ad/ppskit/ms;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const-string v0, "(\\d+)-(\\d+)/(\\d+)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/huawei/openalliance/ad/ppskit/my;->m:Ljava/util/regex/Pattern;

    const-string v0, "(\\d+)/(\\d+)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/huawei/openalliance/ad/ppskit/my;->n:Ljava/util/regex/Pattern;

    const-string v0, "(\\d+)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/huawei/openalliance/ad/ppskit/my;->o:Ljava/util/regex/Pattern;

    return-void
.end method

.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/mr;Lcom/huawei/openalliance/ad/ppskit/nd;Lcom/huawei/openalliance/ad/ppskit/ml;Ljava/util/Map;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/huawei/openalliance/ad/ppskit/mr;",
            "Lcom/huawei/openalliance/ad/ppskit/nd;",
            "Lcom/huawei/openalliance/ad/ppskit/ml;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Long;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/32 v0, 0x9600000

    iput-wide v0, p0, Lcom/huawei/openalliance/ad/ppskit/my;->k:J

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/my;->d:Lcom/huawei/openalliance/ad/ppskit/mr;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/my;->e:Lcom/huawei/openalliance/ad/ppskit/nd;

    iput-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/my;->f:Lcom/huawei/openalliance/ad/ppskit/ml;

    iput-object p4, p0, Lcom/huawei/openalliance/ad/ppskit/my;->g:Ljava/util/Map;

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/my;->a()V

    return-void
.end method

.method private a(Ljava/lang/String;)J
    .registers 8

    const-wide/16 v0, 0x0

    if-eqz p1, :cond_54

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_b

    goto :goto_54

    :cond_b
    sget-object v2, Lcom/huawei/openalliance/ad/ppskit/my;->m:Ljava/util/regex/Pattern;

    invoke-virtual {v2, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/regex/Matcher;->find()Z

    move-result v3

    const/4 v4, 0x1

    const/4 v5, 0x2

    if-eqz v3, :cond_2b

    invoke-virtual {v2, v5}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v0

    invoke-virtual {v2, v4}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v2

    sub-long/2addr v0, v2

    return-wide v0

    :cond_2b
    sget-object v2, Lcom/huawei/openalliance/ad/ppskit/my;->n:Ljava/util/regex/Pattern;

    invoke-virtual {v2, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/regex/Matcher;->find()Z

    move-result v3

    if-eqz v3, :cond_40

    invoke-virtual {v2, v5}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v0

    return-wide v0

    :cond_40
    sget-object v2, Lcom/huawei/openalliance/ad/ppskit/my;->o:Ljava/util/regex/Pattern;

    invoke-virtual {v2, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/regex/Matcher;->find()Z

    move-result v2

    if-eqz v2, :cond_54

    invoke-virtual {p1, v4}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v0

    :cond_54
    :goto_54
    return-wide v0
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/my;)Lcom/huawei/openalliance/ad/ppskit/mr;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/my;->d:Lcom/huawei/openalliance/ad/ppskit/mr;

    return-object p0
.end method

.method private a(Lcom/huawei/openalliance/ad/ppskit/ng;)Ljava/lang/String;
    .registers 9

    sget-object v0, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/ng;->b()I

    move-result v0

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/ng;->d()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "HTTP/1.1 "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroidx/appcompat/app/q;->d(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/ng;->a()Lcom/huawei/openalliance/ad/ppskit/nc;

    move-result-object p1

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/nc;->a()Ljava/lang/Iterable;

    move-result-object v1

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_30
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_55

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    sget-object v3, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    invoke-virtual {p1, v2}, Lcom/huawei/openalliance/ad/ppskit/nc;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x2

    new-array v5, v5, [Ljava/lang/Object;

    const/4 v6, 0x0

    aput-object v2, v5, v6

    const/4 v2, 0x1

    aput-object v4, v5, v2

    const-string v2, "%s: %s%n"

    invoke-static {v3, v2, v5}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_30

    :cond_55
    const-string p1, "\n"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "headers: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ProxyRequestProcessor"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    return-object p1
.end method

.method private a()V
    .registers 4

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/mp;->a()Lcom/huawei/openalliance/ad/ppskit/mp;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/my;->j:Lcom/huawei/openalliance/ad/ppskit/mp;

    invoke-static {}, Lcom/huawei/hms/app/CoreApplication;->getCoreBaseContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/handlers/ConfigSpHandler;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/jw;

    move-result-object v0

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/ppskit/jw;->aI()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/huawei/openalliance/ad/ppskit/my;->k:J

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    const-string v0, "ProxyRequestProcessor"

    const-string v2, "init, max data consume is: %s"

    invoke-static {v0, v2, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/my;Ljava/net/Socket;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/my;->b(Ljava/net/Socket;)V

    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/my;Ljava/net/Socket;Lcom/huawei/openalliance/ad/ppskit/ng;Ljava/lang/String;)V
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/my;->a(Ljava/net/Socket;Lcom/huawei/openalliance/ad/ppskit/ng;Ljava/lang/String;)V

    return-void
.end method

.method private a(Lcom/huawei/openalliance/ad/ppskit/na;J)V
    .registers 4

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/my;->f:Lcom/huawei/openalliance/ad/ppskit/ml;

    invoke-interface {p2, p1}, Lcom/huawei/openalliance/ad/ppskit/ml;->a(Lcom/huawei/openalliance/ad/ppskit/na;)V

    return-void
.end method

.method private a(Lcom/huawei/openalliance/ad/ppskit/na;Ljava/io/OutputStream;JJI)V
    .registers 8

    if-eqz p2, :cond_22

    invoke-direct {p0, p7, p3, p4}, Lcom/huawei/openalliance/ad/ppskit/my;->a(IJ)Z

    move-result p2

    if-eqz p2, :cond_22

    const-string p2, "ProxyRequestProcessor"

    const-string p3, "Get complete resource"

    invoke-static {p2, p3}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/my;->f:Lcom/huawei/openalliance/ad/ppskit/ml;

    iget-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/my;->d:Lcom/huawei/openalliance/ad/ppskit/mr;

    invoke-virtual {p3}, Lcom/huawei/openalliance/ad/ppskit/mr;->b()Ljava/lang/String;

    move-result-object p3

    invoke-interface {p2, p3, p1}, Lcom/huawei/openalliance/ad/ppskit/ml;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/na;)Ljava/io/File;

    move-result-object p1

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/ao;->g(Ljava/io/File;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/my;->b(Ljava/lang/String;)V

    :cond_22
    return-void
.end method

.method private a(Lcom/huawei/openalliance/ad/ppskit/na;Ljava/io/OutputStream;J[BI)V
    .registers 13

    if-eqz p2, :cond_3d

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/na;->c()J

    move-result-wide v0

    const/4 v2, 0x0

    cmp-long v3, p3, v0

    if-ltz v3, :cond_f

    invoke-virtual {p2, p5, v2, p6}, Ljava/io/OutputStream;->write([BII)V

    goto :goto_3a

    :cond_f
    int-to-long v0, p6

    add-long/2addr v0, p3

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/na;->c()J

    move-result-wide v3

    cmp-long v5, v0, v3

    if-lez v5, :cond_3a

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/na;->c()J

    move-result-wide v0

    sub-long/2addr v0, p3

    long-to-int p1, v0

    sub-int/2addr p6, p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    invoke-static {p6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p4

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/Object;

    aput-object p3, v0, v2

    const/4 p3, 0x1

    aput-object p4, v0, p3

    const-string p3, "ProxyRequestProcessor"

    const-string p4, "start: %d, count: %d"

    invoke-static {p3, p4, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-virtual {p2, p5, p1, p6}, Ljava/io/OutputStream;->write([BII)V

    :cond_3a
    :goto_3a
    invoke-virtual {p2}, Ljava/io/OutputStream;->flush()V

    :cond_3d
    return-void
.end method

.method private a(Lcom/huawei/openalliance/ad/ppskit/ng;Ljava/io/BufferedOutputStream;Lcom/huawei/openalliance/ad/ppskit/na;Ljava/io/OutputStream;JJ)V
    .registers 30

    move-object/from16 v1, p0

    move-wide/from16 v8, p5

    const-string v10, "write %d bytes to client"

    invoke-static/range {p7 .. p8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    const/4 v11, 0x1

    new-array v2, v11, [Ljava/lang/Object;

    const/4 v12, 0x0

    aput-object v0, v2, v12

    const-string v13, "ProxyRequestProcessor"

    const-string v0, "client cursor: %d"

    invoke-static {v13, v0, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-direct {v1}, Lcom/huawei/openalliance/ad/ppskit/my;->b()Z

    move-result v0

    if-eqz v0, :cond_32

    const-string v0, "data consume exceed limit, skip read content."

    invoke-static {v13, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, v1, Lcom/huawei/openalliance/ad/ppskit/my;->i:Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView$b;

    if-eqz v0, :cond_2a

    const/4 v2, -0x2

    invoke-interface {v0, v2}, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView$b;->a(I)V

    :cond_2a
    iget-object v0, v1, Lcom/huawei/openalliance/ad/ppskit/my;->l:Lcom/huawei/openalliance/ad/ppskit/ms;

    if-eqz v0, :cond_fb

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/ppskit/ms;->a()V

    return-void

    :cond_32
    const-wide/16 v2, 0x0

    cmp-long v0, v8, v2

    if-nez v0, :cond_46

    const-string v0, "readContent, totalLength is 0."

    invoke-static {v13, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, v1, Lcom/huawei/openalliance/ad/ppskit/my;->i:Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView$b;

    if-eqz v0, :cond_fb

    const/4 v2, -0x4

    invoke-interface {v0, v2}, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView$b;->a(I)V

    return-void

    :cond_46
    invoke-virtual/range {p1 .. p1}, Lcom/huawei/openalliance/ad/ppskit/ng;->c()Lcom/huawei/openalliance/ad/ppskit/nb;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/nb;->a()Ljava/io/InputStream;

    move-result-object v14

    const-wide/16 v2, 0x2000

    invoke-static {v8, v9, v2, v3}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v2

    long-to-int v15, v2

    new-array v6, v15, [B

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v16

    :try_start_5b
    invoke-virtual {v14, v6, v12, v15}, Ljava/io/InputStream;->read([BII)I

    move-result v0
    :try_end_5f
    .catch Ljava/io/IOException; {:try_start_5b .. :try_end_5f} :catch_e6
    .catchall {:try_start_5b .. :try_end_5f} :catchall_e2

    const/4 v2, 0x0

    move-wide/from16 v4, p7

    move v7, v0

    move-object/from16 v18, v2

    const/4 v8, 0x0

    :goto_66
    :try_start_66
    invoke-direct {v1, v7}, Lcom/huawei/openalliance/ad/ppskit/my;->a(I)Z

    move-result v0

    if-eqz v0, :cond_ae

    invoke-direct {v1}, Lcom/huawei/openalliance/ad/ppskit/my;->b()Z

    move-result v0
    :try_end_70
    .catch Ljava/io/IOException; {:try_start_66 .. :try_end_70} :catch_e7
    .catchall {:try_start_66 .. :try_end_70} :catchall_7a

    if-nez v0, :cond_ae

    if-nez v2, :cond_84

    move-object/from16 v9, p2

    :try_start_76
    invoke-direct {v1, v9, v6, v7}, Lcom/huawei/openalliance/ad/ppskit/my;->a(Ljava/io/BufferedOutputStream;[BI)V
    :try_end_79
    .catch Ljava/io/IOException; {:try_start_76 .. :try_end_79} :catch_80
    .catchall {:try_start_76 .. :try_end_79} :catchall_7a

    goto :goto_86

    :catchall_7a
    move-exception v0

    const/4 v2, 0x1

    :goto_7c
    const/16 v20, 0x0

    goto/16 :goto_fc

    :catch_80
    move-exception v0

    move-object/from16 v19, v0

    goto :goto_88

    :cond_84
    move-object/from16 v9, p2

    :goto_86
    move-object/from16 v19, v2

    :goto_88
    if-nez v18, :cond_97

    move-object/from16 v2, p3

    move-object/from16 v3, p4

    :try_start_8e
    invoke-direct/range {v1 .. v7}, Lcom/huawei/openalliance/ad/ppskit/my;->a(Lcom/huawei/openalliance/ad/ppskit/na;Ljava/io/OutputStream;J[BI)V
    :try_end_91
    .catch Ljava/io/IOException; {:try_start_8e .. :try_end_91} :catch_94
    .catchall {:try_start_8e .. :try_end_91} :catchall_7a

    int-to-long v2, v7

    add-long/2addr v4, v2

    goto :goto_97

    :catch_94
    move-exception v0

    move-object/from16 v18, v0

    :cond_97
    :goto_97
    add-int/2addr v8, v7

    :try_start_98
    iget-object v0, v1, Lcom/huawei/openalliance/ad/ppskit/my;->j:Lcom/huawei/openalliance/ad/ppskit/mp;

    iget-object v2, v1, Lcom/huawei/openalliance/ad/ppskit/my;->d:Lcom/huawei/openalliance/ad/ppskit/mr;

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/mr;->b()Ljava/lang/String;

    move-result-object v2

    int-to-long v11, v7

    invoke-virtual {v0, v2, v11, v12}, Lcom/huawei/openalliance/ad/ppskit/mp;->a(Ljava/lang/String;J)V

    const/4 v2, 0x0

    invoke-virtual {v14, v6, v2, v15}, Ljava/io/InputStream;->read([BII)I

    move-result v7

    move-object/from16 v2, v19

    const/4 v11, 0x1

    const/4 v12, 0x0

    goto :goto_66

    :cond_ae
    if-nez v18, :cond_c4

    invoke-virtual/range {p1 .. p1}, Lcom/huawei/openalliance/ad/ppskit/ng;->b()I

    move-result v0

    const/16 v2, 0xc8

    if-ne v2, v0, :cond_d0

    move-object/from16 v2, p3

    move-object/from16 v3, p4

    move-wide/from16 v4, p5

    move-wide/from16 v6, v16

    invoke-direct/range {v1 .. v8}, Lcom/huawei/openalliance/ad/ppskit/my;->a(Lcom/huawei/openalliance/ad/ppskit/na;Ljava/io/OutputStream;JJI)V

    goto :goto_d0

    :cond_c4
    move-wide/from16 v4, p5

    const-string v0, "write cache stream failed, close cache stream"

    invoke-static {v13, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;)V

    move-object/from16 v2, p3

    invoke-direct {v1, v2, v4, v5}, Lcom/huawei/openalliance/ad/ppskit/my;->a(Lcom/huawei/openalliance/ad/ppskit/na;J)V
    :try_end_d0
    .catch Ljava/io/IOException; {:try_start_98 .. :try_end_d0} :catch_e7
    .catchall {:try_start_98 .. :try_end_d0} :catchall_7a

    :cond_d0
    :goto_d0
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/16 v20, 0x0

    aput-object v0, v2, v20

    invoke-static {v13, v10, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :goto_de
    invoke-static {v14}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    goto :goto_fb

    :catchall_e2
    move-exception v0

    const/4 v2, 0x1

    const/4 v8, 0x0

    goto :goto_7c

    :catch_e6
    const/4 v8, 0x0

    :catch_e7
    :try_start_e7
    const-string v0, "write failed or client close connection, client socket closed"

    invoke-static {v13, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_ec
    .catchall {:try_start_e7 .. :try_end_ec} :catchall_7a

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/16 v20, 0x0

    aput-object v0, v2, v20

    invoke-static {v13, v10, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_de

    :cond_fb
    :goto_fb
    return-void

    :goto_fc
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    new-array v2, v2, [Ljava/lang/Object;

    aput-object v3, v2, v20

    invoke-static {v13, v10, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-static {v14}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    throw v0
.end method

.method private a(Lcom/huawei/openalliance/ad/ppskit/ng;Ljava/io/BufferedOutputStream;Ljava/lang/String;)V
    .registers 18

    move-object/from16 v0, p3

    const-string v2, "totalLength:"

    const-string v3, "http status code = 200, request uri:"

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/ng;->b()I

    move-result v4

    invoke-direct {p0, v4}, Lcom/huawei/openalliance/ad/ppskit/my;->c(I)Z

    move-result v5

    const/4 v10, 0x1

    const/4 v11, 0x0

    const-string v12, "ProxyRequestProcessor"

    const/4 v6, 0x0

    if-nez v5, :cond_ab

    :try_start_15
    iget-object v5, p0, Lcom/huawei/openalliance/ad/ppskit/my;->f:Lcom/huawei/openalliance/ad/ppskit/ml;

    iget-object v7, p0, Lcom/huawei/openalliance/ad/ppskit/my;->d:Lcom/huawei/openalliance/ad/ppskit/mr;

    invoke-virtual {v7}, Lcom/huawei/openalliance/ad/ppskit/mr;->b()Ljava/lang/String;

    move-result-object v7

    invoke-interface {v5, v7, v0}, Lcom/huawei/openalliance/ad/ppskit/ml;->a(Ljava/lang/String;Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/na;

    move-result-object v0
    :try_end_21
    .catchall {:try_start_15 .. :try_end_21} :catchall_a9

    if-nez v0, :cond_27

    invoke-static {v6}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    return-void

    :cond_27
    :try_start_27
    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/na;->b()Ljava/io/OutputStream;

    move-result-object v5
    :try_end_2b
    .catchall {:try_start_27 .. :try_end_2b} :catchall_a9

    const/16 v6, 0xce

    if-ne v4, v6, :cond_71

    :try_start_2f
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/my;->d:Lcom/huawei/openalliance/ad/ppskit/mr;

    invoke-virtual {v3}, Lcom/huawei/openalliance/ad/ppskit/mr;->b()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v12, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/ng;->a()Lcom/huawei/openalliance/ad/ppskit/nc;

    move-result-object v3

    const-string v4, "Content-Range"

    invoke-virtual {v3, v4}, Lcom/huawei/openalliance/ad/ppskit/nc;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3}, Lcom/huawei/openalliance/ad/ppskit/my;->a(Ljava/lang/String;)J

    move-result-wide v3

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v12, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/my;->d:Lcom/huawei/openalliance/ad/ppskit/mr;

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/mr;->d()Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v6

    :goto_6b
    move-wide v8, v6

    move-wide v6, v3

    goto :goto_7d

    :catchall_6e
    move-exception v0

    move-object v6, v5

    goto :goto_b8

    :cond_71
    const/16 v2, 0xc8

    const-wide/16 v6, 0x0

    if-ne v4, v2, :cond_7c

    invoke-direct/range {p0 .. p1}, Lcom/huawei/openalliance/ad/ppskit/my;->b(Lcom/huawei/openalliance/ad/ppskit/ng;)J

    move-result-wide v3

    goto :goto_6b

    :cond_7c
    move-wide v8, v6

    :goto_7d
    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/mp;->a()Lcom/huawei/openalliance/ad/ppskit/mp;

    move-result-object v2

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/my;->d:Lcom/huawei/openalliance/ad/ppskit/mr;

    invoke-virtual {v3}, Lcom/huawei/openalliance/ad/ppskit/mr;->b()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/huawei/openalliance/ad/ppskit/mp;->a(Ljava/lang/String;)J

    move-result-wide v2

    const-string v4, "totalLength: %s, cost: %s"

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v13

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/Object;

    aput-object v13, v3, v11

    aput-object v2, v3, v10

    invoke-static {v12, v4, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    move-object v1, p0

    move-object v2, p1

    move-object/from16 v3, p2

    move-object v4, v0

    invoke-direct/range {v1 .. v9}, Lcom/huawei/openalliance/ad/ppskit/my;->a(Lcom/huawei/openalliance/ad/ppskit/ng;Ljava/io/BufferedOutputStream;Lcom/huawei/openalliance/ad/ppskit/na;Ljava/io/OutputStream;JJ)V
    :try_end_a7
    .catchall {:try_start_2f .. :try_end_a7} :catchall_6e

    move-object v6, v5

    goto :goto_b4

    :catchall_a9
    move-exception v0

    goto :goto_b8

    :cond_ab
    :try_start_ab
    invoke-direct {p0, v4}, Lcom/huawei/openalliance/ad/ppskit/my;->b(I)Z

    move-result v2

    if-eqz v2, :cond_b4

    invoke-direct {p0, v0, v4}, Lcom/huawei/openalliance/ad/ppskit/my;->a(Ljava/lang/String;I)V
    :try_end_b4
    .catchall {:try_start_ab .. :try_end_b4} :catchall_a9

    :cond_b4
    :goto_b4
    invoke-static {v6}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    return-void

    :goto_b8
    :try_start_b8
    const-string v2, "write err: %s"

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    new-array v3, v10, [Ljava/lang/Object;

    aput-object v0, v3, v11

    invoke-static {v12, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_c9
    .catchall {:try_start_b8 .. :try_end_c9} :catchall_cd

    invoke-static {v6}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    return-void

    :catchall_cd
    move-exception v0

    invoke-static {v6}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    throw v0
.end method

.method private a(Ljava/io/BufferedOutputStream;[BI)V
    .registers 5

    const/4 v0, 0x0

    invoke-virtual {p1, p2, v0, p3}, Ljava/io/BufferedOutputStream;->write([BII)V

    invoke-virtual {p1}, Ljava/io/BufferedOutputStream;->flush()V

    return-void
.end method

.method private a(Ljava/lang/String;I)V
    .registers 8

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/my;->g:Ljava/util/Map;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/my;->d:Lcom/huawei/openalliance/ad/ppskit/mr;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/mr;->b()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p2, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    if-nez p2, :cond_43

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/my;->g:Ljava/util/Map;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/my;->d:Lcom/huawei/openalliance/ad/ppskit/mr;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/mr;->b()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    const-wide/32 v2, 0xea60

    add-long/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-interface {p2, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_43
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/my;->g:Ljava/util/Map;

    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_4d
    :goto_4d
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_7d

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/util/Map$Entry;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/my;->g:Ljava/util/Map;

    invoke-interface {p2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Long;

    if-eqz v0, :cond_4d

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    cmp-long v4, v0, v2

    if-gez v4, :cond_4d

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/my;->g:Ljava/util/Map;

    invoke-interface {p2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object p2

    invoke-interface {v0, p2}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_4d

    :cond_7d
    return-void
.end method

.method private a(Ljava/net/Socket;Lcom/huawei/openalliance/ad/ppskit/ng;Ljava/lang/String;)V
    .registers 8

    const-string v0, "ProxyRequestProcessor"

    const/4 v1, 0x0

    :try_start_3
    new-instance v2, Ljava/io/BufferedOutputStream;

    invoke-virtual {p1}, Ljava/net/Socket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;)V
    :try_end_c
    .catchall {:try_start_3 .. :try_end_c} :catchall_2b

    :try_start_c
    const-string v1, "write header to client"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0, p2}, Lcom/huawei/openalliance/ad/ppskit/my;->a(Lcom/huawei/openalliance/ad/ppskit/ng;)Ljava/lang/String;

    move-result-object v1

    const-string v3, "UTF-8"

    invoke-virtual {v1, v3}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/io/OutputStream;->write([B)V

    invoke-direct {p0, p2, v2, p3}, Lcom/huawei/openalliance/ad/ppskit/my;->a(Lcom/huawei/openalliance/ad/ppskit/ng;Ljava/io/BufferedOutputStream;Ljava/lang/String;)V
    :try_end_21
    .catchall {:try_start_c .. :try_end_21} :catchall_28

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/my;->b(Ljava/net/Socket;)V

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    return-void

    :catchall_28
    move-exception p2

    move-object v1, v2

    goto :goto_2c

    :catchall_2b
    move-exception p2

    :goto_2c
    :try_start_2c
    const-string p3, "write header failed: %s"

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p2

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p2, v2, v3

    invoke-static {v0, p3, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_3f
    .catchall {:try_start_2c .. :try_end_3f} :catchall_46

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/my;->b(Ljava/net/Socket;)V

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    return-void

    :catchall_46
    move-exception p2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/my;->b(Ljava/net/Socket;)V

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    throw p2
.end method

.method private a(I)Z
    .registers 3

    const/4 v0, -0x1

    if-eq p1, v0, :cond_5

    const/4 p1, 0x1

    return p1

    :cond_5
    const/4 p1, 0x0

    return p1
.end method

.method private a(IJ)Z
    .registers 10

    int-to-long v0, p1

    const/4 p1, 0x1

    cmp-long v2, v0, p2

    if-nez v2, :cond_7

    return p1

    :cond_7
    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/my;->d:Lcom/huawei/openalliance/ad/ppskit/mr;

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/mr;->d()Ljava/lang/Long;

    move-result-object v2

    new-array v3, p1, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object v2, v3, v4

    const-string v2, "ProxyRequestProcessor"

    const-string v5, "isCompleteLocalResource Range bytes: %d"

    invoke-static {v2, v5, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/my;->d:Lcom/huawei/openalliance/ad/ppskit/mr;

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/mr;->d()Ljava/lang/Long;

    move-result-object v2

    if-nez v2, :cond_22

    return v4

    :cond_22
    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    add-long/2addr v2, v0

    cmp-long v0, v2, p2

    if-nez v0, :cond_2c

    return p1

    :cond_2c
    return v4
.end method

.method private b(Lcom/huawei/openalliance/ad/ppskit/ng;)J
    .registers 8

    const-wide/16 v0, 0x0

    if-nez p1, :cond_5

    return-wide v0

    :cond_5
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/ng;->a()Lcom/huawei/openalliance/ad/ppskit/nc;

    move-result-object p1

    const-string v2, "content-length"

    invoke-virtual {p1, v2}, Lcom/huawei/openalliance/ad/ppskit/nc;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result v2

    const/4 v3, 0x1

    if-eqz v2, :cond_22

    new-array v2, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object p1, v2, v4

    const-string v4, "ProxyRequestProcessor"

    const-string v5, "lengthStr: %s"

    invoke-static {v4, v5, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_22
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_3d

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    const/4 v4, 0x3

    if-ge v2, v4, :cond_30

    goto :goto_3d

    :cond_30
    :try_start_30
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    sub-int/2addr v2, v3

    invoke-virtual {p1, v3, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v0
    :try_end_3d
    .catchall {:try_start_30 .. :try_end_3d} :catchall_3d

    :catchall_3d
    :cond_3d
    :goto_3d
    return-wide v0
.end method

.method public static synthetic b(Lcom/huawei/openalliance/ad/ppskit/my;)Lcom/huawei/openalliance/ad/ppskit/mz;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/my;->h:Lcom/huawei/openalliance/ad/ppskit/mz;

    return-object p0
.end method

.method private b(Ljava/lang/String;)V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/my;->d:Lcom/huawei/openalliance/ad/ppskit/mr;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/mr;->e()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_d

    return-void

    :cond_d
    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/mz;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/my;->d:Lcom/huawei/openalliance/ad/ppskit/mr;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/mr;->e()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/my;->f:Lcom/huawei/openalliance/ad/ppskit/ml;

    invoke-direct {v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/mz;-><init>(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/ml;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/my;->h:Lcom/huawei/openalliance/ad/ppskit/mz;

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/my$2;

    invoke-direct {v0, p0, p1}, Lcom/huawei/openalliance/ad/ppskit/my$2;-><init>(Lcom/huawei/openalliance/ad/ppskit/my;Ljava/lang/String;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->a(Ljava/lang/Runnable;)V

    return-void
.end method

.method private b(Ljava/net/Socket;)V
    .registers 5

    const-string v0, "ProxyRequestProcessor"

    :try_start_2
    const-string v1, "close socket"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/net/Socket;->isInputShutdown()Z

    move-result v1

    if-nez v1, :cond_13

    invoke-virtual {p1}, Ljava/net/Socket;->shutdownInput()V

    goto :goto_13

    :catchall_11
    move-exception p1

    goto :goto_20

    :cond_13
    :goto_13
    invoke-virtual {p1}, Ljava/net/Socket;->isOutputShutdown()Z

    move-result v1

    if-nez v1, :cond_1c

    invoke-virtual {p1}, Ljava/net/Socket;->shutdownOutput()V

    :cond_1c
    invoke-virtual {p1}, Ljava/net/Socket;->close()V
    :try_end_1f
    .catchall {:try_start_2 .. :try_end_1f} :catchall_11

    return-void

    :goto_20
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const-string p1, "close socket failed, %s"

    invoke-static {v0, p1, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method private b()Z
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/my;->j:Lcom/huawei/openalliance/ad/ppskit/mp;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/my;->d:Lcom/huawei/openalliance/ad/ppskit/mr;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/mr;->b()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/mp;->a(Ljava/lang/String;)J

    move-result-wide v0

    iget-wide v2, p0, Lcom/huawei/openalliance/ad/ppskit/my;->k:J

    cmp-long v4, v0, v2

    if-lez v4, :cond_14

    const/4 v0, 0x1

    return v0

    :cond_14
    const/4 v0, 0x0

    return v0
.end method

.method private b(I)Z
    .registers 3

    div-int/lit8 p1, p1, 0x64

    const/4 v0, 0x4

    if-eq p1, v0, :cond_b

    const/4 v0, 0x5

    if-ne p1, v0, :cond_9

    goto :goto_b

    :cond_9
    const/4 p1, 0x0

    return p1

    :cond_b
    :goto_b
    const/4 p1, 0x1

    return p1
.end method

.method public static synthetic c(Lcom/huawei/openalliance/ad/ppskit/my;)Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView$b;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/my;->i:Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView$b;

    return-object p0
.end method

.method private c(I)Z
    .registers 3

    const/16 v0, 0xc8

    if-eq p1, v0, :cond_a

    const/16 v0, 0xce

    if-eq p1, v0, :cond_a

    const/4 p1, 0x1

    return p1

    :cond_a
    const/4 p1, 0x0

    return p1
.end method


# virtual methods
.method public a(Lcom/huawei/openalliance/ad/ppskit/ms;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/my;->l:Lcom/huawei/openalliance/ad/ppskit/ms;

    return-void
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView$b;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/my;->i:Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView$b;

    return-void
.end method

.method public a(Ljava/net/Socket;)V
    .registers 7

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/my;->b()Z

    move-result v0

    if-eqz v0, :cond_20

    const-string v0, "ProxyRequestProcessor"

    const-string v1, "max limit, skip."

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/my;->i:Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView$b;

    if-eqz v0, :cond_15

    const/4 v1, -0x2

    invoke-interface {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView$b;->a(I)V

    :cond_15
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/my;->l:Lcom/huawei/openalliance/ad/ppskit/ms;

    if-eqz v0, :cond_1c

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/ppskit/ms;->a()V

    :cond_1c
    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/my;->b(Ljava/net/Socket;)V

    return-void

    :cond_20
    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/nc;

    invoke-direct {v0}, Lcom/huawei/openalliance/ad/ppskit/nc;-><init>()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/my;->d:Lcom/huawei/openalliance/ad/ppskit/mr;

    if-eqz v1, :cond_3e

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/mr;->a()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_3e

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/my;->d:Lcom/huawei/openalliance/ad/ppskit/mr;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/mr;->a()Ljava/lang/String;

    move-result-object v1

    const-string v2, "Range"

    invoke-virtual {v0, v2, v1}, Lcom/huawei/openalliance/ad/ppskit/nc;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_3e
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/my;->e:Lcom/huawei/openalliance/ad/ppskit/nd;

    new-instance v2, Lcom/huawei/openalliance/ad/ppskit/nf;

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/my;->d:Lcom/huawei/openalliance/ad/ppskit/mr;

    invoke-virtual {v3}, Lcom/huawei/openalliance/ad/ppskit/mr;->b()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    invoke-direct {v2, v3, v0, v4}, Lcom/huawei/openalliance/ad/ppskit/nf;-><init>(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/nc;Ljava/lang/String;)V

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/my$1;

    invoke-direct {v0, p0, p1}, Lcom/huawei/openalliance/ad/ppskit/my$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/my;Ljava/net/Socket;)V

    invoke-interface {v1, v2, v0}, Lcom/huawei/openalliance/ad/ppskit/nd;->a(Lcom/huawei/openalliance/ad/ppskit/nf;Lcom/huawei/openalliance/ad/ppskit/nd$a;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.my.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.my$1)
.class Lcom/huawei/openalliance/ad/ppskit/my$1;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/nd$a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljava/net/Socket;

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/my;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/my;Ljava/net/Socket;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/my$1;->b:Lcom/huawei/openalliance/ad/ppskit/my;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/my$1;->a:Ljava/net/Socket;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lcom/huawei/openalliance/ad/ppskit/ng;)V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/my$1;->b:Lcom/huawei/openalliance/ad/ppskit/my;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/my;->a(Lcom/huawei/openalliance/ad/ppskit/my;)Lcom/huawei/openalliance/ad/ppskit/mr;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/mr;->b()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dp;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    const-string v0, "ProxyRequestProcessor"

    const-string v2, "request remote server success:%s,"

    invoke-static {v0, v2, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/my$1;->b:Lcom/huawei/openalliance/ad/ppskit/my;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/my$1;->a:Ljava/net/Socket;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/my;->a(Lcom/huawei/openalliance/ad/ppskit/my;)Lcom/huawei/openalliance/ad/ppskit/mr;

    move-result-object v2

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/mr;->c()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, p1, v2}, Lcom/huawei/openalliance/ad/ppskit/my;->a(Lcom/huawei/openalliance/ad/ppskit/my;Ljava/net/Socket;Lcom/huawei/openalliance/ad/ppskit/ng;Ljava/lang/String;)V

    return-void
.end method

.method public a(Ljava/lang/Throwable;)V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/my$1;->b:Lcom/huawei/openalliance/ad/ppskit/my;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/my;->a(Lcom/huawei/openalliance/ad/ppskit/my;)Lcom/huawei/openalliance/ad/ppskit/mr;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/mr;->b()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dp;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    const/4 v0, 0x1

    aput-object p1, v1, v0

    const-string p1, "ProxyRequestProcessor"

    const-string v0, "request remote server failed:%s, info:%s"

    invoke-static {p1, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/my$1;->b:Lcom/huawei/openalliance/ad/ppskit/my;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/my$1;->a:Ljava/net/Socket;

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/my;->a(Lcom/huawei/openalliance/ad/ppskit/my;Ljava/net/Socket;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.my.AnonymousClass2 (com.huawei.openalliance.ad.ppskit.my$2)
.class Lcom/huawei/openalliance/ad/ppskit/my$2;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljava/lang/String;

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/my;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/my;Ljava/lang/String;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/my$2;->b:Lcom/huawei/openalliance/ad/ppskit/my;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/my$2;->a:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/my$2;->b:Lcom/huawei/openalliance/ad/ppskit/my;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/my;->b(Lcom/huawei/openalliance/ad/ppskit/my;)Lcom/huawei/openalliance/ad/ppskit/mz;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/my$2;->b:Lcom/huawei/openalliance/ad/ppskit/my;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/my;->a(Lcom/huawei/openalliance/ad/ppskit/my;)Lcom/huawei/openalliance/ad/ppskit/mr;

    move-result-object v1

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/mr;->b()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/my$2;->a:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/mz;->a(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v1, v2, v3

    const-string v1, "ProxyRequestProcessor"

    const-string v3, "check file valid: %s"

    invoke-static {v1, v3, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    if-nez v0, :cond_39

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/my$2;->b:Lcom/huawei/openalliance/ad/ppskit/my;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/my;->c(Lcom/huawei/openalliance/ad/ppskit/my;)Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView$b;

    move-result-object v0

    if-eqz v0, :cond_39

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/my$2$1;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/my$2$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/my$2;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dn;->a(Ljava/lang/Runnable;)V

    :cond_39
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.my.AnonymousClass2.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.my$2$1)
.class Lcom/huawei/openalliance/ad/ppskit/my$2$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/my$2;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/my$2;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/my$2$1;->a:Lcom/huawei/openalliance/ad/ppskit/my$2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/mp;->a()Lcom/huawei/openalliance/ad/ppskit/mp;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/mp;->b(Z)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/my$2$1;->a:Lcom/huawei/openalliance/ad/ppskit/my$2;

    iget-object v0, v0, Lcom/huawei/openalliance/ad/ppskit/my$2;->b:Lcom/huawei/openalliance/ad/ppskit/my;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/my;->c(Lcom/huawei/openalliance/ad/ppskit/my;)Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView$b;

    move-result-object v0

    const/4 v1, -0x3

    invoke-interface {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView$b;->a(I)V

    return-void
.end method
