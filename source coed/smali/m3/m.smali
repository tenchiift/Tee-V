###### Class m3.m (m3.m)
.class public final Lm3/m;
.super Ljava/lang/Object;


# static fields
.field public static final a:Lm3/m;

.field public static final b:Ljava/io/File;

.field public static c:I

.field public static d:J

.field public static e:Z


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lm3/m;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lm3/m;->a:Lm3/m;

    new-instance v0, Ljava/io/File;

    const-string v1, "/proc/self/fd"

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    sput-object v0, Lm3/m;->b:Ljava/io/File;

    const/16 v0, 0x1e

    sput v0, Lm3/m;->c:I

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    sput-wide v0, Lm3/m;->d:J

    const/4 v0, 0x1

    sput-boolean v0, Lm3/m;->e:Z

    return-void
.end method
