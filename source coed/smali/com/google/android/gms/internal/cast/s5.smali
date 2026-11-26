###### Class com.google.android.gms.internal.cast.s5 (com.google.android.gms.internal.cast.s5)
.class public final Lcom/google/android/gms/internal/cast/s5;
.super Lj7/i;


# instance fields
.field public final d:Lcom/google/android/gms/cast/framework/CastOptions;

.field public final e:Lcom/google/android/gms/internal/cast/g;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/google/android/gms/cast/framework/CastOptions;Lcom/google/android/gms/internal/cast/g;)V
    .registers 7

    iget-object v0, p2, Lcom/google/android/gms/cast/framework/CastOptions;->b:Ljava/util/ArrayList;

    iget-object v1, p2, Lcom/google/android/gms/cast/framework/CastOptions;->a:Ljava/lang/String;

    invoke-static {v0}, Lj$/util/DesugarCollections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    const-string v2, "applicationId cannot be null"

    if-eqz v0, :cond_1e

    if-eqz v1, :cond_18

    const/4 v0, 0x0

    invoke-static {v1, v0}, Li7/b;->a(Ljava/lang/String;Ljava/util/List;)Ljava/lang/String;

    move-result-object v0

    goto :goto_2e

    :cond_18
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1e
    iget-object v0, p2, Lcom/google/android/gms/cast/framework/CastOptions;->b:Ljava/util/ArrayList;

    invoke-static {v0}, Lj$/util/DesugarCollections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    if-eqz v1, :cond_3e

    if-eqz v0, :cond_36

    check-cast v0, Ljava/util/List;

    invoke-static {v1, v0}, Li7/b;->a(Ljava/lang/String;Ljava/util/List;)Ljava/lang/String;

    move-result-object v0

    :goto_2e
    invoke-direct {p0, p1, v0}, Lj7/i;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    iput-object p2, p0, Lcom/google/android/gms/internal/cast/s5;->d:Lcom/google/android/gms/cast/framework/CastOptions;

    iput-object p3, p0, Lcom/google/android/gms/internal/cast/s5;->e:Lcom/google/android/gms/internal/cast/g;

    return-void

    :cond_36
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "namespaces cannot be null"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_3e
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method


# virtual methods
.method public final a(Ljava/lang/String;)Lj7/c;
    .registers 8

    new-instance v0, Lj7/c;

    new-instance v5, Ll7/i;

    iget-object v1, p0, Lcom/google/android/gms/internal/cast/s5;->d:Lcom/google/android/gms/cast/framework/CastOptions;

    iget-object v2, p0, Lcom/google/android/gms/internal/cast/s5;->e:Lcom/google/android/gms/internal/cast/g;

    iget-object v3, p0, Lj7/i;->a:Landroid/content/Context;

    invoke-direct {v5, v3, v1, v2}, Ll7/i;-><init>(Landroid/content/Context;Lcom/google/android/gms/cast/framework/CastOptions;Lcom/google/android/gms/internal/cast/g;)V

    iget-object v1, p0, Lj7/i;->a:Landroid/content/Context;

    iget-object v2, p0, Lj7/i;->b:Ljava/lang/String;

    iget-object v4, p0, Lcom/google/android/gms/internal/cast/s5;->d:Lcom/google/android/gms/cast/framework/CastOptions;

    move-object v3, p1

    invoke-direct/range {v0 .. v5}, Lj7/c;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lcom/google/android/gms/cast/framework/CastOptions;Ll7/i;)V

    return-object v0
.end method

.method public final b()Z
    .registers 2

    iget-object v0, p0, Lcom/google/android/gms/internal/cast/s5;->d:Lcom/google/android/gms/cast/framework/CastOptions;

    iget-boolean v0, v0, Lcom/google/android/gms/cast/framework/CastOptions;->e:Z

    return v0
.end method
