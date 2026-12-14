Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797273578;
	b=mBFDCGJ5+YvG2MQNoBRgGUxNI2CSbuIEx3kzw2MJ7SiVFnMXbr0sA315SDb6lJeiXfBW
	 +1sL2zZEL/fnGB127NVNXD/GTG0bauJwIlF1aTxI98GmRPl17XqyO8WA5yWh4P59lLNvY
	 MRRyoLSMNJRo+RjOu1X8Eu93tbTS3ufqcgjhQi8olHW1+e/27FhThms1hVc2sXodNs6JG
	 TM/hWu2Cil3PrOh59YlqC1IjbzrmJdNxQD5w5CvsAT9smVYJ79VxO1D9I9JXHRQMOBzem
	 +t7Jda6RH1ihtWWjucJMDmUtCrBNqsPejlqDjzLqKqHXDGcurPOvKfEGOwz8yOQVOig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797273578;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=TXY6M4g4LvHkcekIgiEBgpwZep+jiL75rQjM+0JjYJc=;
	b=Hi3+28/0NbVIXXF/pMsBqbmdloa3715teFZA3iRxKvs+GnwmdSNmm7g1XJOnRBRy9bLW
	 BpNtyXuRjIzpvN59a9eGvFKeJnsrb7uVwpPawLGTaQuRDl+C4jlhDHU+fnkS/a/nmsa/t
	 J2U38w3HQ1sSzCObrAn+FbakWVy3c+RZCzNjvP4wHDas1mKbspzOimpCm/vbC3iWUowlK
	 gDS25ojDnklZCj574KlJO/4UUVp/z2NqSCTEbpjE5xnkg0eMrL6vu2F/4905UaeBCH9cZ
	 1BxvKQgELPhPC8OXGb1DaVljetF6mUg5Y+3QS8a+VWt175FA8EOb4HJg1Syi23wIuIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZmVCJpOP;
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E790D606A31D
	for <linux-iio@vger.kernel.org>; Mon, 14 Dec 2026 18:39:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E790D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZmVCJpOP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797273578; x=1828809578;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=TXY6M4g4LvHkcekIgiEBgpwZep+jiL75rQjM+0JjYJc=;
  b=ZmVCJpOP+/1VzWALwffgPIicsJFz+r9lVERjACBPKwurPSfGNU85KN3d
   +JlMk8kKfYelTrcKhbXGmNakrHc3mrwzZuvjOFfpw/uJTs+BBVshqzzUZ
   uj9b0SqmpUivTin8bTK/kVene8EAstaJlotz8crlxDFCZ4AtsuC8BvD00
   eMyv9XxdTNYkGHWa2MTTAqw1dvIuCc7QOeIHZi6vnp7GqvtERsbY2NB+u
   dAK7ateomM4papzGdag2De9m+SdxAxvuN1ox2YKZ7UCEB/K5BxsStJ9nq
   yYhu4sw/d9/7giTSNzRLQhaox5JSgbQ5p3AtoZ2dXROHwfrJvywE5ql4v
   g==;
X-CSE-ConnectionGUID: VPAVdmTLSXGEVYS1ZLtRtw==
X-CSE-MsgGUID: QHDojsDhQOiIV//BFM3Ciw==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6329661"
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="6329661"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 10:39:37 -0800
X-CSE-ConnectionGUID: auwEjnWTRjmh9RusO+lmZg==
X-CSE-MsgGUID: gPn3jyKyQHORsy6C5uZ2jA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="17179585"
Received: from conormcd-mobl2.ger.corp.intel.com (HELO localhost) ([10.245.245.206])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 10:39:35 -0800
Date: Mon, 14 Dec 2026 20:39:32 +0200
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
Subject: Re: [PATCH v4 7/8] staging: iio: impedance-analyzer: ad5933: use x2
 for 1023 settling cycles
Message-ID: <ayA35ClxKHON8i82@ashevche-desk.local>
References: <20261214145256.196744-1-punnaysharma805@gmail.com>
 <20261214145256.196744-8-punnaysharma805@gmail.com>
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
In-Reply-To: <20261214145256.196744-8-punnaysharma805@gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Mon, Dec 14, 2026 at 08:22:55PM +0530, Punnay Sharma wrote:
> For 1023 settling cycles, the driver picks the x4 multiplier with a
> count of 255, so the chip runs 1020 cycles. With x2 and a count of 511
> it would run 1022, the most the chip can do without going over 1023.
> Every other value is already rounded that way.
> 
> Use x4 only above 1023.

...

>  		val = clamp(val, 0, 0x7FC);

What about this? Shouldn't this be also modified for the consistency to a
higher value, id est 2047?

>  		/* 2x, 4x handling, see datasheet */
> -		if (val > 1022) {
> +		if (val > 1023) {
>  			cycles = round_down(val, 4);
>  			val = (val >> 2) | (3 << 9);
>  		} else if (val > 511) {

-- 
With Best Regards,
Andy Shevchenko


