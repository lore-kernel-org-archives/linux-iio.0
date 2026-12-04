Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796403728;
	b=VJiqhers43OXqQwx9gFSbXSxGs4vTEyzFUabBPuNs25tnuMc9RMTAVzYrvPJzy8rw5MS
	 C5FV9KTHavF8F/LEolJhCxrjuPVgfg6tLdZC5EyZJhaAo3c8Qu9MMlEBTpHGwAvsjkR8/
	 7SPJXiP7Ow4jghPg970co1Jy8I7vRJkLLmzq6JEk7aUvlkzS974phlNPnL4Wh39euqaTI
	 mVnLgCMTbxqvUBTJLLwHICOv1RoTZ9DTT2gqMFP5L6lniIG1O2q5Mhi6e+V8WMeoMuowi
	 5Zvb3MIoLUT0n1VkiuMsDxH1iuaRCrpfZh2y3m+AqPRAbtoIDRMPYgAkyRCVyVNI8bQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796403728;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=A7DeliDRgzRKkwDELItnbrpJB3q4wQtcWlZCz76adas=;
	b=PtVStZGWq0l2Tpc5lDB0Oc8xCL/jqFR6iQ4BVQrjE2q3tJWsDz6zBxSqO2rWw2+zoBa1
	 sFfvE5/3sl9nqJmDfjid0LTksI1xgAo9DNiwTQXP0ydiW81+WhYuZa0vhZ0b2vZjMvrhk
	 o6zJtoT70qbO0mTrO4P9aGYQSmGKqfyNu+SJExMVEIafYPGYduUtNb8YHcOHpegNaXN+L
	 EEeFuxNIi/bAiT/+EFkuEV72sKw7YMblIdxaU1hyHdRnr7wvxNBKXIbUeHEPDlT1AZRJx
	 o3F5eFZAoZFgaCwhS1EoS/2uRtYi7+nsilpktc4j5cJoML7325REX8ntFA7cR/QwpPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="Ufq/G/3z";
	arc=none smtp.remote-ip=192.198.163.8
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62C41606A322;
	Fri,  4 Dec 2026 17:02:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62C41606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Ufq/G/3z
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796403728; x=1827939728;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=A7DeliDRgzRKkwDELItnbrpJB3q4wQtcWlZCz76adas=;
  b=Ufq/G/3zp8NIHjzurwZQMdmxxy49HUaNWjYfrQYvpie51PZsMlfS0iTQ
   Subnm9V7KjDcwGgJWojtQmk92vO4sZi//ELuaMRDirXvtw4qeQg7l220P
   P4nyoQx6Uz/CecvzhxQ+fpje3tJIAbB31MRzAbWsc5BbbfSSv1DKv4MZG
   KI9/1P9yemKfVUSVqvWFtLSN9IYzYKdHiHVv6WMVJNbb66BN35fNlsXWV
   4O4HxDJanjfP3dymIxHmX+Q2Q6xC9ESlfFLnEvrN0XzC5Caf5lUP9+66o
   0KGIFZClT6vuTwTDz1tDKZ44U5xcibw9EB80znsFAAuecPF0Jefxd+98J
   A==;
X-CSE-ConnectionGUID: hdboKtw3ToOYiDLpQelS8A==
X-CSE-MsgGUID: RteyfTNqTRuqX7Qn1lOcnw==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5276730"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5276730"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 09:02:08 -0800
X-CSE-ConnectionGUID: CeoO0iihSrOhbzenqIH4IA==
X-CSE-MsgGUID: Pto43uQgQ/CqPaiYkHNicw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="15768666"
Received: from alekseim-mobl.ger.corp.intel.com (HELO localhost) ([10.245.245.10])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 09:02:05 -0800
Date: Fri, 4 Dec 2026 19:02:03 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Rickard Andersson <rickard.andersson@axis.com>
Cc: hvilleneuve@dimonoff.com, jic23@kernel.org, dlechner@baylibre.com,
	nuno.sa@analog.com, andy@kernel.org, linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org, kernel@axis.com
Subject: Re: [PATCH v2 3/3] iio: adc: ti-ads7924: Use reset controller for
 hardware reset
Message-ID: <axLyCzCf1s7aQvYC@ashevche-desk.local>
References: <20261204121458.744588-1-rickard.andersson@axis.com>
 <20261204121458.744588-4-rickard.andersson@axis.com>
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
In-Reply-To: <20261204121458.744588-4-rickard.andersson@axis.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Fri, Dec 04, 2026 at 01:14:58PM +0100, Rickard Andersson wrote:
> 
> The reset GPIO may be provided by a controller that can sleep, such
> as an I2C GPIO expander. ads7924_reset() toggles it with
> gpiod_set_value(), which triggers WARN_ON(can_sleep) in gpiolib on
> such systems.
> 
> Use the reset controller API instead because it can sleep.
> 
> Note that the hardware reset now requires CONFIG_RESET_GPIO. Without
> it, the reset GPIO will be unused.

Yeah, this rises the question about configuration and dependencies.
We need to work out the common approach in IIO for this type of conversions.

-- 
With Best Regards,
Andy Shevchenko


