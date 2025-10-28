import 'package:flutter/material.dart';
import 'package:pokecard_dex/pokemon_cards/domain/entities/pokemon_card.dart';

class CardDetailPage extends StatelessWidget {
  const CardDetailPage({required this.card, super.key});

  final PokemonCard card;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(card.name)),
      body: CardDetailView(card: card),
    );
  }
}

class CardDetailView extends StatefulWidget {
  const CardDetailView({required this.card, super.key});

  final PokemonCard card;

  @override
  State<CardDetailView> createState() => _CardDetailViewState();
}

class _CardDetailViewState extends State<CardDetailView> {
  bool _isFront = true;

  void _flipCard() {
    setState(() {
      _isFront = !_isFront;
    });
  }

  @override
  Widget build(BuildContext context) {
    const cardBackUrl =
        'https://images-wixmp-ed30a86b8c4ca887773594c2.wixmp.com/f/4722c13c-a31f-41ed-8268-d0699030a5e4/da35y5z-295a8387-6469-46ab-8153-4b31103453d5.png/v1/fill/w_1024,h_1426,strp/pokemon_card_backside_in_high_resolution_by_atomicmonkeytcg_da35y5z-fullview.png?token=eyJ0eXAiOiJKV1QiLCJhbGciOiJIZzI1NiJ9.eyJzdWIiOiJ1cm46YXBwOjdlMGQxODg5ODIyNjQzNzNhNWYwZDQxNWVhMGQyNmUwIiwiaXNzIjoidXJuOmFwcDo3ZTBkMTg4OTgyMjY0MzczYTVmMGQ0MTVlYTBkMjZlMCIsIm9iaiI6W1t7ImhlaWdodCI6Ijw9MTQyNiIsInBhdGgiOiJcL2ZcLzQ3MjJjMTNjLWEzMWYtNDFlZC04MjY4LWQwNjk5MDMwYTVlNFwvZGEzNXk1ei0yOTVhODM4Ny02NDY5LTQ2YWItODE1My00YjMxMTAzNDUzZDUucG5nIiwid2lkdGgiOiI8PTEwMjQifV1dLCJhdWQiOlsidXJuOnNlcnZpY2U6aW1hZ2Uub3BlcmF0aW9ucyJdfQ.xR1_oN8B4_aA9a2zVd5p-i-1-s_Uj3gXJ4a-5aZtJ1I';

    return GestureDetector(
      onTap: _flipCard,
      child: Center(
        child: SingleChildScrollView(
          child: FittedBox(
            child: Image.network(
              _isFront ? widget.card.imageUrl : cardBackUrl,
              loadingBuilder: (context, child, progress) {
                if (progress == null) return child;
                return const Center(child: CircularProgressIndicator());
              },
              errorBuilder: (context, error, stackTrace) {
                return const Icon(Icons.error);
              },
            ),
          ),
        ),
      ),
    );
  }
}
