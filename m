Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797173079;
	b=ziJQLumATV6IlORpa2FCNbUVtPFFpbPAad4yDFw6FRH1uZaywQ7y0jGYhaiIATJPHvYI
	 MJ97q1Bg96WUVKg1tIrCwJ2C3QQ/iXuYkPblSakLfFaM42/e8UogEcdd9nQ9qjkXsfD4x
	 JcYpQgI87FhZxb+O1D1lgce9p92hCh5qQ4YFAFF4vCQpQ81135AQvIx4G0BTHhAz/v1Li
	 EyB2vWLgLkdi6tottcjWKfiphNqYxtdSygJm0D+G57kju2IsWyPK6LBQ8btSqemmVRMxe
	 Swcu+O2dJxI9YsgElKXUaeMh8pQgnk9VaYP/OS7t11z4r09a8e6hOOSYU+2b6iHJW8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797173079;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=yScTAE3PcCDFKkzAVDvzjPsgz6AF+4Ex2IQ+ec3p/XY=;
	b=UlISh++/BIOtws7OWMCe/8uHgx1qmrbdNukXf0hE43wbqYLbO5kZ+/jkaanFDA/gx2qG
	 gXXSwYg1d00valmbRNoumGlpFQ1nHggmS6A8ytTw7O5S6rj+N3yA3m90pjqg/DigLni4A
	 THI3821Pi5OreXZPchuP2j1SirjcGFy2jesno0BC23nSr/LXAXkBF6gRHKNCQtF+G04Dh
	 hrMCa0JoulDy3kOb0ilcsvm/p1SevnFZrA67SKN+/78I5l8YmrQHbxCCux/E/o3Ac+5cm
	 tsg0Ne+ttdSbvxo4a/Hw8Ueg8/CNeAbgfd2HCPuO1wZDv+v7yYzOzIB9DZvnuezFc7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KZdwmsVV;
	arc=none smtp.remote-ip=198.175.65.12
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D35B6606A31D
	for <linux-iio@vger.kernel.org>; Sun, 13 Dec 2026 14:44:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D35B6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KZdwmsVV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797173079; x=1828709079;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=yScTAE3PcCDFKkzAVDvzjPsgz6AF+4Ex2IQ+ec3p/XY=;
  b=KZdwmsVVI2u0lGwAQ/rsVFg/dYxcRDWTpK7fhH5h+CgZyqA4As6NmAq8
   9IZjOFXeoQ/tb9WeOQGHiwzZbdZ4NreLRxfJ9U0FNRkGoPVQfKSEOrQxr
   VytU6yT5Xed869J5HsfY8BB7mDczo33QJqZzL/VqTod66e0OzrN3192KI
   j6Y2CGcx4GhazBkDXYLpmYIASSLmMTwefC7Ent9TZ1Zx3srvv4V6HjPpm
   1KmoG7kZSbIcxqeqqZg7IGdm6rsbzjvGu5nxhvxx5jMNhH4prjE6H6hAz
   zYh8imdQuoXD0eqQBHN+XcNCsNxg0gVTs3TAi9stqgwaHc/or9URv6j4q
   g==;
X-CSE-ConnectionGUID: h7yem/PjRtiKtO+bKg92SQ==
X-CSE-MsgGUID: 5k8Z/B+dT2m/ApWScYc/rg==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6128037"
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="6128037"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 13 Dec 2026 06:44:39 -0800
X-CSE-ConnectionGUID: a5ZDChdLSY69qnHryBNz1g==
X-CSE-MsgGUID: JsPBOX+RTvuZ0iHMQ1lbdA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="18095707"
Received: from klitkey1-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.245.96])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 13 Dec 2026 06:44:36 -0800
Date: Sun, 13 Dec 2026 16:44:34 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Carson White <carsonwhite060@gmail.com>
Cc: linux-iio@vger.kernel.org, jic23@kernel.org, peda@lysator.liu.se,
	liambeguin@gmail.com, and.amer@gmail.com, andy@kernel.org,
	dlechner@baylibre.com, nuno.sa@analog.com
Subject: Re: [DISCUSSION] iio: afe: rescale: Positive val with negative val2
Message-ID: <ax6vUoYGRN6h_hp6@ashevche-desk.local>
References: <CAMrKeeEj5jF7LRTv=pjne-viErJL_P6UPM3avHE1V9bsW1DnVA@mail.gmail.com>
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
In-Reply-To: <CAMrKeeEj5jF7LRTv=pjne-viErJL_P6UPM3avHE1V9bsW1DnVA@mail.gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Sun, Dec 13, 2026 at 08:46:35PM +0900, Carson White wrote:

Ah, here it is. Thank you for doing it!

> Andy suggested discussing this separately [1]. How should iio-rescale
> handle a source scale with val > 0 and val2 < 0 for
> IIO_VAL_INT_PLUS_MICRO or IIO_VAL_INT_PLUS_NANO?
> 
> Take (1, -500000) in micro units. With unity gain,
> rescale_process_scale() treats it as -1.5, as its comment explains.
> __iio_format_value() prints -1.500000 for the same pair, and
> iio_multiply_value() also treats it as -1.5.
> 
> rescale_process_offset() adds the signed fraction to the integer
> part, so it divides by +0.5. With a source offset of 1 and a
> rescaler offset of 6, that gives 13. Dividing by -1.5 would give -3.
> The same discrepancy occurs for (1, -500000000) in nano units.
> 
> For val > 0 and val2 < 0, I see three options.
> 
>   - Leave both paths unchanged, keeping the discrepancy.
>   - Use the same sign rule for offsets as for scales. This changes
>     the reported offset from 13 to -3 in the example.
>   - Reject the pair with -EINVAL. My v4 [2] proposed this only for
>     offset reads, so a scale read would still succeed. Rejecting it
>     on both paths would also change existing scale reads.
> 
> Separately, iio_str_to_fixpoint() encodes -1.5 as (-1, 500000) in
> micro units. The offset path divides by -0.5 for that input. We can
> fix that case without changing how we handle (1, -500000).

My opinion here is that val > 0 && val2 < 0 should be considered as
invalid input. As user can't enter a minus sign in the text representation of
a float number, the same should apply here. I.o.w. the val&&val2 has
to be considered as a single (float) number rather than two different
entities.

> I found this by reading the code and have no hardware report.
> Does any source driver return a positive integer with a negative
> fraction? If so, what does it mean there? For now, should I limit
> the fix to the encoding produced by iio_str_to_fixpoint()?
> 
> [1] https://lore.kernel.org/r/ax6ArhTYC4Wnl24j@ashevche-desk.local/
> [2] https://lore.kernel.org/r/20261213041557.180-1-carsonwhite060@gmail.com/

-- 
With Best Regards,
Andy Shevchenko


