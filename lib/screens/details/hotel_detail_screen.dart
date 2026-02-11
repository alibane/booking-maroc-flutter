// lib/screens/details/hotel_detail_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../models/hotel.dart';
import '../../providers/reservation_provider.dart';
import 'package:intl/intl.dart';
import '../../utils/image_utils.dart';

// Hide native scrollbars (used to keep panel without visible scrollbar)
class _NoScrollbarBehavior extends ScrollBehavior {
  const _NoScrollbarBehavior();

  @override
  Widget buildScrollbar(
      BuildContext context, Widget child, ScrollableDetails details) {
    return child;
  }
}

class HotelDetailScreen extends StatefulWidget {
  final Hotel hotel;
  const HotelDetailScreen({super.key, required this.hotel});

  @override
  State<HotelDetailScreen> createState() => _HotelDetailScreenState();
}

class _HotelDetailScreenState extends State<HotelDetailScreen> {
  DateTime? _startDate;
  DateTime? _endDate;
  int _guests = 1;
  bool _showPanel = false;
  final DateFormat _dateFormat = DateFormat('dd MMM yyyy');

  double get nights {
    if (_startDate == null || _endDate == null) return 0;
    // Use inclusive nights: if user picks start 31 and end 4, they expect 5 nights.
    final days = _endDate!.difference(_startDate!).inDays;
    if (days < 0) return 0;
    // inclusive: add 1 to include the start night
    return (days + 1).toDouble();
  }

  double calculateTotal() {
    final n = nights;
    final guests = _guests <= 0 ? 1 : _guests;
    // If nights is zero treat as one night, and multiply by number of guests
    final effectiveNights = n <= 0 ? 1 : n;
    return widget.hotel.price * effectiveNights * guests;
  }

