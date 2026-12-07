Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796646016;
	b=QBkDYJpn13Yh7rcz7GWqjPN8GgKg4UgaiheuGasyCkiD8XvZreANiRbV76dmNQAmf/Zk
	 PD9hD/6EZ4SnmskXaSyBL5NOJ9/hlYYt2vXkyiSz1jiAmKu2IvFBZMWcDDVnWAhNcBYoy
	 bgf0nprv9ZFAF9IB4N3T8zqnJ9ED4wXy8A63AGkSUizkxAcDVcUGBAUdb0socn9Vt5wff
	 qDvAwnooEe24vkGLasA6V0DcqZJ5d6Whese+8BoAeR4310u09zcSZ5TL+9aV8ob4EjU8W
	 9pofehOiVK1vCb3i+WEkFKJ+M6WMTpAfrlqtc0BxxtNb7Mmn8eQ+6ljU4xNzm8EGBFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796646016;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=MiHEVYJZbAtLLMOQ7Di2gOEzHKgMEcIw4JUt/q4VVi8=;
	b=qVStboOU4PJbzpR+CnYphskO+FyidgavYJ3wPY8Y24CYVY0zr+x/aH3HTczX73SZ5ZEI
	 JnNXUYg6rw2PrbuEfcYqR45TZ/rIS4sij4YsZxy3ZO9u5L4WUoOr0A9IBeUiFM63q2KSs
	 78AVVykCyOlLRY1PMTZizkd6NuH87EQXdLPDUh85s+K2rDpQNA3sxfl9cRLSa4lE0vM46
	 5Y9eqRGzYO8J0hB51P/KL64afl+V74k0sazAg+zllQgyZOx2lsyf9D6lSd9hWp/lKDMJF
	 F3TfLizhiEFnSM1bzh9ikNLp4JQNdPV7xi9QJBuiJyMS2TEgS1o6bW9s0lPBazmeiQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dF1iz0sK;
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9299606A31D
	for <linux-iio@vger.kernel.org>; Mon,  7 Dec 2026 12:20:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9299606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dF1iz0sK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796646016; x=1828182016;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=MiHEVYJZbAtLLMOQ7Di2gOEzHKgMEcIw4JUt/q4VVi8=;
  b=dF1iz0sKJzvKEe5n3WDw4y/N29WZ4WaqQz3FMMqDkLR4gujpMzKx3r89
   CHEkq3+g2aqtSVMuFAV8J9TW5irlhMEhrww/iJVQTL57O+KfZ6gS6RYZw
   MgR784nBMqXNHP4BAfjLDim/cVNgnNi3SfnxSw/mkxdhQuLNZ0KtcvEPJ
   98DDh+OFnqK9/mJuEVUMxiqeku2VkAH4C2EKr/x8TidmTWozf8+Ovz2Ln
   QKM9kZYr9wF1i000G8qQADm0/SrSmVEzX+FYKR+vHySrazhQBsg29InJR
   CnnLOSjiwp/js5e3Hqhu0RpiXX4NmbBVNueKt24iOARfqJVacNimb03D5
   A==;
X-CSE-ConnectionGUID: XpKVeg8eTSiy93NJxWUrlQ==
X-CSE-MsgGUID: +nnHvC8uQ9GioiFPsKQJcw==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5574555"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5574555"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 04:20:16 -0800
X-CSE-ConnectionGUID: 6McJ2sRbQRaoMJRZS+XjbQ==
X-CSE-MsgGUID: 9LoEy8YSS+yjSSuKN8xKnw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="14934530"
Received: from carterle-desk.ger.corp.intel.com (HELO localhost) ([10.245.245.251])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 04:20:12 -0800
Date: Mon, 7 Dec 2026 14:20:10 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Punnay Sharma <punnaysharma805@gmail.com>
Cc: Jonathan Cameron <jic23@kernel.org>,
	Michael Hennerich <Michael.Hennerich@analog.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	David Lechner <dlechner@baylibre.com>,
	Andy Shevchenko <andy@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-iio@vger.kernel.org, linux-staging@lists.linux.dev,
	linux@analog.com, Marcelo Schmitt <marcelo.schmitt1@gmail.com>
Subject: Re: [PATCH v2 4/7] staging: iio: impedance-analyzer: ad5933: group
 cached settings in a struct
Message-ID: <axakeiUF1dsGhlor@ashevche-desk.local>
References: <20261205072727.72026-1-punnaysharma805@gmail.com>
 <20261205072727.72026-5-punnaysharma805@gmail.com>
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
In-Reply-To: <20261205072727.72026-5-punnaysharma805@gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Sat, Dec 05, 2026 at 12:57:24PM +0530, Punnay Sharma wrote:
> ad5933_store() changes ctrl_hb, settling_cycles and freq_points before
> it writes the new value to the chip. To undo that when the write
> fails, the next patch has to save all three and put them back.
> 
> Move them into a new struct ad5933_settings, so that is one struct
> copy. No functional change.

...

> +struct ad5933_settings {
> +	unsigned char			ctrl_hb;
> +	unsigned short			settling_cycles;
> +	unsigned short			freq_points;
> +};

Have you checked with `pahole`? I would expect the ctrl_hb to go last, but this
layout might be also okay.

...

>  struct ad5933_state {
>  	struct i2c_client		*client;
>  	struct clk			*mclk;
>  	struct delayed_work		work;
>  	struct mutex			lock; /* Protect sensor state */
>  	unsigned long			mclk_hz;
> -	unsigned char			ctrl_hb;
> +	struct ad5933_settings		settings;
>  	unsigned char			ctrl_lb;

This one might make sense also to move to the above struct.
With that my above comment wouldn't be needed or followed.

>  	unsigned int			range_avail[4];
>  	unsigned short			vref_mv;
> -	unsigned short			settling_cycles;
> -	unsigned short			freq_points;
>  	unsigned int			freq_start;

-- 
With Best Regards,
Andy Shevchenko


