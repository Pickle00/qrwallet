/// Bundled SVG icons exported from the design. Each file is exported at the
/// size the design uses it, so [size] is the icon's natural size.
enum AppIcons {
  back22('back_22', 22),
  chevron18('chevron_18', 18),
  clock18('clock_18', 18),
  copy16('copy_16', 16),
  copy18('copy_18', 18),
  download18('download_18', 18),
  image18('image_18', 18),
  image20('image_20', 20),
  info16('info_16', 16),
  link16('link_16', 16),
  link20('link_20', 20),
  lock18('lock_18', 18),
  lock40('lock_40', 40),
  more20('more_20', 20),
  pin12('pin_12', 12),
  pin16('pin_16', 16),
  pin20('pin_20', 20),
  plus22('plus_22', 22),
  scan18('scan_18', 18),
  scan20('scan_20', 20),
  search20('search_20', 20),
  shield18('shield_18', 18),
  share18('share_18', 18),
  sliders20('sliders_20', 20),
  sun15('sun_15', 15),
  sun18('sun_18', 18),
  trash18('trash_18', 18),
  type20('type_20', 20),
  upload18('upload_18', 18),
  x18('x_18', 18),
  x20('x_20', 20),
  zap20('zap_20', 20);

  const AppIcons(this._file, this.size);

  final String _file;
  final double size;

  String get assetPath => 'assets/icons/$_file.svg';
}
