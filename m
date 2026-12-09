Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796813033;
	b=rgmeVNpPew40gky4tVztocFSFW5b0JTD6gjYcisT+aYwjr8volim9AKDxtlF+IAUOQQt
	 NPXrA2C6hyCzI9vTOiz9X6EBBMR4zsByGIOyHETA+XGZM1O7eWBtBqtg9pbbQ4f5TP2SB
	 r0YAGFI7jnabeohBhHfRvlj8p6q5s2iz6A9ZZa+oJ8D0aCyMNunjQo1gt92F7Volh4vuU
	 TQuQgVjsRLfMQrhHV9IoVNDOr84IFeIfelUkZ6jX9DDsXpretExhThiHbfcgN1OUrAEN7
	 xRIAl7m9qxnADDIIsLbijLpkcwfVbWDm4jTWNG+PtPUGwO7kXZj2Uva83OaGjzHa7mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796813033;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=8S2Fuke/qfK/1MtFJYJj56JeCLAfWfedpXeVyLt6x/A=;
	b=dbHwAq/yTyja+BZmOWAjmUvo2ni/t3XQXG9cgipwme+zZDkk/ZeI/B1FzFxIz7v10+vV
	 7/xLbjHPMJe/FuWd9oRpaFwvDPz98jM0Kcol+Om/hqvVRhRF6ANEfmHfUpO2yI4xi0P26
	 l36gVUSRR9m7SbLqrNyx/XBsueY/u6G71JQ+rgLc1IrOWpajB/hgaeiZu3UG/skh/a4tu
	 E1+x03bA4H5tCRU8SffMp6gt7dLLkH0+zXAhl2dhlPMldjb67I6Rg5obYYsVd8VEDLncS
	 s6mZDyErIGo73FLmUiHDOXWl/4cbKlZGkYWSH4laT0j9rDIBsn1JpFbUAodezt8Ep1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Kn7bQgQX;
	arc=none smtp.remote-ip=192.198.163.6
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6903E606A31D
	for <linux-iio@vger.kernel.org>; Wed,  9 Dec 2026 10:43:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6903E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Kn7bQgQX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796813033; x=1828349033;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=fq9NbBDsBFxWsTNmvHO7IONT31aeFE6wMDP9P+a+oh4=;
  b=Kn7bQgQXz2JcFQa3rmliYophgd7AC/UJ8R+8RqGW9i49VyFlelis32DH
   /+k/l7Iwr5OfU+1yg4EVVFFUqOwkiDPF91jrB5u6UkB7ZP704wZ4Oi7/m
   qJdmjD70+TKrxSTGRg8WaDvSGvA9HinA6ZDceTU34nTSvWstJWDfWEok0
   3O+cDS9XJa01PBKfogJKqVpnI6S8hPlfCGqEVtdYutCKjbyZ8mBV09cHg
   bii6bKy8b4foz6mpfYhz4MB4zwM+sMxdH9A9/2CUa/LDvVX1uXrJJYEf9
   XIckTJtmntV3lxJtNXJl+dRcSF0e4fIVxRbqpLVENr2pW7FZ6hp0Gkw8e
   Q==;
X-CSE-ConnectionGUID: zZ5AC6B4Tv2sDW8xm1zqeQ==
X-CSE-MsgGUID: stN8MNU0TQqOP/h9+kbhQQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="78268"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="78268"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 02:43:52 -0800
X-CSE-ConnectionGUID: uVng7B8PSmKG12umw4gDNg==
X-CSE-MsgGUID: q6Fg0tLESlyREjVg+bptug==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15358182"
Received: from pgcooper-mobl3.ger.corp.intel.com (HELO localhost) ([10.245.245.67])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 02:43:50 -0800
Date: Wed, 9 Dec 2026 12:43:48 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Siratul Islam <siratul.islam@linux.dev>
Cc: Oscar Alejandro =?iso-8859-1?Q?S=E1nchez?= Lucero <aleszlucero@gmail.com>,
	Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>, linux-iio@vger.kernel.org
Subject: Re: [PATCH 1/3] iio: potentiometer: max5481: Protect DMA buffer with
 a mutex
Message-ID: <axkw5OKd6EMwQdfR@ashevche-desk.local>
References: <20261209-max5481-cleanups-v1-0-c9a76d882c65@gmail.com>
 <20261209-max5481-cleanups-v1-1-c9a76d882c65@gmail.com>
 <179680553128.4554.4944603722684073708.b4-review@b4>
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
In-Reply-To: <179680553128.4554.4944603722684073708.b4-review@b4>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Wed, Dec 09, 2026 at 02:38:51PM +0600, Siratul Islam wrote:
> > max5481_write_cmd() modifies the DMA-aligned buffer data->msg and
> > submits an SPI transfer without any serialization. Concurrent sysfs
> > writes to out_resistance0_raw or simultaneous module removal can corrupt
> > the transmitted SPI frame.

> > Add a mutex in struct max5481_data initialized via devm_mutex_init()
> > and serialize max5481_write_cmd() using guard(mutex).

This sounds like a fix, needs a Fixes tag?

...

> >  #include <linux/iio/iio.h>
> >  #include <linux/iio/sysfs.h>
> > +#include <linux/cleanup.h>
> >  #include <linux/module.h>
> > +#include <linux/mutex.h>
> >  #include <linux/property.h>
> >  #include <linux/spi/spi.h>
> While at it, move the iio specific headers a line below the general hearders

But if it's a fix, this should be addressed later on (in a separate patch).

-- 
With Best Regards,
Andy Shevchenko


