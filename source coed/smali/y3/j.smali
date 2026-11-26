###### Class y3.j (y3.j)
.class public final synthetic Ly3/j;
.super Ljava/lang/Object;

# interfaces
.implements Ly3/l$a;


# static fields
.field public static final a:Ly3/j;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Ly3/j;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Ly3/j;->a:Ly3/j;

    return-void
.end method


# virtual methods
.method public final a(Landroid/database/sqlite/SQLiteDatabase;)V
    .registers 3

    sget-object v0, Ly3/l;->c:Ljava/util/List;

    const-string v0, "ALTER TABLE events ADD COLUMN payload_encoding TEXT"

    invoke-virtual {p1, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    return-void
.end method
