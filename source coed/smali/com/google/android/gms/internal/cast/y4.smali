###### Class com.google.android.gms.internal.cast.y4 (com.google.android.gms.internal.cast.y4)
.class public final Lcom/google/android/gms/internal/cast/y4;
.super Ljava/lang/Object;


# static fields
.field public static final b:Lcom/google/android/gms/internal/cast/y4;
    .annotation runtime Ljavax/annotation/CheckForNull;
    .end annotation
.end field

.field public static final c:Lcom/google/android/gms/internal/cast/y4;
    .annotation runtime Ljavax/annotation/CheckForNull;
    .end annotation
.end field


# instance fields
.field public final a:Ljava/lang/Throwable;
    .annotation runtime Ljavax/annotation/CheckForNull;
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 3

    sget-boolean v0, Lcom/google/android/gms/internal/cast/k5;->d:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_a

    sput-object v1, Lcom/google/android/gms/internal/cast/y4;->c:Lcom/google/android/gms/internal/cast/y4;

    sput-object v1, Lcom/google/android/gms/internal/cast/y4;->b:Lcom/google/android/gms/internal/cast/y4;

    return-void

    :cond_a
    new-instance v0, Lcom/google/android/gms/internal/cast/y4;

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/google/android/gms/internal/cast/y4;-><init>(Ljava/lang/Throwable;Z)V

    sput-object v0, Lcom/google/android/gms/internal/cast/y4;->c:Lcom/google/android/gms/internal/cast/y4;

    new-instance v0, Lcom/google/android/gms/internal/cast/y4;

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/google/android/gms/internal/cast/y4;-><init>(Ljava/lang/Throwable;Z)V

    sput-object v0, Lcom/google/android/gms/internal/cast/y4;->b:Lcom/google/android/gms/internal/cast/y4;

    return-void
.end method

.method public constructor <init>(Ljava/lang/Throwable;Z)V
    .registers 3
    .param p1    # Ljava/lang/Throwable;
        .annotation runtime Ljavax/annotation/CheckForNull;
        .end annotation
    .end param

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/google/android/gms/internal/cast/y4;->a:Ljava/lang/Throwable;

    return-void
.end method
