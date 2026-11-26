###### Class com.huawei.openalliance.ad.ppskit.utils.dq (com.huawei.openalliance.ad.ppskit.utils.dq)
.class public Lcom/huawei/openalliance/ad/ppskit/utils/dq;
.super Ljava/lang/Object;


# static fields
.field private static final a:Ljava/lang/String; = "VIdentifierManager"


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a(Landroid/content/Context;)Ljava/lang/String;
    .registers 10

    const-string v0, ""

    const/4 v1, 0x0

    :try_start_3
    const-string v2, "content://com.vivo.vms.IdProvider/IdentifierId/OAID"

    invoke-static {v2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v4

    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-virtual/range {v3 .. v8}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1

    if-eqz v1, :cond_2b

    invoke-interface {v1}, Landroid/database/Cursor;->moveToNext()Z

    move-result p0

    if-eqz p0, :cond_2b

    const-string p0, "value"

    invoke-interface {v1, p0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result p0

    invoke-interface {v1, p0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0
    :try_end_27
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_27} :catch_31
    .catchall {:try_start_3 .. :try_end_27} :catchall_28

    goto :goto_2b

    :catchall_28
    move-exception v0

    move-object p0, v0

    goto :goto_3e

    :cond_2b
    :goto_2b
    if-eqz v1, :cond_30

    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    :cond_30
    return-object v0

    :catch_31
    :try_start_31
    const-string p0, "VIdentifierManager"

    const-string v2, "contentResolver query exception"

    invoke-static {p0, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_38
    .catchall {:try_start_31 .. :try_end_38} :catchall_28

    if-eqz v1, :cond_3d

    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    :cond_3d
    return-object v0

    :goto_3e
    if-eqz v1, :cond_43

    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    :cond_43
    throw p0
.end method
