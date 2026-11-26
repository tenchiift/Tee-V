###### Class c5.d1 (c5.d1)
.class public Lc5/d1;
.super Ljava/lang/Exception;


# instance fields
.field public final a:I

.field public final b:J


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/Throwable;IJ)V
    .registers 6

    invoke-direct {p0, p1, p2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    iput p3, p0, Lc5/d1;->a:I

    iput-wide p4, p0, Lc5/d1;->b:J

    return-void
.end method
