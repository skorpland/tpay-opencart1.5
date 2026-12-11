## Tpay Payment Extension for OpenCart 1.5

This extension utilizes the Tpay Checkout (`https://api.21t.cc/form/checkout.js`) and API (`https://api.21t.cc/api/v1/`) to provide seamless integration with OpenCart 1.5, allowing customers to pay via UPI, QR, credit/debit cards, and net banking without leaving your OpenCart store.
Checkout [https://github.com/skorpland/tpay-opencart.git] for Opencart 2 and higher.

### Prerequisites

- OpenCart 1.5.x
- PHP with `php-curl` extension enabled
- Tpay **Key ID** and **Key Secret** from [https://21t.cc/payment-gateway/apis/apikey](https://21t.cc/payment-gateway/apis/apikey)

### Installation

1. Copy the `admin` and `catalog` folders into your OpenCart 1.5 root directory (merging with existing folders).
2. Log in to OpenCart Admin Panel and go to **Extensions -> Payments**.
3. Click **Install** next to **Tpay**.

### Configuration

1. Click **Edit** next to **Tpay** under **Extensions -> Payments**.
2. Enter your **Key ID** and **Key Secret** from [https://21t.cc/payment-gateway/apis/apikey](https://21t.cc/payment-gateway/apis/apikey).
3. Select the **Order Status** for completed payments, set **Status** to **Enabled**, and optionally set **Sort Order**.
4. Click **Save**.

### Support

Visit [https://support.21t.cc](https://support.21t.cc) or [https://21t.cc](https://21t.cc) for support requests, or email support@21t.cc.
