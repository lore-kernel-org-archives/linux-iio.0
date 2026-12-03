Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796298263;
	b=a2YyRDY6yPJYiT6XL+yOkwgCIcmavzIt+F+Yp0F5yR3fVX7ichfzD2EaFsNeOpgD1D/u
	 D8FhV1aGdm5aYNTqHF/0GDaowbq2Qw1XHfc4DYsQxUUZ0fFcfFQTUMb88A3TNI+Uxk07d
	 r9Txqns876o8Z3feCRcqdtk2OA6RuZq7DEG8zeKQx1xsX/zQE39v/mW2Ify8p7F0ruhp/
	 qxNTb+PytinXJ4+a2F9CYcRGxptiSf5GEw8vDhDR2CfHDc3WSKgLUhLPfSR/U3sOHPZG0
	 yqurp/8G5QQyRIyqO5fhd79Ag65EmPyfckuGIt2GKgux5dSlyUwLHJRjMkMJRig261Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796298263;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=dwTXasgsBzo1vMlfy0bYWFhiaaJM9XFZ6bmEwvNrPjk=;
	b=s8Pfee5vKd0LoXbsce68BvzoQX+i1nEuAsdU6J0FfU/iy3pRdBkm37COtrYpjJSnwG4p
	 0dyUzutzsXEkBefP0ONMm0K/zRTBusV3+5P0n2leSF9reEIkiC3h3vD6snsnH9O7DhMwi
	 6jGjhkKfRAoxUp0T+GhUONxVborh0k9gj7hq/bfSlrHDOr1cgRKm+g3XhNhiTHk/SxzS1
	 cb+yW4XYo9zeQ+ZhBoCYM54Yn06GsYuOBXN9+Dakv1IV3xDcl8D4d7XwzGQ/qJVHc6YFc
	 I9a61Cz49Ed5fLCd3dC7HZSlP7RhzljaahW6roEsdYFKnOGiz7OcmxkSrozuyBS7YyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mvbJjPAn;
	arc=none smtp.remote-ip=198.175.65.13
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BEEB606A32C;
	Thu,  3 Dec 2026 11:44:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2BEEB606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mvbJjPAn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796298263; x=1827834263;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=dwTXasgsBzo1vMlfy0bYWFhiaaJM9XFZ6bmEwvNrPjk=;
  b=mvbJjPAnETtvHjXTPf3hPP+a7im9PouM2cGNl7F0qed1/JoYOIGtGCcn
   +y6ErYd+qsMdqC7J3Po8DgGBOCZjvXWFvF9/fZ8RalIpy5RlqNRe1aTbM
   9FKCDNKWpUJAumxkgFUgK9Va8s6p0TLO7jkMqu89ZFNpUa+Ey5Bk3pP4Z
   hWf3AGYaTaNyzRafluplbotmQa9m2nfQKrOHg6NW92hfLiRIo0WOmzE1R
   5KCZdc26/U0z0BBHCm3pftB2cOW6mL46+x+f0P0wEM3owp6vQvEGsDq4b
   xIIFp94AAE6BJa9cPQpTrlhOerOe+LO96jiCEsINArb3NcWByemg3iloT
   w==;
X-CSE-ConnectionGUID: AAa7NYi9Q6Sz+PTUbArPgg==
X-CSE-MsgGUID: gP8X+LpeTVemul3N+hkWBA==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5165704"
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="5165704"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 03:44:23 -0800
X-CSE-ConnectionGUID: xTC8IWlGT1W461+X9lUwQA==
X-CSE-MsgGUID: S56x2cTmR76qHjDBomEc0Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="14186897"
Received: from inaky-mobl1.amr.corp.intel.com (HELO localhost) ([10.245.244.115])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 03:44:20 -0800
Date: Thu, 3 Dec 2026 13:44:18 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Lee Jones <lee@kernel.org>
Cc: linux-kernel@vger.kernel.org, stable@vger.kernel.org,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	David Lechner <dlechner@baylibre.com>,
	Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>,
	Jonathan Cameron <jic23@kernel.org>, linux-arm-msm@vger.kernel.org,
	linux-iio@vger.kernel.org
Subject: Re: [PATCH v3 2/3] iio: adc: qcom-spmi-adc5-gen3: Reject empty reg
 property in probe
Message-ID: <axFWEn9XpzXGD7FH@ashevche-desk.local>
References: <cover.1796242847.git.lee@kernel.org>
 <d9bad47b19f3a0401f3a9c460b385321b711686a.1796242847.git.lee@kernel.org>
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
In-Reply-To: <d9bad47b19f3a0401f3a9c460b385321b711686a.1796242847.git.lee@kernel.org>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Wed, Dec 02, 2026 at 08:21:11PM +0000, Lee Jones wrote:
> If a firmware node supplies an empty reg property,
> device_property_count_u32() returns 0, which passes the negative error
> check in adc5_gen3_probe() and leaves num_sdams set to 0.  Subsequent
> zero-length allocations return ZERO_SIZE_PTR, which is then dereferenced
> when requesting the VADC SDAM interrupt, and num_sdams * 8 - 1 wraps in
> unsigned comparisons when counting TM channels.
> 
> Return -ENOENT when device_property_count_u32() reports zero elements.

Reviewed-by: Andy Shevchenko <andriy.shevchenko@intel.com>

-- 
With Best Regards,
Andy Shevchenko


