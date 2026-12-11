Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797000258;
	b=0SS2TIOHMzxxf8wALeZbUqCPpHS1QGVeFffxbsub2SkCr0s/p8PBaqK2H+j9Iy56VOZT
	 I+sbLjLScW6mWTmRVxcq/m/+9+Yq79HqaOA16+JXJ/itvBvhIraddPtxfFbiecgFEL0X5
	 9jdmcDXFJ/xmf2WSTC9PCfKBMwCd1KudeYDV/MpcdmAuS3UvewJBIeLy+BjQBU9wTSPN+
	 iGarNsOaDmnuj+6jSWaw6dmR7cENohexnef+04VLilM7IfbdvIrOmxv2ANRHKH2RHK93v
	 biuNZWvAwvFGRUuUvX2M4ZpEvjtcrmHYT9eyYdGPu/momA2DPgcYxdymVJ/Vgaw/CHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797000258;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=bFsdTlthpexx/Cm9KvJA/B5sIe7tb21/d1GLUI0yzwg=;
	b=boYDsZkdoYP5GLoOG4BMye/DYlubTak1mCoLcjCj79fCZ9sQee+e+4iq+zROALgoPihX
	 cZcuAyCe8WyebmwRP+ojJPAuOh9/G495bXF65b9C7bBYx/KGRtXWy6NSPVGqY++Q+YUnf
	 3CVuM47AewWHqf5EscCSOuwik/uh+uEXREc2pw6dIr2v9nSVoZStZZjD1FCIBFeKhOcU/
	 eR2QP9WD1Fja1jyRGg05xzD0JEz/swaNTyQ38eJmtT2744RdHiWbva2VV/Vl1BkpMEtVi
	 9KUacYQRkiMClTP1Wp9auGA5Jg63xYR1wRHysNQYMJu1l+8cUD66rPjQJ9P7r3GqDHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=giVckjEJ;
	arc=none smtp.remote-ip=192.198.163.17
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EEE7606A336;
	Fri, 11 Dec 2026 14:44:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1EEE7606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=giVckjEJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797000259; x=1828536259;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=bFsdTlthpexx/Cm9KvJA/B5sIe7tb21/d1GLUI0yzwg=;
  b=giVckjEJYaDuHpu89AgAGWeDSYoQHFthlaEapqJ7HvA6r/rE11iulv9q
   CK62lqFMCzQ1rOoj6RE5IabJSIhcJormvZeFlcUovvDP0tlsaCpbe+IFV
   iXqQgxDsO6Zx/e4+DU0RApHmohK88YEegrxVQF689fM3i/2wyjU6rnb4W
   Jou8I56fhL+LC+VotI1uKJSukE3FH5r6tq/5mPgSFEyrErIpXqvYh6i3C
   dQIUfUd2AXPiZkB8qkKY4u/lRU1gsbuBohWwt1I49JiI4O6wEonwgMovP
   +bb6rNS1xAI9EjdIcm1uy7Inn6bPw5OcUJjXW499y2TZWGT6ENj+UiMGU
   w==;
X-CSE-ConnectionGUID: ggZFci2pTG+kbk8C0P13/A==
X-CSE-MsgGUID: h/rhhKVGRICa52SQSCjidA==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="6036860"
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="6036860"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 06:44:18 -0800
X-CSE-ConnectionGUID: f5Hp3tx2QDiS0O3CgXfehw==
X-CSE-MsgGUID: t1ZLPqcFSGiXw+AcJroILw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="15999557"
Received: from abityuts-desk1.ger.corp.intel.com (HELO localhost) ([10.245.244.222])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 06:43:10 -0800
Date: Fri, 11 Dec 2026 16:43:07 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Stefan Popa <stefan.popa@analog.com>
Cc: jic23@kernel.org, dlechner@baylibre.com, nuno.sa@analog.com,
	andy@kernel.org, ciprian.hegbeli@analog.com,
	linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/2] iio: adc: max40080: sign-extend the voltage reading
Message-ID: <axwL-ydS_vTINKMS@ashevche-desk.local>
References: <20261211111403.442252-1-stefan.popa@analog.com>
 <20261211111403.442252-2-stefan.popa@analog.com>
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
In-Reply-To: <20261211111403.442252-2-stefan.popa@analog.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Fri, Dec 11, 2026 at 01:14:02PM +0200, Stefan Popa wrote:
> The voltage in the current/voltage word is two's complement with its
> sign in bit 28, like the current. The driver only takes the 12
> magnitude bits, so a slightly negative reading, which the offset and
> the noise give when the monitored rail is at 0 V, is reported as a code
> near 4095, about 37.5 V.
> 
> With the rail off, 60 consecutive readings gave the codes 0 to 4 and
> 4091 to 4095 and nothing in between. With this change the same input
> reads -6 to 6.
> 
> Take the sign bit into account.

...

>  /* Current is a 13-bit two's-complement value (magnitude + sign bit). */
>  #define  MAX40080_IV_I_MSK		GENMASK(12, 0)
>  #define  MAX40080_IV_I_SIGN_BIT		12
> -#define  MAX40080_IV_V_MAG_MSK		GENMASK(27, 16)
> +/* So is the voltage: a 12-bit magnitude and its sign bit. */
> +#define  MAX40080_IV_V_MSK		GENMASK(28, 16)
> +#define  MAX40080_IV_V_SIGN_BIT		12
>  #define  MAX40080_IV_VALID_MSK		BIT(31)

With the same value for sign bit position the two comments are different.
Can you make the wording consistent?

-- 
With Best Regards,
Andy Shevchenko


