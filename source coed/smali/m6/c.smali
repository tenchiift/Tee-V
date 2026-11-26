###### Class m6.c (m6.c)
.class public final Lm6/c;
.super Ljava/lang/Object;

# interfaces
.implements Lm6/h;


# instance fields
.field public final a:Lm6/h;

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
.method public constructor <init>(Lm6/a;Ljava/util/List;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lm6/c;->a:Lm6/h;

    iput-object p2, p0, Lm6/c;->b:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public final a(Lm6/d;Lm6/e;)Lc7/z$a;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lm6/d;",
            "Lm6/e;",
            ")",
            "Lc7/z$a<",
            "Lm6/f;",
            ">;"
        }
    .end annotation

    new-instance v0, Le6/c;

    iget-object v1, p0, Lm6/c;->a:Lm6/h;

    invoke-interface {v1, p1, p2}, Lm6/h;->a(Lm6/d;Lm6/e;)Lc7/z$a;

    move-result-object p1

    iget-object p2, p0, Lm6/c;->b:Ljava/util/List;

    invoke-direct {v0, p1, p2}, Le6/c;-><init>(Lc7/z$a;Ljava/util/List;)V

    return-object v0
.end method

.method public final b()Lc7/z$a;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lc7/z$a<",
            "Lm6/f;",
            ">;"
        }
    .end annotation

    new-instance v0, Le6/c;

    iget-object v1, p0, Lm6/c;->a:Lm6/h;

    invoke-interface {v1}, Lm6/h;->b()Lc7/z$a;

    move-result-object v1

    iget-object v2, p0, Lm6/c;->b:Ljava/util/List;

    invoke-direct {v0, v1, v2}, Le6/c;-><init>(Lc7/z$a;Ljava/util/List;)V

    return-object v0
.end method
