###### Class qf.b (qf.b)
.class public final Lqf/b;
.super Ljava/lang/Object;


# instance fields
.field public final a:Landroid/content/Context;

.field public final b:Ljava/lang/Object;

.field public final c:Ltf/d;

.field public volatile d:Z

.field public final e:J

.field public f:Lze/h;

.field public g:J

.field public h:Lze/h;

.field public i:J

.field public j:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lqf/a;",
            ">;"
        }
    .end annotation
.end field

.field public volatile k:Lqf/a;

.field public volatile l:Lqf/a;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lqf/b;->a:Landroid/content/Context;

    new-instance p1, Ljava/lang/Object;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lqf/b;->b:Ljava/lang/Object;

    new-instance p1, Ltf/d;

    new-instance v0, Lqf/b$a;

    invoke-direct {v0, p0}, Lqf/b$a;-><init>(Lqf/b;)V

    invoke-direct {p1, v0}, Ltf/d;-><init>(Lpc/a;)V

    iput-object p1, p0, Lqf/b;->c:Ltf/d;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lqf/b;->e:J

    const-wide/high16 v0, -0x8000000000000000L

    iput-wide v0, p0, Lqf/b;->g:J

    iput-wide v0, p0, Lqf/b;->i:J

    sget-object p1, Ldc/u;->a:Ldc/u;

    iput-object p1, p0, Lqf/b;->j:Ljava/util/List;

    return-void
.end method

