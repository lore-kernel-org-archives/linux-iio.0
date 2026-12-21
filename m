Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797884194;
	b=lVvb77928HGVVyRMCs42Lx58C1vcD1N2M0YsSHxkceFDOC9SIm2UFRKE+N27QR8qzgfc
	 Hz1cYb9Tj0rZ5p90pQSB0WCCSF5P0QZX9rnWqltwfmLW4tzoVZ3cs3RzZV/6xLzm35d74
	 cnD1hYmZqJcsRkh3BVJU+4eGWIovjHK0aXqkZZSc8GLjptK/fq+al3UXet0wbaJ1D15g1
	 OvAWLjaJFaw+GnYPNJrj2RTnjrNw/YXdl5tkGZIm6iW7PmPbPojyrkv16kW/MSjYO/dXT
	 cBoCn44h47eaQtsoXTVwgy76NL5UI+2dtWsRumZOLk25fRYMmvKiY+ZeQLaR8jEa/LQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797884194;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=afFFJjEW5R5vd8N9logE072QRV8xWFKDvpM6IXgni7w=;
	b=Sm1NWUoaE7PKQY0e5sei0gizGCmOq4LTHdt5qmzb02LueVcGX46+CetGPEdg+ai8Lfpt
	 7ylYmjpuJ9CR1iUwZsG+Vf4BYtngpwOojEuSZ6QEm0BsXL51DFO/+eBwk+dB8tq5ScnaL
	 xrjzEN1DknSLkqJwLhz0iUAHWfZvdKu1EvkO6kebsM+LeNzNGVg0jDGA+drHYLG7F/lXe
	 XEYsCyqREOCO0flvykuFLo12pgLsQY5C+es/MGvHHO7x66r//FBZUpkoNElCDRhwAuDHf
	 kOcbj8zoYMfo+MjgXzIwoHhPHVI9xlEhr3u84JCpPHez39eTGXAQ0Xzb4zMZgpE1zsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kUpMAW6K;
	arc=none smtp.remote-ip=192.198.163.8
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A217C606A31A;
	Mon, 21 Dec 2026 20:16:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A217C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kUpMAW6K
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797884194; x=1829420194;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=afFFJjEW5R5vd8N9logE072QRV8xWFKDvpM6IXgni7w=;
  b=kUpMAW6KpYQrqN9cSL0kywUeosTFER+HatOHmDiNuZRPE0+N3zK/kMpr
   SAOrbz4LITzfpCwFiSERw0DDsdFHg8MvTGsRknC0TEpVWLTKsewDDyMsV
   CU0hSwbEe3sULpjen32DBGdsCCL6K45fw0vlewuIGadGCnn9vOE0vzut1
   mCcx10dvAfIWvPXv2azk72bUysciKzasNM9rB+jjMNxOnKEiz+t356p0c
   WjdlFw5beqDrUrs52Fw8pqsF2IIn/eNDjDCr97vel5tgV1nZwQSzja8Cl
   OVMsDQHGSLcPQMD5JfGQdd1PEeB0dt5DeXzBven+EJrAIDkabTVOOsl5E
   Q==;
X-CSE-ConnectionGUID: 8r+2Mko8TKu9MC1baxftDQ==
X-CSE-MsgGUID: sTbgRLcBQRqrEvAOX0iD/g==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6867997"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6867997"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 12:16:33 -0800
X-CSE-ConnectionGUID: XK3PsOncTFOclZ4tT4dFhw==
X-CSE-MsgGUID: LbXODmecQYaGKvyw0sEISA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="19385212"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.245.149])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 12:16:30 -0800
Date: Mon, 21 Dec 2026 22:16:28 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Yuansheng Yang <0xbeac@gmail.com>
Cc: Paul Cercueil <paul@crapouillou.net>,
	Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>, linux-mips@vger.kernel.org,
	linux-iio@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] iio: adc: ingenic: request IRQ with IRQF_NO_AUTOEN after
 setup
Message-ID: <aymJHN--peJjo5UA@ashevche-desk.local>
References: <20261221161034.557248-1-0xbeac@gmail.com>
 <aymI-KSc8jv_gKx5@ashevche-desk.local>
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
In-Reply-To: <aymI-KSc8jv_gKx5@ashevche-desk.local>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Mon, Dec 21, 2026 at 10:15:57PM +0200, Andy Shevchenko wrote:
> On Tue, Dec 22, 2026 at 12:10:34AM +0800, Yuansheng Yang wrote:

...

> > +	ret = devm_request_irq(dev, adc->irq, ingenic_adc_irq, IRQF_NO_AUTOEN,
> > +			       dev_name(dev), iio_dev);
> > +	if (ret < 0) {
> 
> > +		dev_err(dev, "Failed to request irq: %d\n", ret);
> > +		return ret;
> > +	}
> 
> We don't need the dup message. Also the ' < 0' part is redundant.
> 
> 	ret = devm_request_irq(dev, adc->irq, ingenic_adc_irq, IRQF_NO_AUTOEN,
> 			       dev_name(dev), iio_dev);
> 	if (ret)
> 		return ret;

You may drop the message in a separate patch.

-- 
With Best Regards,
Andy Shevchenko


