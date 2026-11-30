Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796048154;
	b=ugemDbofU6GDaIjYZilqwAeKG5w3V/JgeZBzr9zAnCM/+nAaKoYg6isnzP/d4Ih4Rg8h
	 sQaOJg8qMzTnTvMcfR33IQ62fWhgG6lY+gjmVW/w1VocUyYWB+8e2YF44W4zNcjWPOhMV
	 MK1uNFFC1gSCEotKxVZREhMTCUJvXB0F48DnXZpT7jWA41U8tPmn+8a2bUAzRPp4i3nSf
	 7wos/1MISdFOzemC9AefRxpptqAHm6o0j+utWbRtF90pjn2F8H4f1NV1y9UzLi7cGV6JS
	 si+9C3n9Ll90ADEAHArVfg+iWepSjUO87SB8QbCLKU4QrU5ArAAZAKez4teNMinReSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796048154;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=rVYzl+/LISsZPr587vuQImchfEvnimWY35cYSv59sPY=;
	b=nNUOoxWespmnIVFAI8d28jTmQA32XMxeMhkUgKfcNzELp6jHS9k6U18sN5hwMcciQC4O
	 NzpNid5O9H63XOczAN4uv87s7T64591RfFXa5bFqW6vIH3BfQx17R3spfbmlruw+9Za4B
	 Hvn5hnJrT6Wn/DuAOMYEcaIlDaUkFGZbraWhzhaiCUe9xvxLbW3iS2XwNivxHfFHNzNoR
	 X1B6yJwOsD9cQXe4wJnqk99alJJhGwhCWRm2F4WTFOs5umfizGzH+5XDw/8MQp2R18fEb
	 IZiw2Gs0QH4CcXzc0vunsaURUUTNMZuAg03hjGhl1RPPD75pw7K7fLBROxrJE6XB2Vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PYhb+b5z;
	arc=none smtp.remote-ip=192.198.163.12
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E37C606A32D;
	Mon, 30 Nov 2026 14:15:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E37C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PYhb+b5z
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796048154; x=1827584154;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=rVYzl+/LISsZPr587vuQImchfEvnimWY35cYSv59sPY=;
  b=PYhb+b5z2BFNGypU4YFCioHdJ65FE+ITo+/DTp1NLrGUvofGAPY0xeP+
   fJffq+GAKCPRKC/8eh62ZlJtr3SvaE8OoapVB7hG+akBTDMIo8TYSXDng
   tVyuJ2gAcFglxiBIH9ByiASwPzB0pYS9bYGLHBb8zbDwNiOpFzYKDCXH1
   X0R+mmkT8p/ovcIMs1n4dxS3xU5gaJzvvZMFaugaQrksSFxxogMkcPJBA
   vIByXWmoOggPWg/AGpXuWGhHocrF37B14bdXgq5Wv1cQC/uYC6XRUofe3
   up7HJC+nhjGGzJf9RxgwAK8+yWAgDJ7DsRtJeegyOwe76Bero/C7pbLn1
   Q==;
X-CSE-ConnectionGUID: iDT16IC0QNuZuSeb6qSUmA==
X-CSE-MsgGUID: rtuy1jbGRsiGP4Vn4iwAgA==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4782109"
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="4782109"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 06:15:40 -0800
X-CSE-ConnectionGUID: XZ36gBLFRGCLJjFThs5Rdw==
X-CSE-MsgGUID: iWyekqZnRh6JAQLEV+dwiQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="4451145"
Received: from abityuts-desk1.ger.corp.intel.com (HELO localhost) ([10.245.244.117])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 06:15:36 -0800
Date: Mon, 30 Nov 2026 16:15:33 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Marcelo Schmitt <marcelo.schmitt@analog.com>
Cc: linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org, linux@analog.com, jic23@kernel.org,
	Michael.Hennerich@analog.com, nuno.sa@analog.com,
	eblanc@baylibre.com, dlechner@baylibre.com, andy@kernel.org,
	robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
	olivier.moysan@foss.st.com, marcelo.schmitt1@gmail.com
Subject: Re: [PATCH v2 3/5] iio: adc: adi-axi-adc: Support AXI ADA4355 IP core
Message-ID: <aw2FBYN1I0XxsGaN@ashevche-desk.local>
References: <cover.1795816065.git.marcelo.schmitt@analog.com>
 <e92787fd505e967d32352db854b40e1f1985b51c.1795816065.git.marcelo.schmitt@analog.com>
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
In-Reply-To: <e92787fd505e967d32352db854b40e1f1985b51c.1795816065.git.marcelo.schmitt@analog.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Fri, Nov 27, 2026 at 06:52:38PM -0300, Marcelo Schmitt wrote:
> The AXI ADA4355 IP core provides the HDL interface to ADA4355 devices. It
> differs from the generic AXI ADC core in its register layout and requires
> a data frame setup step in which the number of active serial lanes is
> programmed.
> 
> Add a separate backend operation for the AXI ADA4355 IP core and register
> it as a new compatible of the adi-axi-adc driver.

> Link: https://analogdevicesinc.github.io/hdl/library/axi_ada4355/index.html

Don't put unreferred Link tags. Better to add a reference to the tag
(in a form of Link: $URL [1]) and use [1] in the commit message.

...

> +static int axi_adc_ada4355_calibration_source_set(struct iio_backend *back,
> +						  enum iio_backend_calib_source source,
> +						  unsigned int lane)
> +{
> +	struct adi_axi_adc_state *st = iio_backend_get_priv(back);
> +	u32 val;
> +
> +	switch (source) {
> +	case IIO_BACKEND_CALIB_SOURCE_NONE:
> +		val = 0;
> +		break;
> +	case IIO_BACKEND_CALIB_SOURCE_FRAME:
> +		val = ADI_AXI_ADC_LVDS_FRAME_ERROR;
> +		break;
> +	case IIO_BACKEND_CALIB_SOURCE_DATA_LANE:
> +		if (BIT(lane) & ~ADI_AXI_ADC_LVDS_LANE_ERROR)
> +			return -EINVAL;
> +		val = BIT(lane);

Why not the opposite order?

		val = BIT(lane);
		if (val & ~ADI_AXI_ADC_LVDS_LANE_ERROR)
			return -EINVAL;

since 'val' is local, it doesn't make any functional difference.

> +		break;
> +	default:
> +		return -EINVAL;
> +	}
> +
> +	return regmap_update_bits(st->regmap, ADI_AXI_ADC_REG_LVDS,
> +				  ADI_AXI_ADC_LVDS_FRAME_ERROR |
> +				  ADI_AXI_ADC_LVDS_LANE_ERROR, val);
> +}

...

>  	{ .compatible = "adi,axi-adc-10.0.a", .data = &adc_generic },
>  	{ .compatible = "adi,axi-ad408x", .data = &adi_axi_ad408x },
>  	{ .compatible = "adi,axi-ad485x", .data = &adi_axi_ad485x },
>  	{ .compatible = "adi,axi-ad7606x", .data = &adc_ad7606 },
> +	{ .compatible = "adi,axi-ada4355", .data = &adi_axi_ada4355 },

I'm a bit puzzled with the ordering here, but despite the generic record,
the rest seems okay.

-- 
With Best Regards,
Andy Shevchenko


