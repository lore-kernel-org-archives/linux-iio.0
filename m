Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443477;
	b=VK31Vq5iGs0gQIFfVdocVZK1teuxYGSvZIa9EMnIYzX3ousBqH/Z4KTenV4UqyDre89e
	 s4qirS3z0GOunR2/mHBtHKYDdmwvmQrq8IqptYUa9wpwSQg74R82FKgJHNuBfwZrPq9G0
	 vkCjSdC5M5VojV6aqWCrzOTJvTQJ32n58yWAgQM6ywpA2Geu4K9fedbrLFGBhvWkXBB3k
	 +Nj9Bb51DflxepCelRvsdtVM0KNIiEV4oCZn1CdtEZmkCYKeYnm5JvnSwq5sVl8wIctYP
	 eQqx879TSmzOch5isRqjgTOj7DCX/cdZtWj0iu7LOSU7vDfvOrdT4P+RHK0TNUgYJWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443477;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=1Ey0FZZ1UctZ4ELRS7VirgvYK9F7PIe4dMKXyPf3T5k=;
	b=eEUt284gcinm11AciqMJkliJovPuO5BOU0Qk1BZHxBg916ncTx37pGofhRvHAIrHCSFA
	 XmbuCwJtAxkdIvhHKIyDZ6UZ90OrcIYpRwirDFwoQob0XhJEOOdtMmZNM3HfQoAkp7l05
	 5IbSNqLtvFhwLu7yoGkLc3EjX0xc/YSN8QCcCmdi3aFiGwO6/6JkQaA6wx0fURQ2c/TFZ
	 NXb9HRrlcGMWQ9DoeGoyEuAv6LLL692AuUXvVttK3i2Arm+o1anBjzxPxMivWOqotrMyf
	 8ymnW7aE+8Qzfad1oSOZ3/txPLbSVcg7oz9sxrWzV29GskzbsA6eNOb2Yg4fv/5BYug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="LoK9l4/9";
	arc=none smtp.remote-ip=198.175.65.13
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CD1A606A324
	for <linux-iio@vger.kernel.org>; Wed, 16 Dec 2026 17:51:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CD1A606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LoK9l4/9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797443478; x=1828979478;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=1Ey0FZZ1UctZ4ELRS7VirgvYK9F7PIe4dMKXyPf3T5k=;
  b=LoK9l4/9VPt8yXxuaaHMZt+hGllXr2PbYxE+nJdKUbb3pt7zkx6yRqtf
   yO7b2STWVXXC80YeRCBjtZoEYbQWb/4JaZO/mN9CZ1ISOvQYBvjOV4s90
   e37WTn91IBvEEqHGMK6f6nt6dzzrAXAMmHL+Lfp9E1K5a6Zxf9TvdKT6G
   ZjDhxSYzIcYDxWWzDbNKTQpODU5KshOs0FAVIMMvQu57/UsQoAi7ObYUU
   hjXZsO1qe2WJ0FMZu3Loq44XYWoLORMTYE+a/5vzuAcKCHh866GU/Vyci
   S8LR6u1P9vTUmmGK4mErRngjWpCnnLpAiFh69f/PyXTW887dsai7nQE4V
   w==;
X-CSE-ConnectionGUID: icEtm5edR/Khm/6wQwbSqA==
X-CSE-MsgGUID: ax81f0mvTWylpGw8b9r/2A==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6459432"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6459432"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 09:51:17 -0800
X-CSE-ConnectionGUID: iuRKeFo6R5mNsEvkOHJx7w==
X-CSE-MsgGUID: ZanrZUbYRP6uPfYEBbTUrg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17576729"
Received: from ettammin-mobl3.ger.corp.intel.com (HELO localhost) ([10.245.245.4])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 09:51:14 -0800
Date: Wed, 16 Dec 2026 19:51:12 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Varshini Rajendran <varshini.rajendran@microchip.com>
Cc: Jonathan Cameron <jic23@kernel.org>,
	Eugen Hristev <ehristev@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Nicolas Ferre <nicolas.ferre@microchip.com>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Claudiu Beznea <claudiu.beznea@tuxon.dev>,
	linux-iio@vger.kernel.org, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH 1/2] iio: adc: at91-sama5d2_adc: skip the touch mask for
 unsupported devices
Message-ID: <ayLPkMtny344Rsj3@ashevche-desk.local>
References: <20261216120806.1636329-1-varshini.rajendran@microchip.com>
 <20261216120806.1636329-2-varshini.rajendran@microchip.com>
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
In-Reply-To: <20261216120806.1636329-2-varshini.rajendran@microchip.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Wed, Dec 16, 2026 at 05:38:05PM +0530, Varshini Rajendran wrote:
> The SAMA7G5 and SAMA7D65 ADCs have no resistive touchscreen interface
> (no TSMR, XPOSR, YPOSR or PRESSR registers), so their platform data
> leaves touch_chan_x/y/p at 0. Probe still sets those indices in
> touch_st.channels_bitmask, which puts bit 0 there, and the driver then
> treats buffered capture of channel 0 as touchscreen use:
> 
> - channel 0 alone: at91_adc_current_chan_is_touch() returns true, the
>   buffer takes the touchscreen path and at91_adc_configure_touch() writes
>   the touchscreen settings to layout->TSMR, which is not defined for these
>   SoCs and so is offset 0x00, the control register CR. No data is
>   delivered.
> - channel 0 with any other channel: at91_adc_update_scan_mode() rejects
>   the mix of "touch" and regular channels with -EINVAL.
> 
> The same happens whenever the lower max_index + 1 bits of the scan mask
> are empty, e.g. for the temperature channel (scan index 31) with the
> timestamp.
> 
> Add a touch_supported flag, set it for SAMA5D2, and disable for
> unsupported devices - SAMA7G5 and SAMA7D65.

...

> struct at91_adc_platform {

>  	unsigned int				touch_chan_x;
>  	unsigned int				touch_chan_y;
>  	unsigned int				touch_chan_p;
> +	bool					touch_supported;
>  	unsigned int				max_channels;
>  	unsigned int				max_index;
>  	unsigned int				hw_trig_cnt;

Is this the best layout? Can you confirm this with `pahole` tool?

-- 
With Best Regards,
Andy Shevchenko


