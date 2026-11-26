###### Class l6.h (l6.h)
.class public interface abstract Ll6/h;
.super Ljava/lang/Object;


# static fields
.field public static final a:Ll6/d;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Ll6/d;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ll6/d;-><init>(I)V

    sput-object v0, Ll6/h;->a:Ll6/d;

    return-void
.end method


# virtual methods
.method public abstract a(Landroid/net/Uri;Lcom/google/android/exoplayer2/Format;Ljava/util/List;Ld7/g0;Ljava/util/Map;Ll5/e;)Ll6/b;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method
