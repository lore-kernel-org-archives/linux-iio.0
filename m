Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796319511;
	b=viJJTtsR11vrODfX/vMnnpT7I54HvsJRQ8RFjH2FH0A2R/5liKkAXU8ohx6THrw2AXYw
	 6tXv9Lws0ORxbXuvE96SZmHcRHztdNOZ3iE6ImxIRgMpT/bNZdbt/g8VP7eRYUP+hPC/M
	 FgZTpn14rICxbaP/W7ZLB9oJ5ojlwQDtdocPZl2P6f5ysItpR5fjMHUDbWpJenjh1TU6I
	 Nl6AkFSCv6k9m1NPxmRCpoDsOizwb7CDeynRoCsLbngYzdGSaSPsZSVyjCMHkNDaioZcl
	 JLjwQaDpUsCh7b1RC+CfYanNchCh+05GQvPJPNVzYaAT9Ln4azaS0e6iaKdlb3/B4mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796319511;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=kdvUbNWUw7wA+jGGlfsZgnqy1Oawz9upT5fHGegQnNI=;
	b=cQSMhaRkDNLrO6k7vu4IORm19Fj8FHqVa69MY1iXPKSJyLFkHNZCfO0slpjjjzRgCsU4
	 uCdzd6X0YsG45MZ+UFTwt0rAkeEH6v5Ri81rzJkFQOkz7Cb5ZnXh85gINKLjH28rxx6E0
	 tXg7iEuhrAqrJ/H3aNclLswBmT35xrcLacacccj9snQm0hdMaiZ3gW7tsRXU1tvpa4eV6
	 jP45xYOKtJasikYsfK+7tJHhsWsRvEy2V+4DrDL1f51UJG2WVgvWltdNAl1lW4eSOp47o
	 vb33jsJT4zpqvAnfkSHSReUH7X7BgSYydMf+J/kb7Nj/mjqdU0G1Iji2W9Iia0Z06nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=I1ByQK22;
	arc=none smtp.remote-ip=198.175.65.20
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADA91606A322
	for <linux-iio@vger.kernel.org>; Thu,  3 Dec 2026 17:38:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADA91606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=I1ByQK22
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796319510; x=1827855510;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=kdvUbNWUw7wA+jGGlfsZgnqy1Oawz9upT5fHGegQnNI=;
  b=I1ByQK227raEa5S8UHg32mLk0gJqQ+ySzQcEwwrTll4iym36YQnqeIV5
   vmnfT/uFMBUzk0pW32rWT1pWoxRCdFPSxXwTSwoYswiMlVpZrUoK3KRVc
   Skhv4x4hBuEY8olbjozP3pm1DGWUM7xiBf+KOsCJTrSvyRvM3ndtWHhxz
   MkhKgVhs0yZn+3VbW8U65mrb6Kkg4VA9hjgzRfMB54OzUIJtSOc5gUMBq
   PgIpBSCJA4kWkd8oIoeeGcB3y9wL5kQpZEZ1G9VN7s1c0OJ5Z3iAM979x
   Oim4KUrQuw/1N0XDIPlOIqkE7fwYAHisiOhXxUmdQsWqb4lk1tXMhtuHq
   A==;
X-CSE-ConnectionGUID: mODtgsNyQ2yxJ6aCKGyPXg==
X-CSE-MsgGUID: nsWWEAFHRSO/WBxdPUGhQw==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5336386"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5336386"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 09:38:29 -0800
X-CSE-ConnectionGUID: D+mQ9QU5SSukn3/DJHTdVA==
X-CSE-MsgGUID: MqszMkPWQCyiiizqOTpMzA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5348143"
Received: from inaky-mobl1.amr.corp.intel.com (HELO localhost) ([10.245.244.115])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 09:38:27 -0800
Date: Thu, 3 Dec 2026 19:38:24 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Wanhui Fu <fuwh1120@163.com>
Cc: jic23@kernel.org, dlechner@baylibre.com, nuno.sa@analog.com,
	andy@kernel.org, kees+treewide@kernel.org, o-takashi@sakamocchi.jp,
	bhelgaas@google.com, u.kleine-koenig@baylibre.com,
	giorgitchankvetadze1997@gmail.com, crofts@kernel.org,
	linux-iio@vger.kernel.org
Subject: Re: [PATCH v4 1/3] iio: adc: twl6030-gpadc: use
 devm_add_action_or_reset() to disable IRQ
Message-ID: <axGpEB9ozH4TJ0Ts@ashevche-desk.local>
References: <20261201040821.3003891-1-fuwh1120@163.com>
 <20261201040821.3003891-2-fuwh1120@163.com>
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
In-Reply-To: <20261201040821.3003891-2-fuwh1120@163.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Tue, Dec 01, 2026 at 12:08:19PM +0800, Wanhui Fu wrote:
> twl6030_gpadc_probe() unmasks the GPADC interrupt before completing
> the remaining hardware setup and IIO device registration. If a later
> step fails, probe returns without calling twl6030_gpadc_disable_irq(),
> which could cause unnecessary interrupts and CPU wakeups.
> 
> Register twl6030_gpadc_disable_irq() with devm_add_action_or_reset()
> after enabling the interrupt so that it is masked on subsequent probe
> failures and driver detach, before the managed IRQ is freed. Remove
> the manual call from twl6030_gpadc_remove().
> 
> Store the interrupt mask in struct twl6030_gpadc_data and pass its
> address to the cleanup action. Use the same stored value when enabling
> the interrupt so that the mask only needs to be assigned in one place.

...

>  	struct mutex	lock;
>  	struct completion	irq_complete;
>  	struct twl6030_chnl_calib	*twl6030_cal_tbl;
> +	u8 irq_mask;
>  	const struct twl6030_gpadc_platform_data *pdata;

Have you checked with `pahole`? Is this the optimal layout?

...

> -static void twl6030_gpadc_disable_irq(u8 mask)
> +static void twl6030_gpadc_disable_irq(void *data)
>  {
> -	twl6030_interrupt_mask(mask, REG_INT_MSK_LINE_B);
> -	twl6030_interrupt_mask(mask, REG_INT_MSK_STS_B);
> +	const u8 *mask = data;

Please, supply the pointer to the struct twl6030_gpadc_data.
Then supply here the mask field.

	struct ..._data *gpadc = data;


> +	twl6030_interrupt_mask(*mask, REG_INT_MSK_LINE_B);
> +	twl6030_interrupt_mask(*mask, REG_INT_MSK_STS_B);

	twl6030_interrupt_mask(gpadc->mask, REG_INT_MSK_LINE_B);
	twl6030_interrupt_mask(gpadc->mask, REG_INT_MSK_STS_B);

>  }

Other than that LGTM.

-- 
With Best Regards,
Andy Shevchenko


