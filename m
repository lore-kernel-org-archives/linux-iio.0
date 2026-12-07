Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796655605;
	b=WkOiBWKhfjI5XWb29k8JrS2aHEI21o0X16s/8mcMN6vZ2UiJKSHLWd8nth8AyL1ddv5E
	 ZMM23geLin8e0fU0v8UrbCyB9/mqJZyHzzbj2s62Nnr0r1K+cqDWhCjUHMx1dG+RzwdeI
	 iEHaqMJPE3HeiYBh7zAbELUN2zswHFB8b3gGa3uxKvG5+QE9A3W900/v/jC8zQL7YHM4p
	 UnZ4tSj9982wX5TmWvXK1Qqu66CU57GPYO7WSTjJCtRFQUVTbp77ZYmysrGMgVrqKmXyF
	 1Ci/5jdux4Z+UahK0z+lsMaO9myreSQ+0vdIj2aU9FxJiBdgMBrfeCUjb3a7MD2wkLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796655605;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=4NKJldNVrgY6BQJOEWWIXtpdvbwVaLvQWpfJFPGIeDc=;
	b=tdEpRgwqsUeu7a5dI/4ZfBdt9y85PjavoLGZTIxwkdomrQ1Ob8qieLoPjK64BPEfN+nk
	 f88shH3YRXKID7lTKK64C0F0DW0fxvP891iXmBfVWDSgZGTKJFm6jWM5IRcbOH+4Db8sw
	 SwuAkoe0YxHNqdgV4sl6PHauWzcBTPRICyao7KgabJN2xaCOsY0LQnZFcUVm0tlyiTT1E
	 XSeeCMFmTb/7SAE10QnWIkShLLz27ky8++HSnagFwRIOKsChi696GRQWG+HLobW5H2m6o
	 9FowbD0TlJJ17D1DBVfruFIXx8HC9RQr5ZJ9oflRAcSfFi4/Bejr5e5C7JZa62J143g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="G/Zt35/9";
	arc=none smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CAE1606A6AD
	for <linux-iio@vger.kernel.org>; Mon,  7 Dec 2026 15:00:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CAE1606A6AD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=G/Zt35/9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796655605; x=1828191605;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=4NKJldNVrgY6BQJOEWWIXtpdvbwVaLvQWpfJFPGIeDc=;
  b=G/Zt35/9dQQ0hEQzfQaKAaWY2zV9P/szqJ86FZfcM3sD3NSl8jrsHA1r
   jnSTxRWgH7P6iub8oJ564CM8Zb3zxxBV8+ltORdBjwrqSU6sfxw1LGfcb
   TWkWPs5OCoyKefk/gJ0Y7gvRShwCkieOOVMBSfOtAOb7pu5RMGL0VoMOw
   pEh6KjKcMW/9ZwJNSpX6XBhH9soC1S/TyFIKjuVgEMMXgp6yd+RmbWlYR
   LEVHEDnzdlpGl8sPf50NoNiVbGGA/1dsBTN+DIbhRJKCkdbT/PjCE/Z4O
   UPrHxeeflT+rPAxFKFLVu42vJ1VBGgDZs9zBxSAEz2scH0cRUAR/dboDK
   w==;
X-CSE-ConnectionGUID: j/805H8cSVGWUy1AJWf6/w==
X-CSE-MsgGUID: gYJEMBs1TSmXSv+5n39CeA==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5586904"
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="5586904"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 07:00:05 -0800
X-CSE-ConnectionGUID: 3/Qujh9lQWe/rPAwflP5ZQ==
X-CSE-MsgGUID: RrOrMYBkRWmKMzX6GtChNw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="16470464"
Received: from carterle-desk.ger.corp.intel.com (HELO localhost) ([10.245.245.251])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 07:00:03 -0800
Date: Mon, 7 Dec 2026 17:00:00 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Vineet Thakran <vineet789thakran@gmail.com>
Cc: Jonathan Cameron <jic23@kernel.org>, linux-iio@vger.kernel.org,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Arnav Kapoor <kapoorarnav43@gmail.com>
Subject: Re: [PATCH] iio: light: tsl4531: Use local struct device pointer in
 probe
Message-ID: <axbJ8PZARMWA_VGd@ashevche-desk.local>
References: <20261206113424.94257-1-vineet789thakran@gmail.com>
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
In-Reply-To: <20261206113424.94257-1-vineet789thakran@gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Sun, Dec 06, 2026 at 11:34:24AM +0000, Vineet Thakran wrote:
> tsl4531_probe() already has a local struct device pointer. Use it for
> the remaining &client->dev uses in the function too.
> 
> No functional change.

...

>  	ret = tsl4531_check_id(client);
>  	if (ret) {
> -		dev_err(&client->dev, "no TSL4531 sensor\n");
> +		dev_err(dev, "no TSL4531 sensor\n");
>  		return ret;
>  	}

Right, but you can go a step further, make another patch that converts probe
error messages to dev_err_probe().

	ret = tsl4531_check_id(client);
	if (ret)
		return dev_err_probe(dev, ret, "no TSL4531 sensor\n");

-- 
With Best Regards,
Andy Shevchenko


