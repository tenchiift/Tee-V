###### Class je.c (je.c)
.class public Lje/c;
.super Ljava/lang/Object;


# static fields
.field public static final b:Lje/c;


# instance fields
.field public final a:Lke/c;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    new-instance v0, Lje/c;

    new-instance v1, Lke/c;

    sget-object v2, Lyd/a;->g:Lzd/b;

    invoke-direct {v1, v2}, Lke/c;-><init>(Lk7/c;)V

    invoke-direct {v0, v1}, Lje/c;-><init>(Lke/c;)V

    sput-object v0, Lje/c;->b:Lje/c;

    return-void
.end method

.method public constructor <init>(Lke/c;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lje/c;->a:Lke/c;

    return-void
.end method


# virtual methods
.method public a(Lce/b;)Lje/d;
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

    iget-object v0, p0, Lje/c;->a:Lke/c;

    invoke-virtual {v0, p1}, Lyd/a;->g(Lce/b;)Lee/c;

    move-result-object v0

    new-instance v1, Lje/d;

    const/4 v2, 0x0

    invoke-direct {v1, p1, v0, v2}, Lje/d;-><init>(Lce/b;Lee/c;Ljava/util/Set;)V

    return-object v1
.end method
