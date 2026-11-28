class HelpFaq {
  final String topic;
  final String question;
  final String answer;

  const HelpFaq({
    required this.topic,
    required this.question,
    required this.answer,
  });
}

const List<HelpFaq> helpFaqs = [
  HelpFaq(
    topic: 'Orders & Delivery',
    question: 'How do I place an order?',
    answer:
        'Add the product to your cart, go to checkout and complete payment using any of the secure payment methods available. Orders are accepted subject to product availability.',
  ),
  HelpFaq(
    topic: 'Orders & Delivery',
    question: 'How can I track my order?',
    answer:
        'Go to My Orders, select your order and tap Track Order to see the current status and shipping updates.',
  ),
  HelpFaq(
    topic: 'Orders & Delivery',
    question: 'Is Cash on Delivery (COD) available?',
    answer:
        'COD is available only for frame-only orders, depending on your location. COD is not available for Frame + Lens orders or contact lens orders. These must be paid online when placing the order.',
  ),
  HelpFaq(
    topic: 'Orders & Delivery',
    question: 'Is delivery free?',
    answer:
        'Yes, delivery is free on all orders of ₹999 and above. For orders below ₹999 and for some locations, delivery charges may apply. Any charges will be shown at checkout before you confirm your order.',
  ),
  HelpFaq(
    topic: 'Orders & Delivery',
    question: 'Do you deliver everywhere in India?',
    answer: 'Yes, we ship across India through trusted courier partners.',
  ),
  HelpFaq(
    topic: 'Orders & Delivery',
    question: 'When will my order be delivered?',
    answer:
        'The estimated delivery date is shown on the product page and at checkout. Delivery time depends on product and stock availability, prescription requirements and your delivery location.',
  ),
  HelpFaq(
    topic: 'Orders & Delivery',
    question: 'Why does my prescription order take longer?',
    answer:
        'Prescription eyewear, prescription lenses, progressive lenses and customised products need extra processing time before dispatch.',
  ),
  HelpFaq(
    topic: 'Orders & Delivery',
    question: 'My order is delayed. What should I do?',
    answer:
        'Delivery dates are estimates and can be affected by weather, public holidays or courier disruptions. If your order is late, contact our support team with your order ID.',
  ),
  HelpFaq(
    topic: 'Orders & Delivery',
    question: 'What if my package is damaged when it arrives?',
    answer:
        'Please check your package at delivery. If it is damaged or tampered with, do not accept it and contact Optic Suit Customer Support immediately.',
  ),
  HelpFaq(
    topic: 'Orders & Delivery',
    question: 'Is my payment safe?',
    answer:
        'All online payments are processed through trusted third-party payment gateways. Optic Suit does not store your card details, CVV, UPI PIN or banking credentials.',
  ),
  HelpFaq(
    topic: 'Returns & Exchanges',
    question: 'What is your return and exchange policy?',
    answer:
        'Frame-only orders (without lenses) and sunglasses can be returned or exchanged within 7 days of delivery. Other products can be exchanged only if they are damaged, defective, incorrect, or have an approved size/fit issue. All requests are subject to product inspection and approval by Optic Suit.',
  ),
  HelpFaq(
    topic: 'Returns & Exchanges',
    question: 'Which orders can be returned?',
    answer:
        'Only frame-only orders (frames without lenses) and sunglasses can be returned. Frame + Lens orders, prescription eyewear, lenses, contact lenses and customised products cannot be returned.',
  ),
  HelpFaq(
    topic: 'Returns & Exchanges',
    question: 'How will I get my refund?',
    answer:
        'For approved returns, the refund is credited to your original online payment method (UPI, card, net banking or wallet) within 5–7 working days after the returned product is received and inspected by Optic Suit. The time for the amount to show in your account may vary depending on your bank.',
  ),
  HelpFaq(
    topic: 'Returns & Exchanges',
    question: 'How many days do I have to request a return or exchange?',
    answer:
        'Return and exchange requests must be made within 7 days of delivery.',
  ),
  HelpFaq(
    topic: 'Returns & Exchanges',
    question: 'How do I request a return or exchange?',
    answer:
        'Go to My Orders, select the product and tap Return or Exchange. Choose the reason, upload photos of the product and packaging, and submit your request. Our team will review it and update you.',
  ),
  HelpFaq(
    topic: 'Returns & Exchanges',
    question: 'What condition should the product be in?',
    answer:
        'The product must be unused and returned with its original packaging, invoice and all accessories.',
  ),
  HelpFaq(
    topic: 'Returns & Exchanges',
    question: 'Which products are not eligible for return or exchange?',
    answer:
        'Products damaged due to misuse, scratches, accidental damage or normal wear and tear are not eligible.',
  ),
  HelpFaq(
    topic: 'Returns & Exchanges',
    question: 'Can I exchange prescription glasses or customised products?',
    answer:
        'Prescription eyewear, prescription lenses and customised products cannot be returned. They can be exchanged only if they are defective or delivered incorrectly.',
  ),
  HelpFaq(
    topic: 'Returns & Exchanges',
    question: 'Can I return or exchange contact lenses?',
    answer:
        'Contact lenses cannot be returned or exchanged once the package is opened or the seal is broken. A return or exchange may be considered only if the product is damaged, defective, incorrect or a different power/type than ordered. Report the issue within 7 days of delivery and keep the box, seal, packaging and invoice intact.',
  ),
  HelpFaq(
    topic: 'Returns & Exchanges',
    question: 'What if the new product costs more or less?',
    answer:
        'If the exchange product costs more, you pay the difference. If it costs less, no refund is given for the difference.',
  ),
  HelpFaq(
    topic: 'Returns & Exchanges',
    question: 'Will I get a refund for a COD order?',
    answer: 'Cash refunds are not available for Cash on Delivery (COD) orders.',
  ),
  HelpFaq(
    topic: 'Returns & Exchanges',
    question: 'I received a damaged package. What should I do?',
    answer:
        'Please check your package at delivery. If it is damaged or tampered with, do not accept it and contact Optic Suit Customer Support immediately.',
  ),
  HelpFaq(
    topic: 'Payments & Refunds',
    question: 'What payment methods can I use?',
    answer:
        'You can pay online using the secure payment methods available at checkout, such as UPI, debit/credit card, net banking or wallet. Cash on Delivery is available only for some orders.',
  ),
  HelpFaq(
    topic: 'Payments & Refunds',
    question: 'Is Cash on Delivery (COD) available?',
    answer:
        'COD is available only for frame-only orders, depending on your location. COD is not available for Frame + Lens orders or contact lens orders. These must be paid online when placing the order.',
  ),
  HelpFaq(
    topic: 'Payments & Refunds',
    question: 'Is my payment safe?',
    answer:
        'All online payments are processed through trusted third-party payment gateways. Optic Suit does not store your card details, CVV, UPI PIN or banking credentials.',
  ),
  HelpFaq(
    topic: 'Payments & Refunds',
    question: 'Are there any extra charges?',
    answer:
        'Delivery is free on orders of ₹999 and above. For orders below ₹999 and for some locations, delivery charges may apply. Any charges will be shown at checkout before you confirm your order.',
  ),
  HelpFaq(
    topic: 'Payments & Refunds',
    question: 'How will I get my refund?',
    answer:
        'For approved returns, the refund is credited to your original online payment method (UPI, card, net banking or wallet) within 5–7 working days after the returned product is received and inspected by Optic Suit. The time for the amount to show in your account may vary depending on your bank.',
  ),
  HelpFaq(
    topic: 'Payments & Refunds',
    question: 'Will I get a refund for a COD order?',
    answer: 'Cash refunds are not available for Cash on Delivery (COD) orders.',
  ),
  HelpFaq(
    topic: 'Payments & Refunds',
    question: 'Do I get a refund if I exchange for a cheaper product?',
    answer:
        'No. If the exchange product costs less, no refund is given for the difference. If it costs more, you pay the difference.',
  ),
  HelpFaq(
    topic: 'Payments & Refunds',
    question: 'My payment failed but money was deducted. What should I do?',
    answer:
        'Please contact our support team with your order details and payment reference number. We will check the payment status and help you.',
  ),
  HelpFaq(
    topic: 'Payments & Refunds',
    question: 'Why did the price change?',
    answer:
        'Prices and offers can change without prior notice. Promotional offers are valid only for the stated period. The final price is shown at checkout before you pay.',
  ),
  HelpFaq(
    topic: 'Product & Lens',
    question: 'Will the product look exactly like the photos?',
    answer:
        'Product images are for illustration only. Actual colours may vary slightly due to screen settings or manufacturer updates.',
  ),
  HelpFaq(
    topic: 'Product & Lens',
    question: 'Is the product in stock?',
    answer:
        'Product availability is subject to stock. Orders are accepted only if the product is available.',
  ),
  HelpFaq(
    topic: 'Product & Lens',
    question: 'Who is responsible for the prescription details?',
    answer:
        'Please enter or provide your correct prescription/power and lens details while placing the order. Optic Suit is not responsible for incorrect prescription details entered or provided by the customer.',
  ),
  HelpFaq(
    topic: 'Product & Lens',
    question: 'Why do prescription and progressive lenses take longer?',
    answer:
        'Prescription eyewear, prescription lenses, progressive lenses and customised products need extra processing time before dispatch.',
  ),
  HelpFaq(
    topic: 'Product & Lens',
    question: 'What should I check before ordering contact lenses?',
    answer:
        'Please check the lens power, type, quantity and product details carefully before placing your order. Contact lenses are supplied only in sealed, original packaging.',
  ),
  HelpFaq(
    topic: 'Product & Lens',
    question: 'How should I use contact lenses?',
    answer:
        'Use contact lenses only as advised by a qualified eye-care professional, and follow the manufacturer\'s usage and care instructions.',
  ),
  HelpFaq(
    topic: 'Product & Lens',
    question: 'Can I pay for contact lenses with COD?',
    answer:
        'No. Contact lens orders must be paid online when placing the order.',
  ),
  HelpFaq(
    topic: 'Product & Lens',
    question: 'What if I receive the wrong lens power or a defective product?',
    answer:
        'Report it within 7 days of delivery from My Orders. You may need to share photos, packaging details or other information for verification. Exchange is subject to inspection and approval by Optic Suit.',
  ),
  HelpFaq(
    topic: 'Account & Address',
    question: 'How do I add or change my address?',
    answer:
        'Go to Profile → My Address to add a new address or edit a saved one. During checkout, select the address you want to use.',
  ),
  HelpFaq(
    topic: 'Account & Address',
    question: 'Can I change the address after placing an order?',
    answer:
        'Please contact our support team as soon as possible with your order ID. Address changes depend on the order status.',
  ),
  HelpFaq(
    topic: 'Account & Address',
    question: 'I am not getting the OTP. What should I do?',
    answer:
        'Check that your phone number is correct and that you have network coverage, then wait a minute and tap Resend OTP. If you still don\'t receive it, contact our support team.',
  ),
  HelpFaq(
    topic: 'Account & Address',
    question: 'How do I update my name, email or phone number?',
    answer:
        'Go to Profile and edit your details. If you cannot update them, contact our support team.',
  ),
  HelpFaq(
    topic: 'Account & Address',
    question: 'What personal information do you collect?',
    answer:
        'We collect your name, email, phone number, billing and shipping address, order details, OTP verification information, prescription details (where applicable) and device information. Payment information is processed securely by payment gateways.',
  ),
  HelpFaq(
    topic: 'Account & Address',
    question: 'How is my information used?',
    answer:
        'Your information is used to process and deliver orders, verify payments, provide customer support, send shipping updates, improve our services and meet legal requirements.',
  ),
  HelpFaq(
    topic: 'Account & Address',
    question: 'Do you share or sell my data?',
    answer:
        'We never sell, rent or trade your personal information. It is shared only with courier partners, payment gateways, technology service providers and government authorities where required by law.',
  ),
  HelpFaq(
    topic: 'Account & Address',
    question: 'Is my data safe?',
    answer:
        'We use appropriate technical and organisational measures to protect your personal information from unauthorised access, misuse, disclosure or loss.',
  ),
  HelpFaq(
    topic: 'Account & Address',
    question: 'How do I delete my account or personal data?',
    answer:
        'You can request access, correction or deletion of your personal information by contacting us at support@opticsuit.com, subject to applicable laws.',
  ),
];
