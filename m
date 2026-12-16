Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797422608;
	b=DmTOQ5biTTcYtlCQthsWiYG/3bXv44zqCPIfRQ7AYjSbKvXV0RjGVqnHuPd9kt9xFA8u
	 G5Qpia2XY2L4uaRPXk9ozGNb2SSmJnWmR8FGMWzqN4mBVX/KyauoqlokzZ9p8Ks+AfclV
	 HmAnEJAREm+iSlb9ef7/9THL+s050LRxL0/9+nIEi5+ZSk/41TLQL+guQP6kDse0HJlpl
	 jSyzwqfguA5sdpq1NiFf0AD+U9ifyfq674zkm9rMWmfK+dxf5ZVQKofPutMazRobA3m3U
	 zjtqBmGDbSupousjyppiS4HwpIxIU/yOBr2PZDP51exMn65s4erNs28R3kYrUxjawTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797422608;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 Organization;
	bh=N8eFTAFnklkxIZQmhg/3bCVlXlh8D3EBWx0VaQboPCs=;
	b=QlAJHPJUscWKPaM2sb5LLeJNZ0cosZr56Zg96A/hWFeTeV8IV0GJsAnFPZpLEV7W/tfl
	 HXTBRLEcH7Vs6AFxsuD1PyRSC0UkEpgGv0NIT2OwctdJyQmy5MmIeTk9UZdCTb4ZXFccn
	 2oPiZHBhrf4fWsooDMqHcBO51ecnLFXXwOli+EvGsBjaWtBYt8pDwSDvVKXf47zLmEduk
	 RkPxmXNI2f94OD511XVYZzCIlHjWFTPo2lILy9HI/mg7ie8EstL5mND88Ut8ELhBRO80f
	 SLmbHGRyOIW2dY0GVBx7gHjIAkcOMBcomJ7DeEyo16pXlR5V4WoFTapTSa+jdR5K2YA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=aVrRLFQz;
	arc=none smtp.remote-ip=192.198.163.12
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FDDF606A337;
	Wed, 16 Dec 2026 12:03:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0FDDF606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=aVrRLFQz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797422608; x=1828958608;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=N8eFTAFnklkxIZQmhg/3bCVlXlh8D3EBWx0VaQboPCs=;
  b=aVrRLFQz9D2aKNoWRL+vImeLgBEdd0phhGP+v2xOZyUKhn68/XdkaKgX
   ys07+rmDbakw5b8rsbDsmMCFzvLrugah5jj/KSq/LiiDfvJbPnjWodi9b
   NR97H+oM13bKr4t4i3E+2GoroQCrGIfxqcsmcbcGK+0rDZJSEOGos7w2I
   PFDbLcRzNFQjwkNY0mkXDL1uJzIbS+0cy2BeMvmfVqCKvSHuKaTHLgrjL
   BOj2LXcboF0RMJCaKtfUTo5wfxrXF6uQ2XUTx8g/P1OdTc7+GJ+oCoIEZ
   ngjvwIFN/kZ01dYqQZ5OIxNpkEU38W3qnY+a/UzEZoNtb5lsyijtbxqBD
   w==;
X-CSE-ConnectionGUID: HLqmfhhxQhWvg49NX7MhTA==
X-CSE-MsgGUID: FFXleWWrS4ycEPFqkgzZJA==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6410556"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6410556"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 04:01:27 -0800
X-CSE-ConnectionGUID: QH4Q4z+cTO683P/3eNB6Sw==
X-CSE-MsgGUID: cLD2l1ERRTKi9mnQC7P5oQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="18001274"
Received: from ettammin-mobl3.ger.corp.intel.com (HELO localhost) ([10.245.245.4])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 04:01:24 -0800
Date: Wed, 16 Dec 2026 14:01:21 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Jonathan Santos <jonathan.santos@analog.com>
Cc: linux-iio@vger.kernel.org, linux@analog.com, devicetree@vger.kernel.org,
	marcelo.schmitt@analog.com, nuno.sa@analog.com,
	Michael.Hennerich@analog.com, jic23@kernel.org,
	dlechner@baylibre.com, andy@kernel.org, robh@kernel.org,
	krzk+dt@kernel.org, conor+dt@kernel.org
Subject: Re: [PATCH 2/2] iio: adc: ad4000: Add support for ADAQ7980/88
Message-ID: <ayJ9kUKKEKffzO4R@ashevche-desk.local>
References: <cover.1797213543.git.Jonathan.Santos@analog.com>
 <f24125e5c89a59da42ae00d24007ba77abe0700a.1797213543.git.Jonathan.Santos@analog.com>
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
In-Reply-To: <f24125e5c89a59da42ae00d24007ba77abe0700a.1797213543.git.Jonathan.Santos@analog.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Tue, Dec 15, 2026 at 10:46:13PM -0300, Jonathan Santos wrote:
> 
> The ADAQ7980 and ADAQ7988 are 16-bit µModule data acquisition systems
> that integrate a PulSAR ADC with a reference buffer and an LDO regulator.
> Like the single-channel PulSAR devices already supported by this driver,
> they are pseudo-differential, don't have a configuration register and
> don't require any input data from the host, so no new code paths are
> needed for now.
> 
> Add chip info for both parts, describing a 16-bit unsigned
> pseudo-differential channel with maximum sample rates of 1 MSPS for the
> ADAQ7980 and 500 kSPS for the ADAQ7988. Conversion times were set lower
> than the references to guarantee it is inside the datasheet
> specifications.

...

> +static const struct ad4000_chip_info adaq7980_chip_info = {
> +	.dev_name = "adaq7980",
> +	.chan_spec = AD4000_PSEUDO_DIFF_CHANNELS('u', 16, 0),
> +	.offload_chan_spec = AD4000_PSEUDO_DIFF_CHANNEL('u', 16, 0, 1),
> +	.time_spec = &adaq7980_t_spec,
> +	.max_rate_hz = 1 * MEGA,

MHZ_PER_HZ. If you need to have consistent approach add one more patch to
convert existing unit-less multipliers to be HZ-based ones.

> +};
> +
> +static const struct ad4000_chip_info adaq7988_chip_info = {
> +	.dev_name = "adaq7988",
> +	.chan_spec = AD4000_PSEUDO_DIFF_CHANNELS('u', 16, 0),
> +	.offload_chan_spec = AD4000_PSEUDO_DIFF_CHANNEL('u', 16, 0, 1),
> +	.time_spec = &adaq7988_t_spec,
> +	.max_rate_hz = 500 * KILO,

500 * HZ_PER_KHZ

> +};

-- 
With Best Regards,
Andy Shevchenko


