Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796403633;
	b=QMiTmXsTtN/sHOQtNE6FqaTT/+vMS0B5EKL0K5kxgIqWk8yu5gq4omAcAw1qinOsAlAF
	 LrMk1AGNVsL/yaBqQnvsIGPSXI+9PJFz9zPe8/0PYUJX1w6qLktTZlU4JAo5PVM+F5Uo0
	 mRW+xj3gfBqzv9HJQBRJvuP57/WpSjSqBUgV1bd5rC83PlQdO5J0liv157YCPWbbFX5iV
	 ewxKSep2MxGTnDzIX048n8232W0bPZh1lXHQp9Q91Ik4UhR7vyhzeHvsM93K0rUYCsvRz
	 C993T0YUU3Ofdl43jPnZiWjD6Wsu9JJoHxppVx0TQR1NrYaFZQ5g4PpEU81c2wOHYkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796403633;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=onV35uBJ+vIfMmzjaJ6uSivb3byF/gSGJKgBQ5MZmJY=;
	b=3Z/pB99Nc8b030rqAPNyr8eGDZ09Y2bLPsHxpXGOhLjkC7NZKzCJ5Byiw9pQNsvTtvlm
	 1Yrw68uGRPpuuBoM3hkA4RzO56QT5jeltO5OLLOL4DGowAZWw9/jKD71/5VtncczKt0Fa
	 ZbFlhYpbmg2sw+g5vyDRtTWLlDXIoj2dSiDFmK1fcAEhJrQ+9ZemNTqibhKKrZPxzrbSS
	 rnGjsniwfRBAKwu25YBkHlzpNcKTx/RgR2+LLGfR8ZdUP0QwNYmJNbKmxMJVHnWM7qsP6
	 NMG+qeZp+ZY0Pttu8aU5s9nV6tj5+HlOjxXsEF1H12LKDuL3IbApsIwY3NnkHrCMhqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lnRlUKNr;
	arc=none smtp.remote-ip=192.198.163.5
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4838606A681;
	Fri,  4 Dec 2026 17:00:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4838606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lnRlUKNr
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796403633; x=1827939633;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=jZDCBHGBUe034QIXurTo9QZvU5vmmVAhaQ64Iyp8kW8=;
  b=lnRlUKNrpmDijlWzg32n+wcnPbg55/7GVFuT+ME3CrU/OcsGacpDyY6M
   quTPK+wsnF6CfbtznEPKCZqHZNRtFIN6e67aNjdoavv11unedFV5vYtUM
   2AdtjorQjwKWPbXQAtGrLI72GIAhtdjH+H1tD/hxlTbIAk60CtQMJFJeL
   Q5cRfKxNCbFOrZO2+awaWTe441uxIpZnd+QxDcNOiJEna4HS8F7H8LZUz
   XYRg/kIfiARJQUk+tgW1I9QKWKZsdYbQwedfkDLMpkS6Os3qYY4ih+pWe
   6OXsMElvgsMLpk+xUt2UvNwur2bh0n/ehuHo1Hd+g5Upd8/bGQoZ0KbW5
   w==;
X-CSE-ConnectionGUID: 3aYHMDlcTwKj3JqHIQWumw==
X-CSE-MsgGUID: dcF9FECfT9OtZaMc1ixrHA==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="81983"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="81983"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 09:00:32 -0800
X-CSE-ConnectionGUID: C5Rdr8MuSTWkfoPD59B7fw==
X-CSE-MsgGUID: aXE4FpoyQGC9NGRLuYiyZw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="14026630"
Received: from alekseim-mobl.ger.corp.intel.com (HELO localhost) ([10.245.245.10])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 09:00:30 -0800
Date: Fri, 4 Dec 2026 19:00:27 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Rickard Andersson <rickard.andersson@axis.com>
Cc: hvilleneuve@dimonoff.com, jic23@kernel.org, dlechner@baylibre.com,
	nuno.sa@analog.com, andy@kernel.org, linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org, kernel@axis.com,
	Joshua Crofts <crofts@kernel.org>
Subject: Re: [PATCH v2 1/3] iio: adc: ti-ads7924: Wait after hardware reset
Message-ID: <axLxq53N7NXKZcUk@ashevche-desk.local>
References: <20261204121458.744588-1-rickard.andersson@axis.com>
 <20261204121458.744588-2-rickard.andersson@axis.com>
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
In-Reply-To: <20261204121458.744588-2-rickard.andersson@axis.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Fri, Dec 04, 2026 at 01:14:56PM +0100, Rickard Andersson wrote:
> 
> After the reset GPIO is deasserted, ads7924_reset() returns and the
> driver immediately writes MODECNTRL. On a board where the reset line
> is on an I2C GPIO expander (TCA6424), this first write fails:
> 
>   ads7924 2-0049: failed to set awake mode (-EIO)
>   ads7924 2-0049: error -EIO: failed to set conversion mode
> 
> The device responds normally on the bus some time later. The
> datasheet does not specify a startup time after reset, so wait
> 10 ms before the first register access.

...

> +		/*
> +		 * Startup time after reset is not specified in the datasheet.
> +		 * Need to wait before the first register access on some systems.
> +		 */
> +		fsleep(10 * USEC_PER_MSEC);

msleep(10) is also okay (the usual threshold is 20 ms, though).
But the current approach is acceptable.

-- 
With Best Regards,
Andy Shevchenko


