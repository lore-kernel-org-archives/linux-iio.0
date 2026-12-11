Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797024895;
	b=rFrcSlITTOoj18dRq/ik9jm66v4TZxLRm5rUbjJpi6d0tyiXPP0kLa9a7ocdHnZL3hVY
	 xLgKIYuowGpZEUWwM+ctqWNXx8bkZ2kfX59TQ3b3RTQmmoHtOMM8M2hQ0nq+stbtsC7JZ
	 9LKTdjqF4w10ERPLy1bLDPvqsxAr/qS0nwwrNQsmw3QN2B7zQUhONt8swXch0v07UVrxR
	 O9hKtFJOMIHnsu7OQ5zPSFRnGnfdcSpshh6gxKvivgbKfXtqt1ujX0vhBYBz0W7jN9HcU
	 ui4y7a8LR5O25apSBay/wAkPsYoczFYTyP4KAlSfYjOYSibKLMZdrqRQlmd2KBhEVAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797024895;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=SRs/hieSIUx/iHXVgfFOqMazaueU0LoLbomzd3fK47I=;
	b=wJrbUdk2uuEwm2qWXMnhpt6GZRta/bKJazaJokNy6swRRLfrMfe9/x+26+zx+L1lFXRI
	 ggOlJyfRh8skCHEVm8gJez0SidtI6qyM5/UsulactzW4YCY1P66DwKGlhSJmsJ7q/dgG4
	 eqHT4sZtnpbPZfcZSEFRVT5aGNOShAHlwQQGL/Von2a5MvcEM5uPgL1NUFcT52INAmhlb
	 gYcV35QSqtbArBByzpnYSS+cNfy2HqreomKgo9y+zWPyNccEbNCCaIjfKIEWU4eDWx9sF
	 gyb//qesCW1BgiAL1YmuyDrbBS4Kq26r6WR/+oy6OevfpkRbhHui7RZpehBwkVB4kBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dpOOY9dY;
	arc=none smtp.remote-ip=192.198.163.13
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E85A606A31A;
	Fri, 11 Dec 2026 21:34:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E85A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dpOOY9dY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797024896; x=1828560896;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=SRs/hieSIUx/iHXVgfFOqMazaueU0LoLbomzd3fK47I=;
  b=dpOOY9dYraWKe4kq60ZCgae70HXB9FAQ3TQD0YOcqkvjnDPqw0Foi39M
   ihO1dGNXCDYAoAPN/HR+EjHT2p/QTIACucTJRku498AFn3jNtBaUO+QD0
   8ESTs/CcQ7MbEAL7MEefzm+2Vd/LQvl6XTX+vVuD9bnL1lfm1Y4KE1cpX
   WLdZqHvWwnv/CXkSc2vJGofCzafIbvXlsaGwvyzZ4pfAznOWUWVpahUMH
   r7Ws7cq37TDIcp/zMSbTMOZkgcVRJwvwSHKMYQndQERWOrr/KU5/+AgvD
   l8k74x/f4OEPKhNNcZ/08VMwS+OQgY1L/FTnkktwKDwEupVsXAig0gWOs
   w==;
X-CSE-ConnectionGUID: rkpKyGYXSkG36VjLIOhduQ==
X-CSE-MsgGUID: WRDnxPXERXmEGrU9fsy/RQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="6034018"
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="6034018"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 13:34:55 -0800
X-CSE-ConnectionGUID: ZVh82L4aTju1abEeUGaauQ==
X-CSE-MsgGUID: KyO5BJcKTPq3rDXF+xo1Qg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="15933348"
Received: from abityuts-desk1.ger.corp.intel.com (HELO localhost) ([10.245.244.222])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 13:34:53 -0800
Date: Fri, 11 Dec 2026 23:34:50 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Ayush Kumar <ayushkumar2.0ds@gmail.com>
Cc: jic23@kernel.org, dlechner@baylibre.com, nuno.sa@analog.com,
	andy@kernel.org, linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] iio: adc: ti-ads1100: fix unbalanced regulator disable
 at unbind
Message-ID: <axxsep5o05LiSv3S@ashevche-desk.local>
References: <20261211202724.72070-1-ayushkumar2.0ds@gmail.com>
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
In-Reply-To: <20261211202724.72070-1-ayushkumar2.0ds@gmail.com>

Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Sat, Dec 12, 2026 at 01:57:24AM +0530, Ayush Kumar wrote:
> Runtime suspend disables vdd. When the device is unbound after it has
> autosuspended, the action of devm_pm_runtime_enable() only disables
> runtime PM, so the actions registered before it run with the chip
> powered down: ads1100_disable_continuous() writes its configuration
> register, and ads1100_reg_disable() disables vdd a second time:
> 
>   unbalanced disables for regulator-dummy
>   WARNING: CPU: 0 PID: 254544 at drivers/regulator/core.c:3027 _regulator_disable+0x164/0x2a8
> 
> Resume the device before disabling runtime PM at unbind, so that the
> chip is powered for the actions that follow and vdd is disabled once.

> Found by binding the driver to a simulated chip, letting it autosuspend
> and unbinding it.
> 
> Tested on Linux 6.8 with the driver bound to a simulated chip, with and
> without the fix; not tested on hardware.
> 
> The patch was written with the help of an AI coding assistant (Claude),
> which also found the bug with a test harness that runs the driver's
> own source against simulated chips.

Same issue with the commit message.

...

>  	pm_runtime_set_autosuspend_delay(dev, ADS1100_SLEEP_DELAY_MS);
>  	pm_runtime_use_autosuspend(dev);

>  	pm_runtime_set_active(dev);
> -	ret = devm_pm_runtime_enable(dev);

Hmm... First of all, why wasn't this a devm_pm_runtime_set_active_enabled() call?

> +	pm_runtime_enable(dev);
> +	ret = devm_add_action_or_reset(dev, ads1100_pm_disable, dev);
>  	if (ret)
>  		return dev_err_probe(dev, ret, "Failed to enable pm_runtime\n");

Okay, but why can't we simply check in ads1100_reg_disable() that we already
suspended and ignore that?

Second point is to move setup after PM runtime establishment and wrap it in
runtime PM get/put calls. Something like

	...setup PM runtime...

	pm_runtime_get_sync();
	// ...setup the chip with power on...
	ret = setup(); // which includes all devm magic
	pm_runtime_put_autosuspend();
	if (ret)
		return ret;

-- 
With Best Regards,
Andy Shevchenko


