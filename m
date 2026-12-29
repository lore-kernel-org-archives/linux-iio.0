Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798553610;
	b=FU/fBDrI37vwzY40LXGc59fbiMGnhRv1MmSX7Am+Mftdkh52cTuQz9tgG+dtCkipPrC2
	 t85k1zb/a1Ud0KAY2y6jw74oZPGuNxoK1LseJQS271G2JFCUTXSm570DjnW+nOe2Grp23
	 G/cRVQrSjY8dFdNsDlb1zZbmhycV7Qs2yG1nN4uusZrjV40U5vjFCu2F5HOGlSksBZO9m
	 /peAOpq+NRa+dzuC58TNmlzsIxXCzhRPv5UZwkTAgMxiI5l4HHA/EF5tVFu9b6bNrvxxG
	 O6TYu+4FTtL9kV4zRYcRE3ewQGxtV9i//zlcjT1MunSfhxLBdhtf0wYNFtsxcFDWeWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798553610;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=Pb0Y/nDe58LhMJINNBm+kXpYR26NKWWGMzcHBot8XS0=;
	b=Z8uXpn2Rg/il4E1wIlD3W9ws8SE2PNcA1rslrEnIFRaujMSLLHbEU3zMWocurJiT+GEP
	 kHU8cJ8PRyaD1IH+l7zeDMYsPrm/5G/qJBFfBimjXcsi6Exc2FmYrsMwahZxBt9KlLH5z
	 j8mmJqvgaA60KxO4dk60vo/fFoOtIS0akR20Rflp7MHv5tWa3JczBi/xRy0xm+QGOMUmw
	 Jkdx91lQZ82KQP0uL/2mDXpr+Rvcrhld90smVbKIeIm1pME9xK+TFsQ29hQ9y/FzxyGiE
	 D5fHaM+I035soqH3LEwxTWzTJOieiR+lA2WLj2KfyZg/FWPDy3hI4m38J+0Aloud4Eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=aR4IqirV;
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 943DA606A31F
	for <linux-iio@vger.kernel.org>; Tue, 29 Dec 2026 14:13:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 943DA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=aR4IqirV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798553610; x=1830089610;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=Pb0Y/nDe58LhMJINNBm+kXpYR26NKWWGMzcHBot8XS0=;
  b=aR4IqirVUxYFBazgerWjpL7IzDJgA0r3olLEnqulhMewEJkMNS/7PqwA
   zaF3BQgw3R3BfHKCODTLUvgesuP62zSy8uS2RaO+nUckl2vFAxWhHMku0
   SGaKJRlGXKXTcUQ6Y9Oc7JmWEfLOSk0UKN0P7TM+gxRu1NCylq2Annhbt
   B2R2pYF1u/JXHVurzLbkYv/OcVl4iB24MQh7prGM+XabmeJW8GFHJ3FOu
   QROzszY7cExz1Yii4htnDbnMzTNMQ+Uf+Dm8YryVLdsFWuuKTv9O/gRz9
   zJfOmdzf72HQqnNghQT6bSP5RTZ6TPmMjzC8iaDWRJVOYj79UT8tfDGP+
   A==;
X-CSE-ConnectionGUID: KujU12AARFeQXF6VBRKIZw==
X-CSE-MsgGUID: V3YfXSVxRkS53xN2XxEN0w==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="7422271"
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="7422271"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 06:13:29 -0800
X-CSE-ConnectionGUID: jmwxN83DShGP5I0PQi5xyw==
X-CSE-MsgGUID: u5XGcC3rTKSJKPyxzfQQEg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="20769341"
Received: from conormcd-mobl2.ger.corp.intel.com (HELO localhost) ([10.245.245.230])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 06:13:28 -0800
Date: Tue, 29 Dec 2026 16:13:25 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Congqiang Gao <2653430692@qq.com>
Cc: Andreas Klinger <ak@it-klinger.de>, Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>, linux-iio@vger.kernel.org
Subject: Re: [PATCH] iio: chemical: sgp40: fix whitespace issues
Message-ID: <azPABT4oBpiZrRh3@ashevche-desk.local>
References: <tencent_78EBF66094F45B49010EB3E42BD5BF858305@qq.com>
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
In-Reply-To: <tencent_78EBF66094F45B49010EB3E42BD5BF858305@qq.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Tue, Dec 29, 2026 at 08:26:25PM +0800, Congqiang Gao wrote:
> Fix whitespace issues reported by checkpatch.pl: replace spaces with
> tabs for indentation in sgp40_exp() and remove a superfluous space
> before the closing parenthesis in sgp40_calc_voc().
> 
> No functional change.

...

>  static u32 sgp40_exp(int exp, u32 power, u32 rounds)
>  {
> -        u32 x, y, xp;
> -        u32 factorial, divider, xmax;
> -        int sign = 1;
> +	u32 x, y, xp;
> +	u32 factorial, divider, xmax;
> +	int sign = 1;
>  	int i;

While at it, put it into reversed xmas tree order.

> -        if (exp == 0)
> -                return 1 << power;
> -        else if (exp < 0) {
> -                sign = -1;
> -                exp *= -1;
> -        }
> -
> -        xmax = 0x7FFFFFFF / exp;
> -        x = exp;
> -        xp = 1;
> -        factorial = 1;
> -        y = 1 << power;
> -        divider = 0;
> -
> -        for (i = 1; i <= rounds; i++) {
> -                xp *= x;
> -                factorial *= i;
> -                y += (xp >> divider) / factorial;
> -                divider += power;
> -                /* divide when next multiplication would overflow */
> -                if (xp >= xmax) {
> -                        xp >>= power;
> -                        divider -= power;
> -                }
> -        }
> -
> -        if (sign == -1)
> -                return (1 << (power * 2)) / y;
> -        else
> -                return y;
> +	if (exp == 0)
> +		return 1 << power;
> +	else if (exp < 0) {
> +		sign = -1;
> +		exp *= -1;
> +	}
> +
> +	xmax = 0x7FFFFFFF / exp;
> +	x = exp;
> +	xp = 1;
> +	factorial = 1;
> +	y = 1 << power;
> +	divider = 0;
> +
> +	for (i = 1; i <= rounds; i++) {
> +		xp *= x;
> +		factorial *= i;
> +		y += (xp >> divider) / factorial;
> +		divider += power;
> +		/* divide when next multiplication would overflow */
> +		if (xp >= xmax) {
> +			xp >>= power;
> +			divider -= power;
> +		}
> +	}
> +
> +	if (sign == -1)
> +		return (1 << (power * 2)) / y;
> +	else
> +		return y;
>  }

I have a mixing feeling about this. The code can be improved in other aspects,
such as use of BIT() instead of plain (1 << ...) cases. So, gradually it may be
moved towards better indentation while doing real improvements.

...

> -	ticks = ((data->temp + 45000) / 10 ) * 65535 / 17500;
> +	ticks = ((data->temp + 45000) / 10) * 65535 / 17500;

I would make this a separate patch as it's not a leading indentation fix,
and makes review a bit harder.

-- 
With Best Regards,
Andy Shevchenko


