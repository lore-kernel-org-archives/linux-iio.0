Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798554157;
	b=i5v5CF8TI+7NBa3dbVcqlXclKDvMVQMzNim0sfsndMlMjR2DJ61bciM5jSuWINFWsTKV
	 aENlZBQ6EP9uIR/1N+KpNxaBMydtMvMh9yfxsiC9pdch6qPKp33UysFM7y+on/NDGI++u
	 c610+4qSyCX6bSyqwJO4X/a17WT5Ji9/so+sYdGplDWlXpcILlPAb7+BkK3wrFCLDg46K
	 bU2JQW3/h12QjLCb5xg15iA9LCzIY6r+X9Zu3g1W+FFdgE+j3vK/SaiFiJ2ZwwP5NDpoM
	 VsJeQAHY83sBwuyCcBEiFXEP1YMi/RldnlPK9F8DQ1lQIhqweo+uBjsHOJMjfUHIy9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798554157;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=1m8STT58a+IqbwdONuKGeL17pbpKw8ZKKjY+GRXPZUE=;
	b=5gkDV1Gg0A0n67f23YYaQSCgVpqrqjP/pIVLpI5rEKRtfD1Fg7NWY9yQXIHkt8gHdWxY
	 D9aRlRcJKo2AHiHaQ8diVCddn2oRM9PdBclDn7jaj7bZl2eN+tXwdLqZFMfGya+57KkxX
	 skeqGBJK4ATcYP70ru/mboZ1enrUa0Js/LuBmeoFj3Cf1m9TtuRImTkqUob85Dxs3Xlnr
	 oM2jnI945hABUoIYr7UepYWMftCDKjaf6a3zoPQ6KsUuhlLvkAcnsjUUXr/MAJPgmvvLI
	 tFWS8M/9WNObE6GNmzZMIWs90nl2gkEVftW7nkBoTmZyBdvvYmW2czsHpN0IQ5lA1mA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kGWg4jKD;
	arc=none smtp.remote-ip=198.175.65.13
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0D7C606A31F
	for <linux-iio@vger.kernel.org>; Tue, 29 Dec 2026 14:22:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0D7C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kGWg4jKD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798554156; x=1830090156;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=1m8STT58a+IqbwdONuKGeL17pbpKw8ZKKjY+GRXPZUE=;
  b=kGWg4jKDb3kzRA/AdTP+9MFrqDN/LDZJBcM8bottD1NQSy0V/cVLfjWX
   3cmXrt1hUAh+zGPbWNpilbBlrUqnAG4t7MjSARLF/B8/BYIYoML9B5SlM
   w6P18ldoC+nKFiKvfmWVUi+o4lLeK8AVpGWgEt2YkNDEnJnd9CDd1aR0y
   zS1axSpsEP3B1j8EWyl7FkjsvIpGz+hETmXGkgQseBDnelb76zFBQFhlz
   lK6gH+g8cKJ4YO+WunveZ1m/bFGFm2HCKSqU9PS6KCgOaYK9ApRDQ589e
   QSYtgowGyhv5Ty4G0ayJ90NUOBBcihxMYL6EmxfbjaNREa9TSJm5pHyob
   w==;
X-CSE-ConnectionGUID: Lc5qe8kiT3WhQBjSyhbNcg==
X-CSE-MsgGUID: RkuhRGnWRTutU0glPbSacQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="7417989"
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="7417989"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 06:22:35 -0800
X-CSE-ConnectionGUID: b8WCndiwSk6PUfawPpOVTA==
X-CSE-MsgGUID: i7U0yqZoQy+9PHGEmmW+Mw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="20524011"
Received: from conormcd-mobl2.ger.corp.intel.com (HELO localhost) ([10.245.245.230])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 06:22:32 -0800
Date: Tue, 29 Dec 2026 16:22:30 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: "Md. Istiaq" <istiaqmahbub84@gmail.com>
Cc: Jonathan Cameron <jic23@kernel.org>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Michael Hennerich <Michael.Hennerich@analog.com>,
	linux-iio@vger.kernel.org, linux@analog.com, dlechner@baylibre.com,
	andy@kernel.org, l.rubusch@gmail.com
Subject: Re: [PATCH v2] iio: accel: adxl345: Clamp the inactivity period to
 255 seconds
Message-ID: <azPCJu_f78-SO4wd@ashevche-desk.local>
References: <20261229131918.9132-1-istiaqmahbub84@gmail.com>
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
In-Reply-To: <20261229131918.9132-1-istiaqmahbub84@gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Tue, Dec 29, 2026 at 02:19:18PM +0100, Md. Istiaq wrote:
> Before commit f6f22950d925 ("iio: accel: adxl345: extend inactivity
> time for less than 1s"), adxl345_set_inact_time() used min(val_s,
> U8_MAX) to limit the period to the range of the 8-bit TIME_INACT
> register. Splitting the whole-second and sub-second paths dropped
> that limit.
> 
> Writing 300 seconds now programs 44 seconds while sysfs reports 300.
> Writing 256 seconds programs zero, which causes the driver to silently
> ignore a subsequent request to enable inactivity detection.
> 
> Restore the clamp so userspace that relied on the previous behaviour
> can still request periods above 255 seconds without a write error.
> Limit the value before calling the inactivity setter so the register
> and the cached period agree.

...

> static int adxl345_set_inact_time(struct adxl345_state *st, u32 val_int,

Also consider to replace (in the followup) the call
adxl345_set_inact_time(..., 0, 0) with adxl345_set_default_time()
in adxl345_set_odr().

>  {
>  	if (val_int > 0) {
>  		/* Time >= 1s, inactivity */
> -		return adxl345_set_inactivity_time(st, val_int);
> +		return adxl345_set_inactivity_time(st, min(val_int, U8_MAX));
>  	} else if (val_int == 0) {
>  		if (val_fract > 0) {
>  			/* Time < 1s, free-fall */

-- 
With Best Regards,
Andy Shevchenko


