###### Class ff.i (ff.i)
.class public interface abstract Lff/i;
.super Ljava/lang/Object;


# virtual methods
.method public abstract getContentLength()J
.end method

.method public abstract getContentType()Ljava/lang/String;
.end method

.method public abstract writeTo(Ljava/io/OutputStream;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

###### Class ff.i.a (ff.i$a)
.class public final Lff/i$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# direct methods
.method static constructor <clinit>()V
    .registers 0

    return-void
.end method

.method public static a(Ljava/lang/String;Ljava/lang/String;)Lff/a;
    .registers 4

    sget-object v0, Lxc/a;->b:Ljava/nio/charset/Charset;

    new-instance v1, Lff/a;

    invoke-virtual {p1, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    invoke-direct {v1, p0, p1}, Lff/a;-><init>(Ljava/lang/String;[B)V

    return-object v1
.end method
