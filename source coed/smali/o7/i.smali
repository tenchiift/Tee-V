###### Class o7.i (o7.i)
.class public final Lo7/i;
.super Ljava/lang/Object;


# static fields
.field public static final a:Lr7/a$f;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lr7/a$f<",
            "Lo7/h0;",
            ">;"
        }
    .end annotation
.end field

.field public static final b:Lr7/a$f;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lr7/a$f<",
            "Lcom/google/android/gms/internal/cast/e0;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lr7/a$f;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lo7/i;->a:Lr7/a$f;

    new-instance v0, Lr7/a$f;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lo7/i;->b:Lr7/a$f;

    :try_start_e
    const-string v0, "UTF-8"

    invoke-static {v0}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;
    :try_end_13
    .catch Ljava/nio/charset/IllegalCharsetNameException; {:try_start_e .. :try_end_13} :catch_13
    .catch Ljava/nio/charset/UnsupportedCharsetException; {:try_start_e .. :try_end_13} :catch_13

    :catch_13
    const-string v0, "com.google.cast.multizone"

    const-string v1, "urn:x-cast:"

    invoke-virtual {v1, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    return-void
.end method
