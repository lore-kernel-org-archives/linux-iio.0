Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797344031;
	b=CI4K/GWwSVh2LsEA1iwz6HbpGUzOVzvBViG9hW5GpdHgPAAVvr8ZA2zNW+MbCgFph7lJ
	 HvaDeWa1Q6vhoKnYxe0Nzian95Lv7Rrq6j/HRMkaDRIbmNz9NxB1n2oHkunRslvinwGy2
	 a8Lt/F6kXhWXMlIebIhNV3OMgYrrK3/slL43a07GZ/JAiI51/lacAubDbl8pfW3gB5rkm
	 pTkO1irsxk9NW5eFoOLBbRpOMXWRDCxXOJNFIttawQ2o/igYX3CU2bU9WMlj8o0ek4MxT
	 vgscRBZ01NgS8GcdBfaCAD6t879sOHdyOzAQh8mX9tf1o2+HHxGBYln+4sSKZEIcvPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797344031;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=c9jc5WYIHxEwHdgYVY9pd451U0uGmC3NByPljna16qY=;
	b=SaDdsre2zgCr1zHLg153s0QWfU5eAmIB19c0qPfubEyYYYBddljH9vfFr/5hqJg5bym4
	 1wnzzN8pRyRZIdQnL8cKMt4hFDcXK4MsvfOVyykS1N0WsOZJaTzgYBZVltsBJVaUyTsuh
	 Rf/6Tk06zZ3rAZfx6/Vw/5patJJHjMAzspcR1/RbIU0ZuosaRs54xanhn3wVZ8lDCaK4w
	 fHznXbScG+ZNLv8xknp370pZeOjxd1AOlkGtN1fT2vkKbmMyVW0NNJ+A3QB8YjHaig92G
	 wz9nSASmyRFMd1o2qJNTYt4lI+CBLq0gotqKUbkPCLgn5Ogr3vu4YI0NFjCjqs4dIdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=UKYTHJcp;
	arc=none smtp.remote-ip=209.85.210.49
