###### Class p9.j (p9.j)
.class public final Lp9/j;
.super Ljava/lang/Object;


# instance fields
.field public final a:Lp9/b;

.field public final b:Lp9/i;

.field public final c:I


# direct methods
.method public constructor <init>(Lp9/i;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lp9/j;->b:Lp9/i;

    sget-object p1, Lp9/b$d;->a:Lp9/b$d;

    iput-object p1, p0, Lp9/j;->a:Lp9/b;

    const p1, 0x7fffffff

    iput p1, p0, Lp9/j;->c:I

    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/CharSequence;)Ljava/util/List;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/CharSequence;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v0, p0, Lp9/j;->b:Lp9/i;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v1, Lp9/h;

    invoke-direct {v1, v0, p0, p1}, Lp9/h;-><init>(Lp9/i;Lp9/j;Ljava/lang/CharSequence;)V

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    :goto_12
    invoke-virtual {v1}, Lp9/a;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_20

    invoke-virtual {v1}, Lp9/a;->next()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_12

    :cond_20
    invoke-static {p1}, Lj$/util/DesugarCollections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

###### Class p9.j.a (p9.j$a)
.class public abstract Lp9/j$a;
.super Lp9/a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lp9/a<",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# instance fields
.field public final c:Ljava/lang/CharSequence;

.field public final d:Lp9/b;

.field public e:I

.field public f:I


# direct methods
.method public constructor <init>(Lp9/j;Ljava/lang/CharSequence;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    sget-object v0, Lp9/a$a;->b:Lp9/a$a;

    iput-object v0, p0, Lp9/a;->a:Lp9/a$a;

    const/4 v0, 0x0

    iput v0, p0, Lp9/j$a;->e:I

    iget-object v0, p1, Lp9/j;->a:Lp9/b;

    iput-object v0, p0, Lp9/j$a;->d:Lp9/b;

    iget p1, p1, Lp9/j;->c:I

    iput p1, p0, Lp9/j$a;->f:I

    iput-object p2, p0, Lp9/j$a;->c:Ljava/lang/CharSequence;

    return-void
.end method
