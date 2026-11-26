###### Class w9.a (w9.a)
.class public final Lw9/a;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/util/concurrent/Callable;


# instance fields
.field public final a:Landroid/content/Context;

.field public final b:Ljava/lang/String;

.field public final c:Z

.field public final d:Lea/d;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lea/d;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lea/d;Landroid/content/Context;Ljava/lang/String;Z)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lea/d;",
            "Landroid/content/Context;",
            "Ljava/lang/String;",
            "Z)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lw9/a;->a:Landroid/content/Context;

    iput-object p3, p0, Lw9/a;->b:Ljava/lang/String;

    iput-boolean p4, p0, Lw9/a;->c:Z

    iput-object p1, p0, Lw9/a;->d:Lea/d;

    return-void
.end method


# virtual methods
.method public final call()Ljava/lang/Object;
    .registers 20

    move-object/from16 v0, p0

    const-string v1, "appgallery_service_homecountry"

    iget-boolean v2, v0, Lw9/a;->c:Z

    iget-object v3, v0, Lw9/a;->b:Ljava/lang/String;

    iget-object v4, v0, Lw9/a;->d:Lea/d;

    const/4 v5, 0x0

    const-string v6, "HomeCountryImpl"

    iget-object v7, v0, Lw9/a;->a:Landroid/content/Context;

    if-eqz v2, :cond_1a

    const-string v1, "force homeCountry"

    invoke-static {v6, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {v4, v7, v3}, La4/b;->c(Lea/d;Landroid/content/Context;Ljava/lang/String;)V

    return-object v5

    :cond_1a
    invoke-static {v7}, Lz9/a;->a(Landroid/content/Context;)Lz9/a;

    move-result-object v2

    iget-object v2, v2, Lz9/a;->a:Ljava/lang/String;

    const-string v8, "effectiveduration"

    const-wide/32 v9, 0x2d9f718

    const-string v11, "current homeCountry is valid"

    if-eqz v2, :cond_58

    const-string v12, "homeCountry from cache"

    invoke-static {v6, v12}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v12

    invoke-static {v7}, Lz9/a;->a(Landroid/content/Context;)Lz9/a;

    move-result-object v14

    iget-wide v14, v14, Lz9/a;->b:J

    invoke-static {v7}, Lz9/a;->a(Landroid/content/Context;)Lz9/a;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :try_start_3f
    iget-object v5, v5, Lz9/a;->c:Landroid/content/SharedPreferences;

    invoke-interface {v5, v8, v9, v10}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v17
    :try_end_45
    .catch Ljava/lang/Exception; {:try_start_3f .. :try_end_45} :catch_46

    goto :goto_49

    :catch_46
    nop

    move-wide/from16 v17, v9

    :goto_49
    sub-long/2addr v12, v14

    cmp-long v5, v12, v17

    if-gez v5, :cond_58

    invoke-static {v6, v11}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :goto_51
    invoke-virtual {v4, v2}, Lea/d;->b(Ljava/lang/Object;)V

    :goto_54
    const/16 v16, 0x0

    goto/16 :goto_d6

    :cond_58
    :try_start_58
    invoke-virtual {v7}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    invoke-static {v2, v1}, Landroid/provider/Settings$Secure;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2
    :try_end_60
    .catch Ljava/lang/Exception; {:try_start_58 .. :try_end_60} :catch_61

    goto :goto_67

    :catch_61
    const-string v2, "getHomeCountryBySettings exception"

    invoke-static {v6, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v2, 0x0

    :goto_67
    if-eqz v2, :cond_8d

    const-string v3, "homeCountry from settings"

    invoke-static {v6, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :try_start_6e
    new-instance v3, Lw9/b;

    invoke-direct {v3, v7}, Lw9/b;-><init>(Landroid/content/Context;)V

    invoke-virtual {v7}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v5

    invoke-static {v1}, Landroid/provider/Settings$Secure;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    const/4 v8, 0x0

    invoke-virtual {v5, v1, v8, v3}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V
    :try_end_7f
    .catch Ljava/lang/Exception; {:try_start_6e .. :try_end_7f} :catch_80

    goto :goto_85

    :catch_80
    const-string v1, "registerHomeCountryObserver exception"

    invoke-static {v6, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_85
    invoke-static {v7}, Lz9/a;->a(Landroid/content/Context;)Lz9/a;

    move-result-object v1

    invoke-virtual {v1, v2}, Lz9/a;->d(Ljava/lang/String;)V

    goto :goto_51

    :cond_8d
    invoke-static {v7}, Lz9/a;->a(Landroid/content/Context;)Lz9/a;

    move-result-object v1

    iget-object v1, v1, Lz9/a;->c:Landroid/content/SharedPreferences;

    const-string v2, "homeCountryInProvider"

    const/4 v5, 0x0

    invoke-interface {v1, v2, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_d1

    const-string v2, "homeCountry from sp"

    invoke-static {v6, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v12

    invoke-static {v7}, Lz9/a;->a(Landroid/content/Context;)Lz9/a;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-wide/16 v14, 0x0

    :try_start_ae
    iget-object v2, v2, Lz9/a;->c:Landroid/content/SharedPreferences;

    const-string v5, "providerUpdateTime"

    invoke-interface {v2, v5, v14, v15}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v14
    :try_end_b6
    .catch Ljava/lang/Exception; {:try_start_ae .. :try_end_b6} :catch_b6

    :catch_b6
    invoke-static {v7}, Lz9/a;->a(Landroid/content/Context;)Lz9/a;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :try_start_bd
    iget-object v2, v2, Lz9/a;->c:Landroid/content/SharedPreferences;

    invoke-interface {v2, v8, v9, v10}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v9
    :try_end_c3
    .catch Ljava/lang/Exception; {:try_start_bd .. :try_end_c3} :catch_c4

    goto :goto_c5

    :catch_c4
    nop

    :goto_c5
    sub-long/2addr v12, v14

    cmp-long v2, v12, v9

    if-gez v2, :cond_d1

    invoke-static {v6, v11}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {v4, v1}, Lea/d;->b(Ljava/lang/Object;)V

    goto :goto_54

    :cond_d1
    invoke-static {v4, v7, v3}, La4/b;->c(Lea/d;Landroid/content/Context;Ljava/lang/String;)V

    goto/16 :goto_54

    :goto_d6
    return-object v16
.end method
