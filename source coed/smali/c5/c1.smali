###### Class c5.c1 (c5.c1)
.class public Lc5/c1;
.super Ljava/io/IOException;


# instance fields
.field public final a:Z

.field public final b:I


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/Throwable;ZI)V
    .registers 5

    invoke-direct {p0, p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    iput-boolean p3, p0, Lc5/c1;->a:Z

    iput p4, p0, Lc5/c1;->b:I

    return-void
.end method

.method public static a(Ljava/lang/RuntimeException;Ljava/lang/String;)Lc5/c1;
    .registers 4

    new-instance v0, Lc5/c1;

    const/4 v1, 0x1

    invoke-direct {v0, p1, p0, v1, v1}, Lc5/c1;-><init>(Ljava/lang/String;Ljava/lang/Throwable;ZI)V

    return-object v0
.end method

.method public static b(Ljava/lang/Exception;Ljava/lang/String;)Lc5/c1;
    .registers 5

    new-instance v0, Lc5/c1;

    const/4 v1, 0x1

    const/4 v2, 0x4

    invoke-direct {v0, p1, p0, v1, v2}, Lc5/c1;-><init>(Ljava/lang/String;Ljava/lang/Throwable;ZI)V

    return-object v0
.end method

.method public static c(Ljava/lang/String;)Lc5/c1;
    .registers 5

    new-instance v0, Lc5/c1;

    const/4 v1, 0x0

    const/4 v2, 0x1

    const/4 v3, 0x0

    invoke-direct {v0, p0, v3, v1, v2}, Lc5/c1;-><init>(Ljava/lang/String;Ljava/lang/Throwable;ZI)V

    return-object v0
.end method
