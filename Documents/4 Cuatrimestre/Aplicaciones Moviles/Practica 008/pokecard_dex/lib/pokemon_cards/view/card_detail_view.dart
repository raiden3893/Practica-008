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
        'https://www.nicepng.com/png/full/1-12800_pokemon-card-back-png-pokemon-card-backside.png';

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
