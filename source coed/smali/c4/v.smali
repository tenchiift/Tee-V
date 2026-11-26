###### Class c4.v (c4.v)
.class public final Lc4/v;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Ljava/lang/String;

.field public final synthetic b:J

.field public final synthetic c:J

.field public final synthetic d:Lc4/w;


# direct methods
.method public constructor <init>(Lc4/w;Ljava/lang/String;JJ)V
    .registers 7

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lc4/v;->d:Lc4/w;

    iput-object p2, p0, Lc4/v;->a:Ljava/lang/String;

    iput-wide p3, p0, Lc4/v;->b:J

    iput-wide p5, p0, Lc4/v;->c:J

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 8

    iget-object v0, p0, Lc4/v;->d:Lc4/w;

    iget-object v1, v0, Lc4/w;->n:Lc4/w$b;

    iget-wide v2, p0, Lc4/v;->b:J

    iget-wide v4, p0, Lc4/v;->c:J

    iget-object v6, p0, Lc4/v;->a:Ljava/lang/String;

    invoke-interface/range {v1 .. v6}, Lc4/w$b;->c(JJLjava/lang/String;)V

    return-void
.end method
