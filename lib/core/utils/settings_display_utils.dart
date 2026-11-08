/// Second line of the "Protected entries" row.
String protectedEntriesSubtitle(int count) => switch (count) {
  0 => 'No protected entries',
  1 => '1 entry needs biometrics',
  _ => '$count entries need biometrics',
};
