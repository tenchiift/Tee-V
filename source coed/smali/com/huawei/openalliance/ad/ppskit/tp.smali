###### Class com.huawei.openalliance.ad.ppskit.tp (com.huawei.openalliance.ad.ppskit.tp)
.class public Lcom/huawei/openalliance/ad/ppskit/tp;
.super Ljava/lang/Object;


# static fields
.field private static final a:Ljava/lang/String; = "MonitorUrlFomatter"

.field private static final b:Ljava/lang/String; = "__HWPPSREQUESTID__"

.field private static final c:Ljava/lang/String; = "__TS__"

.field private static final d:I = 0x7

.field private static final e:Ljava/lang/String; = "_"

.field private static final f:Ljava/lang/String; = "-"


# instance fields
.field private g:Lcom/huawei/openalliance/ad/ppskit/kl;


# direct methods
.method private constructor <init>(Landroid/content/Context;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/handlers/af;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kl;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/tp;->g:Lcom/huawei/openalliance/ad/ppskit/kl;

    return-void
.end method

.method public static a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/tp;
    .registers 2

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/tp;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/tp;-><init>(Landroid/content/Context;)V

    return-object v0
.end method

.method private a(Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/tp;->g:Lcom/huawei/openalliance/ad/ppskit/kl;

    invoke-interface {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/kl;->i(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1d

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->a()Ljava/lang/String;

    move-result-object v0

    const-string v1, "-"

    const-string v2, ""

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/tp;->g:Lcom/huawei/openalliance/ad/ppskit/kl;

    invoke-interface {v1, p1, v0}, Lcom/huawei/openalliance/ad/ppskit/kl;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1d
    return-object v0
.end method

.method private a(Ljava/lang/String;I)Ljava/lang/String;
    .registers 5

    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/tp;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string p1, "_"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const/4 v1, 0x7

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/cw;->a(I)[B

    move-result-object v1

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/ax;->a([B)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private a(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 9

    const-string v0, "MonitorUrlFomatter"

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_e

    invoke-direct {p0, p1, v2}, Lcom/huawei/openalliance/ad/ppskit/tp;->a(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_e
    :try_start_e
    const-string v1, "_"

    invoke-virtual {p2, v1}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v1

    if-lez v1, :cond_44

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v3

    sub-int/2addr v3, v2

    if-ge v1, v3, :cond_44

    add-int/2addr v1, v2

    invoke-virtual {p2, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_3e

    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    add-int/2addr v3, v2

    new-instance v4, Ljava/lang/StringBuffer;

    invoke-direct {v4}, Ljava/lang/StringBuffer;-><init>()V

    const/4 v5, 0x0

    invoke-virtual {v4, p2, v5, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/CharSequence;II)Ljava/lang/StringBuffer;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    invoke-virtual {v4}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_3e
    const-string p2, "requestId format is illegal. seq is empty"

    :goto_40
    invoke-static {v0, p2}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_50

    :cond_44
    const-string p2, "requestId format is illegal."
    :try_end_46
    .catch Ljava/lang/NumberFormatException; {:try_start_e .. :try_end_46} :catch_4d
    .catch Ljava/lang/Exception; {:try_start_e .. :try_end_46} :catch_47

    goto :goto_40

    :catch_47
    const-string p2, "increaseRequestIdSeqNum has exception"

    :goto_49
    invoke-static {v0, p2}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_50

    :catch_4d
    const-string p2, "seq has format exception:"

    goto :goto_49

    :goto_50
    invoke-direct {p0, p1, v2}, Lcom/huawei/openalliance/ad/ppskit/tp;->a(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private a(J)Z
    .registers 6

    const-wide/32 v0, -0x1b207

    cmp-long v2, p1, v0

    if-eqz v2, :cond_f

    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-lez v2, :cond_f

    const/4 p1, 0x1

    return p1

    :cond_f
    const/4 p1, 0x0

    return p1
.end method


# virtual methods
.method public a(Ljava/lang/String;Ljava/lang/String;J)Lcom/huawei/openalliance/ad/ppskit/tp$a;
    .registers 8

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_f

    const-string p1, "MonitorUrlFomatter"

    const-string p2, " url is empty"

    invoke-static {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x0

    return-object p1

    :cond_f
    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/tp$a;

    invoke-direct {v0}, Lcom/huawei/openalliance/ad/ppskit/tp$a;-><init>()V

    invoke-static {v0, p2}, Lcom/huawei/openalliance/ad/ppskit/tp$a;->a(Lcom/huawei/openalliance/ad/ppskit/tp$a;Ljava/lang/String;)Ljava/lang/String;

    const/4 v1, 0x1

    invoke-direct {p0, p1, v1}, Lcom/huawei/openalliance/ad/ppskit/tp;->a(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/tp$a;->b(Lcom/huawei/openalliance/ad/ppskit/tp$a;Ljava/lang/String;)Ljava/lang/String;

    const-string v1, "__HWPPSREQUESTID__"

    invoke-virtual {p2, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v2

    if-lez v2, :cond_2e

    invoke-virtual {p2, v1, p1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/tp$a;->a(Lcom/huawei/openalliance/ad/ppskit/tp$a;Ljava/lang/String;)Ljava/lang/String;

    :cond_2e
    const-string p1, "__TS__"

    invoke-virtual {p2, p1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    if-lez v1, :cond_4b

    invoke-direct {p0, p3, p4}, Lcom/huawei/openalliance/ad/ppskit/tp;->a(J)Z

    move-result v1

    if-eqz v1, :cond_4b

    invoke-static {p3, p4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p3

    invoke-static {p3}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p1, p3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/tp$a;->a(Lcom/huawei/openalliance/ad/ppskit/tp$a;Ljava/lang/String;)Ljava/lang/String;

    :cond_4b
    return-object v0
.end method

.method public a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;J)Lcom/huawei/openalliance/ad/ppskit/tp$a;
    .registers 8

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_f

    const-string p1, "MonitorUrlFomatter"

    const-string p2, " url is empty"

    invoke-static {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x0

    return-object p1

    :cond_f
    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/tp$a;

    invoke-direct {v0}, Lcom/huawei/openalliance/ad/ppskit/tp$a;-><init>()V

    invoke-static {v0, p2}, Lcom/huawei/openalliance/ad/ppskit/tp$a;->a(Lcom/huawei/openalliance/ad/ppskit/tp$a;Ljava/lang/String;)Ljava/lang/String;

    invoke-static {p3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_23

    const/4 p3, 0x1

    invoke-direct {p0, p1, p3}, Lcom/huawei/openalliance/ad/ppskit/tp;->a(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p1

    goto :goto_27

    :cond_23
    invoke-direct {p0, p1, p3}, Lcom/huawei/openalliance/ad/ppskit/tp;->a(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    :goto_27
    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/tp$a;->b(Lcom/huawei/openalliance/ad/ppskit/tp$a;Ljava/lang/String;)Ljava/lang/String;

    const-string p3, "__HWPPSREQUESTID__"

    invoke-virtual {p2, p3}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    if-lez v1, :cond_39

    invoke-virtual {p2, p3, p1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/tp$a;->a(Lcom/huawei/openalliance/ad/ppskit/tp$a;Ljava/lang/String;)Ljava/lang/String;

    :cond_39
    const-string p1, "__TS__"

    invoke-virtual {p2, p1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result p3

    if-lez p3, :cond_56

    invoke-direct {p0, p4, p5}, Lcom/huawei/openalliance/ad/ppskit/tp;->a(J)Z

    move-result p3

    if-eqz p3, :cond_56

    invoke-static {p4, p5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p3

    invoke-static {p3}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p1, p3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/tp$a;->a(Lcom/huawei/openalliance/ad/ppskit/tp$a;Ljava/lang/String;)Ljava/lang/String;

    :cond_56
    return-object v0
.end method

###### Class com.huawei.openalliance.ad.ppskit.tp.a (com.huawei.openalliance.ad.ppskit.tp$a)
.class public Lcom/huawei/openalliance/ad/ppskit/tp$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# instance fields
.field private a:Ljava/lang/String;

.field private b:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/tp$a;Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/tp$a;->a:Ljava/lang/String;

    return-object p1
.end method

.method public static synthetic b(Lcom/huawei/openalliance/ad/ppskit/tp$a;Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/tp$a;->b:Ljava/lang/String;

    return-object p1
.end method


# virtual methods
.method public a()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/tp$a;->a:Ljava/lang/String;

    return-object v0
.end method

.method public a(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/tp$a;->a:Ljava/lang/String;

    return-void
.end method

.method public b()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/tp$a;->b:Ljava/lang/String;

    return-object v0
.end method

.method public b(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/tp$a;->b:Ljava/lang/String;

    return-void
.end method
