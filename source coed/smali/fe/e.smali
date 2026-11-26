###### Class fe.e (fe.e)
.class public Lfe/e;
.super Ljava/io/IOException;


# direct methods
.method public constructor <init>(Lce/b;Ljava/lang/String;)V
    .registers 5

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "Validation of request to "

    const-string v1, " failed: "

    invoke-static {v0, p1, v1, p2}, La9/a;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    return-void
.end method

###### Class fe.e.a (fe.e$a)
.class public final Lfe/e$a;
.super Lfe/e;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation

###### Class fe.e.b (fe.e$b)
.class public final Lfe/e$b;
.super Lfe/e;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "b"
.end annotation


# direct methods
.method public constructor <init>(Ljava/io/IOException;)V
    .registers 3

    const-string v0, "Malformed data"

    invoke-direct {p0, v0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

###### Class fe.e.c (fe.e$c)
.class public final Lfe/e$c;
.super Lfe/e;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "c"
.end annotation


# static fields
.field public static final synthetic a:I

###### Class fe.e.d (fe.e$d)
.class public final Lfe/e$d;
.super Lfe/e;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "d"
.end annotation


# direct methods
.method public constructor <init>(Ljava/security/spec/InvalidKeySpecException;)V
    .registers 3

    const-string v0, "Invalid key spec"

    invoke-direct {p0, v0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method
