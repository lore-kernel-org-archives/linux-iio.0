Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796387928;
	b=G3ASy4QUmFNTkXIQIU1c5uNtk7ntybnxrKZ9OxpKL5SZSkcsOivnRW+JuMiQz2ixPjXw
	 InBeZmZSsM3f1qUkS1Fwj9HdoQU2XP4SERhPfOa3cGknn93Fk6Xl413XSsbXy1MMCga3R
	 16prO+AapD9q/uvk9oj1MocGHaOJ9FhjHIAyitoIvqxbF105otxpSbH8vnduR45h8ZZFz
	 8Zah5g/KTt9BTOd03bL7qvZN3qeqNl2EYQYSxM8Lez+AHC5TmSzF533U8ooIoiYAyadIs
	 sXn7N6eLxwiWM+6gojA4xVf9+g67aQ3eBAhypt4U0Noq0YKI98ZYjCLqTWCMZQpb4qQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796387928;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=hOfR4Faexaox9MiWrSOqyJGW59YZXYAkx+eYzrnL+og=;
	b=G0aOQ6jMg564XKDSpPbotvHoT0msdXNCwfDfFTJ6zZr0dIP147fIYRjjlPhPrigyJ111
	 gLr10wj174wD3m3ZES1JllaTZRl+m9gHa/XgiEaDNA7Pk7cAToRlzYkUC/4nRDEo+8JcY
	 RX7vEg4SdfqD/RDTPzsAuM1b+t81C08QsrlT408zq/gyyZNyqiVsYqp880IjmUgRzN/ng
	 V8mrZLhRxAsv4bH/g3QW87DzVSH/g2PTr32ph2sbKMD+ld1y7BzrsHQgcSsfoH12Kl46S
	 HUrqweK6RKBLQE0AHeomLTEH5NmWAHpveEL7BGk0yHXtFMemfxFnEdMOVtat+n/Ge0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=R4GEkjTz;
	arc=none smtp.remote-ip=192.198.163.12
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C4AC606A322;
	Fri,  4 Dec 2026 12:38:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C4AC606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=R4GEkjTz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796387927; x=1827923927;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=hOfR4Faexaox9MiWrSOqyJGW59YZXYAkx+eYzrnL+og=;
  b=R4GEkjTzAZsjLgtko1YY05K7kcdzUcOWXtpe2eL7F3qpcyvP8YBee6Y2
   oxPsV15+xNO+eppUjTAQpeakSXpf18M4CbUpumiow61KxoUh38r6uc45v
   4goxDbOuLQe8HOSkFO/TIe/lZyeATxvaIbKdLCwOoJOErmOZHTDWddqRO
   1t8mZh9euMgyKL+kMTDI8HN94LFjr77pmIvuAuaxphziKpeXwfSh+MLTj
   wkMvj/gbTSJQKBin4uhGIqNkZhTdtCOohvKOq/Z2ksdJFC+HhHrc4V7kE
   MylblNedB76+aTHNcQy3cRD3RHRa4Wb5itXuyF7pd2xZzxolEPRuf+yCm
   w==;
X-CSE-ConnectionGUID: RX9h06xmTk6DLLTpOCHfMQ==
X-CSE-MsgGUID: BEWuKr3RS16LWd7KubUOnQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5271010"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5271010"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 04:21:42 -0800
X-CSE-ConnectionGUID: bcKEbnMzQiqQp+NM43imTQ==
X-CSE-MsgGUID: Jtu6f8LsQvabRbJpqgeeBQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="15717106"
Received: from alekseim-mobl.ger.corp.intel.com (HELO localhost) ([10.245.245.10])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 04:21:39 -0800
Date: Fri, 4 Dec 2026 14:21:37 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Jakkapong Saksrisuwan <me@jakkapong.dev>
Cc: linux-iio@vger.kernel.org, jic23@kernel.org, andy@kernel.org,
	dlechner@baylibre.com, nuno.sa@analog.com, robh@kernel.org,
	krzk+dt@kernel.org, conor+dt@kernel.org, devicetree@vger.kernel.org
Subject: Re: [PATCH 2/2] iio: adc: mcp320x: Add support for MCP3302 and
 MCP3304
Message-ID: <axKwUeYAWOxVldNc@ashevche-desk.local>
References: <20261204110214.40106-1-me@jakkapong.dev>
 <20261204110214.40106-2-me@jakkapong.dev>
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
In-Reply-To: <20261204110214.40106-2-me@jakkapong.dev>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Fri, Dec 04, 2026 at 06:02:14PM +0700, Jakkapong Saksrisuwan wrote:
> The MCP3302 and MCP3304 are 13-bit output ADCs with pseudo-differential
> inputs. They share the command frame and channel layout of the MCP3204
> and MCP3208. The sign bit is not counted toward resolution, which is
> set to 12.

Did I miss the cover letter?
Always when there are 2+ patches in a series, provide a cover letter.

...

> --- a/drivers/iio/adc/Kconfig
> +++ b/drivers/iio/adc/Kconfig
> @@ -1210,8 +1210,8 @@ config MCP320X
>  	help
>  	  Say yes here to build support for Microchip Technology's
>  	  MCP3001, MCP3002, MCP3004, MCP3008, MCP3201, MCP3202, MCP3204,
> -	  MCP3208, MCP3301, MCP3550, MCP3551 and MCP3553 analog to digital
> -	  converters.
> +	  MCP3208, MCP3301, MCP3302, MCP3304, MCP3550, MCP3551 and MCP3553
> +	  analog to digital converters.

No. Study the mailing list archive for linux-iio@ to see how we recommend to
make this kind of list flexible and scalable.

>  	  This driver can also be built as a module. If so, the module will be
>  	  called mcp320x.

-- 
With Best Regards,
Andy Shevchenko


