Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797633587;
	b=axFLBlTh8FYu+mVYwFAxpJ4exZmUGlcs5yN6DXun7j8yde8fXyfcyn4UWwBW1XsNHSeY
	 T8MCJi4q/UUfSj1TKZnxx0TLsJ7DzM263DNUfBw6J53dLe8hboUQA+uVym2xREQBYfdnP
	 MC21r3me8Cta8/e7mSH8bNzWVQBSxC15tith4I43CXFhRI35VA/T9dpMBmhAyRctQ/gyh
	 KZPy/jj5WpytHTHKIShZaGCaGbdePPoM19B7f2HgCiGPOnO36ye+ED2M9hhcPU+2pb+Pc
	 Es8oslTJJM1mbIT7MlgvUYxK1pLdPQCs9rSWAhxWG0R+L+V6H2E1SI+zxiY3snSUVag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797633587;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 Organization;
	bh=PJu8sl7znbShiD3LwVYoSU1FWoqz74hVePSAUA7TgX4=;
	b=qP56CmEPL/hA4V/T1i/nT/S8LtwLuuYiHSuMpGRDQoOVcdHHYMfPXNjFG2r6D/Q2ut2r
	 po8RRGSAaIYrLsEEjwy5rtiIshmbNWpYkSoidYCxpiUtXBuIMkkdhXODdJkpgfFQZremK
	 nxBd5IKlS5ytrQSuS/FIFjokEqcDwzBQll3OMcPqSTAwmPIYDHGYysfNnq0p87UGXIKYj
	 n7K+LTov5ogjfLkg3ckBfi5NNEQVaR36C7kQqFx12/qxq+mMMajWTNU3tZLuPJcF6OoS5
	 557h65a6PPGmjh9IynwyRgfPUBqNiBn84kiPR3rC/UKae0DO35I03i899NTpIHuPRgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kNMHOywu;
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2D23606A683;
	Fri, 18 Dec 2026 22:39:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2D23606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kNMHOywu
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797633587; x=1829169587;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=PJu8sl7znbShiD3LwVYoSU1FWoqz74hVePSAUA7TgX4=;
  b=kNMHOywuufhRG81uHgNMyus+ejz44pJO5hvXSwlvLqmGe7yqpjxQ2OG6
   +wt1MR54r5tIVZ87SB/jz4Q3RjfL344rVxWLqQe3Mx/MJSdp5BSvSwDfF
   n7WqTlZl7FNQmZGcsGzh2Y8Ujmlw60+HDmmcPkO/RGxITjKiMzqpmINxq
   42Y6dYn7vgId+DiXNp96jlkHBDULA8fLnoaFm18AkHk5xOW4eLXvYTvQV
   Wj5/1OGsmd9hsBibHYwijaN7/t642cWYefiF0R6Yfz2nNTB/JNjAEQZrA
   ZKs1VVghHe6Dig3KS5Gwo4XETTwNMqEsoewCxKfMVod6E3LW2YLYAHo2M
   w==;
X-CSE-ConnectionGUID: /C3guRekRmWXYX1d0pxOkQ==
X-CSE-MsgGUID: KALI+t34SmquEFsKKDBVxQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6821690"
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="6821690"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 14:39:46 -0800
X-CSE-ConnectionGUID: yANeGqmERW2R4TB1GH19KA==
X-CSE-MsgGUID: YQZbLXBKQFODnPv51GloVQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="18386959"
Received: from amilburn-desk.amilburn-desk (HELO localhost) ([10.245.244.193])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 14:39:41 -0800
Date: Sat, 19 Dec 2026 00:39:39 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: =?iso-8859-1?Q?Andr=E9?= Draszik <andre.draszik@linaro.org>
Cc: Lee Jones <lee@kernel.org>, Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Tudor Ambarus <tudor.ambarus@linaro.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Joshua Crofts <crofts@kernel.org>, Juan Yescas <jyescas@google.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	kernel-team@android.com, linux-samsung-soc@vger.kernel.org,
	mfd@lists.linux.dev, linux-iio@vger.kernel.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v2 07/18] iio: adc: s2mpg10-meter: add external shunt
 channels
Message-ID: <ayW2K0EplbgpHMwB@ashevche-desk.local>
References: <20261217-s2mpg1x-odpm-v2-0-662d53412758@linaro.org>
 <20261217-s2mpg1x-odpm-v2-7-662d53412758@linaro.org>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261217-s2mpg1x-odpm-v2-7-662d53412758@linaro.org>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Thu, Dec 17, 2026 at 10:34:08PM +0000, André Draszik wrote:
> Add support for the three external shunt-sensed rails described in
> devicetree via channel@[1-3] and shunt-resistor-micro-ohms, exposing
> their power, current and VSEN_P bus voltage channels.
> 
> The datasheet gives a 5.4 V / 4095 bus-voltage LSB and a maximum shunt
> voltage of at least 30 mV, without printing the shunt or power LSB. Use
> a 32.5 mV / 4095 shunt LSB (matching the downstream driver and fuel
> gauge load-step measurements on Pixel 6/6 Pro) and the measured 3-bit
> right shift between I*V and the 21-bit power register.
> 
> Whenever an external rail is measured, enable all three EXT_CH_EN bits:
> with only a single bit set, external load steps read 12-13 % lower and
> idle readings shift upward on Pixel 6/6 Pro.

