Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797074351;
	b=qDOi1USmiuNZcM+N7YcS7dVSqxTgIsAsXfk6DsAoe6YeSltb/4gRLg9clBdT54PK8B7q
	 Lbys+jVOaXt6ICE6YtseDxgYkXBltc/ZkR3JmwRoyZL63q7C8VJfckeo4ZsGhVH0lkpYk
	 Y/kmlX4fg2vHibZJMRCtrn/DFY13eHHehln1ebkka96GTaDQ4oVeI6cOPFX6h9ZecFsw0
	 CF+pOo5CBG/TfW3uFBKvn6OYYeHLHDMSA5HKdCo5jSEEy1DoK52vAjQIF9qETyvO3O9qy
	 X3/927VjPOhnVgMsb3ePQUmtuPTs34YNwwGVZ5dQwp2ys0R45jIJqxKlIw5TVym77Uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797074351;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=dJWecob1AZFjEMcEfOwWzSYU9ugNZdAo1C0cA6aBiF8=;
	b=CrNPuefNpmUb9BxyQsSXwa4BjFjltrF53g+B8galfqLrAiMxU+soA2vKHzUEdNhRcATO
	 YK2abqZyVAwKra7evQtktAkouqvbzLEe+WZPMNgfIRL80mNJcswugCrre3QT5OEC+dUDw
	 LBoQUx1e8WOJem08mV4wJQbx/QICkkxt2Gj4Gmcjq0ZyZGe6wopKUXGQer4YHwJJEjiTZ
	 6bN4LnVpchnh0bEqvZKFwIRBuiT8m3TwxX391FUDVgDr3ut443cPgiCwaHniMWQkFscZC
	 Fpgo0iNKtqb/0NuBohSGMiPE1u/ewfuqHkjDWRHFnm+dRGTNz4SMb/dUvYX6VaNeFvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fmz0xhDg;
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 829A2606A31A
	for <linux-iio@vger.kernel.org>; Sat, 12 Dec 2026 11:19:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 829A2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fmz0xhDg
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797074351; x=1828610351;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=dJWecob1AZFjEMcEfOwWzSYU9ugNZdAo1C0cA6aBiF8=;
  b=fmz0xhDgp8KuGzhMAIZF487LOEovfGNjqdp+qmpESwVbNIoQg0kmOPp1
   P9eaHnkjncm3BgFbBKE7l2/LwQRYEGPAlPJm2E9psrylpRd0x5jBs0Ngy
   c9u+18xC2/3HXpr/9OmGLTFtZ0gQm9gCih2INz6ocSf1BlQNaMK39fLGz
   gRCP2tNIt10Fh+ELQpnNXLwEJQ6q1gpXTfobjXCrs3/KvUE8lcFZUSSo8
   dXf6X7bzLl8AvPwSwFGcLYybwqnvY87bsmgLM1DjUZBmKAoDLDvepUVj9
   9WK9kfEVIRE5ZLfhDFcGa77QMKxq+s/H7VkEuo5KiJJTKsUGXJlcZPX7T
   Q==;
X-CSE-ConnectionGUID: nCiuFwjhTOu90sBGYXpfsw==
X-CSE-MsgGUID: zwnFVdsIQ12SFjub3RMlQw==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="6080062"
X-IronPort-AV: E=Sophos;i="6.29,96,1794902400"; 
   d="scan'208";a="6080062"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 12 Dec 2026 03:19:10 -0800
X-CSE-ConnectionGUID: goeUd8eTSGy8jfTBUjGuOA==
X-CSE-MsgGUID: 8RnrxU7qT56a6xWJSRCz9Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,96,1794902400"; 
   d="scan'208";a="7606225"
Received: from ettammin-mobl3.ger.corp.intel.com (HELO localhost) ([10.245.245.48])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 12 Dec 2026 03:19:08 -0800
Date: Sat, 12 Dec 2026 13:19:05 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Andre Sciarra Goncalves <andrescgoncalves@gmail.com>
Cc: Matteo Martelli <matteomartelli3@gmail.com>,
	Jonathan Cameron <jic23@kernel.org>, linux-iio@vger.kernel.org,
	Andy Shevchenko <andy@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Victor Duicu <victor.duicu@microchip.com>
Subject: Re: [PATCH v3] iio: adc: pac1921: Reject negative fractional shunt
 resistance
Message-ID: <ax0tqahWSC1V16i9@ashevche-desk.local>
References: <20261209235109.34360-1-andrescgoncalves@gmail.com>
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
In-Reply-To: <20261209235109.34360-1-andrescgoncalves@gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Wed, Dec 09, 2026 at 08:51:09PM -0300, Andre Sciarra Goncalves wrote:
> pac1921_write_shunt_resistor() already rejects values with a negative
> integer part. It still accepts values with a zero integer part and a
> negative fractional part, such as -0.120 ohms. This results in
> negative current and power scales.
> 
> The scale calculation (pac1921_calc_scale()) uses the shunt resistance
> in micro-ohms as an int divisor, so the value must be greater than zero
> and fit in an int. Keep returning -EINVAL for zero. Store the computed
> resistance in an s64 and return -ERANGE for negative values or values
> above INT_MAX.
> 
> Tested in x86_64 QEMU with i2c-stub. Zero is rejected with EINVAL,
> while -1, -0.120 and 2147.483648 ohms are rejected with ERANGE.
> The rejected writes leave the shunt and scales unchanged.
> Values of 0.000001, 0.120 and 2147.483647 ohms are accepted.

Yep, now it looks good enough, thanks!
Reviewed-by: Andy Shevchenko <andriy.shevchenko@intel.com>

-- 
With Best Regards,
Andy Shevchenko


