###### Class com.google.android.gms.dynamite.DynamiteModule (com.google.android.gms.dynamite.DynamiteModule)
.class public final Lcom/google/android/gms/dynamite/DynamiteModule;
.super Ljava/lang/Object;


# static fields
.field public static final b:Lcom/google/android/gms/dynamite/b;

.field public static final c:Lcom/google/android/gms/dynamite/c;

.field public static d:Ljava/lang/Boolean; = null
    .annotation build Ljavax/annotation/concurrent/GuardedBy;
        value = "DynamiteModule.class"
    .end annotation
.end field

.field public static e:Ljava/lang/String; = null
    .annotation build Ljavax/annotation/concurrent/GuardedBy;
        value = "DynamiteModule.class"
    .end annotation
.end field

.field public static f:Z = false
    .annotation build Ljavax/annotation/concurrent/GuardedBy;
        value = "DynamiteModule.class"
    .end annotation
.end field

.field public static g:I = -0x1
    .annotation build Ljavax/annotation/concurrent/GuardedBy;
        value = "DynamiteModule.class"
    .end annotation
.end field

.field public static final h:Ljava/lang/ThreadLocal;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ThreadLocal<",
            "La8/g;",
            ">;"
        }
    .end annotation
.end field

.field public static final i:La8/f;

.field public static final j:Lcom/google/android/gms/dynamite/a;

.field public static k:La8/h;
    .annotation build Ljavax/annotation/concurrent/GuardedBy;
        value = "DynamiteModule.class"
    .end annotation
.end field

.field public static l:La8/i;
    .annotation build Ljavax/annotation/concurrent/GuardedBy;
        value = "DynamiteModule.class"
    .end annotation
.end field


# instance fields
.field public final a:Landroid/content/Context;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Ljava/lang/ThreadLocal;

    invoke-direct {v0}, Ljava/lang/ThreadLocal;-><init>()V

    sput-object v0, Lcom/google/android/gms/dynamite/DynamiteModule;->h:Ljava/lang/ThreadLocal;

    new-instance v0, La8/f;

    invoke-direct {v0}, Ljava/lang/ThreadLocal;-><init>()V

    sput-object v0, Lcom/google/android/gms/dynamite/DynamiteModule;->i:La8/f;

    new-instance v0, Lcom/google/android/gms/dynamite/a;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/google/android/gms/dynamite/DynamiteModule;->j:Lcom/google/android/gms/dynamite/a;

    new-instance v0, Lcom/google/android/gms/dynamite/b;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/google/android/gms/dynamite/DynamiteModule;->b:Lcom/google/android/gms/dynamite/b;

    new-instance v0, Lcom/google/android/gms/dynamite/c;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/google/android/gms/dynamite/DynamiteModule;->c:Lcom/google/android/gms/dynamite/c;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-static {p1}, Lt7/g;->f(Ljava/lang/Object;)V

    iput-object p1, p0, Lcom/google/android/gms/dynamite/DynamiteModule;->a:Landroid/content/Context;

    return-void
.end method

