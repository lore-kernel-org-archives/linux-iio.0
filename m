Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796294031;
	b=W8/DcCmSQyhJRxUv7MwXEhSC/ftfxlsYcajQIZDr+TiIfz5zPdbYZXN4UqyWOTJkhqEe
	 qIJGFR5Rf3HkKlVJoAnZh0sixkqGNfm/f5gFyHBFO2inCvHw92gKyxD2Lz3N61zmJHm9p
	 sfBiHPmUAcuOZyWSPzK5lr4tg4HFtiSTQLta/Jashsuq6WSQOJES7j67GnxyvZqdTq+lV
	 5Wm4V3OSu0K3VwyCeI7rvFe/5B+nCipzgCk/GkhFK8fBy9GdYGnA/MpKK5r2ynjO25UcY
	 p4h9gKZh3aXJ5OVE3PRqfnYBjcUxFSmWqiBBROEYx30PYmjrSGOUfxpDlF3Sh95pMIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796294031;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=dPj+e+e5TSiBd/rav6plgzewf4TXZfnZy2ITBwNpT0Q=;
	b=cV2zhj5+xIgi6dGEfeK5fbH4ldjzrwA2EJtdNdGQHjQOD1q1srXhxyQioovd4HAVvi30
	 bKp19tU5KziYz0tpUVcwpNdiXak4UzMBVWGshCYOKVlK8X4R385tDcjcKKuo2u+1v1HuX
	 piVzwK7WjaHHEZKsj63MBIC41F5ST40nz3GA8KB95NyRD6sQ9zEEtLdmAazHW/VSW8rDt
	 mN6jTOG2R+D6JveshplfMiPAtRGucvLh/Lp4dPoRHrWtIpR19X9yPYn186WKywGH4ZLc3
	 QbTfjBldS9Ol7JaKRrP4q9vEENf1gRiL1LGviF/hvFE2/yjwVZMwZ74QBSA/hJJXhOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MeYjSe0K;
	arc=none smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9824606A322
	for <linux-iio@vger.kernel.org>; Thu,  3 Dec 2026 10:33:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9824606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MeYjSe0K
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796294030; x=1827830030;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=dPj+e+e5TSiBd/rav6plgzewf4TXZfnZy2ITBwNpT0Q=;
  b=MeYjSe0Kt1rSdYCvubQVQvBEAglyzBP27HzxpoHe9xLab5WIYopUjCRM
   73irB94tLwkEkBiGJdq+m1OUVj5bn/VznrQLmAsekGhjhJmmGOANeK6KL
   MbbzY73WvZ7rvsbe9VsXdEIGQSESUehN7hvSw6k2FnV+PR8T3bTqwKmeu
   ujDkw/ZBoD121HFbL9R0ddOq68iwsPFZTfCIQhscF/1+B5bAz1BCFAQFX
   uZ2HkS7I9pe6+c3G3+P8wqVIMypKYJD6CzLrHpjisYoPMN5PcdWFhK4tN
   Mgh0ouusmO5E/YHeLli18/r0DlfuD3TeG34NMUWBzqbqozCQVhGsNue6n
   w==;
X-CSE-ConnectionGUID: LKulgXtjRjGUXfbQqpSzVA==
X-CSE-MsgGUID: gMnf5Q83SmauubbMZ0POPA==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5265461"
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="5265461"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 02:33:50 -0800
X-CSE-ConnectionGUID: oko9cuN1REyzdu/preYV8g==
X-CSE-MsgGUID: oyjkB8x/R5eYCatV5Om8nw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="15443033"
Received: from inaky-mobl1.amr.corp.intel.com (HELO localhost) ([10.245.244.115])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 02:33:47 -0800
Date: Thu, 3 Dec 2026 12:33:45 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Punnay Sharma <punnaysharma805@gmail.com>
Cc: Jonathan Cameron <jic23@kernel.org>,
	Michael Hennerich <Michael.Hennerich@analog.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	David Lechner <dlechner@baylibre.com>,
	Andy Shevchenko <andy@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-iio@vger.kernel.org, linux-staging@lists.linux.dev,
	linux@analog.com
Subject: Re: [PATCH 3/4] staging: iio: impedance-analyzer: ad5933: fix
 settling cycles readback
Message-ID: <axFFieNLGpmK_x0E@ashevche-desk.local>
References: <awmhXCDdp73f3Szt@ashevche-desk.local>
 <20261201160247.193713-1-punnaysharma805@gmail.com>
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
In-Reply-To: <20261201160247.193713-1-punnaysharma805@gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Tue, Dec 01, 2026 at 09:32:47PM +0530, Punnay Sharma wrote:
> On Fri, Nov 27, 2026 at 05:27:24PM +0200, Andy Shevchenko wrote:
> 
> > Are 511 and 1022 mentioned in datasheet explicitly in plain numbers?
> 
> 511 yes, 1022 no. Page 25 of Rev. F says "The maximum number of output
> cycles that can be programmed is 511 x 4 = 2044 cycles". 1022 is just
> 511 * 2, the max you get with the x2 multiplier.
> 
> > This is a mess with shift by 9 bits and plain numbers like 512 (511)
> > and 1024 (1022). I'm wondering what datasheet says about all this.
> 
> It's Table 13, "Number of Settling Times Cycles Register":
> 
>   D15 to D11: don't care
>   D10 to D9:  2-bit decode
>               00 default
>               01 no. of cycles x 2
>               10 reserved
>               11 no. of cycles x 4
>   D8 to D0:   number of settling time cycles
> 
> So the shift by 9 is the D10-D9 field. In v2 I added a patch after the
> fixes that gives each field a mask, builds the register with
> FIELD_PREP() and takes the limits from FIELD_MAX().

Okay, can you somehow incorporate the above information into the code comments
and/or commit message of the respective change(s)?

-- 
With Best Regards,
Andy Shevchenko


