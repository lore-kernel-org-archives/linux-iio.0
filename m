Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444943;
	b=ej0eWVi9+IBvoixC2YkyZUzw6ZhUlpVKwNDPUkZD/kASk2XJTPd5ptDMoYcM+yym0Y0n
	 3ViZqB4TK00Xd8TfDluKUV0C4L6KpvWGsqyti/1WEe0StgM1lT+WK0aqnh1Zojrp9bLTe
	 QrmHC66cfT5H2dXS1+48GwVdIWvX1r2KyFmLraUY63A70eTqP6vRfci3eMeW4YsACRClH
	 EahbVZPw4RH8mu5jAkvK2F2RKsbmMmAEkb5b4OP1PQa4fEKNtQUXRLG3o3PaV7/yCUW13
	 L8LsKB7ayjfIXw2MWEsNQ8FZZzyIyQkSlNMqGkAvTcSpjVkbAuf5q1tp6ccmy0oP7Qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444943;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 Organization;
	bh=oP4jNOKG16l6SJTVM0gzKjBdZR1Fw8EAN5YNxzk1ELk=;
	b=KF9+0D1rdXvCdGTLfqVLVbIxyUtBqIvQY7eS5HodZh/6D8v8SgrUUh5rd4+x9ryRMYL/
	 2TM7FmOe/pKCHYkPx2DOnma/rBDIlUgugbaGWe/MhdrhJexnR+PTdVbA/eIKCRJdcqVAI
	 dO0YnMhwtGRgqgmfC93PZB/16khQXS7rXWjH3no3qGApa0j35aViO4sFVV7e89CDT178x
	 wk0BdoxwrCu5bCbjPByxjmHLQvZ0dO/56dCxjMRCDzKm92JB3260Ry3FZBNLcKTWYuak8
	 SYBtn/n94j3COmAR5SsvpT+OPpkaohNOHj3cF3OdzFdDX/BdNVEx835M3/D0kouTcEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DmelFire;
	arc=none smtp.remote-ip=192.198.163.12
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E1C8606A320;
	Wed, 16 Dec 2026 18:15:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E1C8606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DmelFire
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797444943; x=1828980943;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=oP4jNOKG16l6SJTVM0gzKjBdZR1Fw8EAN5YNxzk1ELk=;
  b=DmelFire7QeOWhwxkq/6hlQ+Ov37u2deemEQ/S1Nfnqqo27p81bNKbP/
   avmhdJa3tcvg1MsiCi9WToP9QEO6lb+faaKSerCNSHzl6it+1HXJdoYyB
   0GbMEVW2cdHBtOR64Hn8agC7VuO+BfnP5Jmfzdj8CpYxZV76hzv00Mgps
   OVAv5ylJFwuG3XbALkH/gOryilLHeQQTUshQlPo7/CbavqoTjw0ndhE00
   cXbn399W2cLy665mLlKU38WDxiZt1LG5eovvyetrzqL5eWZCEkNP22ygZ
   gNkI2xZwTVoxg5b8kLxhVTC/QYIc51VdPltL0j0GWppiWK6mFIwNRE/ji
   w==;
X-CSE-ConnectionGUID: r4OndzKgS8CSchDNmmgUwQ==
X-CSE-MsgGUID: wgrJWiZGTm29sjHbNkBOjw==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6453361"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6453361"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 10:15:42 -0800
X-CSE-ConnectionGUID: rxanbiJ2RAO42c0vuVHF8w==
X-CSE-MsgGUID: Ea95+PUYR7mVD25Doqv1iQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17187313"
Received: from ettammin-mobl3.ger.corp.intel.com (HELO localhost) ([10.245.245.4])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 10:15:39 -0800
Date: Wed, 16 Dec 2026 20:15:37 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>
Cc: linux-iio@vger.kernel.org,
	Michael Hennerich <Michael.Hennerich@analog.com>, linux@analog.com,
	Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Andy Shevchenko <andy@kernel.org>,
	Pop Ioan Daniel <pop.ioan-daniel@analog.com>,
	stable@vger.kernel.org
Subject: Re: [PATCH] iio: adc: ad7405: fix missing BIT() in
 info_mask_shared_by_all
Message-ID: <ayLVSaBw5biMV7C6@ashevche-desk.local>
References: <20261216-iio-fix-ad7405-v1-1-46be84152820@analog.com>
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
In-Reply-To: <20261216-iio-fix-ad7405-v1-1-46be84152820@analog.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Wed, Dec 16, 2026 at 02:56:43PM +0000, Nuno Sá wrote:
> IIO_CHAN_INFO_SAMP_FREQ must be wrapped in BIT() when used in a mask.
> Instead, plain IIO_CHAN_INFO_SAMP_FREQ was used enabling ABI not really
> supported by the driver (and not exposing the supported one).

Good catch!
Reviewed-by: Andy Shevchenko <andriy.shevchenko@intel.com>

-- 
With Best Regards,
Andy Shevchenko


