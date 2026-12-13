Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797172844;
	b=igPWtNM5s4N6gUtT1pr/FYY8JMwEPe93p9ZGnNBJSUT/uNqRfni4q9xQbnYrmP+lobaF
	 1xov+RrtazepfBhbJUfKwJfgy5CVyFBlzbObG5R8nvJAVl07UxBGV2GtUfP2UCn6F5io/
	 UDW7yebz1Ne3mNlYJ5jHEsFSmegXqBuyHCZwtx2kWgwasxcdBMGHwW3Fot7xEBjcS2yPR
	 QwWPhdpSkzhpMa4eZC2jZwWFMtLCDj1ep56WOIVY8IOMLkFzQm8Indg2mZMhSidPQhXIy
	 rw8j/Ny0EIK8GRSRHksrLV0NgJW4poAB0jXF8UxRBMBtI6IFNAiXJqJMbJMbJ1Og2cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797172844;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=i+u4Og28k7fjxQMv6aVfKg8yAPvYMDo2UhmBE1Evmgg=;
	b=Qo/vIYmdv2A9WKy2hzY8lNbgOyb+sFaxSx5+OTKaeDECN9yYOSzvLw36bBIDA8QP/0te
	 OYzc9T4dmViHWYfFbblh0mNlzXl/Uam7vMcGRp5KovIYau5Pd1aJ33Oxrn/jcx+CF24tg
	 vIcUs/I0X509/ZhR7U/mq9WyH9J3xl4tWXFecxroXOjOJ3y1yxx6YtHAfZX/luuVTgJi4
	 yMehYzTxGs6/g/k2oMPJHDzLo+HA18W+tEA7siGsi8gWZL40CUKs/JgRA7nXCPB/VLq4p
	 A4WwIxvJK1JlPFJNdN1T/fCgle4kyYuI35orKlivvQUpVGHkOmRHFXQuhuFdmpW8fag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=l5vYpR68;
	arc=none smtp.remote-ip=198.175.65.12
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14649606A31D
	for <linux-iio@vger.kernel.org>; Sun, 13 Dec 2026 14:40:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14649606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=l5vYpR68
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797172843; x=1828708843;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=i+u4Og28k7fjxQMv6aVfKg8yAPvYMDo2UhmBE1Evmgg=;
  b=l5vYpR68ZnoyXoLwySPr268/h1smzaMjjy/wEipI30InhLMCakYBpsVp
   flBIb2JW/hwn8iGASN/DtiHiffAW4HUZDhqAcOEfmsJ1rB+VR6vOi4Lbs
   jyNQH61ZkLp3iYSshzSx6HdcGMkL09C+7oM4rCtzBq2wql9eeWnShEZ6h
   I+UdmVGVutd6gOB2AIEuLGMVqNS/A9ED5a3P2c6zu3cAyA64PKaeJXuQ9
   36sptVgCvOsXuPRYXcUaSxxiHGCGgMgTj7RTmLq3jl+QoCXjKr2qBJzpl
   fLNgxkk/l05HcMOJ3oKV8jeOxQag/be634vKKR7A40bIE03AbSOxdsUSb
   w==;
X-CSE-ConnectionGUID: tiu2hztbRi6eoWuOUiiLGw==
X-CSE-MsgGUID: qH0rGNQaTd6V7Kgc0kUd5g==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6127922"
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="6127922"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 13 Dec 2026 06:40:43 -0800
X-CSE-ConnectionGUID: fnFZbjbFSuKbtpUg0Y4JNA==
X-CSE-MsgGUID: DMmkrfM/QRupaGgipQ+j8g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="18095193"
Received: from klitkey1-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.245.96])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 13 Dec 2026 06:40:40 -0800
Date: Sun, 13 Dec 2026 16:40:38 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Carson White <carsonwhite060@gmail.com>
Cc: peda@lysator.liu.se, jic23@kernel.org, linux-iio@vger.kernel.org,
	dlechner@baylibre.com, nuno.sa@analog.com, andy@kernel.org,
	liambeguin@gmail.com
Subject: Re: [PATCH v4 1/2] iio: afe: rescale: Fix offsets for negative
 fixed-point scales
Message-ID: <ax6uZraueIzpExQS@ashevche-desk.local>
References: <20261213041557.180-1-carsonwhite060@gmail.com>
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
In-Reply-To: <20261213041557.180-1-carsonwhite060@gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Sun, Dec 13, 2026 at 01:15:56PM +0900, Carson White wrote:
> For IIO_VAL_INT_PLUS_MICRO and IIO_VAL_INT_PLUS_NANO, a negative
> integer part sets the sign of the entire scale. For example,
> iio_str_to_fixpoint() encodes -1.5 as (-1, 500000) in micro units.
> 
> rescale_process_offset() adds the positive fraction to the negative
> integer part and ends up dividing by -0.5. With a rescaler offset of
> 6 and a source offset of 1, the reported offset is then -11 instead
> of 1 + 6 / -1.5 = -3.
> 
> Use a common divisor calculation for both formats. Negate a positive
> fraction when the integer part is negative. When the integer part is
> zero, keep the sign of the fraction so that -0.5 still works.
> 
> Reject a positive integer part paired with a negative fraction.
> This is an invalid encoding and subtracting the fraction would
> silently produce an offset for a different scale.

...

>  	case IIO_VAL_INT_PLUS_NANO:
> -		tmp = (s64)rescale->offset * 1000000000LL;
> -		tmp2 = ((s64)scale * 1000000000LL) + scale2;
> -		*val = div64_s64(tmp, tmp2) + schan_off;
> -		return IIO_VAL_INT;
>  	case IIO_VAL_INT_PLUS_MICRO:
> -		tmp = (s64)rescale->offset * 1000000LL;
> -		tmp2 = ((s64)scale * 1000000LL) + scale2;
> -		*val = div64_s64(tmp, tmp2) + schan_off;

Why do you united these two? I think they make sense to be separated (in order
of better maintenance and readability).

> +		if (scale > 0 && scale2 < 0)
> +			return -EINVAL;

As I replied earlier (and you have to wait at least 24h from the last reply
before sending a new version) this needs an email to start a discussion first
to understand if we need to do anything, and if we do, what exactly the
approach would be.

> +		mult = scale_type == IIO_VAL_INT_PLUS_NANO ? NANO : MICRO;
> +
> +		/* The integer part carries the sign unless it is zero. */
> +		if (scale < 0 && scale2 > 0)
> +			scale2 = -scale2;
> +
> +		tmp = scale * mult + scale2;
> +		*val = div64_s64(rescale->offset * mult, tmp) + schan_off;


-- 
With Best Regards,
Andy Shevchenko


