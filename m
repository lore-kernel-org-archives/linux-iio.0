Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796718992;
	b=dve8mxUaLf0JIFvUgebTGIWBYFYye7DItcTCZSaLMqasPa68U0/a08c9lVcT/1LDnVVu
	 l7XcrENRz5aL4SNsf8UBJ7IpkRdMwtbJSby+cn6mi0QZGBzNUwDwHoIgcf80pU6jebJFm
	 tl4kmAZtDE4qq3dccaY/fFUG4oERAwoNnKAzd7Y3tbKvqGQA8ykiWXVhdYWjgzCdjuqNu
	 Q7y8gGRdZatG+wZ2oemEhCHvGbWLBKFlYgXFaORp4CNf6RYcgIIP8zWmYfhRX3/EZ4Kql
	 68x8x92kXJLziaiViSKqnLfJAhrh0rOv6LcZo9janrTK2aemv3tmXG2lgVL4zMiUhbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796718992;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=dUxRAv0yc/cYYSBEnq06PbxlBaydK9VuCfxgUqIDgg4=;
	b=ltiNG4phodtIVX9gGsb0LZd7ykoxmk87iWl27SHWIIAnkAV0N0dKbWS+zbbkppHIK8Cg
	 HM0Y2SWDVNWSWySpvemm7cxeQeNpsmK2qgbRnsH1fE5sErrt5Euk9nykl6mmnd3k46Ntn
	 KJfmeGE0j9NQkQ7wuqxsa+jfNzQx16oYg9i8eAtjG+h9L+isyxfJGVGmY7O/riOOnJv5h
	 NQaRAEu0g2gGzwU8sUupastjaG7yGCTN1T3pA7pWVSd1kEDK9oVIq520CLdsMw4KNvbRF
	 acqTfEWb9d+QF/0BlYCdvbI2GBKjk/2aNk0+3pmqbc30ohNRTzgOwSr7EKdwjuxm/5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="Yn36mTL/";
	arc=none smtp.remote-ip=198.175.65.13
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D614B606A68F;
	Tue,  8 Dec 2026 08:36:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D614B606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Yn36mTL/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796718992; x=1828254992;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=dUxRAv0yc/cYYSBEnq06PbxlBaydK9VuCfxgUqIDgg4=;
  b=Yn36mTL/m0ABctIdruqJU3FORhN12GxvRGXSYRDCaQTb01Jxewb+YXdN
   aXCnhC1+AKTJkTFVpaZVfgQBpJrZV4DqS+hAIKCO0NFY/CRrXOCfKGCot
   zgXvU6H/PowCWFBVW2CBcKN+NzAUni1xWU/VzHqUT3IrlWi0U2I40GSFd
   fVwAhww4N2kQykp0m4f2CvXUyTMPMFgk9eQGvb4n3WCqpQ9n+cRSf3YGh
   V5MuY63MGIMTUKKSjbL/6IkLNe6H81pEALVE/YDUPsyHSsstVSrWaoJaS
   s2//mEK4BNUa8f/9BL6EkQEKKF4tXHlCwz0KpRDDPljYiAaKq3Z9X+mmY
   A==;
X-CSE-ConnectionGUID: JIXAum0eQeCokmqrGjVmWQ==
X-CSE-MsgGUID: 5gdX/Y64Qzy6zeKXSlJ23A==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5566105"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5566105"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 00:36:31 -0800
X-CSE-ConnectionGUID: bK6AWzSeTW65nzMJmkkxEA==
X-CSE-MsgGUID: 6qNerpqaShaBZVaTipcudQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="14804969"
Received: from klitkey1-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.244.95])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 00:36:29 -0800
Date: Tue, 8 Dec 2026 10:36:26 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Shirong Zhao <shxzhaosr@163.com>
Cc: Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Michael Hennerich <Michael.Hennerich@analog.com>,
	Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Andy Shevchenko <andy@kernel.org>, linux-iio@vger.kernel.org,
	stable@vger.kernel.org, Arnav Kapoor <kapoorarnav43@gmail.com>
Subject: Re: [PATCH v4] iio: adc: ad7779: reject sampling frequencies below 1
 kHz
Message-ID: <axfBirnDXds74wrm@ashevche-desk.local>
References: <20261208011630.330-1-shxzhaosr@163.com>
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
In-Reply-To: <20261208011630.330-1-shxzhaosr@163.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Tue, Dec 08, 2026 at 09:16:30AM +0800, Shirong Zhao wrote:
> ad7779_set_sampling_frequency() computes freq_khz = sampling_freq /
> HZ_PER_KHZ and then divides AD7779_HIGHPOWER_DIV by freq_khz.  Only upper
> bounds are validated; there is no lower bound.  Writing a
> sampling_frequency between 0 and 999 to the attribute therefore makes
> freq_khz 0 and the following division raises a divide error in the kernel:
> 
>   dec  = div / freq_khz;
>   frac = div % freq_khz;
> 
> iio_write_channel_info() passes the parsed integer straight to
> write_raw(), so writing the attribute can trigger this.  The driver
> computes the divisor in whole kHz, so reject anything smaller than
> 1 kHz up front.

...

> static int ad7779_set_sampling_frequency(struct ad7779_state *st,

>  	if (sampling_freq > AD7779_SPIMODE_MAX_SAMP_FREQ)
>  		return -EINVAL;
>  
> +	/* freq_khz is a divisor below; it is zero for sampling_freq < 1 kHz */
> +	if (sampling_freq < (1 * HZ_PER_KHZ))
> +		return -EINVAL;

AFAICS these two can be united and actual error code upgraded to ERANGE.

	/* ...a comment for both limits... */
	if ((sampling_freq < (1 * HZ_PER_KHZ)) ||
	    (sampling_freq > AD7779_SPIMODE_MAX_SAMP_FREQ))
		return -ERANGE;

-- 
With Best Regards,
Andy Shevchenko


