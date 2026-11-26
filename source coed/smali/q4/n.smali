###### Class q4.n (q4.n)
.class public final Lq4/n;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Ljava/io/IOException;

.field public final synthetic b:Lq4/p;


# direct methods
.method public constructor <init>(Lq4/p;Ljava/io/IOException;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lq4/n;->b:Lq4/p;

    iput-object p2, p0, Lq4/n;->a:Ljava/io/IOException;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    iget-object v0, p0, Lq4/n;->b:Lq4/p;

    iget-object v1, v0, Lq4/p;->h:Lq4/p$a;

    iget v0, v0, Lq4/p;->e:I

    iget-object v2, p0, Lq4/n;->a:Ljava/io/IOException;

    invoke-interface {v1, v0, v2}, Le4/a;->p(ILjava/io/IOException;)V

    return-void
.end method
