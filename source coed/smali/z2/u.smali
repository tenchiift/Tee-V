###### Class z2.u (z2.u)
.class public final Lz2/u;
.super Ljava/lang/Object;


# static fields
.field public static final a:Lvd/h;

.field public static final b:Lvd/h;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    new-instance v0, Lvd/h;

    sget-object v1, Lxc/a;->b:Ljava/nio/charset/Charset;

    const-string v2, "<svg"

    invoke-virtual {v2, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v1

    invoke-direct {v0, v1}, Lvd/h;-><init>([B)V

    iput-object v2, v0, Lvd/h;->c:Ljava/lang/String;

    sput-object v0, Lz2/u;->a:Lvd/h;

    new-instance v0, Lvd/h;

    sget-object v1, Lxc/a;->b:Ljava/nio/charset/Charset;

    const-string v2, "<"

    invoke-virtual {v2, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v1

    invoke-direct {v0, v1}, Lvd/h;-><init>([B)V

    iput-object v2, v0, Lvd/h;->c:Ljava/lang/String;

    sput-object v0, Lz2/u;->b:Lvd/h;

    return-void
.end method
