Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796661418;
	b=1uo/Xq2taWDVvrfZCQWJXMBYRJ3+J9/9cl5zdzS0K2IEPaGrSdCW2GLTTJjgD/s5KNxT
	 6S+fdHjVoXIgb834KEDV5huGZufxfuALzCe1hVhiulQoO/L/7MD56o78fSUKYea+NoIdr
	 tT0gEj3wPXU9cGc2GLQSMqbhP/QsqUV5d/qJR2+ZG/D4WpV5CDC74yvetfU1zKWE7bgJ+
	 6JUT0B5CSdj/1N/v82HIHg8By7HaCW4K9R6oEA3DxiAhVIxjGzO7rsxc6sK8u2Mp+hkXf
	 dwHuaf1+TGw6FveiqodHUonrMonTOYRkoP3R8d8xw6g+H1L1XdNl4RkO/px+V4kvfww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796661418;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=VVXL6SQ2cITIEFzDSGazAQX2qvFkzf0isGDoSIf8Jps=;
	b=UN/o87XamIDBosLwQs0zUL7qSgLnNx4k8GxiQVojzFGp02gmo64dJGdM6S9c556OTmnW
	 lKuSIuPAYiOCnGAPi+qXR3ywxOKoxD1l5af6ZyqJ46y7W9FM0FeHpqgu3QOPmGrIu2CgH
	 B+szYqUkav5uRlmL8QYYSs+6R33xLNyA4Gz6LFQJn9o1TujdJJ6ZFXKcqYMOpoJ07FLmU
	 Udk6GtgYGLgyrwu8Wf45BJo7azwX91tJrHRDYWqwukj4FgWwgpMbZdLezzkEhHqyrm3jl
	 wxN0CyKo7e9SlVoyxF+OQvsMmjxmC/QoqLLrHA5QfJjnerTPti6zeMDP/dTU91E3loA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VemRRJio;
	arc=none smtp.remote-ip=192.198.163.13
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23249606A31F;
	Mon,  7 Dec 2026 16:36:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23249606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VemRRJio
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796661418; x=1828197418;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=VVXL6SQ2cITIEFzDSGazAQX2qvFkzf0isGDoSIf8Jps=;
  b=VemRRJioBQQVDR5cIFz7lBAU/Khl4/pXnYeBd+FCSMlFVKwRGCoS9IHp
   HaaPHqiLj8hAtd9JJOZci/UqY+RKp1NK6mtWyufLdJspYXVMW350pDyor
   Ht7dSkltYFwb1znHK/PXscp8BlrwylxC5dyw2ZCL9qXCi5I2seSJ1+SEm
   OVKrjWBbMprbu7Vl+aCtTF4s8dzjLYP6dDznJbaHcbCJZ+BqErgDf4dhe
   sFLsoDC+xpcWI5v3z6sZZma+Zwg5ZA2r63Ki54XPMWXZynDsGBVD9xQ8o
   MAP1QCmvKSBX+cOMR/4Bd8yopXJoEggCEW61KtmXlc7Vpk5fXC/1SKk3g
   A==;
X-CSE-ConnectionGUID: M/zuBEjRTFWeZue3hb3n5A==
X-CSE-MsgGUID: LX2pknABTs67M4940VZwOg==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5557184"
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="5557184"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 08:36:58 -0800
X-CSE-ConnectionGUID: ds50ECttR5i7urf7X6xYDQ==
X-CSE-MsgGUID: Q2Kr4VWNSla9XjueibwiOg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="14539808"
Received: from carterle-desk.ger.corp.intel.com (HELO localhost) ([10.245.245.251])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 08:36:55 -0800
Date: Mon, 7 Dec 2026 18:36:52 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: aurelie.fontaine@tdk.com
Cc: Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, linux-iio@vger.kernel.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 6/6] iio: magnetometer: ict1531x: add magnetic reset
Message-ID: <axbgpNetXmNW00Tn@ashevche-desk.local>
References: <20261207-iio-mag-ict1531x-v1-0-e64942d73e49@tdk.com>
 <20261207-iio-mag-ict1531x-v1-6-e64942d73e49@tdk.com>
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
In-Reply-To: <20261207-iio-mag-ict1531x-v1-6-e64942d73e49@tdk.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Mon, Dec 07, 2026 at 03:17:14PM +0100, Aurelie Fontaine via B4 Relay wrote:
> 
> Enable new ICT-1531x attribute magnetic reset to set MRM mode
> and trigger a magnetic reset of the TMR sensor element with a
> pulsed current.

...

> +static ssize_t magnetic_reset_store(struct device *dev, struct device_attribute *attr,
> +				    const char *buf, size_t len)
> +{
> +	struct iio_dev *indio_dev = dev_to_iio_dev(dev);
> +	struct ict1531x_state *st = iio_priv(indio_dev);
> +	bool mag_reset;
> +	int ret;
> +
> +	if (kstrtobool(buf, &mag_reset) || !mag_reset)
> +		return -EINVAL;

Don't shadow error code without justification.

> +	guard(mutex)(&st->lock);
> +
> +	ret = ict1531x_do_mrm(st);
> +	if (ret)
> +		return ret;
> +
> +	if (iio_buffer_enabled(indio_dev) && st->odr >= 0) {
> +		ret = ict1531x_start_pulsed(st);
> +		if (ret)
> +			return ret;
> +		/* init frame count for ignoring 1st value */
> +		st->frame_cnt = -1;
> +	}

> +	return ret ? ret : len;

Copy'n'paste without thinking of guard()(). Or leftover before guard()().

> +}

...

>  /* do not advertise 320Hz because it is not possible with single measurement */
>  static IIO_CONST_ATTR_SAMP_FREQ_AVAIL("0 5 10 20 50 100 200");
>  static IIO_DEV_ATTR_SAMP_FREQ(0644, ict1531x_samp_freq_show, ict1531x_samp_freq_store);

> +static IIO_DEVICE_ATTR_WO(magnetic_reset, 0);

Add this closer to the callback implementations.

-- 
With Best Regards,
Andy Shevchenko


