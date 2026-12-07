Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796657935;
	b=Uk9EFE7GubQnBpTZ/4J6gLUlbH8a+i+2/Mf27QWzYAy0/5c7dQVQ8zKhiFC2MNYUnY/Z
	 BEn/RjWgfrF9e6oJZCX8n7q4OaCY8HbrefLQTP0da87jq/qvYFjrCywa24sCUJ0Pzbv7x
	 t4rq8PWXsr3N1bRxdoj9Gds1e1J3VqGOGQ902BJGuiym19dgZvUHOqYdch6pF2JB3g57i
	 tZaDXwafk8mjg1CnQljC7Dhwaerhxo73OTenHOf/KZZh3QMVVygZUkD36X1KjFNAOzQAM
	 UH1IzldYITG2AwUpsXCwNdcTBBHgI/tbREZS841EDNtM8GEB+FRONaq4KbzD1BTR/qA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796657935;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=0wflraaang+Xe7NSItQHqIp4jz9fZgjMTvqESScXAOc=;
	b=f3o0h2S59MCiqBPZUtygasrgClrpwzQfLb2ryauvUaWKBPq4NlwHW/rOU4xGaI/pAzIE
	 YZmN6eWr+KnHWKh7ykal7c7lm9LGIUNY6HUokiKZtbayIdHUOXO95I9eHfEoFsoStxrxH
	 zkekyRrsp0/ri52ag429AzVu9PPs2Cyjm5cymXt2sN478624VkZse1rD/MZU5RrwEUUiZ
	 rtFHx1g4wbIHRpJfbibZoELUrF5+tc3SJBwb/xMZ0Y2jcKSBE3lKZ/uoIoPQgVG0SL+K2
	 CusxXzl4GQeILS4x2glHpUPKqMW6qt0UwQ3VkZlyRxvhZYAaQMbUEHFBpS6ErBunwng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HFVtKcq3;
	arc=none smtp.remote-ip=192.198.163.6
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0582606A31D
	for <linux-iio@vger.kernel.org>; Mon,  7 Dec 2026 15:38:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0582606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HFVtKcq3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796657935; x=1828193935;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=gbIGbro3hsX8sfU+Gq18IuavGr1Y8n6yLWpsysRmreo=;
  b=HFVtKcq34rZwmw7AMtxw3WDF12laH26U96b0Lb5/xc5kSrxX0Df3JUMe
   A9sFahcqqHfZ/Qubtzww0YUOqaQ9CTpryMKhWM9Df2tTotgf73HDFTUm+
   RetQ4/9PmNqYuBWvOuDRwhiC6tUAjwZ98gfCPntgv0zY8l5PVE4GfpBmF
   HlTlWjRe9y3i2e6TBxImhXiyjm58OISwVIAXC9VYSJVj9gd21vCQIUjL4
   76l549jtx3PPx2QJXY82WNRMnrXqEIAW+2WNVnnd6SRKiHYt3GjTTtFyz
   V4h9YJ/t+B5UDWty2az9+I5XldslY3OurICqbVhI/V+fbzm6+5ay0OVru
   A==;
X-CSE-ConnectionGUID: qBDS9rPxS7GfCSK+l1G7LA==
X-CSE-MsgGUID: +tIYL2MHQsSGt/LJg2M7hQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="50616"
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="50616"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 07:38:54 -0800
X-CSE-ConnectionGUID: DSPftMRBTT+IFZLNvs5tmQ==
X-CSE-MsgGUID: tpPPx3T9QoymZne+Igy8Lg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="15033948"
Received: from carterle-desk.ger.corp.intel.com (HELO localhost) ([10.245.245.251])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 07:38:52 -0800
Date: Mon, 7 Dec 2026 17:38:50 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Andre Sciarra Goncalves <andrescgoncalves@gmail.com>
Cc: Matteo Martelli <matteomartelli3@gmail.com>,
	Jonathan Cameron <jic23@kernel.org>, linux-iio@vger.kernel.org,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Victor Duicu <victor.duicu@microchip.com>
Subject: Re: [PATCH] iio: adc: pac1921: Reject negative fractional shunt
 resistance
Message-ID: <axbTCmnLNIXtya4n@ashevche-desk.local>
References: <20261206215639.104032-1-andrescgoncalves@gmail.com>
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
In-Reply-To: <20261206215639.104032-1-andrescgoncalves@gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Sun, Dec 06, 2026 at 06:56:39PM -0300, Andre Sciarra Goncalves wrote:
> pac1921_write_shunt_resistor() currently accepts negative values when
> the integer part is zero (e.g., -0.120 ohms), leading to invalid
> negative current and power scales.
> 
> Reject non-positive fractions when the integer part is zero.

Why not rejecting negative for integer part? Do you expect that -1 is okay?

> Tested on x86_64 QEMU with i2c-stub. The fixed driver now
> rejects -0.120 without changing the shunt resistance or scales.

> I used an AI coding assistant to help identify the issue.
> I reviewed and tested the fix myself.

This shouldn't be in the commit message, comment block is okay.

...

>  	 * INT_MAX. The check is done before calculating in order to avoid
>  	 * val * MICRO overflowing.

Most likely you also want to revisit the comment above.

> -	if ((!val && !val_fract) || val > INT_MAX / MICRO ||
> +	if ((!val && val_fract <= 0) || val > INT_MAX / MICRO ||
>  	    (val == INT_MAX / MICRO && val_fract > INT_MAX % MICRO))

This becomes somewhat cumbersome. Let's start splitting it?

...

It actually seems to me that the entire check is semi-broken.
We expect that the val_fract be from 0 to 999999, what is the INT_MAX
doing here?

-- 
With Best Regards,
Andy Shevchenko


