###### Class com.google.android.gms.common.api.internal.h (com.google.android.gms.common.api.internal.h)
.class public final Lcom/google/android/gms/common/api/internal/h;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<",
        "L:Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# instance fields
.field public volatile a:Lcom/google/android/gms/common/api/internal/h$a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/google/android/gms/common/api/internal/h$a<",
            "T",
            "L;",
            ">;"
        }
    .end annotation
.end field

###### Class com.google.android.gms.common.api.internal.h.a (com.google.android.gms.common.api.internal.h$a)
.class public final Lcom/google/android/gms/common/api/internal/h$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<",
        "L:Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# instance fields
.field public final a:Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "T",
            "L;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/lang/Object;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/google/android/gms/common/api/internal/h$a;->a:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .registers 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lcom/google/android/gms/common/api/internal/h$a;

    if-nez v1, :cond_9

    goto :goto_12

    :cond_9
    check-cast p1, Lcom/google/android/gms/common/api/internal/h$a;

    iget-object v1, p0, Lcom/google/android/gms/common/api/internal/h$a;->a:Ljava/lang/Object;

    iget-object p1, p1, Lcom/google/android/gms/common/api/internal/h$a;->a:Ljava/lang/Object;

    if-ne v1, p1, :cond_12

    return v0

    :cond_12
    :goto_12
    const/4 p1, 0x0

    return p1
.end method

.method public final hashCode()I
    .registers 3

    iget-object v0, p0, Lcom/google/android/gms/common/api/internal/h$a;->a:Ljava/lang/Object;

    invoke-static {v0}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    const v1, 0x5a9ce05a

    add-int/2addr v0, v1

    return v0
.end method
