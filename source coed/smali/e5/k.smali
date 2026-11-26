###### Class e5.k (e5.k)
.class public final synthetic Le5/k;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Le5/l$a;

.field public final synthetic b:J


# direct methods
.method public synthetic constructor <init>(Le5/l$a;J)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Le5/k;->a:Le5/l$a;

    iput-wide p2, p0, Le5/k;->b:J

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    iget-object v0, p0, Le5/k;->a:Le5/l$a;

    iget-object v0, v0, Le5/l$a;->b:Le5/l;

    sget v1, Ld7/j0;->a:I

    iget-wide v1, p0, Le5/k;->b:J

    invoke-interface {v0, v1, v2}, Le5/l;->y(J)V

    return-void
.end method
