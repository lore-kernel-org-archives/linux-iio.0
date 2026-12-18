Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797585087;
	b=X52HosnyRhpc9ykCz00tomE5HtQ7nVCFv/lcsDyJm7vyEknQHjlNVexJRiR7QlYdu23T
	 sakXFjgtjahzLis9SZ8VA+OOw4G7soPfSUzdYRq6wlknkFoZ6N4+xFsrq9NCHOZqM8jdr
	 Fv1rvSdJzFchi8GZlgE8Vvb3LKi+CBytT0RVHwLWrK9rxGyQbtvbKFou4JITFHZnLt1P9
	 Dz/d4vqKOPTAVME/k2+tdOoawodlrNw5G3NgrRPrJoq/gMCzbQ1OUKyB16N47Aamd00+2
	 J9EhjAdCtrE2XisDY9tDmcQvJAZf4VOC6qwviGzXncOK9GA1QHEyaute7hwQ1Qni5tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797585087;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=xdsVWaIKEeww7f49uh+Flp2aJDF0gHOeIjEcARJVvAw=;
	b=kdYOvbHGAcAxu11XmVgKQSlcEmWL+Oh9wk0ZaT6o6D5drXiCDz3iMs52m1HnExy5Kt0B
	 v4nvoO067RT2ACWWwUmej0CqZ+Vu+uZGrjVCvrocCf1C0SPGGO9bVyDXgLuCGQlndIhO+
	 dBbxMmSeg0A6/k53B/Dh1z5fB40kN4K9GDJCVBkT00Ko1vxLnTDhvmQ5JXymeMOeSQ6iC
	 5uw3psbW4Y88w3ObsxdJqHcD5th98O5ny8iIjvSEVhoifLkcHf50kd07qUXO25dMlRY1V
	 rGzN6Z2cwtsTgSr2j80RPEA0owls8tzBBtJEv3TruKCohs/rM6bXU1cdVuPIZQ4SGUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GiyxssFU;
	arc=none smtp.remote-ip=209.85.167.54
