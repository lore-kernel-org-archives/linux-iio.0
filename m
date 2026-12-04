Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796405522;
	b=Rmk1C6IICw3kvNe0nmNqs5OC3lLKj1u4jSgE+BVwg5OOkBn/C+xZoRAwWPKgshsN2cDB
	 OFgJquQpVznDGrRJg9LDL+txyK736zokCcANEBV4jqLeg19vBkCTar5aLKXL0+0bEEM5d
	 Y+DC+38p/LLiaYwqXwuFStiIkHtX8iS4RRt0Yadl5MTyKDCSp/CbY5QH0l7DcF8WTgv2f
	 jmT9QELLNWhHosdSccjW4CqJADzxSKdM/n/Sadz6Ife3MoMbL/ZO0+AzSyQwcHDf4IktK
	 JyKVgbsNxlN0IifEqCUKYXPD4afsV1f7d6R6Wt6Kf4MsVZMHsAsQx29MUQL2uasl5kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796405522;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=d0uz/evTD+QSiP/gaTKfyQNlFvjuVnICq2uIcLkx54s=;
	b=FraObAspGSNBY2/A73uJv9QYTW/ZX4DKwIa7esPL/GVqMnp6uIdhqoOOyRiOfGvTbSsc
	 3kGsbxeL23h8QiQLLPD93sc30IYjUY21SC9SwI1ObDRcpkanbc3AuyBg+BSeLs5CU0gED
	 nCus876KXLh5JlLla3Ebh4BD9P+1ybDddCNgAMvXBo7yHaYw9/nkrlNRvR0mTKH4PDEmo
	 ZkChde1PuETPCn2k1IUR940Q+Xy1mfOa6Ejh6U5tXyz1X/sXaI9dDDcOfsG0xhAXiMj0i
	 7FRCwgKlpE90xX7cSv9rl4sGiWXGD3cfm9XfKGXgiY1aj7LdJXF0MnUk5pLeQ5DB5uQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YG34VWad;
	arc=none smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C821606A322;
	Fri,  4 Dec 2026 17:32:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C821606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YG34VWad
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796405522; x=1827941522;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=d0uz/evTD+QSiP/gaTKfyQNlFvjuVnICq2uIcLkx54s=;
  b=YG34VWadNPinmFZQHaTl/XtCNDjpPpFrR3oSuRXhITeij+/XL90VPj9E
   DLL7RCet2i41nUgPSwPWP3kPWcpoAZxGU3k2jIDHi1zd+QVKQgs3tE+kN
   xKVxXWJnTnMqpACFcd/7R3P71HUNKxNpxRx8ZZTcNQSs+FE3Rnf9m216A
   DZvq8QMGwND+41OCSf6mzJS0JMeg0lzMNel8PP2aJPb/B8p7ff5XmUfLF
   o27eqbmy7c8uCpCjaB06jaw9+FYHe7QrBdSK9ZsAoThaq74DGKNNMeY3A
   1QIYjHgKIVb0o1OaxWz6MzoR9Q2kJkMr72k8cyfCoIv2k9IeJa6oePBsZ
   A==;
X-CSE-ConnectionGUID: 55oWSY+rTx2HX/N4qCNPgQ==
X-CSE-MsgGUID: hIspQlDOR8CnFdAtrbRHLA==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5412183"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5412183"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 09:32:02 -0800
X-CSE-ConnectionGUID: IB4kFZchT+SZHSJzslu4gA==
X-CSE-MsgGUID: mC8tfVVBSqeLsVoPNHaGfQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="14537392"
Received: from alekseim-mobl.ger.corp.intel.com (HELO localhost) ([10.245.245.10])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 09:31:58 -0800
Date: Fri, 4 Dec 2026 19:31:56 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Arnav Kapoor <kapoorarnav43@gmail.com>
Cc: Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Gwendal Grignou <gwendal@chromium.org>,
	Stephen Boyd <swboyd@chromium.org>, linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/3] iio: proximity: sx93xx: reject fractional event
 values
Message-ID: <axL5DGN12K2g33xk@ashevche-desk.local>
References: <20261204163201.924347-1-kapoorarnav43@gmail.com>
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
In-Reply-To: <20261204163201.924347-1-kapoorarnav43@gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Fri, Dec 04, 2026 at 10:01:55PM +0530, Arnav Kapoor wrote:
> sx9310, sx9324 and sx9360 ignore val2 in write_event_val(). All their
> event values (threshold, period, hysteresis) are integers and read back
> as IIO_VAL_INT, but writes are parsed as IIO_VAL_INT_PLUS_MICRO, so 1.5
> is stored as 1 and -0.999999 is accepted as 0. Each patch returns
> -EINVAL for a non-zero val2, once at the top of the callback, so it
> covers every event value and not only the hysteresis.
> 
> This is the follow-up Jonathan suggested on v3 of the gain/threshold
> series:
> https://lore.kernel.org/all/20261128115534.558478-1-kapoorarnav43@gmail.com/
> It applies on its own on the current iio testing and also merges
> cleanly with v4 of that series.

The comment against patch 1 applies to the whole series.

-- 
With Best Regards,
Andy Shevchenko


