Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796402094;
	b=QHAHoyxOXLLF53HViOIDm4FIdfI/Wv9/ltIcr9678DrFTPKmDu/7cMXKBaVnvWAzAFVF
	 zUPJounyRz5GSPNghhfx9xTAm190qo/iJ8H8ezkUXFeDQ3r7mph1gpCBlSsTYkLvnTpn1
	 6pRzcbPWASnpB9wSO6aq7S9sq09dDarhi1OosyXA3/5yosz49gujk12k7h8pGniRpuxcd
	 fSdBj4adcS0bCXeEKek7Qi9JL7vuryeLCVJdZ8F3vcvB3GGgcd7FAJ5VP06mu+l16Tr9M
	 aUBOICQenhHXoq7BuqwVIN4qmxbGcBfqqM9vkIKx2M8LvgSyLv/TTHn++YAFGtjS3Kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796402094;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=xrZvF9zAZiRaPdwdr15QmCjcrXZI7xGwN3zx4eZ6eBg=;
	b=4luB5PdFFWvYcLYI9ugl4cpa8kAcnEq527N/6tbXmwXxHry7m930AttBlH66AGrpWfE0
	 LlPkeMpt3IGMJKBMbBfAkLfEAt22CWTZoTqKUKsxGq9H5s5FxUIzXPcg9denQPBLGRdNO
	 k970BkmcGlpzedwZCm6ggsxvv0KS29Uuti5bb9VICgD8rWOwOPlf3yK2S8fdOYialVv/C
	 fsRBzZZDr27h8TPmRgW+3ezX9MmuyNcHRugRuzCVdfmf8Vp7mHsD2y9cvM5TmoqGVX/3B
	 988Jg9RBXcBYBVQBJ+kYlS9g2XIhTLqiylzVEPJRRHgZd56LWk5CgKwMhHIkTGtiNvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lJrStxiw;
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4425E606A322
	for <linux-iio@vger.kernel.org>; Fri,  4 Dec 2026 16:34:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4425E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lJrStxiw
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796402093; x=1827938093;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=xrZvF9zAZiRaPdwdr15QmCjcrXZI7xGwN3zx4eZ6eBg=;
  b=lJrStxiw64Xd9H7Qvdwe7+ZmW6ij14k+up7ttGiJnTcZ+BISWPbkZBRF
   Wejpm/fj4syUD8ctSBLAiscdzuYYUB86H4r4xbhKagmFiwAHVLnx9XXez
   jSLpl7jBeftu1d8Zf/2nCAfbYPpj3PNR1joTA/atcKFXwvj55YY9EFyFM
   LMKFYpE0mrdhiwxZhnoSPQg1Rc5IwbftZmnbYlybF0WI/g9iI0P9TMSPf
   V8lNATskgy0pYZV/fUOlL3wAuPSiNcttBrcbqEjfhgZLOncM/KxkqOat4
   olDU4SW2Oy8KKZtgqosSSQ6aM87QwfeWId0UpKzA+fTcTQ0ja2Fqcj21V
   A==;
X-CSE-ConnectionGUID: Tz0J2ka7R8GRa6GMAW3sPA==
X-CSE-MsgGUID: JkC2QTyQRua+l7BFv3iWjg==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5491970"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5491970"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 08:34:52 -0800
X-CSE-ConnectionGUID: C3Ykl80tRm2hmoEtlB4q5Q==
X-CSE-MsgGUID: QkBey5HZRY2TRrf/yHquyw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="13984531"
Received: from alekseim-mobl.ger.corp.intel.com (HELO localhost) ([10.245.245.10])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 08:34:51 -0800
Date: Fri, 4 Dec 2026 18:34:48 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Jochen Henneberg <jh@henneberg-systemdesign.com>
Cc: Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Maoyi Xie <maoyixie.tju@gmail.com>, linux-iio@vger.kernel.org
Subject: Re: [PATCH] iio: imu: bno555: Fix reset pin operation
Message-ID: <axLrqHzmqD8OeQ16@ashevche-desk.local>
References: <20261203104944.17606-1-jh@henneberg-systemdesign.com>
 <axF8DAZgofjAIUnJ@ashevche-desk.local>
 <87y0a5s9jz.fsf@henneberg-systemdesign.com>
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
In-Reply-To: <87y0a5s9jz.fsf@henneberg-systemdesign.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Fri, Dec 04, 2026 at 10:02:24AM +0100, Jochen Henneberg wrote:
> Andy Shevchenko <andriy.shevchenko@intel.com> writes:
> 
> > On Thu, Dec 03, 2026 at 11:49:43AM +0100, Jochen Henneberg wrote:
> >> The reset input is low-active and this is how the dt bindinds example
> >> configures it. However, the driver code treats it as high-active
> >> because the gpio functions set the logical state not the physical
> >> state.
> >
> > Please, just convert this to use reset-gpio driver and reset APIs.
> > It will be better and might allow shared signals in the future
> > (if ever required).
> 
> Just pushed v2 with the reset controller but after thinking about this
> again it raised a question. The Kconfig does not enable
> RESET_CONTROLLER, however, the fallback function if the reset subsystem
> is not enabled returns ENOTSUPP which in case of this driver would cause
> a probe error. Is this intended even though the reset is optional? Or
> would it be better to select RESET_CONTROLLER from Kconfig? But then, in
> case RESET_GPIO is not selected it will silently fail to setup the reset
> controller because that does not cause an error (GPIO lookup does simply
> not happen). This could also be confusing if everything looks good from
> the device tree and no errors but no reset available.

All of these are good questions. TBH, I don't know the answer. It may or
may not be a good use. We probably need a common voice (as IIO subsystem)
on such a conversion. Sorry if I missed the one we already have (if any).
Jonathan, others?

> I'm a bit confused here. Sorry that I have send the patch update before
> asking the question but that came to my mind right after sending.

No problem, it's good that you asked!

-- 
With Best Regards,
Andy Shevchenko


