Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796315922;
	b=vR2sexR+5gk/WlUThWqfFTdxhtXIZg+1tbmx5lRU7203FJgwJs60rTVLxXbufcFass7D
	 6H6AsGRvJNEasLGcj0MPYjOhekqyNyK8ahDhG9kqPa7EAw5g55qnpwDL63YM1iMvrR2WV
	 mc4QUl73G2Jezr5Z3iKxp28kI1EU/I2d8MnOoc2u3IskrKk6sBS21+Pky30WKQ6Byhi8/
	 s0ajsUxFmxN1Prq+WyYSDHZCTBw8fNnKXXoQVR4QsfkHWDOxAd9N4POKZaJONWUVB/9s4
	 P11rT2OdRTyl25/lP6tjE4lJG0gUrD1UWQAL2DFM+GWNYNpfxC9cNN3osqeJX/+3oFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796315922;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 Organization;
	bh=Z+icxkq3k+x/TQQ4RscSKW0gqaz+iQJjBjOE0b5UlrU=;
	b=m5vw+PPURGWHuutnjcg813F+HivQFK76NRp4H153do2bf4wvpWJ+9xFQ3ozyJiMsXN4H
	 hhaDTZEli41o8T+9317fL4L8KMnFeutFGSeASX/pfAhD4T9LFsioesyLMJZ5R2hPgP6HC
	 MV3zefBNY+d5kuAzLUHP0QpT+SmpqoVLRlYrnlbD7oI9EIQyvV1YFzW4UPxVFISm3vGt6
	 rBmFVVjepzxvctLqdCMgn9qViusyxLkNedz7/nm5v+URGrIgPhA4Xbgp14tCoZ+8JKS3L
	 ojbkuW/p26W9QdtDtK3ryQVhYVq+7SUXKuzyNq329sSdom806TpG+qPSAZPt0M1BImw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=b8JUxWgX;
	arc=none smtp.remote-ip=198.175.65.14
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCFB6606A322;
	Thu,  3 Dec 2026 16:38:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCFB6606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=b8JUxWgX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796315922; x=1827851922;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=Z+icxkq3k+x/TQQ4RscSKW0gqaz+iQJjBjOE0b5UlrU=;
  b=b8JUxWgXevLpPmOzaIYHOFkg+le7Ao+tpYTo0AjY8yJWNQFZKw0upPTL
   PPgh1gnkNIlIrxu6K057dvrx2NsfiOfDo7vgsnkr6naa2BlFBbiphU+Mw
   L8sGO5giabST+Hp41PcVtSJCFsjvSC32U5a03ri5kdu4Uljl40IOB5LMR
   dKiSeGpzqLIVX4mePTSUAwykHL71cIwo62O0tLkDaeQKO1k6/HaROjo0m
   /KsFSeRA4bfki+xrGX2KNxDjhhUY6PLAwHzlDoRVv9hEZia9oOGZfFkci
   pBNoWPcMBx0TlZ7cbGorAPgegnbiGZRJkC3eWvJRM5ta0qHkIxTLoCP5G
   Q==;
X-CSE-ConnectionGUID: 6KGeKYDdQ3+axtLyjYoDNg==
X-CSE-MsgGUID: F7WTALT6QxSbWzmoblOc3Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5199301"
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="5199301"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 08:37:40 -0800
X-CSE-ConnectionGUID: QHInxb8UTkyS/5QXR2eMSQ==
X-CSE-MsgGUID: ymk5Ra6DQtmcaSJHVqE7Vw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="13926009"
Received: from inaky-mobl1.amr.corp.intel.com (HELO localhost) ([10.245.244.115])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 08:37:37 -0800
Date: Thu, 3 Dec 2026 18:37:34 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>
Cc: linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org, linux@analog.com,
	Michael Hennerich <Michael.Hennerich@analog.com>,
	Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Arnd Bergmann <arnd@arndb.de>
Subject: Re: [PATCH v2 06/11] iio: adc: ad7793: use
 spi_get_device_match_data()
Message-ID: <axGazhTj9v0QZTgo@ashevche-desk.local>
References: <20261202-iio-adi-legacy-platdata-v2-0-0fd64abe73f4@analog.com>
 <20261202-iio-adi-legacy-platdata-v2-6-0fd64abe73f4@analog.com>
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
In-Reply-To: <20261202-iio-adi-legacy-platdata-v2-6-0fd64abe73f4@analog.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Wed, Dec 02, 2026 at 05:05:38PM +0000, Nuno Sá wrote:
> The chip info is looked up by indexing the chip info table with the
> driver data of the matched SPI device id, assuming spi_get_device_id()
> always finds a match. That is not guaranteed, e.g. when the device is
> bound through driver_override.
> 
> Store the part name in struct ad7793_chip_info, point the SPI device id
> table entries to the chip info and get it with
> spi_get_device_match_data(). This also prepares for the upcoming
> firmware support, as the same chip info can then be provided by an OF
> match table.

...

> -	st->chip_info =
> -		&ad7793_chip_info_tbl[spi_get_device_id(spi)->driver_data];
> +	st->chip_info = spi_get_device_match_data(spi);
> +	if (!st->chip_info)
> +		return -ENODEV;

-ENODATA

...

With the above being addressed,
Reviewed-by: Andy Shevchenko <andriy.shevchenko@intel.com>

-- 
With Best Regards,
Andy Shevchenko


