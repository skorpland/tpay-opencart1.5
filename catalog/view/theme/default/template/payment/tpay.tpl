<?php
  $oc_currency = strtoupper((string) ($currency_code ?? 'INR'));
  $oc_raw_total = (float) preg_replace('/[^0-9.]/', '', (string) $total);
  $oc_amount = ($oc_currency === 'INR')
    ? number_format($oc_raw_total, 2, '.', '')
    : (int) round($oc_raw_total * 100);
?>
<script src="https://api.21t.cc/form/checkout.js"></script>
<script>
  var tpay_options = {
    key: <?php echo json_encode((string) $key_id); ?>,
    order_id: <?php echo json_encode('OC_' . (string) $merchant_order_id); ?>,
    amount: <?php echo json_encode($oc_amount); ?>,
    name: <?php echo json_encode((string) $name); ?>,
    description: <?php echo json_encode('Order # ' . (string) $merchant_order_id); ?>,
    netbanking: true,
    currency: <?php echo json_encode($oc_currency); ?>,
    prefill: {
      name: <?php echo json_encode((string) $card_holder_name); ?>,
      email: <?php echo json_encode((string) $email); ?>,
      contact: <?php echo json_encode((string) $phone); ?>
    },
    notes: {
      opencart_order_id: <?php echo json_encode((string) $merchant_order_id); ?>
    },
    handler: function (transaction) {
        document.getElementById('tpay_payment_id').value = transaction.tpay_payment_id || '';
        document.getElementById('tpay-form').submit();
    }
  };
  

  var tpay_submit_btn, tpay_instance;

  function tpaySubmit(el){
    if(typeof Tpay == 'undefined'){
      setTimeout(tpaySubmit, 200);
      if(!tpay_submit_btn && el){
        tpay_submit_btn = el;
        el.disabled = true;
        el.value = 'Please wait...';  
      }
    } else {
      if(!tpay_instance){
        tpay_instance = new Tpay(tpay_options);
        if(tpay_submit_btn){
          tpay_submit_btn.disabled = false;
          tpay_submit_btn.value = "<?php echo $button_confirm; ?>";
        }
      }
      tpay_instance.open();
    }
  }

</script>
<form name="tpay-form" id="tpay-form" action="<?php echo $return_url; ?>" method="POST">
  <input type="hidden" name="tpay_payment_id" id="tpay_payment_id" />
  <input type="hidden" name="merchant_order_id" id="merchant_order_id" value="<?php echo $merchant_order_id ?>"/>
</form>
<div class="buttons">
  <div class="pull-right">
    <input type="submit" onclick="tpaySubmit(this);" value="<?php echo $button_confirm; ?>" class="btn btn-primary" />
  </div>
</div>