Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797423896;
	b=gLk0vkymNDSUFca8n+sNDVO9hQwmsFm5wo1dETRRVrPF8II/Y8yncNVXsUOEBbjoa8JT
	 /o9WTmib0MD9fnKLejB6R97Hrx/B7uOrIY0dY3X++zIro+29rUDsgve/TMXpE68zAFIHQ
	 f4iarIPAGItWxrzm6OEP5D+a4tz2tdlUko4F8fEvBeRC7cV5fetaWlgjJ9x/C3MJ30X1a
	 eboltYfgj6rKkd7DBkiY9BGwNMeqidrqKTvnnh3pgkykJDfodmZVfhbnxP7bZzibK1p64
	 /4jLKXsXS9XQHvkboxMVJtolu/andXKdWQi5HVa+ioXfbYNMUYHIcEBX4TD/ld9vylA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797423896;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 Organization;
	bh=HUQiEuWXuyAi2w8PjmU9zK6R+v/10a3r+R+2L3hNDXA=;
	b=NU+ZzNrwa1ai5Tja9UllfJl2XNpraSLumRV6g7DbaSHL8bLBopBNVxO4WNOV90xV1xu6
	 ZwaOY62A+zMN4YI4MlpDfRJCMiw5Hq8TdZ1mLlpJxc/aImr/o9vyNmh4vCxAPa0VYUmGX
	 DtHoS5TQDQZgAMotOMjEo0TiKAuYE/PLnyW1Tdp6XNpuLWgjfBK/JLp2TBvliCuOGif4N
	 MngQrHuioyomm+KDD5P9Ukd3pptwkh9uuO27UI6UWDEgUUi9jMon8NiVHQDNbHR0rO9lh
	 xmrkeFVWSe2KgkIdTCnX5ZNbT9zFmuRJ9BJb68iJ49xVyxv6AERcALfiByMXJH8yEYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fktu8FFV;
	arc=none smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4EDD606A31D;
	Wed, 16 Dec 2026 12:24:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4EDD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fktu8FFV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797423897; x=1828959897;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=HUQiEuWXuyAi2w8PjmU9zK6R+v/10a3r+R+2L3hNDXA=;
  b=fktu8FFVbxlmfpHd9HNCfCgu/iNC19qnwENgkEbtYDyWj1+hT4L7ZnWo
   468FtAMoo36XvH9fWZ39BVu/DMx2OMDZ75wm7IkHlXrl/AOagwxf/o8QT
   bPINXFWRSf49trtHPsjbeYBh67HJ0hSjaOvx7T59fdKL2kfhnftKynDLR
   7RLRhNre/TDver9sNonQQSeqqqEPZajuhulAnSqfABiq8GXj5oaMvjB+W
   P0si5fOi1D9oc4AMfu7x1WFCX7CNPIYdwHJ6c3Mda1jnupAOtT2TyJIMT
   ht1Xvq+kf+/JBT2hIp0hnBaBpdpJDq+QIhgosEVffjyn5skgRq66gsflJ
   g==;
X-CSE-ConnectionGUID: X6pej16SSGWEyPH9C8N99Q==
X-CSE-MsgGUID: 1Sks1wInTHi0XouKklEINA==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6509188"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6509188"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 04:24:56 -0800
X-CSE-ConnectionGUID: 7G1CVeZjTLyoN6QWDcpRhw==
X-CSE-MsgGUID: xyOcusDTS1yEQ6cMg+RPBA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17178540"
Received: from ettammin-mobl3.ger.corp.intel.com (HELO localhost) ([10.245.245.4])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 04:24:52 -0800
Date: Wed, 16 Dec 2026 14:24:49 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>
Cc: linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org, linux@analog.com,
	Michael Hennerich <Michael.Hennerich@analog.com>,
	Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Arnd Bergmann <arnd@arndb.de>
Subject: Re: [PATCH v3 0/9] iio: adc: ad7793: drop platform data and add
 firmware support
Message-ID: <ayKDEUYenMyJFyMD@ashevche-desk.local>
References: <20261216-iio-adi-legacy-platdata-v3-0-4c998810324f@analog.com>
 <ayKCc4tuDE_2JWjg@ashevche-desk.local>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <ayKCc4tuDE_2JWjg@ashevche-desk.local>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Wed, Dec 16, 2026 at 02:22:17PM +0200, Andy Shevchenko wrote:
> On Wed, Dec 16, 2026 at 12:01:43PM +0000, Nuno Sá wrote:
> > The ad7793 driver can still only be configured through platform data,
> > which nothing in tree provides anymore, and it refuses to probe without
> > it. That leaves the driver unusable on any modern system. This series
> > drops the platform data and adds a binding and firmware properties
> > instead.
> > 
> > The ad7266, ad7887 and ad7791 patches from previous revisions were
> > already applied, so only the ad7793 ones are left.
> > 
> > I want to keep the changes to a minimum and not end up with a big
> > refactor.
> > 
> > This series was also prepared with the help of AI tools.
> 
> Wait a bit, really. This series has same issues in the first patch I just
> pointed in the previous round a twenty minutes or so ago.

Ah, it's even worse, it looks like a dup of
https://lore.kernel.org/linux-iio/20261216-iio-adi-legacy-platdata-v3-0-e1f7fe5e40b4@analog.com/
But there is no nothing to explain why it was sent!

-- 
With Best Regards,
Andy Shevchenko


