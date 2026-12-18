Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797636171;
	b=2M4PJS66fY586q/CHwbpKOdXiY3zldcz3yNRJOr4KNSGVgQH21CHN8aqW9ZulVnnO+5T
	 tbjSXzCcFBFUl/XpHVukzWZQvWQY6xLuGJ8c7XM9qouDIrkfj0YTuCv8z9QOPLk8csZCI
	 tGc36u0eq8I6e6ERSGvirbxBzYHef+7IlPt5tj0RzoWI3mBU43l/+T7pFFdNifqxuppJr
	 5A4dDqF/TOx1SGTNfYVHZp7rggP9SzJ26uslu/zTXScmPrF+n94kPHPBJP2GBaFyjGbhr
	 vO+erAV/SWhoPSiismcjj6cOftXoBQbDUWP1w+aPz0DgZgX8r5FM8IvscgcOnHxrtvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797636171;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=Zv+nmFSrRs6xG4tgGtiPF7Zbd9Vu/Yv+31hcV7qjAFE=;
	b=OyHSCVU8lS10Y1+bgUPS+UEMcZ1goD01EQHz++MGRGabgP2PsqMzVJ/ghrHx4/ujsfzg
	 8nbYdeGFIRUysD8sqU1eb6/sMI+cpoetlC8oYxzmf8NzqMN4OT/rWj2RQCYWVPZQlVQhk
	 BynkH9DfRVHyLTRpZNXgKlgkW+Yl7VjHo/rDLG02SZ+lFX+nhAYV2ajuR3ixB4jUD0Oww
	 fr3aRsOUDqdgLBNoB40zRu58Ofibe4pALyaHjI57mpRvTMGub7S4l5KLBuZFL/mbnkbC+
	 C5N2blNABeQdUe/WugsoWHSMLWvuB5VuwkmQhEyQgTFJ4p+xn+rKAcswxvfZXN69ncQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=atWSfQId;
	arc=none smtp.remote-ip=192.198.163.6
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAF21606A331
	for <linux-iio@vger.kernel.org>; Fri, 18 Dec 2026 23:22:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DAF21606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=atWSfQId
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797636171; x=1829172171;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=vuP6CLsTSg3rOuWj5Tu2XcnUr7oBHG2pNgo577DM7ek=;
  b=atWSfQIduSrc5Bs2DTbe3hzdpBalk4LOdNSMGIcFLdGN4lY315xCAS8S
   arUr7DxIFM4maH+sokbmsoQQqZAPvK+HEb2R5ARXWPiAfUX3TchrSHJIF
   jwWr+Uwi7lfprU9zlNUCngDEmFEyp1sDgt8w93aLY1yXBySoCG3tw1x/G
   JVaTNWYaUnFQCfePVBMshAQ63UKpDY64btS8d6+8gWK6a2MQkP8Apasbg
   EdYH2kn1TI/gF1AVb3OgIQnNklJkt27hzhqrwgmEi86WYLEVBlWuZbbcH
   sJg3zB1ilYFcSpjFGqcBhVeCGspmnYHmJ57YS3Z6p+DB004ABEZ/QEfsj
   w==;
X-CSE-ConnectionGUID: 0yV1pSY0Shy1M2uGg7kfEA==
X-CSE-MsgGUID: CCgmxsVAQgeEvDO6iN6UFg==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="193287"
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="193287"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 15:22:50 -0800
X-CSE-ConnectionGUID: x5aayboKQiiyYHQpiiPfSg==
X-CSE-MsgGUID: 5jomtSvPQTW2ZISj2mOFfQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="18043079"
Received: from amilburn-desk.amilburn-desk (HELO localhost) ([10.245.244.193])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 15:22:48 -0800
Date: Sat, 19 Dec 2026 01:22:40 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Paul Louvel <paul.louvel@bootlin.com>
Cc: Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Kevin Tsai <ktsai@capellamicro.com>, linux-iio@vger.kernel.org,
	Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Subject: Re: [PATCH 3/3] iio: light: gp2ap020a00f: use
 devm_regulator_get_enable()
Message-ID: <ayXAQObxaubHMf0i@ashevche-desk.local>
References: <20261218-iio-devm-regulator-get-enable-v1-0-b00a80ef4864@bootlin.com>
 <20261218-iio-devm-regulator-get-enable-v1-3-b00a80ef4864@bootlin.com>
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
In-Reply-To: <20261218-iio-devm-regulator-get-enable-v1-3-b00a80ef4864@bootlin.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Fri, Dec 18, 2026 at 10:17:47AM +0100, Paul Louvel wrote:
> The VLED regulator stays enabled for the device lifetime and the driver
> never accesses its handle after probe. Replace the manual get, enable and
> disable calls with devm_regulator_get_enable() and simplify the probe
> error paths.

...

>  	regmap = devm_regmap_init_i2c(client, &gp2ap020a00f_regmap_config);
>  	if (IS_ERR(regmap)) {
>  		dev_err(dev, "Regmap initialization failed.\n");
>  		err = PTR_ERR(regmap);
> -		goto error_regulator_disable;
> +		return err;

It's now

		return PTR_ERR(regmap);

(the dev_err_probe() conversion is left for another day).

-- 
With Best Regards,
Andy Shevchenko


