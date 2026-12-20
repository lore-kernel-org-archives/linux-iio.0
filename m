Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797765577;
	b=RiMxeBbqRCsWX7AgerDlxmmwEiYGq7lUondIdn8WIqBvdwk9iAXyIYDPB9Fjw/MXWEbS
	 52l0Sc5zyAG/DpYtNiX9LuA+kQZQBp2ywWNtsqMlb1Gkc7zOg6dubcCwUpolHAlA9cg+V
	 xxAnpFm9sgdj8zNUUNnMcP628WyDWADlmSkAqlJjYVSPPcDe8xxm/I1yADEC+2oj/oBQv
	 ZXCBIV7fTKlhvE6EnwkllfFhShDWiOhQa4GpN60Cm3D1qA0vJ+m5zbzbjf/XnOD/0vO8v
	 CQbzRN5+uaL5Y+wOGkmdeAM4SORo65ZyRxMpER5xYec5T0dzq76tVH1AMA2Lj8LdKnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797765577;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=Ikc6NvdusZcDmOoJ9GcrfLJP1BQHYJ0agd+REF7DhOQ=;
	b=RdZpwUNhvZvpnnsugw1YRVtgfaxC5+4qbSxD4RlZedhzWddWsdAb1/t8kkhq6uKSbLtt
	 AbcKZatFqHDmqDgtSRTAKN7bnAHRY/qOb4+1zMcE19K2tt7X0cTTNRgaxrC6pXH9qg2j+
	 eEc1Jwa0VUDzkhYrMH/R8JVKEtC3gftl494yNDc2/fHxvC8UQ2IocwGnXrsZE3ibKpUKy
	 8oAxqvwiqBIe7V06ePGdFWgWwQznaWzheGRlRNX7hY3P3E+pxuIFnjnv9MRzP+WSRDNCo
	 2pOFunh23uprvUmjMvSN7cmny/vwBRjawceptH4fDGe4tZiVtlAuXrybC2EjwbL5KlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=AT2BKhuI;
	arc=none smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE5DA606A31A
	for <linux-iio@vger.kernel.org>; Sun, 20 Dec 2026 11:19:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE5DA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=AT2BKhuI
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797765576; x=1829301576;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=Ikc6NvdusZcDmOoJ9GcrfLJP1BQHYJ0agd+REF7DhOQ=;
  b=AT2BKhuIyp5QmemltD1a/0KZQnh/YprAnz3a0s4oAzWv3D6kNRYMNbZS
   fbmnPj16qAR1xR3PRg9XqwfWnFNj2ohlJvf2DmMoKmaMr8fwGDW6avdU5
   l4t5k/F6a/s/GIRTtWW6bdhnSYQPzfCtb8d+mlE38pl0JDMI/YsWLaEya
   q2VQ5nyNqCeqmvrVfTMWhdoNX2CYXzRuignKHKA7v2ezHRRV49pU71NRd
   GUJh2JUySUgti8q7qpwnOW/5X0vW2/KlsEpVN4MJurqyIrhxj2dpLSuhJ
   liJHco5QuS9uqi4lUn4ExTHM2s0+5iyvf6rgoSrkip9IrNeDdluM0guLR
   g==;
X-CSE-ConnectionGUID: 3/iq/niVTXe7qj71dXEMgA==
X-CSE-MsgGUID: fbEb+jxeQ7C0a8QpvIA4uQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12001"; a="6884420"
X-IronPort-AV: E=Sophos;i="6.29,116,1794902400"; 
   d="scan'208";a="6884420"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 20 Dec 2026 03:19:36 -0800
X-CSE-ConnectionGUID: UYcMu3TsQAKYdEH7aO5Vbw==
X-CSE-MsgGUID: 0Q18w/y0R72v9Fj7ZnmedQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,116,1794902400"; 
   d="scan'208";a="18178951"
Received: from ettammin-mobl3.ger.corp.intel.com (HELO localhost) ([10.245.245.48])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 20 Dec 2026 03:19:34 -0800
Date: Sun, 20 Dec 2026 13:19:30 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Vineet Thakran <vineet789thakran@gmail.com>
Cc: Jonathan Cameron <jic23@kernel.org>,
	Michael Hennerich <Michael.Hennerich@analog.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	David Lechner <dlechner@baylibre.com>,
	Andy Shevchenko <andy@kernel.org>,
	Esteban Blanc <eblanc@baylibre.com>, linux-iio@vger.kernel.org,
	linux@analog.com
Subject: Re: [PATCH] iio: adc: ad7768-1,ad4030: do not divide by a
 zero-rounded PGA gain
Message-ID: <aye5whdiY4Sz5_co@ashevche-desk.local>
References: <20261219181335.348114-1-vineet789thakran@gmail.com>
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
In-Reply-To: <20261219181335.348114-1-vineet789thakran@gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Sat, Dec 19, 2026 at 06:13:35PM +0000, Vineet Thakran wrote:
> ad7768_calc_pga_gain() and ad4030_set_pga() both round the requested
> gain to a fixed-point divisor with DIV_ROUND_CLOSEST_ULL() and then use
> that divisor on the right of a division:

Then do two similar patches in one series and move the comment to a cover
letter.

-- 
With Best Regards,
Andy Shevchenko