.method public static d(Lqf/b;ZI)V
    .registers 8

    sget-object v0, Lqf/a$a;->b:Lqf/a$a;

    and-int/lit8 v1, p2, 0x1

    const/4 v2, 0x0

    if-eqz v1, :cond_e

    iget-object v0, p0, Lqf/b;->k:Lqf/a;

    if-nez v0, :cond_c

    move-object v0, v2

    :cond_c
    iget-object v0, v0, Lqf/a;->f:Lqf/a$a;

    :cond_e
    and-int/lit8 v1, p2, 0x2

    if-eqz v1, :cond_19

    iget-object p1, p0, Lqf/b;->k:Lqf/a;

    if-nez p1, :cond_17

    move-object p1, v2

    :cond_17
    iget-boolean p1, p1, Lqf/a;->h:Z

    :cond_19
    and-int/lit8 p2, p2, 0x4

    if-eqz p2, :cond_25

    iget-object p2, p0, Lqf/b;->k:Lqf/a;

    if-nez p2, :cond_22

    move-object p2, v2

    :cond_22
    iget-object p2, p2, Lqf/a;->g:Lze/g;

    goto :goto_26

    :cond_25
    move-object p2, v2

    :goto_26
    iget-object v1, p0, Lqf/b;->b:Ljava/lang/Object;

    monitor-enter v1

    :try_start_29
    invoke-virtual {p0}, Lqf/b;->b()V

    iget-object v3, p0, Lqf/b;->k:Lqf/a;

    if-nez v3, :cond_31

    move-object v3, v2

    :cond_31
    const/16 v4, 0x1f

    invoke-static {v3, v0, p2, p1, v4}, Lqf/a;->a(Lqf/a;Lqf/a$a;Lze/g;ZI)Lqf/a;

    move-result-object p1

    iput-object p1, p0, Lqf/b;->k:Lqf/a;

    iget-object p1, p0, Lqf/b;->j:Ljava/util/List;

    const/4 p2, 0x1

    invoke-static {p2, p1}, Ldc/s;->X(ILjava/util/List;)Ljava/util/List;

    move-result-object p1

    check-cast p1, Ljava/util/Collection;

    iget-object p2, p0, Lqf/b;->k:Lqf/a;

    if-nez p2, :cond_47

    goto :goto_48

    :cond_47
    move-object v2, p2

    :goto_48
    invoke-static {p1, v2}, Ldc/s;->m0(Ljava/util/Collection;Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object p1

    iput-object p1, p0, Lqf/b;->j:Ljava/util/List;

    iget-object p2, p0, Lqf/b;->c:Ltf/d;

    invoke-static {p2, p1}, Lcd/f;->b(Ltf/d;Ljava/util/List;)V

    iget-object p0, p0, Lqf/b;->c:Ltf/d;

    invoke-virtual {p0}, Ltf/d;->b()V

    sget-object p0, Lcc/r;->a:Lcc/r;
    :try_end_5a
    .catchall {:try_start_29 .. :try_end_5a} :catchall_5c

    monitor-exit v1

    return-void

    :catchall_5c
    move-exception p0

    monitor-exit v1

    throw p0
.end method


# virtual methods
.method public final a()V
    .registers 6

    iget-object v0, p0, Lqf/b;->b:Ljava/lang/Object;

    monitor-enter v0

    :try_start_3
    invoke-virtual {p0}, Lqf/b;->b()V

    iget-wide v1, p0, Lqf/b;->e:J

    iput-wide v1, p0, Lqf/b;->i:J

    iget-object v1, p0, Lqf/b;->j:Ljava/util/List;

    invoke-static {v1}, Ldc/s;->i0(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    iput-object v1, p0, Lqf/b;->j:Ljava/util/List;

    iget-object v1, p0, Lqf/b;->c:Ltf/d;

    const-string v2, "session_state_upload_ts"

    iget-wide v3, p0, Lqf/b;->i:J

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-virtual {v1, v3, v2}, Ltf/d;->a(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v1, p0, Lqf/b;->c:Ltf/d;

    iget-object v2, p0, Lqf/b;->j:Ljava/util/List;

    invoke-static {v1, v2}, Lcd/f;->b(Ltf/d;Ljava/util/List;)V

    iget-object v1, p0, Lqf/b;->c:Ltf/d;

    invoke-virtual {v1}, Ltf/d;->b()V

    sget-object v1, Lcc/r;->a:Lcc/r;
    :try_end_31
    .catchall {:try_start_3 .. :try_end_31} :catchall_33

    monitor-exit v0

    return-void

    :catchall_33
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method public final b()V
    .registers 16

    iget-boolean v0, p0, Lqf/b;->d:Z

    if-nez v0, :cond_13a

    iget-object v1, p0, Lqf/b;->b:Ljava/lang/Object;

    monitor-enter v1

    :try_start_7
    iget-boolean v0, p0, Lqf/b;->d:Z

    if-nez v0, :cond_134

    iget-object v0, p0, Lqf/b;->c:Ltf/d;

    const-string v2, "session_start_ts"

    iget-object v0, v0, Ltf/d;->b:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map;

    invoke-interface {v0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Long;

    const-wide/high16 v2, -0x8000000000000000L

    if-eqz v0, :cond_2f

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v4

    goto :goto_30

    :catchall_2c
    move-exception v0

    goto/16 :goto_138

    :cond_2f
    move-wide v4, v2

    :goto_30
    iput-wide v4, p0, Lqf/b;->g:J

    iget-object v0, p0, Lqf/b;->c:Ltf/d;

    const-string v4, "session_system_state"

    iget-object v0, v0, Ltf/d;->b:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map;

    invoke-interface {v0, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;
    :try_end_4a
    .catchall {:try_start_7 .. :try_end_4a} :catchall_2c

    const/4 v4, 0x0

    if-nez v0, :cond_4f

    :catch_4d
    move-object v0, v4

    goto :goto_53

    :cond_4f
    :try_start_4f
    invoke-static {v0}, Lcd/f;->m(Ljava/lang/String;)Lze/h;

    move-result-object v0
    :try_end_53
    .catch Ljava/lang/Exception; {:try_start_4f .. :try_end_53} :catch_4d
    .catchall {:try_start_4f .. :try_end_53} :catchall_2c

    :goto_53
    :try_start_53
    iput-object v0, p0, Lqf/b;->h:Lze/h;

    iget-object v0, p0, Lqf/b;->a:Landroid/content/Context;

    invoke-static {v0}, Lah/a;->c(Landroid/content/Context;)Lze/h;

    move-result-object v0

    iget-object v5, p0, Lqf/b;->h:Lze/h;

    if-eqz v5, :cond_62

    iget-object v5, v5, Lze/h;->m:Ljava/util/Map;

    goto :goto_63

    :cond_62
    move-object v5, v4

    :goto_63
    if-eqz v5, :cond_72

    iget-object v6, v0, Lze/h;->m:Ljava/util/Map;

    invoke-static {v5, v6}, Ldc/b0;->i(Ljava/util/Map;Ljava/util/Map;)Ljava/util/LinkedHashMap;

    move-result-object v5

    const/16 v6, 0x2fff

    const/4 v7, 0x0

    invoke-static {v0, v7, v5, v6}, Lze/h;->a(Lze/h;ZLjava/util/Map;I)Lze/h;

    move-result-object v0

    :cond_72
    iput-object v0, p0, Lqf/b;->f:Lze/h;

    iget-object v0, p0, Lqf/b;->c:Ltf/d;

    const-string v5, "session_state_upload_ts"

    iget-object v0, v0, Ltf/d;->b:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map;

    invoke-interface {v0, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Long;

    if-eqz v0, :cond_92

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    :cond_92
    iput-wide v2, p0, Lqf/b;->i:J

    iget-object v0, p0, Lqf/b;->c:Ltf/d;

    const-string v2, "session_states"

    sget-object v3, Ldc/u;->a:Ldc/u;

    iget-object v0, v0, Ltf/d;->b:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map;

    invoke-interface {v0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;
    :try_end_ae
    .catchall {:try_start_53 .. :try_end_ae} :catchall_2c

    if-nez v0, :cond_b1

    goto :goto_b5

    :cond_b1
    :try_start_b1
    invoke-static {v0}, Lag/h0;->p(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v3
    :try_end_b5
    .catch Ljava/lang/Exception; {:try_start_b1 .. :try_end_b5} :catch_b5
    .catchall {:try_start_b1 .. :try_end_b5} :catchall_2c

    :catch_b5
    :goto_b5
    :try_start_b5
    check-cast v3, Ljava/util/Collection;

    iget-object v0, p0, Lqf/b;->f:Lze/h;

    if-nez v0, :cond_bc

    move-object v0, v4

    :cond_bc
    new-instance v5, Lqf/a;

    iget-wide v6, v0, Lze/h;->b:J

    iget-object v8, v0, Lze/h;->a:Ljava/lang/String;

    iget-object v9, v0, Lze/h;->d:Ljava/lang/String;

    iget-object v10, v0, Lze/h;->f:Ljava/lang/String;

    iget-object v2, v0, Lze/h;->m:Ljava/util/Map;

    const-string v11, "processName"

    invoke-interface {v2, v11}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    move-object v11, v2

    check-cast v11, Ljava/lang/String;

    sget-object v12, Lqf/a$a;->a:Lqf/a$a;

    iget-boolean v14, v0, Lze/h;->k:Z

    const/4 v13, 0x0

    invoke-direct/range {v5 .. v14}, Lqf/a;-><init>(JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lqf/a$a;Lze/g;Z)V

    invoke-static {v3, v5}, Ldc/s;->m0(Ljava/util/Collection;Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object v0

    const/16 v2, 0x32

    invoke-static {v2, v0}, Ldc/s;->t0(ILjava/util/List;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lqf/b;->j:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    iget-object v2, p0, Lqf/b;->j:Ljava/util/List;

    invoke-static {v2}, Ldc/s;->i0(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lqf/a;

    iput-object v2, p0, Lqf/b;->k:Lqf/a;

    const/4 v2, 0x1

    if-le v0, v2, :cond_101

    iget-object v3, p0, Lqf/b;->j:Ljava/util/List;

    add-int/lit8 v0, v0, -0x2

    invoke-interface {v3, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lqf/a;

    goto :goto_102

    :cond_101
    move-object v0, v4

    :goto_102
    iput-object v0, p0, Lqf/b;->l:Lqf/a;

    iget-object v0, p0, Lqf/b;->c:Ltf/d;

    const-string v3, "session_start_ts"

    iget-wide v5, p0, Lqf/b;->e:J

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-virtual {v0, v5, v3}, Ltf/d;->a(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lqf/b;->c:Ltf/d;

    iget-object v3, p0, Lqf/b;->f:Lze/h;

    if-nez v3, :cond_118

    goto :goto_119

    :cond_118
    move-object v4, v3

    :goto_119
    const-string v3, "session_system_state"

    invoke-static {v4}, Lcd/f;->t(Lze/h;)Lorg/json/JSONObject;

    move-result-object v4

    invoke-virtual {v4}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4, v3}, Ltf/d;->a(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lqf/b;->c:Ltf/d;

    iget-object v3, p0, Lqf/b;->j:Ljava/util/List;

    invoke-static {v0, v3}, Lcd/f;->b(Ltf/d;Ljava/util/List;)V

    iget-object v0, p0, Lqf/b;->c:Ltf/d;

    invoke-virtual {v0}, Ltf/d;->b()V

    iput-boolean v2, p0, Lqf/b;->d:Z

    :cond_134
    sget-object v0, Lcc/r;->a:Lcc/r;
    :try_end_136
    .catchall {:try_start_b5 .. :try_end_136} :catchall_2c

    monitor-exit v1

    return-void

    :goto_138
    monitor-exit v1

    throw v0

    :cond_13a
    return-void
.end method

.method public final c()Lze/h;
    .registers 6

    invoke-virtual {p0}, Lqf/b;->b()V

    iget-object v0, p0, Lqf/b;->f:Lze/h;

    if-nez v0, :cond_8

    const/4 v0, 0x0

    :cond_8
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v1, Ljava/util/Date;

    invoke-direct {v1}, Ljava/util/Date;-><init>()V

    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x18

    if-lt v2, v3, :cond_24

    new-instance v2, Ljava/text/SimpleDateFormat;

    const-string v3, "yyyy-MM-dd\'T\'HH:mm:ssXXX"

    sget-object v4, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v2, v3, v4}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    invoke-virtual {v2, v1}, Ljava/text/DateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v1

    goto :goto_45

    :cond_24
    new-instance v2, Ljava/text/SimpleDateFormat;

    const-string v3, "yyyy-MM-dd\'T\'HH:mm:ssZ"

    sget-object v4, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v2, v3, v4}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    invoke-virtual {v2, v1}, Ljava/text/DateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    add-int/lit8 v1, v1, -0x2

    const/16 v3, 0x3a

    invoke-virtual {v2, v1, v3}, Ljava/lang/StringBuilder;->insert(IC)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_45
    iget-object v2, v0, Lze/h;->m:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->isEmpty()Z

    move-result v3

    const-string v4, "date"

    if-eqz v3, :cond_54

    invoke-static {v4, v1}, Ljava/util/Collections;->singletonMap(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map;

    move-result-object v1

    goto :goto_5d

    :cond_54
    new-instance v3, Ljava/util/LinkedHashMap;

    invoke-direct {v3, v2}, Ljava/util/LinkedHashMap;-><init>(Ljava/util/Map;)V

    invoke-virtual {v3, v4, v1}, Ljava/util/AbstractMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-object v1, v3

    :goto_5d
    const/16 v2, 0x2fff

    const/4 v3, 0x0

    invoke-static {v0, v3, v1, v2}, Lze/h;->a(Lze/h;ZLjava/util/Map;I)Lze/h;

    move-result-object v0

    return-object v0
.end method

.method public final e(Z)V
    .registers 6

    iget-object v0, p0, Lqf/b;->b:Ljava/lang/Object;

    monitor-enter v0

    :try_start_3
    invoke-virtual {p0}, Lqf/b;->b()V

    iget-object v1, p0, Lqf/b;->f:Lze/h;

    const/4 v2, 0x0

    if-nez v1, :cond_d

    move-object v3, v2

    goto :goto_e

    :cond_d
    move-object v3, v1

    :goto_e
    iget-boolean v3, v3, Lze/h;->k:Z
    :try_end_10
    .catchall {:try_start_3 .. :try_end_10} :catchall_36

    if-ne v3, p1, :cond_14

    monitor-exit v0

    return-void

    :cond_14
    if-nez v1, :cond_17

    move-object v1, v2

    :cond_17
    const/16 v3, 0x3bff

    :try_start_19
    invoke-static {v1, p1, v2, v3}, Lze/h;->a(Lze/h;ZLjava/util/Map;I)Lze/h;

    move-result-object v1

    iput-object v1, p0, Lqf/b;->f:Lze/h;

    iget-object v2, p0, Lqf/b;->c:Ltf/d;

    const-string v3, "session_system_state"

    invoke-static {v1}, Lcd/f;->t(Lze/h;)Lorg/json/JSONObject;

    move-result-object v1

    invoke-virtual {v1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1, v3}, Ltf/d;->a(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v1, 0x5

    invoke-static {p0, p1, v1}, Lqf/b;->d(Lqf/b;ZI)V

    sget-object p1, Lcc/r;->a:Lcc/r;
    :try_end_34
    .catchall {:try_start_19 .. :try_end_34} :catchall_36

    monitor-exit v0

    return-void

    :catchall_36
    move-exception p1

    monitor-exit v0

    throw p1
.end method

.method public final f(Lqf/a$a;)V
    .registers 7

    invoke-virtual {p0}, Lqf/b;->b()V

    iget-object v0, p0, Lqf/b;->l:Lqf/a;

    if-eqz v0, :cond_4c

    iget-object v1, p0, Lqf/b;->b:Ljava/lang/Object;

    monitor-enter v1

    :try_start_a
    invoke-virtual {p0}, Lqf/b;->b()V

    const/4 v2, 0x0

    const/16 v3, 0xdf

    const/4 v4, 0x0

    invoke-static {v0, p1, v4, v2, v3}, Lqf/a;->a(Lqf/a;Lqf/a$a;Lze/g;ZI)Lqf/a;

    move-result-object p1

    iput-object p1, p0, Lqf/b;->l:Lqf/a;

    iget-object v0, p0, Lqf/b;->j:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0
    :try_end_1d
    .catchall {:try_start_a .. :try_end_1d} :catchall_49

    const/4 v2, 0x1

    if-gt v0, v2, :cond_22

    monitor-exit v1

    return-void

    :cond_22
    :try_start_22
    iget-object v0, p0, Lqf/b;->j:Ljava/util/List;

    const/4 v2, 0x2

    invoke-static {v2, v0}, Ldc/s;->X(ILjava/util/List;)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/util/Collection;

    invoke-static {v0, p1}, Ldc/s;->m0(Ljava/util/Collection;Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object p1

    iget-object v0, p0, Lqf/b;->j:Ljava/util/List;

    invoke-static {v0}, Ldc/s;->i0(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {p1, v0}, Ldc/s;->m0(Ljava/util/Collection;Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object p1

    iput-object p1, p0, Lqf/b;->j:Ljava/util/List;

    iget-object v0, p0, Lqf/b;->c:Ltf/d;

    invoke-static {v0, p1}, Lcd/f;->b(Ltf/d;Ljava/util/List;)V

    iget-object p1, p0, Lqf/b;->c:Ltf/d;

    invoke-virtual {p1}, Ltf/d;->b()V

    sget-object p1, Lcc/r;->a:Lcc/r;
    :try_end_47
    .catchall {:try_start_22 .. :try_end_47} :catchall_49

    monitor-exit v1

    return-void

    :catchall_49
    move-exception p1

    monitor-exit v1

    throw p1

    :cond_4c
    return-void
.end method

.method public final g(Ljava/lang/String;)V
    .registers 9

    const-string v0, "userId"

    invoke-static {v0, p1}, Ljava/util/Collections;->singletonMap(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map;

    move-result-object p1

    iget-object v0, p0, Lqf/b;->b:Ljava/lang/Object;

    monitor-enter v0

    :try_start_9
    invoke-virtual {p0}, Lqf/b;->b()V

    iget-object v1, p0, Lqf/b;->f:Lze/h;

    const/4 v2, 0x0

    if-nez v1, :cond_12

    move-object v1, v2

    :cond_12
    iget-object v1, v1, Lze/h;->m:Ljava/util/Map;

    new-instance v3, Ljava/util/LinkedHashMap;

    invoke-direct {v3, v1}, Ljava/util/LinkedHashMap;-><init>(Ljava/util/Map;)V

    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    const/4 v1, 0x0

    :goto_22
    const/4 v4, 0x0

    :goto_23
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_63

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map$Entry;

    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-interface {v4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    const/16 v6, 0x20

    invoke-static {v6, v5}, Lxc/o;->r0(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v5

    if-eqz v4, :cond_4c

    const/16 v6, 0x40

    invoke-static {v6, v4}, Lxc/o;->r0(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v4

    goto :goto_4d

    :catchall_4a
    move-exception p1

    goto :goto_8d

    :cond_4c
    move-object v4, v2

    :goto_4d
    invoke-virtual {v3, v5}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    invoke-static {v6, v4}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_58

    goto :goto_22

    :cond_58
    if-eqz v4, :cond_5e

    invoke-interface {v3, v5, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_61

    :cond_5e
    invoke-interface {v3, v5}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_61
    .catchall {:try_start_9 .. :try_end_61} :catchall_4a

    :goto_61
    const/4 v4, 0x1

    goto :goto_23

    :cond_63
    if-nez v4, :cond_67

    monitor-exit v0

    return-void

    :cond_67
    :try_start_67
    iget-object p1, p0, Lqf/b;->f:Lze/h;

    if-nez p1, :cond_6c

    goto :goto_6d

    :cond_6c
    move-object v2, p1

    :goto_6d
    const/16 p1, 0x2fff

    invoke-static {v2, v1, v3, p1}, Lze/h;->a(Lze/h;ZLjava/util/Map;I)Lze/h;

    move-result-object p1

    iput-object p1, p0, Lqf/b;->f:Lze/h;

    iget-object v1, p0, Lqf/b;->c:Ltf/d;

    const-string v2, "session_system_state"

    invoke-static {p1}, Lcd/f;->t(Lze/h;)Lorg/json/JSONObject;

    move-result-object p1

    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1, v2}, Ltf/d;->a(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p1, p0, Lqf/b;->c:Ltf/d;

    invoke-virtual {p1}, Ltf/d;->b()V

    sget-object p1, Lcc/r;->a:Lcc/r;
    :try_end_8b
    .catchall {:try_start_67 .. :try_end_8b} :catchall_4a

    monitor-exit v0

    return-void

    :goto_8d
    monitor-exit v0

    throw p1
.end method

###### Class qf.b.a (qf.b$a)
.class public final Lqf/b$a;
.super Lkotlin/jvm/internal/m;

# interfaces
.implements Lpc/a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/m;",
        "Lpc/a<",
        "Ljava/io/File;",
        ">;"
    }
.end annotation


# instance fields
.field public final synthetic a:Lqf/b;


# direct methods
.method public constructor <init>(Lqf/b;)V
    .registers 2

    iput-object p1, p0, Lqf/b$a;->a:Lqf/b;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/m;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 6

    iget-object v0, p0, Lqf/b$a;->a:Lqf/b;

    iget-object v0, v0, Lqf/b;->a:Landroid/content/Context;

    invoke-static {}, Ljf/a;->a()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_15

    const-string v1, "tracer"

    goto :goto_2f

    :cond_15
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "tracer-"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/16 v3, 0x3a

    const/16 v4, 0x2d

    invoke-virtual {v1, v3, v4}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/net/Uri;->encode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_2f
    new-instance v2, Ljava/io/File;

    invoke-virtual {v0}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v0

    invoke-direct {v2, v0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v2}, Lgf/a;->b(Ljava/io/File;)V

    const-string v0, "session.data"

    invoke-static {v2, v0}, Lnc/d;->B(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    return-object v0
.end method