Received: from mail-ot1-f49.google.com (mail-ot1-f49.google.com [209.85.210.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4139E606A31F
	for <linux-iio@vger.kernel.org>; Tue, 15 Dec 2026 14:13:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4139E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=UKYTHJcp
Received: by mail-ot1-f49.google.com with SMTP id 46e09a7af769-8654b652497so440886a34.0
        for <linux-iio@vger.kernel.org>; Tue, 15 Dec 2026 06:13:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797344029; x=1797948829; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=c9jc5WYIHxEwHdgYVY9pd451U0uGmC3NByPljna16qY=;
        b=UKYTHJcp8NskssswxY9/R3jd1vNpMhTgkIqrb2g8PyN5Kx83VEldvRdGAUEFzWTS+u
         y+f/gsV9B+NxljR5ItqSUt6nQFY07yJUy0VmJTTMLhu0/jI25jvs2cdO8GGcyggJat0u
         CZpnoUBvJwTg6QMS68C0+r3l9KcPIrYmLwar91dTDOw2Uj/4P5z6BURrNuqQQHobT1xE
         FQ8FkYqRGzCsWmmXkJmVrdoOgfDNjEXT9Nr6Yf+U6xz0VQm2e2W4IAJEgth/ZHFYzCAJ
         aIQEqvZGfGqd2V1FjiZpoGiF2WvCGnQp9WQezPDaMot/yNsURG30cUgTeX1j7rqXQTPS
         eS8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797344029; x=1797948829;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=c9jc5WYIHxEwHdgYVY9pd451U0uGmC3NByPljna16qY=;
        b=QXDJ5Rq5n5ibleqhRwagHzEIRvqbyyiYdMWvFMmc7kFNvvZ2XFxv6yi/BiUhBy1P1k
         QOy5K+A5xrcxaaZTRGtD88zsxhW7NPJ8ExEiwtd9F8jSdopZzsQ2wEku0CMWhhhTGidQ
         n9mbnBQ2n13au9h/CQGXvmBGoh5TjKZPX8DBE5I9PUiaP0zvn4qMcsymOr7D1MBXvueg
         vwDmyAxc+ZFDDO/UjHjJB46JSI4Dg8MC/S9syqJoPvtl7Xbui6iwvZW74CeeyMi+WJFr
         8kqsk8WKYFXDmg8TSHF2SdED1y7bNGBe4HE3vM7Ng56rPfKyhxkAcr2WKUdwCRrSBMUG
         Brag==
X-Gm-Message-State: APuU4Z/12jizu+knR4TmZLF8djKZxdqLqbILkoXj7eTAwHKSfIbpaHXn
	WQnzzthaxaNfNZ2g1QtMJwreErsVOG5uWsL7O3xjCcZ6jAi3qvA4PQe2ATSAmVrU0yo=
X-Gm-Gg: AZFdTZfRH4up97HjCdUCSlJFDtPz0fagpmf27wCniKttlmkn+WSzxHs5k1H+IvKSz6Q
	+77mQUJIluWX66Uj6ViTYxza5t1z9lyX7d7DbyIUL5lgEHTWCKchYWQjAZ1UH5uuD4tuSIvcP2C
	b9mMytzT8zhEgWVv0rreBGAOnDqo+sen0NTrAQZyy73bssuNHQv0mfMa2wnzSlf6C5DHuuXgi0s
	3MviYZSlKNgmkc+KcWGsksKTOkA5UbYUikk08TLl/X4RNSB+mP0DQ9n5YLgvl16rEBaj44iLras
	Zf3ZB07hOCpWmgJSWbWXbsdhoRGkTt9AB4YZkZeVk7Mv3uRzqV1QSS//ma9fErJSOP199AKAbmJ
	zXyyFGUBuvD15+DM337CtyTVzTb5LN8E5RO/2IjzEfxPT5SyCPKuV9dphQhWeiCC9kpGWsfGG3q
	nbT3iB3rh5+r6WIn7TN2F67o3MMeyOtyepLsn7xuq+eSM33dPHlOkrEBub9Tm5eJSrbmoTMR4pp
	nbq5JsTYCzD44IerRU8sGUJNIFwCo67rQSQWbOv/YmEbjiTjPhJsr6lucgGP8beyBvVyMP9Tmr7
	1s0AbPw6GNtn6n8XtSQ0fu+emAc8ea4stOdMZc3ARKEYBvUaSNTIjR4KGPW8l9g+c0/t/zMHXqx
	pp/jvoTqwa5SI5dsI3BtbnjifRZd+wVGgWnVtRqLfa5Ay5w==
X-Received: by 2002:a05:6820:a65b:10b0:6da:29e4:35a6 with SMTP id 006d021491bc7-71dfa1ed05amr1286766eaf.52.1797344028907;
        Tue, 15 Dec 2026 06:13:48 -0800 (PST)
Received: from ?IPV6:2600:8803:e7e4:500:aace:f8aa:bd9a:c085? ([2600:8803:e7e4:500:aace:f8aa:bd9a:c085])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71dfa29b71esm1703805eaf.8.2026.12.15.06.13.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 06:13:48 -0800 (PST)
Message-ID: <cfc9f528-9080-488c-8750-c95bb181cd71@baylibre.com>
Date: Tue, 15 Dec 2026 08:13:47 -0600
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 1/2] iio: adc: ti-ads1018: add a lock for chan_data
To: Kurt Borja <kuurtb@gmail.com>, Jonathan Cameron <jic23@kernel.org>,
 =?UTF-8?Q?Nuno_S=C3=A1?= <nuno.sa@analog.com>,
 Andy Shevchenko <andy@kernel.org>
Cc: linux-iio@vger.kernel.org, Chris Hall <c-hall@ti.com>,
 Patrick Edwards <pedwards@ti.com>
References: <20261214-ti-ads1018-attrs-while-buffering-v2-0-6be7052d51d9@baylibre.com>
 <20261214-ti-ads1018-attrs-while-buffering-v2-1-6be7052d51d9@baylibre.com>
 <DNKVYBODNDST.12BL3VOTLM161@gmail.com>
Content-Language: en-US
From: David Lechner <dlechner@baylibre.com>
In-Reply-To: <DNKVYBODNDST.12BL3VOTLM161@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/14/26 6:38 PM, Kurt Borja wrote:
> On Mon Dec 14, 2026 at 2:18 PM -03, David Lechner (TI) wrote:
>> Add a mutex to protect chan_data instead of relying on the lock taken
>> by iio_device_claim_direct().
>>
>> This is in preparation for reading scale and sampling_frequency without
>> claiming direct mode.
>>
>> Signed-off-by: David Lechner (TI) <dlechner@baylibre.com>
>> ---
>>  drivers/iio/adc/ti-ads1018.c | 23 ++++++++++++++++++++++-
>>  1 file changed, 22 insertions(+), 1 deletion(-)
>>
>> diff --git a/drivers/iio/adc/ti-ads1018.c b/drivers/iio/adc/ti-ads1018.c
>> index 8f2d03eee77b6..9b6ece25270bd 100644
>> --- a/drivers/iio/adc/ti-ads1018.c
>> +++ b/drivers/iio/adc/ti-ads1018.c
>> @@ -13,6 +13,7 @@
>>  #include <linux/interrupt.h>
>>  #include <linux/math.h>
>>  #include <linux/module.h>
>> +#include <linux/mutex.h>
>>  #include <linux/spi/spi.h>
>>  #include <linux/types.h>
>>  #include <linux/units.h>
>> @@ -89,6 +90,8 @@ struct ads1018 {
>>  	struct gpio_desc *drdy_gpiod;
>>  	int drdy_irq;
>>  
>> +	/* Protects chan_data */
>> +	struct mutex lock;
>>  	struct ads1018_chan_data chan_data[ADS1018_CHANNELS_MAX];
>>  	const struct ads1018_chip_info *chip_info;
>>  
>> @@ -249,7 +252,6 @@ static int ads1018_single_shot(struct ads1018 *ads1018,
>>  {
>>  	u8 max_drate_mode = ads1018->chip_info->num_data_rate_mode_to_hz - 1;
>>  	u32 drate = ads1018->chip_info->data_rate_mode_to_hz[max_drate_mode];
>> -	u8 pga_mode = ads1018->chan_data[chan->scan_index].pga_mode;
> 
> This will conflict with the sampling frequency patch [1]. Wouldn't it be
> better to have a single series for all of these improvements?

Oops. The mutex was added in v2 so I wasn't thinking about the other patches
anymore. We can let this sit until the others have landed and then I can
rebase.

> 
>>  	struct spi_transfer xfer[2] = {
>>  		{
>>  			.tx_buf = ads1018->tx_buf,
>> @@ -265,9 +267,14 @@ static int ads1018_single_shot(struct ads1018 *ads1018,
>>  			.len = sizeof(ads1018->rx_buf[0]),
>>  		},
>>  	};
>> +	u8 pga_mode;
>>  	u16 cfg;
>>  	int ret;
>>  
>> +	mutex_lock(&ads1018->lock);
>> +	pga_mode = ads1018->chan_data[chan->scan_index].pga_mode;
>> +	mutex_unlock(&ads1018->lock);
> 
> The change introduced in [1] will also need mutex protection.
> 
>> +
>>  	cfg = ADS1018_CFG_VALID | ADS1018_CFG_OS_TRIG;
>>  	cfg |= FIELD_PREP(ADS1018_CFG_MUX_MASK, chan->scan_index);
>>  	cfg |= FIELD_PREP(ADS1018_CFG_PGA_MASK, pga_mode);
>> @@ -313,7 +320,9 @@ ads1018_read_raw_direct_mode(struct iio_dev *indio_dev,
>>  	case IIO_CHAN_INFO_SCALE:
>>  		switch (chan->type) {
>>  		case IIO_VOLTAGE:
>> +			mutex_lock(&ads1018->lock);
>>  			pga_mode = ads1018->chan_data[addr].pga_mode;
>> +			mutex_unlock(&ads1018->lock);
>>  			*val = chip_info->pga_mode_to_gain[pga_mode][0];
>>  			*val2 = chip_info->pga_mode_to_gain[pga_mode][1];
>>  			return IIO_VAL_INT_PLUS_NANO;
>> @@ -328,7 +337,9 @@ ads1018_read_raw_direct_mode(struct iio_dev *indio_dev,
>>  		}
>>  
>>  	case IIO_CHAN_INFO_SAMP_FREQ:
>> +		mutex_lock(&ads1018->lock);
>>  		drate_mode = ads1018->chan_data[addr].data_rate_mode;
>> +		mutex_unlock(&ads1018->lock);
>>  		*val = chip_info->data_rate_mode_to_hz[drate_mode];
>>  		return IIO_VAL_INT;
>>  
>> @@ -394,7 +405,9 @@ ads1018_write_raw_direct_mode(struct iio_dev *indio_dev,
>>  		if (i == ADS1018_NUM_PGA_MODES)
>>  			return -EINVAL;
>>  
>> +		mutex_lock(&ads1018->lock);
>>  		ads1018->chan_data[chan->scan_index].pga_mode = i;
>> +		mutex_unlock(&ads1018->lock);
>>  		return 0;
>>  
>>  	case IIO_CHAN_INFO_SAMP_FREQ:
>> @@ -405,7 +418,9 @@ ads1018_write_raw_direct_mode(struct iio_dev *indio_dev,
>>  		if (i == info->num_data_rate_mode_to_hz)
>>  			return -EINVAL;
>>  
>> +		mutex_lock(&ads1018->lock);
>>  		ads1018->chan_data[chan->scan_index].data_rate_mode = i;
>> +		mutex_unlock(&ads1018->lock);
>>  		return 0;
>>  
>>  	default:
>> @@ -491,8 +506,10 @@ static int ads1018_buffer_preenable(struct iio_dev *indio_dev)
>>  
>>  	addr = find_first_bit(indio_dev->active_scan_mask,
>>  			      iio_get_masklength(indio_dev));
>> +	mutex_lock(&ads1018->lock);
>>  	pga = ads1018->chan_data[addr].pga_mode;
>>  	drate = ads1018->chan_data[addr].data_rate_mode;
>> +	mutex_unlock(&ads1018->lock);
>>  
>>  	cfg = ADS1018_CFG_VALID;
>>  	cfg |= FIELD_PREP(ADS1018_CFG_MUX_MASK, addr);
>> @@ -642,6 +659,10 @@ static int ads1018_spi_probe(struct spi_device *spi)
>>  	ads1018->spi = spi;
>>  	ads1018->chip_info = info;
>>  
>> +	ret = devm_mutex_init(dev, &ads1018->lock);
>> +	if (ret)
>> +		return ret;
> 
> I think chan_data initialization below should also be protected.

We usually don't do locking in the probe function since there is no
possibility of concurrent use yet. The sysfs attributes are not created
until after the initialization is done.

> 
>> +
>>  	indio_dev->modes = INDIO_DIRECT_MODE;
>>  	indio_dev->name = info->name;
>>  	indio_dev->info = &ads1018_iio_info;
> 
> [1] https://lore.kernel.org/linux-iio/20261209-ti-ads1018-single-shot-samp-freq-v1-1-807334b481d8@baylibre.com/
> 

