###### Class com.google.android.gms.internal.cast.g8 (com.google.android.gms.internal.cast.g8)
.class public final Lcom/google/android/gms/internal/cast/g8;
.super Ljava/lang/Object;


# static fields
.field public static final d:Lcom/google/android/gms/internal/cast/g8;


# instance fields
.field public final a:[I

.field public final b:[Ljava/lang/Object;

.field public c:I


# direct methods
.method static constructor <clinit>()V
    .registers 3

    new-instance v0, Lcom/google/android/gms/internal/cast/g8;

    const/4 v1, 0x0

    new-array v2, v1, [I

    new-array v1, v1, [Ljava/lang/Object;

    invoke-direct {v0, v2, v1}, Lcom/google/android/gms/internal/cast/g8;-><init>([I[Ljava/lang/Object;)V

    sput-object v0, Lcom/google/android/gms/internal/cast/g8;->d:Lcom/google/android/gms/internal/cast/g8;

    return-void
.end method

.method public constructor <init>()V
    .registers 3

    const/16 v0, 0x8

    new-array v1, v0, [I

    new-array v0, v0, [Ljava/lang/Object;

    invoke-direct {p0, v1, v0}, Lcom/google/android/gms/internal/cast/g8;-><init>([I[Ljava/lang/Object;)V

    return-void
.end method

.method public constructor <init>([I[Ljava/lang/Object;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    iput v0, p0, Lcom/google/android/gms/internal/cast/g8;->c:I

    iput-object p1, p0, Lcom/google/android/gms/internal/cast/g8;->a:[I

    iput-object p2, p0, Lcom/google/android/gms/internal/cast/g8;->b:[Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .registers 5

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    const/4 v1, 0x0

    if-nez p1, :cond_8

    return v1

    :cond_8
    instance-of v2, p1, Lcom/google/android/gms/internal/cast/g8;

    if-nez v2, :cond_d

    return v1

    :cond_d
    check-cast p1, Lcom/google/android/gms/internal/cast/g8;

    return v0
.end method

.method public final hashCode()I
    .registers 2

    const v0, 0x7bc6f

    return v0
.end method
