Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796636610;
	b=N2nheeJe259ouPT6Y7hSIgWVHBaOTTjk7xkbvxwm9lA2SE2lna6MWwGqM+oaLodROePj
	 2rzlKKBxJd5obpOG/HDeyfsspk5JDn54a6wfQ5OxyHRFvao1QNm15qPTj64VrrXQlmUbl
	 MkE5RhITcIV7ip9tjzM82WiHAOpJdP1aLcXpyshcq5E2y8HdKF3ulLBV3fhCjlBBUjTC+
	 tJ/KEWAyRE8eI3cv24NjHOw6nUfETBqxiRN512u1dtyiNBuiQLEej3XIWKOOw/1lurE0d
	 MXxPs/C4fvs8IN2/x+954V/+OmKkFGH1gsPoDoc8avigKTcwsYQ/Yp8Pbc+uoyJlkmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796636610;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=tkZxm/01FKZQ6sy3BVb2TH2fCaBlOz23ae+I7b76cug=;
	b=WyMIwA1ovyaU6wqK49avmMzKhrlR2gK6n18WjVAGla0eIxaCKGDHXzy8hsSx7hSEv1qT
	 iRD5ZWT2qB1rM9QhH04TniSemAGkArI4KBvlHAawV/8BhcoLQPKrHKSSRkP4HzdGeAbR7
	 6RgHi2inCHX7PsloYOFRFRqRPxQji3s4F+J/SUd1ytq8YAhFz26bsPk1RWjg+BuIppEo7
	 /OCRg7/YVmcYn9d4rB+U+VbM6mpoXelUUmwQgWHQzFN+jVUQzdrsZqKsIc5mWcHDVz0ZD
	 wUaeOrSW5t6E8vjRovi4U2l3OFWrfgPs225OSua4bkfXo49xv7u3N/lixCf+CAI8d9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FEFTvNld;
	arc=none smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A15D1606A31D;
	Mon,  7 Dec 2026 09:43:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A15D1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FEFTvNld
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796636610; x=1828172610;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=tkZxm/01FKZQ6sy3BVb2TH2fCaBlOz23ae+I7b76cug=;
  b=FEFTvNldf1KzjOm1RR/rQBBP3Mt+7a3OwWVTzL3txSzcogIcxv/CYA47
   JgvmVvOKoUaGLPxhBJRLdikZG12vj51IF4gTh3nd0kkVLLpfvuav9clgz
   J1GDiiSv6NRGZaH86gF2csaj2v57GNxwKfThqfnAgHrNG5Cukt9Xa6yXG
   xVPoeFuQRXERQJz821kIbz4KhrzPHEpo/7R/VbaCHHJvpAUv4RaCGpXUr
   0WcOT8KbPIPpejHZAAZ59NW9hG27B35JiRz7YUWdyfgW/h/AxVh9PLF2Q
   xr5vu43BZ2Q+l9Bvn+lfldXOYhdxJrHBeOw+1KKD+0GkE4DwGEAja4yn/
   Q==;
X-CSE-ConnectionGUID: /O9LmWv5Tj2K+GJFsXoOgQ==
X-CSE-MsgGUID: 32Sdb4YpTJC6YIG9csF8tQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5560247"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5560247"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 01:43:23 -0800
X-CSE-ConnectionGUID: UihVR9efSS+Qcvuwd8yeIA==
X-CSE-MsgGUID: QPX93K8USv6mA/pPcHkDEg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="14872366"
Received: from carterle-desk.ger.corp.intel.com (HELO localhost) ([10.245.245.251])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 01:43:20 -0800
Date: Mon, 7 Dec 2026 11:43:17 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Jonathan Cameron <jic23@kernel.org>,
	David Laight <david.laight.linux@gmail.com>
