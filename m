Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914393;
	b=s5av2UvXVDQrH6//qfFnsXWMR8VFikE0aXgSlmfu+3GwdAbNIggGW3BB+6nez/DAAJT+
	 831wEiELlkOjiL3vlCXjO+IV987YL2MP3CPkxGmoEekcDtW5JVdsLywdXhSAIRAXM9hr8
	 ApfP+LiQJxjrd2c1hG+sBQ4tHbTHaBuqWLxwpThm3Ftc+MAUelkymniwCZoGlyC0YRK0A
	 DA/ET7c5uO+gThcFUWnDGzIwHIRRoga4bGzWzs2isl7elylSzvdsGBSExj5pBe+K4nUwX
	 Ehgfr0R69gHm56evxZDSR98PjlnkV04JLGLtJ0jqWz42mN0d68gW+/KUqhPvdo84e+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914393;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=n85I6pie4kkO+En61C+4HbfkM4forzMRMLWihr90vMg=;
	b=NF52q1JJIOPwQzEUnmfzGwjmsbjeDUQ8wTrGMilRkmVRV/JpWQ4QxPa+KFEyvAzeGZ3w
	 5249d2YmWgv/iekASHYA9ys0g/ORVr/XFpr1z/iJkfMpjFVz+dc+V9/BQHe8SPibclHQU
	 NwGj3XE18eC3P9qJK4z4B3ExkoaITctWvwcXOEJwCzhqMmZus7DODwBtuSNDBdfwrTvEp
	 gyVbsaG9hqj11/u0RBo2F7eJILARZXDk5PM52NBSeRM0eKiqr7xpXfjdPL/4CTMdVs3AB
	 Druiji5Lyl/PgWCiW5o64heAfftuQpG4piK2ZO4FQY8wJadRd5v8ZmFhjZj+a5jrJEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="NNyUH/8j";
	arc=none smtp.remote-ip=198.175.65.10
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AB00606A31A;
	Thu, 10 Dec 2026 14:53:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7AB00606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NNyUH/8j
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796914394; x=1828450394;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=n85I6pie4kkO+En61C+4HbfkM4forzMRMLWihr90vMg=;
  b=NNyUH/8jejTjd0kZoqQLlGX8KaazGe4vbSDdgTBbL5vW5OYS+R4OgFey
   aRd0xm1gaethAjuGd18boC3p+Wza3FCUuiw0QoV/QnQGy5aacEFyW/1ek
   XNctjhes3p+mUHhz+CR95uwAxOl3TgpsxhcT5sTBcIkRfwcih+sjKe8YX
   cj1FPtC+1dxr4W1bvgXQyWXZ6/6MSBt63UkYuII1JBPtcg29DuxmG3Nz/
   t8BGUGC51meES4+YqQ1joudiTdGFruPJqStyjDWHAmMJ94//VeeZmrLSz
   wjuxQC3nengPVa8uHuqNW1LCdzk6q2T634qagsusUx/nJZxekenslgQcz
   Q==;
X-CSE-ConnectionGUID: vzoXnynpRn2DFw/faTY5Xg==
X-CSE-MsgGUID: TkQ7rBHASbmH9NY9eiv/8A==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5859971"
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="5859971"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 06:53:14 -0800
X-CSE-ConnectionGUID: l4IRHNFXS4Kbs4omJz5kNQ==
X-CSE-MsgGUID: YeQRE8/WSNWGA8Vfw7zDNw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="15555749"
Received: from alekseim-mobl.ger.corp.intel.com (HELO localhost) ([10.245.245.253])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 06:53:10 -0800
Date: Thu, 10 Dec 2026 16:53:07 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Ariana Lazar <ariana.lazar@microchip.com>
Cc: Jonathan Cameron <jic23@kernel.org>, Guenter Roeck <linux@roeck-us.net>,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, linux-iio@vger.kernel.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Marius Cristea <marius.cristea@microchip.com>
Subject: Re: [PATCH v6 2/4] iio: core: add IIO_CHARGE channel type
Message-ID: <axq807O6OOJzk4fk@ashevche-desk.local>
References: <20261210-pac1711-v6-0-2be708c1376d@microchip.com>
 <20261210-pac1711-v6-2-2be708c1376d@microchip.com>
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
In-Reply-To: <20261210-pac1711-v6-2-2be708c1376d@microchip.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Thu, Dec 10, 2026 at 04:34:06PM +0200, Ariana Lazar wrote:
> Add a new channel type for Coulomb counters, which accumulate current
> measurements over time. The sysfs attribute is in_chargeY_raw and after
> applying in_chargeY_scale, the value exposed is in milliCoulombs,
> following the SI convention used by the IIO subsystem.
> 
> This new channel type will first be used by the pac1711 driver to report
> Coulomb counter measurements.

...

> +What:		/sys/bus/iio/devices/iio:deviceX/in_charge_raw
> +What:		/sys/bus/iio/devices/iio:deviceX/in_chargeY_raw
> +KernelVersion:	7.4

No way. This boat is sailed long time ago... Minimum one for new ABI is 7.6.

> +Contact:	linux-iio@vger.kernel.org
> +Description:
> +		Raw charge value read from the channel. The device acts as
> +		a Coulomb counter by accumulating current measurements over
> +		time. Units after application of scale are milliCoulombs. X
> +		is the IIO index of the device.

-- 
With Best Regards,
Andy Shevchenko


