Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796300513;
	b=ECzsHtJD1976HKelUCEIUbnDAerC9DAJ2975o83xmeg2gd/DmE2Xc/nH/PJ6PUViZv9B
	 3YnF0oMkVGaRgSl75CFU7eXf6aVMsIzXTuTfcbkwoZDqluSdxs+cnhHHCJCSivWbJamS8
	 ngS8G0i5ClfVrSVXp8NkzMfYRvmpKr+URGXu1t8VOweuVfffZJ1irgXX+MwNx7ATmHz3+
	 hKw4YT/Z3REVXFvqZw2Z4c6L4x0WAsablwTF24l6rH1kOeuff7m2Tp+66ctiFvop/jZDV
	 WKQ9+9Cu5Z662+MBS0aLDa9jjhXqP8GHV6yXqYxW6W646uQukhIOMxbpSWJZCqHIRSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796300513;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 Organization;
	bh=QZj2y9O5Iv3eKwJ4En1HgG4gK74vbwDppA0Xd/jlymw=;
	b=Raizzo67vDhHyEuhVFmulM8F4MOyFo7XkNmQTibyEfZC4E0bZqoy+pOwD7qOb8Gud72G
	 t6kIHp9k17SgwLUKjj8w8QMJPzNo7aPkFznujLc7Y/GPiE9xgWRUStkB2uZoKZ4f+NLQq
	 yWhrxQfpLq3GiieYt/KRzb7XQ+qZkMuw6js+z0hYUiQVOU5kI6KvzbS3DIBYgTD2m2+vC
	 E9G/pER/7QzmYtvZAi0Wrfu4TaYYTh4cKe2AG96Heua4MxhmaTba0eCGfoMoR4A7/JXAG
	 rJvcuJKfLyFa4k3/Fa/Hk/riaC2ZpFNhznamnNTC8uowhxJ9GFcnoa+rqLcRGyZwUdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=c3ewF5B3;
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6938E606A32C;
	Thu,  3 Dec 2026 12:21:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6938E606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=c3ewF5B3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796300512; x=1827836512;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=QZj2y9O5Iv3eKwJ4En1HgG4gK74vbwDppA0Xd/jlymw=;
  b=c3ewF5B3j8BQUUgIq/BNar2SwhfFt4I9Gojw3OXKCu+PlG4ehHWs7gHP
   aAepZc6s0v35vgh4RYMdy9Bm/jwN2JH4exdf3LHMhwdlwXhS0kyV5TzVG
   V5DA3cjCvo+JWm71UjCoTLxAVoN2wlZEX7rwVBc1ie2dzJwunP5AplyL6
   jUzRlrSj915nauhoKLrGqXejxrUGNt/Al0e9+tq/3WjEf5txSwJKYQX/S
   KWBwFmcES2GIa5xKMtbuKXV37RuB1pJ/lLEPk/DrlCGHKctanwDvI3qQc
   xekCck438arI9ZE2HHKukCjLlYECxjSd10aom1ChghA9kg1BBA2Mw007F
   A==;
X-CSE-ConnectionGUID: 4VvGwNNXR52TlhZPQ9niXQ==
X-CSE-MsgGUID: mBJTEKsjTpWONprkCGdSpg==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5169551"
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="5169551"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 04:21:52 -0800
X-CSE-ConnectionGUID: ViSd24PCSt2PyjHxc+Bpwg==
X-CSE-MsgGUID: 8ywxpU9/T6qhWv9g9KHaiw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="5276708"
Received: from inaky-mobl1.amr.corp.intel.com (HELO localhost) ([10.245.244.115])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 04:21:49 -0800
Date: Thu, 3 Dec 2026 14:21:46 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>
Cc: linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org, Jonathan Cameron <jic23@kernel.org>,
	Michael Hennerich <Michael.Hennerich@analog.com>,
	David Lechner <dlechner@baylibre.com>,
	Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Arnd Bergmann <arnd@arndb.de>,
	linux@analog.com
Subject: Re: [PATCH 09/16] iio: frequency: ad9523: always bypass PLL1
Message-ID: <axFe2gdOy2HhH5s3@ashevche-desk.local>
References: <20261130-iio-ad9523-fw-v1-0-9aee15b7a7a2@analog.com>
 <20261130-iio-ad9523-fw-v1-9-9aee15b7a7a2@analog.com>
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
In-Reply-To: <20261130-iio-ad9523-fw-v1-9-9aee15b7a7a2@analog.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Mon, Nov 30, 2026 at 05:37:07PM +0000, Nuno Sá wrote:
> As far as we know, downstream users of this driver only run the device
> in single loop mode, with PLL1 bypassed and the VCXO on OSC_IN directly
> feeding PLL2. Dual loop operation is only available through platform
> data, which has no users.
> 
> So enforce single loop mode and always bypass PLL1: tristate its charge
> pump, power down the REFA and REFB receivers and bypass the feedback
> divider. The remaining PLL1 registers are left at their reset values,
> so drop the PLL1 configuration options.

Sounds to me that this should go before touching platform data.

-- 
With Best Regards,
Andy Shevchenko


