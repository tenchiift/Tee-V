###### Class yc.e (yc.e)
.class public final Lyc/e;
.super Ljava/lang/Object;

# interfaces
.implements Lyc/h;


# static fields
.field public static final a:J

.field public static final synthetic b:I


# direct methods
.method static constructor <clinit>()V
    .registers 2

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    sput-wide v0, Lyc/e;->a:J

    return-void
.end method

.method public static b()J
    .registers 4

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    sget-wide v2, Lyc/e;->a:J

    sub-long/2addr v0, v2

    return-wide v0
.end method
