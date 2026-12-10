Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910759;
	b=0KATvz+QoIHR9IlIm9lr2rcH3bzeu9ahPC26x/+MLtu/2xOmaXPWO4qNkAmF1EicXLxl
	 z6eVgsnS1qpuoHH4+9IYmaPC0LRQyV5NerA/v08Qmploigy89UrXguHikxbD1+2U6izxi
	 aR3AS7iGqgERYo+RWHCQrqbhuJhlkVk4bKbjnxpA+Y2zbRSOBO2+TTzZPU2FHT+bNKf4z
	 +IYw6zPzWRXnQ433e+tbVE6clSh8hd80w0GXcgNXxSaAnJdX8TL+CbPNUUOGjcqUl6NxW
	 UH0Z3FWR9Uue1x7OfQA0RCPbE64zeVUsaSmcpK4dR1GtJC2pv3PSnmo3mwFkDBtfRGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910759;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=C/XwQXaDCdMVWkVlNUHGjo/UX8J90DifOZWUTf7HzMg=;
	b=kgJ2N+H7yZxZbtPb/ytfqJOScyQ/UhXmRfUBsmDUIsoaAwcrc+/GT+H543XQIqlhIFSU
	 Q3HQCKPrSFmhfyiRbj6cy5zkh7jdAREiyyFVB43i51WKRhrxhPm3Ed6qpKdile2a0TXjd
	 8ltqi7d4E35tz/CewwRI56OYx/0m3wjihE+sgpR4XbRKu/izRxpa5cEamNsaAEED93sEm
	 tjbw4/NWdTZssWTf1t6LhX/4vwly6hsJdf13oUteggQUAcWUe1irbDfWr5RmrLTX/qJx+
	 GffoyFiMKQjQ8WDERatJugl+o2/doq4EEEOwdwclAZNKkGzF24g1Ch8kSKh4VXvybhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LIuNh9NU;
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D16A606A31A
	for <linux-iio@vger.kernel.org>; Thu, 10 Dec 2026 13:52:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D16A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LIuNh9NU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796910759; x=1828446759;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=C/XwQXaDCdMVWkVlNUHGjo/UX8J90DifOZWUTf7HzMg=;
  b=LIuNh9NUkTNSN1Ectql4takWFonGMsWFcmcJ289ofS6evu7JFVkvtY4e
   Y03mjddpoo10p5HHjiHc57q2cBPTFG5h+hi1EmbXwDC9Y9Au/EOTUf/Me
   QjwnjoZKzwrSUlrm8ia6f2eF/n9Mdp40DsDuK1uL8A72GaR1uVRNHscAH
   +zQXYGyYxVAlN+Z5Jq7KOl71h3shOmVMoPl0T7cUFnpf6oQ7ZsEQ7DTDi
   X2st0iAq/C0G+BZ1ImDacM0gA204M5FZv0qtVwUzH/6otMvmP/er+Addm
   f4/F5mL31ZPxGB88k9owpngXsC+osyqKeNtMdpGsKuZdEVtaPCs7razd4
   w==;
X-CSE-ConnectionGUID: q2Z4PPjoTC+VZQ6vxfmj/w==
X-CSE-MsgGUID: N+odE+7ISpab5NusAPQUvA==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5934274"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5934274"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 05:52:38 -0800
X-CSE-ConnectionGUID: Whnh8tBzSvWpBvRafuqLUg==
X-CSE-MsgGUID: fb9MTutvQyacAgoT780QVA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="7079752"
Received: from alekseim-mobl.ger.corp.intel.com (HELO localhost) ([10.245.245.253])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 05:52:35 -0800
Date: Thu, 10 Dec 2026 15:52:32 +0200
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
Subject: Re: [PATCH v3 2/6] staging: iio: impedance-analyzer: ad5933: reject
 frequency code overflow
Message-ID: <axquoAKq1JHy9EUy@ashevche-desk.local>
References: <20261209122901.168754-1-punnaysharma805@gmail.com>
 <20261209122901.168754-3-punnaysharma805@gmail.com>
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
In-Reply-To: <20261209122901.168754-3-punnaysharma805@gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Wed, Dec 09, 2026 at 05:58:57PM +0530, Punnay Sharma wrote:
> The frequency code is masked to the lowest 24 bits when it is written
> to the start and increment registers, but we don't check that
> freq * 2^27 / (MCLK / 4) fits. With a slow external MCLK the chip then
> runs at a different frequency from the one written.
> 
> Move the conversion into ad5933_freq_to_code() and use it in
> ad5933_store_frequency(), which now returns -EINVAL when the code doesn't
> fit. The 10 kHz start and 200 Hz increment defaults in ad5933_setup() can
> overflow the same way, so fall back to the highest frequency that fits for
> those.

So, these BIT_ULL():s become magics. Can we define them with good names and
reuse?

...

> +static u64 ad5933_freq_to_code(struct ad5933_state *st, unsigned long freq)
> +{
> +	return div64_ul(BIT_ULL(27) * freq, st->mclk_hz / 4);

	return div64_ul($NEW_DEFINE_BIT_27 * freq, st->mclk_hz / 4);

> +}
> +
> +/*
> + * The probe defaults can be too high for a slow external MCLK. Use the
> + * highest frequency that fits in 24 bits instead.
> + */
> +static unsigned long ad5933_fit_freq(struct ad5933_state *st,
> +				     unsigned long freq)

Why freq is unsigned long? Do you expect values bigger than 4GHz?

> +{
> +	if (ad5933_freq_to_code(st, freq) < BIT_ULL(24))

	if (ad5933_freq_to_code(st, freq) < $NEW_DEFINE_BIT_24)

> +		return freq;
> +
> +	return ((BIT_ULL(24) - 1) * (st->mclk_hz / 4)) >> 27;

	return (($NEW_DEFINE_BIT_24 - 1) * (st->mclk_hz / 4)) >> 27;

> +}

...

> -	ret = ad5933_set_freq(st, AD5933_REG_FREQ_START, 10000);
> +	ret = ad5933_set_freq(st, AD5933_REG_FREQ_START,
> +			      ad5933_fit_freq(st, 10000));

I would leave a single line.

...

> -	ret = ad5933_set_freq(st, AD5933_REG_FREQ_INC, 200);
> +	ret = ad5933_set_freq(st, AD5933_REG_FREQ_INC,
> +			      ad5933_fit_freq(st, 200));

Ditto.

...

> +	if (ad5933_freq_to_code(st, val) >= BIT_ULL(24))

	if (ad5933_freq_to_code(st, val) >= $NEW_DEFINE_BIT_24)

> +		return -EINVAL;

-- 
With Best Regards,
Andy Shevchenko