Cc: Janani Sunil <janani.sunil@analog.com>,
	Marcelo Schmitt <marcelo.schmitt@analog.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Michael Hennerich <Michael.Hennerich@analog.com>,
	David Lechner <dlechner@baylibre.com>,
	Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Ana-Maria Cusco <ana-maria.cusco@analog.com>,
	Conor Dooley <conor.dooley@microchip.com>,
	linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux@analog.com, devicetree@vger.kernel.org,
	Janani Sunil <jananisunil.dev@gmail.com>
Subject: Re: [PATCH 07/18] iio: adc: ad4170-4: Fix overflow in sample rate
 fractional part
Message-ID: <axZ_tQ6rH7UtdRm8@ashevche-desk.local>
References: <20261203-ad419x-release-v1-0-18578ab50524@analog.com>
 <20261203-ad419x-release-v1-7-18578ab50524@analog.com>
 <axGjK6SiqLf3lzKd@ashevche-desk.local>
 <20261206201358.57b7a7c2@jic23-hlaptop>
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
In-Reply-To: <20261206201358.57b7a7c2@jic23-hlaptop>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Sun, Dec 06, 2026 at 08:13:58PM +0000, Jonathan Cameron wrote:
> On Thu, 3 Dec 2026 19:13:15 +0200
> Andy Shevchenko <andriy.shevchenko@intel.com> wrote:
> > On Thu, Dec 03, 2026 at 04:19:47PM +0100, Janani Sunil wrote:

...

> > >  		tmp0 = div_u64_rem(st->mclk_hz, 32 * ad4170_sinc3_filt_fs_tbl[i],
> > >  				   &tmp1);
> > > -		tmp1 = mult_frac(tmp1, MICRO, 32 * ad4170_sinc3_filt_fs_tbl[i]);
> > > +		tmp1 = div_u64((u64)tmp1 * MICRO,
> > > +			       32 * ad4170_sinc3_filt_fs_tbl[i]);  
> > 
> > A single line is okay in this case.
> > 
> > 		tmp1 = div_u64((u64)tmp1 * MICRO, 32 * ad4170_sinc3_filt_fs_tbl[i]);
> 
> Sashiko calls out some issues with the patch description.
> 
> I also wonder if we can tweak mult_frac() to deal with 64 bit division?
> Would be some fun __builtin_choose_expr stuff.
> 
> Not sure we need all the options, but some lazy LLM usage later
> (this was more or less what I was thinking it might look like!)
> 
> /* n / d, using math64 helpers only when operands are wider than a long. */
> #define __div_auto(n, d)						\
> 	__builtin_choose_expr(						\
> 		sizeof(n) <= sizeof(long) && sizeof(d) <= sizeof(long),	\
> 		(n) / (d),						\
> 	__builtin_choose_expr(is_signed_type(typeof(n)),		\
> 		__builtin_choose_expr(sizeof(d) <= sizeof(u32),		\
> 			div_s64((n), (d)),				\
> 			div64_s64((n), (d))),				\
> 		__builtin_choose_expr(sizeof(d) <= sizeof(u32),		\
> 			div_u64((n), (d)),				\
> 			div64_u64((n), (d)))))
> 
> /*
>  * mult_frac(x, n, d) - compute x * n / d without overflowing x * n,
>  * safe for 64-bit operands (including a u64 divisor) on 32-bit arches.
>  * Requires (d - 1) * n to fit in the type of x * n.
>  */
> #define mult_frac(x, n, d)						\
> ({									\
> 	typeof(x) __mf_x = (x);						\
> 	typeof(n) __mf_n = (n);						\
> 	typeof(d) __mf_d = (d);						\
> 									\
> 	typeof(__mf_x) __mf_q = __div_auto(__mf_x, __mf_d);		\
> 	typeof(__mf_x) __mf_r = __mf_x - __mf_q * __mf_d;		\
> 	__mf_q * __mf_n + __div_auto(__mf_r * __mf_n, __mf_d);		\
> })

We need David to take a look...

-- 
With Best Regards,
Andy Shevchenko


