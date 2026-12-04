Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796376078;
	b=Irvsw1wDiRyqz8z8pebZS+uR34IJGUMb/VZVRyd5kevTksxzSdOFW8q+0fqdwOHadQEX
	 tzcUgicqiNv/JOTmnkhp5WybmA2gkoTjwD6gOmzFsM21Q7tm7PZAapbqvEm+jbMh7W1eB
	 JL1mbys9wNXZecDbodJ6BDpAggi1sY+vNVF9Cd2Gc5RBuDbD/69ihJCmL5se//Jphse1c
	 nER+ZR4hyUS+umOgmMdDxiPZ48zb+G3iUltDIX8Ae+b3y2NXB232bgOPcG3Iqdfz4if4l
	 oe1OLFUuUfmdPG1ltwaBNJ7A9GVrEjUgnThG9Ra1Iz8MS6N5w9zQfmrhauSRqsG1fWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796376078;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=SEq9xskj7HerziSzlI0UWx86AWYn9VDCP3qWZaSnk+A=;
	b=1O7p3zf5YfReUlqD3AMlGm20hLXEv4WjEBS+CoVHDVv6njFoyM18hbIsR0X7i0YLjAo5
	 1Knyo+gHWZRa/qfx4u9zau6ttrhDXl3/zpj85UEAOoWP2FJdRkyYcyl2yBHLRXtpzM+ro
	 w8upOMnUZ+wronlxZ+eGVYYLJUIEW9TI5kymBv0hWix4mDlxo/CrMUpqsuw32d+gYr+5z
	 8M1L3RTXLkFIZGzjPuio8XnzJr3/yEVrSyXQnOvI+EE+nkFItYGdR7YLZCLg2dr85xCgQ
	 dZ/X1+TGpqvJ/1vWw6yBy99wI5k2s5H/DddrT/QAaN08/DZAXEjFvlvhw7oDx3yBXsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=niW2By73;
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B3C7606A32C;
	Fri,  4 Dec 2026 09:21:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B3C7606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=niW2By73
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796376078; x=1827912078;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=SEq9xskj7HerziSzlI0UWx86AWYn9VDCP3qWZaSnk+A=;
  b=niW2By73O1EVQvbkTVpOn9PpKJxltkgd4w2TCwIqQ7W3n4tdcyZLh6wd
   cDVflisfZOBk/L9z1M7AIAFxSeMspVxPQmubwbBS+2uUkGKS+0Jl2zPYK
   w9+DA4ZchTad6nVRLa+ugA+/k+j2HLLgCv5Tq0lzKGHH+GYR4WVY+S9rf
   8sf/r/p/q9QV5SMVPQSk8VnJz7g4n7XGzMlu4Sgf8v13KNGK22QOtQpx9
   Ot2MfpLkC97gdNWyCBP2DEhnreTohhbwQYi88V1ipmv4ua6eRaYgQAOfa
   p52o2GzN65OaHPPa0KbpGg589V+pVlVJT9N+/Z2fAdxe5PL984Pv+faVf
   w==;
X-CSE-ConnectionGUID: vYqev+yjRZ+YE+RjzzhHDA==
X-CSE-MsgGUID: tpEWcF5sRcmvqV5JRbczyA==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5258939"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5258939"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 01:21:17 -0800
X-CSE-ConnectionGUID: h9pA5QO8RnGRwZKZaZwGLQ==
X-CSE-MsgGUID: rcfEGG5PSsiml6aa5Jvfag==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="13843604"
Received: from alekseim-mobl.ger.corp.intel.com (HELO localhost) ([10.245.245.10])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 01:21:13 -0800
Date: Fri, 4 Dec 2026 11:21:11 +0200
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
Message-ID: <axKGB4dS8fKE8Jnq@ashevche-desk.local>
References: <20261203-at91-adc-v6-v6-0-bfa754299f54@gmail.com>
 <20261203-at91-adc-v6-v6-5-bfa754299f54@gmail.com>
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
In-Reply-To: <20261203-at91-adc-v6-v6-5-bfa754299f54@gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Thu, Dec 03, 2026 at 07:30:09PM +0200, Abdelnasser Hussein wrote:
> Convert the remaining &pdev->dev and &idev->dev uses in at91_adc_probe()
> to the local dev pointer, and pass sizeof(*st) to
> devm_iio_device_alloc().
> 
> Diagnostics that previously used &idev->dev now use the platform device.

Is this equivalent or not? It's unclear.

...

>  	if (st->caps->has_tsmr)
> -		ret = devm_request_irq(&pdev->dev, st->irq,
> +		ret = devm_request_irq(dev, st->irq,
>  				       at91_adc_9x5_interrupt, 0,
> -				       pdev->dev.driver->name, idev);
> +				       dev->driver->name, idev);
>  	else
> -		ret = devm_request_irq(&pdev->dev, st->irq,
> +		ret = devm_request_irq(dev, st->irq,
>  				       at91_adc_rl_interrupt, 0,
> -				       pdev->dev.driver->name, idev);
> +				       dev->driver->name, idev);
>  	if (ret)
>  		return ret;

Can be reshaped

	if (st->caps->has_tsmr)
		ret = devm_request_irq(dev, st->irq, at91_adc_9x5_interrupt, 0,
				       dev->driver->name, idev);
	else
		ret = devm_request_irq(dev, st->irq, at91_adc_rl_interrupt, 0,
				       dev->driver->name, idev);
	if (ret)
		return ret;

...

> -		return dev_err_probe(&pdev->dev, -EINVAL,
> +		return dev_err_probe(dev, -EINVAL,
>  				     "No startup time available.\n");

Can be a single line now.

		return dev_err_probe(dev, -EINVAL, "No startup time available.\n");

...

>  		ret = at91_adc_trigger_init(idev);
>  		if (ret < 0) {
> -			dev_err(&pdev->dev, "Couldn't setup the triggers.\n");
> +			dev_err(dev, "Couldn't setup the triggers.\n");

It should be dev_err_probe().

>  			at91_adc_buffer_remove(idev);
>  			return ret;
>  		}

...

>  	ret = iio_device_register(idev);
>  	if (ret < 0) {
> -		dev_err(&pdev->dev, "Couldn't register the device.\n");
> +		dev_err(dev, "Couldn't register the device.\n");

It should be dev_err_probe().

>  		goto error_iio_device_register;

And here is something fishy as we usually don't have goto:s in devm_*() enabled
probe. But if the order is followed, then we are okay.

>  	}

-- 
With Best Regards,
Andy Shevchenko


