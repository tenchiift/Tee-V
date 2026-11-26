###### Class com.huawei.openalliance.ad.ppskit.lv (com.huawei.openalliance.ad.ppskit.lv)
.class public final Lcom/huawei/openalliance/ad/ppskit/lv;
.super Lcom/huawei/openalliance/ad/ppskit/lu;


# static fields
.field private static final b:Ljava/lang/String; = "FileLogNode"

.field private static final c:J = 0x400000L


# instance fields
.field private d:Ljava/io/File;


# direct methods
.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/lu;-><init>()V

    return-void
.end method

.method public static a()Lcom/huawei/openalliance/ad/ppskit/mc;
    .registers 2

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/ma;

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/lv;

    invoke-direct {v1}, Lcom/huawei/openalliance/ad/ppskit/lv;-><init>()V

    invoke-direct {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/ma;-><init>(Lcom/huawei/openalliance/ad/ppskit/mc;)V

    return-object v0
.end method

.method private a(Ljava/lang/String;)V
    .registers 4

    if-nez p1, :cond_3

    goto :goto_24

    :cond_3
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/lv;->d:Ljava/io/File;

    if-eqz v0, :cond_24

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 p1, 0xa

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/lv;->b(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_24

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/lv;->d:Ljava/io/File;

    const/4 v1, 0x1

    invoke-static {v0, p1, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/ao;->a(Ljava/io/File;Ljava/lang/String;Z)Z

    :cond_24
    :goto_24
    return-void
.end method

.method private b(Ljava/lang/String;)Z
    .registers 7

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/lv;->d:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v0

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    int-to-long v2, p1

    add-long/2addr v0, v2

    const-wide/32 v2, 0x400000

    const/4 p1, 0x1

    cmp-long v4, v0, v2

    if-lez v4, :cond_52

    new-instance v0, Ljava/io/File;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/lv;->d:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ".bak"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_3b

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    move-result v1

    goto :goto_3c

    :cond_3b
    const/4 v1, 0x1

    :goto_3c
    const/4 v2, 0x0

    const-string v3, "FileLogNode"

    if-eqz v1, :cond_4f

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/lv;->d:Ljava/io/File;

    invoke-virtual {v1, v0}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v0

    if-nez v0, :cond_52

    const-string p1, "Failed to backup the log file."

    :goto_4b
    invoke-static {v3, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return v2

    :cond_4f
    const-string p1, "Cannot rename log file to bak."

    goto :goto_4b

    :cond_52
    return p1
.end method


# virtual methods
.method public a(Ljava/lang/String;Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/mc;
    .registers 6

    const-string v0, "FileLogNode"

    if-eqz p2, :cond_4b

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_b

    goto :goto_4b

    :cond_b
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/lv;->d:Ljava/io/File;

    if-nez v1, :cond_45

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_45

    new-instance v1, Ljava/io/File;

    const-string v2, "Log"

    invoke-direct {v1, p1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->isDirectory()Z

    move-result p1

    if-nez p1, :cond_28

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/ao;->f(Ljava/io/File;)Z

    move-result p1

    if-eqz p1, :cond_45

    :cond_28
    new-instance p1, Ljava/io/File;

    const-string v0, ".log"

    invoke-virtual {p2, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, v1, p2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/lv;->d:Ljava/io/File;

    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Ljava/io/File;->setReadable(Z)Z

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/lv;->d:Ljava/io/File;

    invoke-virtual {p1, p2}, Ljava/io/File;->setWritable(Z)Z

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/lv;->d:Ljava/io/File;

    const/4 p2, 0x0

    invoke-virtual {p1, p2, p2}, Ljava/io/File;->setExecutable(ZZ)Z

    return-object p0

    :cond_45
    const-string p1, "Failed to initialize the file logger."

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object p0

    :cond_4b
    :goto_4b
    const-string p1, "Failed to initialize the file logger, parameter error."

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object p0
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/me;ILjava/lang/String;)V
    .registers 6

    if-nez p1, :cond_3

    goto :goto_24

    :cond_3
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/me;->a()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/me;->c()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/lv;->a(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/lu;->a:Lcom/huawei/openalliance/ad/ppskit/mc;

    if-eqz v0, :cond_24

    invoke-interface {v0, p1, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/mc;->a(Lcom/huawei/openalliance/ad/ppskit/me;ILjava/lang/String;)V

    :cond_24
    :goto_24
    return-void
.end method
