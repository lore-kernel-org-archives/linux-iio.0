Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797263642;
	b=J/BR9uytgY3wVFtlxTtwQHFhzSUuUhU8mVn78oV5pYyvWifk0tDpw3QcofwB+aHaH4A4
	 9qfa8iCjps6oyiTE7YnIFwk4j7I3FANbkFa6jd8rN0lnQmZA4S0GroWNB7e48bckCya0I
	 D5Kkj4Mu1KkCgvcjV/UR7EzZsEzMAiYmrcqlDgkJukzsxEb+LkOHLnKu6GBdK1RuzrYjC
	 nmvcJoGyW+8C4U/XdvvfZqc5NLF4eo+9k1kO6rEhh6na+T8h5kztHbE+DFhgOSYAkiNWP
	 BP2DtqKrbC7ko7PPK8Ki7gXwCbb28CINy25fLX4QP5PWkU4DB98XjhMcJm/Yull5YfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797263642;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Kkqnps3z41TmgZiK0jthKyrX12dK/q8bsREYEetAh0Y=;
	b=NO3TbJ/CMB2UutmmlKZXgNGzCQ3LDxr9Xd77oQClMs16mOmj81fRDiz1pZZNRsRUiTgp
	 xCztbM/Lb2FYrSb5n6mKO9w1l9D/Zd98HWUHlXgkMehECTjwflWb6rewKjuEK7ZsmOkha
	 LA9mNkMyYZdV/MXgi9LU/EVSpwJTz8T0XJ7npXquMyYWu0bCqUxGZmvgPIyskZLuTnI9T
	 htjMNRYBcByStT08U6lHP8xzi2k6SHZOIfb2zQGSbdUaHAq7xzLT0YVXiKqElsjr3d8G8
	 D7Z3c6fFMM986KrboJh9dxqeJ3JdYXeS1hMNy9SfrSWs6EbbNuJUep7cq4A9c9tT82w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Ru5KD4sd;
	arc=none smtp.remote-ip=209.85.167.176
