import 'package:nivo/generated/l10n.dart';

enum NevoChatMode { auto, listen, reflect, guide, organize, resources }

extension NevoChatModeLabel on NevoChatMode {
  String label(S s) => switch (this) {
        NevoChatMode.auto => s.nevoModeAuto,
        NevoChatMode.listen => s.nevoModeListen,
        NevoChatMode.reflect => s.nevoModeReflect,
        NevoChatMode.guide => s.nevoModeGuide,
        NevoChatMode.organize => s.nevoModeOrganize,
        NevoChatMode.resources => s.nevoModeResources,
      };
}
