Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796660488;
	b=GoVlGlNLkUy+1Swm1YCD0o8+kMd4vx4xbanK4F+hQZtP0QjggTsZH6SgNpM6+fjZcB6r
	 246vu9pfKCJEH9SlgyT8IwSWpAOehu+EWRUBWbo01Y40Zj3frWPMvTwzimG+sVHHDOzE5
	 4IgfwaCIApZpQoS8YRaHLsZaFA3fY1ua0tfqgjGFGoZFin8NrGMBj0fYDZrSuXiaU9x0O
	 i6QPxa8J6lr5ke0kWBbnHcaiGrgO+uyOwYy4QUhGDgGBqy/Zm1H3xQFIJkKrL0fJqPVgo
	 kRVmzcWGswihmu7+0tpIthUtDlWCf+Nue6owkMYlHSLC87AZKYuADtCgpVWSK9drxPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796660488;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=8uUg0oK4IuvuyUCAEsCFdOawQHXtJBQBjNNfMJk1tL8=;
	b=J/lF+KaFWrBxx9IRo77BCSE5xpTC1CiasxK7w5TCHBm4AwEyzXXGPTj0bWU6SxJBRPLs
	 h41W5m3xhcrbN/BGdgNncaQnjQbsjkEcLqfo+YtPIXXy2wDwxQBqPUcGoIk9A9iqnoS7M
	 64/Er2URcH0lGcBO0TeXFl+/mdxnH7lrJFf+dKHMp5jG4XtHoDLSLygoR32Raun1pKkOS
	 sYz+ZZiReqDSImGrrwOGpMdHW9uDAUt9+62LJdNkQQxUwGIZpXL4Bj2FJ1oJK8qOHP+4a
	 voWix5Mnx2OV3Ov4eQcEOEsB7bvFUpGSjYc1V/S/BEqmD4ZrXp11GcAVz3dN0YzyFTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nHqHd3bP;
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18D4A606A31D;
	Mon,  7 Dec 2026 16:21:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18D4A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nHqHd3bP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796660489; x=1828196489;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=8uUg0oK4IuvuyUCAEsCFdOawQHXtJBQBjNNfMJk1tL8=;
  b=nHqHd3bPawdtahzSmiNQfkpQVjXFwQrC3sEOnSt31ssZFThXn/nk+o9+
   NLi08ZgbBj5J3+ETHGv3qx8SpynbYGbCqXxzjCi8qW6gpXUZaR8rhf1Ss
   Gw8SE1kQaKuirhBOpJuabsRlEUCuAemUhW1d/IwPMpPVra7K5v88T3Ca8
   nkogWqYByY+K0snL8pY2e7RW7MMvsBYgXzOsSqBjs83fQUZ8M1DZtYub/
   Md8ciyalWUwcBvgNVItYYQemmmwGwD36g/UOdjH/j3dN3xxTnGjIFbE70
   eV9HCeeQhwaSQ+7m1thJKYxutlnP2J/LLChLRq8rp5GvWnSW+/vYJxNi4
   g==;
X-CSE-ConnectionGUID: cA4I5ETBTnulPth2kIns/g==
X-CSE-MsgGUID: Dh8ut+x9Tp6Bsekn3k67/w==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5682610"
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="5682610"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 08:21:28 -0800
X-CSE-ConnectionGUID: tPF+ZdXJQS2PRsFiU4UQog==
X-CSE-MsgGUID: 2r2M+N/qShOeNI+IYi2ZaA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="16490232"
Received: from carterle-desk.ger.corp.intel.com (HELO localhost) ([10.245.245.251])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 08:21:26 -0800
Date: Mon, 7 Dec 2026 18:21:23 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Yu-Ti Kuo <yuti@eastwillow.dev>
Cc: Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>, linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Stefan =?iso-8859-1?Q?Br=FCns?= <stefan.bruens@rwth-aachen.de>,
	Arnav Kapoor <kapoorarnav43@gmail.com>
Subject: Re: [PATCH v2 1/2] iio: adc: ina2xx: Fix 32-bit overflow in delay
Message-ID: <axbdA8NNgGLNQfVZ@ashevche-desk.local>
References: <20261207141441.7488-1-yuti@eastwillow.dev>
 <20261207141441.7488-2-yuti@eastwillow.dev>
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
In-Reply-To: <20261207141441.7488-2-yuti@eastwillow.dev>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Mon, Dec 07, 2026 at 10:14:40PM +0800, Yu-Ti Kuo wrote:
> In ina2xx_capture_thread(), 1000 * sampling_us can overflow a 32-bit
> signed int, e.g. on INA226 with 1100 us shunt and 1100 us bus
> conversion times at 1024x averaging (sampling_us = 2,252,800).
> 
> Passing the overflowed result to timespec64_add_ns() sign-extends it
> to u64, stalling usleep_range() and hanging kthread_stop().

...

>  		do {
> -			timespec64_add_ns(&next, 1000 * sampling_us);
> +			timespec64_add_ns(&next,
> +					  (u64)sampling_us * NSEC_PER_USEC);

It's fine to have this on a single line (83 characters).

			timespec64_add_ns(&next, (u64)sampling_us * NSEC_PER_USEC);

>  			delta = timespec64_sub(next, now);
>  			delay_us = div_s64(timespec64_to_ns(&delta), 1000);

You also wanted to have the same multiplier here for the sake of consistency.

>  		} while (delay_us <= 0);

-- 
With Best Regards,
Andy Shevchenko


