###### Class ha.q (ha.q)
.class public final Lha/q;
.super Ljava/lang/Object;


# static fields
.field public static final synthetic a:I


# direct methods
.method static constructor <clinit>()V
    .registers 1

    sget-object v0, Ljava/io/File;->separator:Ljava/lang/String;

    return-void
.end method

.method public static a(Landroid/content/Context;Z)V
    .registers 4

    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    const-string v1, "limit_track"

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Boolean;)V

    const-string p1, "/oaid/reset"

    invoke-static {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->f(Landroid/content/Context;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->a(Landroid/content/Context;Landroid/net/Uri;)Z

    move-result v1

    if-nez v1, :cond_22

    const-string p0, "OaidAccessUtil"

    const-string p1, "provider uri invalid."

    invoke-static {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_22
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const/4 v1, 0x0

    invoke-virtual {p0, p1, v0, v1, v1}, Landroid/content/ContentResolver;->update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    return-void
.end method

.method public static b(Landroid/content/Context;Ljava/lang/String;)Landroid/util/Pair;
    .registers 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/String;",
            ")",
            "Landroid/util/Pair<",
            "Ljava/lang/String;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation

    const-string v1, "OaidAccessUtil"

    const-string v2, "getOaidAndTrackLimit "

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->l(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_20

    invoke-static {p0}, Lha/s;->a(Landroid/content/Context;)Lcom/huawei/opendevice/open/IOaidManager;

    move-result-object p0

    invoke-interface {p0, p1}, Lcom/huawei/opendevice/open/IOaidManager;->getOpenAnonymousID(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p0, p1}, Lcom/huawei/opendevice/open/IOaidManager;->isLimitTracking(Ljava/lang/String;)Z

    move-result p0

    new-instance p1, Landroid/util/Pair;

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    invoke-direct {p1, v0, p0}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object p1

    :cond_20
    const/4 v3, 0x0

    :try_start_21
    const-string v0, "/oaid/query"

    invoke-static {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->f(Landroid/content/Context;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v5

    invoke-static {p0, v5}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->a(Landroid/content/Context;Landroid/net/Uri;)Z

    move-result v0

    if-nez v0, :cond_39

    const-string p0, "provider uri invalid."

    invoke-static {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-object v3

    :catchall_33
    move-exception v0

    move-object p0, v0

    goto :goto_a3

    :catch_36
    move-exception v0

    move-object p0, v0

    goto :goto_83

    :cond_39
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v4

    filled-new-array {p1}, [Ljava/lang/String;

    move-result-object v8

    const/4 v9, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-virtual/range {v4 .. v9}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v3

    if-eqz v3, :cond_7b

    invoke-interface {v3}, Landroid/database/Cursor;->moveToFirst()Z

    move-result p0

    if-eqz p0, :cond_7b

    const-string p0, "oaid"

    invoke-interface {v3, p0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result p0

    invoke-interface {v3, p0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object p0

    const-string p1, "limit_track"

    invoke-interface {v3, p1}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result p1

    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v3, p1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p1

    new-instance v0, Landroid/util/Pair;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-direct {v0, p0, p1}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_77
    .catch Ljava/lang/IllegalArgumentException; {:try_start_21 .. :try_end_77} :catch_98
    .catch Ljava/lang/Exception; {:try_start_21 .. :try_end_77} :catch_36
    .catchall {:try_start_21 .. :try_end_77} :catchall_33

    invoke-interface {v3}, Landroid/database/Cursor;->close()V

    return-object v0

    :cond_7b
    :try_start_7b
    new-instance p0, Lha/r;

    const-string p1, "no cursor found"

    invoke-direct {p0, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_83
    .catch Ljava/lang/IllegalArgumentException; {:try_start_7b .. :try_end_83} :catch_98
    .catch Ljava/lang/Exception; {:try_start_7b .. :try_end_83} :catch_36
    .catchall {:try_start_7b .. :try_end_83} :catchall_33

    :goto_83
    :try_start_83
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    new-instance p1, Lha/r;

    invoke-direct {p1, p0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p1

    :catch_98
    const-string p0, "getOaidAndTrackLimit IllegalArgumentException"

    invoke-static {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    new-instance p1, Lha/r;

    invoke-direct {p1, p0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_a3
    .catchall {:try_start_83 .. :try_end_a3} :catchall_33

    :goto_a3
    if-eqz v3, :cond_a8

    invoke-interface {v3}, Landroid/database/Cursor;->close()V

    :cond_a8
    throw p0
.end method

.method public static c(Landroid/content/Context;)Ljava/lang/String;
    .registers 12

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->l(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_13

    invoke-static {p0}, Lha/s;->a(Landroid/content/Context;)Lcom/huawei/opendevice/open/IOaidManager;

    move-result-object p0

    invoke-interface {p0, v0}, Lcom/huawei/opendevice/open/IOaidManager;->getOpenAnonymousID(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_13
    const-string v1, "OaidAccessUtil"

    const-string v2, "getOaid "

    const/4 v3, 0x0

    :try_start_18
    const-string v4, "/oaid/query"

    invoke-static {p0, v4}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->f(Landroid/content/Context;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v6

    invoke-static {p0, v6}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->a(Landroid/content/Context;Landroid/net/Uri;)Z

    move-result v4

    if-nez v4, :cond_30

    const-string p0, "provider uri invalid."

    invoke-static {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-object v3

    :catchall_2a
    move-exception v0

    move-object p0, v0

    goto :goto_82

    :catch_2d
    move-exception v0

    move-object p0, v0

    goto :goto_62

    :cond_30
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v5

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v9

    const/4 v10, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    invoke-virtual/range {v5 .. v10}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v3

    if-eqz v3, :cond_5a

    invoke-interface {v3}, Landroid/database/Cursor;->moveToFirst()Z

    move-result p0

    if-eqz p0, :cond_5a

    const-string p0, "oaid"

    invoke-interface {v3, p0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result p0

    invoke-interface {v3, p0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object p0
    :try_end_51
    .catch Ljava/lang/IllegalArgumentException; {:try_start_18 .. :try_end_51} :catch_77
    .catch Ljava/lang/Exception; {:try_start_18 .. :try_end_51} :catch_2d
    .catchall {:try_start_18 .. :try_end_51} :catchall_2a

    invoke-interface {v3}, Landroid/database/Cursor;->close()V

    if-eqz p0, :cond_57

    return-object p0

    :cond_57
    const-string p0, ""

    return-object p0

    :cond_5a
    :try_start_5a
    new-instance p0, Lha/r;

    const-string v0, "no cursor found"

    invoke-direct {p0, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_62
    .catch Ljava/lang/IllegalArgumentException; {:try_start_5a .. :try_end_62} :catch_77
    .catch Ljava/lang/Exception; {:try_start_5a .. :try_end_62} :catch_2d
    .catchall {:try_start_5a .. :try_end_62} :catchall_2a

    :goto_62
    :try_start_62
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Lha/r;

    invoke-direct {v0, p0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0

    :catch_77
    const-string p0, "getOaid IllegalArgumentException"

    invoke-static {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Lha/r;

    invoke-direct {v0, p0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_82
    .catchall {:try_start_62 .. :try_end_82} :catchall_2a

    :goto_82
    if-eqz v3, :cond_87

    invoke-interface {v3}, Landroid/database/Cursor;->close()V

    :cond_87
    throw p0
.end method

.method public static d(Landroid/content/Context;Z)V
    .registers 4

    if-nez p0, :cond_3

    return-void

    :cond_3
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    const-string v1, "limit_track"

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Boolean;)V

    const-string p1, "/oaid_track_limit/switch"

    invoke-static {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->f(Landroid/content/Context;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->a(Landroid/content/Context;Landroid/net/Uri;)Z

    move-result v1

    if-nez v1, :cond_25

    const-string p0, "OaidAccessUtil"

    const-string p1, "provider uri invalid."

    invoke-static {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_25
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const/4 v1, 0x0

    invoke-virtual {p0, p1, v0, v1, v1}, Landroid/content/ContentResolver;->update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    return-void
.end method

.method public static e(Landroid/content/Context;)Z
    .registers 13

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "OaidAccessUtil"

    const-string v2, "isLimitTracking "

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->l(Landroid/content/Context;)Z

    move-result v3

    if-eqz v3, :cond_17

    invoke-static {p0}, Lha/s;->a(Landroid/content/Context;)Lcom/huawei/opendevice/open/IOaidManager;

    move-result-object p0

    invoke-interface {p0, v0}, Lcom/huawei/opendevice/open/IOaidManager;->isLimitTracking(Ljava/lang/String;)Z

    move-result p0

    return p0

    :cond_17
    const/4 v3, 0x1

    const/4 v4, 0x0

    :try_start_19
    const-string v5, "/oaid/query"

    invoke-static {p0, v5}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->f(Landroid/content/Context;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v7

    invoke-static {p0, v7}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->a(Landroid/content/Context;Landroid/net/Uri;)Z

    move-result v5

    if-nez v5, :cond_31

    const-string p0, "provider uri invalid."

    invoke-static {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return v3

    :catchall_2b
    move-exception v0

    move-object p0, v0

    goto :goto_84

    :catch_2e
    move-exception v0

    move-object p0, v0

    goto :goto_66

    :cond_31
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v6

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v10

    const/4 v11, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    invoke-virtual/range {v6 .. v11}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v4

    if-eqz v4, :cond_60

    invoke-interface {v4}, Landroid/database/Cursor;->moveToFirst()Z

    move-result p0

    if-eqz p0, :cond_60

    const-string p0, "limit_track"

    invoke-interface {v4, p0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result p0

    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v4, p0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p0
    :try_end_5c
    .catch Ljava/lang/IllegalArgumentException; {:try_start_19 .. :try_end_5c} :catch_7b
    .catch Ljava/lang/Exception; {:try_start_19 .. :try_end_5c} :catch_2e
    .catchall {:try_start_19 .. :try_end_5c} :catchall_2b

    invoke-interface {v4}, Landroid/database/Cursor;->close()V

    return p0

    :cond_60
    if-eqz v4, :cond_83

    invoke-interface {v4}, Landroid/database/Cursor;->close()V

    return v3

    :goto_66
    :try_start_66
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_75
    .catchall {:try_start_66 .. :try_end_75} :catchall_2b

    if-eqz v4, :cond_83

    :goto_77
    invoke-interface {v4}, Landroid/database/Cursor;->close()V

    goto :goto_83

    :catch_7b
    :try_start_7b
    const-string p0, "isLimitTracking IllegalArgumentException"

    invoke-static {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_80
    .catchall {:try_start_7b .. :try_end_80} :catchall_2b

    if-eqz v4, :cond_83

    goto :goto_77

    :cond_83
    :goto_83
    return v3

    :goto_84
    if-eqz v4, :cond_89

    invoke-interface {v4}, Landroid/database/Cursor;->close()V

    :cond_89
    throw p0
.end method

.method public static f(Landroid/content/Context;)Z
    .registers 11

    const-string v1, "OaidAccessUtil"

    const-string v2, "isDisableOaidCollection "

    const/4 v3, 0x0

    :try_start_5
    const-string v0, "/oaid/query"

    invoke-static {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->f(Landroid/content/Context;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v5

    invoke-static {p0, v5}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->a(Landroid/content/Context;Landroid/net/Uri;)Z

    move-result v0

    if-nez v0, :cond_1e

    const-string p0, "provider uri invalid."

    invoke-static {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p0, 0x1

    return p0

    :catchall_18
    move-exception v0

    move-object p0, v0

    goto :goto_6c

    :catch_1b
    move-exception v0

    move-object p0, v0

    goto :goto_50

    :cond_1e
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v4

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-virtual/range {v4 .. v9}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v3

    if-eqz v3, :cond_4a

    invoke-interface {v3}, Landroid/database/Cursor;->moveToFirst()Z

    move-result p0

    if-eqz p0, :cond_4a

    const-string p0, "disable_collection"

    invoke-interface {v3, p0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result p0

    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v3, p0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p0
    :try_end_46
    .catch Ljava/lang/IllegalArgumentException; {:try_start_5 .. :try_end_46} :catch_62
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_46} :catch_1b
    .catchall {:try_start_5 .. :try_end_46} :catchall_18

    invoke-interface {v3}, Landroid/database/Cursor;->close()V

    return p0

    :cond_4a
    if-eqz v3, :cond_6a

    :goto_4c
    invoke-interface {v3}, Landroid/database/Cursor;->close()V

    goto :goto_6a

    :goto_50
    :try_start_50
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz v3, :cond_6a

    goto :goto_4c

    :catch_62
    const-string p0, "isDisableOaidCollection IllegalArgumentException"

    invoke-static {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_67
    .catchall {:try_start_50 .. :try_end_67} :catchall_18

    if-eqz v3, :cond_6a

    goto :goto_4c

    :cond_6a
    :goto_6a
    const/4 p0, 0x0

    return p0

    :goto_6c
    if-eqz v3, :cond_71

    invoke-interface {v3}, Landroid/database/Cursor;->close()V

    :cond_71
    throw p0
.end method

.method public static g(Landroid/content/Context;)Z
    .registers 2

    invoke-static {p0}, Lha/q;->f(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_1f

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/s;->b(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_1f

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/s;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/aj;

    move-result-object p0

    invoke-interface {p0}, Lcom/huawei/openalliance/ad/ppskit/aj;->c()Z

    move-result p0

    if-nez p0, :cond_1d

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->b()Z

    move-result p0

    if-nez p0, :cond_1d

    goto :goto_1f

    :cond_1d
    const/4 p0, 0x0

    return p0

    :cond_1f
    :goto_1f
    const/4 p0, 0x1

    return p0
.end method
