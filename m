Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796732047;
	b=hRhopumyThQFiIqKjoW/5efkvAI1mlfY4RvHjxscJQqyLCeL4v/FkO+cKGPCJS+mXWAq
	 PEEEsMAi+BU1aWH/HJtUIZew3e9yELCzlgt8w0dxaM5l64uWQGjQH/swCu3CbgzMbWLcX
	 4fYkAWRuWl6zmkFS6hpZk89TqHkwi81n13pWfKfSiSv1YBy38vTCCBO+24fmAzY5thjdc
	 g8W+yTbNfVGNSOrx/NR7QFElcsHOFPp93RsUT6Ml2ZXjCtZsDIIaSPpmiWYdb2G+WSkf0
	 gQd7cE1W1W1HviBX0uE2z7xMjk/XgDp9VbA7aB3J3VD35FZQ64g3LWRz+GZjTh/1s5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796732047;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=MUMSC0jMlv9BosmxRLXkY0fPoKC6TO9myzVQ5fD3sFE=;
	b=NHXlTsV86AzvUCwl3Y7lULqqkVcg6YSzTrknQx0p5Cy2/uhtO5GN5rxaktoCm5uCYyew
	 nLjVIr5IM4NE5FpEegXvS5RjV8IhAqlW9V/EVw9Q5fl/z35X7Mjtnly06+FqDaeCvm+fG
	 WQA705cv4ZxtrfJfeaGyKkDzAQV3hYICat0PUmEfXh64D0llIg50VkHJ0AyekMvymx9Ey
	 maoJ70hPFi2ZsKC51hWuOhiya78ZCWLG0N6BdO3GvhjwbaT6Iq67X3EezFO5kcYZ9qt39
	 d0zjvtZv04AgzCjb4KpXQgxcs0z7pLziQTwaUSSxE/u+3eGgqT9EynQU3IiRDb9FHig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UNyQaIK8;
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDDE3606A31D
	for <linux-iio@vger.kernel.org>; Tue,  8 Dec 2026 12:14:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DDDE3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UNyQaIK8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796732047; x=1828268047;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=MUMSC0jMlv9BosmxRLXkY0fPoKC6TO9myzVQ5fD3sFE=;
  b=UNyQaIK8zBg/E8+me1NxedNUpVYUu8nL7GWxbG4XkT7HVxY/VRCqQdWV
   WOPoYOXgOZZYSESvoHma9T3Cl9l6FwDbR7hzi8SRcEmcK6dPQakuSWQ6k
   8hC+FmFCKKv+usArZQ1pBAJbB9k3Vc8UybrO6UJDp1S36OI1zgkbq78Bx
   VyKvrK9dUyUTXnIdzfXN/0V5eM/qsQt967KdITnbU0MO78D+xa2Q81jE9
   1oW1gL7PwAJ3VctSCJC6WWZq6NGYUj7/dZTSV8tXHsJyeCDdvYOU/aPti
   9xkdyi4RFTT6xmnLmg/R5lo6gfESuU/KHgxEkFruIgoKFHfpUnjVrWtNi
   Q==;
X-CSE-ConnectionGUID: jbfZuIBlQv+5Uz9hw+hciw==
X-CSE-MsgGUID: q1+HhJTXQQy2VpNyTKE6qQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5693264"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5693264"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 04:14:07 -0800
X-CSE-ConnectionGUID: 4s6JmyYLQpGXF/xgs/W0SA==
X-CSE-MsgGUID: k+HZGBgyQSGEmpD5ivN4Tw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15175634"
Received: from ettammin-mobl2.ger.corp.intel.com (HELO localhost) ([10.245.244.199])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 04:14:04 -0800
Date: Tue, 8 Dec 2026 14:14:02 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Jakkapong Saksrisuwan <me@jakkapong.dev>
Cc: linux-iio@vger.kernel.org, jic23@kernel.org, dlechner@baylibre.com,
	nuno.sa@analog.com, andy@kernel.org, josua@solid-run.com,
	architanant5@gmail.com
Subject: Re: [PATCH 2/2] iio: adc: ti-ads1015: Add support for TLA2021
Message-ID: <axf0in16NpEQx_Mb@ashevche-desk.local>
References: <20261208100657.76724-1-me@jakkapong.dev>
 <20261208100657.76724-3-me@jakkapong.dev>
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
In-Reply-To: <20261208100657.76724-3-me@jakkapong.dev>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Tue, Dec 08, 2026 at 05:06:57PM +0700, Jakkapong Saksrisuwan wrote:
> The TLA2021 is the member of the TLA202x family without an input
> multiplexer and without a programmable gain amplifier. It has a single
> channel measuring AIN0 - AIN1, with a full-scale range fixed at 2.048 V.
> 
> The driver exposes only one channel at a fixed scale, and refuses any
> other scale. A "ti,gain" devicetree property asking for another range is
> treated like any other invalid gain: an error is logged and the default
> channel configuration is used.
> 
> The compatible is already in the binding and used by
> cn9132-clearfog.dts.

...

> struct ads1015_chip_data {

>  	const int			*scale;
>  	const int			scale_len;
>  	bool				has_comparator;
> +	bool				no_pga;

To me sounds like it should be inverted and called has_pga.
Yes, it will require to update all other chip info to set
it to true. But it will get the consistent field naming schema.

>  };

-- 
With Best Regards,
Andy Shevchenko


