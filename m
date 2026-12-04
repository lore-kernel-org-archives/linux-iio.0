Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796377507;
	b=naCyvJX6Ai7ci4eEY137CXh4K3X16I0slfsI/48wZ/jGOFONEuZZNuKJXY2bhVBFqi9U
	 zn0j08AM3x1lrFylPg3bEOicC/IEpcc8vV4RML6IPDAhUMhve3wWkJ8nnZlBbzUE5nh56
	 MRSjUznMHQxgHL5Y3JryVwzn7og2LkV9ysx1VoF13ISdg3VpSqj8XPP0astkJd3FKA/5R
	 LvLFleCG/FCS8Vmbe5CkD4o1D2kb4XU7ww5KKngc23bXE0xVmajp0PrXOfV8uJWaoD3cf
	 Bj8dvEidcwzijgkG9jXK5RieVwdBqkiYs+4b7UtZM9hEOkcAQmE7wSuxhePqvNh+VPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796377507;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=nV9SZl+UXvnft6dexbFI8v47egfGyqiFIHArXv39HrE=;
	b=XJpyH60e7PvD76QhjyWR7i0rEWTSDIcCrnj934aojcZ+1Dsa/3p0WClZpf2LWsuGXpzS
	 WiKn20TpaGtqrQLdMket3QcPeFLUCkWdbcSUyYQgo5PoPO1gqpMTUawQR3vYfyCIAvnHo
	 d9ykRIwU3qF9PY5DGljZmtxeEsKXXhEDEwioTXCyPf6WwfWht4pHO3Wr7v98xSEtSMo8Y
	 D6+aSQiMd/Fls6dePppAnqdMvVlh1pWBtj0GpHIFDIlrBiAs+vc9MsEkTiAUQdM/wXBUD
	 BokjvrvMAuMmzSojQlMFICDTYKWjiWmXl56A8xvg5rx8iQiguap9ZKBQWh5gPeca0qA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=AZPUPncP;
	arc=none smtp.remote-ip=198.175.65.13
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13836606A32F;
	Fri,  4 Dec 2026 09:45:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13836606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=AZPUPncP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796377507; x=1827913507;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=nV9SZl+UXvnft6dexbFI8v47egfGyqiFIHArXv39HrE=;
  b=AZPUPncPxyJJ9LrckhSjwyuT5LichWNAq/pOTZRtrH+dJ4cECTSMOIOZ
   O2+r9wrW4UNqIL0pt5qmv0YOcn3q1WnuCLarPlgJh2DDL8FFmByFu7yfI
   ApnaSsGO9UnsCOtgWvwlyUb18DsjDQxe3FSrbQn7d8H8xubGUmkCnJb6f
   VZ8FEAfZpGTBIrYgyVkWnkrO5hU+uJC51VuZNC/Vqcpu9pt+TXhl8ZtNS
   PhEkDNUXRkJJOaN458AlPwrve0bKeFCx00rE/I7ZrcX7tAT+Y6lZTahdX
   TeTe4C8HFLT6h6HnEZ5kriprR2Kc4TB8qzs6Stls6W5zYPgVeOuSwOjfn
   Q==;
X-CSE-ConnectionGUID: jfy1mrdoTFWWPTTNU0KqkQ==
X-CSE-MsgGUID: zQnaazx5SISeRjygpmqQ8w==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5267919"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5267919"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 01:44:55 -0800
X-CSE-ConnectionGUID: 2QU5RN3eSW+eHToT2E7i8g==
X-CSE-MsgGUID: Od2cwOMTSx+FIHZ5RXVWbw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="14613811"
Received: from alekseim-mobl.ger.corp.intel.com (HELO localhost) ([10.245.245.10])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 01:44:52 -0800
Date: Fri, 4 Dec 2026 11:44:50 +0200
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
Subject: Re: [PATCH v6 5/8] iio: adc: at91_adc: use local struct device
 pointer in probe
Message-ID: <axKLkrx2_aUtPKkh@ashevche-desk.local>
References: <20261203-at91-adc-v6-v6-0-bfa754299f54@gmail.com>
 <20261203-at91-adc-v6-v6-5-bfa754299f54@gmail.com>
 <axKGB4dS8fKE8Jnq@ashevche-desk.local>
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
In-Reply-To: <axKGB4dS8fKE8Jnq@ashevche-desk.local>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Fri, Dec 04, 2026 at 11:21:11AM +0200, Andy Shevchenko wrote:
> On Thu, Dec 03, 2026 at 07:30:09PM +0200, Abdelnasser Hussein wrote:

...

> > -			dev_err(&pdev->dev, "Couldn't setup the triggers.\n");
> > +			dev_err(dev, "Couldn't setup the triggers.\n");
> 
> It should be dev_err_probe().

...

> > -		dev_err(&pdev->dev, "Couldn't register the device.\n");
> > +		dev_err(dev, "Couldn't register the device.\n");
> 
> It should be dev_err_probe().
> 
> >  		goto error_iio_device_register;
> 
> And here is something fishy as we usually don't have goto:s in devm_*() enabled
> probe. But if the order is followed, then we are okay.

Okay, these are being addressed in the last patch of the series.

-- 
With Best Regards,
Andy Shevchenko