.method public static a(Landroid/content/Context;Lcom/google/android/gms/dynamite/DynamiteModule$b;Ljava/lang/String;)Lcom/google/android/gms/dynamite/DynamiteModule;
    .registers 25
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/android/gms/dynamite/DynamiteModule$a;
        }
    .end annotation

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    sget-object v0, Lcom/google/android/gms/dynamite/DynamiteModule;->h:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, La8/g;

    new-instance v5, La8/g;

    invoke-direct {v5}, Ljava/lang/Object;-><init>()V

    invoke-virtual {v0, v5}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    sget-object v6, Lcom/google/android/gms/dynamite/DynamiteModule;->i:La8/f;

    invoke-virtual {v6}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Long;

    invoke-virtual {v7}, Ljava/lang/Long;->longValue()J

    move-result-wide v8

    :try_start_22
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v12

    invoke-static {v12, v13}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v12

    invoke-virtual {v6, v12}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    sget-object v12, Lcom/google/android/gms/dynamite/DynamiteModule;->j:Lcom/google/android/gms/dynamite/a;

    invoke-interface {v2, v1, v3, v12}, Lcom/google/android/gms/dynamite/DynamiteModule$b;->a(Landroid/content/Context;Ljava/lang/String;Lcom/google/android/gms/dynamite/DynamiteModule$b$a;)Lcom/google/android/gms/dynamite/DynamiteModule$b$b;

    move-result-object v12

    const-string v13, "DynamiteModule"

    iget v14, v12, Lcom/google/android/gms/dynamite/DynamiteModule$b$b;->a:I

    iget v15, v12, Lcom/google/android/gms/dynamite/DynamiteModule$b$b;->b:I

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v16

    add-int/lit8 v16, v16, 0x44

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v17
    :try_end_43
    .catchall {:try_start_22 .. :try_end_43} :catchall_329

    const-wide/16 v18, 0x0

    add-int v10, v16, v17

    :try_start_47
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11, v10}, Ljava/lang/StringBuilder;-><init>(I)V

    const-string v10, "Considering local module "

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v10, ":"

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v10, " and remote module "

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v10, ":"

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v13, v10}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget v10, v12, Lcom/google/android/gms/dynamite/DynamiteModule$b$b;->c:I

    if-eqz v10, :cond_80

    const/4 v11, -0x1

    if-ne v10, v11, :cond_89

    iget v10, v12, Lcom/google/android/gms/dynamite/DynamiteModule$b$b;->a:I

    if-eqz v10, :cond_80

    const/4 v10, -0x1

    goto :goto_89

    :cond_80
    move-wide/from16 v20, v8

    goto/16 :goto_2f3

    :catchall_84
    move-exception v0

    move-wide/from16 v20, v8

    goto/16 :goto_32e

    :cond_89
    :goto_89
    const/4 v13, 0x1

    if-ne v10, v13, :cond_90

    iget v14, v12, Lcom/google/android/gms/dynamite/DynamiteModule$b$b;->b:I

    if-eqz v14, :cond_80

    :cond_90
    if-ne v10, v11, :cond_ac

    invoke-static {v1, v3}, Lcom/google/android/gms/dynamite/DynamiteModule;->c(Landroid/content/Context;Ljava/lang/String;)Lcom/google/android/gms/dynamite/DynamiteModule;

    move-result-object v1
    :try_end_96
    .catchall {:try_start_47 .. :try_end_96} :catchall_84

    cmp-long v2, v8, v18

    if-nez v2, :cond_9e

    invoke-virtual {v6}, Ljava/lang/ThreadLocal;->remove()V

    goto :goto_a1

    :cond_9e
    invoke-virtual {v6, v7}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    :goto_a1
    iget-object v2, v5, La8/g;->a:Landroid/database/Cursor;

    if-eqz v2, :cond_a8

    invoke-interface {v2}, Landroid/database/Cursor;->close()V

    :cond_a8
    invoke-virtual {v0, v4}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    return-object v1

    :cond_ac
    if-ne v10, v13, :cond_2d8

    :try_start_ae
    iget v10, v12, Lcom/google/android/gms/dynamite/DynamiteModule$b$b;->b:I
    :try_end_b0
    .catch Lcom/google/android/gms/dynamite/DynamiteModule$a; {:try_start_ae .. :try_end_b0} :catch_27b
    .catchall {:try_start_ae .. :try_end_b0} :catchall_84

    :try_start_b0
    const-class v14, Lcom/google/android/gms/dynamite/DynamiteModule;

    monitor-enter v14
    :try_end_b3
    .catch Landroid/os/RemoteException; {:try_start_b0 .. :try_end_b3} :catch_16d
    .catch Lcom/google/android/gms/dynamite/DynamiteModule$a; {:try_start_b0 .. :try_end_b3} :catch_168
    .catchall {:try_start_b0 .. :try_end_b3} :catchall_164

    :try_start_b3
    sget-object v15, Lcom/google/android/gms/dynamite/DynamiteModule;->d:Ljava/lang/Boolean;

    monitor-exit v14
    :try_end_b6
    .catchall {:try_start_b3 .. :try_end_b6} :catchall_252

    if-eqz v15, :cond_248

    :try_start_b8
    invoke-virtual {v15}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v14

    if-eqz v14, :cond_18d

    const-string v14, "DynamiteModule"

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v16

    add-int/lit8 v13, v16, 0x33

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11, v13}, Ljava/lang/StringBuilder;-><init>(I)V

    const-string v13, "Selected remote version of "

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v13, ", version >= "

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v14, v11}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const-class v11, Lcom/google/android/gms/dynamite/DynamiteModule;

    monitor-enter v11
    :try_end_e5
    .catch Landroid/os/RemoteException; {:try_start_b8 .. :try_end_e5} :catch_16d
    .catch Lcom/google/android/gms/dynamite/DynamiteModule$a; {:try_start_b8 .. :try_end_e5} :catch_168
    .catchall {:try_start_b8 .. :try_end_e5} :catchall_164

    :try_start_e5
    sget-object v13, Lcom/google/android/gms/dynamite/DynamiteModule;->l:La8/i;

    monitor-exit v11
    :try_end_e8
    .catchall {:try_start_e5 .. :try_end_e8} :catchall_186

    if-eqz v13, :cond_17c

    :try_start_ea
    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, La8/g;

    if-eqz v11, :cond_172

    iget-object v14, v11, La8/g;->a:Landroid/database/Cursor;

    if-eqz v14, :cond_172

    invoke-virtual {v1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v14

    iget-object v11, v11, La8/g;->a:Landroid/database/Cursor;

    new-instance v15, Lz7/b;
    :try_end_fe
    .catch Landroid/os/RemoteException; {:try_start_ea .. :try_end_fe} :catch_16d
    .catch Lcom/google/android/gms/dynamite/DynamiteModule$a; {:try_start_ea .. :try_end_fe} :catch_168
    .catchall {:try_start_ea .. :try_end_fe} :catchall_164

    move-wide/from16 v20, v8

    const/4 v8, 0x0

    :try_start_101
    invoke-direct {v15, v8}, Lz7/b;-><init>(Ljava/lang/Object;)V

    const-class v8, Lcom/google/android/gms/dynamite/DynamiteModule;

    monitor-enter v8
    :try_end_107
    .catch Landroid/os/RemoteException; {:try_start_101 .. :try_end_107} :catch_132
    .catch Lcom/google/android/gms/dynamite/DynamiteModule$a; {:try_start_101 .. :try_end_107} :catch_12f
    .catchall {:try_start_101 .. :try_end_107} :catchall_12b

    :try_start_107
    sget v9, Lcom/google/android/gms/dynamite/DynamiteModule;->g:I

    const/4 v15, 0x2

    if-lt v9, v15, :cond_10f

    const/16 v17, 0x1

    goto :goto_112

    :cond_10f
    const/4 v9, 0x0

    const/16 v17, 0x0

    :goto_112
    monitor-exit v8
    :try_end_113
    .catchall {:try_start_107 .. :try_end_113} :catchall_161

    if-eqz v17, :cond_135

    :try_start_115
    const-string v8, "DynamiteModule"

    const-string v9, "Dynamite loader version >= 2, using loadModule2NoCrashUtils"

    invoke-static {v8, v9}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v8, Lz7/b;

    invoke-direct {v8, v14}, Lz7/b;-><init>(Ljava/lang/Object;)V

    new-instance v9, Lz7/b;

    invoke-direct {v9, v11}, Lz7/b;-><init>(Ljava/lang/Object;)V

    invoke-virtual {v13, v8, v3, v10, v9}, La8/i;->u1(Lz7/b;Ljava/lang/String;ILz7/b;)Lz7/a;

    move-result-object v8

    goto :goto_14a

    :catchall_12b
    move-exception v0

    :goto_12c
    move-object v6, v0

    goto/16 :goto_259

    :catch_12f
    move-exception v0

    goto/16 :goto_272

    :catch_132
    move-exception v0

    goto/16 :goto_273

    :cond_135
    const-string v8, "DynamiteModule"

    const-string v9, "Dynamite loader version < 2, falling back to loadModule2"

    invoke-static {v8, v9}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v8, Lz7/b;

    invoke-direct {v8, v14}, Lz7/b;-><init>(Ljava/lang/Object;)V

    new-instance v9, Lz7/b;

    invoke-direct {v9, v11}, Lz7/b;-><init>(Ljava/lang/Object;)V

    invoke-virtual {v13, v8, v3, v10, v9}, La8/i;->t1(Lz7/b;Ljava/lang/String;ILz7/b;)Lz7/a;

    move-result-object v8

    :goto_14a
    invoke-static {v8}, Lz7/b;->t1(Lz7/a;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroid/content/Context;

    if-eqz v8, :cond_159

    new-instance v9, Lcom/google/android/gms/dynamite/DynamiteModule;

    invoke-direct {v9, v8}, Lcom/google/android/gms/dynamite/DynamiteModule;-><init>(Landroid/content/Context;)V

    goto/16 :goto_222

    :cond_159
    new-instance v0, Lcom/google/android/gms/dynamite/DynamiteModule$a;

    const-string v6, "Failed to get module context"

    invoke-direct {v0, v6}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_161
    .catch Landroid/os/RemoteException; {:try_start_115 .. :try_end_161} :catch_132
    .catch Lcom/google/android/gms/dynamite/DynamiteModule$a; {:try_start_115 .. :try_end_161} :catch_12f
    .catchall {:try_start_115 .. :try_end_161} :catchall_12b

    :catchall_161
    move-exception v0

    :try_start_162
    monitor-exit v8
    :try_end_163
    .catchall {:try_start_162 .. :try_end_163} :catchall_161

    :try_start_163
    throw v0

    :catchall_164
    move-exception v0

    move-wide/from16 v20, v8

    goto :goto_12c

    :catch_168
    move-exception v0

    move-wide/from16 v20, v8

    goto/16 :goto_272

    :catch_16d
    move-exception v0

    move-wide/from16 v20, v8

    goto/16 :goto_273

    :cond_172
    move-wide/from16 v20, v8

    new-instance v0, Lcom/google/android/gms/dynamite/DynamiteModule$a;

    const-string v6, "No result cursor"

    invoke-direct {v0, v6}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_17c
    move-wide/from16 v20, v8

    new-instance v0, Lcom/google/android/gms/dynamite/DynamiteModule$a;

    const-string v6, "DynamiteLoaderV2 was not cached."

    invoke-direct {v0, v6}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_186
    .catch Landroid/os/RemoteException; {:try_start_163 .. :try_end_186} :catch_132
    .catch Lcom/google/android/gms/dynamite/DynamiteModule$a; {:try_start_163 .. :try_end_186} :catch_12f
    .catchall {:try_start_163 .. :try_end_186} :catchall_12b

    :catchall_186
    move-exception v0

    move-wide/from16 v20, v8

    :goto_189
    :try_start_189
    monitor-exit v11
    :try_end_18a
    .catchall {:try_start_189 .. :try_end_18a} :catchall_18b

    :try_start_18a
    throw v0

    :catchall_18b
    move-exception v0

    goto :goto_189

    :cond_18d
    move-wide/from16 v20, v8

    const-string v8, "DynamiteModule"

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v9

    add-int/lit8 v9, v9, 0x33

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11, v9}, Ljava/lang/StringBuilder;-><init>(I)V

    const-string v9, "Selected remote version of "

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v9, ", version >= "

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v8, v9}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {v1}, Lcom/google/android/gms/dynamite/DynamiteModule;->e(Landroid/content/Context;)La8/h;

    move-result-object v8

    if-eqz v8, :cond_240

    invoke-virtual {v8}, Lg8/a;->e1()Landroid/os/Parcel;

    move-result-object v9

    const/4 v11, 0x6

    invoke-virtual {v8, v9, v11}, Lg8/a;->U0(Landroid/os/Parcel;I)Landroid/os/Parcel;

    move-result-object v9

    invoke-virtual {v9}, Landroid/os/Parcel;->readInt()I

    move-result v11

    invoke-virtual {v9}, Landroid/os/Parcel;->recycle()V

    const/4 v9, 0x3

    if-lt v11, v9, :cond_1ed

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, La8/g;

    if-eqz v9, :cond_1e5

    new-instance v11, Lz7/b;

    invoke-direct {v11, v1}, Lz7/b;-><init>(Ljava/lang/Object;)V

    iget-object v9, v9, La8/g;->a:Landroid/database/Cursor;

    new-instance v13, Lz7/b;

    invoke-direct {v13, v9}, Lz7/b;-><init>(Ljava/lang/Object;)V

    invoke-virtual {v8, v11, v3, v10, v13}, La8/h;->u1(Lz7/b;Ljava/lang/String;ILz7/b;)Lz7/a;

    move-result-object v8

    goto :goto_211

    :cond_1e5
    new-instance v0, Lcom/google/android/gms/dynamite/DynamiteModule$a;

    const-string v6, "No cached result cursor holder"

    invoke-direct {v0, v6}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1ed
    const/4 v15, 0x2

    if-ne v11, v15, :cond_201

    const-string v9, "DynamiteModule"

    const-string v11, "IDynamite loader version = 2"

    invoke-static {v9, v11}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v9, Lz7/b;

    invoke-direct {v9, v1}, Lz7/b;-><init>(Ljava/lang/Object;)V

    invoke-virtual {v8, v9, v3, v10}, La8/h;->v1(Lz7/b;Ljava/lang/String;I)Lz7/a;

    move-result-object v8

    goto :goto_211

    :cond_201
    const-string v9, "DynamiteModule"

    const-string v11, "Dynamite loader version < 2, falling back to createModuleContext"

    invoke-static {v9, v11}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v9, Lz7/b;

    invoke-direct {v9, v1}, Lz7/b;-><init>(Ljava/lang/Object;)V

    invoke-virtual {v8, v9, v3, v10}, La8/h;->t1(Lz7/b;Ljava/lang/String;I)Lz7/a;

    move-result-object v8

    :goto_211
    invoke-static {v8}, Lz7/b;->t1(Lz7/a;)Ljava/lang/Object;

    move-result-object v9

    if-eqz v9, :cond_238

    new-instance v9, Lcom/google/android/gms/dynamite/DynamiteModule;

    invoke-static {v8}, Lz7/b;->t1(Lz7/a;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroid/content/Context;

    invoke-direct {v9, v8}, Lcom/google/android/gms/dynamite/DynamiteModule;-><init>(Landroid/content/Context;)V
    :try_end_222
    .catch Landroid/os/RemoteException; {:try_start_18a .. :try_end_222} :catch_132
    .catch Lcom/google/android/gms/dynamite/DynamiteModule$a; {:try_start_18a .. :try_end_222} :catch_12f
    .catchall {:try_start_18a .. :try_end_222} :catchall_12b

    :goto_222
    cmp-long v1, v20, v18

    if-nez v1, :cond_22a

    invoke-virtual {v6}, Ljava/lang/ThreadLocal;->remove()V

    goto :goto_22d

    :cond_22a
    invoke-virtual {v6, v7}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    :goto_22d
    iget-object v1, v5, La8/g;->a:Landroid/database/Cursor;

    if-eqz v1, :cond_234

    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    :cond_234
    invoke-virtual {v0, v4}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    return-object v9

    :cond_238
    :try_start_238
    new-instance v0, Lcom/google/android/gms/dynamite/DynamiteModule$a;

    const-string v6, "Failed to load remote module."

    invoke-direct {v0, v6}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_240
    new-instance v0, Lcom/google/android/gms/dynamite/DynamiteModule$a;

    const-string v6, "Failed to create IDynamiteLoader."

    invoke-direct {v0, v6}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_248
    move-wide/from16 v20, v8

    new-instance v0, Lcom/google/android/gms/dynamite/DynamiteModule$a;

    const-string v6, "Failed to determine which loading route to use."

    invoke-direct {v0, v6}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_252
    .catch Landroid/os/RemoteException; {:try_start_238 .. :try_end_252} :catch_132
    .catch Lcom/google/android/gms/dynamite/DynamiteModule$a; {:try_start_238 .. :try_end_252} :catch_12f
    .catchall {:try_start_238 .. :try_end_252} :catchall_12b

    :catchall_252
    move-exception v0

    move-wide/from16 v20, v8

    :goto_255
    :try_start_255
    monitor-exit v14
    :try_end_256
    .catchall {:try_start_255 .. :try_end_256} :catchall_257

    :try_start_256
    throw v0
    :try_end_257
    .catch Landroid/os/RemoteException; {:try_start_256 .. :try_end_257} :catch_132
    .catch Lcom/google/android/gms/dynamite/DynamiteModule$a; {:try_start_256 .. :try_end_257} :catch_12f
    .catchall {:try_start_256 .. :try_end_257} :catchall_12b

    :catchall_257
    move-exception v0

    goto :goto_255

    :goto_259
    :try_start_259
    invoke-static {v1}, Lt7/g;->f(Ljava/lang/Object;)V
    :try_end_25c
    .catch Ljava/lang/Exception; {:try_start_259 .. :try_end_25c} :catch_25d
    .catchall {:try_start_259 .. :try_end_25c} :catchall_26d

    goto :goto_265

    :catch_25d
    move-exception v0

    :try_start_25e
    const-string v8, "CrashUtils"

    const-string v9, "Error adding exception to DropBox!"

    invoke-static {v8, v9, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_265
    new-instance v0, Lcom/google/android/gms/dynamite/DynamiteModule$a;

    const-string v8, "Failed to load remote module."

    invoke-direct {v0, v8, v6}, Ljava/lang/Exception;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0

    :catchall_26d
    move-exception v0

    goto/16 :goto_32e

    :catch_270
    move-exception v0

    goto :goto_27e

    :goto_272
    throw v0

    :goto_273
    new-instance v6, Lcom/google/android/gms/dynamite/DynamiteModule$a;

    const-string v8, "Failed to load remote module."

    invoke-direct {v6, v8, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v6
    :try_end_27b
    .catch Lcom/google/android/gms/dynamite/DynamiteModule$a; {:try_start_25e .. :try_end_27b} :catch_270
    .catchall {:try_start_25e .. :try_end_27b} :catchall_26d

    :catch_27b
    move-exception v0

    move-wide/from16 v20, v8

    :goto_27e
    :try_start_27e
    const-string v6, "DynamiteModule"

    const-string v8, "Failed to load remote module: "

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v9

    invoke-static {v9}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v10

    if-eqz v10, :cond_295

    invoke-virtual {v8, v9}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    goto :goto_29b

    :cond_295
    new-instance v9, Ljava/lang/String;

    invoke-direct {v9, v8}, Ljava/lang/String;-><init>(Ljava/lang/String;)V

    move-object v8, v9

    :goto_29b
    invoke-static {v6, v8}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    iget v6, v12, Lcom/google/android/gms/dynamite/DynamiteModule$b$b;->a:I

    if-eqz v6, :cond_2d0

    new-instance v8, Lcom/google/android/gms/dynamite/d;

    invoke-direct {v8, v6}, Lcom/google/android/gms/dynamite/d;-><init>(I)V

    invoke-interface {v2, v1, v3, v8}, Lcom/google/android/gms/dynamite/DynamiteModule$b;->a(Landroid/content/Context;Ljava/lang/String;Lcom/google/android/gms/dynamite/DynamiteModule$b$a;)Lcom/google/android/gms/dynamite/DynamiteModule$b$b;

    move-result-object v2

    iget v2, v2, Lcom/google/android/gms/dynamite/DynamiteModule$b$b;->c:I

    const/4 v6, -0x1

    if-ne v2, v6, :cond_2d0

    invoke-static {v1, v3}, Lcom/google/android/gms/dynamite/DynamiteModule;->c(Landroid/content/Context;Ljava/lang/String;)Lcom/google/android/gms/dynamite/DynamiteModule;

    move-result-object v0
    :try_end_2b4
    .catchall {:try_start_27e .. :try_end_2b4} :catchall_26d

    cmp-long v1, v20, v18

    if-nez v1, :cond_2be

    sget-object v1, Lcom/google/android/gms/dynamite/DynamiteModule;->i:La8/f;

    invoke-virtual {v1}, Ljava/lang/ThreadLocal;->remove()V

    goto :goto_2c3

    :cond_2be
    sget-object v1, Lcom/google/android/gms/dynamite/DynamiteModule;->i:La8/f;

    invoke-virtual {v1, v7}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    :goto_2c3
    iget-object v1, v5, La8/g;->a:Landroid/database/Cursor;

    if-eqz v1, :cond_2ca

    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    :cond_2ca
    sget-object v1, Lcom/google/android/gms/dynamite/DynamiteModule;->h:Ljava/lang/ThreadLocal;

    invoke-virtual {v1, v4}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    return-object v0

    :cond_2d0
    :try_start_2d0
    new-instance v1, Lcom/google/android/gms/dynamite/DynamiteModule$a;

    const-string v2, "Remote load failed. No local fallback found."

    invoke-direct {v1, v2, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1

    :cond_2d8
    move-wide/from16 v20, v8

    new-instance v0, Lcom/google/android/gms/dynamite/DynamiteModule$a;

    new-instance v1, Ljava/lang/StringBuilder;

    const/16 v2, 0x2f

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(I)V

    const-string v2, "VersionPolicy returned invalid code:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0

    :goto_2f3
    new-instance v0, Lcom/google/android/gms/dynamite/DynamiteModule$a;

    iget v1, v12, Lcom/google/android/gms/dynamite/DynamiteModule$b$b;->a:I

    iget v2, v12, Lcom/google/android/gms/dynamite/DynamiteModule$b$b;->b:I

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v6

    add-int/lit8 v6, v6, 0x5c

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8, v6}, Ljava/lang/StringBuilder;-><init>(I)V

    const-string v6, "No acceptable module "

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " found. Local version is "

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " and remote version is "

    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "."

    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_329
    .catchall {:try_start_2d0 .. :try_end_329} :catchall_26d

    :catchall_329
    move-exception v0

    move-wide/from16 v20, v8

    const-wide/16 v18, 0x0

    :goto_32e
    cmp-long v1, v20, v18

    if-nez v1, :cond_338

    sget-object v1, Lcom/google/android/gms/dynamite/DynamiteModule;->i:La8/f;

    invoke-virtual {v1}, Ljava/lang/ThreadLocal;->remove()V

    goto :goto_33d

    :cond_338
    sget-object v1, Lcom/google/android/gms/dynamite/DynamiteModule;->i:La8/f;

    invoke-virtual {v1, v7}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    :goto_33d
    iget-object v1, v5, La8/g;->a:Landroid/database/Cursor;

    if-eqz v1, :cond_344

    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    :cond_344
    sget-object v1, Lcom/google/android/gms/dynamite/DynamiteModule;->h:Ljava/lang/ThreadLocal;

    invoke-virtual {v1, v4}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    throw v0
.end method

.method public static b(Landroid/content/Context;Ljava/lang/String;Z)I
    .registers 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/android/gms/dynamite/DynamiteModule$a;
        }
    .end annotation

    const/4 v1, 0x0

    :try_start_1
    sget-object v0, Lcom/google/android/gms/dynamite/DynamiteModule;->i:La8/f;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v4

    const-string p0, "api_force_staging"

    const-string v0, "api"

    const/4 v10, 0x1

    if-eq v10, p2, :cond_19

    move-object p0, v0

    :cond_19
    new-instance p2, Landroid/net/Uri$Builder;

    invoke-direct {p2}, Landroid/net/Uri$Builder;-><init>()V

    const-string v0, "content"

    invoke-virtual {p2, v0}, Landroid/net/Uri$Builder;->scheme(Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object p2

    const-string v0, "com.google.android.gms.chimera"

    invoke-virtual {p2, v0}, Landroid/net/Uri$Builder;->authority(Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object p2

    invoke-virtual {p2, p0}, Landroid/net/Uri$Builder;->path(Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/net/Uri$Builder;->appendPath(Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object p0

    const-string p1, "requestStartTime"

    invoke-static {v2, v3}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object p0

    invoke-virtual {p0}, Landroid/net/Uri$Builder;->build()Landroid/net/Uri;

    move-result-object v5

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-virtual/range {v4 .. v9}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p0
    :try_end_48
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_48} :catch_bd
    .catchall {:try_start_1 .. :try_end_48} :catchall_ba

    if-eqz p0, :cond_c0

    :try_start_4a
    invoke-interface {p0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result p1

    if-eqz p1, :cond_c0

    const/4 p1, 0x0

    invoke-interface {p0, p1}, Landroid/database/Cursor;->getInt(I)I

    move-result p2

    if-lez p2, :cond_a9

    const-class v2, Lcom/google/android/gms/dynamite/DynamiteModule;

    monitor-enter v2
    :try_end_5a
    .catch Ljava/lang/Exception; {:try_start_4a .. :try_end_5a} :catch_a6
    .catchall {:try_start_4a .. :try_end_5a} :catchall_a3

    const/4 v0, 0x2

    :try_start_5b
    invoke-interface {p0, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/google/android/gms/dynamite/DynamiteModule;->e:Ljava/lang/String;

    const-string v0, "loaderVersion"

    invoke-interface {p0, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v0

    if-ltz v0, :cond_73

    invoke-interface {p0, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v0

    sput v0, Lcom/google/android/gms/dynamite/DynamiteModule;->g:I

    goto :goto_73

    :catchall_70
    move-exception v0

    move-object p1, v0

    goto :goto_a1

    :cond_73
    :goto_73
    const-string v0, "disableStandaloneDynamiteLoader"

    invoke-interface {p0, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v0

    if-ltz v0, :cond_87

    invoke-interface {p0, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v0

    if-eqz v0, :cond_83

    const/4 v0, 0x1

    goto :goto_84

    :cond_83
    const/4 v0, 0x0

    :goto_84
    sput-boolean v0, Lcom/google/android/gms/dynamite/DynamiteModule;->f:Z

    goto :goto_88

    :cond_87
    const/4 v0, 0x0

    :goto_88
    monitor-exit v2
    :try_end_89
    .catchall {:try_start_5b .. :try_end_89} :catchall_70

    :try_start_89
    sget-object v2, Lcom/google/android/gms/dynamite/DynamiteModule;->h:Ljava/lang/ThreadLocal;

    invoke-virtual {v2}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, La8/g;

    if-eqz v2, :cond_9a

    iget-object v3, v2, La8/g;->a:Landroid/database/Cursor;

    if-nez v3, :cond_9a

    iput-object p0, v2, La8/g;->a:Landroid/database/Cursor;
    :try_end_99
    .catch Ljava/lang/Exception; {:try_start_89 .. :try_end_99} :catch_a6
    .catchall {:try_start_89 .. :try_end_99} :catchall_a3

    goto :goto_9b

    :cond_9a
    const/4 v10, 0x0

    :goto_9b
    if-eqz v10, :cond_9f

    :goto_9d
    move p1, v0

    goto :goto_aa

    :cond_9f
    move-object v1, p0

    goto :goto_9d

    :goto_a1
    :try_start_a1
    monitor-exit v2
    :try_end_a2
    .catchall {:try_start_a1 .. :try_end_a2} :catchall_70

    :try_start_a2
    throw p1
    :try_end_a3
    .catch Ljava/lang/Exception; {:try_start_a2 .. :try_end_a3} :catch_a6
    .catchall {:try_start_a2 .. :try_end_a3} :catchall_a3

    :catchall_a3
    move-exception v0

    move-object p1, v0

    goto :goto_cf

    :catch_a6
    move-exception v0

    move-object p1, v0

    goto :goto_d2

    :cond_a9
    move-object v1, p0

    :goto_aa
    if-nez p1, :cond_b2

    if-eqz v1, :cond_b1

    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    :cond_b1
    return p2

    :cond_b2
    :try_start_b2
    new-instance p0, Lcom/google/android/gms/dynamite/DynamiteModule$a;

    const-string p1, "forcing fallback to container DynamiteLoader impl"

    invoke-direct {p0, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_ba
    .catch Ljava/lang/Exception; {:try_start_b2 .. :try_end_ba} :catch_bd
    .catchall {:try_start_b2 .. :try_end_ba} :catchall_ba

    :catchall_ba
    move-exception v0

    move-object p0, v0

    goto :goto_e2

    :catch_bd
    move-exception v0

    move-object p0, v0

    goto :goto_d4

    :cond_c0
    :try_start_c0
    const-string p1, "DynamiteModule"

    const-string p2, "Failed to retrieve remote module version."

    invoke-static {p1, p2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    new-instance p1, Lcom/google/android/gms/dynamite/DynamiteModule$a;

    const-string p2, "Failed to connect to dynamite module ContentResolver."

    invoke-direct {p1, p2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_cf
    .catch Ljava/lang/Exception; {:try_start_c0 .. :try_end_cf} :catch_a6
    .catchall {:try_start_c0 .. :try_end_cf} :catchall_a3

    :goto_cf
    move-object v1, p0

    move-object p0, p1

    goto :goto_e2

    :goto_d2
    move-object v1, p0

    move-object p0, p1

    :goto_d4
    :try_start_d4
    nop

    instance-of p1, p0, Lcom/google/android/gms/dynamite/DynamiteModule$a;

    if-eqz p1, :cond_da

    throw p0

    :cond_da
    new-instance p1, Lcom/google/android/gms/dynamite/DynamiteModule$a;

    const-string p2, "V2 version check failed"

    invoke-direct {p1, p2, p0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p1
    :try_end_e2
    .catchall {:try_start_d4 .. :try_end_e2} :catchall_ba

    :goto_e2
    if-eqz v1, :cond_e7

    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    :cond_e7
    throw p0
.end method

.method public static c(Landroid/content/Context;Ljava/lang/String;)Lcom/google/android/gms/dynamite/DynamiteModule;
    .registers 4

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const-string v1, "Selected local version of "

    if-eqz v0, :cond_d

    invoke-virtual {v1, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    goto :goto_12

    :cond_d
    new-instance p1, Ljava/lang/String;

    invoke-direct {p1, v1}, Ljava/lang/String;-><init>(Ljava/lang/String;)V

    :goto_12
    const-string v0, "DynamiteModule"

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    new-instance p1, Lcom/google/android/gms/dynamite/DynamiteModule;

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    invoke-direct {p1, p0}, Lcom/google/android/gms/dynamite/DynamiteModule;-><init>(Landroid/content/Context;)V

    return-object p1
.end method

.method public static d(Ljava/lang/ClassLoader;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/android/gms/dynamite/DynamiteModule$a;
        }
    .end annotation

    .annotation build Ljavax/annotation/concurrent/GuardedBy;
        value = "DynamiteModule.class"
    .end annotation

    const-string v0, "com.google.android.gms.dynamite.IDynamiteLoaderV2"

    :try_start_2
    const-string v1, "com.google.android.gms.dynamiteloader.DynamiteLoaderV2"

    invoke-virtual {p0, v1}, Ljava/lang/ClassLoader;->loadClass(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p0

    const/4 v1, 0x0

    invoke-virtual {p0, v1}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/os/IBinder;

    if-nez p0, :cond_16

    goto :goto_26

    :cond_16
    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v1

    instance-of v2, v1, La8/i;

    if-eqz v2, :cond_21

    check-cast v1, La8/i;

    goto :goto_26

    :cond_21
    new-instance v1, La8/i;

    invoke-direct {v1, p0, v0}, Lg8/a;-><init>(Landroid/os/IBinder;Ljava/lang/String;)V

    :goto_26
    sput-object v1, Lcom/google/android/gms/dynamite/DynamiteModule;->l:La8/i;
    :try_end_28
    .catch Ljava/lang/ClassNotFoundException; {:try_start_2 .. :try_end_28} :catch_29
    .catch Ljava/lang/IllegalAccessException; {:try_start_2 .. :try_end_28} :catch_29
    .catch Ljava/lang/InstantiationException; {:try_start_2 .. :try_end_28} :catch_29
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_2 .. :try_end_28} :catch_29
    .catch Ljava/lang/NoSuchMethodException; {:try_start_2 .. :try_end_28} :catch_29

    return-void

    :catch_29
    move-exception p0

    new-instance v0, Lcom/google/android/gms/dynamite/DynamiteModule$a;

    const-string v1, "Failed to instantiate dynamite loader"

    invoke-direct {v0, v1, p0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0
.end method

.method public static e(Landroid/content/Context;)La8/h;
    .registers 6

    const-class v0, Lcom/google/android/gms/dynamite/DynamiteModule;

    monitor-enter v0

    :try_start_3
    sget-object v1, Lcom/google/android/gms/dynamite/DynamiteModule;->k:La8/h;

    if-eqz v1, :cond_b

    monitor-exit v0
    :try_end_8
    .catchall {:try_start_3 .. :try_end_8} :catchall_9

    return-object v1

    :catchall_9
    move-exception p0

    goto :goto_64

    :cond_b
    const/4 v1, 0x0

    :try_start_c
    const-string v2, "com.google.android.gms"

    const/4 v3, 0x3

    invoke-virtual {p0, v2, v3}, Landroid/content/Context;->createPackageContext(Ljava/lang/String;I)Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Context;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object p0

    const-string v2, "com.google.android.gms.chimera.container.DynamiteLoaderImpl"

    invoke-virtual {p0, v2}, Ljava/lang/ClassLoader;->loadClass(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->newInstance()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/os/IBinder;

    if-nez p0, :cond_27

    move-object v2, v1

    goto :goto_3d

    :cond_27
    const-string v2, "com.google.android.gms.dynamite.IDynamiteLoader"

    invoke-interface {p0, v2}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v2

    instance-of v3, v2, La8/h;

    if-eqz v3, :cond_36

    check-cast v2, La8/h;

    goto :goto_3d

    :catch_34
    move-exception p0

    goto :goto_43

    :cond_36
    new-instance v2, La8/h;

    const-string v3, "com.google.android.gms.dynamite.IDynamiteLoader"

    invoke-direct {v2, p0, v3}, Lg8/a;-><init>(Landroid/os/IBinder;Ljava/lang/String;)V

    :goto_3d
    if-eqz v2, :cond_62

    sput-object v2, Lcom/google/android/gms/dynamite/DynamiteModule;->k:La8/h;
    :try_end_41
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_41} :catch_34
    .catchall {:try_start_c .. :try_end_41} :catchall_9

    :try_start_41
    monitor-exit v0

    return-object v2

    :goto_43
    const-string v2, "DynamiteModule"

    const-string v3, "Failed to load IDynamiteLoader from GmsCore: "

    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v4

    if-eqz v4, :cond_5a

    invoke-virtual {v3, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto :goto_5f

    :cond_5a
    new-instance p0, Ljava/lang/String;

    invoke-direct {p0, v3}, Ljava/lang/String;-><init>(Ljava/lang/String;)V

    :goto_5f
    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_62
    monitor-exit v0

    return-object v1

    :goto_64
    monitor-exit v0
    :try_end_65
    .catchall {:try_start_41 .. :try_end_65} :catchall_9

    throw p0
.end method

###### Class com.google.android.gms.dynamite.DynamiteModule.DynamiteLoaderClassLoader (com.google.android.gms.dynamite.DynamiteModule$DynamiteLoaderClassLoader)
.class public Lcom/google/android/gms/dynamite/DynamiteModule$DynamiteLoaderClassLoader;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/android/gms/dynamite/DynamiteModule;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "DynamiteLoaderClassLoader"
.end annotation


# static fields
.field public static sClassLoader:Ljava/lang/ClassLoader;
    .annotation build Ljavax/annotation/concurrent/GuardedBy;
        value = "DynamiteLoaderClassLoader.class"
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

###### Class com.google.android.gms.dynamite.DynamiteModule.a (com.google.android.gms.dynamite.DynamiteModule$a)
.class public final Lcom/google/android/gms/dynamite/DynamiteModule$a;
.super Ljava/lang/Exception;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation

###### Class com.google.android.gms.dynamite.DynamiteModule.b (com.google.android.gms.dynamite.DynamiteModule$b)
.class public interface abstract Lcom/google/android/gms/dynamite/DynamiteModule$b;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "b"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/google/android/gms/dynamite/DynamiteModule$b$b;,
        Lcom/google/android/gms/dynamite/DynamiteModule$b$a;
    }
.end annotation


# virtual methods
.method public abstract a(Landroid/content/Context;Ljava/lang/String;Lcom/google/android/gms/dynamite/DynamiteModule$b$a;)Lcom/google/android/gms/dynamite/DynamiteModule$b$b;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/android/gms/dynamite/DynamiteModule$a;
        }
    .end annotation
.end method

###### Class com.google.android.gms.dynamite.DynamiteModule.b.a (com.google.android.gms.dynamite.DynamiteModule$b$a)
.class public interface abstract Lcom/google/android/gms/dynamite/DynamiteModule$b$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "a"
.end annotation


# virtual methods
.method public abstract a(Landroid/content/Context;Ljava/lang/String;Z)I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/android/gms/dynamite/DynamiteModule$a;
        }
    .end annotation
.end method

.method public abstract b(Landroid/content/Context;Ljava/lang/String;)I
.end method

###### Class com.google.android.gms.dynamite.DynamiteModule.b.C0091b (com.google.android.gms.dynamite.DynamiteModule$b$b)
.class public final Lcom/google/android/gms/dynamite/DynamiteModule$b$b;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "b"
.end annotation


# instance fields
.field public a:I

.field public b:I

.field public c:I


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Lcom/google/android/gms/dynamite/DynamiteModule$b$b;->a:I

    iput v0, p0, Lcom/google/android/gms/dynamite/DynamiteModule$b$b;->b:I

    iput v0, p0, Lcom/google/android/gms/dynamite/DynamiteModule$b$b;->c:I

    return-void
.end method
