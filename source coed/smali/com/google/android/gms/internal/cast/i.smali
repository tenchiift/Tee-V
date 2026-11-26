###### Class com.google.android.gms.internal.cast.i (com.google.android.gms.internal.cast.i)
.class public final Lcom/google/android/gms/internal/cast/i;
.super Ljava/lang/Object;


# static fields
.field public static final f:Lo7/b;


# instance fields
.field public final a:Ljava/util/HashSet;

.field public b:I

.field public c:Lj7/g;

.field public d:Lcom/google/android/gms/internal/cast/l5;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/google/android/gms/internal/cast/l5<",
            "Ljava/lang/Void;",
            ">;"
        }
    .end annotation
.end field

.field public e:Lcom/google/android/gms/cast/SessionState;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lo7/b;

    const-string v1, "TransferController"

    invoke-direct {v0, v1}, Lo7/b;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/google/android/gms/internal/cast/i;->f:Lo7/b;

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/google/android/gms/internal/cast/i;->a:Ljava/util/HashSet;

    const/4 v0, 0x0

    iput v0, p0, Lcom/google/android/gms/internal/cast/i;->b:I

    return-void
.end method
