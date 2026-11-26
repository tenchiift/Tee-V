###### Class i7.r (i7.r)
.class public final synthetic Li7/r;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/google/android/gms/common/api/internal/l;
.implements Lz3/b$a;
.implements Ly3/g$a;
.implements Lokhttp3/Callback;


# instance fields
.field public final a:Ljava/lang/Object;

.field public final b:Ljava/lang/Object;

.field public final c:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 4

    iput-object p1, p0, Li7/r;->a:Ljava/lang/Object;

    iput-object p2, p0, Li7/r;->b:Ljava/lang/Object;

    iput-object p3, p0, Li7/r;->c:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public accept(Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 8

    iget-object v0, p0, Li7/r;->a:Ljava/lang/Object;

    check-cast v0, Li7/c0;

    iget-object v1, p0, Li7/r;->b:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    iget-object v2, p0, Li7/r;->c:Ljava/lang/Object;

    check-cast v2, Li7/a$d;

    check-cast p1, Lo7/h0;

    check-cast p2, Lcom/google/android/gms/tasks/TaskCompletionSource;

    iget v0, v0, Li7/c0;->E:I

    const/4 v3, 0x1

    if-eq v0, v3, :cond_16

    goto :goto_17

    :cond_16
    const/4 v3, 0x0

    :goto_17
    const-string v0, "Not active connection"

    invoke-static {v0, v3}, Lt7/g;->h(Ljava/lang/String;Z)V

    invoke-virtual {p1}, Lt7/a;->v()Landroid/os/IInterface;

    move-result-object v0

    check-cast v0, Lo7/e;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/cast/a;->U0()Landroid/os/Parcel;

    move-result-object v3

    invoke-virtual {v3, v1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    const/16 v4, 0xc

    invoke-virtual {v0, v3, v4}, Lcom/google/android/gms/internal/cast/a;->u1(Landroid/os/Parcel;I)V

    if-eqz v2, :cond_42

    invoke-virtual {p1}, Lt7/a;->v()Landroid/os/IInterface;

    move-result-object p1

    check-cast p1, Lo7/e;

    invoke-virtual {p1}, Lcom/google/android/gms/internal/cast/a;->U0()Landroid/os/Parcel;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    const/16 v1, 0xb

    invoke-virtual {p1, v0, v1}, Lcom/google/android/gms/internal/cast/a;->u1(Landroid/os/Parcel;I)V

    :cond_42
    const/4 p1, 0x0

    invoke-virtual {p2, p1}, Lcom/google/android/gms/tasks/TaskCompletionSource;->setResult(Ljava/lang/Object;)V

    return-void
.end method

.method public apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 21

    move-object/from16 v1, p0

    iget-object v0, v1, Li7/r;->a:Ljava/lang/Object;

    check-cast v0, Ly3/g;

    iget-object v2, v1, Li7/r;->b:Ljava/lang/Object;

    check-cast v2, Ljava/util/ArrayList;

    iget-object v3, v1, Li7/r;->c:Ljava/lang/Object;

    check-cast v3, Ls3/c;

    move-object/from16 v4, p1

    check-cast v4, Landroid/database/Cursor;

    sget-object v5, Ly3/g;->e:Lp3/b;

    :goto_14
    invoke-interface {v4}, Landroid/database/Cursor;->moveToNext()Z

    move-result v5

    if-eqz v5, :cond_11c

    const/4 v5, 0x0

    invoke-interface {v4, v5}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v6

    const/4 v8, 0x7

    invoke-interface {v4, v8}, Landroid/database/Cursor;->getInt(I)I

    move-result v8

    const/4 v9, 0x1

    if-eqz v8, :cond_29

    const/4 v8, 0x1

    goto :goto_2a

    :cond_29
    const/4 v8, 0x0

    :goto_2a
    new-instance v10, Ls3/a$a;

    invoke-direct {v10}, Ljava/lang/Object;-><init>()V

    new-instance v11, Ljava/util/HashMap;

    invoke-direct {v11}, Ljava/util/HashMap;-><init>()V

    iput-object v11, v10, Ls3/a$a;->f:Ljava/util/HashMap;

    invoke-interface {v4, v9}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v9

    if-eqz v9, :cond_114

    iput-object v9, v10, Ls3/a$a;->a:Ljava/lang/String;

    const/4 v9, 0x2

    invoke-interface {v4, v9}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v11

    invoke-static {v11, v12}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    iput-object v9, v10, Ls3/a$a;->d:Ljava/lang/Long;

    const/4 v9, 0x3

    invoke-interface {v4, v9}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v11

    invoke-static {v11, v12}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    iput-object v9, v10, Ls3/a$a;->e:Ljava/lang/Long;

    const/4 v9, 0x4

    if-eqz v8, :cond_76

    new-instance v5, Ls3/e;

    invoke-interface {v4, v9}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v8

    if-nez v8, :cond_62

    sget-object v8, Ly3/g;->e:Lp3/b;

    goto :goto_68

    :cond_62
    new-instance v9, Lp3/b;

    invoke-direct {v9, v8}, Lp3/b;-><init>(Ljava/lang/String;)V

    move-object v8, v9

    :goto_68
    const/4 v9, 0x5

    invoke-interface {v4, v9}, Landroid/database/Cursor;->getBlob(I)[B

    move-result-object v9

    invoke-direct {v5, v8, v9}, Ls3/e;-><init>(Lp3/b;[B)V

    iput-object v5, v10, Ls3/a$a;->c:Ls3/e;

    move-object/from16 v16, v0

    goto/16 :goto_ec

    :cond_76
    new-instance v8, Ls3/e;

    invoke-interface {v4, v9}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v9

    if-nez v9, :cond_81

    sget-object v9, Ly3/g;->e:Lp3/b;

    goto :goto_87

    :cond_81
    new-instance v11, Lp3/b;

    invoke-direct {v11, v9}, Lp3/b;-><init>(Ljava/lang/String;)V

    move-object v9, v11

    :goto_87
    invoke-virtual {v0}, Ly3/g;->b()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v11

    const-string v12, "bytes"

    filled-new-array {v12}, [Ljava/lang/String;

    move-result-object v13

    invoke-static {v6, v7}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v12

    filled-new-array {v12}, [Ljava/lang/String;

    move-result-object v15

    const/16 v17, 0x0

    const-string v18, "sequence_num"

    const-string v12, "event_payloads"

    const-string v14, "event_id = ?"

    const/16 v16, 0x0

    invoke-virtual/range {v11 .. v18}, Landroid/database/sqlite/SQLiteDatabase;->query(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v11

    :try_start_a7
    move-object v12, v11

    check-cast v12, Landroid/database/Cursor;

    sget-object v13, Ly3/g;->e:Lp3/b;

    new-instance v13, Ljava/util/ArrayList;

    invoke-direct {v13}, Ljava/util/ArrayList;-><init>()V

    const/4 v14, 0x0

    :goto_b2
    invoke-interface {v12}, Landroid/database/Cursor;->moveToNext()Z

    move-result v15

    if-eqz v15, :cond_c2

    invoke-interface {v12, v5}, Landroid/database/Cursor;->getBlob(I)[B

    move-result-object v15

    invoke-virtual {v13, v15}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    array-length v15, v15

    add-int/2addr v14, v15

    goto :goto_b2

    :cond_c2
    new-array v12, v14, [B

    const/4 v14, 0x0

    const/4 v15, 0x0

    :goto_c6
    invoke-virtual {v13}, Ljava/util/ArrayList;->size()I

    move-result v5

    if-ge v14, v5, :cond_e2

    invoke-virtual {v13, v14}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [B

    move-object/from16 v16, v0

    array-length v0, v5

    const/4 v1, 0x0

    invoke-static {v5, v1, v12, v15, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    array-length v0, v5
    :try_end_da
    .catchall {:try_start_a7 .. :try_end_da} :catchall_10f

    add-int/2addr v15, v0

    add-int/lit8 v14, v14, 0x1

    move-object/from16 v1, p0

    move-object/from16 v0, v16

    goto :goto_c6

    :cond_e2
    move-object/from16 v16, v0

    invoke-interface {v11}, Landroid/database/Cursor;->close()V

    invoke-direct {v8, v9, v12}, Ls3/e;-><init>(Lp3/b;[B)V

    iput-object v8, v10, Ls3/a$a;->c:Ls3/e;

    :goto_ec
    const/4 v0, 0x6

    invoke-interface {v4, v0}, Landroid/database/Cursor;->isNull(I)Z

    move-result v1

    if-nez v1, :cond_fd

    invoke-interface {v4, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iput-object v0, v10, Ls3/a$a;->b:Ljava/lang/Integer;

    :cond_fd
    invoke-virtual {v10}, Ls3/a$a;->b()Ls3/a;

    move-result-object v0

    new-instance v1, Ly3/b;

    invoke-direct {v1, v6, v7, v3, v0}, Ly3/b;-><init>(JLs3/i;Ls3/f;)V

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move-object/from16 v1, p0

    move-object/from16 v0, v16

    goto/16 :goto_14

    :catchall_10f
    move-exception v0

    invoke-interface {v11}, Landroid/database/Cursor;->close()V

    throw v0

    :cond_114
    new-instance v0, Ljava/lang/NullPointerException;

    const-string v1, "Null transportName"

    invoke-direct {v0, v1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_11c
    const/4 v0, 0x0

    return-object v0
.end method

.method public execute()Ljava/lang/Object;
    .registers 5

    iget-object v0, p0, Li7/r;->a:Ljava/lang/Object;

    check-cast v0, Lw3/b;

    iget-object v1, p0, Li7/r;->b:Ljava/lang/Object;

    check-cast v1, Ls3/c;

    iget-object v2, p0, Li7/r;->c:Ljava/lang/Object;

    check-cast v2, Ls3/f;

    iget-object v3, v0, Lw3/b;->d:Ly3/c;

    invoke-interface {v3, v1, v2}, Ly3/c;->E(Ls3/c;Ls3/f;)Ly3/b;

    iget-object v0, v0, Lw3/b;->a:Lx3/m;

    const/4 v2, 0x1

    invoke-interface {v0, v1, v2}, Lx3/m;->a(Ls3/i;I)V

    const/4 v0, 0x0

    return-object v0
.end method

.method public onFailure(Lokhttp3/Call;Ljava/io/IOException;)V
    .registers 7

    sget-object p1, Lag/g0;->c:Lcc/n;

    iget-object p1, p0, Li7/r;->a:Ljava/lang/Object;

    check-cast p1, Lpc/p;

    iget-object v0, p0, Li7/r;->b:Ljava/lang/Object;

    check-cast v0, Lzf/e;

    const/4 v1, -0x1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Number;->longValue()J

    move-result-wide v1

    new-instance v3, Lzf/c;

    invoke-direct {v3, p1, v0, p2}, Lzf/c;-><init>(Lpc/p;Lzf/e;Ljava/io/IOException;)V

    const-wide/16 p1, 0x0

    cmp-long v0, v1, p1

    if-gtz v0, :cond_2a

    sget-object p1, Lag/g0;->c:Lcc/n;

    invoke-virtual {p1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/os/Handler;

    invoke-virtual {p1, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    :cond_2a
    sget-object p1, Lag/g0;->c:Lcc/n;

    invoke-virtual {p1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/os/Handler;

    invoke-virtual {p1, v3, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public onResponse(Lokhttp3/Call;Lokhttp3/Response;)V
    .registers 9

    invoke-virtual {p2}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object p1

    if-eqz p1, :cond_15

    invoke-virtual {p1}, Lokhttp3/ResponseBody;->string()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_15

    invoke-static {p1}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_13

    goto :goto_15

    :cond_13
    :goto_13
    move-object v3, p1

    goto :goto_18

    :cond_15
    :goto_15
    const-string p1, ""

    goto :goto_13

    :goto_18
    invoke-virtual {p2}, Lokhttp3/Response;->isSuccessful()Z

    move-result v1

    invoke-virtual {p2}, Lokhttp3/Response;->code()I

    move-result v5

    sget-object p1, Lag/g0;->c:Lcc/n;

    iget-object p1, p0, Li7/r;->c:Ljava/lang/Object;

    move-object v2, p1

    check-cast v2, Lpc/l;

    iget-object p1, p0, Li7/r;->a:Ljava/lang/Object;

    move-object v4, p1

    check-cast v4, Lpc/p;

    const/4 p1, -0x1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Number;->longValue()J

    move-result-wide p1

    new-instance v0, Lzf/d;

    invoke-direct/range {v0 .. v5}, Lzf/d;-><init>(ZLpc/l;Ljava/lang/String;Lpc/p;I)V

    const-wide/16 v1, 0x0

    cmp-long v3, p1, v1

    if-gtz v3, :cond_4c

    sget-object p1, Lag/g0;->c:Lcc/n;

    invoke-virtual {p1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/os/Handler;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    :cond_4c
    sget-object v1, Lag/g0;->c:Lcc/n;

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/Handler;

    invoke-virtual {v1, v0, p1, p2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
