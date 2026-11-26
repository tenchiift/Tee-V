###### Class com.applovin.impl.ga (com.applovin.impl.ga)
.class public final synthetic Lcom/applovin/impl/ga;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;

.field public final synthetic c:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;Ljava/lang/Object;)V
    .registers 4

    iput p1, p0, Lcom/applovin/impl/ga;->a:I

    iput-object p2, p0, Lcom/applovin/impl/ga;->b:Ljava/lang/Object;

    iput-object p3, p0, Lcom/applovin/impl/ga;->c:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lmf/l;Ljava/lang/String;Lmf/k;)V
    .registers 4

    const/4 p2, 0x4

    iput p2, p0, Lcom/applovin/impl/ga;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/applovin/impl/ga;->b:Ljava/lang/Object;

    iput-object p3, p0, Lcom/applovin/impl/ga;->c:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 14

    iget v0, p0, Lcom/applovin/impl/ga;->a:I

    const/4 v1, 0x0

    iget-object v2, p0, Lcom/applovin/impl/ga;->c:Ljava/lang/Object;

    iget-object v3, p0, Lcom/applovin/impl/ga;->b:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_124

    check-cast v3, Lmf/l;

    check-cast v2, Lmf/k;

    sget-object v0, Lmf/l$c;->b:Lmf/l$c;

    invoke-virtual {v3, v0}, Lmf/l;->a(Lmf/l$c;)V

    iget-object v0, v3, Lmf/l;->a:Landroid/content/Context;

    invoke-static {}, Ljf/a;->a()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_26

    const-string v4, "tracer"

    goto :goto_40

    :cond_26
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "tracer-"

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/16 v6, 0x3a

    const/16 v7, 0x2d

    invoke-virtual {v4, v6, v7}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Landroid/net/Uri;->encode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    :goto_40
    new-instance v5, Ljava/io/File;

    invoke-virtual {v0}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v0

    invoke-direct {v5, v0, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const-string v0, "logs"

    invoke-static {v5, v0}, Lnc/d;->B(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    :try_start_4f
    invoke-static {v0}, Lgf/a;->b(Ljava/io/File;)V
    :try_end_52
    .catch Ljava/io/IOException; {:try_start_4f .. :try_end_52} :catch_53

    goto :goto_58

    :catch_53
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    sget-object v4, Ltf/c;->a:Ltf/c;

    :goto_58
    iget-object v4, v3, Lmf/l;->e:Lmf/l$b;

    invoke-virtual {v4}, Ljava/lang/Enum;->ordinal()I

    move-result v4

    const/4 v5, 0x2

    const/4 v6, 0x1

    const-string v7, "b.log"

    sget-object v8, Lmf/l$b;->b:Lmf/l$b;

    const-string v9, "a.log"

    const/4 v10, 0x0

    if-eqz v4, :cond_ad

    const-wide/32 v11, 0x10000

    if-eq v4, v6, :cond_8e

    if-eq v4, v5, :cond_71

    goto :goto_c2

    :cond_71
    iget-object v4, v3, Lmf/l;->f:Ljava/io/File;

    if-nez v4, :cond_76

    move-object v4, v10

    :cond_76
    invoke-virtual {v4}, Ljava/io/File;->length()J

    move-result-wide v4

    cmp-long v7, v4, v11

    if-lez v7, :cond_c2

    invoke-static {v0, v9}, Lnc/d;->B(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    new-array v4, v6, [Ljava/io/File;

    aput-object v0, v4, v1

    invoke-static {v4}, Lmf/l$a;->a([Ljava/io/File;)V

    iput-object v0, v3, Lmf/l;->f:Ljava/io/File;

    iput-object v8, v3, Lmf/l;->e:Lmf/l$b;

    goto :goto_c2

    :cond_8e
    iget-object v4, v3, Lmf/l;->f:Ljava/io/File;

    if-nez v4, :cond_93

    move-object v4, v10

    :cond_93
    invoke-virtual {v4}, Ljava/io/File;->length()J

    move-result-wide v4

    cmp-long v8, v4, v11

    if-lez v8, :cond_c2

    invoke-static {v0, v7}, Lnc/d;->B(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    new-array v4, v6, [Ljava/io/File;

    aput-object v0, v4, v1

    invoke-static {v4}, Lmf/l$a;->a([Ljava/io/File;)V

    iput-object v0, v3, Lmf/l;->f:Ljava/io/File;

    sget-object v0, Lmf/l$b;->c:Lmf/l$b;

    iput-object v0, v3, Lmf/l;->e:Lmf/l$b;

    goto :goto_c2

    :cond_ad
    invoke-static {v0, v9}, Lnc/d;->B(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v4

    invoke-static {v0, v7}, Lnc/d;->B(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    new-array v5, v5, [Ljava/io/File;

    aput-object v4, v5, v1

    aput-object v0, v5, v6

    invoke-static {v5}, Lmf/l$a;->a([Ljava/io/File;)V

    iput-object v4, v3, Lmf/l;->f:Ljava/io/File;

    iput-object v8, v3, Lmf/l;->e:Lmf/l$b;

    :cond_c2
    :goto_c2
    :try_start_c2
    new-instance v0, Ljava/io/FileOutputStream;

    iget-object v1, v3, Lmf/l;->f:Ljava/io/File;

    if-nez v1, :cond_c9

    goto :goto_ca

    :cond_c9
    move-object v10, v1

    :goto_ca
    invoke-direct {v0, v10, v6}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V

    new-instance v1, Ljava/io/DataOutputStream;

    invoke-direct {v1, v0}, Ljava/io/DataOutputStream;-><init>(Ljava/io/OutputStream;)V
    :try_end_d2
    .catch Ljava/io/IOException; {:try_start_c2 .. :try_end_d2} :catch_ed

    :try_start_d2
    iget-wide v3, v2, Lmf/k;->a:J

    invoke-virtual {v1, v3, v4}, Ljava/io/DataOutputStream;->writeLong(J)V

    iget-object v0, v2, Lmf/k;->b:[B

    array-length v2, v0

    invoke-virtual {v1, v2}, Ljava/io/DataOutputStream;->writeInt(I)V

    invoke-interface {v1, v0}, Ljava/io/DataOutput;->write([B)V

    sget-object v0, Lcc/r;->a:Lcc/r;
    :try_end_e2
    .catchall {:try_start_d2 .. :try_end_e2} :catchall_e6

    :try_start_e2
    invoke-interface {v1}, Ljava/io/Closeable;->close()V
    :try_end_e5
    .catch Ljava/io/IOException; {:try_start_e2 .. :try_end_e5} :catch_ed

    goto :goto_ed

    :catchall_e6
    move-exception v0

    :try_start_e7
    throw v0
    :try_end_e8
    .catchall {:try_start_e7 .. :try_end_e8} :catchall_e8

    :catchall_e8
    move-exception v2

    :try_start_e9
    invoke-static {v1, v0}, Ljd/a;->c(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v2
    :try_end_ed
    .catch Ljava/io/IOException; {:try_start_e9 .. :try_end_ed} :catch_ed

    :catch_ed
    :goto_ed
    return-void

    :pswitch_ee
    check-cast v3, Lm6/b$b;

    check-cast v2, Landroid/net/Uri;

    iput-boolean v1, v3, Lm6/b$b;->i:Z

    invoke-virtual {v3, v2}, Lm6/b$b;->b(Landroid/net/Uri;)V

    return-void

    :pswitch_f8
    check-cast v3, Le7/p;

    check-cast v2, Ljava/lang/Exception;

    iget-object v0, v3, Le7/p;->b:Lc5/n1$b;

    sget v1, Ld7/j0;->a:I

    iget-object v0, v0, Lc5/n1$b;->a:Lc5/n1;

    iget-object v0, v0, Lc5/n1;->l:Ld5/a;

    invoke-virtual {v0}, Ld5/a;->e0()Ld5/b$a;

    move-result-object v1

    new-instance v3, Landroidx/appcompat/widget/z;

    invoke-direct {v3, v1, v2}, Landroidx/appcompat/widget/z;-><init>(Ld5/b$a;Ljava/lang/Exception;)V

    const/16 v2, 0x40e

    invoke-virtual {v0, v1, v2, v3}, Ld5/a;->f0(Ld5/b$a;ILd7/o$a;)V

    return-void

    :pswitch_113
    check-cast v3, Lcom/applovin/impl/y1;

    check-cast v2, Ljava/lang/String;

    invoke-static {v3, v2}, Lcom/applovin/impl/y1;->n(Lcom/applovin/impl/y1;Ljava/lang/String;)V

    return-void

    :pswitch_11b
    check-cast v3, Lcom/applovin/impl/m5;

    check-cast v2, Lcom/applovin/impl/m3;

    invoke-static {v3, v2}, Lcom/applovin/impl/m5;->e(Lcom/applovin/impl/m5;Lcom/applovin/impl/m3;)V

    return-void

    nop

    :pswitch_data_124
    .packed-switch 0x0
        :pswitch_11b
        :pswitch_113
        :pswitch_f8
        :pswitch_ee
    .end packed-switch
.end method
