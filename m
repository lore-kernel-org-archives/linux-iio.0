Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798048892;
	b=S0iLo/62PqBnf3/5RrDqtlTJ57aegWiTwsni8U8IErl16+YAnwpjGbsZPKRSNnbuoxua
	 s3+0fj4E0JjrDP1RYjgn6iB8UJ81Kox73WYdkZT1foJQ5j70J4PHXizVEFMKU1u1jFEj5
	 uyTo2yn0CeTTdKNky84tYA7HTkgkMh4ixwR8jlPLv5dwGY8bWk1Z9b5Q4J3t5LDd42aI1
	 XPmGT480ZuYVeRYibKmBCZI2lLniulOytMzK+nBUjLKtARCGXT/jCq0zsS/lJTm8/Jh7Y
	 Kw8Mjd1OjV+8d2pIN2V1u74SwKfH/ymaa4XxP7kTP862ASfrXMzaoNUwYy2Ls3tppLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798048892;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=cfiBkw6flX6a8vGfIVO0a/tFPS6M5Uoh1ngRyiaxC4k=;
	b=0Ob7KwIe+J+SWvhbLRXEpFrBouu72gOdaW54hZ7w8NT1RBw+MqUu3ctHWxEL+9qGHln+
	 vVO95jqPOn1ragnuZATSzWyevH+40gjm6Mu/WtN1pr81ZCjx83/xOruMJQRp28JfBvRmj
	 NHeN4LrUkYeoEBVWFr9k4mCK/Bhh5HHUjSIaJHS/z3x3i2+q/FcuteSvQGgBkOn90NxxZ
	 NHxZsv2tARKxZSUp5Dm+NijeaXpCX32mugqfMPSFGfDsGwqZJA98oAHwqgqDCHxdpTbvN
	 Buysk9upScqFvrF3LS4D7utAIq0HKRI6b0GvrDqNzCGifgrWrPR9FEDad5ssl1wLLFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="KxX+l/LN";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEDCB606A31A
	for <linux-iio@vger.kernel.org>; Wed, 23 Dec 2026 18:01:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KxX+l/LN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4F7661F000D9;
	Wed, 23 Dec 2026 18:01:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798048892;
	bh=cfiBkw6flX6a8vGfIVO0a/tFPS6M5Uoh1ngRyiaxC4k=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=KxX+l/LNQaBgujLXBBiQczh+bMbkMrb4e7BrFPCRKNlPQBwCE2V8qGo6EWghyxZcR
	 kRZZmo479w1t0Ik+XUlTWNhJKtaRw8Up/6twIEQEjEKfud7tcWhI6LZIF1Eq9b6N25
	 pEv9KlOCa5z+vLmOfX8pAz+/ulI38j3/pPePqf8UPlyiUNYnO6TPTnEsMyP93slTQP
	 ZiSMKCKiAgv/Gx5ESsHsRKYEQEDeQ/YE3jbPW89rJZQwnrzkrWfcwcA8YI5t99Rkl2
	 7zG3wZ2FWlANWd4HyzlltuONMRAB+m+KKimdKpC6ZiNUtq+Mzuqy38yFoGStniopJ5
	 aDMvUlpKn46WQ==
Date: Wed, 23 Dec 2026 18:01:24 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Viral Patel <viral8854@gmail.com>
Cc: David Lechner <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 linux-iio@vger.kernel.org
Subject: Re: [PATCH v2] iio: magnetometer: tle493d: Enforce power-cycle time
 after enabling vdd
Message-ID: <20261223180124.6d17cdb8@jic23-hlaptop>
In-Reply-To: <20261222-tle493d-vdd-delay-v2-1-a21353a6c6b7@gmail.com>
References: <20261222-tle493d-vdd-delay-v2-1-a21353a6c6b7@gmail.com>
X-Mailer: Claws Mail 4.4.1 (GTK 3.24.52; x86_64-pc-linux-gnu)
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Tue, 22 Dec 2026 23:14:41 +0530
Viral Patel <viral8854@gmail.com> wrote:

> The datasheet specifies a power-cycle time, tAPC, of up to 400 us,
> measured from vdd reaching 0 V at power down to vdd being back up. The
> driver does not know when vdd was last turned off, for example if it is
> unbound and quickly bound again.
> 
> Sleep for the maximum tAPC after enabling vdd, so that it has always
> elapsed before the sensor is accessed. This also covers the 10 us
> maximum supply ramp time (tPUP).

No it doesn't.  When that says maximum, it's about how slow a ramp can
be without browning out the device.  The actual ramp speed is a property
of the circuit and the regulator being enabled, not something this driver
needs to care about.

Anyhow I'll just delete that sentence whilst applying.

Applied, thanks!

Jonathan



> 
> Signed-off-by: Viral Patel <viral8854@gmail.com>
> ---
> This applies on top of the testing branch, where the driver was added
> in 22e29c7007ef ("iio: magnetometer: add Infineon TLE493D-W2B6 driver").
> Jonathan, feel free to fold it into that commit instead.
> 
> Build-tested only (W=1, sparse), as my board is not available right
> now. vdd is always on there, so it would not show the difference
> anyway.
> 
> AI disclosure: Claude (via Claude Code) wrote the patch and the commit
> message at my request. The delay is the datasheet's tAPC figure I
> pointed to on the list, and I reviewed the change.
> ---
> Changes in v2:
> - Correct the description of tAPC: it is a power-cycle time, not the time
>   from power on to ready (Jonathan)
> - Rename the define and update the comments to match
> - No functional change
> - Link to v1: https://lore.kernel.org/r/20261222-tle493d-vdd-delay-v1-1-9f5f9a13f7ea@gmail.com
> ---
>  drivers/iio/magnetometer/tle493d.c | 8 ++++++++
>  1 file changed, 8 insertions(+)
> 
> diff --git a/drivers/iio/magnetometer/tle493d.c b/drivers/iio/magnetometer/tle493d.c
> index 6d9765ec0559..93a0017e5551 100644
> --- a/drivers/iio/magnetometer/tle493d.c
> +++ b/drivers/iio/magnetometer/tle493d.c
> @@ -91,6 +91,11 @@
>  #define TLE493D_ADDR_REG	GENMASK(4, 0)
>  
>  #define TLE493D_RESET_DELAY_US	30
> +/*
> + * Maximum tAPC in the datasheet: from vdd reaching 0 V at power down to
> + * vdd being back up. Not a power-on to ready time, which is not specified.
> + */
> +#define TLE493D_POWER_CYCLE_US	400
>  /* A full range conversion takes about 175 us */
>  #define TLE493D_CONV_US		175
>  #define TLE493D_POLL_US		50
> @@ -535,6 +540,9 @@ static int tle493d_probe(struct i2c_client *client)
>  	if (ret)
>  		return dev_err_probe(dev, ret, "failed to enable vdd regulator\n");
>  
> +	/* vdd may have only just been turned off, so allow a full power cycle */
> +	fsleep(TLE493D_POWER_CYCLE_US);
> +
>  	tle493d_reset(data);
>  
>  	ret = tle493d_init(data, iicadr);
> 
> ---
> base-commit: 0531f18b3cf9074eba0455214951a50fda55ea2a
> change-id: 20261222-tle493d-vdd-delay-4a9480b3f811
> 
> Best regards,