Received: from mail-lf1-f54.google.com (mail-lf1-f54.google.com [209.85.167.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A97A6606A32E
	for <linux-iio@vger.kernel.org>; Fri, 18 Dec 2026 09:11:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A97A6606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GiyxssFU
Received: by mail-lf1-f54.google.com with SMTP id 2adb3069b0e04-5c3a79f3793so1430221e87.3
        for <linux-iio@vger.kernel.org>; Fri, 18 Dec 2026 01:11:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797585085; x=1798189885; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xdsVWaIKEeww7f49uh+Flp2aJDF0gHOeIjEcARJVvAw=;
        b=GiyxssFUoDx3ggVyahKi4zMKeT21RqO8ELNb+IC7zv9I3j9zfl5XQFfQDNfJc/BDx8
         GeZ3hRtgnWMTO0vL51WmSOF+f7OzGyhNwCwYfS+dAeNfoeGUYyte2EnA+BtTy12Sp0Yf
         jqofCco8CCYhPodNfAuedFVFkk196i77JNJkogYEofQ5kXs+QSrcl2ecHdw2lRKOjx6b
         D80bmGkTgHH72GsVk9L/q0ifqxNSBNtUIsqQBmiCKHS6+Mb5wEn54h+N5uAZ34BLygyI
         e/O5NkLtwK8OfoH4H6KTW6QNuv725F1TETP9KksReRDA9VWCe479S51aIqEzS7dMsTp0
         QB8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797585085; x=1798189885;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xdsVWaIKEeww7f49uh+Flp2aJDF0gHOeIjEcARJVvAw=;
        b=KnpsVVqKZC/kF5d4MQ9YjNjtt0FdpTZ9Myg2ZzWzmt3TzwpAUVf+7gg2Nqvt7i5S+s
         3b0CnEhgJNeqAUxpXPr24S9uhPI9dV5q4tg2vNtnTt/B6wCilk1J9lYw9vSMPXq7uO92
         quASh3XqA8oXepO//TL2OIrYwQSJp/MHK6Mcmjr7Ji0hqYi+F3MODQN9KESCCGM8/e/R
         qJ9PyX9KATY79GvjhJjhzuwm/5YDhoqR9PR1iOnlf599CzigE77h2/oFC4uNO/CJeyP9
         uzjLP+rt8J2xqGCS5F3pw3zsoLgJQKEF4Leq7L5CL1+GPx3ISygYuI0W1xNOHlDsmrKc
         1unw==
X-Gm-Message-State: AB4q+uHilWkYDuwVRBp6muGCxtSmgB1mXYBmw0zhva6CCVUNpCNuCrbz
	AK+4MeYC9OYp8JXp9eEoFok/JVzRDcZDp06Hgio+I4wjWCiWU1/Mq382
X-Gm-Gg: AZFdTZeHnXr46vpNgIC8go3KvvQtZ84xVFS8l+knjuUOrp1XVMjARWT6QCyCI14ZGgL
	pmF69169P5e2ZEQQyV5N00txNY5FOZVKcdFDNQc5bxykxrDdmJnFpZa/oNENoAelSBCJOdBIqVk
	W6C62WyE9sCyTFokTIRtiSl3AyNns1ybqw7/2HzmMC1lW9MFe4zEEu9rv4DzPfSBA/dsQsK/qNT
	OqJ/pwFTtrUbaWdYWdO+UvTKPt5ixeGUygWXRxFPYkDIxiYN/TA4eVbuj6araq4Sxo9yyKViXYN
	wGSfMGUVC/91PeLdt8IbgBm+yHusww6njRDiFhlkib39LBYscl7r5cFQZ/Wh4AOTlHIadCEkZJF
	0/JSc+bwmhsn2GiXj86MkBWv6bgn9kXvXfFfGTMHoA1hyl5KPwGymiFyS3yaZv/i+k2mWITDmLv
	jVRRXHlDv8BKJs3cRDmaJuq+m1ueQIefHuyTX60LH692S+OgQZ2uMFMDhCo+2z9yFu0s7AJ214D
	dorS9QaEAAiQktEYbVidJyUWdyBwcDco8K3PAGNc9zKEspc83Mlq/q25kxIk2ug0rStCHXZBZSR
	3MqHjXJ9OrH8awg5fUS4gE5C2fUWT9C7tNieMPYGLbnoAWL7A+7ouY3LO+7kfcbvmT1Eslc1ust
	U7q1oDS9zQM78QPNWKFV2Y2hzTrGretQ=
X-Received: by 2002:a05:6512:308b:b0:5c5:6c3a:3bc8 with SMTP id 2adb3069b0e04-5c56c3a3e76mr437589e87.16.1797585084519;
        Fri, 18 Dec 2026 01:11:24 -0800 (PST)
Received: from ?IPV6:2a10:a5c0:800d:dd00:8fdf:935a:2c85:d703? ([2a10:a5c0:800d:dd00:8fdf:935a:2c85:d703])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c56dccedf7sm277067e87.2.2026.12.18.01.11.23
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 01:11:24 -0800 (PST)
Message-ID: <6b5117b8-80e5-4bd4-bcd2-0208fc512320@gmail.com>
Date: Fri, 18 Dec 2026 11:11:22 +0200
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
Subject: Re: [PATCH 3/4] iio: accel: kx022a: support per-chip ODR mapping and
 watermark callbacks
To: rva333@protonmail.com, Jonathan Cameron <jic23@kernel.org>,
 David Lechner <dlechner@baylibre.com>, =?UTF-8?Q?Nuno_S=C3=A1?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-iio@vger.kernel.org, devicetree@vger.kernel.org
References: <20261217-6768-kx022-v1-0-490d0ccd4c57@protonmail.com>
 <20261217-6768-kx022-v1-3-490d0ccd4c57@protonmail.com>
Content-Language: en-US, en-AU, en-GB, en-BW
From: Matti Vaittinen <mazziesaccount@gmail.com>
In-Reply-To: <20261217-6768-kx022-v1-3-490d0ccd4c57@protonmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 17/12/2026 15:31, Roman Vivchar via B4 Relay wrote:
> From: Roman Vivchar <rva333@protonmail.com>
> 
> Prepare driver for supporting other accelerometers that use different
> output data rate encoding, fewer G-range entries, and a bigger FIFO
> watermark.
> 
> Add per-chip ODR register value mapping, FIFO watermark configuration
> callback to kx022a_chip_info struct and bump stored watermark to u16.
> Also, add bounds check in the kx022a_reg2scale() function.
> 
> No functional change for existing chips.
> 
> Signed-off-by: Roman Vivchar <rva333@protonmail.com>

Hi Roman,

Thanks a lot for adding the support for kx120-1089! It's great to 
support more ICs which are used in real products :) And what comes to my 
reviews, I have not directly worked with this component, what ever 
information I may have comes from documents and haven't been tested on 
HW by me. Hence, I may miss something, and if you think I write some 
nonsense, please let me know ;)

