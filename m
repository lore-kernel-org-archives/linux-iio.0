Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797384635;
	b=aLVdarsLY3DBi4q809Y7iOoXuBxD61bZV5Y3i+HjM4Ul4c312ncsrdZ7j+e6wvLFtNi/
	 8q5PAf8x2Hvc89I0jOrqb6i0nafOsTya9qELgZiTRY6V6i23+iNPPRo0D5ICz7b9HI0y+
	 N8g0Tly2PWB36DBQ+3ZUrA0Hj9aSQjwLWgMZ/Fd6cSovahGYiicumZEbXtSdKSoZ1feJI
	 dkPODCoE4PO8I2iZExUHRkYX3L4/4E91N7bwF4fCcI6hhMvGkctmdlPc7oGyE6MxiD+U7
	 /gt7FXQdsDcPPpE/ErEumDB6ZVx7ZS234lV3y0piKu6V2m/lstuwTWp9LWFNgluvAWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797384635;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=xHVyYtZoheDidY/8RpFSJ0dHA0wy7XeYow3AcOdPJjM=;
	b=ngyt0/tJwsYOQzJk2vs7MYmY/Ta0RW99ZqUIlJ7XkU4V61t+jgO3Bu5Oi8znSvxgmcwa
	 HxJ1pUAxnOzxqmOQ12vcOH1hwbiHa4w779Jf5f5lHZrGPb1yngmyIxZLqHeLoE9JJiG/q
	 JJfSxdZi1lkUWNPFi7pC1Qq1zkTWKFXOjYxL3JQuu1VSqqjYrQ8GHcVg4Ab25Hs1UdWjH
	 IaRYtVhQQyomnW6EyHATwFP9CXBLXCqEMWRMi80nF6kxyLfWxKpZQ54/aZDr/6Bs7nQSA
	 Eedoat3DNkxswHwCN6IZrrvZW29kC/Um3WT+JXdU6+vBKKHqqEbtG6M6gygs4ef2x7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MbnuPQpL;
	arc=none smtp.remote-ip=192.198.163.5
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DD51606A31D
	for <linux-iio@vger.kernel.org>; Wed, 16 Dec 2026 01:30:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DD51606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MbnuPQpL
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797384635; x=1828920635;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=tT6UpH1mw/9VXo7qvzPcopyL7cTJnYPfYwEFGfSAl8M=;
  b=MbnuPQpLF3ouVdW/97OkhP0KM6XrjG2r13k7EzJinLCBZp8Cu+O8WLBL
   bw/25oKTSouni9hvVMZ1g4u7eQE5DHxDYKBRaycx135MaurDOjzDUAOec
   tV3Ymr2rbzoBgCiNZLGHSPBmd3TTjcSEASvS6zZbWfMsypdaV+xUDJGCT
   cwtJOAxiBTRU1YN8xtJBJa2Sh4q3Z9IlCudzOuzFRlDQB0z64AYnpRIbs
   0+ptkiunJUDpDI5w5ypthi9bT8lUp1PL3tSHXLSuE/NWG2zpOUwXcrFVa
   Tidn3EmVQKvTQGM44lsDS71nYIDLmaPE9a8eXWtrYAfLC9oLbdlwZ/FT1
   A==;
X-CSE-ConnectionGUID: 5OU9spqoRTSkc4jSdoFHbg==
X-CSE-MsgGUID: MTxaFC1jSPCOdRYuhsqc9A==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="690707"
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="690707"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 17:30:34 -0800
X-CSE-ConnectionGUID: RJrvuq2gTbuCNY0/miT6NA==
X-CSE-MsgGUID: 97RLSv3NQRqbV1tQcfKk4w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="18821682"
Received: from ettammin-mobl2.ger.corp.intel.com (HELO localhost) ([10.245.244.129])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 17:30:32 -0800
Date: Wed, 16 Dec 2026 03:30:30 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Siratul Islam <siratul.islam@linux.dev>
Cc: Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>, linux-iio@vger.kernel.org
Subject: Re: [PATCH RFC 0/4] iio: add mount matrix helpers to core
Message-ID: <ayHptuaj_4fey7r-@ashevche-desk.local>
References: <20261216-rfc-iio-core-mount-matrix-v1-0-6401b319bd8e@linux.dev>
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
In-Reply-To: <20261216-rfc-iio-core-mount-matrix-v1-0-6401b319bd8e@linux.dev>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Wed, Dec 16, 2026 at 04:14:06AM +0600, Siratul Islam wrote:
> This series adds helpers to core for mount matrix registration
> so that drivers don't have to reinvent the same process every time.
> 
> Add iio_mount_matrix* to iio_dev_opaque and allocate it for
> the drivers internally, only when needed. The commonly used check for
> ACPI and fall back to "mount-matrix" property is now also handled internally
> so one function call for both.
> 
> So far I've managed to remove the "struct iio_mount_matrix"
> and "*_get_mount_matrix" requirement from driver implementations.
> I left the ext_info mechanism as it is for now. Because for
> the info_mask_ approach, iio_chan_info_enum already contains 32
> values, so adding a BIT(32) would probably break 32 bit architectures.
> I'm not sure what to do in this case.

Yes, this is almost good. We need to think how to get rid of that
ext_info (or minimise it to some boolean flag) to get better approach.
Otherwise, looks very good start to me, thanks for trying it out!

-- 
With Best Regards,
Andy Shevchenko


