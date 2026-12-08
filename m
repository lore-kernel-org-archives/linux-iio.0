Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796731812;
	b=m3kn5GkFs2+28FK2LLmPS2vmr7QXtu7kV7VhuiiMZ7JC61bopy7jaw8cGsctFUeM/Akv
	 UOXMgqNsqxBY5BqsFp1AU1OW/VeMOOh9WM5d8/XPN1K4L/fd0moY2Ug0PCRy7/gVLODE9
	 W4jNH/lUi5bN+As8c9VVHjTb4t1iy5O75FE9khtqe41hX1dPepOr5uYiU/4GCgbPoKs4t
	 N+zDVTKhRJWHyA2D6/L9AHvQP7El4PXNOl9M4X93yxrdG/aheO8PQHAKKVuBtECeTVSBt
	 GV+O5O6F0hSbBApnEcyp++buS65lzkPsOzaIBFOVGOP4Jv4D8i9YHBbiYVNtZls9Edg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796731812;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=frwNabUCktfGQB7qo0CTCLloI0K7ygkvBiMnODS9lFU=;
	b=YZq7OXTR+bdexcNcoKzAV8pDEr6NFKzPv8q8AwkJ0r312pkdTJKTH4mCsVMJdpnO25up
	 jPMjHms56grPKH3FZDZZWy/XwdGJA6URdML/aJ8Uw1qmWJAC06S7DANazkXUKXTgDY46F
	 Ux/K0d+HF2xp99CfLcMtiD36gYatETN24s2JJ+n99wSYozQ9Yy94/8f/G0rFg7+bOt+Ac
	 EY7fXl6NGailLMpNZjXULXfwVH9LPJ/GCAFvMmMPLiNf5jqPE/9Nw9LQieD0PhB8STrcL
	 EM71pBgwsRykJ+eHlb8xzNd1m7gbSUOgWE3mcyEg8nuA4IhY9IaYh7CqO+Qy05g0xxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GoBtcAjZ;
	arc=none smtp.remote-ip=198.175.65.13
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 791E0606A31D;
	Tue,  8 Dec 2026 12:10:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 791E0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GoBtcAjZ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796731811; x=1828267811;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=frwNabUCktfGQB7qo0CTCLloI0K7ygkvBiMnODS9lFU=;
  b=GoBtcAjZ8ekcPRwCoJJNZ7RjR1csqc+IE8JBVMaNjnl0QaKY8x84/zyw
   dOYzOF/GLEjFYwW3slrJWJmBC5P2TZR2t3OFvrClzRJrZwAnRq0vT0A0r
   bGf5UVnarPBJandB3BvSO8PXuIHs0eBNXrVdhM0BW1lvrvCJ/VceFLkSl
   zYrvUoCZqtBJY7PkcAaTYX0H1fsW860JDoWmI6HI0Dujo1LUYvkEhQ/e/
   I6gumc7dpASiQ1uM74LnM9LK+0u6sagn41fZcB6ANgiJebhWhueftyWcW
   BmQFlwUm8gMmMCzh12KGVGNOI+oKOrNwtSXrIo7H8ZzJtD8JQSHrv6TKO
   A==;
X-CSE-ConnectionGUID: PioEW882TUqytHA82s43qw==
X-CSE-MsgGUID: jakebwu4QmaFcgOznpzE8Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5583338"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5583338"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 04:10:10 -0800
X-CSE-ConnectionGUID: 9A5RBXWBTfCvWJCxL9sifg==
X-CSE-MsgGUID: 0RfojCh2SrWR6Mh15DYHjQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="14973574"
Received: from ettammin-mobl2.ger.corp.intel.com (HELO localhost) ([10.245.244.199])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 04:10:08 -0800
Date: Tue, 8 Dec 2026 14:10:05 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Shirong Zhao <shxzhaosr@163.com>
Cc: Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Michael Hennerich <Michael.Hennerich@analog.com>,
	Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Andy Shevchenko <andy@kernel.org>, linux-iio@vger.kernel.org,
	stable@vger.kernel.org, Arnav Kapoor <kapoorarnav43@gmail.com>
Subject: Re: [PATCH v5] iio: adc: ad7779: reject sampling frequencies below 1
 kHz
Message-ID: <axfznQyqu5hz6Xq8@ashevche-desk.local>
References: <20261208101732.18-1-shxzhaosr@163.com>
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
In-Reply-To: <20261208101732.18-1-shxzhaosr@163.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Tue, Dec 08, 2026 at 06:17:31PM +0800, Shirong Zhao wrote:
> ad7779_set_sampling_frequency() computes freq_khz = sampling_freq /
> HZ_PER_KHZ and then divides AD7779_HIGHPOWER_DIV by freq_khz.  Only the
> upper bound is validated, so writing a sampling_frequency between 0 and
> 999 to the attribute makes freq_khz 0 and the following divisions raise a
> divide error in the kernel:
> 
>   dec  = div / freq_khz;
>   frac = div % freq_khz;
> 
> iio_write_channel_info() passes the parsed integer straight to
> write_raw(), so writing the attribute can trigger this.  The driver
> computes the divisor in whole kHz, so a frequency below 1 kHz is out of
> range.
> 
> Fold the new lower bound into the existing upper-bound check and report
> both with -ERANGE.

...

>  	if (st->filter_enabled == AD7779_SINC5 &&
>  	    sampling_freq > AD7779_SINC5_MAXFREQ)
>  		return -EINVAL;

Yeah, the above limits are conditional, I should have looked at the full
context first.

> -	if (sampling_freq > AD7779_SPIMODE_MAX_SAMP_FREQ)
> -		return -EINVAL;
> +	/*
> +	 * freq_khz below is a divisor, so the frequency has to be at least
> +	 * 1 kHz to produce a non-zero divisor.
> +	 */
> +	if (sampling_freq < (1 * HZ_PER_KHZ) ||
> +	    sampling_freq > AD7779_SPIMODE_MAX_SAMP_FREQ)
> +		return -ERANGE;

So, looking at the above now I have no clue why we have SPIMODE check
unconditional. Otherwise the first two checks for SINC3 and SINC5 are
completely redundant. Can you check with the datasheet to understand
what's going on here?

-- 
With Best Regards,
Andy Shevchenko


