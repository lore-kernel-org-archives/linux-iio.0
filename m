Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796298753;
	b=US5F6HSNQXVlM+Cj1Gqha+jl2ZcDjVPLfeDTdgSeNErodtuZEwGOMzSAFjWiMNd35loI
	 dLVxYVRAKpZbBd3rCFgokszmTTt/isRLGh3c05D2fznubhQPzwN821acJqFbqJMk+G5gu
	 Kpat/xoMDiNSR1fLf4dw31CH2PaGGFXchHq8VOtBvUuPL1ZGRuZj/unl/TFYMUKj1CJ3j
	 kxm7nANNXzokmvV6t6rn0szj1FpkT/SdY3/fOM2XLBds0SX4dGx4cwGB8ke/JeMbcodYL
	 6huAhuwKqmRPtrE3QpcpquBlOmPgAFETbEpgop4e/FhQv1mpO6ioybtTcbugyPVRJmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796298753;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=MFN2SCsumErwF3AXi09GsNszvCHDbEmlLQ1dbEy6Png=;
	b=MAcFjJ/qgc4aZvofOnAwum3PyW1jF9Zy/yNRlNbMxNlO5jGOSnHlTJgEyrJBUNujnAL9
	 ++GiD/J+JBbgwXqJ1CVyvyu6aMxG4eQvT+WlAtSUXXewPuR8l6C+YmvtPNi+Hf9+L83S5
	 rUjTVpacTqONhq60VqMhlAtwLKiimVfzhRd42sk8wZ8HvCeSPo7xBENbpGOrSzeeSsUsc
	 1xMPQR/JjqHEYolmQk3Bu6NtKl86Y7h/df0eBkHbP9TGNYwUwXU0pfbASDCmF/i+jXJgk
	 4XFLIYIFCj3oZd+SP9xwMGpRmw0onGWgc2ReTPU8bbhJP+yy3Yt7L3P6siIIIn1ytCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DNUPAzzV;
	arc=none smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFE8F606A322;
	Thu,  3 Dec 2026 11:52:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFE8F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DNUPAzzV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796298753; x=1827834753;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=MFN2SCsumErwF3AXi09GsNszvCHDbEmlLQ1dbEy6Png=;
  b=DNUPAzzV9rFZqsaOhDiKkjk2RoRBZNWrqgtUPylLFyGJsUsWQfgzOjUQ
   vxTlB1XjIilp0xNgzB2/VXaglGoDDtC3ac/V1YmZAaWBzxtjhpn58VXOj
   FKQHLCzeABuvGBm3EgNwyVENdLaK15a2eJ3yatswCt7wzlJkkFvJKlJHt
   lj9rjUMHL1WfvG7RTcACsvIxAlDMSMhBnnVM4JH7sdUfP2sKBkITZGh/W
   Mt/sNqzwcmvamhym/br6Bnh02ueuJPCG+oeE//Q7N3EnjmEvMzlk5ywKQ
   i3CJDSq49zRKM90hqqZfqcaP8Yp4LVuHBvjQLEE5n5MeEaS8j/m2rtkG6
   A==;
X-CSE-ConnectionGUID: dvDYizixSeOtXAz78gnWwg==
X-CSE-MsgGUID: p0PI2mOdT3aBA9agLEId6g==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5261264"
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="5261264"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 03:52:32 -0800
X-CSE-ConnectionGUID: pa4+eqEgTteaXstmHibjqA==
X-CSE-MsgGUID: 1pI0s5woTmSle4bR5G6p5A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="15544428"
Received: from inaky-mobl1.amr.corp.intel.com (HELO localhost) ([10.245.244.115])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 03:52:29 -0800
Date: Thu, 3 Dec 2026 13:52:27 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Donggeun Yoo <donggeunyoo.kernel@gmail.com>
Cc: Jonathan Cameron <jic23@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>, linux-iio@vger.kernel.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/2] iio: proximity: Add ST STHS34PF80 driver
Message-ID: <axFX-zLWEgHF5EdS@ashevche-desk.local>
References: <20261203005055.26666-1-donggeunyoo.kernel@gmail.com>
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
In-Reply-To: <20261203005055.26666-1-donggeunyoo.kernel@gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Thu, Dec 03, 2026 at 09:50:53AM +0900, Donggeun Yoo wrote:
> This series adds support for the STMicroelectronics STHS34PF80, an
> infrared sensor for presence and motion detection.
> 
> Patch 1 adds the devicetree binding.
> Patch 2 adds the IIO driver, which exposes the ambient temperature and
> the object temperature over I2C.
> 
> Presence and motion detection, the interrupt, buffered capture and SPI
> are not supported yet.
> 
> Tested on a Radxa ROCK 5B+.

Why a brand new driver?

-- 
With Best Regards,
Andy Shevchenko


