Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796320508;
	b=dszElr7nbDFCaCMS9EiYvtFk5BqcynOOEiW2hmrKeVlz+u0TO8iIF78DTeFTJlN6Sod9
	 tQUCeKet/7NWc/7dfeA2F36sNC+vvJ1He2TImYM/MEf9Yz6JsPAn5yGFWbmsbC4ODUFB/
	 qKlnuyeS52xuzKc1U2nKlW+PrDEpVWclgtQowYzjbF2YFOxygk29XrKyg3ATWZJtpnUgA
	 LpdsdhPpXhFhcmC3beTB/5tXhE29vT+KaaZW9E8UtqwuZPLPp0k8J9XFrBDoRz+WQ+jLU
	 XtKeMKAsZW3bFBFm9Q9IdnIk6kU0aWIsCWw8+6kt4/xAQRLPwtpz01X2UkDYBezYuKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796320508;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=E13Ey47OVadRgbuJSRl6SeAGdv7tZPrizcrAFBBgk5U=;
	b=oPh8CGYmg3THG/rWbVCbBFljMmgiw7hL4lNcgpCDNsOv4Ft1iyLl/xmk3GgV4lNwiubO
	 sX3Wj1BAN5jEb1WrAUbbi79oS/wBqCzWVmXAG47PZSnB4Zm346S0o/0wSzv+B1gc0l3Vr
	 Hot9Xo9r75ErjBcKmkQC10Gt+hUVxCCQuAMlE0zytnGae9LW0mhPGj6qn6ZGrSwg5Dj5l
	 /2n0tRIYL9G/DOs3OkndCbtWbsqYXzB9iG/kQSaCWROioIsGmaFs4G9k2/kxNQ9GKjW0B
	 Segzac27ax6Fv6XFB81EJvx3TS9H3+D5NAbtjf+R0trqneAkB0m8jVuGG9OZGLl4rqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FOh2yp4O;
	arc=none smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 831B0606A332;
	Thu,  3 Dec 2026 17:55:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 831B0606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FOh2yp4O
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796320508; x=1827856508;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=E13Ey47OVadRgbuJSRl6SeAGdv7tZPrizcrAFBBgk5U=;
  b=FOh2yp4O1mcjMd+bmS1BYxNSLODB/o+LT0ojhT3DaS4oydACAoDFsp00
   alb+rxMWZBgZ5q3mWOKF1DKqoIl8DzMxiF+aNprpsxh51Xk/XPh9Ov33+
   TVg/mlS5cwmYNDZZ2gJN511tLTb2nppa2V3tf4jaNFh9GOzOABcSzrWLI
   iFUV/VYWzKpPT6G9jDeAxq5o7VjLh+EWbiBNTLDk/aBHZnUJYf7mMCChp
   vnrnpj24F0PUDUGdYEI9ja7j/1XTemFD41iPvT4wv5ct1bntQ6kyzAelR
   v/NFRJXiuvje/lXNhqZLS3UHwWmilPPjeRFewwb4EpgQAZBUdnqnovmEf
   w==;
X-CSE-ConnectionGUID: ZyFtCO1hTtqXFV4jG5BQiA==
X-CSE-MsgGUID: S+EsP7TWRJKA+QGsnzAPVg==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5308918"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5308918"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 09:55:07 -0800
X-CSE-ConnectionGUID: Z7iP0EwJTf+SYoqnlnCxeg==
X-CSE-MsgGUID: WoCkK+4GTdeBzCBz+Mfnzg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="14063881"
Received: from inaky-mobl1.amr.corp.intel.com (HELO localhost) ([10.245.244.115])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 09:55:04 -0800
Date: Thu, 3 Dec 2026 19:55:01 +0200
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
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v6 3/8] iio: adc: at91_adc: switch to
 device_get_match_data()
Message-ID: <axGs9QJBhYsRKfno@ashevche-desk.local>
References: <20261203-at91-adc-v6-v6-0-bfa754299f54@gmail.com>
 <20261203-at91-adc-v6-v6-3-bfa754299f54@gmail.com>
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
In-Reply-To: <20261203-at91-adc-v6-v6-3-bfa754299f54@gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Thu, Dec 03, 2026 at 07:30:07PM +0200, Abdelnasser Hussein wrote:
> Replace of_device_get_match_data() with device_get_match_data() and
> reject a missing match with -ENODATA instead of deferring the failure to
> the first st->caps dereference.

Why?

It looks like a driver is going to use unified device property APIs. Perhaps
that's the reason why this change?

-- 
With Best Regards,
Andy Shevchenko


