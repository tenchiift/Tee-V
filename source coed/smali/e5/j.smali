###### Class e5.j (e5.j)
.class public final synthetic Le5/j;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Le5/l$a;

.field public final synthetic b:Ljava/lang/String;

.field public final synthetic c:J

.field public final synthetic d:J


# direct methods
.method public synthetic constructor <init>(Le5/l$a;Ljava/lang/String;JJ)V
    .registers 7

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Le5/j;->a:Le5/l$a;

    iput-object p2, p0, Le5/j;->b:Ljava/lang/String;

    iput-wide p3, p0, Le5/j;->c:J

    iput-wide p5, p0, Le5/j;->d:J

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 8

    iget-object v0, p0, Le5/j;->a:Le5/l$a;

    iget-object v1, v0, Le5/l$a;->b:Le5/l;

    sget v0, Ld7/j0;->a:I

    iget-wide v2, p0, Le5/j;->c:J

    iget-wide v4, p0, Le5/j;->d:J

    iget-object v6, p0, Le5/j;->b:Ljava/lang/String;

    invoke-interface/range {v1 .. v6}, Le5/l;->D(JJLjava/lang/String;)V

    return-void
.end method