> ---
>   drivers/iio/accel/kionix-kx022a.c | 65 +++++++++++++++++++++++++++++----------
>   drivers/iio/accel/kionix-kx022a.h |  6 ++++
>   2 files changed, 55 insertions(+), 16 deletions(-)
> 
> diff --git a/drivers/iio/accel/kionix-kx022a.c b/drivers/iio/accel/kionix-kx022a.c
> index a132af87fb5e..870729cfeef0 100644
> --- a/drivers/iio/accel/kionix-kx022a.c
> +++ b/drivers/iio/accel/kionix-kx022a.c
> @@ -296,7 +296,7 @@ struct kx022a_data {
>   	 * concurrent accesses.
>   	 */
>   	struct mutex mutex;
> -	u8 watermark;
> +	u16 watermark;
>   
>   	__le16 *fifo_buffer;
>   
> @@ -398,6 +398,10 @@ static const unsigned int kx022a_odrs[] = {
>   	5 * MEGA,
>   };
>   
> +static const u8 kx022a_odr_regvals[] = {
> +	0x0, 0x1, 0x2, 0x3, 0x4, 0x5, 0x6, 0x7, 0x8,
> +};

nit:
This slightly bugs me. The kx120-1089 has a full set of ODR selectors, 
from 0 to 11, so simple array, directly indexed by ODR selector should 
work for it as well. I think it keeps things simple. Adding these 
selectors to private data is a bit 'meh' to me.

I know the higher ODR modes aren't supported in low-power moder, so we 
should have logic to check the power-mode and decline ODR changes in 
unsupported power-mode, or change the power-mode if high ODR is 
requested. The kx120-1089 supports larger (2048 bytes if I'm not 
mistaken) FIFO as you say. I think it would make sense to support also 
higher data-rates for it, which would require us to ensure the proper 
power-mode being used. In HiRes mode, each sample takes 2 bytes which 
makes 6 bytes for 3 axis. AFAICS the kx120-1089 can thus fit 341 
measurements in a FIFO. Evem with the maximum 1600Hz ODR, this means the 
FIFO needs to be read approximately 5 times / second. It is rather much, 
but might not be impossible, so I suppose supporting this could make 
sense. That'd make it reasonable to provide the full ODR table, and only 
carry information about ODRs which are restricted to "full-power" -mode.

>   /*
>    * range is typically +-2G/4G/8G/16G, distributed over the amount of bits.
>    * The scale table can be calculated using
> @@ -451,20 +455,40 @@ static int kx022a_read_avail(struct iio_dev *indio_dev,
>   
>   #define KX022A_DEFAULT_PERIOD_NS (20 * NSEC_PER_MSEC)
>   
> -static void kx022a_reg2freq(unsigned int val,  int *val1, int *val2)
> +static int kx022a_reg2freq(struct kx022a_data *data, unsigned int val,
> +			   int *val1, int *val2)
>   {
> -	*val1 = kx022a_accel_samp_freq_table[val & KX022A_MASK_ODR][0];
> -	*val2 = kx022a_accel_samp_freq_table[val & KX022A_MASK_ODR][1];
> +	int i;
> +
> +	val &= KX022A_MASK_ODR;
> +
> +	for (i = 0; i < ARRAY_SIZE(kx022a_accel_samp_freq_table); i++) {
> +		if (data->chip_info->odr_regvals[i] == val) {
> +			*val1 = kx022a_accel_samp_freq_table[i][0];
> +			*val2 = kx022a_accel_samp_freq_table[i][1];
> +			return 0;
> +		}
> +	}
> +
> +	dev_err(data->dev, "Invalid ODR\n");
> +	return -EINVAL;
>   }

Please, see my comment above. I'd like to keep this clean and lean 
direct array indexing by having all kx120 ODRs in the table. I also 
wonder if we should ensure that we pass valid ODR selector already by 
caller. That'll also keep this as a very simple void converter.

If all the ODRs can't be supported (for power-mode/resolution related 
reasons), then we might either initialize the unavailable ODRs to -1 in 
ODR table, and do direct indexing with check that the ODR is not -1. (We 
need to keep the max ODR index check though, to see we aren't accessing 
out of bounds). Or, we could add a sensor specific odr_check() function, 
which can validate the ODR before calling this one. Such an odr_check() 
could then be the proper place to ensure the correct power-mode for 
requested ODR.

> -static void kx022a_reg2scale(struct kx022a_data *data, unsigned int val,
> -			     unsigned int *val1, unsigned int *val2)
> +static int kx022a_reg2scale(struct kx022a_data *data, unsigned int val,
> +			    int *val1, int *val2)
>   {
>   	val &= KX022A_MASK_GSEL;
>   	val >>= KX022A_GSEL_SHIFT;
>   
> +	if (val >= data->chip_info->scale_table_size / 2) {
> +		dev_err(data->dev, "Invalid GSEL\n");
> +		return -EINVAL;
> +	}
> +
>   	*val1 = data->chip_info->scale_table[val][0];
>   	*val2 = data->chip_info->scale_table[val][1];
> +
> +	return 0;
>   }
>   
>   static int __kx022a_turn_on_off(struct kx022a_data *data, bool on)
> @@ -545,7 +569,8 @@ static int __kx022a_write_raw(struct iio_dev *idev,
>   
>   		ret = regmap_update_bits(data->regmap,
>   					 data->chip_info->odcntl,
> -					 KX022A_MASK_ODR, n);
> +					 KX022A_MASK_ODR,
> +					 data->chip_info->odr_regvals[n]);

As noted above, I am not so big fan of adding the regval tables.

>   		data->odr_ns = kx022a_odrs[n];
>   		kx022a_turn_on_unlock(data);
>   		return ret;
> @@ -651,13 +676,9 @@ static int kx022a_read_raw(struct iio_dev *idev,
>   		if (ret)
>   			return ret;
>   
> -		if ((regval & KX022A_MASK_ODR) >=
> -		    ARRAY_SIZE(kx022a_accel_samp_freq_table)) {
> -			dev_err(data->dev, "Invalid ODR\n");
> -			return -EINVAL;
> -		}

The removed piece could live in a sensor specific odr_check()?

> -		kx022a_reg2freq(regval, val, val2);
> +		ret = kx022a_reg2freq(data, regval, val, val2);
> +		if (ret)
> +			return ret;

So we can validate ODR prior this call and have the kx022a_reg2freq() 
never failing.

>   
>   		return IIO_VAL_INT_PLUS_MICRO;
>   
> @@ -666,7 +687,9 @@ static int kx022a_read_raw(struct iio_dev *idev,
>   		if (ret < 0)
>   			return ret;
>   
> -		kx022a_reg2scale(data, regval, val, val2);
> +		ret = kx022a_reg2scale(data, regval, val, val2);
> +		if (ret)
> +			return ret;

Hmm... If we check ODR before calling the kx022a_reg2freq(), then we 
should perhaps use similar approach for the scale as well? I am somewhat 
undecided here :)

>   
>   		return IIO_VAL_INT_PLUS_NANO;
>   	}
> @@ -986,7 +1009,7 @@ static int kx022a_fifo_enable(struct kx022a_data *data)
>   		goto err_free_out;
>   
>   	/* Update watermark to HW */
> -	ret = kx022a_fifo_set_wmi(data);
> +	ret = data->chip_info->fifo_set_wmi(data);
>   	if (ret)
>   		goto err_turn_on_out;

Seeing the kx120 spans the watermark threshold to two registers, and 
does not use the consecutive bits :rolleyes: adding this fifo_set_wmi() 
as a chip specific function does indeed feel like cleanest solution :) 
Thanks.

