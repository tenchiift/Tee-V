###### Class com.google.android.gms.internal.cast.a1 (com.google.android.gms.internal.cast.a1)
.class public final Lcom/google/android/gms/internal/cast/a1;
.super Lcom/google/android/gms/internal/cast/s0;


# static fields
.field public static final e:Lcom/google/android/gms/internal/cast/a1;


# instance fields
.field public final transient d:[Ljava/lang/Object;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lcom/google/android/gms/internal/cast/a1;

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-direct {v0, v1}, Lcom/google/android/gms/internal/cast/a1;-><init>([Ljava/lang/Object;)V

    sput-object v0, Lcom/google/android/gms/internal/cast/a1;->e:Lcom/google/android/gms/internal/cast/a1;

    return-void
.end method

.method public constructor <init>([Ljava/lang/Object;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/google/android/gms/internal/cast/a1;->d:[Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final get(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2
    .param p1    # Ljava/lang/Object;
        .annotation runtime Ljavax/annotation/CheckForNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            ")TV;"
        }
    .end annotation

    .annotation runtime Ljavax/annotation/CheckForNull;
    .end annotation

    const/4 p1, 0x0

    return-object p1
.end method

.method public final size()I
    .registers 2

    const/4 v0, 0x0

    return v0
.end method
