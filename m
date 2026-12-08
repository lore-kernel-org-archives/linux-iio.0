Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796719803;
	b=T+FKRmgYUZFLwH2bi9x+w+FHUP+1E8Oe7onHTxXyxmoBegIZGwn5fX4M7fvMXkZCOulh
	 b55e+77U5RWq4/atMDxAja2i3Y3dy2LR5E2pXftInIpq6DQBoAw7PQsrQe7sfIQT9ovM+
	 WirkxGOA392mTMR4W73qT6gdwVuEEvTdZEGXAEod2151dFelXGXEPH2CnQTwVvvepwGMi
	 XZ83mbBuDEZY3juv1x2UoiQQ1ThHvcmxjwxvJ5J9l5WB8ZTNIQ1wi8H/XFQh/XkLQ1RNg
	 /a1vdSwklXqpCt5YoQrWsnSP+WZEWUyEGovCLRD/+HZfYvhwDlXyvLU84p9Gozt/O0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796719803;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=KkLzHWnen5xkmpzpVx4P46OTFzOeqzu4v7uZ/WgueoY=;
	b=tvnmrVFIIttqr2q0CBDAcR/SO22CDiPPS6P0nL1hVVQgYHbtKlqWwRqj+KdiFYkrhr2d
	 XFDsrFX7SbeYq5uuaoZGV9z8HrQq7mpWpmV9ZlcXFj7mHzM+CSUlLjMNx7+7tl3KoZkUa
	 awN0KP033opAoCY87kaDeeJdzTIQpXHeoAqJcqjhzFF+CerzLrDD97UY29qCDPFhsKgDB
	 ryRT7ogr2tXPWlJcD/feO9Y0eVHkZSypOUUz4zpS8ltZFFIYcLUdYQ204Llm/gG9/Apre
	 OwbaqK4vdbyjx4bkE1jCIGDuD3aKStp7XIRdxccAvS8aBhJNdw3qgz/nUKv9jGLqkWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MAhrYyRO;
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7917606A31D;
	Tue,  8 Dec 2026 08:50:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7917606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MAhrYyRO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796719803; x=1828255803;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=KkLzHWnen5xkmpzpVx4P46OTFzOeqzu4v7uZ/WgueoY=;
  b=MAhrYyROGmB4iD/zAft98h/SVKvr2uAEpVlMv/sKarKX9yxYgbbd9zNb
   5t52gytlk0UdgOgUchsYiE1fDAZUo1F4WobE+6UZL6ZwKs9fAmGsyfQ2Q
   6lNaBKcQgzFos/n7XKD5tdMF6XvpT02b2ty20n5E4XEo2b3bhovLPQJl8
   gL2NqNKtrqj6HsatKWOctl1h7bHNKfzF96chCFZRYvHo8hwwQ72JYhEpE
   GR8ETdh+/w/NMR0W3c9c+AmvIE+746a/2oYoA9NK4o6qsPSzIotvpIHhy
   tS/hD0uu5rudGSihwkOWqu5BQ6SZ3uPluKzFP44hCNcH3oYjomoKnp93i
   Q==;
X-CSE-ConnectionGUID: TfZXKjC1Q/6ICMPSrsTcTA==
X-CSE-MsgGUID: AyRsdIBtRq2hJ/giF7qXaw==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5557647"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5557647"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 00:50:02 -0800
X-CSE-ConnectionGUID: QmGKCFqWTYS/8DYiFstEMQ==
X-CSE-MsgGUID: t8dWYHyKRuGmcIhI3I77DQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="14785745"
Received: from klitkey1-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.244.95])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 00:49:59 -0800
Date: Tue, 8 Dec 2026 10:49:57 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Jakkapong Saksrisuwan <me@jakkapong.dev>
Cc: linux-iio@vger.kernel.org, jic23@kernel.org, andy@kernel.org,
	dlechner@baylibre.com, nuno.sa@analog.com, robh@kernel.org,
	krzk+dt@kernel.org, conor+dt@kernel.org, devicetree@vger.kernel.org
Subject: Re: [PATCH v2 2/3] iio: adc: mcp320x: List supported parts one per
 line in Kconfig
Message-ID: <axfEtSLUP2E0Hi23@ashevche-desk.local>
References: <20261208040902.66513-1-me@jakkapong.dev>
 <20261208040902.66513-3-me@jakkapong.dev>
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
In-Reply-To: <20261208040902.66513-3-me@jakkapong.dev>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Tue, Dec 08, 2026 at 11:09:01AM +0700, Jakkapong Saksrisuwan wrote:
> Turn the list of supported parts in help text into one part per line.
> No functional change.

...

>  	tristate "Microchip Technology MCP3x01/02/04/08 and MCP3550/1/3"
>  	depends on SPI
>  	help
> -	  Say yes here to build support for Microchip Technology's
> -	  MCP3001, MCP3002, MCP3004, MCP3008, MCP3201, MCP3202, MCP3204,
> -	  MCP3208, MCP3301, MCP3550, MCP3551 and MCP3553 analog to digital
> -	  converters.
> +	  Say yes here to build support for Microchip Technology's analog to
> +	  digital converters:
> +	  - MCP3001
> +	  - MCP3002
> +	  - MCP3004
> +	  - MCP3008
> +	  - MCP3201
> +	  - MCP3202
> +	  - MCP3204
> +	  - MCP3208
> +	  - MCP3301
> +	  - MCP3550
> +	  - MCP3551
> +	  - MCP3553

While this is scalable, it gives less info than it can. For instance, I would
describe them in a groups by a common parameter (say resolution) and maybe put
more details on what the differences are. Something like below (example only!):

	  - MCP3001, MCP3002, MCP3004, MCP3008 (1-, 2-, 4-, and 8-channel ...)
	  - MCP3201, MCP3202, MCP3204, MCP3208 (1-, 2-, 4-, and 8-channel ...)

or (another example, I haven't checked with datasheets!)

	  - MCP3001, MCP3201 (1-channel, ...)
	  - MCP3002, MCP3202 (2-channel, ...)
	  - MCP3004, MCP3204 (4-channel, ...)
	  - MCP3008, MCP3208 (8-channel, ...)

Find the best combinations.

TL;DR: Give users more useful information while trying to keep it scalable.

>  	  This driver can also be built as a module. If so, the module will be
>  	  called mcp320x.

-- 
With Best Regards,
Andy Shevchenko


