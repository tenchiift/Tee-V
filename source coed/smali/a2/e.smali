###### Class a2.e (a2.e)
.class public final La2/e;
.super La2/d;


# instance fields
.field public final b:Landroid/database/sqlite/SQLiteStatement;


# direct methods
.method public constructor <init>(Landroid/database/sqlite/SQLiteStatement;)V
    .registers 2

    invoke-direct {p0, p1}, La2/d;-><init>(Landroid/database/sqlite/SQLiteProgram;)V

    iput-object p1, p0, La2/e;->b:Landroid/database/sqlite/SQLiteStatement;

    return-void
.end method


# virtual methods
.method public final i()V
    .registers 2

    iget-object v0, p0, La2/e;->b:Landroid/database/sqlite/SQLiteStatement;

    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteStatement;->executeUpdateDelete()I

    return-void
.end method
