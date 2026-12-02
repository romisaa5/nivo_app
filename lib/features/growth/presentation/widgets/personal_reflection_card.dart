import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nivo/core/helpers/extensions.dart';
import 'package:nivo/core/theme/app_texts/app_text_styles.dart';
import 'package:nivo/core/theme/nvio_palette.dart';
import 'package:nivo/core/widgets/bouncy_tap.dart';
import 'package:nivo/core/widgets/nvio_card.dart';
import 'package:nivo/core/widgets/nvio_chip.dart';
import 'package:nivo/features/growth/data/models/reflection_note_model.dart';
import 'package:nivo/features/growth/presentation/widgets/reflection_note_tile.dart';
import 'package:nivo/generated/l10n.dart';

/// Card for locally saved personal reflection notes with a 400-char composer
/// and smoothly animated recent notes list.
class PersonalReflectionCard extends StatefulWidget {
  const PersonalReflectionCard({
    super.key,
    required this.notes,
    required this.onSaveNote,
    required this.onDeleteNote,
  });

  final List<ReflectionNoteModel> notes;
  final ValueChanged<String> onSaveNote;
  final ValueChanged<String> onDeleteNote;

  @override
  State<PersonalReflectionCard> createState() => _PersonalReflectionCardState();
}

class _PersonalReflectionCardState extends State<PersonalReflectionCard> {
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _submit() {
    final text = _controller.text.trim();
    if (text.isEmpty) return;
    _controller.clear();
    FocusManager.instance.primaryFocus?.unfocus();
    widget.onSaveNote(text);
  }

  @override
  Widget build(BuildContext context) {
    final palette = NvioPalette.of(context);
    final s = S.of(context);
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    final disableAnimations = MediaQuery.disableAnimationsOf(context);
    final visibleNotes = widget.notes.take(3).toList();

    return NvioCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  s.growthReflectionTitle,
                  style: AppTextStyles.font18Bold.copyWith(
                    color: palette.titleColor,
                    letterSpacing: isRtl ? 0 : null,
                  ),
                ),
              ),
              8.w.pw,
              NvioChip(
                label: s.growthReflectionLocalChip,
                icon: Icons.lock_outline_rounded,
                variant: NvioChipVariant.neutral,
              ),
            ],
          ),
          14.h.ph,
          TextField(
            controller: _controller,
            maxLength: 400,
            minLines: 3,
            maxLines: 5,
            onTapOutside: (_) => FocusManager.instance.primaryFocus?.unfocus(),
            cursorColor: palette.accentLight,
            style: AppTextStyles.font14Regular.copyWith(
              color: palette.titleColor,
              height: 1.5,
              letterSpacing: isRtl ? 0 : null,
            ),
            decoration: InputDecoration(
              filled: true,
              fillColor: palette.elevatedSurface,
              hintText: s.growthReflectionHint,
              hintStyle: AppTextStyles.font13Regular.copyWith(
                color: palette.mutedColor,
                letterSpacing: isRtl ? 0 : null,
              ),
              counterStyle: AppTextStyles.font12Regular.copyWith(
                color: palette.mutedColor,
              ),
              contentPadding: EdgeInsets.all(14.w),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16.r),
                borderSide: BorderSide(color: palette.elevatedBorder, width: 1.w),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16.r),
                borderSide: BorderSide(color: palette.accentLight, width: 1.3.w),
              ),
            ),
          ),
          10.h.ph,
          ValueListenableBuilder<TextEditingValue>(
            valueListenable: _controller,
            builder: (context, value, _) {
              final canSave = value.text.trim().isNotEmpty;
              return AnimatedOpacity(
                duration: disableAnimations
                    ? Duration.zero
                    : const Duration(milliseconds: 180),
                opacity: canSave ? 1.0 : 0.45,
                child: Align(
                  alignment: AlignmentDirectional.centerEnd,
                  child: BouncyTap(
                    onTap: canSave ? _submit : null,
                    child: Container(
                      height: 40.h,
                      padding: EdgeInsets.symmetric(horizontal: 22.w),
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: palette.accentPrimary,
                        borderRadius: BorderRadius.circular(100.r),
                      ),
                      child: Text(
                        s.growthReflectionSaveButton,
                        style: AppTextStyles.font14Bold.copyWith(
                          color: palette.onAccent,
                          letterSpacing: isRtl ? 0 : null,
                        ),
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
          14.h.ph,
          AnimatedSize(
            duration: disableAnimations
                ? Duration.zero
                : const Duration(milliseconds: 280),
            curve: Curves.easeOutCubic,
            alignment: AlignmentDirectional.topCenter,
            child: visibleNotes.isEmpty
                ? Text(
                    s.growthReflectionEmpty,
                    style: AppTextStyles.font13Regular.copyWith(
                      color: palette.mutedColor,
                      height: 1.45,
                      letterSpacing: isRtl ? 0 : null,
                    ),
                  )
                : Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      for (int i = 0; i < visibleNotes.length; i++) ...[
                        ReflectionNoteTile(
                          key: ValueKey<String>(visibleNotes[i].id),
                          note: visibleNotes[i],
                          onDelete: () => widget.onDeleteNote(visibleNotes[i].id),
                        ),
                        if (i < visibleNotes.length - 1) 10.h.ph,
                      ],
                    ],
                  ),
          ),
        ],
      ),
    );
  }
}
