<?php

class ModelPaymentTpay extends Model
{
    public function getMethod($address, $total)
    {
        $this->language->load('payment/tpay');

        $method_data = array(
            'code' => 'tpay',
            'title' => $this->language->get('text_title'),
            'terms' => '',
            'sort_order' => $this->config->get('tpay_sort_order'),
        );

        return $method_data;
    }
}
