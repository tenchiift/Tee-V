###### Class ah.i1 (ah.i1)
.class public Lah/i1;
.super Ljava/lang/Object;


# instance fields
.field public final a:Ljava/lang/String;

.field public final b:Lpc/p;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lpc/p<",
            "Lah/m1;",
            "Landroid/util/JsonWriter;",
            "Lcc/r;",
            ">;"
        }
    .end annotation
.end field

.field public final c:Lpc/p;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lpc/p<",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;",
            "Landroid/util/JsonReader;",
            "Lcc/r;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/lang/String;Lpc/p;Lpc/p;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lpc/p<",
            "-",
            "Lah/m1;",
            "-",
            "Landroid/util/JsonWriter;",
            "Lcc/r;",
            ">;",
            "Lpc/p<",
            "-",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;-",
            "Landroid/util/JsonReader;",
            "Lcc/r;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lah/i1;->a:Ljava/lang/String;

    iput-object p2, p0, Lah/i1;->b:Lpc/p;

    iput-object p3, p0, Lah/i1;->c:Lpc/p;

    return-void
.end method
