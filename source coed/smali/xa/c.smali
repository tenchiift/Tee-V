###### Class xa.c (xa.c)
.class public final Lxa/c;
.super Ljava/lang/Object;


# static fields
.field public static final a:[Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/String;

    sput-object v0, Lxa/c;->a:[Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "\u0003pri\u0004rest\u0003ctx\u0003Ads\u0006holder\u0008activity\u0008activity\u0008activity\u0008activity"

    aput-object v2, v0, v1

    return-void
.end method
