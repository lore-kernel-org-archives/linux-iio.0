Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797636053;
	b=xi3LRL8dB5/tNYN3wtQTxWLuIxPOx+/ykUOagNZl2GCPiBWNReB9KJ7RzN33iRoeh9DT
	 qXo+To01dlHEPq0gnyxO4ehV6xOMAud4ErltmFAZbm8OvDblZc1XRBJCxa4FTXQGBdrjc
	 sBk6/6bzk2r3rQNabZAW5/42E+dElctCR9iHo3XRD3mIkb8CZSPkIFfqCJ24HsHQsZqrx
	 sPu7TnwxXvqMWuIGFmpTqG3XWKpDTmO//Mdz2VmkGhBjLBVJ0WfdKsrqbCRIfunmKuFmg
	 5ftOxYbQOATrdXIURDhbTeTsQAfEcWGjiZHpX1/YKsHPBq6XZn2RVxa6t4Ly9UscQ9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797636053;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=W9l/fPJcXrSJqyuq7aoDflIn8fLgwOURMfRaqqrTYX0=;
	b=10nUcAhJwKcZGkq12IwrNbfeRBZyRnp5WjBhECNCD/NPfBLvloN0LTKLsY7FbAHhpdX6
	 oCODGABPEEeNvwHnhhJnllAX4oyT7VSHix5P/bdpBmNf6zzpDw4i921kS9cVyYvWJ33mI
	 KB9xxoCCabN4R/ksucftanceDxtuaYz43NCIZ+5+kdkJFBg11I8cglO4UBZwig2IIn/NL
	 1AzBqFu/GAtHz13KsvlWVkcDR6140Dm5zG5VSYhATXYNITIbAJtpUMT7J+NH3dOIEBzEa
	 RHeiyLaOPJubgZKSz1ly/igu2uUUhyI/b2GSz4TSd+C9Ie1/92ZtESBslSfHftcTkFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EYoSmBfK;
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54FF1606A32D
	for <linux-iio@vger.kernel.org>; Fri, 18 Dec 2026 23:20:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54FF1606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EYoSmBfK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797636054; x=1829172054;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=W9l/fPJcXrSJqyuq7aoDflIn8fLgwOURMfRaqqrTYX0=;
  b=EYoSmBfKROpomsf+I4bi8a79Hx7uj9Jw64B+AcGub1zJmFhrEI/RVOGU
   xqMiPFNNeph/R2cKIXhYq0kP/IFxq4AHxHeA/oFrg7qwdWY9EDhfnrITN
   eYnyJqtDsS+lSi94HLWvAgNMJI04RhxfbutWCUDNWCV1YdkXeOhUOY2rf
   SKez7bJ8RxtEzfKU8SVbtj30bGErlKC8f7WA5RaajeKHIfXA2i6PbTElr
   YDl2mgV4+MasfM8oFuqowQDAUDRzn0O9qZk3kVjcz6a9CnTtmALtTVoi2
   8NX3ITqNcNu4wLx2G58cOIfezo5Folvw8wPmg/wZDW5tQ8fHTlg3VS8u/
   g==;
X-CSE-ConnectionGUID: 9UGuBc3UROaVB6MLR6xO7w==
X-CSE-MsgGUID: OqYIq9B8QAqirz4d+qtAFg==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6815031"
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="6815031"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 15:20:53 -0800
X-CSE-ConnectionGUID: YIQe8RnARF6+jQzqOt7QaA==
X-CSE-MsgGUID: +E6nF8nDQGSv5W2hY4hVtQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="18151284"
Received: from amilburn-desk.amilburn-desk (HELO localhost) ([10.245.244.193])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 15:20:50 -0800
Date: Sat, 19 Dec 2026 01:20:48 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Paul Louvel <paul.louvel@bootlin.com>
Cc: Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Kevin Tsai <ktsai@capellamicro.com>, linux-iio@vger.kernel.org,
	Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Subject: Re: [PATCH 2/3] iio: light: cm36651: use devm_regulator_get_enable()
Message-ID: <ayW_0FCqCH9P89Pl@ashevche-desk.local>
References: <20261218-iio-devm-regulator-get-enable-v1-0-b00a80ef4864@bootlin.com>
 <20261218-iio-devm-regulator-get-enable-v1-2-b00a80ef4864@bootlin.com>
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
In-Reply-To: <20261218-iio-devm-regulator-get-enable-v1-2-b00a80ef4864@bootlin.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Fri, Dec 18, 2026 at 10:17:46AM +0100, Paul Louvel wrote:
> The VLED regulator is only needed while the device is bound and the
> driver does not use its handle after probe. Use
> devm_regulator_get_enable() to manage the supply for the device lifetime
> and remove the explicit disable calls.

Same comment as per patch 1.

-- 
With Best Regards,
Andy Shevchenko


