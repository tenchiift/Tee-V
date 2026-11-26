###### Class og.e0 (og.e0)
.class public final Log/e0;
.super Ljava/lang/Object;


# static fields
.field public static final a:Log/e0;

.field public static b:Z

.field public static c:Z


# direct methods
.method static constructor <clinit>()V
    .registers 2

    const-wide v0, 0x5f3300000000L

    invoke-static {v0, v1}, Lxa/k;->a(J)Ljava/lang/String;

    new-instance v0, Log/e0;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Log/e0;->a:Log/e0;

    return-void
.end method
