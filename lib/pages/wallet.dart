import 'dart:convert';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:first_app/Service/shared_pref.dart';
import 'package:first_app/UiHelper/UiHelper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:http/http.dart' as http;
import 'package:intl/intl.dart';
import '../Service/Constant.dart';
import '../Service/database.dart';

class WalletScreen extends StatefulWidget {
  const WalletScreen({super.key});

  @override
  State<WalletScreen> createState() => _WalletScreenState();
}

class _WalletScreenState extends State<WalletScreen> {
  Stream?walletStream;
  Widget allTransaction(){
    return StreamBuilder(stream: walletStream, builder: (context,AsyncSnapshot snapshot){
      return snapshot.hasData?ListView.builder(
          itemCount: snapshot.data.docs.length,
          itemBuilder:(context,index){
            DocumentSnapshot ds=snapshot.data.docs[index];
            return    Container(
              margin: EdgeInsets.only(left: 20,right: 20),
              padding: EdgeInsets.all(10),
              width: MediaQuery.of(context).size.width,
              decoration: BoxDecoration(
                  color: Color(0xffececf8),
                  borderRadius: BorderRadius.circular(10)
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(ds["Date"],style: UiHelper.PizzaTextstyle(),),
                  Column(
                    children: [
                      Text("Amount Added to Wallet",style: UiHelper.CustomSubText(),),
                      Text("\$"+ds["Amount"],style: UiHelper.CustomHeadingText(),)
                    ],
                  )
                ],
              ),
            );
          } ):Container(
        child: Center(child: Text("No Data",style: UiHelper.CustomHeadingText(),)),
      );
    });

  }





  final TextEditingController _amountController = TextEditingController();
  String? _email, _userId;
  String? id;
  String _walletAmount = "0";
  bool _isLoading = false;
  Map<String, dynamic>? _paymentIntent;

  @override
  void initState() {
    super.initState();
    _initializeWallet();
  }

  Future<void> _initializeWallet() async {
    setState(() => _isLoading = true);
    try {
      _email = await SharedPreferenceHelper().getUserEmail();
      _userId = await SharedPreferenceHelper().getUserId();
      await _fetchWalletAmount();
      walletStream=await DataBaseMethods().getUserTransaction(id!);
    } catch (e) {
      print("Error initializing wallet: $e");
    } finally {
      setState(() => _isLoading = false);
    }
  }

  Future<void> _fetchWalletAmount() async {
    if (_email == null || _userId == null) return;

    try {
      final doc = await FirebaseFirestore.instance
          .collection('users')
          .doc(_userId)
          .get();

      if (doc.exists) {
        final data = doc.data() as Map<String, dynamic>;
        setState(() {
          _walletAmount = data['Wallet']?.toString() ?? "0";
        });
      }
    } catch (e) {
      print("Error fetching wallet: $e");
    }
  }

  Future<void> _updateWallet(String amountToAdd) async {
    if (_userId == null) return;

    setState(() => _isLoading = true);
    try {
      final currentAmount = int.tryParse(_walletAmount) ?? 0;
      final addedAmount = int.tryParse(amountToAdd) ?? 0;
      final newAmount = currentAmount + addedAmount;

      // Update Firestore using the document ID directly
      await FirebaseFirestore.instance
          .collection('users')
          .doc(_userId)
          .update({'Wallet': newAmount.toString()});

      // Update local state
      setState(() => _walletAmount = newAmount.toString());
    } catch (e) {
      print("Error updating wallet: $e");
      _showErrorDialog("Failed to update wallet");
      rethrow;
    } finally {
      setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : Container(
        margin: const EdgeInsets.only(top: 40),
        child: Column(
          children: [
            Text('Wallet', style: UiHelper.CustomHeadingText()),
            const SizedBox(height: 20),
            Expanded(
              child: Container(
                width: MediaQuery.of(context).size.width,
                decoration: BoxDecoration(
                  color: const Color(0xffececf8),
                  borderRadius: const BorderRadius.only(
                    topRight: Radius.circular(30),
                    topLeft: Radius.circular(30),
                  ),
                ),
                child: Column(
                  children: [
                    const SizedBox(height: 20),
                    _walletCard(),
                    const SizedBox(height: 40),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        _buildAmountButton("100"),
                        _buildAmountButton("200"),
                        _buildAmountButton("500"),
                      ],
                    ),
                    const SizedBox(height: 30),
                    _addMoneyButton(),
                    SizedBox(height: 30,),
                    Expanded(
                      child: Container(
                        width: MediaQuery.of(context).size.width,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(30)
                        ),
                        child: Column(
                          children: [
                            SizedBox(height: 20,),
                            Text("Your Transactions",style: UiHelper.PizzaTextstyle(),),
                             SizedBox(height: 20,),
                            Container(

                                child: allTransaction())

                          ],
                        ),
                      ),
                    )
                  ],
                ),
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget _walletCard() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      child: Material(
        borderRadius: BorderRadius.circular(10),
        elevation: 5,
        child: Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Row(
            children: [
              Image.asset("assets/images/wallet.png",
                  height: 100, width: 100, fit: BoxFit.cover),
              const SizedBox(width: 50),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Your Wallet", style: UiHelper.PizzaTextstyle()),
                  Text("\$$_walletAmount", style: UiHelper.CustomHeadingText())
                ],
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAmountButton(String amount) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: Colors.black),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Material(
        borderRadius: BorderRadius.circular(10),
        elevation: 5,
        child: GestureDetector(
          onTap: () => _makePayment(amount),
          child: Container(
            height: 50,
            width: 100,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Center(
              child: Text('\$$amount', style: UiHelper.PizzaPrizestyle()),
            ),
          ),
        ),
      ),
    );
  }

  Widget _addMoneyButton() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      child: Material(
        elevation: 5,
        borderRadius: BorderRadius.circular(10),
        child: GestureDetector(
          onTap: _showAddMoneyDialog,
          child: Container(
            height: 50,
            decoration: BoxDecoration(
              color: const Color(0xffef2b39),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Center(
              child: Text('Add Money', style: UiHelper.WhiteTextFieldStyle()),
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _makePayment(String amount) async {
    try {
      setState(() => _isLoading = true);
      _paymentIntent = await _createPaymentIntent(amount, "USD");

      await Stripe.instance.initPaymentSheet(
        paymentSheetParameters: SetupPaymentSheetParameters(
          paymentIntentClientSecret: _paymentIntent!['client_secret'],
          merchantDisplayName: "Your App Name",
        ),
      );

      await _displayPaymentSheet(amount);
    } catch (e) {
      print('Payment error: $e');
      _showErrorDialog("Payment failed. Please try again.");
    } finally {
      setState(() => _isLoading = false);
    }
  }

  Future<void> _displayPaymentSheet(String amount) async {
    try {
      await Stripe.instance.presentPaymentSheet();
      await _updateWallet(amount);
      _showSuccessDialog("Payment Successful");
      _paymentIntent = null;

      DateTime now = DateTime.now();
      String formattedDate = DateFormat("dd MMM").format(now);

      setState(() {
        // If you have UI-related updates based on payment, do them here
      });

      Map<String, dynamic> userTransaction = {
        "Amount": amount,
        "Date": formattedDate
      };

      await DataBaseMethods().addUserTransaction(userTransaction, id!);
    } on StripeException catch (e) {
      print('Payment cancelled: $e');
      _showErrorDialog("Payment was cancelled");
    } catch (e) {
      print('Payment error: $e');
      _showErrorDialog("Payment failed");
    }
  }

  Future<Map<String, dynamic>> _createPaymentIntent(String amount, String currency) async {
    try {
      final response = await http.post(
        Uri.parse('https://api.stripe.com/v1/payment_intents'),
        headers: {
          'Authorization': 'Bearer $secretkey',
          'Content-Type': 'application/x-www-form-urlencoded',
        },
        body: {
          'amount': _calculateAmount(amount),
          'currency': currency,
          'payment_method_types[]': 'card',
        },
      );

      if (response.statusCode != 200) {
        throw Exception(response.body);
      }

      return json.decode(response.body);
    } catch (e) {
      print('Error creating payment intent: $e');
      rethrow;
    }
  }

  String _calculateAmount(String amount) {
    return (int.parse(amount) * 100).toString();
  }

  Future<void> _showAddMoneyDialog() async {
    _amountController.clear();
    await showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Add Money"),
        content: TextField(
          controller: _amountController,
          keyboardType: TextInputType.number,
          decoration: const InputDecoration(hintText: "Enter amount"),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancel"),
          ),
          TextButton(
            onPressed: () async {
              final amount = _amountController.text.trim();
              if (amount.isNotEmpty) {
                Navigator.pop(context);
                await _makePayment(amount);
              }
            },
            child: const Text("Add"),
          ),
        ],
      ),
    );
  }

  void _showSuccessDialog(String message) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        content: Row(
          children: [
            const Icon(Icons.check_circle, color: Colors.green),
            const SizedBox(width: 8),
            Text(message),
          ],
        ),
      ),
    );
  }

  void _showErrorDialog(String message) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        content: Text(message),
      ),
    );
  }

  @override
  void dispose() {
    _amountController.dispose();
    super.dispose();
  }
}