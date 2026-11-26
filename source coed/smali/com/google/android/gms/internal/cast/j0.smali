###### Class com.google.android.gms.internal.cast.j0 (com.google.android.gms.internal.cast.j0)
.class public final Lcom/google/android/gms/internal/cast/j0;
.super Ljava/lang/Object;


# instance fields
.field public final a:Ls3/j;

.field public final b:Ljava/lang/String;

.field public final c:I


# direct methods
.method public constructor <init>(Landroid/content/SharedPreferences;Ls3/j;J)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lcom/google/android/gms/internal/cast/j0;->a:Ls3/j;

    const/4 p2, 0x0

    const-string v0, "client_sender_id"

    invoke-interface {p1, v0, p2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    if-nez p2, :cond_21

    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object p2

    invoke-virtual {p2}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1, v0, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    :cond_21
    iput-object p2, p0, Lcom/google/android/gms/internal/cast/j0;->b:Ljava/lang/String;

    const-wide/16 p1, 0x0

    cmp-long v0, p3, p1

    if-nez v0, :cond_2b

    const/4 p1, 0x1

    goto :goto_2c

    :cond_2b
    const/4 p1, 0x2

    :goto_2c
    iput p1, p0, Lcom/google/android/gms/internal/cast/j0;->c:I

    return-void
.end method


# virtual methods
.method public final a(Lcom/google/android/gms/internal/cast/x2;I)V
    .registers 13
    .annotation runtime Lorg/checkerframework/dataflow/qual/Pure;
    .end annotation

    invoke-static {p1}, Lcom/google/android/gms/internal/cast/x2;->k(Lcom/google/android/gms/internal/cast/x2;)Lcom/google/android/gms/internal/cast/w2;

    move-result-object p1

    iget-boolean v0, p1, Lcom/google/android/gms/internal/cast/g6;->c:Z

    if-eqz v0, :cond_e

    invoke-virtual {p1}, Lcom/google/android/gms/internal/cast/g6;->f()V

    const/4 v0, 0x0

    iput-boolean v0, p1, Lcom/google/android/gms/internal/cast/g6;->c:Z

    :cond_e
    iget-object v0, p1, Lcom/google/android/gms/internal/cast/g6;->b:Lcom/google/android/gms/internal/cast/i6;

    check-cast v0, Lcom/google/android/gms/internal/cast/x2;

    iget-object v1, p0, Lcom/google/android/gms/internal/cast/j0;->b:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/google/android/gms/internal/cast/x2;->u(Lcom/google/android/gms/internal/cast/x2;Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/google/android/gms/internal/cast/g6;->d()Lcom/google/android/gms/internal/cast/i6;

    move-result-object p1

    check-cast p1, Lcom/google/android/gms/internal/cast/x2;

    iget v0, p0, Lcom/google/android/gms/internal/cast/j0;->c:I

    add-int/lit8 v0, v0, -0x1

    if-eqz v0, :cond_31

    add-int/lit8 p2, p2, -0x1

    new-instance v0, Lp3/a;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    sget-object v1, Lp3/c;->a:Lp3/c;

    invoke-direct {v0, p2, p1, v1}, Lp3/a;-><init>(Ljava/lang/Integer;Lcom/google/android/gms/internal/cast/x2;Lp3/c;)V

    goto :goto_3e

    :cond_31
    add-int/lit8 p2, p2, -0x1

    new-instance v0, Lp3/a;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    sget-object v1, Lp3/c;->b:Lp3/c;

    invoke-direct {v0, p2, p1, v1}, Lp3/a;-><init>(Ljava/lang/Integer;Lcom/google/android/gms/internal/cast/x2;Lp3/c;)V

    :goto_3e
    iget-object p1, p0, Lcom/google/android/gms/internal/cast/j0;->a:Ls3/j;

    iget-object p2, p1, Ls3/j;->c:Ls3/k;

    iget-object v1, p1, Ls3/j;->a:Ls3/c;

    iget-object p1, p1, Ls3/j;->b:Lp3/b;

    new-instance v2, Ls3/b;

    invoke-direct {v2, v1, v0, p1}, Ls3/b;-><init>(Ls3/c;Lp3/a;Lp3/b;)V

    iget-object p1, p2, Ls3/k;->c:Lw3/d;

    iget-object v0, v2, Ls3/b;->c:Lp3/a;

    iget-object v1, v0, Lp3/a;->c:Lp3/c;

    iget-object v3, v2, Ls3/b;->a:Ls3/c;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v4, v3, Ls3/c;->a:Ljava/lang/String;

    if-eqz v4, :cond_10a

    if-eqz v1, :cond_102

    iget-object v3, v3, Ls3/c;->b:[B

    new-instance v5, Ls3/c;

    invoke-direct {v5, v4, v3, v1}, Ls3/c;-><init>(Ljava/lang/String;[BLp3/c;)V

    new-instance v1, Ls3/a$a;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    iput-object v3, v1, Ls3/a$a;->f:Ljava/util/HashMap;

    iget-object v3, p2, Ls3/k;->a:La4/a;

    invoke-interface {v3}, La4/a;->a()J

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    iput-object v3, v1, Ls3/a$a;->d:Ljava/lang/Long;

    iget-object p2, p2, Ls3/k;->b:La4/a;

    invoke-interface {p2}, La4/a;->a()J

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    iput-object p2, v1, Ls3/a$a;->e:Ljava/lang/Long;

    iget-object p2, v2, Ls3/b;->b:Ljava/lang/String;

    if-eqz p2, :cond_fa

    iput-object p2, v1, Ls3/a$a;->a:Ljava/lang/String;

    new-instance p2, Ls3/e;

    iget-object v3, v0, Lp3/a;->b:Lcom/google/android/gms/internal/cast/x2;

    iget-object v4, v2, Ls3/b;->d:Lj7/k;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :try_start_96
    invoke-virtual {v3}, Lcom/google/android/gms/internal/cast/i6;->m()I

    move-result v4

    new-array v6, v4, [B

    sget-object v7, Lcom/google/android/gms/internal/cast/x5;->d:Ljava/util/logging/Logger;

    new-instance v7, Lcom/google/android/gms/internal/cast/v5;

    invoke-direct {v7, v6, v4}, Lcom/google/android/gms/internal/cast/v5;-><init>([BI)V

    sget-object v8, Lcom/google/android/gms/internal/cast/q7;->c:Lcom/google/android/gms/internal/cast/q7;

    const-class v9, Lcom/google/android/gms/internal/cast/x2;

    invoke-virtual {v8, v9}, Lcom/google/android/gms/internal/cast/q7;->a(Ljava/lang/Class;)Lcom/google/android/gms/internal/cast/t7;

    move-result-object v8

    iget-object v9, v7, Lcom/google/android/gms/internal/cast/x5;->c:Lcom/google/android/gms/internal/cast/y5;

    if-eqz v9, :cond_b0

    goto :goto_b5

    :cond_b0
    new-instance v9, Lcom/google/android/gms/internal/cast/y5;

    invoke-direct {v9, v7}, Lcom/google/android/gms/internal/cast/y5;-><init>(Lcom/google/android/gms/internal/cast/v5;)V

    :goto_b5
    invoke-interface {v8, v3, v9}, Lcom/google/android/gms/internal/cast/t7;->c(Ljava/lang/Object;Lcom/google/android/gms/internal/cast/y5;)V

    iget v7, v7, Lcom/google/android/gms/internal/cast/v5;->h:I
    :try_end_ba
    .catch Ljava/io/IOException; {:try_start_96 .. :try_end_ba} :catch_d8

    sub-int/2addr v4, v7

    if-nez v4, :cond_d0

    iget-object v2, v2, Ls3/b;->e:Lp3/b;

    invoke-direct {p2, v2, v6}, Ls3/e;-><init>(Lp3/b;[B)V

    iput-object p2, v1, Ls3/a$a;->c:Ls3/e;

    iget-object p2, v0, Lp3/a;->a:Ljava/lang/Integer;

    iput-object p2, v1, Ls3/a$a;->b:Ljava/lang/Integer;

    invoke-virtual {v1}, Ls3/a$a;->b()Ls3/a;

    move-result-object p2

    invoke-interface {p1, v5, p2}, Lw3/d;->a(Ls3/c;Ls3/a;)V

    return-void

    :cond_d0
    :try_start_d0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "Did not write as much data as expected."

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_d8
    .catch Ljava/io/IOException; {:try_start_d0 .. :try_end_d8} :catch_d8

    :catch_d8
    move-exception p1

    new-instance p2, Ljava/lang/RuntimeException;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    new-instance v2, Ljava/lang/StringBuilder;

    add-int/lit8 v1, v1, 0x48

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    const-string v1, "Serializing "

    const-string v3, " to a byte array threw an IOException (should never happen)."

    invoke-static {v2, v1, v0, v3}, Landroidx/appcompat/app/q;->c(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p2, v0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p2

    :cond_fa
    new-instance p1, Ljava/lang/NullPointerException;

    const-string p2, "Null transportName"

    invoke-direct {p1, p2}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_102
    new-instance p1, Ljava/lang/NullPointerException;

    const-string p2, "Null priority"

    invoke-direct {p1, p2}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_10a
    new-instance p1, Ljava/lang/NullPointerException;

    const-string p2, "Null backendName"

    invoke-direct {p1, p2}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
