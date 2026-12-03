Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796307655;
	b=wZXsCnu1iAIrgMH5zoOrYeKPALC0gXmAaLP27SYfG8ltszfDGvnhcksRUp3xUpM2zsYY
	 gQy2bozXcUnxqGSAWPvkjzuklxovylj8DlzGNo5gAlsJFwAsEvIXuCNDZk+nZUkzMwCGi
	 rTApEu6Cjpz/eqPbmmG3P/Mux8bLupbw6vzToZbTiLCl/OTml0Rffzpe4tuyqzVwB15Ll
	 E2adzeu7HvL1o17UyoQ7agupL74i7gxmC+GwyhWypKG2AatznPAiatUmY/Mwj8NbLtOEJ
	 ru7bAx/JaHiomijdu4Re322k0rLOJDAMWZeMvqUF+Rg2Cc4E9y5M0bjpKekS2ZPappg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796307655;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=twsWqzON3/VoSt0zwfKajebvMRurjwpNqF4CqzxpHrM=;
	b=SvExSKCnAhLw+ug2xTMjGLQEStGpN8rf+UtdaN+j03dLgxmthAUxBtJZ0xbCk+1AxN5n
	 vohnEHjwVna75o8+oJB4MgTBhrMRTpB49mryxV1XrH1u9hxRPgF4dhABHH30hufm6T+Fk
	 31qEZORveoDEs6Q/GQXKbRr4qD105WBmnYDLdX6tjjddX+VK5WoN9En7UsKMvwxBjrQo8
	 Rs6apRg56N6TQ6WhqNjK1uYb/F7IngcuRBoG6EmA/P18fogtWwOOdXMH0ExVZSvTERsDi
	 UkzxkmN7nEll7fnxZXg5abbylHGDaGLtQpj6h77aHWCHXgX0nyD5J7LTBYmTeJM3mKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KQr2DMOn;
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4773C606A322;
	Thu,  3 Dec 2026 14:20:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4773C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KQr2DMOn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796307655; x=1827843655;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=twsWqzON3/VoSt0zwfKajebvMRurjwpNqF4CqzxpHrM=;
  b=KQr2DMOnTmR9TdsYoCbNW58lQkz+PZUGbdtCPs9q54r+87txistGY2Yi
   ZJvogJj3og+QG7lrkgusdjCjCvq/+ZcdmKU50TTM47Ry/FDeLKBuLP3Po
   SHEIzJ3lyHWbUX9KsS2TJIvGEdM/tmOLGVxu/8tehZAwFXoYbFN+mMY0A
   CMNdz6znFRX9TkGUm6Hi71QxYuemiJa8x6+/BaR6jpIxb0uiW4jZHJgiW
   3Rq4tGqWMlSbAFXoODwjXyIzPVcxlW/8NVrlGZDUS6e5/UHqLne5aqrCA
   T0sLrXiWok7VRgfADJWubhcq+0TKVmyHP4No1hCHokId0wU8VnaUnzW52
   w==;
X-CSE-ConnectionGUID: 8iyGmwGsSripUYv1izZGog==
X-CSE-MsgGUID: jZItWBl3S5WieI7uTL3Rjw==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5280303"
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="5280303"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 06:20:55 -0800
X-CSE-ConnectionGUID: Zv/JS1BDSq+sRZNKFMRIog==
X-CSE-MsgGUID: JhES8BG6S82ToADs9+lZnw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="14209620"
Received: from inaky-mobl1.amr.corp.intel.com (HELO localhost) ([10.245.244.115])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 06:20:53 -0800
Date: Thu, 3 Dec 2026 16:20:50 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Rickard Andersson <rickard.andersson@axis.com>
Cc: hvilleneuve@dimonoff.com, jic23@kernel.org, dlechner@baylibre.com,
	nuno.sa@analog.com, andy@kernel.org, linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org, kernel@axis.com
Subject: Re: [PATCH 1/3] iio: adc: ti-ads7924: Allow sleepable GPIO for reset
Message-ID: <axF6wpwFbyRazQzf@ashevche-desk.local>
References: <20261203133922.4047959-1-rickard.andersson@axis.com>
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
In-Reply-To: <20261203133922.4047959-1-rickard.andersson@axis.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Thu, Dec 03, 2026 at 02:39:20PM +0100, Rickard Andersson wrote:
> 
> The reset GPIO may be provided by a controller that can sleep, such
> as an I2C GPIO expander. On some systems this triggers a
> WARN_ON(can_sleep) stacktrace in gpiolib.
> 
> Use gpiod_set_value_cansleep instead. ads7924_reset is only called
> from probe function, so sleeping is allowed.

Can we switch to use reset-gpio driver and hence reset APIs here?
It would be a better fix in my opinion.

-- 
With Best Regards,
Andy Shevchenko


