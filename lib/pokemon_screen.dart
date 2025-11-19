import 'package:flutter/material.dart';
import 'pokemon_service.dart';

class PokemonScreen extends StatefulWidget {
  @override
  State<PokemonScreen> createState() => _PokemonScreenState();
}

class _PokemonScreenState extends State<PokemonScreen> {
  String pokemon = '';
  String sprite = '';
  bool loading = false;

  Future<void> getPokemon() async {
    setState(() => loading = true);
    final data = await PokemonService.fetchPokemon((1 + (DateTime.now().millisecondsSinceEpoch % 150)));
    setState(() {
      pokemon = data['name'];
      sprite = data['sprites']['front_default'];
      loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Pokémon API'), centerTitle: true),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (loading) const CircularProgressIndicator()
            else if (sprite.isNotEmpty) ...[              
              Image.network(sprite, height: 150),
              const SizedBox(height: 20),
              Text(pokemon.toUpperCase(), style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            ],
            const SizedBox(height: 40),
            ElevatedButton(
              onPressed: getPokemon,
              child: const Text('Pokémon Aleatorio'),
            ),
          ],
        ),
      ),
    );
  }
}