>   
> @@ -1194,6 +1217,7 @@ const struct kx022a_chip_info kx022a_chip_info = {
>   	.scale_table			= kx022a_scale_table,
>   	.scale_table_size		= ARRAY_SIZE(kx022a_scale_table) *
>   					  ARRAY_SIZE(kx022a_scale_table[0]),
> +	.odr_regvals			= kx022a_odr_regvals,

... as mentioned above :)

>   	.fifo_length			= KX022A_FIFO_LENGTH,
>   	.who				= KX022A_REG_WHO,
>   	.id				= KX022A_ID,
> @@ -1211,6 +1235,7 @@ const struct kx022a_chip_info kx022a_chip_info = {
>   	.inc6				= KX022A_REG_INC6,
>   	.xout_l				= KX022A_REG_XOUT_L,
>   	.get_fifo_bytes_available	= kx022a_get_fifo_bytes_available,
> +	.fifo_set_wmi			= kx022a_fifo_set_wmi,
>   };
>   EXPORT_SYMBOL_NS_GPL(kx022a_chip_info, "IIO_KX022A");
>   
Again, thanks for the patch!

Yours,
	-- Matti


-- 
Matti Vaittinen
Linux kernel developer at ROHM Semiconductor
Oulu Finland

~~ When things go utterly wrong vim users can always type :help! ~~
