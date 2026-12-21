Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797849876;
	b=JTJT1Ame+XjuuPusCxoT+QdMaNsPxK5O6MEMzGMrdg6/vTKEsi3LMshfr6Sdsqj0wurO
	 h30iXaL0cBcBbU2wJQSwepnVgGVjm5RIK3RhbxFCmk6elxs14YLpVBLpIUsyKQCcrVmUg
	 jp4Q8+LGflowamNhZ67K/As1Ys9S9xU9XZcLpHiYyniFwl8WBhE2lMZ3G1T9UHRKnWiDo
	 Mgi2V06EwUIDgb2MyFff1hrJxd9FF6C3fGFRLEdx0CR2jE2TIui1CfyovwarNy6BEuWqg
	 jdh0Jr7a31I8kB5S+EdJ+4ZScKQ4/uefNeGyU9XRKhW0IuZN/rJjiGJ3BEukWzDjQlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797849876;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=Gu0hPbiQXIrAdQHlFAq8SB2hSarU9c/hLtGr9mn1ky4=;
	b=mzjMcbJAsBXANd0xGmPTGiAWokFUskBVK3Kqc3Ch+46RZhKKsIEPOEBdci7yHZ147jML
	 RCldPagNAwsmWrMir5SsnFHPz/+4CkMK/6YpkpxparnNBIW2FCABD8uV+Bod6Tqbkbzb6
	 L94DCY6xj1EpoHu0mJ7DtwKoys2rFkxe75nWk+UDiIOxTWzU36FZrf+NHbzxNSxSgD8k2
	 rXBJr8vLYRorlIVZ0dyiXgdI+ozmeOnRzlEkgk28tjdb+9LF51CXDyvzb7N1l72uKKfOr
	 3QU25lbLEsZ47Oif8aaEGByjM6m2wMjWy20O9UNQospzpF2M6hMP2tNVpHEyDMnRgwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="FGNhVk1/";
	arc=none smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A54ED606A332;
	Mon, 21 Dec 2026 10:44:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A54ED606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FGNhVk1/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797849876; x=1829385876;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=Gu0hPbiQXIrAdQHlFAq8SB2hSarU9c/hLtGr9mn1ky4=;
  b=FGNhVk1/4A58hykgR2bxaRpFFfAx5rjJKpb106FGX95rGrHkvP2VjDyg
   Qvr4JUH9j5hVm+AMFveftRoouVJ7BeFaVkCPUyhra2oNQZNk0ERrv35XE
   9H2iRj4CrtqTfQeKyUWgmSPaUqyfDgKAWhFVC6iLu4fauD0iLA2+h6B3g
   Jns9MA9zTc6hB4aOqdUGohx3MdnCNnWa7CZ5awLngma1QBV/b4paJR9+a
   i4vWRV1RV+M6Ckgppb3q8F8XqnHzL5+wYyEvdIAm7CXV8zrKa6bzw3pqu
   IlZHLeZJliP6SWz9O/ZVhJ0Tlw6M/SQ3w2iyMj4opnjx07W0IWwH+cVZO
   w==;
X-CSE-ConnectionGUID: zWd98PgNQLG+cn7pAsUmPA==
X-CSE-MsgGUID: 6I7y/dirTeOwNkQao5QQqA==
X-IronPort-AV: E=McAfee;i="6800,10657,12002"; a="6814275"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6814275"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 02:44:35 -0800
X-CSE-ConnectionGUID: Y8KeJUJKQDqZuVA/0hM2MA==
X-CSE-MsgGUID: W6C1rXIzRlCxCI6ZrslPhg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="18926474"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.245.149])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 02:44:32 -0800
Date: Mon, 21 Dec 2026 12:44:28 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: NanamiKite <nanami@yosoro.hk>
Cc: Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Siratul Islam <siratul.islam@linux.dev>,
	Uwe =?iso-8859-1?Q?Kleine-K=F6nig?= <u.kleine-koenig@baylibre.com>,
	linux-iio@vger.kernel.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 2/2] iio: imu: Add driver for QST QMI8658C
Message-ID: <aykDDBYFBlZQEbrU@ashevche-desk.local>
References: <20261218-qmi8658-v2-v3-0-9fa5c570c5ac@yosoro.hk>
 <20261218-qmi8658-v2-v3-2-9fa5c570c5ac@yosoro.hk>
 <ayW4OmfHo2NAMdKc@ashevche-desk.local>
 <tencent_33D0154E10450E94AF4C884E060EA77E020A@qq.com>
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
In-Reply-To: <tencent_33D0154E10450E94AF4C884E060EA77E020A@qq.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Mon, Dec 21, 2026 at 01:11:35PM +0800, NanamiKite wrote:
> On Sat, 19 Dec 2026 00:48:26 +0200, Andy Shevchenko wrote:

...

> > > +	.reg_bits = 8,
> > > +	.val_bits = 8,
> > > +	.max_register = QMI8658C_REG_RESET,
> > > +	.rd_table = &qmi8658c_rd_table,
> > > +	.wr_table = &qmi8658c_wr_table,
> > > +	.precious_table = &qmi8658c_precious_table,
> >
> > No cache? Why?
> 
> v2 used REGCACHE_MAPLE, and I dropped it in v3 following Siratul's
> review since this initial driver does not use regcache_sync() or
> runtime PM. Active scale and ODR indices are kept in struct
> qmi8658c_data and CTRL2/CTRL3 are always written as full bytes
> without read-back; runtime reads only touch volatile data registers
> and STATUS0 (CTRL1 is only accessed during init/teardown). Adding a
> cache makes more sense when runtime PM is added later.

Then add a comment explaining this in a summary.

-- 
With Best Regards,
Andy Shevchenko


