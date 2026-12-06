import 'package:booktrackerv2/class/livro.dart';
import 'package:booktrackerv2/redux/build_context_extension.dart';
import 'package:booktrackerv2/redux/selectors.dart';
import 'package:booktrackerv2/util/app_constants.dart';
import 'package:booktrackerv2/widgets/capa_livro.dart';
import 'package:booktrackerv2/widgets/modal_opcoes_livro.dart';
import 'package:flutter/material.dart';

class CardLivroGrid extends StatelessWidget {
  final Livro livro;
  final VoidCallback? onTap;

  const CardLivroGrid({
    Key? key,
    required this.livro,
    this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final BorderRadius cardBorder = BorderRadius.circular(AppConstants.cardGridBorderRadius);
    final showPages = context.select(
      (state) => selectParameterValueByKeyAsBoolean(
        state,
        AppConstants.showPagesOnGridCoverAppParameter,
        defaultValue: false,
      ),
    );
    final bool hasPages = livro.numPaginas != null && livro.numPaginas! > 0;

    return Card(
      color: theme.colorScheme.surfaceContainer,
      shape: RoundedRectangleBorder(
        borderRadius: cardBorder,
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap ?? () => ModalOpcoesLivro.show(context, livro, isGrid: true),
        child: Stack(
          fit: StackFit.expand,
          children: [
            CapaLivro(
              capa: livro.capa,
              borderRadius: cardBorder,
              width: double.infinity,
              height: double.infinity,
            ),
            if (showPages && hasPages)
              Positioned(
                right: 6,
                bottom: 6,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                  decoration: BoxDecoration(
                    color: theme.colorScheme.secondaryContainer.withValues(alpha: 0.9),
                    borderRadius: BorderRadius.circular(25),
                  ),
                  child: Text(
                    '${livro.numPaginas} p.',
                    style: theme.textTheme.labelSmall?.copyWith(
                      color: theme.colorScheme.onSecondaryContainer,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