...

>  #define S2MPG10_METER_ADC_MAX			4095
> +#define S2MPG10_METER_VSHUNT_FS_UV		32500

_uV

>  #define S2MPG10_METER_VBUS_FS_UV		5400000

_uV

> +#define S2MPG10_METER_EXT_POWER_SHIFT		3

...

>  	ret = regmap_clear_bits(st->regmap, S2MPG10_METER_CTRL1,
> -				S2MPG10_METER_CTRL1_METER_EN);
> +				S2MPG10_METER_CTRL1_METER_EN |
> +				S2MPG10_METER_CTRL1_EXT_METER_EN);
> +
> +	r = regmap_clear_bits(st->regmap, S2MPG10_METER_CTRL2,
> +			      S2MPG10_METER_CTRL2_EXT_CH_EN);
> +	if (!ret)
> +		ret = r;
> +
>  	r = regmap_bulk_write(st->regmap, S2MPG10_METER_BUCKEN1, zero,
>  			      sizeof(zero));
> +	if (!ret)
> +		ret = r;
>  
> -	return ret ?: r;
> +	return ret;

Unneeded churn. Prepare the used pattern in the previous patch. Or am I
mistaken and this code is in tree already like this?

...

> +{
> +	unsigned int idx = reg - S2MPG10_METER_EXT1;
> +	u64 num_i, num_p, den;
> +	u32 shunt;
> +	int ret;
> +
> +	ret = fwnode_property_read_u32(child, "shunt-resistor-micro-ohms",
> +				       &shunt);
> +	if (ret || !shunt)
> +		return dev_err_probe(st->dev, ret ?: -EINVAL,
> +				     "invalid shunt for channel %#x\n", reg);

> +	num_i = (u64)S2MPG10_METER_VSHUNT_FS_UV * PICO;

You can avoid casting and make these nicer.

	u64 vshunt_uV = S2MPG10_METER_VSHUNT_FS_UV;
	u64 div = S2MPG10_METER_ADC_MAX; // find a better name

> +	r->current_lsb_pa = DIV64_U64_ROUND_CLOSEST(num_i,
> +						    (u64)S2MPG10_METER_ADC_MAX *
> +						    shunt);
> +
> +	num_p = ((u64)S2MPG10_METER_VSHUNT_FS_UV * S2MPG10_METER_VBUS_FS_UV *
> +		 MICRO) << S2MPG10_METER_EXT_POWER_SHIFT;
> +	den = (u64)S2MPG10_METER_ADC_MAX * S2MPG10_METER_ADC_MAX * shunt;

	num_i = vshunt_uV * PICO;
	r->current_lsb_pa = DIV64_U64_ROUND_CLOSEST(num_i, div * shunt);

	num_p = (vshunt_uV * S2MPG10_METER_VBUS_FS_UV * MICRO) <<
		S2MPG10_METER_EXT_POWER_SHIFT;
	den = div * div * shunt;

> +	r->power_lsb_pw = DIV64_U64_ROUND_CLOSEST(num_p, den);
> +
> +	r->id = reg;
> +	r->muxsel = S2MPG10_METER_MUXSEL_EXT_FIRST + idx;
> +	r->label = s2mpg10_meter_ext_names[idx];
> +
> +	return 0;
> +}

...

> -		idx = s2mpg10_meter_find_input_idx(reg);
> -		if (idx < 0)
> -			return dev_err_probe(dev, -EINVAL,
> -					     "invalid input %#x\n", reg);
> +		if (reg >= S2MPG10_METER_EXT1 &&
> +		    reg <= S2MPG10_METER_EXT3) {
> +			unsigned int idx = reg - S2MPG10_METER_EXT1;
> +
> +			r = &ext[idx];
> +			if (r->muxsel)
> +				return dev_err_probe(dev, -EINVAL,
> +						     "duplicate channel %#x\n",
> +						     reg);
> +
> +			ret = s2mpg10_meter_init_ext_rail(st, child, r, reg);
> +			if (ret)
> +				return ret;
> +		} else {
> +			int idx = s2mpg10_meter_find_input_idx(reg);
> +
> +			if (idx < 0)
> +				return dev_err_probe(dev, -EINVAL,
> +						     "invalid input %#x\n",
> +						     reg);
> +
> +			if (seen_int & BIT_ULL(idx))
> +				return dev_err_probe(dev, -EINVAL,
> +						     "duplicate channel %#x\n",
> +						     reg);
> +			seen_int |= BIT_ULL(idx);
>  
> -		if (seen_int & BIT_ULL(idx))
> -			return dev_err_probe(dev, -EINVAL,
> -					     "duplicate channel %#x\n", reg);
> -		seen_int |= BIT_ULL(idx);
> +			r = &st->rails[idx];
> +		}
>  
> -		r = &st->rails[idx];

So the above means that from the start you need to move the body of one of this
branches to a helper.

-- 
With Best Regards,
Andy Shevchenko


