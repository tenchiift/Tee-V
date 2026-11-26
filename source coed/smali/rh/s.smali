###### Class rh.s (rh.s)
.class public final Lrh/s;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/l;


# static fields
.field public static final a:Lrh/s;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lrh/s;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lrh/s;->a:Lrh/s;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    check-cast p1, Ljh/j;

    iget-object p1, p1, Ljh/j;->c:Lfg/c;

    iget-object p1, p1, Lfg/c;->a:Ljava/lang/String;

    return-object p1
.end method
