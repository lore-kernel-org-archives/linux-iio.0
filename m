Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796307777;
	b=Nn7fXWCfbpo129yIYm2qjf1NWyA63mI7TPTCIq8t8GK10tmmnRMuJBz/1FS/H7d1HoZq
	 jzPr5nlFnS64xbZ0rl0IfQ+SCvpkMMj5Uuc7VvQygwg4Ga4fpYzl1ZxbYS8hR7GIJzhqp
	 dYe+kno6K0VRDu7rylDqqkvjiJrVBYuGT+kcbs8LnP46S7b0GYR2hnRVZPdl7QwvJQfu3
	 3rXtiaExPWD7LOHCOUxnrXZHn5Qj9G5eRaSIpuFiMOTMeghzAeOKS2u2ay95+k0oXo/KG
	 YWtYRxf1Ke9CiVQB2rqBv8b9PUaxM7MR4ppl7jcf4y8BUGzv1je1jMDS4sFBzFppLpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796307777;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=ybjELfgtL8VHiCBO4M9Q7IxNfWxs/rrAHfvIUovKfk8=;
	b=Y1/JG3ao5u1P9DlfUaNf3NX9KpuI3LeTnzGeXf/0/Lv/JZopM+L3Bij6SPdZ/jAL/Ka3
	 Pv6Y94y88x4qdJWiXQV/aOYFwtqocW2dOwPTvpzrxptaAe7vx0I3MLEnJkUeu3DqjFpYL
	 fPsiN1UKzYMdbnciHf35AHThhv4mH6xWj5Z0qSxBv5uwvZuOSQcJol/JTC/LmUJIpNC4g
	 C6b6Xs03B8WNFNh6VqTrJzLxUh+1f/RXomK+MVo+nhKk5X6sCKB8mkHyBmmdPgMC4XwrS
	 gbcpwlO8CUlmbhRX2R0OHwDdwx2jhLe89ZVV9y3xtl+u/zQExCxX/J0pVYnGp875HPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="YCePro/k";
	arc=none smtp.remote-ip=192.198.163.5
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94346606A333;
	Thu,  3 Dec 2026 14:22:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94346606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YCePro/k
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796307777; x=1827843777;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=9vLno0OclomGdy5VhUR3p3MpMBTCehfSbjel1wt2ddg=;
  b=YCePro/kTDh67tNkuBj8zE3WYW8aCjCUg07cCzmcSRp3rvwMftMf65nZ
   hr0CoNySKznViEyk+xCurJClSWDrXhAA5JPHLHAtgoTM1mtfdrNTmD/Wh
   BTygUMf8IM/Pl2Pya6kkULvcyjB25JRJXNVjKNzHEXN2CFuQX5Tf+Xaem
   ZSRFQSs976OirovtI88jyn4gBqxDbxTK+Lgq44JLvEawG1WVXU5PLKlgF
   eqhOz34LbnEcVnMhHS0Yz1V6In5RTh83/XbmIqfUXP7XoWbt9pGaLbPut
   W3ZPDKqvnjrN0uA+MUiZ6/xubZWNKkEfEpeH+wsCyEILbu8uP8dP9oTI0
   g==;
X-CSE-ConnectionGUID: jgqTGUmcTh29tX3y4DaDYA==
X-CSE-MsgGUID: sxPboBqmSx2edQjprupTYw==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="14031"
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="14031"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 06:22:56 -0800
X-CSE-ConnectionGUID: pmlGSYC4QZ6Hgt1xbDGuRA==
X-CSE-MsgGUID: 1tzTq33ESI69qg9eP7PZeA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="14138528"
Received: from inaky-mobl1.amr.corp.intel.com (HELO localhost) ([10.245.244.115])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 06:22:53 -0800
Date: Thu, 3 Dec 2026 16:22:51 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Rickard Andersson <rickard.andersson@axis.com>
Cc: hvilleneuve@dimonoff.com, jic23@kernel.org, dlechner@baylibre.com,
	nuno.sa@analog.com, andy@kernel.org, linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org, kernel@axis.com
Subject: Re: [PATCH 3/3] iio: adc: ti-ads7924: Use fsleep for reset pulse
Message-ID: <axF7O1xtbJO0uT5Y@ashevche-desk.local>
References: <20261203133922.4047959-1-rickard.andersson@axis.com>
 <20261203133922.4047959-3-rickard.andersson@axis.com>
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
In-Reply-To: <20261203133922.4047959-3-rickard.andersson@axis.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Thu, Dec 03, 2026 at 02:39:22PM +0100, Rickard Andersson wrote:
> 
> The reset pulse in ads7924_reset is generated with mdelay, which
> busy-waits. ads7924_reset is only called from probe,

In all your commit messages please refer to the functions as func().
Exempli gratia, mdelay(), ads7924_reset().

> which runs in process context, so sleeping is allowed.
> 
> Replace mdelay with fsleep to make whole reset function
> being able to sleep.

...

>  	if (data->reset_gpio) {
>  		gpiod_set_value_cansleep(data->reset_gpio, 1); /* Assert. */
>  		/* Educated guess: assert time not specified in datasheet... */
> -		mdelay(100);
> +		fsleep(100 * USEC_PER_MSEC);
>  		gpiod_set_value_cansleep(data->reset_gpio, 0); /* Deassert. */

When such a long delay (usually >= 20ms) in in place we use msleep() directly.

-- 
With Best Regards,
Andy Shevchenko


