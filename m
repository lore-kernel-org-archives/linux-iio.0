Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797110541;
	b=cCNtkx5p8RoiU8PbwVDxvt3cSiJgrMuGr+rVSRBwAIQG2Zd++0IE2vwsEQgfR2k0FaW9
	 SjQzSucogawrsP3CUlTkA3wsCQiM75yJyaEOY3MAPHSQ6JV5963Kc5LE7MZisDKqBKQfC
	 ueM2u3aTqBSIBz1L5Dj+cNPlC3DZ0vyPxPEUfZCTIYa8SIdCZISElkL8/V2TZetZQwRDb
	 X2kNNqc8zA+CwH3Rdzj7AAVCdNBeTBszlzyAMqMOg4/lucUzTuOIiGiheips+I2VUX4Gp
	 rOS6AhbVhl6lhPk0CCwyavFsEh+H2hRgzvmo8fma0BMdlmsdSsJN/HyPx/rEQNRkxxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797110541;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=O7tb5jSI/XitO3AXJJoTEwiy3dJUvgZwJ1cc3ByBaoE=;
	b=gEUy7Zaq3pWbjfBt7I+A1pW5OsSShGQPlqsZqOSIpYXrTgtORuM4Rc5HgT5yUgAMEbNt
	 yH+hHE0vO52jVuazQi9sQzfxQbPQ9N0EOjt8qqRomP1D+DGxhetnWLRyCt7vfIBhscOXs
	 qlx+MylDK523P7yQXeruYXnF34nWGP2sWhUYiR+D5p6zLM9TZo/ntTKbBEDt0VddLNyFT
	 NRFPddfEJZQvoiPgkeTz7Irk9rAu3CrQ0iQAsZthjE3eyLMT6/q2B/eXDEV7/0eRJE6M4
	 VUhT+G2eH0BUiSp4lBdgocF7ORreF04ja7ve1q17w3KOKvEk5GBIcx2k7srAUIH3M/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QvtAGFs8;
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23F26606A31D
	for <linux-iio@vger.kernel.org>; Sat, 12 Dec 2026 21:22:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23F26606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QvtAGFs8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797110542; x=1828646542;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=O7tb5jSI/XitO3AXJJoTEwiy3dJUvgZwJ1cc3ByBaoE=;
  b=QvtAGFs8ORjmj6be5LOmNbph60f/WK7Jdwyzc9wWdhIDXdZhQ5EOGnA6
   XZhgHu+citDeyyWHhcr5ppU3/F/SCAvnT7A2sZ6unBBd+/w5BezAhzmuy
   /Oc/O+L9kZF+E4KlJNCDYCkIQmUOV0dEsuCpngpztLSZWXqlb99Zc4ScZ
   Xdy+g0daWZ76fIAbNR2yYiKbBV3yID5YGEZ0SlTA8RWyhiC+36sHUDMTQ
   HiAgs6nlfF+y/7eiLfpyifU7uLlfQr6/WguXjXSMbTaB9/7tEmhDNEWzD
   lLhHS8ot4azhfOVtlt1PJwuzsNoSZco0sbIOqeThez5CorROIvry9bfxr
   g==;
X-CSE-ConnectionGUID: 8YvfaqPZTxyKAFN2IkFUUw==
X-CSE-MsgGUID: TBmMlUI6ToOebZ1yILKb9A==
X-IronPort-AV: E=McAfee;i="6800,10657,11994"; a="6279441"
X-IronPort-AV: E=Sophos;i="6.29,96,1794902400"; 
   d="scan'208";a="6279441"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 12 Dec 2026 13:22:21 -0800
X-CSE-ConnectionGUID: NY/5yjmgTRmZfTZ7Xl5hlA==
X-CSE-MsgGUID: p5nbtTmdTXKNoRcRsBdsHQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,96,1794902400"; 
   d="scan'208";a="18189635"
Received: from ettammin-mobl3.ger.corp.intel.com (HELO localhost) ([10.245.245.48])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 12 Dec 2026 13:22:19 -0800
Date: Sat, 12 Dec 2026 23:22:16 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Carson White <carsonwhite060@gmail.com>
Cc: peda@lysator.liu.se, jic23@kernel.org, linux-iio@vger.kernel.org,
	dlechner@baylibre.com, nuno.sa@analog.com, andy@kernel.org,
	liambeguin@gmail.com
Subject: Re: [PATCH v2] iio: afe: rescale: Fix offsets for negative
 fixed-point scales
Message-ID: <ax27CCBcKYm_1Sfo@ashevche-desk.local>
References: <CAMrKeeFGzOZnVgH6EvrBSFUgwcjNE6RYBHc2SCjAs=Sct2o9dA@mail.gmail.com>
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
In-Reply-To: <CAMrKeeFGzOZnVgH6EvrBSFUgwcjNE6RYBHc2SCjAs=Sct2o9dA@mail.gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Sun, Dec 13, 2026 at 12:28:15AM +0900, Carson White wrote:
> From: carson white <carsonwhite060@gmail.com>

In the email header your name is capitalised. You need to configure your tools.

> For IIO_VAL_INT_PLUS_MICRO and IIO_VAL_INT_PLUS_NANO, a negative
> integer part sets the sign of the entire scale. For example,
> iio_str_to_fixpoint() encodes -1.5 as (-1, 500000) in micro units.
> 
> rescale_process_offset() adds the positive fraction to the negative
> integer part, so it divides by -0.5. With a rescaler offset of 6 and
> a source offset of 1, this gives -11 instead of 1 + 6 / -1.5 = -3.
> 
> Negate a positive fractional part when the integer part is negative.
> Leave the fraction unchanged when the integer part is zero, since
> the fraction then carries its own sign.
> 
> Test -1.5 in both formats and -0.5 in nano units.
> 
> Fixes: a29c3283653b ("iio: afe: rescale: add offset support")

Nope. Take your time and read Documentation/process/ files first.
Please, study the base of the process before coming again.

...

> +       {
> +               .name = "IIO_VAL_INT_PLUS_NANO, scale = -0.5",
> +               .offset = 6,
> +               .schan_scale_type = IIO_VAL_INT_PLUS_NANO,
> +               .schan_val = 0,
> +               .schan_val2 = -500000000,
> +               .schan_off = 1,
> +               .expected_off = "-11",
> +       },

Why did you remove the invalid input? If there are no such a test, it should
also be added (negative tests are required as well as positive ones).

-- 
With Best Regards,
Andy Shevchenko


