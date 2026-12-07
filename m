Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796658088;
	b=EQq205z9lxr0j4GoG2Ev3Lnc5iIfj0yqYP44hxij8JLEWbppFpiw7cosKj9Hg6A4InsP
	 etY4dMwBzhVjNLjAtJ0mWMlNjSGdLBOYpT9Gz7REQ5ub9tYot1wRiM9dH3ovfbx8zA0jc
	 uTbfGhEJsPaf3DVdf9ofDFEv0mi1uOVV8QgclDq7ojtBig6DcZIE3m8s8xvNR4hT6vlz9
	 ydxXC43GnDCufbQhT8qIvYXtyhIO2zAuJxBqj1mk4xRAnD0D/5ONVt377Gi0MTwSPYG8z
	 yxzGss0JJO2OEWnhA0d8itaVHDSRDyjanvZYNrUMAEYBDJkNzTlR5qzviLVQ3dtYWUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796658088;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=Ydl2LSp46yZLRNhUQa3kP3qELFITrbU5bVxoHq+Xlz8=;
	b=PK7wBzN9hM44Q8FFt8Ghqj5l8udo4/oH9GQjQwtXJt+o5UxUZLgxfLuzr+jJMWJe48rO
	 dU+Qkv0KO7MW+r49psq0qiajiXE9b6XaYGnM26+OY8u/vgU8UP9VoymXpI69XG3FyL2CK
	 q9jUN2CtahDdnRx0+/ov32RDcGgVFnbCGC16oXr0m2thCG7ZqNFpLh0X7zWELS4g1jFxL
	 qh5EScDo3I1QqOTIudMbQnmuoRTBUUS2DID1O3CxXr/8YMAzm5PLIaJRg4MbAOoltDT7s
	 wZtlPiAQxnRNwRPlxeooNm7UDxxNAbIGVtxO6R8R5jmzp5HgFS936GPhGo3JC12ikOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UcQeK15S;
	arc=none smtp.remote-ip=192.198.163.13
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56F27606A31D
	for <linux-iio@vger.kernel.org>; Mon,  7 Dec 2026 15:41:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56F27606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UcQeK15S
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796658089; x=1828194089;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=Ydl2LSp46yZLRNhUQa3kP3qELFITrbU5bVxoHq+Xlz8=;
  b=UcQeK15S76tWnTgRiaIvM6vR+Nj9V2g4rB95LVq2BW3JZt9Yc4m+zDMf
   kziu+oSsYbn0AyqlUnPOQOaZ/kuEPPOGTjNVrN6wSgltsmglhlun4QZDO
   HmpoRDgAvNWkeLz6paSSzx/OjCcODACmcTxDJooeJl/I+JXFJA15x7seI
   bhgSinotBfNK7g7A/iYeQvm1BavP/WR6e90KQ3bKD6ZwsfIVB1DhYff8A
   +7mnjkW6hHpGBuxToQUlykGjFDCaZMO3Tb82KbobDGDSLFkHRs7kwkL1R
   W91Usans+NZ3y3awfH6+ZPY7HErK8zFHIxN/W8sI/rYyOKXJXaTviKh0k
   Q==;
X-CSE-ConnectionGUID: +sgG3FPHTy+JkRW5jDphQg==
X-CSE-MsgGUID: XzFB6vHWT7mwIdrk5D1ehw==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5551544"
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="5551544"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 07:41:09 -0800
X-CSE-ConnectionGUID: LMLcEhFGQkqsvgYngR3JYQ==
X-CSE-MsgGUID: M8hXh/iJQfesaxeF7+flOw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="14741327"
Received: from carterle-desk.ger.corp.intel.com (HELO localhost) ([10.245.245.251])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 07:41:07 -0800
Date: Mon, 7 Dec 2026 17:41:04 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Jochen Henneberg <jh@henneberg-systemdesign.com>
Cc: Arnav Kapoor <kapoorarnav43@gmail.com>,
	Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Maoyi Xie <maoyixie.tju@gmail.com>,
	Andrea Merello <andrea.merello@iit.it>, linux-iio@vger.kernel.org
Subject: Re: [PATCH v3] iio: imu: bno055: Fix reset pin operation
Message-ID: <axbTkNlLv729mtIc@ashevche-desk.local>
References: <20261207065522.3946-1-jh@henneberg-systemdesign.com>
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
In-Reply-To: <20261207065522.3946-1-jh@henneberg-systemdesign.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Mon, Dec 07, 2026 at 07:55:21AM +0100, Jochen Henneberg wrote:
> The reset input is low-active and this is how the dt bindings example
> configures it. However, the driver code treats it as high-active
> because the gpio functions set the logical state not the physical
> state.
> 
> Instead of using the gpio the driver now probes for a reset controller
> which allows using shared resets. The driver also probes for a reset
> gpio if CONFIG_RESET_GPIO is enabled.
> 
> Be aware that old devicetree workarounds using active-high
> configuration for the reset gpio will not work anymore.

...

> +	if (priv->reset) {
> +		reset_control_assert(priv->reset);
>  		usleep_range(5000, 10000);
> -		gpiod_set_value_cansleep(priv->reset_gpio, 1);
> +		reset_control_deassert(priv->reset);

With reset APIs in place do we still need those delays?

-- 
With Best Regards,
Andy Shevchenko