  @override
  void initState() {
    super.initState();
    // show panel after a short delay so image stays fullscreen for 2 seconds
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Future.delayed(const Duration(seconds: 1), () {
        if (mounted) setState(() => _showPanel = true);
      });
    });
  }

  Future<void> _pickStartDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: _startDate ?? now,
      firstDate: now,
      lastDate: DateTime(now.year + 2),
    );
    if (picked != null) {
      setState(() {
        _startDate = picked;
        // ensure endDate is not before startDate; allow same-day (counts as 1 night)
        if (_endDate != null && _endDate!.isBefore(_startDate!)) {
          _endDate = _startDate!;
        }
      });
    }
  }

  Future<void> _pickEndDate() async {
    final now = DateTime.now();
    // Allow end date equal to start date (inclusive nights). Initial defaults to start or now.
    final initial = _endDate ?? _startDate ?? now;
    final first = _startDate ?? now;
    final picked = await showDatePicker(
      context: context,
      initialDate: initial,
      firstDate: first,
      lastDate: DateTime(now.year + 2),
    );
    if (picked != null) {
      setState(() {
        _endDate = picked;
      });
    }
  }

  Future<void> _submitReservation() async {
    if (_startDate == null || _endDate == null) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
          content: Text('Choisis une date de début et une date de fin.')));
      return;
    }
    // Allow end date equal to start date (counts as 1 night). Only error when end is before start.
    if (_endDate!.isBefore(_startDate!)) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
          content: Text(
              'La date de fin doit être égale ou après la date de début.')));
      return;
    }

    final provider = Provider.of<ReservationProvider>(context, listen: false);
    final total = calculateTotal();

    final success = await provider.makeReservation(
      hotelId: widget.hotel.id,
      hotelName: widget.hotel.name,
      startDate: _startDate!,
      endDate: _endDate!,
      guests: _guests,
      totalPrice: total,
    );

    if (success) {
      // succès : afficher confirmation et revenir / ou rediriger vers profil/réservations
      if (mounted) {
        showDialog(
          context: context,
          builder: (_) => AlertDialog(
            title: const Text('Réservation confirmée'),
            content: Text(
                'Ta réservation pour ${widget.hotel.name} est confirmée.\nTotal : ${total.toStringAsFixed(2)} DH'),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.of(context).pop(); // ferme dialog
                  Navigator.of(context)
                      .pop(); // retourne à la liste / détails précédent
                },
                child: const Text('OK'),
              ),
            ],
          ),
        );
      }
    } else {
      // échec
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
            content:
                Text(provider.errorMessage ?? 'Erreur lors de la réservation')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    const Color beige = Color(0xFFF5E9D3);
    const Color marron = Color(0xFF8B5E3C);

    final reservationProvider = Provider.of<ReservationProvider>(context);

    final screenHeight = MediaQuery.of(context).size.height;
    final panelHeight = (screenHeight * 0.55).clamp(320.0, screenHeight * 0.9);

    return Scaffold(
      backgroundColor: beige,
      body: Stack(
        children: [
          // Image principale + Hero (plein écran pour transition immersive)
          Hero(
            tag: widget.hotel.id,
            child: SizedBox(
              height: screenHeight,
              width: double.infinity,
              child: Image.network(
                buildNetworkUrl(widget.hotel.imageUrl),
                width: double.infinity,
                height: screenHeight,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stack) => Container(
                  width: double.infinity,
                  height: screenHeight,
                  color: Colors.grey.shade200,
                  child: const Icon(Icons.broken_image,
                      size: 64, color: Colors.grey),
                ),
              ),
            ),
          ),

          // back button
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: CircleAvatar(
                backgroundColor: Colors.black45,
                child: IconButton(
                  icon: const Icon(Icons.arrow_back, color: Colors.white),
                  onPressed: () => Navigator.pop(context),
                ),
              ),
            ),
          ),

          // Animated panel: show image fullscreen first, then slide the info panel up
          AnimatedPositioned(
            duration: const Duration(milliseconds: 600),
            curve: Curves.easeOutCubic,
            left: 0,
            right: 0,
            bottom: _showPanel ? 0 : -panelHeight,
            height: panelHeight,
            child: Container(
              padding: const EdgeInsets.all(18),
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
                boxShadow: [BoxShadow(color: Colors.black26, blurRadius: 8)],
              ),
              child: Stack(
                children: [
                  // Scrollable content area (no visible scrollbars)
                  Positioned.fill(
                    top: 0,
                    bottom: 76, // leave space for the button
                    child: Padding(
                      padding: const EdgeInsets.only(right: 0),
                      child: ScrollConfiguration(
                        behavior: const _NoScrollbarBehavior(),
                        child: SingleChildScrollView(
                          physics: const BouncingScrollPhysics(),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(widget.hotel.name,
                                  style: TextStyle(
                                      fontSize: 26,
                                      fontWeight: FontWeight.bold,
                                      color: marron)),
                              const SizedBox(height: 8),
                              Row(children: [
                                const Icon(Icons.location_on,
                                    color: Colors.grey),
                                const SizedBox(width: 6),
                                Text(widget.hotel.city,
                                    style: const TextStyle(color: Colors.grey))
                              ]),
                              const SizedBox(height: 12),
                              Row(children: [
                                Icon(Icons.star, color: Colors.amber.shade700),
                                const SizedBox(width: 6),
                                Text(widget.hotel.rating.toString(),
                                    style: const TextStyle(
                                        fontWeight: FontWeight.w600))
                              ]),
                              const SizedBox(height: 16),
                              const Text("Description",
                                  style: TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold)),
                              const SizedBox(height: 8),
                              const Text(
                                  "Un bel hôtel marocain confortable. Service chaleureux, proximité des attractions locales et décoration inspirée de l'artisanat marocain.",
                                  style: TextStyle(height: 1.4)),
                              const SizedBox(height: 20),
                              const Text("Réserver",
                                  style: TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold)),
                              const SizedBox(height: 12),
                              Row(children: [
                                Expanded(
                                  child: InkWell(
                                    onTap: _pickStartDate,
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(
                                          vertical: 12, horizontal: 12),
                                      decoration: BoxDecoration(
                                          color: beige,
                                          borderRadius:
                                              BorderRadius.circular(12),
                                          border: Border.all(
                                              color: Colors.grey.shade300)),
                                      child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            const Text("Début"),
                                            const SizedBox(height: 6),
                                            Text(
                                                _startDate == null
                                                    ? "Choisir"
                                                    : _dateFormat
                                                        .format(_startDate!),
                                                style: const TextStyle(
                                                    fontWeight:
                                                        FontWeight.bold))
                                          ]),
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: InkWell(
                                    onTap: _pickEndDate,
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(
                                          vertical: 12, horizontal: 12),
                                      decoration: BoxDecoration(
                                          color: beige,
                                          borderRadius:
                                              BorderRadius.circular(12),
                                          border: Border.all(
                                              color: Colors.grey.shade300)),
                                      child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            const Text("Fin"),
                                            const SizedBox(height: 6),
                                            Text(
                                                _endDate == null
                                                    ? "Choisir"
                                                    : _dateFormat
                                                        .format(_endDate!),
                                                style: const TextStyle(
                                                    fontWeight:
                                                        FontWeight.bold))
                                          ]),
                                    ),
                                  ),
                                ),
                              ]),
                              const SizedBox(height: 12),
                              Row(children: [
                                const Text("Personnes :"),
                                const SizedBox(width: 12),
                                IconButton(
                                    onPressed: () {
                                      if (_guests > 1)
                                        setState(() => _guests--);
                                    },
                                    icon: const Icon(
                                        Icons.remove_circle_outline)),
                                Text('$_guests',
                                    style: const TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold)),
                                IconButton(
                                    onPressed: () {
                                      setState(() => _guests++);
                                    },
                                    icon: const Icon(Icons.add_circle_outline))
                              ]),
                              const SizedBox(height: 12),
                              Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    const Text("Total estimé : ",
                                        style: TextStyle(
                                            fontSize: 18,
                                            fontWeight: FontWeight.bold)),
                                    Text(
                                        "${calculateTotal().toStringAsFixed(2)} DH",
                                        style: TextStyle(
                                            fontSize: 18,
                                            fontWeight: FontWeight.bold,
                                            color: Colors.green))
                                  ]),
                              const SizedBox(height: 18),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                  // Fixed button at bottom of panel
                  Positioned(
                    left: 0,
                    right: 0,
                    bottom: 12,
                    child: reservationProvider.isLoading
                        ? const Center(child: CircularProgressIndicator())
                        : Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 0),
                            child: SizedBox(
                              height: 56,
                              child: ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                    backgroundColor: marron,
                                    padding: const EdgeInsets.symmetric(
                                        vertical: 14),
                                    shape: RoundedRectangleBorder(
                                        borderRadius:
                                            BorderRadius.circular(16))),
                                onPressed: _submitReservation,
                                child: const Text("Confirmer la réservation",
                                    style: TextStyle(fontSize: 18)),
                              ),
                            ),
                          ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
