Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797635666;
	b=U5+7L1Zng8Y4c6ucYQ88qymZu3DKBMkMCjsiPJivWgHqs+VTvB5t0mJ6Ky2azlFJoiE7
	 4lvAA62Y79Y6TOadoB8JkZQoMqfv3pc5T6MWlnUQfqIATAqUyqsWci+yhPzaoX6yurMKJ
	 G0M25tyImtPIswT6hR6uPhI4ROdWXBE57F8nEXiMU1lDPN8qUDNB7HdbHvwapDufV68J7
	 A8XdgTX73TvrQygfHY3GKASF9beSaJR3aXBeGzuWwpCW6SOPzbc+JZUC0UfD+kzUW+nl5
	 ZLLyfy+TMebXNR4ORYNH/StyfIzoLoxTEFlnixKZGiUgcf8QmLl1VScpT+D6Uf5fmAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797635666;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=htaBYFW6j/Ez9RDc93lqIleJvrqn9L8AzAa0ZS3MYFM=;
	b=VBAaeie9dBa4aZ0WSIBt39zlzSsWK+SX64nkvy0Li4QaGypfCcqtd/U6GtEwu0EYh7I/
	 EtxVTvAkByh6KCvLe31l3vYez5H2U945Arz+eAsrqv/wuqJeZYV1bNwsCrH6/DpWyD7Vi
	 Z3kAm2awNfIHwvT6qGnqGiCHF63dZmGOSyZLTgpBNuAB2LITrrY94MQDex5fKwsKQ5BHn
	 uMbWH43GwaYGydhGg9PnE1dt9sK2zFlRvZi97ddxiPCGre6vibEiIZKRcf7JlzazlPrfD
	 8sv4GyKikXntI+ew47VGz8wAmgOOy3GeiSzNfX71t2/ZZaSIsYzNqRdofo4uwD4rNBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hgJdM4xG;
	arc=none smtp.remote-ip=198.175.65.20
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B94C5606A32F;
	Fri, 18 Dec 2026 23:14:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B94C5606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hgJdM4xG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797635664; x=1829171664;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=htaBYFW6j/Ez9RDc93lqIleJvrqn9L8AzAa0ZS3MYFM=;
  b=hgJdM4xG/Oko/Ymdfy1SuRQBXd3Q+XVQMCRbCEwejltnwE6xCJuwhkAm
   dWG4pdjNH31taft8HUnBNqzesayN+CAU8wf9PFYD6mO5cyFnN8rounuqY
   7kj7xghnuqnkYsIwIjJ393KAKdNiMCY+/D1e7TnyHyE0H5TbQ3AF1jDuO
   923X/ZlpXNrQwXZgRKfsdmkAecnc5i4k12+4ZmyvjTgvk7XN+aHfYxmra
   sTOJ/s+ka3U8AGL7jN3GLRHSMHbRFyyOI166+uhUhfedhypOZ/bX4qq+B
   41/+0ZP+PRDKR5yep9P6bv56/31KMPuKFhruDxC/Wz4vB2G3pCp7aT0ic
   g==;
X-CSE-ConnectionGUID: 8b/dL0VYSfedQ/v5oc+bQQ==
X-CSE-MsgGUID: 8twKBGRaTfi5wDKS0qo89w==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6850637"
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="6850637"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 15:14:24 -0800
X-CSE-ConnectionGUID: mD86tbk4SZuVbP1wW3dRmw==
X-CSE-MsgGUID: jmBhaWN4RUC5MNMSntj9Ng==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="18312069"
Received: from amilburn-desk.amilburn-desk (HELO localhost) ([10.245.244.193])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 15:14:22 -0800
Date: Sat, 19 Dec 2026 01:14:20 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Paul Louvel <paul.louvel@bootlin.com>
Cc: Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>, linux-arm-msm@vger.kernel.org,
	linux-iio@vger.kernel.org,
	Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Subject: Re: [PATCH] iio: adc: qcom-pm8xxx-xoadc: use
 devm_regulator_get_enable()
Message-ID: <ayW-TAKGPnTgzbK_@ashevche-desk.local>
References: <20261218-iio-qcom-pm8xxx-xoadc-regulator-v1-1-d8f4822662db@bootlin.com>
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
In-Reply-To: <20261218-iio-qcom-pm8xxx-xoadc-regulator-v1-1-d8f4822662db@bootlin.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Fri, Dec 18, 2026 at 10:02:04AM +0100, Paul Louvel wrote:
> The XOADC reference regulator stays enabled for the device lifetime and
> the driver never uses its handle after probe. Use the devm helper to get
> and enable the supply, which also removes the manual disable from the
> probe error path and remove callback.

...

>  static void pm8xxx_xoadc_remove(struct platform_device *pdev)
>  {
>  	struct iio_dev *indio_dev = platform_get_drvdata(pdev);
> -	struct pm8xxx_xoadc *adc = iio_priv(indio_dev);
>  
>  	iio_device_unregister(indio_dev);
> -
> -	regulator_disable(adc->vref);
>  }

Next logical step seems to get rid of .remove().

-- 
With Best Regards,
Andy Shevchenko


