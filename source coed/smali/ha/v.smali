###### Class ha.v (ha.v)
.class public abstract Lha/v;
.super Ljava/lang/Object;


# static fields
.field public static a:Ljava/lang/String; = ""


# direct methods
.method public static a(Landroid/content/ContentResolver;Lha/y;Z)V
    .registers 6

    const-string v0, "user_oper_atc_switch"

    :try_start_2
    invoke-virtual {p1}, Lha/y;->d()Landroid/content/SharedPreferences;

    move-result-object v1

    const/4 v2, 0x0

    invoke-interface {v1, v0, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1
    :try_end_b
    .catchall {:try_start_2 .. :try_end_b} :catchall_5d

    const-string v2, "00000000-0000-0000-0000-000000000000"

    if-nez p2, :cond_41

    if-eqz v1, :cond_12

    goto :goto_41

    :cond_12
    :try_start_12
    const-string p2, "pps_oaid"

    invoke-static {p0, p2}, Landroid/provider/Settings$Global;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    const-string v0, "pps_track_limit"

    invoke-static {p0, v0}, Landroid/provider/Settings$Global;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p2, v2}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p2

    if-eqz p2, :cond_31

    sget-object p2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {p2}, Ljava/lang/Boolean;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2, v0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p2

    if-eqz p2, :cond_31

    return-void

    :cond_31
    invoke-virtual {p1}, Lha/y;->c()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1}, Lha/y;->a()Z

    move-result p1

    invoke-static {p1}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p2, p1}, Lha/v;->e(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_41
    :goto_41
    if-nez v1, :cond_53

    invoke-virtual {p1}, Lha/y;->d()Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const/4 p2, 0x1

    invoke-interface {p1, v0, p2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    :cond_53
    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, v2, p1}, Lha/v;->e(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_5c
    .catchall {:try_start_12 .. :try_end_5c} :catchall_5d

    return-void

    :catchall_5d
    move-exception p0

    const-string p1, "OaidSettingsUtil"

    const-string p2, "exception happen "

    invoke-static {p2, p1, p0}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public static b(Landroid/content/Context;Lha/y;Ljava/lang/Boolean;Z)V
    .registers 5

    if-nez p3, :cond_10

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->N(Landroid/content/Context;)Z

    move-result p3

    if-nez p3, :cond_10

    const-string p0, "OaidSettingsUtil"

    const-string p1, "Current Used UserId is different from Current Process UserId."

    invoke-static {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_10
    sget p3, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x18

    if-lt p3, v0, :cond_1e

    new-instance p3, Lha/v$a;

    invoke-direct {p3, p0, p1, p2}, Lha/v$a;-><init>(Landroid/content/Context;Lha/y;Ljava/lang/Boolean;)V

    invoke-static {p3}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->m(Ljava/lang/Runnable;)V

    :cond_1e
    return-void
.end method

.method public static c(Landroid/content/Context;Lha/y;Ljava/lang/String;Ljava/lang/Boolean;ZZZ)V
    .registers 14

    if-nez p0, :cond_3

    goto :goto_19

    :cond_3
    if-nez p4, :cond_13

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->N(Landroid/content/Context;)Z

    move-result p4

    if-nez p4, :cond_13

    const-string p0, "OaidSettingsUtil"

    const-string p1, "Current Used UserId is different from Current Process UserId."

    invoke-static {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_13
    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->m()Z

    move-result p4

    if-eqz p4, :cond_1a

    :goto_19
    return-void

    :cond_1a
    new-instance v0, Lha/v$b;

    move-object v1, p0

    move-object v6, p1

    move-object v2, p2

    move-object v5, p3

    move v3, p5

    move v4, p6

    invoke-direct/range {v0 .. v6}, Lha/v$b;-><init>(Landroid/content/Context;Ljava/lang/String;ZZLjava/lang/Boolean;Lha/y;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->m(Ljava/lang/Runnable;)V

    return-void
.end method

.method public static d(Landroid/content/ContentResolver;Ljava/lang/String;)V
    .registers 3

    invoke-static {p0, p1}, Landroid/provider/Settings$Global;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_e

    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Landroid/provider/Settings$Global;->putString(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)Z

    :cond_e
    return-void
.end method

.method public static e(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)V
    .registers 9

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const-string v1, "OaidSettingsUtil"

    if-nez v0, :cond_42

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_f

    goto :goto_42

    :cond_f
    const-string v0, "pps_oaid"

    invoke-static {p0, v0}, Landroid/provider/Settings$Global;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "pps_track_limit"

    invoke-static {p0, v3}, Landroid/provider/Settings$Global;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {p1, v2}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_29

    invoke-static {p2, v4}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_28

    goto :goto_29

    :cond_28
    return-void

    :cond_29
    :goto_29
    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/dp;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/4 v4, 0x2

    new-array v4, v4, [Ljava/lang/Object;

    const/4 v5, 0x0

    aput-object v2, v4, v5

    const/4 v2, 0x1

    aput-object p2, v4, v2

    const-string v2, "rewrite oaid: %s limit: %s"

    invoke-static {v1, v2, v4}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-static {p0, v0, p1}, Landroid/provider/Settings$Global;->putString(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)Z

    invoke-static {p0, v3, p2}, Landroid/provider/Settings$Global;->putString(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)Z

    return-void

    :cond_42
    :goto_42
    const-string p0, "oaid or limitTracking is empty"

    invoke-static {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static f(Landroid/content/Context;)V
    .registers 10

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->b(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    :cond_7
    invoke-static {p0}, Lha/s;->a(Landroid/content/Context;)Lcom/huawei/opendevice/open/IOaidManager;

    move-result-object v0

    const/4 v1, 0x1

    invoke-interface {v0, v1}, Lcom/huawei/opendevice/open/IOaidManager;->setResetOaid(Z)V

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/ab;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/handlers/ab;

    move-result-object v2

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/handlers/ab;->a()J

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v6, 0x0

    aput-object v5, v1, v6

    const-string v5, "OaidSettingsUtil"

    const-string v7, "LastSendTime is %s"

    invoke-static {v5, v7, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    sub-long/2addr v7, v3

    const-wide/32 v3, 0xea60

    cmp-long v1, v7, v3

    if-gez v1, :cond_39

    const-string p0, "oaidchanged Broadcast send too frequently!"

    invoke-static {v5, p0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_39
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Lcom/huawei/openalliance/ad/ppskit/handlers/ab;->a(J)V

    invoke-interface {v0, v6}, Lcom/huawei/opendevice/open/IOaidManager;->setResetOaid(Z)V

    new-instance v0, Landroid/content/Intent;

    const-string v1, "com.huawei.opendevice.open.action.OAID_RESET"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "com.huawei.hms.permission.signatureOrSystem"

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;Ljava/lang/String;)V

    const-string p0, "oaidchanged sendBroadcast successfully!"

    invoke-static {v5, p0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

###### Class ha.v.a (ha.v$a)
.class public final Lha/v$a;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = null
.end annotation


# instance fields
.field public final synthetic a:Landroid/content/Context;

.field public final synthetic b:Lha/y;

.field public final synthetic c:Ljava/lang/Boolean;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lha/y;Ljava/lang/Boolean;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lha/v$a;->a:Landroid/content/Context;

    iput-object p2, p0, Lha/v$a;->b:Lha/y;

    iput-object p3, p0, Lha/v$a;->c:Ljava/lang/Boolean;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 12

    const-string v0, "pps_track_limit"

    const-string v1, "pps_oaid"

    iget-object v2, p0, Lha/v$a;->b:Lha/y;

    const-string v3, "OaidSettingsUtil"

    iget-object v4, p0, Lha/v$a;->a:Landroid/content/Context;

    if-nez v4, :cond_d

    goto :goto_79

    :cond_d
    :try_start_d
    invoke-virtual {v4}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v5

    if-nez v5, :cond_14

    goto :goto_79

    :cond_14
    invoke-virtual {v2}, Lha/y;->c()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2}, Lha/y;->a()Z

    move-result v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object v2

    invoke-static {v6}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v7

    if-nez v7, :cond_7a

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v7

    if-eqz v7, :cond_2d

    goto :goto_7a

    :cond_2d
    invoke-static {v5, v1}, Landroid/provider/Settings$Global;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v5, v0}, Landroid/provider/Settings$Global;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    const-string v9, "pps_oaid_digest"

    invoke-static {v5, v9}, Lha/v;->d(Landroid/content/ContentResolver;Ljava/lang/String;)V

    const-string v9, "pps_oaid_digest_pss"

    invoke-static {v5, v9}, Lha/v;->d(Landroid/content/ContentResolver;Ljava/lang/String;)V

    invoke-static {v6, v7}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v7

    if-eqz v7, :cond_4e

    invoke-static {v2, v8}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v7

    if-nez v7, :cond_6c

    goto :goto_4e

    :catchall_4c
    move-exception v0

    goto :goto_80

    :cond_4e
    :goto_4e
    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result v7

    if-eqz v7, :cond_66

    const-string v7, "rewrite oaid: %s limit: %s"

    invoke-static {v6}, Lcom/huawei/openalliance/ad/ppskit/utils/dp;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    const/4 v9, 0x2

    new-array v9, v9, [Ljava/lang/Object;

    const/4 v10, 0x0

    aput-object v8, v9, v10

    const/4 v8, 0x1

    aput-object v2, v9, v8

    invoke-static {v3, v7, v9}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_66
    invoke-static {v5, v1, v6}, Landroid/provider/Settings$Global;->putString(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)Z

    invoke-static {v5, v0, v2}, Landroid/provider/Settings$Global;->putString(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)Z

    :cond_6c
    iget-object v0, p0, Lha/v$a;->c:Ljava/lang/Boolean;

    if-eqz v0, :cond_79

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_79

    invoke-static {v4}, Lha/v;->f(Landroid/content/Context;)V

    :cond_79
    :goto_79
    return-void

    :cond_7a
    :goto_7a
    const-string v0, "oaid or limitTracking is empty"

    invoke-static {v3, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_7f
    .catchall {:try_start_d .. :try_end_7f} :catchall_4c

    return-void

    :goto_80
    const-string v1, "exception happen "

    invoke-static {v1, v3, v0}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

###### Class ha.v.b (ha.v$b)
.class public final Lha/v$b;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = null
.end annotation


# instance fields
.field public final synthetic a:Landroid/content/Context;

.field public final synthetic b:Ljava/lang/String;

.field public final synthetic c:Z

.field public final synthetic d:Z

.field public final synthetic e:Ljava/lang/Boolean;

.field public final synthetic f:Lha/y;


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;ZZLjava/lang/Boolean;Lha/y;)V
    .registers 7

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lha/v$b;->a:Landroid/content/Context;

    iput-object p2, p0, Lha/v$b;->b:Ljava/lang/String;

    iput-boolean p3, p0, Lha/v$b;->c:Z

    iput-boolean p4, p0, Lha/v$b;->d:Z

    iput-object p5, p0, Lha/v$b;->e:Ljava/lang/Boolean;

    iput-object p6, p0, Lha/v$b;->f:Lha/y;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 20

    move-object/from16 v1, p0

    const-string v2, "pps_oaid_c"

    const-string v3, "OaidSettingsUtil"

    iget-object v4, v1, Lha/v$b;->a:Landroid/content/Context;

    :try_start_8
    invoke-virtual {v4}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v5
    :try_end_c
    .catchall {:try_start_8 .. :try_end_c} :catchall_109

    if-nez v5, :cond_10

    goto/16 :goto_10f

    :cond_10
    const/4 v6, 0x0

    const/4 v7, 0x1

    :try_start_12
    const-string v0, "pps_oaid_digest"

    invoke-static {v5, v0}, Lha/v;->d(Landroid/content/ContentResolver;Ljava/lang/String;)V

    const-string v0, "pps_oaid_digest_pss"

    invoke-static {v5, v0}, Lha/v;->d(Landroid/content/ContentResolver;Ljava/lang/String;)V
    :try_end_1c
    .catchall {:try_start_12 .. :try_end_1c} :catchall_1d

    goto :goto_2f

    :catchall_1d
    move-exception v0

    :try_start_1e
    const-string v8, "clearDigestSettings ex: %s"

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    new-array v9, v7, [Ljava/lang/Object;

    aput-object v0, v9, v6

    invoke-static {v3, v8, v9}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :goto_2f
    invoke-static {v5, v2}, Landroid/provider/Settings$Global;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v8
    :try_end_37
    .catchall {:try_start_1e .. :try_end_37} :catchall_109

    const/4 v9, 0x2

    iget-object v10, v1, Lha/v$b;->b:Ljava/lang/String;

    if-eqz v8, :cond_3e

    const/4 v0, 0x1

    goto :goto_69

    :cond_3e
    :try_start_3e
    sget-object v8, Lha/v;->a:Ljava/lang/String;

    invoke-static {v8}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v8

    if-eqz v8, :cond_4f

    invoke-static {v4}, Lcom/huawei/openalliance/ad/ppskit/utils/cw;->b(Landroid/content/Context;)[B

    move-result-object v8

    invoke-static {v0, v8}, Lcom/huawei/openalliance/ad/ppskit/utils/j;->b(Ljava/lang/String;[B)Ljava/lang/String;

    move-result-object v0

    goto :goto_51

    :cond_4f
    sget-object v0, Lha/v;->a:Ljava/lang/String;

    :goto_51
    const-string v8, "o: %s, so: %s"

    invoke-static {v10}, Lcom/huawei/openalliance/ad/ppskit/utils/dp;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dp;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    new-array v13, v9, [Ljava/lang/Object;

    aput-object v11, v13, v6

    aput-object v12, v13, v7

    invoke-static {v3, v8, v13}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-static {v10, v0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0
    :try_end_68
    .catchall {:try_start_3e .. :try_end_68} :catchall_109

    xor-int/2addr v0, v7

    :goto_69
    iget-boolean v8, v1, Lha/v$b;->c:Z

    iget-boolean v11, v1, Lha/v$b;->d:Z

    if-nez v8, :cond_90

    if-nez v11, :cond_90

    if-nez v0, :cond_90

    :try_start_73
    invoke-virtual {v4}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v12

    invoke-static {v4}, Lcom/huawei/openalliance/ad/ppskit/handlers/af;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kl;

    move-result-object v13

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v14

    invoke-interface {v13, v12}, Lcom/huawei/openalliance/ad/ppskit/kl;->cc(Ljava/lang/String;)J

    move-result-wide v12

    invoke-static {v4}, Lcom/huawei/openalliance/ad/ppskit/handlers/ConfigSpHandler;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/jw;

    move-result-object v16

    invoke-interface/range {v16 .. v16}, Lcom/huawei/openalliance/ad/ppskit/jw;->aW()J

    move-result-wide v16

    sub-long/2addr v14, v12

    cmp-long v12, v14, v16

    if-ltz v12, :cond_f6

    :cond_90
    const-string v12, "oaid reset: %s, switch change: %s, oaid settings change: %s"

    invoke-static {v8}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v8

    invoke-static {v11}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v13

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v14

    const/4 v15, 0x3

    new-array v15, v15, [Ljava/lang/Object;

    aput-object v8, v15, v6

    aput-object v13, v15, v7

    aput-object v14, v15, v9

    invoke-static {v3, v12, v15}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    const-string v8, "refresh oaid"

    invoke-static {v3, v8}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v4}, Lcom/huawei/openalliance/ad/ppskit/handlers/af;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kl;

    move-result-object v8

    invoke-virtual {v4}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v9

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v12

    invoke-interface {v8, v9, v12, v13}, Lcom/huawei/openalliance/ad/ppskit/kl;->o(Ljava/lang/String;J)V

    invoke-virtual {v4}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v8

    invoke-static {v4}, Lcom/huawei/openalliance/ad/ppskit/handlers/af;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kl;

    move-result-object v9

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v12

    invoke-interface {v9, v8}, Lcom/huawei/openalliance/ad/ppskit/kl;->cb(Ljava/lang/String;)J

    move-result-wide v14

    invoke-static {v4}, Lcom/huawei/openalliance/ad/ppskit/handlers/ConfigSpHandler;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/jw;

    move-result-object v16

    invoke-interface/range {v16 .. v16}, Lcom/huawei/openalliance/ad/ppskit/jw;->aV()J

    move-result-wide v16

    sub-long v14, v12, v14

    cmp-long v18, v14, v16

    if-gez v18, :cond_de

    if-eqz v11, :cond_df

    :cond_de
    const/4 v6, 0x1

    :cond_df
    if-eqz v6, :cond_e9

    const-string v7, "refresh oaid work key"

    invoke-static {v3, v7}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v9, v8, v12, v13}, Lcom/huawei/openalliance/ad/ppskit/kl;->n(Ljava/lang/String;J)V

    :cond_e9
    invoke-static {v4, v6}, Lcom/huawei/openalliance/ad/ppskit/utils/cw;->a(Landroid/content/Context;Z)[B

    move-result-object v6

    invoke-static {v10, v6}, Lcom/huawei/openalliance/ad/ppskit/utils/j;->a(Ljava/lang/String;[B)Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v2, v6}, Landroid/provider/Settings$Global;->putString(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)Z

    sput-object v10, Lha/v;->a:Ljava/lang/String;

    :cond_f6
    iget-object v2, v1, Lha/v$b;->e:Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    if-nez v2, :cond_100

    if-eqz v0, :cond_103

    :cond_100
    invoke-static {v4}, Lha/v;->f(Landroid/content/Context;)V

    :cond_103
    iget-object v0, v1, Lha/v$b;->f:Lha/y;

    invoke-static {v5, v0, v11}, Lha/v;->a(Landroid/content/ContentResolver;Lha/y;Z)V
    :try_end_108
    .catchall {:try_start_73 .. :try_end_108} :catchall_109

    goto :goto_10f

    :catchall_109
    move-exception v0

    const-string v2, "exception happen "

    invoke-static {v2, v3, v0}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :goto_10f
    return-void
.end method
