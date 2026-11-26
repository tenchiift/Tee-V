###### Class e4.i (e4.i)
.class public final Le4/i;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Ljava/io/IOException;

.field public final synthetic b:Le4/h;


# direct methods
.method public constructor <init>(Le4/h;Ljava/io/IOException;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Le4/i;->b:Le4/h;

    iput-object p2, p0, Le4/i;->a:Ljava/io/IOException;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    iget-object v0, p0, Le4/i;->b:Le4/h;

    iget-object v1, v0, Le4/h;->j:Le4/h$b;

    iget v0, v0, Le4/h;->b:I

    iget-object v2, p0, Le4/i;->a:Ljava/io/IOException;

    invoke-interface {v1, v0, v2}, Le4/a;->p(ILjava/io/IOException;)V

    return-void
.end method
