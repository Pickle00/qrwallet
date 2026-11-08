/// Emoji bundled with the app so the picker works offline.
class EmojiItem {
  const EmojiItem(this.char, this.keywords);

  final String char;
  final List<String> keywords;
}

class EmojiSection {
  const EmojiSection({required this.title, required this.items});

  final String title;
  final List<EmojiItem> items;
}

const List<EmojiSection> emojiSections = [
  EmojiSection(
    title: 'Money & shops',
    items: [
      EmojiItem('💰', ['money', 'bag', 'cash']),
      EmojiItem('💵', ['dollar', 'usd', 'cash', 'money']),
      EmojiItem('💴', ['yen', 'cash', 'money']),
      EmojiItem('💶', ['euro', 'cash', 'money']),
      EmojiItem('💷', ['pound', 'gbp', 'cash', 'money']),
      EmojiItem('💳', ['card', 'credit', 'debit', 'payment']),
      EmojiItem('🏦', ['bank', 'building', 'savings']),
      EmojiItem('🏧', ['atm', 'machine', 'withdraw', 'bank']),
      EmojiItem('🪙', ['coin', 'cash', 'money']),
      EmojiItem('💸', ['money', 'flying', 'cash', 'spend']),
      EmojiItem('🧾', ['receipt', 'bill', 'invoice', 'cash']),
      EmojiItem('💎', ['diamond', 'gem', 'jewel']),
      EmojiItem('🏪', ['shop', 'store', 'convenience', 'market']),
      EmojiItem('🛒', ['cart', 'shopping', 'grocery']),
      EmojiItem('🛍️', ['shopping', 'bags', 'mall', 'shop']),
      EmojiItem('🏬', ['department', 'store', 'mall', 'shop']),
      EmojiItem('🏢', ['office', 'building', 'company']),
      EmojiItem('🧧', ['red', 'envelope', 'gift', 'packet']),
      EmojiItem('📈', ['chart', 'growth', 'invest']),
      EmojiItem('🤝', ['handshake', 'deal', 'partner']),
      EmojiItem('🔐', ['lock', 'secure', 'key']),
      EmojiItem('🧮', ['abacus', 'calculator', 'accounts']),
      EmojiItem('🏠', ['home', 'house', 'rent']),
      EmojiItem('🚗', ['car', 'taxi', 'ride']),
    ],
  ),
  EmojiSection(
    title: 'Apps & people',
    items: [
      EmojiItem('📸', ['camera', 'instagram', 'photo']),
      EmojiItem('🎵', ['music', 'tiktok', 'song']),
      EmojiItem('💬', ['chat', 'message', 'whatsapp']),
      EmojiItem('💼', ['briefcase', 'work', 'linkedin', 'job']),
      EmojiItem('📱', ['phone', 'mobile', 'wallet', 'app']),
      EmojiItem('✉️', ['mail', 'email', 'envelope']),
      EmojiItem('📞', ['call', 'phone', 'telephone']),
      EmojiItem('🌐', ['globe', 'web', 'world', 'website', 'internet']),
      EmojiItem('🔗', ['link', 'url', 'chain']),
      EmojiItem('👤', ['person', 'user', 'profile']),
      EmojiItem('👥', ['people', 'group', 'team']),
      EmojiItem('▶️', ['play', 'video', 'youtube']),
      EmojiItem('📺', ['tv', 'television', 'stream']),
      EmojiItem('🎮', ['game', 'gaming']),
      EmojiItem('📷', ['camera', 'photo']),
      EmojiItem('🎧', ['headphones', 'audio']),
      EmojiItem('🗂️', ['files', 'folder', 'documents']),
      EmojiItem('💡', ['idea', 'light', 'bulb']),
      EmojiItem('✈️', ['plane', 'flight', 'travel', 'airline']),
      EmojiItem('🍕', ['pizza', 'food']),
      EmojiItem('☕', ['coffee', 'cafe', 'tea']),
      EmojiItem('❤️', ['heart', 'love', 'favorite']),
      EmojiItem('⭐', ['star', 'favorite']),
      EmojiItem('🎁', ['gift', 'present']),
    ],
  ),
];

/// Category shortcuts above the grid. Each one scrolls to the row that holds
/// its emoji.
const List<String> emojiCategoryTabs = [
  '💰',
  '🏦',
  '📱',
  '🛍️',
  '✈️',
  '🎵',
  '❤️',
];
