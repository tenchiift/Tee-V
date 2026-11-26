###### Class a4.b (a4.b)
.class public La4/b;
.super Ljava/lang/Object;

# interfaces
.implements La4/a;


# direct methods
.method public static b(Landroid/content/Context;)V
    .registers 3

    invoke-static {p0}, Lz9/a;->a(Landroid/content/Context;)Lz9/a;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lz9/a;->d(Ljava/lang/String;)V

    invoke-static {p0}, Lz9/a;->a(Landroid/content/Context;)Lz9/a;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :try_start_f
    iget-object p0, p0, Lz9/a;->c:Landroid/content/SharedPreferences;

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->clear()Landroid/content/SharedPreferences$Editor;

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->commit()Z
    :try_end_1b
    .catch Ljava/lang/Exception; {:try_start_f .. :try_end_1b} :catch_1c

    return-void

    :catch_1c
    const-string p0, "HomeCountrySharedPreference"

    const-string v0, "clear error"

    invoke-static {p0, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public static c(Lea/d;Landroid/content/Context;Ljava/lang/String;)V
    .registers 16

    const/4 v0, 0x0

    const/4 v1, 0x0

    :try_start_2
    new-instance v2, Lba/a;

    invoke-direct {v2}, Lba/a;-><init>()V

    new-instance v3, Landroid/content/Intent;

    const-string v4, "com.huawei.appmarket.appmarket.intent.action.AppDetail.withdetailId"

    invoke-direct {v3, v4}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v4

    iput-object v4, v2, Lba/a;->f:Landroid/content/Context;

    sget-object v4, Lba/a$a;->a:Lba/a$a;

    iput-object v3, v2, Lba/a;->g:Landroid/content/Intent;

    iput-object v4, v2, Lba/a;->h:Lba/a$a;

    invoke-static {p1}, Lx9/c;->a(Landroid/content/Context;)Lx9/e;

    move-result-object v3

    invoke-virtual {v3}, Lx9/e;->b()Ljava/util/ArrayList;

    move-result-object v4

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v5

    const/4 v6, 0x0

    :goto_27
    if-ge v6, v5, :cond_39

    invoke-virtual {v4, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    add-int/lit8 v6, v6, 0x1

    check-cast v7, Ljava/lang/String;

    invoke-virtual {v3}, Lx9/e;->a()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v2, v8, v7}, Lba/a;->a(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_27

    :cond_39
    invoke-static {p1}, Lx9/d;->a(Landroid/content/Context;)I

    move-result v3

    const/4 v4, 0x2

    if-ne v3, v4, :cond_47

    const-string v3, "com.huawei.appmarketwear"

    const-string v4, "CE1EF7188F820973C191227D95D54311ED3A65EC83E37009E898A1C058BBC775"

    invoke-virtual {v2, v3, v4}, Lba/a;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_47
    invoke-virtual {v2}, Lba/a;->b()Ljava/lang/String;

    move-result-object v2
    :try_end_4b
    .catchall {:try_start_2 .. :try_end_4b} :catchall_4c

    goto :goto_54

    :catchall_4c
    const-string v2, "ServiceVerifyKitUtils"

    const-string v3, "genVerifiedPackageName error"

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    move-object v2, v1

    :goto_54
    const-string v3, "MarketHomeCountryByProvider"

    if-nez v2, :cond_69

    const-string p2, "get verify market package name is null"

    invoke-static {v3, p2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {p1}, La4/b;->b(Landroid/content/Context;)V

    new-instance p1, Ljava/lang/Exception;

    invoke-direct {p1, p2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    :goto_65
    invoke-virtual {p0, p1}, Lea/d;->a(Ljava/lang/Exception;)V

    return-void

    :cond_69
    sget-object v4, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    const-string v4, "content://"

    const-string v5, ".commondata/item/1"

    invoke-static {v4, v2, v5}, La0/a;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v5

    if-eqz v5, :cond_1ae

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_81

    goto/16 :goto_1ae

    :cond_81
    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v6

    invoke-virtual {v5}, Landroid/net/Uri;->getAuthority()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7, v0}, Landroid/content/pm/PackageManager;->resolveContentProvider(Ljava/lang/String;I)Landroid/content/pm/ProviderInfo;

    move-result-object v0

    if-eqz v0, :cond_19d

    iget-object v0, v0, Landroid/content/pm/ProviderInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    if-eqz v0, :cond_1ae

    iget-object v0, v0, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    invoke-static {v2, v0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1ae

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "valid provider uri = "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const-string v0, "query cursor exception"

    const-string v2, "effectiveduration"

    const-string v5, "close cursor exception"

    invoke-static {v4}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v7

    :try_start_b6
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v6

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v8, 0x0

    move-object v9, p2

    invoke-virtual/range {v6 .. v11}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p2
    :try_end_c2
    .catch Ljava/lang/Exception; {:try_start_b6 .. :try_end_c2} :catch_15b
    .catchall {:try_start_b6 .. :try_end_c2} :catchall_158

    if-eqz p2, :cond_131

    :try_start_c4
    invoke-interface {p2}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v4

    if-eqz v4, :cond_131

    const-string v4, "homecountry"

    invoke-interface {p2, v4}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v4

    invoke-interface {p2, v4}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_105

    const-string v2, "by provider get homeCountry is null"

    invoke-static {v3, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v2, Ljava/lang/Exception;

    const-string v4, "get homeCountry by provider is null"

    invoke-direct {v2, v4}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v2}, Lea/d;->a(Ljava/lang/Exception;)V
    :try_end_e5
    .catch Ljava/lang/Exception; {:try_start_c4 .. :try_end_e5} :catch_12d
    .catchall {:try_start_c4 .. :try_end_e5} :catchall_ff

    :try_start_e5
    invoke-interface {p2}, Landroid/database/Cursor;->close()V
    :try_end_e8
    .catch Ljava/lang/Exception; {:try_start_e5 .. :try_end_e8} :catch_e9

    goto :goto_f4

    :catch_e9
    invoke-static {v3, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    new-instance p2, Ljava/lang/Exception;

    invoke-direct {p2, v5}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p2}, Lea/d;->a(Ljava/lang/Exception;)V

    :goto_f4
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_180

    :goto_fa
    invoke-static {p1}, La4/b;->b(Landroid/content/Context;)V

    goto/16 :goto_180

    :catchall_ff
    move-exception v0

    move-object v12, v1

    move-object v1, p2

    move-object p2, v12

    goto/16 :goto_182

    :cond_105
    :try_start_105
    invoke-static {p1}, Lz9/a;->a(Landroid/content/Context;)Lz9/a;

    move-result-object v4

    invoke-virtual {v4, v1}, Lz9/a;->d(Ljava/lang/String;)V

    invoke-static {p1}, Lz9/a;->a(Landroid/content/Context;)Lz9/a;

    move-result-object v4

    invoke-virtual {v4, v1}, Lz9/a;->c(Ljava/lang/String;)V

    invoke-interface {p2, v2}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v4

    const/4 v6, 0x1

    if-ne v4, v6, :cond_129

    invoke-interface {p2, v2}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v2

    invoke-interface {p2, v2}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v6

    invoke-static {p1}, Lz9/a;->a(Landroid/content/Context;)Lz9/a;

    move-result-object v2

    invoke-virtual {v2, v6, v7}, Lz9/a;->b(J)V

    :cond_129
    invoke-virtual {p0, v1}, Lea/d;->b(Ljava/lang/Object;)V

    goto :goto_140

    :catch_12d
    move-object v12, v1

    move-object v1, p2

    move-object p2, v12

    goto :goto_15c

    :cond_131
    const-string v2, "cursor = null"

    invoke-static {v3, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v2, Ljava/lang/Exception;

    const-string v4, "cursor is null"

    invoke-direct {v2, v4}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v2}, Lea/d;->a(Ljava/lang/Exception;)V
    :try_end_140
    .catch Ljava/lang/Exception; {:try_start_105 .. :try_end_140} :catch_12d
    .catchall {:try_start_105 .. :try_end_140} :catchall_ff

    :goto_140
    if-eqz p2, :cond_151

    :try_start_142
    invoke-interface {p2}, Landroid/database/Cursor;->close()V
    :try_end_145
    .catch Ljava/lang/Exception; {:try_start_142 .. :try_end_145} :catch_146

    goto :goto_151

    :catch_146
    invoke-static {v3, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    new-instance p2, Ljava/lang/Exception;

    invoke-direct {p2, v5}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p2}, Lea/d;->a(Ljava/lang/Exception;)V

    :cond_151
    :goto_151
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_180

    goto :goto_17e

    :catchall_158
    move-exception v0

    move-object p2, v1

    goto :goto_182

    :catch_15b
    move-object p2, v1

    :goto_15c
    :try_start_15c
    invoke-static {v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v2, Ljava/lang/Exception;

    invoke-direct {v2, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v2}, Lea/d;->a(Ljava/lang/Exception;)V
    :try_end_167
    .catchall {:try_start_15c .. :try_end_167} :catchall_181

    if-eqz v1, :cond_178

    :try_start_169
    invoke-interface {v1}, Landroid/database/Cursor;->close()V
    :try_end_16c
    .catch Ljava/lang/Exception; {:try_start_169 .. :try_end_16c} :catch_16d

    goto :goto_178

    :catch_16d
    invoke-static {v3, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v0, Ljava/lang/Exception;

    invoke-direct {v0, v5}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lea/d;->a(Ljava/lang/Exception;)V

    :cond_178
    :goto_178
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_180

    :goto_17e
    goto/16 :goto_fa

    :cond_180
    :goto_180
    return-void

    :catchall_181
    move-exception v0

    :goto_182
    if-eqz v1, :cond_193

    :try_start_184
    invoke-interface {v1}, Landroid/database/Cursor;->close()V
    :try_end_187
    .catch Ljava/lang/Exception; {:try_start_184 .. :try_end_187} :catch_188

    goto :goto_193

    :catch_188
    invoke-static {v3, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v1, Ljava/lang/Exception;

    invoke-direct {v1, v5}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v1}, Lea/d;->a(Ljava/lang/Exception;)V

    :cond_193
    :goto_193
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_19c

    invoke-static {p1}, La4/b;->b(Landroid/content/Context;)V

    :cond_19c
    throw v0

    :cond_19d
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "isProviderValid, invalid provider: "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v3, p2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1ae
    :goto_1ae
    const-string p2, "homeCountry uri is invalid"

    invoke-static {v3, p2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {p1}, La4/b;->b(Landroid/content/Context;)V

    new-instance p1, Ljava/lang/Exception;

    invoke-direct {p1, p2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    goto/16 :goto_65
.end method

.method public static final d(Lcd/e;Ljava/lang/Object;Ljava/lang/Object;Lic/c;)V
    .registers 8

    instance-of v0, p3, Lcd/p;

    if-eqz v0, :cond_13

    move-object v0, p3

    check-cast v0, Lcd/p;

    iget v1, v0, Lcd/p;->c:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_13

    sub-int/2addr v1, v2

    iput v1, v0, Lcd/p;->c:I

    goto :goto_18

    :cond_13
    new-instance v0, Lcd/p;

    invoke-direct {v0, p3}, Lic/c;-><init>(Lgc/d;)V

    :goto_18
    iget-object p3, v0, Lcd/p;->b:Ljava/lang/Object;

    iget v1, v0, Lcd/p;->c:I

    const/4 v2, 0x1

    if-eqz v1, :cond_2f

    if-eq v1, v2, :cond_29

    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_29
    iget-object p2, v0, Lcd/p;->a:Ljava/lang/Object;

    invoke-static {p3}, Lcc/l;->a(Ljava/lang/Object;)V

    goto :goto_3f

    :cond_2f
    invoke-static {p3}, Lcc/l;->a(Ljava/lang/Object;)V

    iput-object p2, v0, Lcd/p;->a:Ljava/lang/Object;

    iput v2, v0, Lcd/p;->c:I

    invoke-interface {p0, p1, v0}, Lcd/e;->emit(Ljava/lang/Object;Lgc/d;)Ljava/lang/Object;

    move-result-object p0

    sget-object p1, Lhc/a;->a:Lhc/a;

    if-ne p0, p1, :cond_3f

    return-void

    :cond_3f
    :goto_3f
    new-instance p0, Ldd/a;

    invoke-direct {p0, p2}, Ldd/a;-><init>(Ljava/lang/Object;)V

    throw p0
.end method

.method public static final e(Lng/h;)V
    .registers 8

    iget v0, p0, Lng/h;->g:I

    if-eqz v0, :cond_6

    goto/16 :goto_e3

    :cond_6
    sget-object v0, Lah/e2;->a:Lah/e2;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, Lah/e2;->e:Lah/i0;

    iget-object v1, p0, Lng/h;->a:Ljava/lang/String;

    invoke-static {v0, v1}, Lah/i0;->h(Lah/i0;Ljava/lang/String;)Lng/e;

    move-result-object v0

    if-nez v0, :cond_17

    goto/16 :goto_e3

    :cond_17
    iget-object v1, p0, Lng/h;->k:Lfg/c;

    const/4 v2, 0x0

    if-eqz v1, :cond_5b

    invoke-virtual {v1}, Lfg/c;->g()Ljava/util/List;

    move-result-object v1

    if-eqz v1, :cond_5b

    check-cast v1, Ljava/lang/Iterable;

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_28
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_51

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    sget-object v4, Log/k;->a:Lcc/n;

    const-wide v4, 0x218900000000L

    sget-object v6, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v4, v5, v6}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    sget-object v4, Log/k;->a:Lcc/n;

    invoke-virtual {v4}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map;

    invoke-interface {v4, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    if-eqz v3, :cond_28

    goto :goto_52

    :cond_51
    move-object v3, v2

    :goto_52
    if-eqz v3, :cond_5b

    invoke-virtual {v3}, Ljava/lang/Number;->intValue()I

    move-result v0

    iput v0, p0, Lng/h;->g:I

    return-void

    :cond_5b
    iget-object v0, v0, Lng/e;->f:Lng/c;

    if-eqz v0, :cond_62

    iget-object v0, v0, Lng/c;->a:Log/i;

    goto :goto_63

    :cond_62
    move-object v0, v2

    :goto_63
    if-nez v0, :cond_67

    const/4 v0, -0x1

    goto :goto_6f

    :cond_67
    sget-object v1, Lah/d;->a:[I

    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result v0

    aget v0, v1, v0

    :goto_6f
    const/4 v1, 0x4

    const/4 v3, 0x1

    if-eq v0, v3, :cond_d7

    const/4 v4, 0x2

    if-eq v0, v4, :cond_c4

    const/4 v3, 0x5

    const/4 v4, 0x3

    if-eq v0, v4, :cond_bf

    if-eq v0, v1, :cond_85

    if-eq v0, v3, :cond_7f

    goto :goto_db

    :cond_7f
    const/4 v0, 0x7

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    goto :goto_db

    :cond_85
    iget v0, p0, Lng/h;->h:I

    if-nez v0, :cond_92

    iget v0, p0, Lng/h;->i:I

    if-nez v0, :cond_92

    iget-object v0, p0, Lng/h;->j:Ljava/lang/String;

    if-nez v0, :cond_92

    goto :goto_ba

    :cond_92
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lng/h;->u()J

    move-result-wide v1

    invoke-static {v1, v2}, Lvh/j1;->b(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lng/h;->u()J

    move-result-wide v1

    sget-boolean v3, Lvh/j1;->a:Z

    invoke-static {v1, v2, v3}, Lvh/j1;->f(JZ)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lng/h;->j:Ljava/lang/String;

    :goto_ba
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    goto :goto_db

    :cond_bf
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    goto :goto_db

    :cond_c4
    iget v0, p0, Lng/h;->h:I

    if-nez v0, :cond_d1

    iget v0, p0, Lng/h;->i:I

    if-nez v0, :cond_d1

    iget-object v0, p0, Lng/h;->j:Ljava/lang/String;

    if-nez v0, :cond_d1

    goto :goto_d2

    :cond_d1
    const/4 v3, 0x2

    :goto_d2
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    goto :goto_db

    :cond_d7
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    :goto_db
    if-eqz v2, :cond_e3

    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I

    move-result v0

    iput v0, p0, Lng/h;->g:I

    :cond_e3
    :goto_e3
    return-void
.end method

.method public static f(Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 4

    if-eqz p0, :cond_1e

    if-eqz p1, :cond_5

    return-void

    :cond_5
    new-instance p1, Ljava/lang/NullPointerException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "null value in entry: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, "=null"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1e
    new-instance p0, Ljava/lang/NullPointerException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "null key in entry: null="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static g(ILjava/lang/String;)V
    .registers 4

    if-ltz p0, :cond_3

    return-void

    :cond_3
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " cannot be negative but was: "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static h(I)Lag/h0;
    .registers 2

    if-eqz p0, :cond_11

    const/4 v0, 0x1

    if-eq p0, v0, :cond_b

    new-instance p0, Ll9/j;

    invoke-direct {p0}, Ll9/j;-><init>()V

    return-object p0

    :cond_b
    new-instance p0, Ll9/e;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-object p0

    :cond_11
    new-instance p0, Ll9/j;

    invoke-direct {p0}, Ll9/j;-><init>()V

    return-object p0
.end method

.method public static final i(Ljava/lang/String;Ljava/lang/String;)I
    .registers 11

    const/4 v0, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_3
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v3

    if-ge v1, v3, :cond_11

    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v3

    add-int/2addr v2, v3

    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    :cond_11
    sget-object v1, Lvh/f1;->b:Lcc/n;

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v1}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v1

    invoke-static {p1, p0}, La9/a;->d(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    sget-object p1, Lxc/a;->b:Ljava/nio/charset/Charset;

    invoke-virtual {p0, p1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, ""

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/Appendable;

    array-length v3, p0

    const/4 v4, 0x0

    const/4 v5, 0x0

    :goto_38
    if-ge v4, v3, :cond_5b

    aget-byte v6, p0, v4

    const/4 v7, 0x1

    add-int/2addr v5, v7

    if-le v5, v7, :cond_43

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/Appendable;

    :cond_43
    invoke-static {v6}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v6

    new-array v8, v7, [Ljava/lang/Object;

    aput-object v6, v8, v0

    invoke-static {v8, v7}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v6

    const-string v7, "%02x"

    invoke-static {v7, v6}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/Appendable;

    add-int/lit8 v4, v4, 0x1

    goto :goto_38

    :cond_5b
    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/Appendable;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :goto_62
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p1

    if-ge v0, p1, :cond_70

    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result p1

    add-int/2addr v2, p1

    add-int/lit8 v0, v0, 0x1

    goto :goto_62

    :cond_70
    return v2
.end method

.method public static final j(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    const-string v0, "MD5"

    invoke-static {v0}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v0

    new-instance v1, Ljava/math/BigInteger;

    sget-object v2, Lxc/a;->b:Ljava/nio/charset/Charset;

    invoke-virtual {p0, v2}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object p0

    const/4 v0, 0x1

    invoke-direct {v1, v0, p0}, Ljava/math/BigInteger;-><init>(I[B)V

    const/16 p0, 0x10

    invoke-virtual {v1, p0}, Ljava/math/BigInteger;->toString(I)Ljava/lang/String;

    move-result-object p0

    const/16 v0, 0x20

    invoke-static {v0, p0}, Lxc/n;->O(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static k(J)J
    .registers 6

    const-wide/32 v0, 0xffff

    and-long v2, p0, v0

    long-to-int v3, v2

    int-to-short v2, v3

    const/16 v3, 0x10

    ushr-long/2addr p0, v3

    and-long/2addr p0, v0

    long-to-int p1, p0

    int-to-short p0, p1

    add-int p1, v2, p0

    int-to-short p1, p1

    shl-int/lit8 v0, p1, 0x9

    ushr-int/lit8 p1, p1, 0x17

    or-int/2addr p1, v0

    int-to-short p1, p1

    add-int/2addr p1, v2

    int-to-short p1, p1

    xor-int/2addr p0, v2

    int-to-short p0, p0

    shl-int/lit8 v0, v2, 0xd

    ushr-int/lit8 v1, v2, 0x13

    or-int/2addr v0, v1

    int-to-short v0, v0

    xor-int/2addr v0, p0

    int-to-short v0, v0

    shl-int/lit8 v1, p0, 0x5

    xor-int/2addr v0, v1

    int-to-short v0, v0

    shl-int/lit8 v1, p0, 0xa

    ushr-int/lit8 p0, p0, 0x16

    or-int/2addr p0, v1

    int-to-short p0, p0

    int-to-long v1, p1

    shl-long/2addr v1, v3

    int-to-long p0, p0

    or-long/2addr p0, v1

    shl-long/2addr p0, v3

    int-to-long v0, v0

    or-long/2addr p0, v0

    return-wide p0
.end method

.method public static l(D)I
    .registers 5

    invoke-static {p0, p1}, Ljava/lang/Double;->isNaN(D)Z

    move-result v0

    if-nez v0, :cond_22

    const-wide v0, 0x41dfffffffc00000L    # 2.147483647E9

    cmpl-double v2, p0, v0

    if-lez v2, :cond_13

    const p0, 0x7fffffff

    return p0

    :cond_13
    const-wide/high16 v0, -0x3e20000000000000L    # -2.147483648E9

    cmpg-double v2, p0, v0

    if-gez v2, :cond_1c

    const/high16 p0, -0x80000000

    return p0

    :cond_1c
    invoke-static {p0, p1}, Ljava/lang/Math;->round(D)J

    move-result-wide p0

    long-to-int p1, p0

    return p1

    :cond_22
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Cannot round NaN value."

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static m(F)I
    .registers 2

    invoke-static {p0}, Ljava/lang/Float;->isNaN(F)Z

    move-result v0

    if-nez v0, :cond_b

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    return p0

    :cond_b
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "Cannot round NaN value."

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static n(Landroid/view/ViewGroup;F)V
    .registers 3

    invoke-virtual {p0}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object p0

    instance-of v0, p0, Ll9/h;

    if-eqz v0, :cond_d

    check-cast p0, Ll9/h;

    invoke-virtual {p0, p1}, Ll9/h;->n(F)V

    :cond_d
    return-void
.end method

.method public static o(Landroid/view/View;Ll9/h;)V
    .registers 4

    iget-object v0, p1, Ll9/h;->b:Ll9/h$c;

    iget-object v0, v0, Ll9/h$c;->c:Lb9/a;

    if-eqz v0, :cond_2d

    iget-boolean v0, v0, Lb9/a;->a:Z

    if-eqz v0, :cond_2d

    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    const/4 v0, 0x0

    :goto_f
    instance-of v1, p0, Landroid/view/View;

    if-eqz v1, :cond_20

    move-object v1, p0

    check-cast v1, Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getElevation()F

    move-result v1

    add-float/2addr v0, v1

    invoke-interface {p0}, Landroid/view/ViewParent;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    goto :goto_f

    :cond_20
    iget-object p0, p1, Ll9/h;->b:Ll9/h$c;

    iget v1, p0, Ll9/h$c;->m:F

    cmpl-float v1, v1, v0

    if-eqz v1, :cond_2d

    iput v0, p0, Ll9/h$c;->m:F

    invoke-virtual {p1}, Ll9/h;->t()V

    :cond_2d
    return-void
.end method

.method public static p(Landroid/view/ViewGroup;)V
    .registers 3

    invoke-virtual {p0}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    instance-of v1, v0, Ll9/h;

    if-eqz v1, :cond_d

    check-cast v0, Ll9/h;

    invoke-static {p0, v0}, La4/b;->o(Landroid/view/View;Ll9/h;)V

    :cond_d
    return-void
.end method


# virtual methods
.method public a()J
    .registers 3

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    return-wide v0
.end method
