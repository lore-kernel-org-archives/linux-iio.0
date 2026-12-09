Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796814688;
	b=zwwu49cVENjV/5QCNr4LzJhxTgDDQph81EapQGBdNWMMIzhc++49nvZPx0jl5NMTyChj
	 gvXil1Fsav42PXObubpZK6sCWD/+4NVFGr2/oF+p6uJ8jEwxZPmbiyYovm2UYgNGMRZDK
	 oLpHwnOQ/BMHEddU2mnisgtykSFZHZ9ASHT+8o+mY0Jf9DcDXJJJgfzUSs1QsctT2yPcH
	 97pPspdEpZDNt2fWkeplpNzTtRQ+xNewL0z1sTZogndo1sqE2XMS3048sCSRE4C03156u
	 pxqkX4agIRDrwJomg1GdSk4JpSdEUtiqoXE6T3MnsyN9sjtG/gAnQNkYix55cdbj2Iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796814688;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=76fdsU6hn7bLq3Mokrnll+B9dL+HBT8lqGUVdwrvges=;
	b=vZP6oUSnyiXoVvvobfSaweoaloZQaYACErYpFWM6nC/zjYyeX3ufGz+Z9aZn3r/WuAhz
	 ispvQiQ0Pf5fiAZhZde71GIkh2qQyIzUT+1QTx72Q8mUKCOpRHBO0PBjbjVytDsS2ZJfQ
	 oOhLvZgr9wXSJWVcxdQg9phuYQKwbgAjuto0P4xgs4lDlrkfvUQD6QcshWP7781qrihLE
	 vblm5HTgZ2WTeE14hsTFZ0FEnuEch7rkW+lArnEjrhlGhDK2cK0bfIrDsdwzuUVojkiz6
	 9vbXVTl6avaOkhdkIWbsMC8m8WVE99jSUBQvt9MPYpIgIK4oWAr98IY1B0JR3CzlIhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CtMsDZv+;
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2914F606A31D
	for <linux-iio@vger.kernel.org>; Wed,  9 Dec 2026 11:11:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2914F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CtMsDZv+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796814689; x=1828350689;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=76fdsU6hn7bLq3Mokrnll+B9dL+HBT8lqGUVdwrvges=;
  b=CtMsDZv+EimlAvtKdrZgkbJ2qria3/wWvtsYPu7KhE73hlwoT1PPmD9M
   tY2UPnXjoafLGNZ2Iwcp3wF+R19vwS1EYMXGVoMTFBrzfPxYv5JzfNmn9
   9Dr3pbjm5jLuzyzjrlJoDMIVPCkUOAejPGMeX9A76v0dX+XfXQrFNDtSj
   eSdNvcXorMJaHM+A/LjqkJonNx1UQ2SDvYlig8KtUgRlGmRfIjlsWRSvJ
   2NZquPe/ASHUgtKi2s9+byuaXT0ltaqLHgKHwBNma1BmzqJcd+cr1Tihq
   0wEOZCZwlsenwSgB/geEIFG0gSb0SQINWBOCNy3mkxOPgDYZUrtk5Od+I
   w==;
X-CSE-ConnectionGUID: PaVhj5EzQGGR9UHc5tfypw==
X-CSE-MsgGUID: vRlcCFhlQma/zmHi6WSVZA==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5804307"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5804307"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 03:10:25 -0800
X-CSE-ConnectionGUID: aLVfUxDkRf6+86bbkQEa8A==
X-CSE-MsgGUID: KQ/VGfBeRBCscUwbhuPOaA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15347713"
Received: from pgcooper-mobl3.ger.corp.intel.com (HELO localhost) ([10.245.245.67])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 03:10:22 -0800
Date: Wed, 9 Dec 2026 13:10:20 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Andre Sciarra Goncalves <andrescgoncalves@gmail.com>
Cc: Matteo Martelli <matteomartelli3@gmail.com>,
	Jonathan Cameron <jic23@kernel.org>, linux-iio@vger.kernel.org,
	Andy Shevchenko <andy@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Victor Duicu <victor.duicu@microchip.com>
Subject: Re: [PATCH v2] iio: adc: pac1921: Reject negative fractional shunt
 resistance
Message-ID: <axk3HIqFhBxSOJTF@ashevche-desk.local>
References: <20261208235550.58780-1-andrescgoncalves@gmail.com>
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
In-Reply-To: <20261208235550.58780-1-andrescgoncalves@gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Tue, Dec 08, 2026 at 08:55:50PM -0300, Andre Sciarra Goncalves wrote:
> pac1921_write_shunt_resistor() already rejects values with a negative
> integer part. It still accepts values with a zero integer part and a
> negative fractional part, such as -0.120 ohms. This results in
> negative current and power scales.
> 
> The scale calculation (pac1921_calc_scale()) uses the shunt resistance
> in micro-ohms as an int divisor, so the value must be greater than zero
> and fit in an int. Compute it as an s64 and reject non-positive values
> and values above INT_MAX before storing it.
> 
> Tested in x86_64 QEMU with i2c-stub. Verified that negative values
> and zero are rejected, that 2147.483647 ohms is accepted, and that
> 2147.483648 ohms is rejected without changing the shunt or scales.

...

>  {
>  	struct pac1921_priv *priv = iio_priv(indio_dev);
> -	u32 rshunt_uohm;
> +	s64 rshunt_uohm;
>  	int val, val_fract;
>  	int ret;

While at it, preserve reversed xmas tree order.
Also, take a chance to move to properly spelled SI suffix, id est uOhm.
(Yes, this will require one more line to change, but that's fine.)

	struct pac1921_priv *priv = iio_priv(indio_dev);
	int val, val_fract;
	s64 rshunt_uOhm;
	int ret;

...

> +	rshunt_uohm = (s64)val * (s64)MICRO + val_fract;

Second casting is not required.

> -	rshunt_uohm = val * MICRO + val_fract;
> +	/* The scale calculation uses the shunt resistance as an int divisor. */

The style used in the driver is without period for single-line comments.

> +	if (rshunt_uohm <= 0 || rshunt_uohm > INT_MAX)
> +		return -EINVAL;

ERANGE

And I would split the comparison to 0

	/* This check validates the shunt is not zero */
	if (!val && !val_fract)
		return -EINVAL;

	rshunt_uOhm = (s64)val * MICRO + val_fract;

	/*
	 * The scale calculation uses the shunt resistance as a positive
	 * integer divisor.
	 */
	if (rshunt_uOhm < 0 || rshunt_uOhm > INT_MAX)
		return -ERANGE;


-- 
With Best Regards,
Andy Shevchenko


