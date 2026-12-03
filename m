Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796318002;
	b=5OKiYCwprsRUVSDQ2uz/+xnokbs/I9rxtpbkL8CRktBaAH6GSdcp0siVul5EBpavmGlU
	 XJvUt2tlkC5PACJnqAuPt+uP2vKwRNi1hUTYq3egW0qJ3JGimstSJv+s+n862cOzJe00y
	 8Hk5UVvdOLXsaYFC7/w1j/SCril1gHVSFNI00wJhLp0LI4UCHemw0+bYZg2+130D8y23A
	 H2KpW9VErs7uuM9QusyIc8YeWamqPccg6wefqusur4dpPtQ+gV9vDZCKosYB/mm6Q85u/
	 tz4LHe15RS0WmkBJgwY8GUHDv8ZCkqUtu/BHF8itNgdQoXIVv7YgB7qQFOqzH1kzsng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796318002;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=8E+JHuGYAu4pJYUuY1EuXJFtviAA/93NE9EW4M5zY9M=;
	b=Mx0ZRijolP6aIvdGglE9vuUOn1pLnh9Wp/qP4t5HvlwpaCRrcOPK5I8xmAsB9X3m/BmP
	 SoM8PLG8qZv3EDGV1ElFbtk2s+meOC7Ij1J3GlU/XKLUtip9mxD4Ca9UvKNbzAHda+C0V
	 vWdKsXzpb/E3Jnpn5xfxBeTjdEu0NdBiRcm5EHpnyQdQsDgY96LnNHY9HIG8s2hau6Q7z
	 ysLlMw34Cl4OlPEBiV6VBJY0Ub0NEdLirZ5FXP/DlenZMwJw7+QkH30+tZWKkSwX5aps6
	 /oZb6vt/QGpfT8JnIBKXe1+abUT/nD8FDPT0AT2UNCN5U5uqPAJ9KUJYCfBUqrcMFQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YcuoQQxd;
	arc=none smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 194C5606A322;
	Thu,  3 Dec 2026 17:13:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 194C5606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YcuoQQxd
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796318002; x=1827854002;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=8E+JHuGYAu4pJYUuY1EuXJFtviAA/93NE9EW4M5zY9M=;
  b=YcuoQQxdycOCUs2CBmOh8859NB2HTW/N8gyscSRHrcLKRmD8LOJI3lie
   3f4Oo9BdMbFE2fn3zzFU0lXPyi1v3jrf2XjnvHtr82pckNgs5vkoWfSwz
   UqT3cGK6viqVzmG36yyWsVCAUlnCjEgBUFXfnhrYSVtqj7RvNQ7t1Gv8k
   /qmSs2C6gFq64fGv6Z1rYFYQT4VojTZFoj1NUwVV4X4ZocgdnqYTr+t4Y
   Aog2C4e//SPqVMhltKfxxU8XTCEuCEmoHRX/sve+QubC0G4Un2z0Nv2OP
   BcvhqCgcyAwcXHQSY63pk0fyEzLGJUzgRMB+d9ThTemesu/IGf+T4NFBE
   Q==;
X-CSE-ConnectionGUID: sM8iK2/SSr2LraSQv2+GsQ==
X-CSE-MsgGUID: Zlym40UHSsWpJKAuoK3Cww==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5174340"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5174340"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 09:13:22 -0800
X-CSE-ConnectionGUID: rg1OgqicQAOQ2A99T72cLw==
X-CSE-MsgGUID: I7Db99gdSK6l4Lm4BR3Ypg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="14363985"
Received: from inaky-mobl1.amr.corp.intel.com (HELO localhost) ([10.245.244.115])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 09:13:18 -0800
Date: Thu, 3 Dec 2026 19:13:15 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Janani Sunil <janani.sunil@analog.com>
Cc: Marcelo Schmitt <marcelo.schmitt@analog.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Michael Hennerich <Michael.Hennerich@analog.com>,
	Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Ana-Maria Cusco <ana-maria.cusco@analog.com>,
	Conor Dooley <conor.dooley@microchip.com>,
	linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux@analog.com, devicetree@vger.kernel.org,
	Janani Sunil <jananisunil.dev@gmail.com>
Subject: Re: [PATCH 07/18] iio: adc: ad4170-4: Fix overflow in sample rate
 fractional part
Message-ID: <axGjK6SiqLf3lzKd@ashevche-desk.local>
References: <20261203-ad419x-release-v1-0-18578ab50524@analog.com>
 <20261203-ad419x-release-v1-7-18578ab50524@analog.com>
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
In-Reply-To: <20261203-ad419x-release-v1-7-18578ab50524@analog.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Thu, Dec 03, 2026 at 04:19:47PM +0100, Janani Sunil wrote:
> ad4170_fill_sps_tbl() computes the fractional part of each sample rate
> with mult_frac(), which works in the type of its first argument. The
> remainder times MICRO overflows unsigned int for remainders above 4294,
> so the fractional part reported for FILTER_FS 65532 at the 16 MHz main
> clock is 7.001085 instead of 7.629860. A slower main clock makes more
> entries overflow.
> 
> Compute the fractional part with 64-bit arithmetic.

...

>  		tmp0 = div_u64_rem(st->mclk_hz, 32 * ad4170_sinc3_filt_fs_tbl[i],
>  				   &tmp1);
> -		tmp1 = mult_frac(tmp1, MICRO, 32 * ad4170_sinc3_filt_fs_tbl[i]);
> +		tmp1 = div_u64((u64)tmp1 * MICRO,
> +			       32 * ad4170_sinc3_filt_fs_tbl[i]);

A single line is okay in this case.

		tmp1 = div_u64((u64)tmp1 * MICRO, 32 * ad4170_sinc3_filt_fs_tbl[i]);

...

>  	for (i = 0; i < ARRAY_SIZE(ad4170_sinc5_filt_fs_tbl); i++) {
>  		tmp0 = div_u64_rem(st->mclk_hz, 32 * ad4170_sinc5_filt_fs_tbl[i],
>  				   &tmp1);
> -		tmp1 = mult_frac(tmp1, MICRO, 32 * ad4170_sinc5_filt_fs_tbl[i]);
> +		tmp1 = div_u64((u64)tmp1 * MICRO,
> +			       32 * ad4170_sinc5_filt_fs_tbl[i]);

Ditto.

-- 
With Best Regards,
Andy Shevchenko


