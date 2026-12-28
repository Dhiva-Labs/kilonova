# WorkManager keeps its jobs in a Room database. Room creates the generated
# class (WorkDatabase_Impl) by name, through its empty constructor. Room's own
# rule keeps the class but not the constructor, so R8 removed it and the
# release app crashed at startup.
-keep class * extends androidx.room.RoomDatabase { <init>(); }
