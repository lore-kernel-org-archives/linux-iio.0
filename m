Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797763410;
	b=oVBETyDHb5OlL/i5zYcOWFgcGJWRNb5ybGMUnNRn9138KorcUoth3o0meBvB70bvrWc4
	 FDLtrcur4B+OmT+BoZ0PB0xlfPNtptwANAV7zJIIdcb1c8KJOksqr2Oy2XHtgickDLcv1
	 kTfLmE36wN7/qmWSuq2dC8s+Au5HUWiCoDI+M4+tCZty0pDsCkR4v3fbLlHOuECsDyzgp
	 yQ/kYdvRAxmjPvHzrOHtgThPwdaoqbXCxSYegBBadKmuw8bRrA3co4zK2QUIRSrNKKQYX
	 Nwfu5ZmtncdIXgpKdun+niyOi80myc/k3TqyyAScs1XxA1I30g7F4KvESBzU9+MEHvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797763410;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=Pa98+n1FQC+QTa7BS4JRRHtfgBgxpTl6N4BLjYKzHVI=;
	b=sgbxruOW7vEmI+99OVJOL3ZcrA+e6WQ+lKABu01EJQ7dBRWnVwkT7qK6lHMlQW7wserD
	 PvlC8nD99BCAHolRP0UCkEEHj8NU3UeLaIhzpgY2VX1jGu/fQfoC7MnAah+6Ed2B6ZVqP
	 r2W0pN8GAzA3oyZJYGYJBb7evt4s2vVNPsVknnnsLarTZTm27VL2D74Y6p8iXpCjSupRK
	 QUWulA6rQzK5Yq20uSqk7tWjbsoBhWmh5Qn8IGAz9grYjro0XOAfetXNc9G3omtgFlLSz
	 jppv+7k2px7Jhw20L2esuN3kXoiWegi2vlpInfUUJoqTSuueaa6o9BVddDw7rfrmVWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=j047+4vZ;
	arc=none smtp.remote-ip=198.175.65.20
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83547606A31A;
	Sun, 20 Dec 2026 10:43:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83547606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=j047+4vZ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797763410; x=1829299410;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=Pa98+n1FQC+QTa7BS4JRRHtfgBgxpTl6N4BLjYKzHVI=;
  b=j047+4vZ1L2AN7vbXSvQ8ZuVyEdZ/MNOmKnqxPn8ekx2gBS7kB8fYMM9
   oj6SsxJEKG0UNd1RVrH8f9IhkUnxoeHbR9ybfnBT+tllZJrbQDVArr9iT
   GQOOan5demYZYR9MxzboRk2cDOee5oAMze+yIdrQvHQEc2aNOXEbPButW
   uMvgKw9VD3LDBbGUbeoC8idiOiMOIW/YsmHtBnYT6RyfDQ5lpp4fOICv8
   A5IeozhFVIDtpb7Qpk44gE2C4kuSoGP0v95za8zpZOjJNOMZ0f9WK+st8
   2G0lWIn4/sePXyP/jBuZY/zSX0qyG0CoZnMX5LhY7k8TPuJJgyyA3qmEb
   A==;
X-CSE-ConnectionGUID: gY8nYC0wS+WkuwMMJq97LQ==
X-CSE-MsgGUID: HEMgg87ZTmS7tF1qoNqZaQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12001"; a="6912592"
X-IronPort-AV: E=Sophos;i="6.29,116,1794902400"; 
   d="scan'208";a="6912592"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 20 Dec 2026 02:43:29 -0800
X-CSE-ConnectionGUID: 1s/06AnkQDqZg/UojQuShA==
X-CSE-MsgGUID: LLPPcemwTN62Qw2kYJoCZA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,116,1794902400"; 
   d="scan'208";a="18576262"
Received: from ettammin-mobl3.ger.corp.intel.com (HELO localhost) ([10.245.245.48])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 20 Dec 2026 02:43:26 -0800
Date: Sun, 20 Dec 2026 12:43:22 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: bruce.tsao@analog.com
Cc: Jonathan Cameron <jic23@kernel.org>,
	Michael Hennerich <Michael.Hennerich@analog.com>,
	Philipp Zabel <p.zabel@pengutronix.de>, linux-iio@vger.kernel.org,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux@analog.com
Subject: Re: [PATCH v2 3/4] iio: dac: ad5758: build SPI frames in a byte
 buffer
Message-ID: <ayexSl1JaJpjYd6s@ashevche-desk.local>
References: <20261220-ad5413-upstream-v2-0-d4ec64d1431c@analog.com>
 <20261220-ad5413-upstream-v2-3-d4ec64d1431c@analog.com>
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
In-Reply-To: <20261220-ad5413-upstream-v2-3-d4ec64d1431c@analog.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Sun, Dec 20, 2026 at 01:20:07AM +0800, Bruce Tsao via B4 Relay wrote:
> 
> The SPI frames are built as a native integer and converted with
> cpu_to_be32() into a __be32 buffer. Build them in a u8 buffer instead:
> the address byte, the 16-bit value with put_unaligned_be16() and the
> last byte, which is 0 as long as the CRC is not used. Read the value
> back with get_unaligned_be16().
> 
> This prepares for devices that need a CRC over the first three bytes
> of each frame.
> 
> The bytes sent to the AD5758 are unchanged. The only difference is for
> a register read through debugfs with an address above 0xFFFF: the
> excess bits used to be ORed into the command byte and are now dropped.

...

> +static void ad5758_spi_fill_frame(u8 *frame, unsigned int addr,
> +				  unsigned int val)

Why val is not u16?

static void ad5758_spi_fill_frame(u8 *frame, unsigned int addr, u16 val)

> +{
> +	frame[0] = AD5758_WR_FLAG_MSK(addr);
> +	put_unaligned_be16(val, &frame[1]);
> +	frame[3] = 0;
> +}

...

> +	ad5758_spi_fill_frame(st->d8[0], AD5758_TWO_STAGE_READBACK_SELECT,
> +			      addr);

Put it on a single line, it's okay.

> +	ad5758_spi_fill_frame(st->d8[1], AD5758_NOP, 0);

...

>  	mask = (AD5758_WR_FLAG_MSK(AD5758_DIGITAL_DIAG_CONFIG) << 24) | 0x5C3A;
> -	st->d32[0] = cpu_to_be32(mask);
> +	put_unaligned_be32(mask, st->d8[0]);

Looking at the above, I'm tending to switch this to two put_unaligned_be16().
Or did I get the thing wrong and this is indeed a 32-bit value? In such a case
the commit message is not fully correct / clear.

> -	return spi_write(st->spi, &st->d32[0], 4);
> +	return spi_write(st->spi, st->d8[0], sizeof(st->d8[0]));
>  }

-- 
With Best Regards,
Andy Shevchenko


