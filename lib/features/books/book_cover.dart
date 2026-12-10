import 'package:material_ui/material_ui.dart';

import '../shelves/spine_painter.dart';
import '../shelves/spine_style.dart';

/// A book cover from the web, falling back to a drawn cover in the spine's
/// colors. A missing or blocked cover never looks broken (spec §7.2).
class BookCover extends StatelessWidget {
  const BookCover({
    super.key,
    required this.title,
    this.coverUrl,
    this.author,
    this.spine,
    this.width = 56,
  });

  final String title;
  final String? coverUrl;
  final String? author;
  final SpineStyle? spine;
  final double width;

  double get height => width * 1.5;

  @override
  Widget build(BuildContext context) {
    final fallback = GeneratedCover(
      title: title,
      author: author,
      style: spine ?? SpineStyle.fromTitle(title),
      width: width,
    );
    final url = coverUrl;
    return ExcludeSemantics(
      child: ClipRRect(
        borderRadius: BorderRadius.circular(6),
        child: SizedBox(
          width: width,
          height: height,
          child: url == null
              ? fallback
              : Image.network(
                  url,
                  width: width,
                  height: height,
                  fit: BoxFit.cover,
                  webHtmlElementStrategy: WebHtmlElementStrategy.prefer,
                  errorBuilder: (_, _, _) => fallback,
                  loadingBuilder: (context, child, progress) =>
                      progress == null ? child : fallback,
                ),
        ),
      ),
    );
  }
}

/// A simple drawn front cover: spine color, a frame and the title.
class GeneratedCover extends StatelessWidget {
  const GeneratedCover({
    super.key,
    required this.title,
    required this.style,
    this.author,
    this.width = 56,
  });

  final String title;
  final String? author;
  final SpineStyle style;
  final double width;

  @override
  Widget build(BuildContext context) {
    final bg = spineColor(style);
    final ink = spineInk(bg);
    final small = width < 70;
    return Container(
      width: width,
      height: width * 1.5,
      color: bg,
      padding: EdgeInsets.all(width * 0.08),
      child: DecoratedBox(
        decoration: BoxDecoration(
          border: Border.all(color: ink.withValues(alpha: 0.6), width: 1),
          borderRadius: BorderRadius.circular(3),
        ),
        child: Padding(
          padding: EdgeInsets.all(width * 0.06),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.spa_rounded,
                size: width * 0.22,
                color: ink.withValues(alpha: 0.8),
              ),
              SizedBox(height: width * 0.05),
              Flexible(
                child: Text(
                  title,
                  textAlign: TextAlign.center,
                  maxLines: small ? 3 : 4,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: ink,
                    fontSize: (width * 0.13).clamp(7.0, 18.0),
                    fontWeight: FontWeight.w700,
                    fontFamily: 'serif',
                    height: 1.15,
                  ),
                ),
              ),
              if (author != null && !small) ...[
                SizedBox(height: width * 0.04),
                Text(
                  author!,
                  textAlign: TextAlign.center,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: ink.withValues(alpha: 0.85),
                    fontSize: (width * 0.09).clamp(7.0, 13.0),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
