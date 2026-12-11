Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796981843;
	b=gGGvtDvuiMnbosQLbn8MbkEekaNSEEqK73nRk96/+bq70JZIoH5JKOId3l9NzKH6hhVX
	 FwtM40xTtcU1o9d/UVb/nZForptfQp971K+m9IaJ9nUcoyiBcQt7NOWV932Q7IAqZhbw4
	 mVsMb/6zpZCMbgAtiKkssh/AjlLEb3fCHfIeVH02X1UO+bUDt/7tndSuoaH38P2EM1WJZ
	 KqB5uBvm9WIJy8ZN92VYFcaQ7l7G2RTlqhx2C21rO39cpgZGCCp3RWfGiYw65d1vqiUfe
	 7slt1kTNlexxIHwGZvJ4+QJi/YABdiZ5ZJOFg3+RtQdmInk+bUg+p9NOIyY9uQDqGHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796981843;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:Subject:From:To:
	 Cc:References:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=heXi8XJ0L7qPZtjQlbf0iViJfGiesmckRRp8lmlFz28=;
	b=zVjopD21aaBnG+67k1UR3YIDtcW9vMGxsf/pkc9XZZNG/dGYAO00eTh/bkLg4toz5mGl
	 UyPOvKoZMpSzMRorz7uibvN8xs6pVX3giUfx8ClmUH382DZS4ZLDK9x4WvRbcqWb59BqN
	 7B9dweWBYqgYuxW4FiUZcRexm1YxhrrtVp/muo8XF8ncNA1EwruYyLsrmMzzx109co4iG
	 IQLJ9OBpUJi9enEFs4pqFW8sgQ5t8XQrmClOaVihl97WkuvX7f9YbvHbpsQL1kbGtukBR
	 a+se/tY2qwJoy+KPi9Qd1oDEprJmKntsfp7IqR1EyY1pxA179oStEuOVbgvbH+sOIFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oxgAnJge;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02F7C606A31A
	for <linux-iio@vger.kernel.org>; Fri, 11 Dec 2026 09:37:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oxgAnJge
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DB0941F0093B;
	Fri, 11 Dec 2026 09:37:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796981842;
	bh=heXi8XJ0L7qPZtjQlbf0iViJfGiesmckRRp8lmlFz28=;
	h=Date:Subject:From:To:Cc:References:In-Reply-To;
	b=oxgAnJgefv+UMNP2qpnTK0yCSvDsNyBzzABlhW3ChCCrhwH5X2KQWdIrf3Mc3RQis
	 fnqFFjU2vge/Qp48yMD+Iy3lDesE8Gsi8d3983Od3gR9ACaaBHcPz4wVk1nR7RTGfO
	 fe1z5Mj0T4B4rwfcYzYTbti3QJOCvNAjN5eqwfWQTxvQ8apeMBJ5lFJWhbU1k7uR59
	 NIpMngW/opEbA0BpF9MSodquKec8IVkCMluVcKcR55Zc3tnOxz4YuvGx7zgd3tBSZG
	 b0VLR9jaEdeT9y5vhIY9TzTk2YVvLG+sQkyhaM5UNuHOvZpDzxFtrxtUYcgD+t+xD/
	 MaS+WLzmZH9Bw==
Message-ID: <69f2518e-a436-4040-a3f9-70c3c5e69f4b@kernel.org>
Date: Fri, 11 Dec 2026 10:37:19 +0100
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Subject: Re: [PATCH] iio: adc: ti-ads1018: enable vdd supply
From: Joshua Crofts <crofts@kernel.org>
To: "David Lechner (TI)" <dlechner@baylibre.com>,
 Kurt Borja <kuurtb@gmail.com>, Jonathan Cameron <jic23@kernel.org>,
 =?UTF-8?Q?Nuno_S=C3=A1?= <nuno.sa@analog.com>,
 Andy Shevchenko <andy@kernel.org>
Cc: linux-iio@vger.kernel.org, Chris Hall <c-hall@ti.com>,
 Patrick Edwards <pedwards@ti.com>
References: <20261210-ti-ads1018-vdd-supply-v1-1-6c982ca730c6@baylibre.com>
 <dd284474-5239-458c-a2bc-e7e3ec81beb4@kernel.org>
Content-Language: en-US
In-Reply-To: <dd284474-5239-458c-a2bc-e7e3ec81beb4@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 11-Dec-26 10:33, Joshua Crofts wrote:
> On 10-Dec-26 23:50, David Lechner (TI) wrote:
>> Get and enable the vdd supply in probe, and wait for the power-up reset.
>> 
>> The devicetree binding requires vdd-supply, but the driver never enabled
>> it, so the chip only worked if the regulator happened to be on already.
>> The datasheet says to wait about 50 us after VDD is stable before
>> communicating with the chip.
>> 
>> Signed-off-by: David Lechner (TI) <dlechner@baylibre.com>
>> ---
>>  drivers/iio/adc/ti-ads1018.c | 9 +++++++++
>>  1 file changed, 9 insertions(+)
>> 
>> diff --git a/drivers/iio/adc/ti-ads1018.c b/drivers/iio/adc/ti-ads1018.c
>> index 8f2d03eee77b6..14fb8f35d9445 100644
>> --- a/drivers/iio/adc/ti-ads1018.c
>> +++ b/drivers/iio/adc/ti-ads1018.c
>> @@ -8,11 +8,13 @@
>>  #include <linux/array_size.h>
>>  #include <linux/bitfield.h>
>>  #include <linux/bitmap.h>
>> +#include <linux/delay.h>
>>  #include <linux/dev_printk.h>
>>  #include <linux/gpio/consumer.h>
>>  #include <linux/interrupt.h>
>>  #include <linux/math.h>
>>  #include <linux/module.h>
>> +#include <linux/regulator/consumer.h>
>>  #include <linux/spi/spi.h>
>>  #include <linux/types.h>
>>  #include <linux/units.h>
>> @@ -634,6 +636,13 @@ static int ads1018_spi_probe(struct spi_device *spi)
>>  	if (!info)
>>  		return -ENODATA;
>>  
>> +	ret = devm_regulator_get_enable(dev, "vdd");
>> +	if (ret)
>> +		return dev_err_probe(dev, ret, "Failed to enable vdd regulator\n");
>> +
>> +	/* Power-up reset time */
> 
> Small nit, but you could add 10.1 to the comment to reference where this is written
> in the datasheet.

Also forgot to say that this probably needs a fixes tag.

-- 
Kind regards,
Joshua Crofts

