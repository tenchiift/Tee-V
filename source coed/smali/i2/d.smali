###### Class i2.d (i2.d)
.class public final Li2/d;
.super Ljava/lang/Object;


# instance fields
.field public final a:[Li2/e;

.field public final b:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;[Li2/e;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Li2/d;->b:Ljava/lang/String;

    iput-object p2, p0, Li2/d;->a:[Li2/e;

    return-void
.end method

.method public constructor <init>([B[Li2/e;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-static {p1}, Lj$/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    const/4 p1, 0x0

    iput-object p1, p0, Li2/d;->b:Ljava/lang/String;

    iput-object p2, p0, Li2/d;->a:[Li2/e;

    return-void
.end method
