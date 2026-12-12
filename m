Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797073593;
	b=34RdgxFFo0SekN8kXtQL3bMi4gOcRW5w378T6Oz5OMk0WOC+y6SyI9u538tPw1Z+yOSN
	 dPwtUydUD0kk/RUn1XuLbbpJFb6muetsZKnix6zeM6s/IIIcOqFQp6AJmKtsy5HVAOeK+
	 uWYaBzx1uQAgqrpKsqdSzwi91rzPuetEI+oJQocq93ONmtUfg9NU7/kfnLr323aKPmFeW
	 fGzQXQWeMcYQlnx0JNuBzL/SGSkloUdMD/GV27vHPi2mMWUPQavE5LfAWpnZ3X0XFCnTA
	 uvqStP7CxEwB/MNtUSyDC+IvjDB/95QrdgyOK98b7HS2VegOFQto7VZAQGHoX2RE2+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797073593;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=JnmE3SBPFc8MHhOyVAsxPzXyADPGGGTD3YD0lZ9Xmi0=;
	b=3NaWEI0daTwNS6kYqiIOajwtiJ94JLg+vs7KXFjc+pA+R5wzTvR+5h1o7yKElpjg3599
	 aLu4HRqdHlMVh/GsiE5ib1tJnRRprOwAKVo63102Q7om3iEbvUljSFrbOr5QerkNstRuV
	 qRAqlHYGM03akpqUSCFa1+VBIfe3ae5i4uFUuoJUeqHP0Ivz7bZ1dPA5j5TIfP1h7/Xtw
	 xFNfKayf/WX2EIFtRZgioaunrDv27wfVvOZCmAirGHa+nS4BzmgpklIlVCOLRpY837Lmc
	 6PLf5ijxdmXwpqp4DOL3XvDY+FPo2gYVN7vx4AWRr22ywkyXUvSmhy8REO5tSQhe4kA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="KAw2kvi/";
	arc=none smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80CC8606A31A
	for <linux-iio@vger.kernel.org>; Sat, 12 Dec 2026 11:06:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80CC8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KAw2kvi/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797073594; x=1828609594;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=JnmE3SBPFc8MHhOyVAsxPzXyADPGGGTD3YD0lZ9Xmi0=;
  b=KAw2kvi/2gJEOJU1elwmP9GoFMzAmBedZHm85mZh57d8pOk8r5ljwixo
   UD4Mip3NLrHW7K38mJw2RweT4qCeEF0OxA184rx9OZQJHm7+CdW+ZGeoU
   w7cPikGhZJ8k8ahKHNfgrfyFkRRDmJkwfkfElLV6Ynld53lkUYCqcbHqg
   XBD91ZJqXSjgItxiXpXVV586+jjBMN/3SyEPwaz5eUMBOcEvPv6J4em5q
   +jH7oyqbguq9262c1B9NkbjgTIpiT3a9FBnqyAIjUPgMlov9QdRiatwh3
   1kkoan0HDQyLyuuwTt4cE4I2sxNOxatHB7/vK/PUHEFQKwtx91UWnTTMd
   w==;
X-CSE-ConnectionGUID: UT0AQBYFS4KhP4fStjESww==
X-CSE-MsgGUID: mSOuayvuStyM7fjRQZu12A==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="5957210"
X-IronPort-AV: E=Sophos;i="6.29,96,1794902400"; 
   d="scan'208";a="5957210"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 12 Dec 2026 03:06:33 -0800
X-CSE-ConnectionGUID: RSRBpVcoTe6LM9rChsnpdw==
X-CSE-MsgGUID: KW7pUO17RBSnpvuoNGNLRQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,96,1794902400"; 
   d="scan'208";a="16291350"
Received: from ettammin-mobl3.ger.corp.intel.com (HELO localhost) ([10.245.245.48])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 12 Dec 2026 03:06:31 -0800
Date: Sat, 12 Dec 2026 13:06:28 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Vineet Thakran <vineet789thakran@gmail.com>
Cc: Jonathan Cameron <jic23@kernel.org>, linux-iio@vger.kernel.org,
	Kevin Tsai <ktsai@capellamicro.com>,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Joshua Crofts <crofts@kernel.org>
Subject: Re: [PATCH v3 0/3] iio: light: cm3232: fix power-down, locking and
 calibscale validation
Message-ID: <ax0qtN97gsyHFd-_@ashevche-desk.local>
References: <20261212100252.119056-1-vineet789thakran@gmail.com>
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
In-Reply-To: <20261212100252.119056-1-vineet789thakran@gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Sat, Dec 12, 2026 at 10:02:49AM +0000, Vineet Thakran wrote:
> This series fixes three bugs in the cm3232 ambient light sensor driver,
> all present since the driver was added:
> 
> 1. cm3232_remove() shuts the sensor down before unregistering the IIO
>    device, so sysfs accesses in between can read a shut-down sensor or
>    turn it back on. Also, a probe failure after the sensor was turned
>    on leaves it powered on.
> 2. Nothing serializes the read-modify-write of the cached command
>    register (and calibscale) between read_raw(), write_raw(), suspend
>    and resume.
> 3. in_illuminance_calibscale accepts zero, negative and fractional
>    values, which give meaningless lux readings.
> 
> Patch 2 uses guard() and devm_mutex_init(), so older stable trees will
> need a manual backport of it.

The series LGTM,
Reviewed-by: Andy Shevchenko <andriy.shevchenko@intel.com>
but see a nit-pick against patch 1.

-- 
With Best Regards,
Andy Shevchenko


