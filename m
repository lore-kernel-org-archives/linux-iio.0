Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796120860;
	b=3JqbyOh4M0GPfsQmqNcDNgeiUNxVCYHWqXQCmjme+Htuc5Ro+tQZcepGah7Q6nR7ufvg
	 1IwQzDlWXIXqVNDxEdQMtzF8eMAcgo99xm/1mEtGmuwUZrchPdGahvVsbaij0QMNkPH3a
	 G3iOMLjWwSgeXmOe3+7xDkvYWK/xT4J1IUQUA7HiTIfU6YU1QMNvteg7PXvlaEhwXj4bo
	 R3pyTlTr7Kd/r/AWnvUoWyAa7EnkC1R0HhbG165FGqd1veB1k4ZuWXk+YDqiqAYTKKIek
	 oLQw5Zq6qTIcD+7VcGUvFw35aUxw3bExMOFJfI9f5m91qglfAshgJnMYubFGUizm0cQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796120860;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=O0uP1GOUg4sEiOxG4IC/AeJaecqgcT3oZ/N8KX4dSzA=;
	b=X83SOE71SiYaiyf35Xj9V2rvoENzUiwmu/E5vg1Uqy6BjxXtKEd9L8IBru8y7WxxKavb
	 6xRhEdtzV2hxPU/vTDeYPon/jbs/0DtehJc8m99I9DC/F2diCbJJRG3Z2bI3+PMWv97Ob
	 QoZ0R9j8302Bq3yOB8bRpKL/cRy7UaVjDDstEE1SSgGwP0VDPcDyu+faQRaYe31NjmW/v
	 ibbq3aNH/zBboeak7A9a8XQfbfHfcI+//0ZfhC3OHgwRnL7+nBkSeb/qWfnt5y88dOUHo
	 Vzn9KhcD2pbLfrI1VNG+iBvuJ1D6VxfoQ6p54eMRNtZkrGJB5b6LqlLXkGhmoYduHzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ceRgVDjs;
	arc=none smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68C32606A31A
	for <linux-iio@vger.kernel.org>; Tue,  1 Dec 2026 10:27:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68C32606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ceRgVDjs
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796120860; x=1827656860;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=O0uP1GOUg4sEiOxG4IC/AeJaecqgcT3oZ/N8KX4dSzA=;
  b=ceRgVDjs5sylbydz8Nk06G/tvbWM2p9OYe55Z7oCvvPNkcdDgAHMaogS
   B1XepoOyTN79nwFZJcXGl0jpsm5KacxJosZzvA2IsfhhiD8d9C9ZeJzkF
   3fbbKAEZHDLQs0KpuD0QANITgk5st01j7jbFg18sgX4oetRaNo++zMbwW
   32OuxKUsBZ5o4KpHW4/3tAR9QrI8OZf+desOIWxrStrOYA3zBuETxPYsy
   QLehVvIZzXmTjHY0M0EtnqS3OkVmZif9kE3ZyvIUFBbJdBiMWTst3Fx17
   YKyNCI2vIJ7mfYAeRs7mKV4U+n4aBJcCce7ylzGG7j4ec6f8TROk+IEel
   g==;
X-CSE-ConnectionGUID: Xu9QRHlWSkeiTlCOnl4Isw==
X-CSE-MsgGUID: p9OSyPkcT562MA+Q1JDddg==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4990321"
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="4990321"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 02:27:39 -0800
X-CSE-ConnectionGUID: reQOW35fQf+fKbyaXvZrDA==
X-CSE-MsgGUID: hpVBv7DpSbGK4gXzTcoq2w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="14935716"
Received: from conormcd-mobl2.ger.corp.intel.com (HELO localhost) ([10.245.245.17])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 02:27:36 -0800
Date: Tue, 1 Dec 2026 12:27:34 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: hexin@hexin.host
Cc: linux-iio@vger.kernel.org,
	Michael Hennerich <Michael.Hennerich@analog.com>,
	Puranjay Mohan <puranjay@kernel.org>,
	Marcelo Schmitt <marcelo.schmitt@analog.com>,
	Antoniu Miclaus <antoniu.miclaus@analog.com>,
	Ramona Gradinariu <ramona.gradinariu@analog.com>,
	Petre Rodan <petre.rodan@subdimension.ro>,
	Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>, linux@analog.com
Subject: Re: [PATCH v2 00/18] iio: accel: add mount matrix support to 18
 accelerometer drivers
Message-ID: <aw6hFoXfVr_Up1ab@ashevche-desk.local>
References: <20261130-work-v2-0-9eccecc71702@hexin.host>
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
In-Reply-To: <20261130-work-v2-0-9eccecc71702@hexin.host>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Mon, Nov 30, 2026 at 02:29:29PM +0800, He Xin via B4 Relay wrote:
> These drivers ignore the "mount-matrix" property that other accelerometer
> drivers already honour, so userspace gets raw sensor axes on any board
> whose sensor is not mounted axis-aligned with the display.  A udev/hwdb
> override does not cover it either: it keys off the sensor modalias and
> DMI, which do not tell such boards apart.

So, have you tested all of them? What the hardware platforms have been tested?

> Each patch is mechanical and independent: store the matrix in the driver's
> private data, add an IIO_MOUNT_MATRIX() ext_info entry to the accelerometer
> channels, and read the property once in probe.
> 
> One behaviour change: a board whose firmware describes a matrix with the
> wrong number of entries now fails to probe with -EINVAL instead of being
> ignored, which is what the drivers that already support the property do.
> 
> Not converted here, because the change would not have the same shape:
> adis16201, adis16209 and sca3000 list their channels as array literals,
> adxl313_core and fxls8962af-core keep the probe in the bus wrappers, and
> mma9551/mma9553 differ in both.  hid-sensor-accel-3d, ssp_accel_sensor and
> cros_ec_accel_legacy take the orientation from the HID/SSP/EC side rather
> than from a firmware property.

This change is questionable. Do you play with DIY boards and add locally
SSDT or _DSD to provide mount matrix? From ACPI point of view and based
on the comment I gave against patch 1, this requires a lot more information
to understand what's going on here.

-- 
With Best Regards,
Andy Shevchenko


