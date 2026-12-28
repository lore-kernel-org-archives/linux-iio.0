Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798464361;
	b=LOAFTbwL63zOLFQ9BRrmXdhOg3KOTRxQK5QvJhn8FelGb1NYWvz2CCX5X5eziyT+N/KY
	 +ODJO0mx7ZnlHf2rVa7fXCjpUt98hhn9hb2W6BZboMX4jJSYM21H1t+wCHT4in/LWfPz1
	 C/4KQZkwhCFzOTpTxE4N6S8tzNCC33XOR/K12ESUE+qaVJYVtO7AtwuXkxf+GhCbRpG4O
	 be/4iQqaQ3iOxW8vIrJ1FqxrXykdTgK7kufbxmzeZh74SrqqIiYYNh3yHpOHoi+alnkjE
	 z1gknYgq6c7I0oaZPI3B5xgb21u1da7+QbO+rPgmx/EI/wZwn0qDyBKTQw/rf8vJoTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798464361;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=tH8vDOp+lyQQXbt4Sv7fUAZc1JeIBLxe/hop5ZGoxlM=;
	b=ZEEhvmmEAe3APAQdvl09dwR8Ulh2rWuk1/oe7eysfKgw0DaQfBMpAbPjd9lnEASagcOv
	 ajpfmarO3LZJFszX57VHlZzA8CPcprt42fmCumnfYP5+jowbtRFRjPxx0mJPlxG6ARsic
	 SJt7scEzmj2aL/SOKSwjEZz3Vhuew3lUaCyMn50DSi5IsQ/ToQ995cFELrm+BgdZxJ9iR
	 rt95lDg5C2FBuU6GMmL71E30VSqCT8x8k16BJXHuubS9J6pxYatObC/M0R51EQQ9RnTiS
	 kWLDewwpqvvIeDh3/VLHpxUvv3UBLGWznGjiWZnfdy5WMoJ/43vkKoMQuZiyBQp+C2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S9oTwK7j;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DDD1606A31F;
	Mon, 28 Dec 2026 13:26:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S9oTwK7j
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E662A1F000D9;
	Mon, 28 Dec 2026 13:25:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798464361;
	bh=tH8vDOp+lyQQXbt4Sv7fUAZc1JeIBLxe/hop5ZGoxlM=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=S9oTwK7j+T63HUJ39EarA6B4quWR4l1lrS3M4p7aUD4MGcurzzf7p9v2TS1ukYmmG
	 zlGUBpEivKmCI4wal+eKQ7Bke3vA+3V8yODKxd3+pl3l3YPw8v7VH+bHRBJzpGQ6ty
	 VvP4JPbSHd/uL6YBUNBTPyj4DHntZXDl05Ukas7mJFUQfB7lcIOuxEjWqCZqrn13x3
	 FyV2P3X6rGC9SUXRTGfiMyyo7CjP5b/BcRW1gEm8akJ+Lbqu29ICFqFRQJbs38SA2y
	 2JKuH61ZLkGoqntOqRj1sRGBhqv0iZIK5fHv1DmOcp1vevmWXhX0Eh/pWNOyWkd1Uu
	 mg+XKNMbddeWg==
Date: Mon, 28 Dec 2026 13:25:51 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Bin Kong via B4 Relay <devnull+0x200kb.gmail.com@kernel.org>
Cc: 0x200kb@gmail.com, Nuno =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>,
 linux-kernel@vger.kernel.org, David Lechner <dlechner@baylibre.com>,
 linux-arm-msm@vger.kernel.org, Andy Shevchenko <andy@kernel.org>,
 linux-iio@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] iio: adc: qcom-pm8xxx-xoadc: Assign amux_ip_rsv for
 parsed channels
Message-ID: <20261228132551.2b27c1f8@jic23-hlaptop>
In-Reply-To: <20261227-lumia-02-xoadc-rsv-v1-1-0950a874fdd0@gmail.com>
References: <20261227-lumia-02-xoadc-rsv-v1-1-0950a874fdd0@gmail.com>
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

On Sun, 27 Dec 2026 02:04:34 +0800
Bin Kong via B4 Relay <devnull+0x200kb.gmail.com@kernel.org> wrote:

