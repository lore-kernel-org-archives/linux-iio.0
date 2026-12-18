Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797630896;
	b=KWix181BdwFxYjhwMGjmhBhGsIBIAppHsd3Ts/u/BLjHRSrighcGzJJa2fPcH2AW63Tz
	 8G8Bc8G316j+QoxiFz2/LPXTqxZSGz3NVoIMWF3M3veaYwShYD/oewcNKAy+wLz85n5zy
	 ZXVhGa+1ffleSyHyt/y/wdc0ZeuY1UIV8J+QQTE/gqyDCbpP81B290bRU9dAOD8hVIBhB
	 C7oQVBG0ACpm7t1b+3xCnIf21QRC/ZKiKVt/noLiX7YMFenHpVM3uSuuGEJPDbOjfZfwV
	 DZmUCglAaqIAX0vrXJLTfhTwBAu0RMuGObB2Lt3wQrHw68a8re1qzL213A2wIpNzVFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797630896;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=YswADQgdY1LVz6Cu7XwzKJEMx7kEdbEjpsjLICVaa6I=;
	b=12qzZDJEA+TnkgrcyhPT3q4fmNabO7zFQcEOhYi0RiN/6uz64HPFlQNPq/PKowOuiaYY
	 hd9t95PFI1bOaxJWguLDde8ZqyQHH56QUPcDR8IG5jV2yKLlK3wuOIn1RxMg0D+xlBI7J
	 A9SB8QU3XLo1b/v6iFOUeCpNT8IxvuUcG+pE+QusUmbW/zVfeRRW4YpGu73/AvOqFdhch
	 3KESLlkxFx5tNX/xVlQL6myqAYuwVPZv0JZv9i1kHN2bvCg9WuR+0X7Y2F/i+rr/ZCOOG
	 l+UOi8lgPYYmtTrhlLLYtIkJauwjSWmli/EzTo3WHeJQUc5bmx1zDZAhbVPUiirGv9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dEZqRDW9;
	arc=none smtp.remote-ip=192.198.163.16
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A8BF606A32D;
	Fri, 18 Dec 2026 21:54:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A8BF606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dEZqRDW9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797630896; x=1829166896;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=YswADQgdY1LVz6Cu7XwzKJEMx7kEdbEjpsjLICVaa6I=;
  b=dEZqRDW94/idoP4AwUqBOMLkg1t25e4i5OoaGnjptzgyF4O6Ik+eAeh7
   7XSukOUd5yAePnIrZ2YCnFikbHHSxlWDfEGTbxDVgY3S5vNZNQGXJmHeC
   T4l328yuEeLFtMjQqwH6EGe6991Z4fCva8XaS9Ahc3m4QtvhPkOLqGHdi
   MOAV+y4D8pSVWxdUTZz8Jtt9VbBE+tmrNRgbilpG9XK/irgPYnY0+R31C
   wH0R21XTDNpp7Ab9mq6M8oBsvZOtB4U8QAxPlvUyrG1VXg3EnOKVoJr3X
   rnyw3kE3L5LflU86nXmpTUM1GX78iajcyXajAGiNimZSIZIQt6D6SDeiq
   Q==;
X-CSE-ConnectionGUID: nYlbgYjHS8+OL7i26VAD7Q==
X-CSE-MsgGUID: +MDcngoNQB+SqnYcLad2Rw==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6828343"
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="6828343"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 13:54:55 -0800
X-CSE-ConnectionGUID: 6VW38ThjQoSs6swcO1JB5Q==
X-CSE-MsgGUID: 4lxIPUmRS+amJT8Mk0B2LA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="18137945"
Received: from amilburn-desk.amilburn-desk (HELO localhost) ([10.245.244.193])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 13:54:53 -0800
Date: Fri, 18 Dec 2026 23:54:50 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Thomas Bonnefille <thomas.bonnefille@bootlin.com>
Cc: Puranjay Mohan <puranjay@kernel.org>,
	Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
	=?iso-8859-1?Q?Miqu=E8l?= Raynal <miquel.raynal@bootlin.com>,
	linux-iio@vger.kernel.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 2/2] iio: temperature: tmp117: add support for HIGH
 and LOW alerts
Message-ID: <ayWrqvXrBs0YTk_v@ashevche-desk.local>
References: <20261218-add-tmp117-notif-v2-0-7e817047dd35@bootlin.com>
 <20261218-add-tmp117-notif-v2-2-7e817047dd35@bootlin.com>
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
In-Reply-To: <20261218-add-tmp117-notif-v2-2-7e817047dd35@bootlin.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Fri, Dec 18, 2026 at 03:53:33PM +0100, Thomas Bonnefille wrote:
> The TMP117/116/119 chips allow the user to set an alert if the
> temperature reaches a HIGH or LOW limit.
> 
> Add support for setting the high and low alert limits.
> An IIO event is generated when the temperature crosses either limit
> thanks to an interrupt on the Alert pin.

...

> +	return i2c_smbus_write_word_swapped(data->client, reg,
> +					    clamp_t(int, val, S16_MIN, S16_MAX));

This is not good, why _t variant is in use? clamp_t() should be very rarely
used with a good justification (because it kills compile-time type checks).
Wouldn't simple clamp() just work here?

-- 
With Best Regards,
Andy Shevchenko


