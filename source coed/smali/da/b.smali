###### Class da.b (da.b)
.class public final Lda/b;
.super Ljava/lang/Object;


# static fields
.field public static final b:Lda/b;


# instance fields
.field public a:Z


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lda/b;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    const-string v1, "com.huawei.appgallery.log.LogAdaptor"

    :try_start_7
    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    const/4 v1, 0x1

    iput-boolean v1, v0, Lda/b;->a:Z
    :try_end_d
    .catch Ljava/lang/ClassNotFoundException; {:try_start_7 .. :try_end_d} :catch_e

    goto :goto_11

    :catch_e
    const/4 v1, 0x0

    iput-boolean v1, v0, Lda/b;->a:Z

    :goto_11
    sput-object v0, Lda/b;->b:Lda/b;

    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/Exception;Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    iget-boolean v0, p0, Lda/b;->a:Z

    if-eqz v0, :cond_a

    sget-object v0, Lda/a;->a:Lda/a;

    invoke-virtual {v0, p2, p3, p1}, Lcom/huawei/appgallery/log/LogAdaptor;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void

    :cond_a
    invoke-static {p2, p3, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method public final b(Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    iget-boolean v0, p0, Lda/b;->a:Z

    if-eqz v0, :cond_a

    sget-object v0, Lda/a;->a:Lda/a;

    invoke-virtual {v0, p1, p2}, Lcom/huawei/appgallery/log/LogAdaptor;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_a
    invoke-static {p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public final c(Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    iget-boolean v0, p0, Lda/b;->a:Z

    if-eqz v0, :cond_a

    sget-object v0, Lda/a;->a:Lda/a;

    invoke-virtual {v0, p1, p2}, Lcom/huawei/appgallery/log/LogAdaptor;->i(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_a
    invoke-static {p1, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public final d(Ljava/lang/String;)V
    .registers 4

    iget-boolean v0, p0, Lda/b;->a:Z

    const-string v1, "X509CertUtil"

    if-eqz v0, :cond_c

    sget-object v0, Lda/a;->a:Lda/a;

    invoke-virtual {v0, v1, p1}, Lcom/huawei/appgallery/log/LogAdaptor;->w(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_c
    invoke-static {v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method
