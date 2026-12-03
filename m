Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796316095;
	b=yG3h63Q37m+91V12pP9FqHFTSoer50JBQgc0EdtkXmjwt+znCA0Z4VanR7oXdIJW30rC
	 DZ8HGnfo/bdH9GgxwTTMBN2yQxN2LaB9KBA2WWNixLz0wB7Hb3OwQjPpEis2WFnuXYve5
	 RiROEq705W3sCj8AP8+b7yBw7uUAElJv/ylSnqBgK2jVyYz3CP/0avhh5dhBBH7YG0ox4
	 Pj3vDpRcwxZIHHD86v13X4ROwaJMJNtU9kImY8o0bHsWAyZDYQHuWGrI9BCweLbjxBk7F
	 MXkKcUXBW7iK8zDa2bp3IB5pKEDtdD6iiTL66o2rd6b4XJHajkUJjRw136CtYaYEXVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316095;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=MlZE6tBtKriE1y1s5IYaaORNfO7sg9RS7teK0l8fYUY=;
	b=IeCdgrFJ32+tY5vuue0/iBkuaBuhxVcc7IA54JbP2IxUKNU+bmMGkbj4wTfdFOOQFd/q
	 XQDtFwWA//0DDfM+Pkzyf5Q5gNL/SDlM35c9R4lVCM5urDyf7kW1FMd1YcYp+sFpVX/jw
	 BYEgla42Nt2DXetN8wKbvdZeAhU8lMD4d8yLmw8YIhnAPxAtE3WPY+7fXTXKktwexhdqn
	 Nwg9hCsWOW2K6exaFLxbaUnn9pWuxfxn2pRZfwLHE0buCNvI9OI4Z9XzSPxmDPlbPe8vk
	 hK8xdLMNVzzbcQACVpYTBXa6swwI19s78Hvn/zpMdlNRES6OBI3phTTNpQuYelflp9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=I+1mpLZu;
	arc=none smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A72D606A322
	for <linux-iio@vger.kernel.org>; Thu,  3 Dec 2026 16:41:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A72D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=I+1mpLZu
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796316094; x=1827852094;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=MlZE6tBtKriE1y1s5IYaaORNfO7sg9RS7teK0l8fYUY=;
  b=I+1mpLZunU35hug/FM69U+u6eMKd7QFO2g4DNoLGgtWzSyQJ2kCdpFk+
   WRuOd616WruLnCwbQ6nDOJ7ol34jYebgI/cOD+qptBSSnrK9uerSqsN6L
   BTPhajCTGDeCytQLxFsBCM30yiwDv7JyaxTSaYOp7wdwSu0aLfw5LxNT5
   p0Q8fVTrMWqDdnkfDEI7dzJ4bzuh69IXFT9NH/woO1oNBPBDiG+2rfh0f
   u810tfhbdpUcJM+kuT2DHIsDwbDOaPslTAsKbtCaum/xT0HdP73GNs1k7
   4WwFkoBs7b+JrFGuE2Ef5kfw1+Yfbvd157+SzLJIACNBE6g1COLsBvjyJ
   Q==;
X-CSE-ConnectionGUID: 6JlTQkFES4+BYUb2nInf5w==
X-CSE-MsgGUID: tRKXE88SQrqgKGTjnGbxAg==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5290343"
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="5290343"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 08:41:03 -0800
X-CSE-ConnectionGUID: KbiKccQGQTmLB9KshAh9xQ==
X-CSE-MsgGUID: OVnFijRMTPG2/YSTcQvwbA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="14127953"
Received: from inaky-mobl1.amr.corp.intel.com (HELO localhost) ([10.245.244.115])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 08:41:01 -0800
Date: Thu, 3 Dec 2026 18:40:58 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Vineet Thakran <vineet789thakran@gmail.com>
Cc: Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>, linux-iio@vger.kernel.org
Subject: Re: [PATCH] iio: light: tsl4531: Use device-managed cleanup in probe
Message-ID: <axGbmlFX08NTL2oD@ashevche-desk.local>
References: <20261201162217.111071-1-vineet789thakran@gmail.com>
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
In-Reply-To: <20261201162217.111071-1-vineet789thakran@gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Tue, Dec 01, 2026 at 04:22:17PM +0000, Vineet Thakran wrote:
> The sensor is switched to normal mode during probe, but if a later step
> fails (writing the config register or registering the IIO device), probe
> returns an error and the sensor is left powered on, because remove() is
> not called for a failed probe.
> 
> Register a devm action that powers down the sensor right after it is
> enabled, and use devm_iio_device_register(). This also lets the driver
> drop its remove() callback and the now unused i2c_set_clientdata() call,
> while keeping the same teardown order: unregister first, then power down.
> 
> Compile-tested only; no hardware available.

...

> +	ret = devm_add_action_or_reset(&client->dev, tsl4531_powerdown_action,
> +				       client);

With

	struct device *dev = &client->dev;

at the top of the function this becomes

	ret = devm_add_action_or_reset(dev, tsl4531_powerdown_action, client);

> +	if (ret)
> +		return ret;

...

> +	return devm_iio_device_register(&client->dev, indio_dev);

And this respectively

	return devm_iio_device_register(dev, indio_dev);

-- 
With Best Regards,
Andy Shevchenko


