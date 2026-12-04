Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796385692;
	b=kd2gBef6TBCIZk6J4idSrxma29hyItMZguz4PRsLsfcG1CalwyRHz+X/gFd7QBZEzYq/
	 DmnEzPKnlsKf+oKK8IYjge2KklrIkCLPqvjKj9dB2xmKEPtaHS3Bzqdv67JfW3RxT6Coa
	 LoWwJ3xzZw1tJaiyi0dU7F/jcafj9bKAnf7ENbopplLz00hwZ/NTSo7/m5ucCuJ4oyNVc
	 k5ebPQe4e5z+SG/IUvK5rcFiKdDacoGytct7NMUHrsHDXUDL9+yUE9Xxd5MdD7+9LOmGN
	 cvA3fy9ujlZ5DXBV4hfzo31hlDIfBQjKFNXzUjHGgsgLZcC0dN7nm2s3nJLgwz9QaQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796385692;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 Organization;
	bh=KQRBx2Bk2WhjtYQcsPOtIHMn/tFQ+P0hsLKSK6yvqQs=;
	b=qlQooiCKrxkdM88yVyv+A2HjL31zHEW8MeRNPYOjBJIfjGmUVxYskmrS3/ORYnipqsHj
	 I19ddEK8N05d2GFhp+9Y5A4vUZGZiQkN1yk0c8V2GKqsPLlFF+tukJEOxhEB+LZwsXD9s
	 iQ8pz9S685TgP/tDlgBLDlpvr5V+7qMofsslzhys+8T6nqu9+vEfTK1fnKay9m+QPkgCJ
	 5I1wN33iwI0B8Jp2eGJJ+wXWv9DA3YlcwUYqcx+eyIEHAMznZ1QE7/b+BP3wb5tJglPPl
	 bOn8oheWrCFQSn/+VE0ZsIC/Oac5Bj8FXo7p+LgSSFJWyjG3QElmaRaOfE4qfn6sSOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=g+Lf9eB5;
	arc=none smtp.remote-ip=198.175.65.13
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C6AE606A32C;
	Fri,  4 Dec 2026 12:01:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C6AE606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=g+Lf9eB5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796385693; x=1827921693;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=KQRBx2Bk2WhjtYQcsPOtIHMn/tFQ+P0hsLKSK6yvqQs=;
  b=g+Lf9eB5FLKk8ve9K06slAzt06ybK2gjVJ4lwiEmVT/8S5ibSrNnHECe
   9mBPxypGnzjpijqD/ob+NAwNgQzcCMXoKUte0jg5f8axyiF1fSqte91iR
   h1EME9GkhMqeKwdCbXlCWQgnKBqyCvSBnF2oxrRi4srIJRcAr7xMDiEGT
   QS2zPvqB82PVCJi23QoDI8xCf2EoiKGF5X95m6YxeY3fORTfQO1zO4oZA
   gzuf/AVHE8jMZ6v6OnOHmqCB5WGVz3tLMr/r7OczfldW+yCjQRhKxs3FD
   zJZUrFUETVtdvTaYtZKdgC+SfnF0/Cs1ff34cc/gPrMKAw+bCOmHll8EW
   w==;
X-CSE-ConnectionGUID: 1//FR4VfRd6S/BISCTGlhw==
X-CSE-MsgGUID: xrC22bhRSviCd2kE4+0WXQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5280260"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5280260"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 04:01:32 -0800
X-CSE-ConnectionGUID: 4o6BW+d1RbuJzIL1g3GUaA==
X-CSE-MsgGUID: waEle7s/QaaxY3qAzQaVCQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="14377192"
Received: from alekseim-mobl.ger.corp.intel.com (HELO localhost) ([10.245.245.10])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 04:01:28 -0800
Date: Fri, 4 Dec 2026 14:01:26 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>
Cc: linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org, linux@analog.com,
	Michael Hennerich <Michael.Hennerich@analog.com>,
	Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Arnd Bergmann <arnd@arndb.de>
Subject: Re: [PATCH v2 06/11] iio: adc: ad7793: use
 spi_get_device_match_data()
Message-ID: <axKrliK1wUxVnN2A@ashevche-desk.local>
References: <20261202-iio-adi-legacy-platdata-v2-0-0fd64abe73f4@analog.com>
 <20261202-iio-adi-legacy-platdata-v2-6-0fd64abe73f4@analog.com>
 <axGazhTj9v0QZTgo@ashevche-desk.local>
 <axKncgviiXU9ls2M@nsa>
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
In-Reply-To: <axKncgviiXU9ls2M@nsa>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Fri, Dec 04, 2026 at 11:44:22AM +0000, Nuno Sá wrote:
> On Thu, Dec 03, 2026 at 06:37:34PM +0200, Andy Shevchenko wrote:
> > On Wed, Dec 02, 2026 at 05:05:38PM +0000, Nuno Sá wrote:

...

> > > -	st->chip_info =
> > > -		&ad7793_chip_info_tbl[spi_get_device_id(spi)->driver_data];
> > > +	st->chip_info = spi_get_device_match_data(spi);
> > > +	if (!st->chip_info)
> > > +		return -ENODEV;
> > 
> > -ENODATA
> 
> Oh, is this now the agreed code for the above?

Yep. The rationale is that ENODEV and EINVAL are way too much overloaded
semantically. While ENODATA is also used in several cases by several APIs
it is still better fit.

-- 
With Best Regards,
Andy Shevchenko


