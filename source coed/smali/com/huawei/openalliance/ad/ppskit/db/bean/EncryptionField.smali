###### Class com.huawei.openalliance.ad.ppskit.db.bean.EncryptionField (com.huawei.openalliance.ad.ppskit.db.bean.EncryptionField)
.class public Lcom/huawei/openalliance/ad/ppskit/db/bean/EncryptionField;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/io/Serializable;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<DATA:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Ljava/io/Serializable;"
    }
.end annotation


# static fields
.field private static final a:Ljava/lang/String; = "EncryptionField"

.field private static final b:J = 0x1d011f4L


# instance fields
.field private c:Ljava/lang/Class;

.field private d:Ljava/lang/Class;

.field private e:Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TDATA;"
        }
    .end annotation
.end field

.field private f:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/Class;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/db/bean/EncryptionField;->c:Ljava/lang/Class;

    return-void
.end method

.method public constructor <init>(Ljava/lang/Class;Ljava/lang/Class;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/db/bean/EncryptionField;->c:Ljava/lang/Class;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/db/bean/EncryptionField;->d:Ljava/lang/Class;

    return-void
.end method


# virtual methods
.method public a()Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TDATA;"
        }
    .end annotation

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/db/bean/EncryptionField;->e:Ljava/lang/Object;

    return-object v0
.end method

.method public a(Landroid/content/Context;)Ljava/lang/Object;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")TDATA;"
        }
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x1

    :try_start_2
    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/db/bean/EncryptionField;->c:Ljava/lang/Class;

    const-class v3, Ljava/lang/String;

    if-ne v2, v3, :cond_21

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/db/bean/EncryptionField;->e:Ljava/lang/Object;

    check-cast v2, Ljava/lang/String;

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_3c

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/cw;->c(Landroid/content/Context;)[B

    move-result-object p1

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/db/bean/EncryptionField;->f:Ljava/lang/String;

    invoke-static {v2, p1}, Lcom/huawei/openalliance/ad/ppskit/utils/j;->c(Ljava/lang/String;[B)Ljava/lang/String;

    move-result-object p1

    :goto_1c
    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/db/bean/EncryptionField;->e:Ljava/lang/Object;

    goto :goto_3c

    :catchall_1f
    move-exception p1

    goto :goto_3f

    :cond_21
    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/db/bean/EncryptionField;->e:Ljava/lang/Object;

    if-nez v2, :cond_3c

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/cw;->c(Landroid/content/Context;)[B

    move-result-object p1

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/db/bean/EncryptionField;->f:Ljava/lang/String;

    invoke-static {v2, p1}, Lcom/huawei/openalliance/ad/ppskit/utils/j;->c(Ljava/lang/String;[B)Ljava/lang/String;

    move-result-object p1

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/db/bean/EncryptionField;->c:Ljava/lang/Class;

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/db/bean/EncryptionField;->d:Ljava/lang/Class;

    new-array v4, v1, [Ljava/lang/Class;

    aput-object v3, v4, v0

    invoke-static {p1, v2, v4}, Lcom/huawei/openalliance/ad/ppskit/utils/bq;->b(Ljava/lang/String;Ljava/lang/Class;[Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    goto :goto_1c

    :cond_3c
    :goto_3c
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/db/bean/EncryptionField;->e:Ljava/lang/Object;
    :try_end_3e
    .catchall {:try_start_2 .. :try_end_3e} :catchall_1f

    return-object p1

    :goto_3f
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    new-array v1, v1, [Ljava/lang/Object;

    aput-object v2, v1, v0

    const-string v0, "EncryptionField"

    const-string v2, "cbcDecrypt failed: %s, reset "

    invoke-static {v0, v2, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    const/4 v0, 0x3

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(ILjava/lang/Throwable;)V

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/cw;->c()V

    const/4 p1, 0x0

    return-object p1
.end method

.method public a([B)Ljava/lang/Object;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B)TDATA;"
        }
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x1

    :try_start_2
    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/db/bean/EncryptionField;->c:Ljava/lang/Class;

    const-class v3, Ljava/lang/String;

    if-ne v2, v3, :cond_1d

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/db/bean/EncryptionField;->e:Ljava/lang/Object;

    check-cast v2, Ljava/lang/String;

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_34

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/db/bean/EncryptionField;->f:Ljava/lang/String;

    invoke-static {v2, p1}, Lcom/huawei/openalliance/ad/ppskit/utils/j;->c(Ljava/lang/String;[B)Ljava/lang/String;

    move-result-object p1

    :goto_18
    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/db/bean/EncryptionField;->e:Ljava/lang/Object;

    goto :goto_34

    :catchall_1b
    move-exception p1

    goto :goto_37

    :cond_1d
    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/db/bean/EncryptionField;->e:Ljava/lang/Object;

    if-nez v2, :cond_34

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/db/bean/EncryptionField;->f:Ljava/lang/String;

    invoke-static {v2, p1}, Lcom/huawei/openalliance/ad/ppskit/utils/j;->c(Ljava/lang/String;[B)Ljava/lang/String;

    move-result-object p1

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/db/bean/EncryptionField;->c:Ljava/lang/Class;

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/db/bean/EncryptionField;->d:Ljava/lang/Class;

    new-array v4, v1, [Ljava/lang/Class;

    aput-object v3, v4, v0

    invoke-static {p1, v2, v4}, Lcom/huawei/openalliance/ad/ppskit/utils/bq;->b(Ljava/lang/String;Ljava/lang/Class;[Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    goto :goto_18

    :cond_34
    :goto_34
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/db/bean/EncryptionField;->e:Ljava/lang/Object;
    :try_end_36
    .catchall {:try_start_2 .. :try_end_36} :catchall_1b

    return-object p1

    :goto_37
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    new-array v1, v1, [Ljava/lang/Object;

    aput-object v2, v1, v0

    const-string v0, "EncryptionField"

    const-string v2, "cbcDecrypt failed: %s, reset "

    invoke-static {v0, v2, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    const/4 v0, 0x3

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(ILjava/lang/Throwable;)V

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/cw;->c()V

    const/4 p1, 0x0

    return-object p1
.end method

.method public a(Ljava/lang/Object;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TDATA;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/db/bean/EncryptionField;->e:Ljava/lang/Object;

    return-void
.end method

.method public a(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/db/bean/EncryptionField;->f:Ljava/lang/String;

    return-void
.end method

.method public b()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/db/bean/EncryptionField;->f:Ljava/lang/String;

    return-object v0
.end method

.method public b([B)Ljava/lang/String;
    .registers 4

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EncryptionField;->a([B)Ljava/lang/Object;

    move-result-object v0

    instance-of v1, v0, Ljava/lang/String;

    if-eqz v1, :cond_11

    check-cast v0, Ljava/lang/String;

    :goto_a
    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/utils/j;->a(Ljava/lang/String;[B)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/db/bean/EncryptionField;->f:Ljava/lang/String;

    goto :goto_16

    :cond_11
    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/bq;->b(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    goto :goto_a

    :goto_16
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/db/bean/EncryptionField;->f:Ljava/lang/String;

    return-object p1
.end method

.method public c()Z
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/db/bean/EncryptionField;->e:Ljava/lang/Object;

    instance-of v1, v0, Ljava/lang/String;

    const/4 v2, 0x1

    if-eqz v1, :cond_f

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    xor-int/2addr v0, v2

    return v0

    :cond_f
    if-eqz v0, :cond_12

    return v2

    :cond_12
    const/4 v0, 0x0

    return v0
.end method

.method public d()Z
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/db/bean/EncryptionField;->f:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method
