import 'base.dart';
import 'package:pet/zones/pages/home.dart';
import 'package:pet/zones/pages/profile.dart';
import 'package:pet/zones/pages/settings.dart';
import 'package:pet/zones/pages/shop.dart';
import 'package:pet/zones/pages/feeding_minigame.dart';
import 'package:pet/zones/pages/water_minigame.dart';
import 'package:pet/zones/pages/petting_minigame.dart';

Zone home = Zone(HomeHeader(), HomeContent(), HomeNavbar());
Zone profile = Zone(ProfileHeader(), ProfileContent(), ProfileNavbar());
Zone settings = Zone(SettingsHeader(), SettingsContent(), SettingsNavbar());
Zone shop = Zone(ShopHeader(), ShopContent(), ShopNavbar());
Zone feedingMG = Zone(FeedingMGHeader(), FeedingMGContent(), FeedingMGNavbar());
Zone watergMG = Zone(WaterMGHeader(), WaterMGContent(), WaterMGNavbar());
Zone pettingMG = Zone(PettingMGHeader(), PettingMGContent(), PettingMGNavbar());
