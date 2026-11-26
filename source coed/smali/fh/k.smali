###### Class fh.k (fh.k)
.class public final Lfh/k;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# virtual methods
.method public final run()V
    .registers 8
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "PackageManagerGetSignatures"
        }
    .end annotation

    sget-object v0, Lxa/k;->a:[Ljava/lang/String;

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    invoke-virtual {v1}, Lstudio/scillarium/ottnavigator/b;->l()Z

    move-result v1

    if-nez v1, :cond_17

    goto/16 :goto_d5

    :cond_17
    sget-object v1, Lvh/h1;->a:Lvh/h1;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget v1, Lvh/h1;->b:I

    const/4 v2, -0x1

    if-ne v1, v2, :cond_23

    goto/16 :goto_d5

    :cond_23
    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const/16 v3, 0x40

    invoke-virtual {v2, v1, v3}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v1

    iget-object v1, v1, Landroid/content/pm/PackageInfo;->signatures:[Landroid/content/pm/Signature;

    const/4 v2, 0x0

    if-nez v1, :cond_3c

    new-array v1, v2, [Landroid/content/pm/Signature;

    :cond_3c
    array-length v3, v1

    if-lez v3, :cond_76

    aget-object v1, v1, v2

    const-wide v3, 0x1ada00000000L

    invoke-static {v3, v4, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v3

    sget-object v4, Lag/g0;->c:Lcc/n;

    const-wide v4, 0x1ade00000000L

    invoke-static {v4, v5}, Lxa/k;->a(J)Ljava/lang/String;

    invoke-virtual {v1}, Landroid/content/pm/Signature;->toByteArray()[B

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/security/MessageDigest;->update([B)V

    invoke-virtual {v3}, Ljava/security/MessageDigest;->digest()[B

    move-result-object v1

    invoke-static {v1, v2}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object v1

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v3

    invoke-virtual {v3}, Lstudio/scillarium/ottnavigator/b;->j()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, La4/b;->i(Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    mul-int/lit8 v1, v1, 0xd

    goto :goto_77

    :cond_76
    const/4 v1, 0x0

    :goto_77
    const-wide v3, 0x1aea00000000L    # 1.46205509997507E-310

    invoke-static {v3, v4, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v0

    sget-object v3, Llg/a;->a:Lag/x;

    sget-object v3, Lnl;->a:Lnl;

    invoke-virtual {v3}, Lnl;->e()[B

    move-result-object v4

    if-eqz v4, :cond_b1

    sget-object v5, Lag/g0;->c:Lcc/n;

    const-wide v5, 0x1aee00000000L

    invoke-static {v5, v6}, Lxa/k;->a(J)Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/security/MessageDigest;->update([B)V

    invoke-virtual {v0}, Ljava/security/MessageDigest;->digest()[B

    move-result-object v0

    invoke-static {v0, v2}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object v0

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    invoke-virtual {v2}, Lstudio/scillarium/ottnavigator/b;->j()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, La4/b;->i(Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    mul-int/lit8 v2, v0, 0xd

    :cond_b1
    sub-int/2addr v1, v2

    if-eqz v1, :cond_d5

    sget-object v0, Lag/g0;->c:Lcc/n;

    const-wide v0, 0x1afa00000000L

    invoke-static {v0, v1}, Lxa/k;->a(J)Ljava/lang/String;

    if-eqz v2, :cond_d5

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    invoke-virtual {v0}, Lstudio/scillarium/ottnavigator/b;->l()Z

    move-result v0

    if-eqz v0, :cond_cf

    sget-object v0, Lvh/p;->a:Lcc/n;

    invoke-static {}, Lvh/p;->a()V

    :cond_cf
    invoke-virtual {v3}, Lnl;->l()V

    const/4 v0, 0x1

    sput-boolean v0, Llg/a;->b:Z

    :cond_d5
    :goto_d5
    return-void
.end method
