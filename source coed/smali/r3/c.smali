###### Class r3.c (r3.c)
.class public final Lr3/c;
.super Ljava/lang/Object;

# interfaces
.implements Lu9/d;


# static fields
.field public static final a:Lr3/c;

.field public static final b:Lu9/c;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lr3/c;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lr3/c;->a:Lr3/c;

    const-string v0, "logRequest"

    invoke-static {v0}, Lu9/c;->a(Ljava/lang/String;)Lu9/c;

    move-result-object v0

    sput-object v0, Lr3/c;->b:Lu9/c;

    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/Object;Lv9/e;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    check-cast p1, Lr3/o;

    sget-object v0, Lr3/c;->b:Lu9/c;

    invoke-virtual {p1}, Lr3/o;->a()Ljava/util/List;

    move-result-object p1

    invoke-interface {p2, v0, p1}, Lu9/e;->c(Lu9/c;Ljava/lang/Object;)Lv9/e;

    return-void
.end method