> From: Bin Kong <0x200kb@gmail.com>
> 
> pm8xxx_read_channel_rsv() uses ch->amux_ip_rsv to program the
> ADC_ARB_USRP_RSV reference selection bits on variants without
> broken_ratiometric (PM8018, PM8038, and PM8921), and
> pm8xxx_xoadc_parse_channel() validates the optional "qcom,ratiometric"
> property into local variable rsv. However, ch->amux_ip_rsv is never
> assigned anywhere in pm8xxx_xoadc_parse_channel(), leaving it stuck at
> 0 (AMUX_RSV0) for every channel instead of the channel table default or
> the device-tree override.
> 
> Initialize ch->amux_ip_rsv from hwchan->amux_ip_rsv and update it with
> rsv when "qcom,ratiometric" is present.
> 
> Tested on Nokia Lumia 1020 (MSM8960 + PM8921).
> 
> Fixes: 63c3ecd946d4 ("iio: adc: add a driver for Qualcomm PM8xxx HK/XOADC")
> Cc: stable@vger.kernel.org
> Signed-off-by: Bin Kong <0x200kb@gmail.com>

Given we have to touch this code anyway to fix this bug, I think we can do
better and modernize it a bit.

The way we do optional properties today in IIO is
	const char *prop_name;

	...

	prop_name = "qcom,ratiometric";
	if (fwnode_property_present(fwnode, prop_name) {
		ret = fwnode_property_read_u32(fwnode, propname, &rsv);
		if (ret)
			return ret;

		ch->calibration = VADC_CALIB_RATIOMETRIC;
		if (rsv > XOADC_RSV_MAX) {
			dev_err(dev, "%s too large RSV value %d\n", name, rsv);
			return -EINVAL;
		}
		if (rsv == AMUX_RSV3) {
			dev_err(dev, "%s invalid RSV value %d\n", name, rsv);
			return -EINVAL;
		}

		ch->amux_ip_rsv = rsv;
	} else {
		ch->amux_ip_rsv = hwchan->amux_ip_rsv;
	}

As it both handles corrupted DT entries by error return rather than hiding them
and makes it obvious we are falling back to a default.

	
> ---
> Base: linux-next (next-20261221)
> 
> Tool disclosure: an AI coding assistant assisted with investigating the
> PM8921 XOADC miscalibration and drafting this patch; the fix was verified
> on real PM8921 hardware (Nokia Lumia 1020 RM-875) running Linux 6.12 and
> rebased onto linux-next (next-20261221).
> ---
>  drivers/iio/adc/qcom-pm8xxx-xoadc.c | 2 ++
>  1 file changed, 2 insertions(+)
> 
> diff --git a/drivers/iio/adc/qcom-pm8xxx-xoadc.c b/drivers/iio/adc/qcom-pm8xxx-xoadc.c
> index bb86b2f3a..464f84367 100644
> --- a/drivers/iio/adc/qcom-pm8xxx-xoadc.c
> +++ b/drivers/iio/adc/qcom-pm8xxx-xoadc.c
> @@ -776,6 +776,7 @@ static int pm8xxx_xoadc_parse_channel(struct device *dev,
>  	ch->label = hwchan->datasheet_name;
>  	fwnode_property_read_string(fwnode, "label", &ch->label);
>  	ch->hwchan = hwchan;
> +	ch->amux_ip_rsv = hwchan->amux_ip_rsv;
>  	/* Everyone seems to use absolute calibration except in special cases */
>  	ch->calibration = VADC_CALIB_ABSOLUTE;
>  	/* Everyone seems to use default ("type 2") decimation */
> @@ -791,6 +792,7 @@ static int pm8xxx_xoadc_parse_channel(struct device *dev,
>  			dev_err(dev, "%s invalid RSV value %d\n", name, rsv);
>  			return -EINVAL;
>  		}
> +		ch->amux_ip_rsv = rsv;
>  	}
>  
>  	/* Optional decimation, if omitted we use the default */
> 
> ---
> base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
> change-id: 20261207-lumia-02-xoadc-rsv-a46422a8cd4b
> 
> Best regards,
> --  
> Bin Kong <0x200kb@gmail.com>
> 
> 

