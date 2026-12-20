Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797763100;
	b=mlaQyM7hQaZBthn7sxM0E1LvmMkAefow+xVcUpktMhxiWwJD/DLKbJEnqHP/tANKw+cy
	 U8ceJyKTN4pVUCeeyCCGu2HEJPqoq0a6RX8h9hHIpLXqc1KRZKueT8FbXRgfbMNG6/ynT
	 6KBaVD/LorKLxg/+PTq+9ixS5KU/cMVlTQB91mAqEx+h1Qc8V5j3JoXWvRb16kIr6JY8v
	 2Ovue95NWcZ50x2YNR3FV33VGG+NPxOfZY6r0HBvMzT84DR9uJls5yD4OPrXlXYNmAsSB
	 3D4THhcc/dMMElW6HTDuB+rAPMb8IdFOBWy1+Xi0EcKt+C/WJxzkAG1RDi8WnZgZfGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797763100;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=Wj8CDeFSnpKq3llGY4P1uQL2HPLNLlQlsT3lXt0b5Dc=;
	b=lpF2jHBVMfk3PR7jJGQyn+xzpC7YW7s8TSRReyR5TYI7ofj/fvrI0jfROkn/A/l6FNBd
	 r7gEkSP1UVuSN8NFJrPlBFqTseZqu5SQl9k7fNb/uOv8+QoUQVVUcCyHvk0gypgg4F4Vi
	 cH3tEAoUHfVZiox8emCARn7Lh9lQEYqPuVB/d1NHviX6Yhm8LR44VA3QgduT/flxJyV5N
	 ac4Xan6yDd5qXcKG0ml5CtHLPsqnk6NpMALYEVPJtxhEfLeCR3dv/0DvGaxjGKr2M0aGH
	 eHFrNqGkjkkfk2SZwFFmNi/1vVHZMX0ZY/AY1cciqpgb6FiZUsoXHhbBFAyVWo/mo4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RKNyhWru;
	arc=none smtp.remote-ip=192.198.163.6
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61F0D606A31A;
	Sun, 20 Dec 2026 10:38:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61F0D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RKNyhWru
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797763100; x=1829299100;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=uBLf/rb93IfGTxXsS4VTSBrI76mDXV3djaK8ALBokcc=;
  b=RKNyhWru3Vml+I3EfNmh5qXSKkmaJwpTUwdwrJ9txMrbuo+WUKMtbHrx
   pXoR6CEl6L2uvUCqHcqsdA+0vVmuGYjjRT+V/EjCGcKe215ajbEVSiLij
   JKdwjPUeD5VhxoaTsbXDoQKx4vcD030uvWg6Mht3l2g7Dp+5SaX4mSfj9
   MLhlJRVYQOs/AHZrKQ1RMwSrLtbSQrBIHn9cLptp2lEcu94J+KqeuqUpV
   JUT7gwIy1dcbg7Inn1GPOKTFFPrSKlA1Y1EyZ7qFYaUwbTmHWMrQZBq6M
   J3qUnnasnUAc/apadXqeSYKC20oswtkzuLLsXvpeXOsIvszGex8LnV6Sb
   A==;
X-CSE-ConnectionGUID: ggdt6ldGRHG1eFZYNiZgUg==
X-CSE-MsgGUID: LLKNRY1oQI2h+ytVbJPC0Q==
X-IronPort-AV: E=McAfee;i="6800,10657,12001"; a="203518"
X-IronPort-AV: E=Sophos;i="6.29,116,1794902400"; 
   d="scan'208";a="203518"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 20 Dec 2026 02:38:19 -0800
X-CSE-ConnectionGUID: QETDKW4kRgC9HQRv37KDZw==
X-CSE-MsgGUID: M5x+9+0oRBaRZMAKIEuMMA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,116,1794902400"; 
   d="scan'208";a="18959972"
Received: from ettammin-mobl3.ger.corp.intel.com (HELO localhost) ([10.245.245.48])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 20 Dec 2026 02:38:16 -0800
Date: Sun, 20 Dec 2026 12:38:13 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: bruce.tsao@analog.com
Cc: Jonathan Cameron <jic23@kernel.org>,
	Michael Hennerich <Michael.Hennerich@analog.com>,
	Philipp Zabel <p.zabel@pengutronix.de>, linux-iio@vger.kernel.org,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux@analog.com
Subject: Re: [PATCH v2 2/4] iio: dac: ad5758: add chip_info
Message-ID: <ayewFRGLFZkoKcdq@ashevche-desk.local>
References: <20261220-ad5413-upstream-v2-0-d4ec64d1431c@analog.com>
 <20261220-ad5413-upstream-v2-2-d4ec64d1431c@analog.com>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261220-ad5413-upstream-v2-2-d4ec64d1431c@analog.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Sun, Dec 20, 2026 at 01:20:06AM +0800, Bruce Tsao via B4 Relay wrote:
> 
> Move the per-device constants (device name, DAC resolution, full scale
> and whether the device has a dc-to-dc converter and uses the SPI CRC)
> out of the code and into an ad5758_chip_info structure selected via
> the OF/SPI match data. This allows further DACs of the same family to
> be added as chip_info entries.
> 
> No functional change intended: the structure holds the existing AD5758
> values.

...

> +struct ad5758_chip_info {
> +	const char *name;
> +	u8 realbits;
> +	u64 full_scale_micro;
> +	bool has_dcdc;
> +	bool uses_crc;

From the code I would name it 'needs_crc' and invert the conditionals,
so it will be like

	if (st->chip->needs_crc) {
		ret = ad5758_crc_disable(st);

> +};

Also, run `pahole`, it will propose a better layout.

...

>  		max = st->out_range.max;
> -		*val = div_s64((s64)min * (1 << 16), max - min);
> +		*val = div_s64((s64)min * (1 << st->chip->realbits), max - min);

		*val = div_s64(min * BIT_ULL(st->chip->realbits), max - min);

>  		return IIO_VAL_INT;
>  	default:
>  		return -EINVAL;

...

>  	switch (info) {
>  	case IIO_CHAN_INFO_RAW:
> -		if (val < 0 || val > U16_MAX)
> +		if (val < 0 || val > (1 << st->chip->realbits) - 1)

BIT() respectively.

>  			return -EINVAL;

...

> +	if (st->chip->has_dcdc) {
> +		/* Set the dc-to-dc current limit */
> +		ret = ad5758_set_dc_dc_ilim(st, st->dc_dc_ilim);
> +		if (ret < 0)
> +			return ret;


So, these booleans are not required for chip_info conversion, right?
Split them into the followup that will explain that this is preparatory
for adding chips that may have these features provided by HW or so.

Also you can probably use boolean bitfields (but looking at the current
layout it won't save anything right now).

...

> +	st->chip = spi_get_device_match_data(spi);
> +	if (!st->chip)
> +		return -ENODEV;

ENODATA

-- 
With Best Regards,
Andy Shevchenko


