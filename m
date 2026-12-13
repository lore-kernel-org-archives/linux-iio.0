Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797161908;
	b=jtHOlqN2s29dSVsQodmqoYZwKdpfRLH0Qn2jRUB8S4NEyPgX4Pu7/NqJb7CJx2LV5cau
	 l+Z4iecwAXVp8WuJKKgUlEFQqntcYCXl9yE73Qhdmh87xLm3cewL19J+9U1sM8M7anIZd
	 /aW71yfxoHi7fZPmnDzI1/aWyps1ifJnNi5CFVeRiYq6+k/fZDuN7ketObSvE+NZ8Eczp
	 GCVwxw9SmH7eipOU06TCH/ybvamfyNpQKJY9VkjDs6jODsd4IZkfqLmUndKdrv8b9Drfs
	 ZStAqW5StPgLPuEE+vwJX5gEUmcLdwsf1vOzXwSLnFUDKlmOSTxSP+H8q/5KbplFJQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797161908;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=tt/HYKXX+Cxqpb4foSriihAhVK0wAri7VaWCc9OmNQQ=;
	b=YGpOUjJvbf7n4hcCRwcjp7MgJ2AGsSV2G9MAyQQKOCtdX3/2KA0nyqNN6VDyxRD/XMcH
	 WIxdUdAZgUYb2Oxezzgg3j6LYIL45nf7b7TAPF5SoxryYbkZpJnVZCjcAlcRdTSBYPztb
	 nqmqmUsA9MznO5UnDVt7EcGKvNT2reRuZmSKJVHgvKyaVlJfwmLWVSUgKwG2Vh7LFzmgy
	 5tf+hrolFcYTHFHo0BJpZ9ca5L2Hjy0mT6K2c+iWoscJzRP7LQNwysiLDocwv7KPNeW7Y
	 gqsTHOzIK1/1c8eq20Pqwhk0oqzL3i7Hg+f+6BAvawuR2XqDbOtrrZI9K6WlJYUSBJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SLHUxVIx;
	arc=none smtp.remote-ip=192.198.163.5
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 483DC606A32E
	for <linux-iio@vger.kernel.org>; Sun, 13 Dec 2026 11:38:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 483DC606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SLHUxVIx
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797161908; x=1828697908;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=gPMxXAOjETJc08wrZ9QuFVCAhxyvszT3VbOglogRtdA=;
  b=SLHUxVIxOFZWmh1ltKrdg21Ly5NpVFJtiHdRIW+M1Y2B9e1otumij5Nv
   3erINabaSriLs+uBGERXcpuQQ3TGLcAxrQ3fJtdFiIe1tl87+78pkSaYL
   QzNh6SwZ536FUFJDEtUlSNfxoBjDauufflp8wtXDCfo6vHlQEc43RfjPv
   7oJD6ka36U56jZ+tOOZrp72z1FDJXa5ivwQf3NRymA6llV+DznDo5QtSB
   sjB65L4fGO/xZ2hsEqwp7ehsp/rrQGlyDh3Mc+KDFArhtZIKR1kjOLwu5
   1CeiimDUJ3iKjeEfpPwXnUCtXoTNNvQzQNE8dixX0ADct0Mg4/iU5vEIX
   w==;
X-CSE-ConnectionGUID: S8ydTZ5lRn6LcFaQ1mbq+w==
X-CSE-MsgGUID: bAesM7t0SHyVUp+qDiLFoA==
X-IronPort-AV: E=McAfee;i="6800,10657,11994"; a="540768"
X-IronPort-AV: E=Sophos;i="6.29,97,1794902400"; 
   d="scan'208";a="540768"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 13 Dec 2026 03:38:27 -0800
X-CSE-ConnectionGUID: sYFT0IUyTg6kcJz+Gas4yQ==
X-CSE-MsgGUID: M8nuY9AqRPGxOA9IUbtAlw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,97,1794902400"; 
   d="scan'208";a="18068115"
Received: from klitkey1-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.245.96])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 13 Dec 2026 03:38:25 -0800
Date: Sun, 13 Dec 2026 13:38:23 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Carson White <carsonwhite060@gmail.com>
Cc: peda@lysator.liu.se, jic23@kernel.org, linux-iio@vger.kernel.org,
	dlechner@baylibre.com, nuno.sa@analog.com, andy@kernel.org,
	liambeguin@gmail.com
Subject: Re: [PATCH v4 1/2] iio: afe: rescale: Fix offsets for negative
 fixed-point scales
Message-ID: <ax6Dr3WhEAjhF0oJ@ashevche-desk.local>
References: <20261213041557.180-1-carsonwhite060@gmail.com>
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
In-Reply-To: <20261213041557.180-1-carsonwhite060@gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Sun, Dec 13, 2026 at 01:15:56PM +0900, Carson White wrote:
> For IIO_VAL_INT_PLUS_MICRO and IIO_VAL_INT_PLUS_NANO, a negative
> integer part sets the sign of the entire scale. For example,
> iio_str_to_fixpoint() encodes -1.5 as (-1, 500000) in micro units.

There is no cover letter.

-- 
With Best Regards,
Andy Shevchenko


