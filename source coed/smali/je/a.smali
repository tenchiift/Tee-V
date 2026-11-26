###### Class je.a (je.a)
.class public final Lje/a;
.super Lje/c;


# static fields
.field public static final d:Lje/a;


# instance fields
.field public final c:Lfe/b;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lje/a;

    invoke-direct {v0}, Lje/a;-><init>()V

    sput-object v0, Lje/a;->d:Lje/a;

    return-void
.end method

.method public constructor <init>()V
    .registers 3

    new-instance v0, Lfe/b;

    new-instance v1, Lzd/b;

    invoke-direct {v1}, Lzd/b;-><init>()V

    invoke-direct {v0, v1}, Lfe/b;-><init>(Lzd/b;)V

    invoke-direct {p0, v0}, Lje/c;-><init>(Lke/c;)V

    iput-object v0, p0, Lje/a;->c:Lfe/b;

    new-instance v0, Lfe/b;

    new-instance v1, Lzd/b;

    invoke-direct {v1}, Lzd/b;-><init>()V

    invoke-direct {v0, v1}, Lfe/b;-><init>(Lzd/b;)V

    sget-object v1, Lke/c$c;->c:Lke/c$c;

    iput-object v1, v0, Lke/c;->l:Lke/c$c;

    new-instance v0, Lfe/b;

    new-instance v1, Lzd/b;

    invoke-direct {v1}, Lzd/b;-><init>()V

    invoke-direct {v0, v1}, Lfe/b;-><init>(Lzd/b;)V

    sget-object v1, Lke/c$c;->b:Lke/c$c;

    iput-object v1, v0, Lke/c;->l:Lke/c$c;

    return-void
.end method


# virtual methods
.method public final a(Lce/b;)Lje/d;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<D:",
            "Lle/h;",
            ">(",
            "Lce/b;",
            ")",
            "Lje/d<",
            "TD;>;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lje/a;->c:Lfe/b;

    invoke-virtual {v0, p1}, Lfe/b;->i(Lce/b;)Lfe/c;

    move-result-object v0

    iget-object v1, v0, Lfe/c;->b:Ljava/util/Set;

    new-instance v2, Lje/d;

    iget-object v0, v0, Lfe/c;->a:Lee/c;

    invoke-direct {v2, p1, v0, v1}, Lje/d;-><init>(Lce/b;Lee/c;Ljava/util/Set;)V

    return-object v2
.end method
