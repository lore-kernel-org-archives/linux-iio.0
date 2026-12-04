Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796377466;
	b=MAwG9wOMuVTPCL90MJbsMsObSgoLBW7kL108Bv49ZIhrs/WCBOPVpUNyqZ/o5f1sypSL
	 6jYl2U9KVXKm2xtJZrDfz4e2UXiw8pUxN6yiSseKNHDBz1PJhBKl5GFWerzkFRxGDB5mZ
	 dfXahwaiaCWcsbbKgQbEeZNGeBYhWnmRW4GmDH4tL8v0lrpH5uXFyKDs2gb/oENCRXpjx
	 4Rvn51uaQ8RHo6QiCyD/ng5075BCLLklbt9E1/CcEohnOEBLziTV5AHBAM+KfYqtYZiwn
	 2BLH0CjLS9ZxZWNx3slkFjAT1yDoW4s13+z3QvbU1RP69cG5sE3+bylwbFMqR7ZU4GA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796377466;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=vT0LopN7uoR3IlpTNetFqRSXqRTtVhpAegvPC3LHMnI=;
	b=xdyHInDfrUWtd1xsUEK45PZRdS4VfVimeQMvwWvSIM3qbXMapaJ/kaLLrZQmmfHgKZj8
	 kfn47+PgVnq62E/nwk8i/S+4ri6W18hx1cbHvkzBpSiaDuAlgTubk0JE2YG6jFp/LF2iS
	 Hay06OJitcUtxtf8mHLsU6ByH6b412l+EZ9opFcbzzPLeCNWlIPrYpGc5VkYLL/dD4pOY
	 zRBty+ReuvddULID9TWVYZYwIYRQfuVuXXUMG5xJsTm6pYOZJgP30GVQe8JmTEuItndgx
	 yC6gzVc3qdXsjQ9BDJ7/NVA9qJIXBILgTIjeMzW46sgN325ahpUB1fLfF6v662jStyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DWItAHjA;
	arc=none smtp.remote-ip=192.198.163.16
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 419B3606A322;
	Fri,  4 Dec 2026 09:44:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 419B3606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DWItAHjA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796377466; x=1827913466;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=vT0LopN7uoR3IlpTNetFqRSXqRTtVhpAegvPC3LHMnI=;
  b=DWItAHjAcUeCEupUYGVUISKCAScfVWzx3ASfh9ovQi7Gh8pSrW3g072q
   X5U+fVaeVvQ/e/RPqKLYDDtsPZqs9TDbGhBR7qDDpac7n2R1lBs2Sv7Y0
   j2g99ppE4AcC4ehRA/UT0mhRE/FOBrSfpWkOJt587Fv9IMSjlF09HpsF2
   uAxzKva8sT6MAEF9EBxI2L44O3iAhxo9MaR+uVejm/fo04LrOWReY88Gm
   JVzxS85dfG8Mf1kJjVu5bLmr6CKPYY0hFLfZwWysIfAqgzkRKioKJtSNA
   4LIUQSi6mczgHXWPUEDHwzWf1NCY+dNfFg/NdzG2TN0VGmIms6X0EOgpy
   A==;
X-CSE-ConnectionGUID: pMNz32p4ShmzlkD9dRq5IQ==
X-CSE-MsgGUID: N9E6KKV6Q0a3sxerMj7ywQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5362512"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5362512"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 01:41:29 -0800
X-CSE-ConnectionGUID: M/XLQshZTgKYB1v7gsa0Kg==
X-CSE-MsgGUID: oao/gSGtRTOmYfG90ahnKw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="15686826"
Received: from alekseim-mobl.ger.corp.intel.com (HELO localhost) ([10.245.245.10])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 01:41:26 -0800
Date: Fri, 4 Dec 2026 11:41:23 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Abdelnasser Hussein <abdelnasserhussein11@gmail.com>
Cc: Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Nicolas Ferre <nicolas.ferre@microchip.com>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Claudiu Beznea <claudiu.beznea@tuxon.dev>,
	Maxime Ripard <mripard@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	u.kleine-koenig@baylibre.com, linux-iio@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	Joshua Crofts <crofts@kernel.org>
Subject: Re: [PATCH v6 7/8] iio: adc: at91_adc: use HZ_PER_KHZ instead of raw
 1000
Message-ID: <axKKw5T1lu0HBH6y@ashevche-desk.local>
References: <20261203-at91-adc-v6-v6-0-bfa754299f54@gmail.com>
 <20261203-at91-adc-v6-v6-7-bfa754299f54@gmail.com>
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
In-Reply-To: <20261203-at91-adc-v6-v6-7-bfa754299f54@gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Thu, Dec 03, 2026 at 07:30:11PM +0200, Abdelnasser Hussein wrote:
> Convert adc_clk to kHz with HZ_PER_KHZ instead of the open-coded
> divisor in at91_adc_probe().

Reviewed-by: Andy Shevchenko <andriy.shevchenko@intel.com>

-- 
With Best Regards,
Andy Shevchenko


