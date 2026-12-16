Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443639;
	b=hjNEMQGEMT+n7l8SLFyVcUvK4K2cVYQMdz3JTQggR1aNDyOvCCUAoLltICZiB351SwsP
	 +hKeG7YhTrhiAT+ofe5P956VISSpaaa4ep9WESI0N34MHFOUPs0ZVwNgM/S830//mUO17
	 hlKHbf1JRJnKvSMvT1mn3/f8HSDZ0Y6OSvT0sE5UsflMaor+O1glt9WdwXl68kph3da4N
	 +yIcISMCcfLUp7vHxk01N84ZT6Flh2V+wuv0apVb4LYegOt3dHwt76X9R6Pps/BHWZd+n
	 wfmziMvp7EaymJ7/LVuj5B5wQ6Nq7wR3kVOimD/0A+5YfTgWeQhCaWaN/p2Nkp2eR1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443639;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=p/s+oTGYtxYv/qP4TLxfwWWI65pBxszhcEXZmCWi9C0=;
	b=PYdc+GhJClSj9mqkh2m4SlE7QdoQGwlE7krh7l5fBQ4dZapACz3NeAEMNDvnmQ7f+W8F
	 ogxnJSyqObI9kSwcD95aiuow2MRU10+4JFuY8z0a53EHUupqxXNqfGHjubtGUPfJJk+IT
	 Qr2mCT9wLwJYEnuRAHE5h/g0Ic/kNKCeZD8Xt9hpjyUol31EB+b/+F2Po+Z0mgq2D35Qn
	 bIY5GKgxEiI+xU3RKhvR871tR873W/EWSuVRC7n817EIJ5ZJPcnmgshTHd6a7BiHWHZMZ
	 8oeXRwb9M2oeA4gUa8fbauxt/sJpIbE+8ZXe1IFCoJ4hsou6s+RU9cVks4bk3WLGbAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=eLME93IM;
	arc=none smtp.remote-ip=192.198.163.8
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C4AC606A31D
	for <linux-iio@vger.kernel.org>; Wed, 16 Dec 2026 17:53:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C4AC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=eLME93IM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797443638; x=1828979638;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=p/s+oTGYtxYv/qP4TLxfwWWI65pBxszhcEXZmCWi9C0=;
  b=eLME93IMVticQqmOwkthfCBHMdKLHDzN31XBHkjMKQy1JmP/R72ASu9/
   fVtt5sg+v4LKUEOzP7vhlRC0NSHtXcfTM8o4hk566C7Z8bHQBFquOyCg6
   0V9Rfeo5x5EQG79jhTZQBFMoBlTHKujJszUQ7zn6NQIekqlxnO6jwaxDo
   BFc7o/RuV1CPs75wZVitUpA2AEHkHNgiXg6p4XU907cN+1HMBuyIo/8ZY
   DScZTkzJFHdchCr7ySgtIIlYzbY9i9qAbz4rH+VbndkcqjnS4Rwfuv4Mc
   EZCNj+xhOrwjX2kcK30mlDIxTq+V5SVeZ85pmS+XQj/pYyEmbzQwZsrrt
   w==;
X-CSE-ConnectionGUID: WzoxB8SoQy6dQH3ACfQpKQ==
X-CSE-MsgGUID: X5orHlARRuu5tOYs0RCkww==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6420697"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6420697"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 09:53:58 -0800
X-CSE-ConnectionGUID: N3fFCbt2RViwrW7KiYLToA==
X-CSE-MsgGUID: j+7ZcfV8SXiwVTxRTvP33A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="18097691"
Received: from ettammin-mobl3.ger.corp.intel.com (HELO localhost) ([10.245.245.4])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 09:53:55 -0800
Date: Wed, 16 Dec 2026 19:53:53 +0200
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
Subject: Re: [PATCH 2/2] iio: adc: at91-sama5d2_adc: do not expose the
 temperature channel to buffers
Message-ID: <ayLQMQDCxa-7T2OO@ashevche-desk.local>
References: <20261216120806.1636329-1-varshini.rajendran@microchip.com>
 <20261216120806.1636329-3-varshini.rajendran@microchip.com>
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
In-Reply-To: <20261216120806.1636329-3-varshini.rajendran@microchip.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Wed, Dec 16, 2026 at 05:38:06PM +0530, Varshini Rajendran wrote:
> The temperature channel has scan_index 31, so it shows up in
> scan_elements (in_temp_en) although it cannot be captured in buffered
> mode: it has no scan_type, so with storagebits 0 a temp-only scan is
> rejected by the IIO core, temp + voltage is rejected as well, and temp +
> timestamp is accepted but delivers only the timestamp, since the trigger
> handlers only walk active_scan_mask up to num_channels. It also places a
> scan element after the timestamp (scan_index 24), while the timestamp
> must be the last one.
> 
> Set scan_index to -1 for the temperature channel so it is not offered for
> buffered capture.
> 
> at91_adc_fwnode_xlate() looks channels up by scan_index, and device trees
> refer to the temperature channel as <&adc 31>. Add a special case there
> and match it on its channel number instead.

...

> +	int i;

It's local to the loop.

> +	/*
> +	 * The temperature channel cannot be captured in buffered mode, so it
> +	 * has scan_index -1 and at91_adc_chan_xlate() cannot find it. Device
> +	 * trees refer to it by its channel number (e.g. <&adc 31> for
> +	 * AT91_SAMA7G5_ADC_TEMP_CHANNEL), so match it on that instead.
> +	 */
> +	for (i = 0; i < indio_dev->num_channels; i++) {
> +		if (indio_dev->channels[i].type == IIO_TEMP &&
> +		    indio_dev->channels[i].channel == iiospec->args[0])
> +			return i;
> +	}
> +
>  	return at91_adc_chan_xlate(indio_dev, iiospec->args[0]);

-- 
With Best Regards,
Andy Shevchenko


