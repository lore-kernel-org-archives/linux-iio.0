Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797630537;
	b=z1Ufw+ZrOgkERzOit1gLUohspLLaGN6VTIlg0Q3XYh3nbJZKVcgt4QdiraF/mT7ELnTT
	 bipQmUxit5nb+Wwo/ZO6sAsBjnjRIJaOo7GyrsHRI0rsvJMhsQOS9fg8n9InnRGimHonW
	 MYIxiJ/BTcAEjsZagiauoTpS6f2T1fsiIhHd0Vw2DO/XIufqhFAJO5xaZIB4+FDFuVeHJ
	 ucxegAOFn8EFMENsR+FLcrPtjT1t/zxypq5KuJR5qj9RVqenpPR9lkN5y/DMp7oaapPbY
	 QEIsJaKpP3xQocF1y6uYnQLz0FzrUxFBLN+HByRajS0Kb6dy0mMbk0lxGM51kCtWRsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797630537;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=F4gpZYtC2EGjOtN562Ei1KX4PqX51jKz35V9nYvWH7E=;
	b=MHbmbkTjnQVGMJsnWk2AJUOpqBQTtsdOeM715t0X92gWRQS7EaYnMCfWJ9VAGMD0JY2w
	 0QJTzmgNyiY5+wkjma/bWerBpYiNveD7L3KHxuBluKluaRBDKJhjk8SWa7WQq5l0C+cxS
	 dS3q0rAEPxLzHqtAudt60Ed+REYk7X7z4H6MvStY+ElNwaj6r77ZsvQxUBaUQG1iabJoA
	 ZdxYJIqwbpu8o5Y8qcgrvAQYJ4/dFpQgVT2akWie6KfZKXcNO5AmyvgcTnpzhKZBHePb2
	 XxNnVSOxr+m+yH0rQZorX7rjm1evbXflrYa7iilHu1lGJ7eFKetJ18hP4I/Gf/zdzzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OrancSS8;
	arc=none smtp.remote-ip=192.198.163.8
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D18B6606A32D;
	Fri, 18 Dec 2026 21:48:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D18B6606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OrancSS8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797630537; x=1829166537;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=F4gpZYtC2EGjOtN562Ei1KX4PqX51jKz35V9nYvWH7E=;
  b=OrancSS8H0GG2gBM1J2Wzo8rM44NNecwSGr2RiD85CZHlAPmGB7bJjo1
   JCHqTsGs9EIbdBKP6v4VogDZw0zICVjgwc5e3NM6bh83TN8u2wHcislCp
   NgX6y4tBTpcMI+8FYL5TDJvMAKFKU9TIiKLkh8rxGX6m0ZUaApTWZjSBf
   6KVOToVBm5+jiI8kL+AUJHH/eAKEc8DrMy0KMbwOWhys8QxSgO1/PKVb5
   PYkf+dl/QxgUDsHgXFqFy1zZCGrQRUKhU112sigHrsYMmvA5qaaUfn4mG
   1MdaNbfqQ+CEW+MgsX+U9fAEFEzXG3n78i3a5mEj+amf7WkYSSBS975fH
   w==;
X-CSE-ConnectionGUID: mJHaNZzPTQ61aCj2b7vmNA==
X-CSE-MsgGUID: HOeLz0usQ+yuExw81vCYug==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6685021"
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="6685021"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 13:48:57 -0800
X-CSE-ConnectionGUID: vdaGChvVTemA2+98X7WHCQ==
X-CSE-MsgGUID: MoC0hZPGQJSujXaeLjncRg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="17891445"
Received: from amilburn-desk.amilburn-desk (HELO localhost) ([10.245.244.193])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 13:48:52 -0800
Date: Fri, 18 Dec 2026 23:48:49 +0200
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
Subject: Re: [PATCH v3 19/21] iio: adc: ad4170-4: List supported devices in
 Kconfig
Message-ID: <ayWqQQwZUn05HbgQ@ashevche-desk.local>
References: <20261218-ad419x-release-v3-0-8c0cc98464b5@analog.com>
 <20261218-ad419x-release-v3-19-8c0cc98464b5@analog.com>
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
In-Reply-To: <20261218-ad419x-release-v3-19-8c0cc98464b5@analog.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Fri, Dec 18, 2026 at 04:10:39PM +0100, Janani Sunil wrote:
> List the AD4170-4, AD4190-4 and AD4195-4 on separate lines in the help
> text so it reflects the devices supported by the driver.

...

>  	help
> -	  Say yes here to build support for Analog Devices AD4170-4 SPI analog
> -	  to digital converters (ADC).
> +	  This driver supports the following Analog Devices SPI ADCs.

Why not leave the full spelling of ADC? This is a help text for any
kind of users, not everybody knows or remembers by heard ADC acronym
(yes, even if we are in ADC folder :-).

> +	    - AD4170-4
> +	    - AD4190-4
> +	    - AD4195-4
>  
>  	  To compile this driver as a module, choose M here: the module will be
>  	  called ad4170-4.

...

Shouldn't Kconfig be updated immediately when support is added?

-- 
With Best Regards,
Andy Shevchenko


