/// Encapsulates role-based and ownership permission rules for garden features.
///
/// This is a pure-Dart, stateless class with no framework dependencies.
/// Construct it with the current user's context and call its boolean methods
/// to determine what the user is allowed to do — never leak these checks into
/// individual widget files.
class GardenPermissions {
  /// The authenticated user's UUID.
  final String currentUserId;

  /// Whether the current user has the `coordinator` role for the active garden.
  final bool isCoordinator;

  const GardenPermissions({
    required this.currentUserId,
    required this.isCoordinator,
  });

  // ---------------------------------------------------------------------------
  // Diary Entries
  // ---------------------------------------------------------------------------

  /// Any member can create a new diary entry.
  bool get canCreateDiaryEntry => true;

  /// Coordinators can edit any entry; members can only edit their own.
  bool canModifyDiaryEntry(String? authorId) =>
      isCoordinator || authorId == currentUserId;

  // ---------------------------------------------------------------------------
  // Occurrences
  // ---------------------------------------------------------------------------

  /// Any member can create a new occurrence.
  bool get canCreateOccurrence => true;

  /// Coordinators can edit any occurrence; members can only edit their own.
  bool canModifyOccurrence(String? authorId) =>
      isCoordinator || authorId == currentUserId;

  /// Coordinators can resolve/reopen any occurrence; members can only
  /// resolve/reopen their own.
  bool canResolveOccurrence(String? authorId) =>
      isCoordinator || authorId == currentUserId;

  bool canReturnInventoryRequest(String? volunteerId) =>
      isCoordinator || volunteerId == currentUserId;
}
