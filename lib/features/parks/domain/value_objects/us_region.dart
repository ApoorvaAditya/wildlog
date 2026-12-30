import 'package:fpdart/fpdart.dart';

/// A US state, the District of Columbia or an inhabited territory: the
/// places a US park can lie in.
///
/// A closed set, so a park can never name a region that does not exist.
/// [code] is the two-letter USPS code used in data files.
enum UsRegion {
  /// Alabama.
  alabama('AL'),

  /// Alaska.
  alaska('AK'),

  /// Arizona.
  arizona('AZ'),

  /// Arkansas.
  arkansas('AR'),

  /// California.
  california('CA'),

  /// Colorado.
  colorado('CO'),

  /// Connecticut.
  connecticut('CT'),

  /// Delaware.
  delaware('DE'),

  /// The District of Columbia.
  districtOfColumbia('DC'),

  /// Florida.
  florida('FL'),

  /// Georgia.
  georgia('GA'),

  /// Hawaii.
  hawaii('HI'),

  /// Idaho.
  idaho('ID'),

  /// Illinois.
  illinois('IL'),

  /// Indiana.
  indiana('IN'),

  /// Iowa.
  iowa('IA'),

  /// Kansas.
  kansas('KS'),

  /// Kentucky.
  kentucky('KY'),

  /// Louisiana.
  louisiana('LA'),

  /// Maine.
  maine('ME'),

  /// Maryland.
  maryland('MD'),

  /// Massachusetts.
  massachusetts('MA'),

  /// Michigan.
  michigan('MI'),

  /// Minnesota.
  minnesota('MN'),

  /// Mississippi.
  mississippi('MS'),

  /// Missouri.
  missouri('MO'),

  /// Montana.
  montana('MT'),

  /// Nebraska.
  nebraska('NE'),

  /// Nevada.
  nevada('NV'),

  /// New Hampshire.
  newHampshire('NH'),

  /// New Jersey.
  newJersey('NJ'),

  /// New Mexico.
  newMexico('NM'),

  /// New York.
  newYork('NY'),

  /// North Carolina.
  northCarolina('NC'),

  /// North Dakota.
  northDakota('ND'),

  /// Ohio.
  ohio('OH'),

  /// Oklahoma.
  oklahoma('OK'),

  /// Oregon.
  oregon('OR'),

  /// Pennsylvania.
  pennsylvania('PA'),

  /// Rhode Island.
  rhodeIsland('RI'),

  /// South Carolina.
  southCarolina('SC'),

  /// South Dakota.
  southDakota('SD'),

  /// Tennessee.
  tennessee('TN'),

  /// Texas.
  texas('TX'),

  /// Utah.
  utah('UT'),

  /// Vermont.
  vermont('VT'),

  /// Virginia.
  virginia('VA'),

  /// Washington.
  washington('WA'),

  /// West Virginia.
  westVirginia('WV'),

  /// Wisconsin.
  wisconsin('WI'),

  /// Wyoming.
  wyoming('WY'),

  /// American Samoa.
  americanSamoa('AS'),

  /// Guam.
  guam('GU'),

  /// The Northern Mariana Islands.
  northernMarianaIslands('MP'),

  /// Puerto Rico.
  puertoRico('PR'),

  /// The US Virgin Islands.
  virginIslands('VI');

  new(this.code);

  /// Two-letter USPS code, as written in data files. Pinned by tests: it is
  /// a wire format.
  final String code;

  /// The region whose [code] is [input], or `None`.
  static Option<UsRegion> fromCode(String input) =>
      Option.fromNullable(_byCode[input]);

  static final Map<String, UsRegion> _byCode = {
    for (final region in values) region.code: region,
  };
}