Received: from mail-oi1-f176.google.com (mail-oi1-f176.google.com [209.85.167.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09907606A31D
	for <linux-iio@vger.kernel.org>; Mon, 14 Dec 2026 15:54:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09907606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Ru5KD4sd
Received: by mail-oi1-f176.google.com with SMTP id 5614622812f47-4e4a4d77e5bso130956b6e.0
        for <linux-iio@vger.kernel.org>; Mon, 14 Dec 2026 07:54:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797263640; x=1797868440; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Kkqnps3z41TmgZiK0jthKyrX12dK/q8bsREYEetAh0Y=;
        b=Ru5KD4sdR/F0Bex7I4vhyCv0ymVIZJkjbobuXd9HGoyefGiYU1+uibou8/NcimA6hn
         HPB86L/xTxP7E1yMw9VtK6ol6wjiMozC6U5JEzVM9BqTkOhKcQZUyymtxiqo2HFeAUzK
         KL0GO52akz8jiGigd/bXxl5lXlpm9EW3o5mY4zDwSpKQN6+sqTJmJV15uh5JCZdBctfJ
         JEaZRrwo8TNSFrXfMrRF7aaHvQOIZVqYfttW+HI5s0VVyoJ6ONtqWEpl72cPSUIcVl/T
         LuLAkbfDaKd1j7Q/m1rTjzGqp/NMB8WE2BT3uaMbwFljgxCCXcFwaTiUCDiWIqO7RI2t
         R8mg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797263640; x=1797868440;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Kkqnps3z41TmgZiK0jthKyrX12dK/q8bsREYEetAh0Y=;
        b=LKLR+mdpy4qyCv/a0efERM+zJjgt3InbXTque70yvBK928+0NJTkprvRSMX7k+TeKW
         y/ii/HR5NfHcOn0JwZhFtnQMt5QuuSHWNXDM7wKLfJLc0RfQX2j7NLlJrk5H/OC+4VXr
         ayU8WQgDcUzFI6yYKJbGPfw2uti3HJBfhwWfwsPmhjla7g0idHkgwdC9yHjt8plN661L
         dXV86mfS/nPCPxlPtOskPkSUHZj0qPbxZlSWkrjdzayrFlK8Tv4p8gvjaLQ4J8p4GYwH
         HOkRPxFMPD/ARKmdS+g7Q9CgK3eh3sIXjfOr0TPqHDm99IHUlCY0mu3/3lvHiKUTqZLd
         HpJg==
X-Forwarded-Encrypted: i=1; AL+hErHP9Sbs0HOkByIjAvbb8aXDFkEfE8FugTBM2JFugGc0ep0EZOgjCju6hTVEQ+l1wT7yff8mNDGPD18=@vger.kernel.org
X-Gm-Message-State: APuU4Z8hevuMhO2Wxx0PCONaSm8ZSMXR8XgC5orr+o2vtS00gIp2kg5q
	9cEKCFtieJ7LlsD1+J3FZExK8vczbp7lgMY1jGdgJZMcDwdVzbBi9yVXPU3HJa1QvQI=
X-Gm-Gg: AZFdTZdb0x8AkvlUwkDNVTdY9x9ScnKxB3Q11uwL4B1yYL07jS+RbwzzsiMWlpQZPS1
	Honijor/DzSOgvs29oQFqDrqj+WrjsraxxfhraErIiVPGsKtWkiDh1aKIGEvDNFls3QfsqGCMqZ
	G0q86qDjN1reiGuvxuwT4LbHtS+ptZ4HPjbmWp+N6CU8B0NyVfaXZ76G3iZJmxy+NdNc/eBZHie
	rHRktOwQj9BIb7UOrwCK2/VHbpuNTYfXeN/U8lLltTo/Z+jjPfSeECA6b3S7c4Gz70HT4iD+Mqe
	rxrXwOCyiTl0sUJwnqR2kU1m0G9cNr30rB7LhPvRCgrXi/o1mDrB8arAoPr/A4i3TForezpminQ
	D9gu8Wac0ea6aPuAYUwZihjJQr5QasRtuzV1gZFvOnmWNHYK6xEGd4t1YzHy4IEPFGp28rRytpc
	/Q15BAgQHr0M24Q5fUz3VG/NOZiVQ7CTyo8gG9nFFTGdL8KPfKuaw5qEHUeR7F9OwswTSGcAq6M
	QXBoxSN3eOLhM5Bcvx4AMZ4zh0bidrwJLGU1znzfwzu0dNwLHwf1oCyBmGu6ZCPqIPr5c3sDUgm
	GRVl+5SQujd+R2edQdMwAqX+oizwqIwl0twj05qGoeS1KfuACj33uN4rGX1678L1xiFH1SYPaJI
	ECh4MZ7//90m3lukFt72ESKg3
X-Received: by 2002:a05:6809:354:20b0:4b8:46e3:e221 with SMTP id 5614622812f47-58034dc80ddmr185232b6e.13.1797263639761;
        Mon, 14 Dec 2026 07:53:59 -0800 (PST)
Received: from ?IPV6:2600:8803:e7e4:500:300e:26ab:7b88:ccd9? ([2600:8803:e7e4:500:300e:26ab:7b88:ccd9])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57fe70be127sm6028050b6e.3.2026.12.14.07.53.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 07:53:58 -0800 (PST)
Message-ID: <be69bf7b-19fa-47b2-b0b5-1445c5911512@baylibre.com>
Date: Mon, 14 Dec 2026 09:53:56 -0600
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
Subject: Re: [PATCH] iio: adc: ad4030: Add support for AD4032-24
To: =?UTF-8?Q?Nuno_S=C3=A1?= <nuno.sa@analog.com>,
 Jonathan Cameron <jic23@kernel.org>
Cc: Jakkapong Saksrisuwan <me@jakkapong.dev>, linux-iio@vger.kernel.org,
 Michael.Hennerich@analog.com, eblanc@baylibre.com, andy@kernel.org,
 Marcelo.Schmitt@analog.com, linux@analog.com
References: <20261209025523.80747-1-me@jakkapong.dev>
 <20261214032323.7d8a37e9@jic23-hlaptop>
 <20261214125902.abd86a778e2a37ab@analog.com>
Content-Language: en-US
From: David Lechner <dlechner@baylibre.com>
In-Reply-To: <20261214125902.abd86a778e2a37ab@analog.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 12/14/26 6:59 AM, Nuno Sá wrote:
> On Mon, 14 Dec 2026 03:23:23 +0000, Jonathan Cameron wrote:
>> On Wed,  9 Dec 2026 09:55:23 +0700
>> Jakkapong Saksrisuwan <me@jakkapong.dev> wrote:
>>
>>> The AD4032-24 is the 500 kSPS version of the 2 MSPS AD4030-24. The
>>> binding and Documentation/iio/ad4030.rst already list it.
>>>
>>> Add it to the driver, with its chip grade, a 2000 ns conversion cycle
>>> time and a maximum sampling frequency of 500 kHz.
>>>
>>> Datasheet: https://www.analog.com/media/en/technical-documentation/data-sheets/ad4030-24-4032-24.pdf
>>> Signed-off-by: Jakkapong Saksrisuwan <me@jakkapong.dev>
>>> ---
>>>
>>> Notes:
>>>     The chip grade, cycle time and maximum rate were checked against
>>>     datasheet Rev. B. Build-tested (W=1, C=1) only; I do not have the
>>>     hardware.
>> I'm nervous about taking patches like this.  Sure it is common to
>> support a superset of what people have to hand for testing but that
>> is normally the original author who is hopefully very familiar with
>> the datasheets for the family.
> 
> Yeah, the patch looks clean but without testing on real HW, I'm also a
> bit on the defensive side. Even more being this a non trivial driver.
> 
> OTOH, I can see this part is supported in our out of tree driver (we're
> still missing some stuff on this one so we can drop the original one we
> had) and Marcelo added support for this one [1]. So:
> 
> +Cc Marcelo. He is on vacations AFAIK so it might take a while for him
> to give feedback on this one
> 
> [1]: https://github.com/analogdevicesinc/linux/pull/2478
> 
> - Nuno Sá
> 
>>
>> As such I'm going to leave this one until Esteban or one of the Analog
>> Devices folk has time to take a look.
>>
>> Jonathan
>>
>>>     
>>>     AI assistance: Claude analysed the problem, checked the datasheet
>>>     with my confirmation, wrote the commit message, and a local Qwen
>>>     model applied the edit.
>>>
>>>  drivers/iio/adc/ad4030.c | 21 +++++++++++++++++++++
>>>  1 file changed, 21 insertions(+)
>>>
>>> diff --git a/drivers/iio/adc/ad4030.c b/drivers/iio/adc/ad4030.c
>>> index d619501290831..beebddacfb336 100644
>>> --- a/drivers/iio/adc/ad4030.c
>>> +++ b/drivers/iio/adc/ad4030.c
>>> @@ -44,6 +44,7 @@
>>>  #define AD4030_REG_PRODUCT_ID_H				0x05
>>>  #define AD4030_REG_CHIP_GRADE				0x06
>>>  #define     AD4030_REG_CHIP_GRADE_AD4030_24_GRADE	0x10
>>> +#define     AD4030_REG_CHIP_GRADE_AD4032_24_GRADE	0x12
>>>  #define     AD4030_REG_CHIP_GRADE_AD4630_16_GRADE	0x03
>>>  #define     AD4030_REG_CHIP_GRADE_AD4630_24_GRADE	0x00
>>>  #define     AD4030_REG_CHIP_GRADE_AD4632_16_GRADE	0x05
>>> @@ -1646,6 +1647,24 @@ static const struct ad4030_chip_info ad4030_24_chip_info = {
>>>  	.max_sample_rate_hz = 2 * HZ_PER_MHZ,
>>>  };
>>>  
>>> +static const struct ad4030_chip_info ad4032_24_chip_info = {
>>> +	.name = "ad4032-24",
>>> +	.available_masks = ad4030_channel_masks,
>>> +	.channels = {
>>> +		AD4030_CHAN_DIFF(0, ad4030_24_scan_types),
>>> +		AD4030_CHAN_CMO(1, 0),
>>> +		IIO_CHAN_SOFT_TIMESTAMP(2),
>>> +	},
>>> +	.offload_channels = {
>>> +		AD4030_OFFLOAD_CHAN_DIFF(0, ad4030_24_offload_scan_types),
>>> +	},
>>> +	.grade = AD4030_REG_CHIP_GRADE_AD4032_24_GRADE,
>>> +	.precision_bits = 24,
>>> +	.num_voltage_inputs = 1,
>>> +	.tcyc_ns = AD4632_TCYC_ADJUSTED_NS,
>>> +	.max_sample_rate_hz = 500 * HZ_PER_KHZ,
>>> +};
>>> +
>>>  static const struct ad4030_chip_info ad4630_16_chip_info = {
>>>  	.name = "ad4630-16",
>>>  	.available_masks = ad4630_channel_masks,
>>> @@ -1770,6 +1789,7 @@ static const struct ad4030_chip_info adaq4224_chip_info = {
>>>  
>>>  static const struct spi_device_id ad4030_id_table[] = {
>>>  	{ .name = "ad4030-24", .driver_data = (kernel_ulong_t)&ad4030_24_chip_info },
>>> +	{ .name = "ad4032-24", .driver_data = (kernel_ulong_t)&ad4032_24_chip_info },
>>>  	{ .name = "ad4630-16", .driver_data = (kernel_ulong_t)&ad4630_16_chip_info },
>>>  	{ .name = "ad4630-24", .driver_data = (kernel_ulong_t)&ad4630_24_chip_info },
>>>  	{ .name = "ad4632-16", .driver_data = (kernel_ulong_t)&ad4632_16_chip_info },
>>> @@ -1782,6 +1802,7 @@ MODULE_DEVICE_TABLE(spi, ad4030_id_table);
>>>  
>>>  static const struct of_device_id ad4030_of_match[] = {
>>>  	{ .compatible = "adi,ad4030-24", .data = &ad4030_24_chip_info },
>>> +	{ .compatible = "adi,ad4032-24", .data = &ad4032_24_chip_info },
>>>  	{ .compatible = "adi,ad4630-16", .data = &ad4630_16_chip_info },
>>>  	{ .compatible = "adi,ad4630-24", .data = &ad4630_24_chip_info },
>>>  	{ .compatible = "adi,ad4632-16", .data = &ad4632_16_chip_info },
>>>
>>> base-commit: b9e48c71faf371d5866a7ac3eeb7bcc2779ad95b
> 

We didn't have hardware to test the other speed grades on some of the other
ones we added already either. So not sure why we added this one to DT but
left it out of the driver. So I don't see any issues with adding it. Only
difference is max speed. (Apparently there are 20-bit versions of these
chips too, but I would not add those without testing.)

Reviewed-by: David Lechner <dlecher@baylibre.com>

