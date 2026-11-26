###### Class ng.f (ng.f)
.class public final Lng/f;
.super Ljava/lang/Object;


# instance fields
.field public final a:I

.field public final b:J


# direct methods
.method static constructor <clinit>()V
    .registers 0

    return-void
.end method

.method public constructor <init>(IJ)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lng/f;->a:I

    iput-wide p2, p0, Lng/f;->b:J

    return-void
.end method

###### Class ng.f.a (ng.f$a)
.class public final Lng/f$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# direct methods
.method public static a(Lng/f;I)Lng/f;
    .registers 6

    if-eqz p0, :cond_5

    iget-wide v0, p0, Lng/f;->b:J

    goto :goto_e

    :cond_5
    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sget-wide v2, Lag/g0;->a:J

    add-long/2addr v0, v2

    :goto_e
    if-eqz p0, :cond_13

    iget p0, p0, Lng/f;->a:I

    goto :goto_14

    :cond_13
    const/4 p0, 0x0

    :goto_14
    add-int/2addr p1, p0

    if-nez p1, :cond_19

    const/4 p0, 0x0

    return-object p0

    :cond_19
    new-instance p0, Lng/f;

    invoke-direct {p0, p1, v0, v1}, Lng/f;-><init>(IJ)V

    return-object p0
.end method
