Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796296767;
	b=McCt/BTKauUd+ThnVWtdb1nWEgUAYRNsDkFKlNGAMjgK/b2ZYdBi6bioWZeOzgwTNb73
	 hEBbI6+iocEKw7PQrSTvSs6p8QxMM4jbslJ9/X5W5sMvp/1WxY8tnndUB8pWG4bt+WJ+L
	 jEuOoJ9xD5RMzDK1YTn2jvBouOOb5RhWGrFUDYJGVqkgR+mjw5sWJKyHYTPbrsQAqjdxp
	 opKyT7c0BEOPc8Kvs5Ho17lXP1qZqSTP3u/w/HBb96nN0As3bZIAdAf5GZtigV6YDklz2
	 alyBRezN4tijiNBg/wGW6Or1Go6V+3UcZtbEu5U54gmxaRqOLD4kyk0ZWC6x7DP7pAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796296767;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=0FEcoEF+iUBvsRK+dEyGuntwv9F2YGttvE0yh7GUs7w=;
	b=4gcv9wVj9QGAK/BQXXpPFq63Rqpv7SUCEZ1IzfRDUSYAQqz/6AVY3lZ/cHa0PwSmGFTh
	 Pud56FtbA/KyUK0o1yvG2pYX6TUL2LZ5mu1Z+WLuJzfcCaStUWl67wHcggrYEnqXncTFn
	 8JB5r0XB0oai6psvYCxqkOkkN5mX0V4AZsxj6I+h61nHatM1hX5WIetm6g8guqfR0m8sV
	 axyB+IlQYlDOl1uxMONHhYdkw1YHvZxvHHU24eLYazu4oF/+4mL1o2TzMMcGd9I5QxMmm
	 FlDM3b911wIMbWaNIj1YwwGMGBGpSD8RJzekqh+fELT7sT4Ox6n+DTxTxh+VcVOlgoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=havsrsAd;
	arc=none smtp.remote-ip=192.198.163.13
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAE30606A322;
	Thu,  3 Dec 2026 11:19:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BAE30606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=havsrsAd
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796296767; x=1827832767;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=0FEcoEF+iUBvsRK+dEyGuntwv9F2YGttvE0yh7GUs7w=;
  b=havsrsAdPAeFFz3dTUmaHL+zHcbkAsN/VdNGat756iRY4dTX3oWlRq79
   RH4Api8CsfsBxujtNYzUlpHWhLoq3TTk1s2J7agz0YdD/vjigE28m/BuP
   VbR+j7Zye6b+G3J/fIfAQrIIsfez3Ec52G+YoCo90vAYqvSNqVfx/pMXa
   +3Z4dkSuYsU8UtHBpbyQvtmyzXZ2kuunCyQFqtqYYtjGKi++toVd+sYYl
   VLYrzSE5kCkYwDcNngZrtH1KDETOG8wn3+G2Rdu3o/lMLOfQse1WxkfY1
   6HHrQRW7Y/0CjJlbXwU4vD2AeUv/JYI8WB30ORRGmDYLHoG09g6VwJJje
   A==;
X-CSE-ConnectionGUID: cwu6b3gpRqqIPAhaCIPjPg==
X-CSE-MsgGUID: ApOK5GkBQOyWSoU8D/Dogw==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5224010"
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="5224010"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 03:19:26 -0800
X-CSE-ConnectionGUID: xbOqYq70SUCUUMlNaD8Klg==
X-CSE-MsgGUID: KuD5r13PSfmHxuzZNzk5eQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="13923910"
Received: from inaky-mobl1.amr.corp.intel.com (HELO localhost) ([10.245.244.115])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 03:19:25 -0800
Date: Thu, 3 Dec 2026 13:19:22 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Lin Tzu Yang <rongh7426@gmail.com>
Cc: Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>, linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] iio: dummy: free the sw device on configfs release
Message-ID: <axFQOkZurmA-2USI@ashevche-desk.local>
References: <20261202101313.944902-1-rongh7426@gmail.com>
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
In-Reply-To: <20261202101313.944902-1-rongh7426@gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Wed, Dec 02, 2026 at 06:13:13PM +0800, Lin Tzu Yang wrote:
> iio_dummy_probe() allocates the struct iio_sw_device that embeds the
> configfs group of a dummy device, but nothing frees it:
> iio_dummy_remove() frees the iio_dev only, and iio_dummy_type has no
> ->release(). Every mkdir/rmdir of a directory under
> /sys/kernel/config/iio/devices/dummy/ leaks it.
> 
> Free it from the ->release() callback of the config_item_type, which
> configfs calls when the last reference to the item is dropped, as
> commit 8fb20cdf9c86 ("iio: trigger: free hrtimer and loop triggers on
> configfs release") does for the software triggers.

Sounds correct to me.
Reviewed-by: Andy Shevchenko <andriy.shevchenko@intel.com>

-- 
With Best Regards,
Andy Shevchenko


