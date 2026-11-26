###### Class vh.h1 (vh.h1)
.class public final Lvh/h1;
.super Ljava/lang/Object;


# static fields
.field public static final a:Lvh/h1;

.field public static volatile b:I


# direct methods
.method static constructor <clinit>()V
    .registers 4

    new-instance v0, Lvh/h1;

    invoke-direct {v0}, Lvh/h1;-><init>()V

    sput-object v0, Lvh/h1;->a:Lvh/h1;

    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sget-wide v2, Lag/g0;->a:J

    add-long/2addr v0, v2

    const/16 v2, 0x3e8

    int-to-long v2, v2

    div-long/2addr v0, v2

    long-to-int v1, v0

    sput v1, Lvh/h1;->b:I

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a(Landroid/content/Context;[I)Z
    .registers 9
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "PackageManagerGetSignatures"
        }
    .end annotation

    sget v0, Lvh/h1;->b:I

    const/4 v1, -0x1

    const/4 v2, 0x1

    if-ne v0, v1, :cond_7

    goto :goto_6b

    :cond_7
    array-length v0, p1

    if-nez v0, :cond_b

    goto :goto_6b

    :cond_b
    const/4 v0, 0x0

    aget p1, p1, v0

    :try_start_e
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    const/16 v3, 0x40

    invoke-virtual {v1, p0, v3}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object p0

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iget-object p0, p0, Landroid/content/pm/PackageInfo;->signatures:[Landroid/content/pm/Signature;

    if-nez p0, :cond_2a

    new-array p0, v0, [Landroid/content/pm/Signature;

    goto :goto_2a

    :catch_28
    move-exception p0

    goto :goto_6d

    :cond_2a
    :goto_2a
    array-length v3, p0

    const/4 v4, 0x0

    :goto_2c
    if-ge v4, v3, :cond_65

    aget-object v5, p0, v4

    sget-object v6, Lvh/f1;->a:Lcc/n;

    invoke-virtual {v6}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    invoke-static {v6}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v6

    invoke-virtual {v5}, Landroid/content/pm/Signature;->toByteArray()[B

    move-result-object v5

    invoke-virtual {v6, v5}, Ljava/security/MessageDigest;->update([B)V

    invoke-virtual {v6}, Ljava/security/MessageDigest;->digest()[B

    move-result-object v5

    invoke-static {v5, v0}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object v5

    sget-object v6, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v6

    invoke-virtual {v6}, Lstudio/scillarium/ottnavigator/b;->j()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, La4/b;->i(Ljava/lang/String;Ljava/lang/String;)I

    move-result v5

    if-ne p1, v5, :cond_62

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v1, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_62
    add-int/lit8 v4, v4, 0x1

    goto :goto_2c

    :cond_65
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result p0
    :try_end_69
    .catch Ljava/lang/Exception; {:try_start_e .. :try_end_69} :catch_28

    if-ne p0, v2, :cond_6c

    :goto_6b
    return v2

    :cond_6c
    return v0

    :goto_6d
    const/4 p1, 0x0

    invoke-static {p0, p1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return v0
.end method

.method public static b(Landroid/content/Context;)V
    .registers 9
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "PackageManagerGetSignatures"
        }
    .end annotation

    sget v0, Lvh/h1;->b:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_6

    return-void

    :cond_6
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0x40

    invoke-virtual {v0, v1, v2}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v0

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iget-object v0, v0, Landroid/content/pm/PackageInfo;->signatures:[Landroid/content/pm/Signature;

    const/4 v2, 0x0

    if-nez v0, :cond_20

    new-array v0, v2, [Landroid/content/pm/Signature;

    :cond_20
    array-length v3, v0

    const/4 v4, 0x0

    :goto_22
    if-ge v4, v3, :cond_5e

    aget-object v5, v0, v4

    sget-object v6, Lvh/f1;->a:Lcc/n;

    invoke-virtual {v6}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    invoke-static {v6}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v6

    invoke-virtual {v5}, Landroid/content/pm/Signature;->toByteArray()[B

    move-result-object v5

    invoke-virtual {v6, v5}, Ljava/security/MessageDigest;->update([B)V

    invoke-virtual {v6}, Ljava/security/MessageDigest;->digest()[B

    move-result-object v5

    invoke-static {v5, v2}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object v5

    sget-object v6, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v6

    invoke-virtual {v6}, Lstudio/scillarium/ottnavigator/b;->j()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, La4/b;->i(Ljava/lang/String;Ljava/lang/String;)I

    move-result v6

    new-instance v7, Lcc/j;

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-direct {v7, v5, v6}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v1, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v4, v4, 0x1

    goto :goto_22

    :cond_5e
    new-instance v0, Landroidx/appcompat/app/g$a;

    invoke-direct {v0, p0}, Landroidx/appcompat/app/g$a;-><init>(Landroid/content/Context;)V

    sget-object p0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p0

    invoke-virtual {p0}, Lstudio/scillarium/ottnavigator/b;->f()Ljava/lang/String;

    move-result-object p0

    iget-object v2, v0, Landroidx/appcompat/app/g$a;->a:Landroidx/appcompat/app/AlertController$b;

    iput-object p0, v2, Landroidx/appcompat/app/AlertController$b;->f:Ljava/lang/String;

    new-instance v5, Lsh/h1;

    const/4 p0, 0x6

    invoke-direct {v5, p0}, Lsh/h1;-><init>(I)V

    const/16 v6, 0x1e

    const-string v2, "\n"

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-static/range {v1 .. v6}, Ldc/s;->h0(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/String;Lpc/l;I)Ljava/lang/String;

    move-result-object p0

    iget-object v1, v0, Landroidx/appcompat/app/g$a;->a:Landroidx/appcompat/app/AlertController$b;

    iput-object p0, v1, Landroidx/appcompat/app/AlertController$b;->f:Ljava/lang/String;

    new-instance p0, Lvh/g1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const v1, 0x7f130063

    invoke-virtual {v0, v1, p0}, Landroidx/appcompat/app/g$a;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/g$a;

    move-result-object p0

    invoke-virtual {p0}, Landroidx/appcompat/app/g$a;->create()Landroidx/appcompat/app/g;

    move-result-object p0

    invoke-virtual {p0}, Landroid/app/Dialog;->show()V

    return-void
.end method

.method public static c(Ljava/io/StringReader;)Lkh/b;
    .registers 3

    new-instance v0, Lkh/b;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lkh/b;-><init>(Ljava/io/Reader;Z)V

    return-object v0
.end method

.method public static d(Lvh/h1;Ljava/io/BufferedReader;)Lkh/b;
    .registers 3

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance p0, Lkh/b;

    const/4 v0, 0x1

    invoke-direct {p0, p1, v0}, Lkh/b;-><init>(Ljava/io/Reader;Z)V

    return-object p0
.end method
