Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911749;
	b=QGAmV+2gRBvm164mcDFcgvn+Ii5dr5YsWrE+7lUXL3UcbvTxjTiqpe+DQwrPdT5V8doT
	 2V93m331c6S/6LC6oOr0mFv540g9eP7b9o17tbh5xn+Jw5AsxTSvbt8w+zIMXqLkT8dlU
	 2rjjnRoZECc+C3sq212ihlUo2C5O5RtHwpJmxth+lFzse8bJj6UWsu2ZhjQZeK1ZfLQdp
	 zdFs9ap3GJqzwbRIfxV+WAopR/o3j9k+3SeIBp44Bmk/6BS59EDEZbnAeKmLbZgXA4Kh5
	 g06H7poVlMDgifGvHWSaG5BenIjgUZtUA4zJVhJOOsXbyXHhgOvIVOs9wQ5PZNOzNow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911749;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=426+ZiZn7IgNGAnQ7+NRsK3wRqeX1qr7t4/CVeNYGgM=;
	b=beFCy6LW7zNYc6fuo+YPB+13s25ad6vf/S5U4Edyq1o+z+AC+p07Esb3wXVYWBEsoHnt
	 szdyjo+H97z2xEAc/fco8L47ZINgb9M0RcNi2gt6V+fr0QhDTPVWaVCitXclAluq8z0nz
	 KmCioABGNRq5yXbfLBdJhYdpca+MBNy7jK5tA5EyLIx3BegYNY24U2WfD+c0868Paeshs
	 b9ScvNvdal5GWM+l09ZsGM3gC+ba6HO7yWG7Dx0JQEtQmurgQrYwZ43QSiwJYCSEEhEfk
	 WjKHHNOlQ5ePD81D1AS7qoDYNp6CfCXUgti6rvB8doAH7vobDep+YQVowH2uK0FYS2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=eOfciV6p;
	arc=none smtp.remote-ip=192.198.163.8
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7873606A33E
	for <linux-iio@vger.kernel.org>; Thu, 10 Dec 2026 14:09:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7873606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=eOfciV6p
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796911749; x=1828447749;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=426+ZiZn7IgNGAnQ7+NRsK3wRqeX1qr7t4/CVeNYGgM=;
  b=eOfciV6pHdVzt2kOpORRSizmNyi1kVDkQHy1MuR+MMjOJ4yNAJIJnao0
   7SnPuj07wssZzpnG6Mjpy/fXSpSDal2YBdhFFAk/1Vi6xvSjallZld9CH
   Qod4ByT0tSRCAy2UXJeP89Lv/h261lPpIVsN6I4sgMh3Tf4BhaQZcWE49
   e907DQalS0qN+YvkgAsGxk2248B2b68mUWT7YyTgRwJ8UCu1kPZb398vu
   +l/6byXEfMmGiTb75y6gm1SBlxidiLmzWSBH7NKvLeV6Eeuaa/5Y9n+4K
   P0mM+I++q0Z2hlUxwsXTdttYavd32mwmHgeFeLDEL/l+LEVu1L2zlPP6i
   g==;
X-CSE-ConnectionGUID: /+Y/yMKzTlChegvrFjBlkA==
X-CSE-MsgGUID: GHE2kOSSQu65sSBmebOqxw==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5784553"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5784553"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 06:09:08 -0800
X-CSE-ConnectionGUID: jFWMtSgyTva9InfQMc24kg==
X-CSE-MsgGUID: RMTVW9CmQIqeIaHoUVCYew==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15397104"
Received: from alekseim-mobl.ger.corp.intel.com (HELO localhost) ([10.245.245.253])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 06:09:05 -0800
Date: Thu, 10 Dec 2026 16:09:03 +0200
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
Subject: Re: [PATCH v3 6/6] staging: iio: impedance-analyzer: ad5933: use
 masks for settling cycles
Message-ID: <axqyf9R0H-YKdk3L@ashevche-desk.local>
References: <20261209122901.168754-1-punnaysharma805@gmail.com>
 <20261209122901.168754-7-punnaysharma805@gmail.com>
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
In-Reply-To: <20261209122901.168754-7-punnaysharma805@gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Wed, Dec 09, 2026 at 05:59:01PM +0530, Punnay Sharma wrote:
> ad5933_store() builds the settling cycles register value with a shift
> by 9 and plain numbers like 511 and 1022.
> 
> Add masks for the two fields and defines for the x2 and x4 multipliers,
> with the register layout from the datasheet in a comment above them.
> Build the value with FIELD_PREP() and take the limits from FIELD_MAX()
> of the count mask. No functional change.

...

>  	case AD5933_OUT_SETTLING_CYCLES:
> -		val = clamp(val, 0, 0x7FC);
> +		val = clamp(val, 0, max_cycles * 4);
>  
>  		/* 2x, 4x handling, see datasheet */
> -		if (val > 1022) {
> +		if (val > max_cycles * 2) {
>  			cycles = round_down(val, 4);
> -			val = (val >> 2) | (3 << 9);
> -		} else if (val > 511) {
> +			val = FIELD_PREP(AD5933_SETTLING_MUL_MSK,
> +					 AD5933_SETTLING_MUL_4X) |
> +			      FIELD_PREP(AD5933_SETTLING_CYCLES_MSK, val >> 2);
> +		} else if (val > max_cycles) {
>  			cycles = round_down(val, 2);
> -			val = (val >> 1) | BIT(9);
> +			val = FIELD_PREP(AD5933_SETTLING_MUL_MSK,
> +					 AD5933_SETTLING_MUL_2X) |
> +			      FIELD_PREP(AD5933_SETTLING_CYCLES_MSK, val >> 1);
>  		} else {
>  			cycles = val;
>  		}

I still think the version that does it once for all based on the val / 511 is
better. Note, 511 magic has to be defined.

div = BIT(val / 511) gives you divider exactly what is written above.

If I'm not mistaken, all collapsed to simply

		cycles = round_down(val, div);
		val = FIELD_PREP(AD5933_SETTLING_MUL_MSK, div - 1) |
		      FIELD_PREP(AD5933_SETTLING_CYCLES_MSK, val >> div);

-- 
With Best Regards,
Andy Shevchenko


