Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797635992;
	b=gX3u0hYvSvK3/CL3jlXYtCIdtqUKCgELHBaRG4GOdUdafirrcnxNIn4CLBejJ2m7yzZe
	 dCBBc+OrSetldJyVYXiltySz8Ia8BTx181C0d4ITvQqcnqmblj5UedPQzs2lYUvd7kkdr
	 sOEuna8YAQdOvg2tz7TnzWIGbTpTPYmyUF2hsI5H57tUi063FFc1XLrb/i8a1UvsE98eK
	 59oAFFBHKJsAe8h26+yHYFppzWnDeIFOs4Q1izAxr/q2pF9B1Asw1puAs7DjY9Zml4+76
	 wBMLykGPOIXXuuuycKsh3dH/yCbij35GXMBIXAIIypX7Ht4EogRp6sZSPizTzYhc1Cw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797635992;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=Fvmx8VCz4tAwRFNJlFWYJbfDQ8exYxbjsyEAlPiBXNk=;
	b=kV8/dIzeQBAV5DZtIwdtp6aNxh6gAtfw5fuu28UK1IIfiTSiXXzklquJvI7JdTFOWMU+
	 3A110rSzXNC41sR75/JEQhT5zNHPkMmTeFYo2DyxZ1sg0SWC97Uw6TabqeBwb1fe8Ldhx
	 PVmV1G9Nv6aWQ2GHoV6afK0T3ZTJPyh7f9dLYQsXpwkijONJqTF1WWhD8IWqxn9J20UHM
	 w00mxZjE82uzRDolqK1l/2xQlyQpJpa2O+sZ1qJ/UAHfhuNtoKDI+LkOGaaJKUzkPdY96
	 xQR1ra/s/oI4vEasd8fulF8BGXZ8Eink/p0IGzALIQSYRTL0ry/8+U6hHd+LZ2i1jpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NfjckkxQ;
	arc=none smtp.remote-ip=198.175.65.12
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BF19606A32E
	for <linux-iio@vger.kernel.org>; Fri, 18 Dec 2026 23:19:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BF19606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NfjckkxQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797635992; x=1829171992;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=Fvmx8VCz4tAwRFNJlFWYJbfDQ8exYxbjsyEAlPiBXNk=;
  b=NfjckkxQQ0aZo79Kb9ZFKlY70ho6Yrff6wGDEfWKH9GpGweXYvv5aMgt
   oP/tnTseljzWqWXnsya/zKSDS/SPVVR8gQnTdMVqnsjIjTJdJfs0iKOKX
   8S+uF8OQLsEGj+vvWf5Va3XEeHQO2hWMHfZ21SJhR9PGlSj6uWpbBlKcr
   8wr0tnrmr21Kv0Ryskukqj+fj0LcBGn1pBzmsGHzTGO3Z98wmoq8L5Fk8
   Z230OPh8qPeaXjfP8F6WrC3ajF7N8vXD8e3knANDX1TbDsqYj7iTfFizV
   W+YgIcy5TcqvNVJN3ekWdKSQ0ZnAndZfYexypaalhWM2h0utqWd+hywYh
   A==;
X-CSE-ConnectionGUID: yx7mNmNpS4qN3JBWKDqEnw==
X-CSE-MsgGUID: fP1AFzdYSKeJ6NuRgxJmhg==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6728002"
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="6728002"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 15:19:51 -0800
X-CSE-ConnectionGUID: 08LLRE2oRH22CXlcGYa+eA==
X-CSE-MsgGUID: Vqa6lIC/Rr2buSjeMMSwQg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="18048147"
Received: from amilburn-desk.amilburn-desk (HELO localhost) ([10.245.244.193])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 15:19:49 -0800
Date: Sat, 19 Dec 2026 01:19:46 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Paul Louvel <paul.louvel@bootlin.com>
Cc: Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Kevin Tsai <ktsai@capellamicro.com>, linux-iio@vger.kernel.org,
	Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Subject: Re: [PATCH 1/3] iio: dac: ds4424: use devm_regulator_get_enable()
Message-ID: <ayW_krSDc0T4o1um@ashevche-desk.local>
References: <20261218-iio-devm-regulator-get-enable-v1-0-b00a80ef4864@bootlin.com>
 <20261218-iio-devm-regulator-get-enable-v1-1-b00a80ef4864@bootlin.com>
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
In-Reply-To: <20261218-iio-devm-regulator-get-enable-v1-1-b00a80ef4864@bootlin.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Fri, Dec 18, 2026 at 10:17:45AM +0100, Paul Louvel wrote:
> The VCC regulator is only enabled for the device lifetime and the handle
> is not used after probe. Replace the manual get, enable and disable calls
> with devm_regulator_get_enable() and drop the error cleanup label.

...

While at it, add at the top of the function

	struct device *dev = &client->dev;

and use in the functions you touched.

-- 
With Best Regards,
Andy Shevchenko


