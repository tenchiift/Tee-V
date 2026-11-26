###### Class e6.c (e6.c)
.class public final Le6/c;
.super Ljava/lang/Object;

# interfaces
.implements Lc7/z$a;


# instance fields
.field public final a:Lc7/z$a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lc7/z$a<",
            "+TT;>;"
        }
    .end annotation
.end field

.field public final b:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/google/android/exoplayer2/offline/StreamKey;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lc7/z$a;Ljava/util/List;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lc7/z$a<",
            "+TT;>;",
            "Ljava/util/List<",
            "Lcom/google/android/exoplayer2/offline/StreamKey;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Le6/c;->a:Lc7/z$a;

    iput-object p2, p0, Le6/c;->b:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public final a(Landroid/net/Uri;Lc7/k;)Ljava/lang/Object;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Le6/c;->a:Lc7/z$a;

    invoke-interface {v0, p1, p2}, Lc7/z$a;->a(Landroid/net/Uri;Lc7/k;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Le6/b;

    iget-object p2, p0, Le6/c;->b:Ljava/util/List;

    invoke-interface {p2}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_11

    return-object p1

    :cond_11
    invoke-interface {p1, p2}, Le6/b;->a(Ljava/util/List;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Le6/b;

    return-object p1
.end method
