###### Class com.google.android.gms.dynamite.a (com.google.android.gms.dynamite.a)
.class public final Lcom/google/android/gms/dynamite/a;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/google/android/gms/dynamite/DynamiteModule$b$a;


# virtual methods
.method public final a(Landroid/content/Context;Ljava/lang/String;Z)I
    .registers 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/android/gms/dynamite/DynamiteModule$a;
        }
    .end annotation

    :try_start_0
    const-class v1, Lcom/google/android/gms/dynamite/DynamiteModule;

    monitor-enter v1
    :try_end_3
    .catchall {:try_start_0 .. :try_end_3} :catchall_e9

    :try_start_3
    sget-object v0, Lcom/google/android/gms/dynamite/DynamiteModule;->d:Ljava/lang/Boolean;
    :try_end_5
    .catchall {:try_start_3 .. :try_end_5} :catchall_94

    const/4 v2, 0x0

    if-nez v0, :cond_db

    :try_start_8
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    const-class v3, Lcom/google/android/gms/dynamite/DynamiteModule$DynamiteLoaderClassLoader;

    invoke-virtual {v3}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/ClassLoader;->loadClass(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v3, "sClassLoader"

    invoke-virtual {v0, v3}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/reflect/Field;->getDeclaringClass()Ljava/lang/Class;

    move-result-object v3

    monitor-enter v3
    :try_end_25
    .catch Ljava/lang/ClassNotFoundException; {:try_start_8 .. :try_end_25} :catch_b6
    .catch Ljava/lang/IllegalAccessException; {:try_start_8 .. :try_end_25} :catch_b4
    .catch Ljava/lang/NoSuchFieldException; {:try_start_8 .. :try_end_25} :catch_b2
    .catchall {:try_start_8 .. :try_end_25} :catchall_94

    :try_start_25
    invoke-virtual {v0, v2}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/ClassLoader;

    if-eqz v4, :cond_41

    invoke-static {}, Ljava/lang/ClassLoader;->getSystemClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    if-ne v4, v0, :cond_3a

    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;
    :try_end_35
    .catchall {:try_start_25 .. :try_end_35} :catchall_37

    goto/16 :goto_ae

    :catchall_37
    move-exception v0

    goto/16 :goto_b0

    :cond_3a
    :try_start_3a
    invoke-static {v4}, Lcom/google/android/gms/dynamite/DynamiteModule;->d(Ljava/lang/ClassLoader;)V
    :try_end_3d
    .catch Lcom/google/android/gms/dynamite/DynamiteModule$a; {:try_start_3a .. :try_end_3d} :catch_3d
    .catchall {:try_start_3a .. :try_end_3d} :catchall_37

    :catch_3d
    :try_start_3d
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    goto/16 :goto_ae

    :cond_41
    sget-boolean v4, Lcom/google/android/gms/dynamite/DynamiteModule;->f:Z

    if-nez v4, :cond_a5

    sget-object v4, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v4, v2}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v5
    :try_end_4b
    .catchall {:try_start_3d .. :try_end_4b} :catchall_37

    if-eqz v5, :cond_4e

    goto :goto_a5

    :cond_4e
    :try_start_4e
    invoke-static {p1, p2, p3}, Lcom/google/android/gms/dynamite/DynamiteModule;->b(Landroid/content/Context;Ljava/lang/String;Z)I

    move-result v5

    sget-object v6, Lcom/google/android/gms/dynamite/DynamiteModule;->e:Ljava/lang/String;

    if-eqz v6, :cond_98

    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_5d

    goto :goto_98

    :cond_5d
    invoke-static {}, La8/d;->p()Ljava/lang/ClassLoader;

    move-result-object v6

    if-eqz v6, :cond_64

    goto :goto_89

    :cond_64
    sget v6, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v7, 0x1d

    if-lt v6, v7, :cond_7b

    invoke-static {}, La8/b;->a()V

    sget-object v6, Lcom/google/android/gms/dynamite/DynamiteModule;->e:Ljava/lang/String;

    invoke-static {v6}, Lt7/g;->f(Ljava/lang/Object;)V

    invoke-static {}, Ljava/lang/ClassLoader;->getSystemClassLoader()Ljava/lang/ClassLoader;

    move-result-object v7

    invoke-static {v7, v6}, La8/a;->a(Ljava/lang/ClassLoader;Ljava/lang/String;)Ldalvik/system/DelegateLastClassLoader;

    move-result-object v6

    goto :goto_89

    :cond_7b
    new-instance v6, La8/e;

    sget-object v7, Lcom/google/android/gms/dynamite/DynamiteModule;->e:Ljava/lang/String;

    invoke-static {v7}, Lt7/g;->f(Ljava/lang/Object;)V

    invoke-static {}, Ljava/lang/ClassLoader;->getSystemClassLoader()Ljava/lang/ClassLoader;

    move-result-object v8

    invoke-direct {v6, v7, v8}, Ldalvik/system/PathClassLoader;-><init>(Ljava/lang/String;Ljava/lang/ClassLoader;)V

    :goto_89
    invoke-static {v6}, Lcom/google/android/gms/dynamite/DynamiteModule;->d(Ljava/lang/ClassLoader;)V

    invoke-virtual {v0, v2, v6}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    sput-object v4, Lcom/google/android/gms/dynamite/DynamiteModule;->d:Ljava/lang/Boolean;
    :try_end_91
    .catch Lcom/google/android/gms/dynamite/DynamiteModule$a; {:try_start_4e .. :try_end_91} :catch_9b
    .catchall {:try_start_4e .. :try_end_91} :catchall_37

    :try_start_91
    monitor-exit v3
    :try_end_92
    .catchall {:try_start_91 .. :try_end_92} :catchall_37

    :try_start_92
    monitor-exit v1
    :try_end_93
    .catchall {:try_start_92 .. :try_end_93} :catchall_94

    return v5

    :catchall_94
    move-exception v0

    move-object p2, v0

    goto/16 :goto_224

    :cond_98
    :goto_98
    :try_start_98
    monitor-exit v3
    :try_end_99
    .catchall {:try_start_98 .. :try_end_99} :catchall_37

    :try_start_99
    monitor-exit v1
    :try_end_9a
    .catchall {:try_start_99 .. :try_end_9a} :catchall_94

    return v5

    :catch_9b
    :try_start_9b
    invoke-static {}, Ljava/lang/ClassLoader;->getSystemClassLoader()Ljava/lang/ClassLoader;

    move-result-object v4

    invoke-virtual {v0, v2, v4}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    goto :goto_ae

    :cond_a5
    :goto_a5
    invoke-static {}, Ljava/lang/ClassLoader;->getSystemClassLoader()Ljava/lang/ClassLoader;

    move-result-object v4

    invoke-virtual {v0, v2, v4}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    :goto_ae
    monitor-exit v3

    goto :goto_d9

    :goto_b0
    monitor-exit v3
    :try_end_b1
    .catchall {:try_start_9b .. :try_end_b1} :catchall_37

    :try_start_b1
    throw v0
    :try_end_b2
    .catch Ljava/lang/ClassNotFoundException; {:try_start_b1 .. :try_end_b2} :catch_b6
    .catch Ljava/lang/IllegalAccessException; {:try_start_b1 .. :try_end_b2} :catch_b4
    .catch Ljava/lang/NoSuchFieldException; {:try_start_b1 .. :try_end_b2} :catch_b2
    .catchall {:try_start_b1 .. :try_end_b2} :catchall_94

    :catch_b2
    move-exception v0

    goto :goto_b7

    :catch_b4
    move-exception v0

    goto :goto_b7

    :catch_b6
    move-exception v0

    :goto_b7
    :try_start_b7
    const-string v3, "DynamiteModule"

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v4

    add-int/lit8 v4, v4, 0x1e

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v4}, Ljava/lang/StringBuilder;-><init>(I)V

    const-string v4, "Failed to load module via V2: "

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    :goto_d9
    sput-object v0, Lcom/google/android/gms/dynamite/DynamiteModule;->d:Ljava/lang/Boolean;

    :cond_db
    monitor-exit v1
    :try_end_dc
    .catchall {:try_start_b7 .. :try_end_dc} :catchall_94

    :try_start_dc
    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0
    :try_end_e0
    .catchall {:try_start_dc .. :try_end_e0} :catchall_e9

    const/4 v1, 0x0

    if-eqz v0, :cond_110

    :try_start_e3
    invoke-static {p1, p2, p3}, Lcom/google/android/gms/dynamite/DynamiteModule;->b(Landroid/content/Context;Ljava/lang/String;Z)I

    move-result v1
    :try_end_e7
    .catch Lcom/google/android/gms/dynamite/DynamiteModule$a; {:try_start_e3 .. :try_end_e7} :catch_ed
    .catchall {:try_start_e3 .. :try_end_e7} :catchall_e9

    goto/16 :goto_21d

    :catchall_e9
    move-exception v0

    move-object p2, v0

    goto/16 :goto_226

    :catch_ed
    move-exception v0

    move-object p2, v0

    :try_start_ef
    const-string p3, "DynamiteModule"

    const-string v0, "Failed to retrieve remote module version: "

    invoke-virtual {p2}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v2

    if-eqz v2, :cond_106

    invoke-virtual {v0, p2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    goto :goto_10b

    :cond_106
    new-instance p2, Ljava/lang/String;

    invoke-direct {p2, v0}, Ljava/lang/String;-><init>(Ljava/lang/String;)V

    :goto_10b
    invoke-static {p3, p2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_21d

    :cond_110
    invoke-static {p1}, Lcom/google/android/gms/dynamite/DynamiteModule;->e(Landroid/content/Context;)La8/h;

    move-result-object v3
    :try_end_114
    .catchall {:try_start_ef .. :try_end_114} :catchall_e9

    if-nez v3, :cond_118

    goto/16 :goto_21d

    :cond_118
    :try_start_118
    invoke-virtual {v3}, Lg8/a;->e1()Landroid/os/Parcel;

    move-result-object v0

    const/4 v4, 0x6

    invoke-virtual {v3, v0, v4}, Lg8/a;->U0(Landroid/os/Parcel;I)Landroid/os/Parcel;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Parcel;->readInt()I

    move-result v4

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    const/4 v0, 0x3

    if-lt v4, v0, :cond_1a3

    sget-object v0, Lcom/google/android/gms/dynamite/DynamiteModule;->h:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, La8/g;

    if-eqz v4, :cond_143

    iget-object v4, v4, La8/g;->a:Landroid/database/Cursor;

    if-eqz v4, :cond_143

    invoke-interface {v4, v1}, Landroid/database/Cursor;->getInt(I)I

    move-result v1

    goto/16 :goto_21d

    :catch_13f
    move-exception v0

    move-object p2, v0

    goto/16 :goto_1f5

    :cond_143
    new-instance v4, Lz7/b;

    invoke-direct {v4, p1}, Lz7/b;-><init>(Ljava/lang/Object;)V

    sget-object v5, Lcom/google/android/gms/dynamite/DynamiteModule;->i:La8/f;

    invoke-virtual {v5}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Long;

    invoke-virtual {v5}, Ljava/lang/Long;->longValue()J

    move-result-wide v7

    move-object v5, p2

    move v6, p3

    invoke-virtual/range {v3 .. v8}, La8/h;->w1(Lz7/b;Ljava/lang/String;ZJ)Lz7/a;

    move-result-object p2

    invoke-static {p2}, Lz7/b;->t1(Lz7/a;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/database/Cursor;
    :try_end_160
    .catch Landroid/os/RemoteException; {:try_start_118 .. :try_end_160} :catch_13f
    .catchall {:try_start_118 .. :try_end_160} :catchall_20d

    if-eqz p2, :cond_190

    :try_start_162
    invoke-interface {p2}, Landroid/database/Cursor;->moveToFirst()Z

    move-result p3

    if-nez p3, :cond_169

    goto :goto_190

    :cond_169
    invoke-interface {p2, v1}, Landroid/database/Cursor;->getInt(I)I

    move-result p3

    if-lez p3, :cond_181

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, La8/g;

    if-eqz v0, :cond_17e

    iget-object v3, v0, La8/g;->a:Landroid/database/Cursor;

    if-nez v3, :cond_17e

    iput-object p2, v0, La8/g;->a:Landroid/database/Cursor;
    :try_end_17d
    .catch Landroid/os/RemoteException; {:try_start_162 .. :try_end_17d} :catch_18d
    .catchall {:try_start_162 .. :try_end_17d} :catchall_18a

    const/4 v1, 0x1

    :cond_17e
    if-eqz v1, :cond_181

    goto :goto_182

    :cond_181
    move-object v2, p2

    :goto_182
    if-eqz v2, :cond_187

    :try_start_184
    invoke-interface {v2}, Landroid/database/Cursor;->close()V
    :try_end_187
    .catchall {:try_start_184 .. :try_end_187} :catchall_e9

    :cond_187
    :goto_187
    move v1, p3

    goto/16 :goto_21d

    :catchall_18a
    move-exception v0

    move-object p3, v0

    goto :goto_19e

    :catch_18d
    move-exception v0

    move-object p3, v0

    goto :goto_1a1

    :cond_190
    :goto_190
    :try_start_190
    const-string p3, "DynamiteModule"

    const-string v0, "Failed to retrieve remote module version."

    invoke-static {p3, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_197
    .catch Landroid/os/RemoteException; {:try_start_190 .. :try_end_197} :catch_18d
    .catchall {:try_start_190 .. :try_end_197} :catchall_18a

    if-eqz p2, :cond_21d

    :try_start_199
    invoke-interface {p2}, Landroid/database/Cursor;->close()V
    :try_end_19c
    .catchall {:try_start_199 .. :try_end_19c} :catchall_e9

    goto/16 :goto_21d

    :goto_19e
    move-object v2, p2

    goto/16 :goto_21e

    :goto_1a1
    move-object v2, p2

    goto :goto_1f6

    :cond_1a3
    move-object v5, p2

    move v6, p3

    const/4 p2, 0x2

    if-ne v4, p2, :cond_1ce

    :try_start_1a8
    const-string p2, "DynamiteModule"

    const-string p3, "IDynamite loader version = 2, no high precision latency measurement."

    invoke-static {p2, p3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    new-instance p2, Lz7/b;

    invoke-direct {p2, p1}, Lz7/b;-><init>(Ljava/lang/Object;)V

    invoke-virtual {v3}, Lg8/a;->e1()Landroid/os/Parcel;

    move-result-object p3

    invoke-static {p3, p2}, Lg8/c;->b(Landroid/os/Parcel;Landroid/os/IInterface;)V

    invoke-virtual {p3, v5}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    invoke-virtual {p3, v6}, Landroid/os/Parcel;->writeInt(I)V

    const/4 p2, 0x5

    invoke-virtual {v3, p3, p2}, Lg8/a;->U0(Landroid/os/Parcel;I)Landroid/os/Parcel;

    move-result-object p2

    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p3

    invoke-virtual {p2}, Landroid/os/Parcel;->recycle()V

    goto :goto_187

    :cond_1ce
    const-string p2, "DynamiteModule"

    const-string p3, "IDynamite loader version < 2, falling back to getModuleVersion2"

    invoke-static {p2, p3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    new-instance p2, Lz7/b;

    invoke-direct {p2, p1}, Lz7/b;-><init>(Ljava/lang/Object;)V

    invoke-virtual {v3}, Lg8/a;->e1()Landroid/os/Parcel;

    move-result-object p3

    invoke-static {p3, p2}, Lg8/c;->b(Landroid/os/Parcel;Landroid/os/IInterface;)V

    invoke-virtual {p3, v5}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    invoke-virtual {p3, v6}, Landroid/os/Parcel;->writeInt(I)V

    invoke-virtual {v3, p3, v0}, Lg8/a;->U0(Landroid/os/Parcel;I)Landroid/os/Parcel;

    move-result-object p2

    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p3

    invoke-virtual {p2}, Landroid/os/Parcel;->recycle()V
    :try_end_1f2
    .catch Landroid/os/RemoteException; {:try_start_1a8 .. :try_end_1f2} :catch_13f
    .catchall {:try_start_1a8 .. :try_end_1f2} :catchall_20d

    goto :goto_187

    :goto_1f3
    move-object p3, p2

    goto :goto_21e

    :goto_1f5
    move-object p3, p2

    :goto_1f6
    :try_start_1f6
    const-string p2, "DynamiteModule"

    const-string v0, "Failed to retrieve remote module version: "

    invoke-virtual {p3}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p3

    invoke-static {p3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/String;->length()I

    move-result v3

    if-eqz v3, :cond_210

    invoke-virtual {v0, p3}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    goto :goto_215

    :catchall_20d
    move-exception v0

    move-object p2, v0

    goto :goto_1f3

    :cond_210
    new-instance p3, Ljava/lang/String;

    invoke-direct {p3, v0}, Ljava/lang/String;-><init>(Ljava/lang/String;)V

    :goto_215
    invoke-static {p2, p3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_218
    .catchall {:try_start_1f6 .. :try_end_218} :catchall_20d

    if-eqz v2, :cond_21d

    :try_start_21a
    invoke-interface {v2}, Landroid/database/Cursor;->close()V

    :cond_21d
    :goto_21d
    return v1

    :goto_21e
    if-eqz v2, :cond_223

    invoke-interface {v2}, Landroid/database/Cursor;->close()V

    :cond_223
    throw p3
    :try_end_224
    .catchall {:try_start_21a .. :try_end_224} :catchall_e9

    :goto_224
    :try_start_224
    monitor-exit v1
    :try_end_225
    .catchall {:try_start_224 .. :try_end_225} :catchall_94

    :try_start_225
    throw p2
    :try_end_226
    .catchall {:try_start_225 .. :try_end_226} :catchall_e9

    :goto_226
    :try_start_226
    invoke-static {p1}, Lt7/g;->f(Ljava/lang/Object;)V
    :try_end_229
    .catch Ljava/lang/Exception; {:try_start_226 .. :try_end_229} :catch_22a

    goto :goto_233

    :catch_22a
    move-exception v0

    move-object p1, v0

    const-string p3, "CrashUtils"

    const-string v0, "Error adding exception to DropBox!"

    invoke-static {p3, v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_233
    throw p2
.end method

.method public final b(Landroid/content/Context;Ljava/lang/String;)I
    .registers 8

    const-string v0, "DynamiteModule"

    const-string v1, ".ModuleDescriptor"

    const/4 v2, 0x0

    :try_start_5
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object p1

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v3

    add-int/lit8 v3, v3, 0x3d

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v3}, Ljava/lang/StringBuilder;-><init>(I)V

    const-string v3, "com.google.android.gms.dynamite.descriptors."

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/ClassLoader;->loadClass(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p1

    const-string v1, "MODULE_ID"

    invoke-virtual {p1, v1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    const-string v3, "MODULE_VERSION"

    invoke-virtual {p1, v3}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p1

    const/4 v3, 0x0

    invoke-virtual {v1, v3}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    invoke-static {v4, p2}, Lt7/f;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_79

    invoke-virtual {v1, v3}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    add-int/lit8 v1, v1, 0x33

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v3

    add-int/2addr v1, v3

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    const-string v1, "Module descriptor id \'"

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\' didn\'t match expected id \'"

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\'"

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v2

    :catch_77
    move-exception p1

    goto :goto_7e

    :cond_79
    invoke-virtual {p1, v3}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result p1
    :try_end_7d
    .catch Ljava/lang/ClassNotFoundException; {:try_start_5 .. :try_end_7d} :catch_9c
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_7d} :catch_77

    return p1

    :goto_7e
    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p2

    const-string v1, "Failed to load module descriptor class: "

    if-eqz p2, :cond_93

    invoke-virtual {v1, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    goto :goto_98

    :cond_93
    new-instance p1, Ljava/lang/String;

    invoke-direct {p1, v1}, Ljava/lang/String;-><init>(Ljava/lang/String;)V

    :goto_98
    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_bb

    :catch_9c
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p1

    new-instance v1, Ljava/lang/StringBuilder;

    add-int/lit8 p1, p1, 0x2d

    invoke-direct {v1, p1}, Ljava/lang/StringBuilder;-><init>(I)V

    const-string p1, "Local module descriptor class for "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " not found."

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :goto_bb
    return v2
.end method
