Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796642056;
	b=Lh7lACBqG4M6CmpGnGv0WGsbstUPhd3UDCnMOAMHdi0AZQKTRz2NqwUpSmCkdP8HShGu
	 KIvlI/BSmUTKog/S9yo4/FvnUvMdpNH1WBi8DxYxHr2U/5h4mb2iph455WLO++zRijlHQ
	 /xE2PV94DxeTlvuX3lGPr+mZtlt6OZJ2jUqqEhuolUw4PvMmoy39sQ7lea659kmB+YGuN
	 ElsFjGX/ZiFYFo/1W8tQsLiAlrTisbaV6bIhzhCNBmNHGPiyHjITK4Gj690pG4OAHoO1M
	 zrvX28y5yBpImrgJCK7/s1R4z9KvUErUY0qRIF0yv8PbRKvBzhsA8e9RODI3VbRJKHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796642056;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=085WPgqXFZdhVjCP8hjDcDxTHeEZP1asxztBk1p10Gk=;
	b=YyYBORowpd3qepz+9+GbcS9Aim30XVWTjkATWrco8Sh+0pz98fcHguE0sD6H6BeQ3C7B
	 fWAmdVyc6cxj+lwqiFo//kdgwBx72s5HYUaKOo/ropWePYmHntta1jLtBvSombcdm25Mv
	 tudm2HxK4BmSrPi2dY0swcSuU0+HfTXXfmU2bCVUkJ6N4u19NK2DMXLL3M/Rn4yq6umUf
	 LZtOpBKlvVnF01rL24Fz8r50BUmHkPAzOI2NidO9jTG36VLhl4w5ZLi05VVGGGioVbtBq
	 4huej0cfguGLnQP0ZKrLj+j8fNhJhDntAoxMzn/EaI4jT/2oUT+6OI1WrmsFnC9T/1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QcYTYsQv;
	arc=none smtp.remote-ip=192.198.163.17
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A61A606A31D;
	Mon,  7 Dec 2026 11:14:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A61A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QcYTYsQv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796642055; x=1828178055;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=085WPgqXFZdhVjCP8hjDcDxTHeEZP1asxztBk1p10Gk=;
  b=QcYTYsQvzQiGnKlGkS9ihyWSGBoeY45oLCR6FYeNq6V1tUn7G5ss1FEB
   yUs2eqvFfGcLTUOx/Z9jmoJoJeD82iw8z1FR6EZbOYWsC2JS3goSg5H5I
   sIquCJyNWtLJELKOFjFxKqWhld4rkpVLWJbXvYy5Ig0R9rBmH3zmEwtpd
   1RcHHXGcqqZAkwdQkgb5yg6vqrM9P1+JrQdhiafjwEInhIhG025NM+L3Q
   bUuU1zZYhhDv1iiwGuNhB0aB3N8xykV46EtXp5ZJrXh19owBoxjUH6jGI
   f8Di0s/8gE5Y79HP26CRtteOunbzfYZpKFur+M0BkEh2x1SO8AOsXsV83
   w==;
X-CSE-ConnectionGUID: v5/C+RdKTkqpsl6NmDtlqg==
X-CSE-MsgGUID: c8llMuuJTgeBk9i2Wpfc8Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5562083"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5562083"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 03:14:14 -0800
X-CSE-ConnectionGUID: zcx4Vs/1T2O1trQUOP5tdA==
X-CSE-MsgGUID: GPAcS5f8RauVXmpLqYXBNg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="14719471"
Received: from carterle-desk.ger.corp.intel.com (HELO localhost) ([10.245.245.251])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 03:14:10 -0800
Date: Mon, 7 Dec 2026 13:14:07 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Matti Vaittinen <mazziesaccount@gmail.com>
Cc: Matti Vaittinen <matti.vaittinen@fi.rohmeurope.com>,
	Matti Vaittinen <matti.vaittinen@linux.dev>,
	Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Kim Seer Paller <kimseer.paller@analog.com>,
	Ariana Lazar <ariana.lazar@microchip.com>,
	Rodrigo Alencar <rodrigo.alencar@analog.com>,
	Joshua Crofts <joshua.crofts1@gmail.com>,
	Janani Sunil <janani.sunil@analog.com>,
	Alexis Czezar Torreno <alexisczezar.torreno@analog.com>,
	linux-iio@vger.kernel.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 4/4] iio: dac: bd79703: Support ROHM BD7971x DACs
Message-ID: <axaU_7h35oD_UNG_@ashevche-desk.local>
References: <cover.1796635514.git.mazziesaccount@gmail.com>
 <02a34b309cc7a7276d5abe3793e329e030f31f32.1796635514.git.mazziesaccount@gmail.com>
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
In-Reply-To: <02a34b309cc7a7276d5abe3793e329e030f31f32.1796635514.git.mazziesaccount@gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Mon, Dec 07, 2026 at 11:34:10AM +0200, Matti Vaittinen wrote:
> 
> The BD7971x are logically similar to BD7970x. Main difference is the
> amount of bits in DAC-word. The BD7970x had 8-bit DAC whereas the
> BD7971x use 10-bit DAC word.
> 
> The SPI data format differs. The BD7971x requires two least significant
> bits to be zeroes, and carries the DAC word in following 10 bits. The
> channel number is in highest 4 bits.
> 
> Add support for the BD7971x family of DACs.

...

>  config BD79703
> -	tristate "ROHM Semiconductor BD79703 DAC driver"
> +	tristate "ROHM Semiconductor BD797xx DAC driver"

This...

>  	depends on SPI
>  	select REGMAP_SPI
>  	help
> -	  Say yes here to build support for ROHM Semiconductor BD79703 Digital
> -	  to Analog Converter (DAC).
> +	  Say yes here to build support for a few ROHM Semiconductor Digital to
> +	  Analog Converters (DAC).
> +
> +	  | 8-bit   |  10-bit | channels | voltage ranges |
> +	  | BD79700 | BD79710 |    2     |  1 (VCC)       |
> +	  | BD79701 | BD79711 |    3     |  1 (VCC)       |
> +	  | BD79702 | BD79712 |    4     |  2 (VFS, VCC)  |
> +	  | BD79703 | BD79713 |    6     |  2 (VFS, VCC)  |

This is an interesting approach, does it look like a table in the help? What if
the screen terminal is narrow, does it look okay? Also it's not how we have it's
done in the many other drivers that support number of chips. Not that I insist
to follow the style, but just questioning the chosen approach.

...

> - * BD79703 ROHM Digital to Analog converter
> + * Driver for the ROHM BD79703 and similar Digital to Analog converters.

...this...

...

> -MODULE_DESCRIPTION("ROHM BD79703 DAC driver");
> +MODULE_DESCRIPTION("Driver for ROHM BD79703 DAC et al.");

...and this have three (!) different texts. Please, unify to have
the same or very similar one.

-- 
With Best Regards,
Andy Shevchenko


