###### Class com.google.android.gms.internal.cast.l0 (com.google.android.gms.internal.cast.l0)
.class public final Lcom/google/android/gms/internal/cast/l0;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/io/Serializable;


# instance fields
.field public final a:Lcom/google/android/gms/cast/framework/media/CastMediaOptions;


# direct methods
.method public constructor <init>(Lcom/google/android/gms/cast/framework/media/CastMediaOptions;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/google/android/gms/internal/cast/l0;->a:Lcom/google/android/gms/cast/framework/media/CastMediaOptions;

    return-void
.end method


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .registers 3
    .param p1    # Ljava/lang/Object;
        .annotation runtime Ljavax/annotation/CheckForNull;
        .end annotation
    .end param

    instance-of v0, p1, Lcom/google/android/gms/internal/cast/l0;

    if-eqz v0, :cond_f

    check-cast p1, Lcom/google/android/gms/internal/cast/l0;

    iget-object v0, p0, Lcom/google/android/gms/internal/cast/l0;->a:Lcom/google/android/gms/cast/framework/media/CastMediaOptions;

    iget-object p1, p1, Lcom/google/android/gms/internal/cast/l0;->a:Lcom/google/android/gms/cast/framework/media/CastMediaOptions;

    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    return p1

    :cond_f
    const/4 p1, 0x0

    return p1
.end method

.method public final hashCode()I
    .registers 3

    iget-object v0, p0, Lcom/google/android/gms/internal/cast/l0;->a:Lcom/google/android/gms/cast/framework/media/CastMediaOptions;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    const v1, 0x598df91c

    add-int/2addr v0, v1

    return v0
.end method

.method public final toString()Ljava/lang/String;
    .registers 5

    iget-object v0, p0, Lcom/google/android/gms/internal/cast/l0;->a:Lcom/google/android/gms/cast/framework/media/CastMediaOptions;

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    add-int/lit8 v2, v2, 0xd

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(I)V

    const-string v2, "Optional.of("

    const-string v3, ")"

    invoke-static {v1, v2, v0, v3}, Landroidx/appcompat/app/q;->c(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
