###### Class com.huawei.openalliance.ad.ppskit.xv (com.huawei.openalliance.ad.ppskit.xv)
.class public Lcom/huawei/openalliance/ad/ppskit/xv;
.super Ljava/lang/Object;


# static fields
.field private static final a:Ljava/lang/String; = "OaidSettingsForAppUtil"

.field private static final b:Ljava/lang/String; = "content"

.field private static final c:Ljava/lang/String; = "com.huawei.hwid.pps.apiprovider"

.field private static final d:Ljava/lang/String; = "/oaid_pub_store/get"

.field private static final e:Ljava/lang/String; = "/oaid_pub_store_ks/get"

.field private static final f:Landroid/net/Uri;

.field private static final g:Landroid/net/Uri;

.field private static final h:Ljava/lang/String; = "pps_oaid"

.field private static final i:Ljava/lang/String; = "pps_track_limit"

.field private static final j:Ljava/lang/String; = "pps_oaid_digest"

.field private static final k:Ljava/lang/String; = "pps_oaid_digest_pss"

.field private static final l:[B

.field private static m:Ljava/lang/ref/SoftReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/SoftReference<",
            "Ljava/security/interfaces/RSAPublicKey;",
            ">;"
        }
    .end annotation
.end field

.field private static n:Ljava/lang/ref/SoftReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/SoftReference<",
            "Ljava/security/interfaces/RSAPublicKey;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 4

    new-instance v0, Landroid/net/Uri$Builder;

    invoke-direct {v0}, Landroid/net/Uri$Builder;-><init>()V

    const-string v1, "content"

    invoke-virtual {v0, v1}, Landroid/net/Uri$Builder;->scheme(Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v0

    const-string v2, "com.huawei.hwid.pps.apiprovider"

    invoke-virtual {v0, v2}, Landroid/net/Uri$Builder;->authority(Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v0

    const-string v3, "/oaid_pub_store/get"

    invoke-virtual {v0, v3}, Landroid/net/Uri$Builder;->path(Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/Uri$Builder;->build()Landroid/net/Uri;

    move-result-object v0

    sput-object v0, Lcom/huawei/openalliance/ad/ppskit/xv;->f:Landroid/net/Uri;

    new-instance v0, Landroid/net/Uri$Builder;

    invoke-direct {v0}, Landroid/net/Uri$Builder;-><init>()V

    invoke-virtual {v0, v1}, Landroid/net/Uri$Builder;->scheme(Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/net/Uri$Builder;->authority(Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v0

    const-string v1, "/oaid_pub_store_ks/get"

    invoke-virtual {v0, v1}, Landroid/net/Uri$Builder;->path(Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/Uri$Builder;->build()Landroid/net/Uri;

    move-result-object v0

    sput-object v0, Lcom/huawei/openalliance/ad/ppskit/xv;->g:Landroid/net/Uri;

    const/4 v0, 0x0

    new-array v0, v0, [B

    sput-object v0, Lcom/huawei/openalliance/ad/ppskit/xv;->l:[B

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a(Landroid/content/Context;)Landroid/util/Pair;
    .registers 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Landroid/util/Pair<",
            "Ljava/lang/String;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation

    const-string v0, "OaidSettingsForAppUtil"

    const/4 v1, 0x0

    if-nez p0, :cond_6

    return-object v1

    :cond_6
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x18

    if-lt v2, v3, :cond_ad

    :try_start_c
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    const-string v3, "pps_oaid_c"

    invoke-static {v2, v3}, Landroid/provider/Settings$Global;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_29

    const-string v3, "read and decrypt oaid."

    invoke-static {v0, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {p0, v2}, Lcom/huawei/openalliance/ad/ppskit/xu;->a(Landroid/content/Context;Ljava/lang/String;)Landroid/util/Pair;

    move-result-object p0

    return-object p0

    :catchall_26
    move-exception p0

    goto/16 :goto_a8

    :cond_29
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    const-string v3, "pps_oaid"

    invoke-static {v2, v3}, Landroid/provider/Settings$Global;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "pps_track_limit"

    invoke-static {v2, v4}, Landroid/provider/Settings$Global;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_a7

    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_46

    goto :goto_a7

    :cond_46
    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/xv;->d(Landroid/content/Context;)Ljava/security/interfaces/RSAPublicKey;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lcom/huawei/openalliance/ad/ppskit/utils/da;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v7, "pps_oaid_digest_pss"

    invoke-static {v2, v7}, Landroid/provider/Settings$Global;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-static {p0, v6, v7, v5}, Lcom/huawei/openalliance/ad/ppskit/xi;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/security/interfaces/RSAPublicKey;)Z

    move-result v5

    const-string v7, "verifySignPss result: %s"

    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v8

    const/4 v9, 0x1

    new-array v10, v9, [Ljava/lang/Object;

    const/4 v11, 0x0

    aput-object v8, v10, v11

    invoke-static {v0, v7, v10}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    if-nez v5, :cond_95

    sput-object v1, Lcom/huawei/openalliance/ad/ppskit/xv;->n:Ljava/lang/ref/SoftReference;

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/xv;->e(Landroid/content/Context;)Ljava/security/interfaces/RSAPublicKey;

    move-result-object p0

    const-string v5, "pps_oaid_digest"

    invoke-static {v2, v5}, Landroid/provider/Settings$Global;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v6, v2, p0}, Lcom/huawei/openalliance/ad/ppskit/xi;->a(Ljava/lang/String;Ljava/lang/String;Ljava/security/interfaces/RSAPublicKey;)Z

    move-result v5

    const-string p0, "verifySign result: %s"

    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    new-array v6, v9, [Ljava/lang/Object;

    aput-object v2, v6, v11

    invoke-static {v0, p0, v6}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_95
    if-eqz v5, :cond_a4

    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    new-instance v2, Landroid/util/Pair;

    invoke-direct {v2, v3, p0}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object v2

    :cond_a4
    sput-object v1, Lcom/huawei/openalliance/ad/ppskit/xv;->m:Ljava/lang/ref/SoftReference;
    :try_end_a6
    .catchall {:try_start_c .. :try_end_a6} :catchall_26

    goto :goto_ad

    :cond_a7
    :goto_a7
    return-object v1

    :goto_a8
    const-string v2, "exception happen: "

    invoke-static {v2, v0, p0}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_ad
    :goto_ad
    return-object v1
.end method

.method public static b(Landroid/content/Context;)Ljava/lang/String;
    .registers 11

    const-string v1, "OaidSettingsForAppUtil"

    const-string v2, "remote pub "

    const/4 v3, 0x0

    :try_start_5
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v4

    sget-object v5, Lcom/huawei/openalliance/ad/ppskit/xv;->f:Landroid/net/Uri;

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-virtual/range {v4 .. v9}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v3

    if-eqz v3, :cond_2f

    invoke-interface {v3}, Landroid/database/Cursor;->moveToFirst()Z

    move-result p0

    if-eqz p0, :cond_2f

    const-string p0, "pub_store"

    invoke-interface {v3, p0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result p0

    invoke-interface {v3, p0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object p0
    :try_end_25
    .catch Ljava/lang/IllegalArgumentException; {:try_start_5 .. :try_end_25} :catch_2c
    .catchall {:try_start_5 .. :try_end_25} :catchall_29

    invoke-static {v3}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    return-object p0

    :catchall_29
    move-exception v0

    move-object p0, v0

    goto :goto_33

    :catch_2c
    move-exception v0

    move-object p0, v0

    goto :goto_46

    :cond_2f
    :goto_2f
    invoke-static {v3}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    goto :goto_53

    :goto_33
    :try_start_33
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    :goto_3f
    invoke-static {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_2f

    :catchall_43
    move-exception v0

    move-object p0, v0

    goto :goto_56

    :goto_46
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_52
    .catchall {:try_start_33 .. :try_end_52} :catchall_43

    goto :goto_3f

    :goto_53
    const-string p0, ""

    return-object p0

    :goto_56
    invoke-static {v3}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    throw p0
.end method

.method public static c(Landroid/content/Context;)Ljava/lang/String;
    .registers 11

    const-string v1, "OaidSettingsForAppUtil"

    const-string v2, "remote pub "

    const/4 v3, 0x0

    :try_start_5
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v4

    sget-object v5, Lcom/huawei/openalliance/ad/ppskit/xv;->g:Landroid/net/Uri;

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-virtual/range {v4 .. v9}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v3

    if-eqz v3, :cond_2f

    invoke-interface {v3}, Landroid/database/Cursor;->moveToFirst()Z

    move-result p0

    if-eqz p0, :cond_2f

    const-string p0, "pub_store_ks"

    invoke-interface {v3, p0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result p0

    invoke-interface {v3, p0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object p0
    :try_end_25
    .catch Ljava/lang/IllegalArgumentException; {:try_start_5 .. :try_end_25} :catch_2c
    .catchall {:try_start_5 .. :try_end_25} :catchall_29

    invoke-static {v3}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    return-object p0

    :catchall_29
    move-exception v0

    move-object p0, v0

    goto :goto_33

    :catch_2c
    move-exception v0

    move-object p0, v0

    goto :goto_46

    :cond_2f
    :goto_2f
    invoke-static {v3}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    goto :goto_53

    :goto_33
    :try_start_33
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    :goto_3f
    invoke-static {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_2f

    :catchall_43
    move-exception v0

    move-object p0, v0

    goto :goto_56

    :goto_46
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_52
    .catchall {:try_start_33 .. :try_end_52} :catchall_43

    goto :goto_3f

    :goto_53
    const-string p0, ""

    return-object p0

    :goto_56
    invoke-static {v3}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    throw p0
.end method

.method private static d(Landroid/content/Context;)Ljava/security/interfaces/RSAPublicKey;
    .registers 5

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/xv;->l:[B

    monitor-enter v0

    :try_start_3
    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/xv;->n:Ljava/lang/ref/SoftReference;

    if-eqz v1, :cond_10

    invoke-virtual {v1}, Ljava/lang/ref/SoftReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/security/interfaces/RSAPublicKey;

    goto :goto_11

    :catchall_e
    move-exception p0

    goto :goto_37

    :cond_10
    const/4 v1, 0x0

    :goto_11
    if-nez v1, :cond_35

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cw$a;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/utils/cw$a;

    move-result-object v1

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/cw$a;->e()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/utils/cw;->c(Ljava/lang/String;)Ljava/security/interfaces/RSAPublicKey;

    move-result-object v2

    if-eqz v2, :cond_2c

    new-instance v3, Ljava/lang/ref/SoftReference;

    invoke-direct {v3, v2}, Ljava/lang/ref/SoftReference;-><init>(Ljava/lang/Object;)V

    sput-object v3, Lcom/huawei/openalliance/ad/ppskit/xv;->n:Ljava/lang/ref/SoftReference;

    :cond_2c
    new-instance v3, Lcom/huawei/openalliance/ad/ppskit/xv$1;

    invoke-direct {v3, p0, v1}, Lcom/huawei/openalliance/ad/ppskit/xv$1;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cw$a;)V

    invoke-static {v3}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->a(Ljava/lang/Runnable;)V

    move-object v1, v2

    :cond_35
    monitor-exit v0

    return-object v1

    :goto_37
    monitor-exit v0
    :try_end_38
    .catchall {:try_start_3 .. :try_end_38} :catchall_e

    throw p0
.end method

.method private static e(Landroid/content/Context;)Ljava/security/interfaces/RSAPublicKey;
    .registers 5

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/xv;->l:[B

    monitor-enter v0

    :try_start_3
    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/xv;->m:Ljava/lang/ref/SoftReference;

    if-eqz v1, :cond_10

    invoke-virtual {v1}, Ljava/lang/ref/SoftReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/security/interfaces/RSAPublicKey;

    goto :goto_11

    :catchall_e
    move-exception p0

    goto :goto_37

    :cond_10
    const/4 v1, 0x0

    :goto_11
    if-nez v1, :cond_35

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cw$a;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/utils/cw$a;

    move-result-object v1

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/cw$a;->d()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/utils/cw;->c(Ljava/lang/String;)Ljava/security/interfaces/RSAPublicKey;

    move-result-object v2

    if-eqz v2, :cond_2c

    new-instance v3, Ljava/lang/ref/SoftReference;

    invoke-direct {v3, v2}, Ljava/lang/ref/SoftReference;-><init>(Ljava/lang/Object;)V

    sput-object v3, Lcom/huawei/openalliance/ad/ppskit/xv;->m:Ljava/lang/ref/SoftReference;

    :cond_2c
    new-instance v3, Lcom/huawei/openalliance/ad/ppskit/xv$2;

    invoke-direct {v3, p0, v1}, Lcom/huawei/openalliance/ad/ppskit/xv$2;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cw$a;)V

    invoke-static {v3}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->a(Ljava/lang/Runnable;)V

    move-object v1, v2

    :cond_35
    monitor-exit v0

    return-object v1

    :goto_37
    monitor-exit v0
    :try_end_38
    .catchall {:try_start_3 .. :try_end_38} :catchall_e

    throw p0
.end method

###### Class com.huawei.openalliance.ad.ppskit.xv.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.xv$1)
.class final Lcom/huawei/openalliance/ad/ppskit/xv$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = null
.end annotation


# instance fields
.field final synthetic a:Landroid/content/Context;

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/utils/cw$a;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cw$a;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/xv$1;->a:Landroid/content/Context;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/xv$1;->b:Lcom/huawei/openalliance/ad/ppskit/utils/cw$a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/xv$1;->a:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/xv;->c(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    const-string v2, "OaidSettingsForAppUtil"

    const-string v3, "##### remote pub store KS: %s"

    invoke-static {v2, v3, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/xv$1;->b:Lcom/huawei/openalliance/ad/ppskit/utils/cw$a;

    invoke-virtual {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/cw$a;->f(Ljava/lang/String;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.xv.AnonymousClass2 (com.huawei.openalliance.ad.ppskit.xv$2)
.class final Lcom/huawei/openalliance/ad/ppskit/xv$2;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = null
.end annotation


# instance fields
.field final synthetic a:Landroid/content/Context;

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/utils/cw$a;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cw$a;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/xv$2;->a:Landroid/content/Context;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/xv$2;->b:Lcom/huawei/openalliance/ad/ppskit/utils/cw$a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/xv$2;->a:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/xv;->b(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    const-string v2, "OaidSettingsForAppUtil"

    const-string v3, "##### remote pub store: %s"

    invoke-static {v2, v3, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/xv$2;->b:Lcom/huawei/openalliance/ad/ppskit/utils/cw$a;

    invoke-virtual {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/cw$a;->e(Ljava/lang/String;)V

    return-void
.end method
