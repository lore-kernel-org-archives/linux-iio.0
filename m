Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796896566;
	b=yD8jRLaVlLPYF6/Vv9D+/3WYnZ6E/mhQMVmM34e88gRiCMTQeShCf2fOeC2PC3RNjOvZ
	 Mp7nxWSix6al2w8ZBabRt/m1lOSFILO7ukQrH5NCGP+592ZWr6Wycvr//I6UfSyckDFaf
	 igkOlmk4iqveih2nlhuJ4ldLQu9mSedjjdWyoMvgYaGhbLvSFNdFgjpXv8Mkqwr2vtU7S
	 6FBOLb50jkuierU/5KmQho8/pfJqzAz2LbGAvzO7SEuEtqtGqsY2MsOEcV6MSJNo2oK+G
	 SpDovJeqZOU03Wtd39Ofp6ZZF8mO9Qm/NfQQse4WTWX+kBp5L3hipkrA0VvJ1HkilvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796896566;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=JxG6yXCSclSbcHJBb5AzEGUdTW2CNUYkPHM5FUr8crM=;
	b=dpAbRvbUMkOM6a+uPDg9jP3qHM4uno0z0Yn22MXhWaNmIIMoFhvaeyZiB5DgH04oL7dE
	 34q/fdxt/6V7Lv2YG83PblOo5C59fNo6Ra7Rr4f238sHp003ATL6gzFPOK1nipVWZZLQ2
	 zwDC5zcqKZaf4EmacIwJNM6lRKIXHn3M6Wrkct+KZTTVJwBXj0I6t6R196yfpYpbuOJ57
	 ofBix5yIhcDhXc+kxhWpXKJhzKm9HdSw7Udga1C64zmu7A814453Jlhrwe6kf5AFUsKXf
	 2kFgZBzx8RxQCBXLl9qw3tRirIBTvzAHzUPiwXM2HxKBLPSP+h+r4vluUr5yqAmFb3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SRZ+igdV;
	arc=none smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98207606A31A;
	Thu, 10 Dec 2026 09:56:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98207606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SRZ+igdV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796896566; x=1828432566;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=JxG6yXCSclSbcHJBb5AzEGUdTW2CNUYkPHM5FUr8crM=;
  b=SRZ+igdVfyjCD894vFaXbNZjc8d0hN4WwZDFZsSfYj0BD52yW8KtBw2D
   ZYRfsMNCfCLqIaXVhFs+F9jF/OobanQpjJ4tPDZA/Yjm6OSGUr4LUfVje
   MeKxxhkqkhT0nzCO1OfDBfuJquyMq1PjCmwXXfhghd9bFlPXRJLjW14GZ
   uKtmJALlWHuFnjYLq7O3qy40kAoc6qVLu8eoLGCkGSgPR1UQMMBlXdSXE
   jNAMytfQwsONYuU8aPnKtb2I9/dyyuu6BIk8rTefqH3OQp9iOeDdgjXCH
   GMwMMaxY7lbOy05R6fKDFjBYHmUzh0biM5gWL+vMWd2I0cj4qtNgzSWdA
   A==;
X-CSE-ConnectionGUID: CHpCji5ZSLOC0xXcZXqafw==
X-CSE-MsgGUID: Gcb10nsxS+S727DQC7Pr3Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5908738"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5908738"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 01:56:05 -0800
X-CSE-ConnectionGUID: MOlLfGJzRRuuRkIX2PB49w==
X-CSE-MsgGUID: JPo9NzK4RVyzISeT8V/TFQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="7033108"
Received: from alekseim-mobl.ger.corp.intel.com (HELO localhost) ([10.245.245.253])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 01:56:02 -0800
Date: Thu, 10 Dec 2026 11:55:59 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Janani Sunil <janani.sunil@analog.com>
Cc: Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Michael Hennerich <Michael.Hennerich@analog.com>,
	Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Andy Shevchenko <andy@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>, linux@analog.com,
	linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org, Janani Sunil <jananisunil.dev@gmail.com>
Subject: Re: [PATCH 3/3] Documentation: ABI: Document AD7768 modulator
 frequency
Message-ID: <axp3L0NTRAuRQZOW@ashevche-desk.local>
References: <20261209-ad7768-power-mode-v1-0-0489ab11896d@analog.com>
 <20261209-ad7768-power-mode-v1-3-0489ab11896d@analog.com>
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
In-Reply-To: <20261209-ad7768-power-mode-v1-3-0489ab11896d@analog.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Wed, Dec 09, 2026 at 02:45:51PM +0100, Janani Sunil wrote:
> Document the device-wide modulator-frequency controls, their
> relationship to power mode and per-channel sampling frequency, and the
> decimation-preserving update behavior.

...

> +What:		/sys/bus/iio/devices/iio:deviceX/modulator_frequency
> +KernelVersion:	7.4

This boat sailed a long time ago. Minimum you can have is 7.6 here.

-- 
With Best Regards,
Andy Shevchenko


