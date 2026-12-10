Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912796;
	b=eBU4XcWjcc+YclzlvyiIwiOblRfBUe3+qiUrrKJLHMN1lceaMZowmM6PX/CfRV7BucYi
	 34l4s0/PHm1iom8bPMkgOBfhOz/218s3faBsK0ip2QNBBWpWpxcjl9U8xCO0PO3wQ4ONT
	 Jhw/1Su2CkMcqDH+4K3hl06SNCB39HDWyX91zGpk71/i+RV8z81J73u8SpsZ0SgF1Fwva
	 zEdetE8jRglD9DpfgSfSXUqSBtAWapx3nvz+M55PZ0njhH0YkV3hMvIntgU83Pisk9SuJ
	 3UuGLy9J2g/hNiKX2UkKA3Dv4N4NmmERVAwhsoqC29nwMtwBpsHlOOhIYoKaxd7ZaeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912796;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=2QLI9mGFp/Qcu+ZiNW1Vn7jNCgIh2c8Og2ItmUWKS54=;
	b=3o1m5f4R/gGru4swKjx3h7zi+lZVL4VVzHOi5zcW/izijEHj6vefrwQFh0xK1ma3/qV6
	 ntOCkA1DgjBxQgF1bPZCUrIczowoHc363sGuC9hIalh4NUb1j+ahsWusDhakMMCu/vlmB
	 Kl+foqCMtpbBTvjkXycXCtUtR6M4AozktmOUvQfLHvJxa57xYYc+6kAi/Z/541IjKCgCF
	 6UCeUJYRnxpEsSbV97M0EeKQZWRk4Yu2wtexYJlVx0IqBT6SsLyDF1wCn7uAoRdHqlSV3
	 ytWknKhHgGTfTpd4xH8fW5QIxZSmBm9aPoMQ/6YBYQbHrurSr7HmxWgx3cfVIQuvoCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KnosptR8;
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 661F7606A31A
	for <linux-iio@vger.kernel.org>; Thu, 10 Dec 2026 14:26:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 661F7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KnosptR8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796912796; x=1828448796;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=2QLI9mGFp/Qcu+ZiNW1Vn7jNCgIh2c8Og2ItmUWKS54=;
  b=KnosptR8ziPy4JGxVISH0416iz6CIEE4yEl9lKXF89tlvnNKfJ9hKkx2
   FMgdS+wnESPrxqhQGQLdlEZgR8v3U9NGmGjsvxug+T4YG7CWIHWPeITtU
   M4SW9HDaqkhTgFe7OMgGL42AVV211/6OKpch1B5gFNbFq9yvMjihntAmr
   4aG/SqIS0Rl7Ic3DZIih/ZOCk1caKsd1Y519K3b+hooCp//7H/zlMA63G
   fYQbU6YLtfIDsEcB01H/8dPOJfu673Ue4vekAMHImNR8mRi+YIgS2/RJo
   aQu3MlhlWyB47lCVaNgJsBPO0GHYZzlD3yTVazPrk7/vRK6Orbmqsqyy1
   A==;
X-CSE-ConnectionGUID: 4jdidSp5SwKN5YxvNlHWHg==
X-CSE-MsgGUID: 1vqCJ6G7SoW2sqMNiR2roQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5938015"
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="5938015"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 06:26:33 -0800
X-CSE-ConnectionGUID: RF+kj2zGQc6LKor0mo+DWg==
X-CSE-MsgGUID: gDv4T/SSRliXLO/I3Ear5g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="15719935"
Received: from alekseim-mobl.ger.corp.intel.com (HELO localhost) ([10.245.245.253])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 06:26:19 -0800
Date: Thu, 10 Dec 2026 16:26:16 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: "David Lechner (TI)" <dlechner@baylibre.com>
Cc: Kurt Borja <kuurtb@gmail.com>, Jonathan Cameron <jic23@kernel.org>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>, linux-iio@vger.kernel.org
Subject: Re: [PATCH] iio: adc: ti-ads1018: use sampling_frequency for direct
 reads
Message-ID: <axq2iOPjhGTMc17q@ashevche-desk.local>
References: <20261209-ti-ads1018-single-shot-samp-freq-v1-1-807334b481d8@baylibre.com>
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
In-Reply-To: <20261209-ti-ads1018-single-shot-samp-freq-v1-1-807334b481d8@baylibre.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Wed, Dec 09, 2026 at 03:23:55PM -0600, David Lechner (TI) wrote:
> Use the data rate of the channel for single-shot conversions.
> 
> Previously, direct reads of in_*_raw always converted at the fastest data
> rate of the chip and ignored the per-channel sampling_frequency attribute,
> which only took effect for buffered reads.
> 
> On these delta-sigma ADCs the data rate sets how much the modulator output
> is averaged, so ignoring it makes direct reads noisier than requested. On
> an ADS1118 using the +/-0.256 V range with both inputs tied to GND and
> sampling_frequency at the default 128 SPS, direct reads had 24.0 uVrms of
> noise. With this change, they have 3.9 uVrms, the same as a buffered
> capture at 128 SPS.
> 
> The conversion delay was the delay of the first SPI transfer, in
> microseconds. At 8 and 16 SPS the delay is 142858 and 71429 us, which
> does not fit in the u16 value field of struct spi_delay and would wrap to
> a much shorter delay. This could be made to work by chaining several
> delays, but that would make the code more complex. Instead, split the
> operation into a config write and a data read with fsleep() in between.
> 
> On ADS1118, direct reads at the default 128 SPS now take about 9 ms
> instead of about 1.3 ms. Setting sampling_frequency to the maximum
> restores the old speed.

Can we use spi_write_then_read()?

-- 
With Best Regards,
Andy Shevchenko


