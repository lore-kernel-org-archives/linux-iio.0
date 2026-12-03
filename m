Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796318479;
	b=LkT9L9ZIHpYgaCJLArJNp9RNklo2CDxuSAiTjJrWfUp+1RzsigPy2+sRLh1AT/Ssw+EQ
	 IrbXO8GgBPfa9uplXaCVb8zCnIKjnIwGXtbirOZK5PlBe0/txaWmib1+GQf5brSk0Hwi9
	 IvZ+nl8pz/Q+mP5140RyUr78OaS7ColKgMWc/s2xGkiLYKuBbIGxys7VWzq7urRRl7c/x
	 MdBeNcWEg7CyliJSIkfxzHnmhYwmPXIQE0Pgm2LNTYH3sem0KVpIdxPkAn70H88Nl0qFf
	 YH8be3mQBdGiln3MWsp6yKfh5aCStMo6FLK639BfljZ09szZ8fO/1mobZBmfWpyiCsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796318479;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=GYluJ1CEDEFzap17sogpQQN4UCc8OZqZ1JViynJ1jag=;
	b=j6dlgNdlb2lovRynR7vnM31obUfDeM0zxCRHJcBrCQq7Sb7N4Kk+aW2eN/U2S+OheiFM
	 TL/fARsKwW+CvOpDCnyZRe0t9JT3/4oc63UfuOqkClFqGSZOkhRdOyGHSFRutmyypu65W
	 1+VykPigMvIgBLYJ/p6CI8CHnAT8EuRD9hH4YRyOHqPHHI3EVQfniMWuUdkrHGouDN31U
	 wpPa7s7ggLssHzuQH+dfytjo7PzRz7IwgDOPiVbYUQOCP4srCs2ULJzXOM4me1fKWEDBF
	 Sk8ha6+e40LCt9/ATBWdTAkbq22BsJFlM2SW1c6ZQpG1d8PKPbvtafGYMM4lHyc2KTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CHgQDNiH;
	arc=none smtp.remote-ip=192.198.163.6
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 345B6606A685;
	Thu,  3 Dec 2026 17:21:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 345B6606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CHgQDNiH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796318479; x=1827854479;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=7Vf7FDpjAEZDcIAO6AIYaI6GBOUqJSIxagrf3x2O9vc=;
  b=CHgQDNiH508nkSgbpB9cHY0VrD1wIpmYwDHy/AvjgXgTDjBM9ZB8Ywo+
   B9HlJ/nlZcxbajlbaZ52OXY+cx9kmqK6sSKXpo4oRltLAPg75nZlGenrS
   8rpRa0I1HjdGw6+XfK0BVxsaQDUlD124uRudnbQVI7fipVwQ+V+ZC1r+Q
   hXFJa3KKZ1CPnO+9Da3HKNVo4xuS18zCasYEdlAxGYLfDmU3o0dt8NCWv
   OeDWh/iE60ZDWg3J0xNhHed2w/V+jnyc7S2b/UTeRGrK1YvScsepH8SmC
   VjNEPK7UfpIAhvaN3KFBXEH1NwDNeyyN+ob9As+f72Mb4pgRC7ZZ6YC/l
   w==;
X-CSE-ConnectionGUID: dUAxqEq7RZiQdSbgVn7TyA==
X-CSE-MsgGUID: VtwLBEqmSvaI7mFlXhH6nQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5220"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5220"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 09:21:18 -0800
X-CSE-ConnectionGUID: rmEDlKH2T9GXbWqcTkHqHQ==
X-CSE-MsgGUID: iwer2uzaSJuUMp5uvA9x9w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="13866887"
Received: from inaky-mobl1.amr.corp.intel.com (HELO localhost) ([10.245.244.115])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 09:21:14 -0800
Date: Thu, 3 Dec 2026 19:21:12 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Janani Sunil <janani.sunil@analog.com>
Cc: Marcelo Schmitt <marcelo.schmitt@analog.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Michael Hennerich <Michael.Hennerich@analog.com>,
	Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Ana-Maria Cusco <ana-maria.cusco@analog.com>,
	Conor Dooley <conor.dooley@microchip.com>,
	linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux@analog.com, devicetree@vger.kernel.org,
	Janani Sunil <jananisunil.dev@gmail.com>
Subject: Re: [PATCH 16/18] iio: adc: ad4170-4: Drop ad4170_iout_pin_tbl
Message-ID: <axGlCCTe6ZPLPIy-@ashevche-desk.local>
References: <20261203-ad419x-release-v1-0-18578ab50524@analog.com>
 <20261203-ad419x-release-v1-16-18578ab50524@analog.com>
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
In-Reply-To: <20261203-ad419x-release-v1-16-18578ab50524@analog.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Thu, Dec 03, 2026 at 04:19:56PM +0100, Janani Sunil wrote:
> The valid CURRENT_SOURCEn I_OUT_PIN values are the analog input pins and
> GPIO0 to GPIO3, which are two contiguous ranges. Check them directly
> instead of looking the pin up in a table listing every value, and check
> the pin availability in the same branch that identifies the pin type.
> 
> This prepares for devices with a different number of analog input pins,
> for which a fixed table of valid pins would no longer fit.
> 
> No functional change intended.

...

> +	} else if (in_range(pin, AD4170_CURRENT_SRC_I_OUT_PIN_GPIO(0),
> +			    AD4170_NUM_GPIO_PINS)) {

While works in this case in_range() doesn't make code read better.
I think traditional two-way comparison is preferred.

...

>  		unsigned int gpio = pin - AD4170_CURRENT_SRC_I_OUT_PIN_GPIO(0);
>  
>  		if (st->gpio_fn[gpio] != AD4170_GPIO_UNASSIGNED)

>  		st->gpio_fn[gpio] |= AD4170_GPIO_AC_EXCITATION;
> +		return 0;
>  	}
>  
> -	return 0;
> +	return dev_err_probe(dev, -EINVAL, "Invalid excitation pin: %u\n", pin);

Can you rearrange the code to return an error from inside the branch?

-- 
With Best Regards,
Andy Shevchenko


